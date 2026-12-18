package net.minetide.shop;

import java.util.HashMap;
import java.util.Map;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.nbt.DoubleTag;
import net.minecraft.nbt.ListTag;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.level.storage.CommandStorage;
import net.minecraft.world.phys.Vec3;
import org.bukkit.NamespacedKey;
import org.bukkit.World;
import org.bukkit.craftbukkit.CraftServer;
import org.bukkit.craftbukkit.CraftWorld;
import org.bukkit.craftbukkit.entity.CraftLivingEntity;
import org.bukkit.craftbukkit.scoreboard.CraftScoreboard;
import org.bukkit.entity.Entity;
import org.bukkit.entity.Husk;
import org.bukkit.entity.Player;
import org.bukkit.entity.Skeleton;
import org.bukkit.event.EventHandler;
import org.bukkit.event.Listener;
import org.bukkit.event.player.PlayerAdvancementDoneEvent;
import org.bukkit.scoreboard.Objective;
import org.bukkit.scoreboard.Score;
import org.bukkit.util.BoundingBox;

final class WavePhysics implements Listener {
    private static final NamespacedKey READ = new NamespacedKey("mttide", "physics/read");
    private static final NamespacedKey WRITE = new NamespacedKey("mttide", "physics/write");
    private static final ResourceLocation FRAME = ResourceLocation.fromNamespaceAndPath("mttide", "physics");
    private static final ResourceLocation COLUMNS = ResourceLocation.fromNamespaceAndPath("mttide", "field_columns");
    private static final ResourceLocation RANGE = ResourceLocation.fromNamespaceAndPath("mttide", "range");
    private static final ResourceLocation SQUADS = ResourceLocation.fromNamespaceAndPath("mttide", "squads");
    /**
     * Expanded arena bounding box supporting large multi-layer sci-fi arenas (-64..255 X/Z, 32..127 Y)
     * while staying strictly below the floating Lobby (Y >= 138).
     */
    private static final BoundingBox ARENA = new BoundingBox(-66.0, 30.0, -66.0, 258.0, 128.0, 258.0);

    private final Map<String, Sample> runners = new HashMap<>();

    WavePhysics() {
    }

    @EventHandler
    public void onFrame(PlayerAdvancementDoneEvent event) {
        NamespacedKey key = event.getAdvancement().getKey();
        if (!READ.equals(key) && !WRITE.equals(key)) {
            return;
        }
        Player player = event.getPlayer();
        CraftServer craftServer = (CraftServer) player.getServer();
        CommandStorage storage = craftServer.getServer().getCommandStorage();

        if (READ.equals(key)) {
            this.runners.clear();
            CraftScoreboard scoreboard = craftServer.getScoreboardManager().getMainScoreboard();
            Objective runnerObj = scoreboard.getObjective("mt.runner");
            if (runnerObj == null) {
                return;
            }
            CompoundTag frame = new CompoundTag();
            World world = player.getWorld();
            WaveSteps steps = new WaveSteps(
                scoreboard,
                world,
                storage.get(COLUMNS).getCompound("current")
            );
            ChaseRange range = new ChaseRange(
                ((CraftWorld) world).getHandle(),
                storage.get(RANGE).getList("bases", 9),
                world.getPlayers(),
                scoreboard.getObjective("mt.pid")
            );
            Objective squadObj = scoreboard.getObjective("mt.squad");
            Objective fieldObj = scoreboard.getObjective("mt.field");
            int scanPeriod = (squadObj == null) ? 0 : squadObj.getScore("#scan_period").getScore();
            int scanSlot = (scanPeriod > 0 && fieldObj != null)
                ? (fieldObj.getScore("#epoch").getScore() % scanPeriod)
                : -1;

            for (Entity entity : world.getNearbyEntities(ARENA, e -> (e instanceof Husk) || (e instanceof Skeleton))) {
                LivingEntity nms = ((CraftLivingEntity) entity).getHandle();
                if (!nms.getTags().contains("mt_tide") || !nms.getTags().contains("mt_fixed_runner")) {
                    continue;
                }
                Score runnerScore = runnerObj.getScoreFor(entity);
                if ((entity instanceof Husk) && squadObj != null) {
                    range.add(squadObj.getScoreFor(entity).getScore(), runnerScore.getScore(), nms.position());
                }
                if (!runnerScore.isScoreSet() || runnerScore.getScore() <= 0) {
                    continue;
                }
                String runnerKey = "r" + runnerScore.getScore();
                CompoundTag entry = new CompoundTag();
                entry.put("Pos", vector(nms.position()));
                entry.put("Motion", vector(nms.getDeltaMovement()));
                entry.putShort("HurtTime", (short) nms.hurtTime);
                entry.putBoolean("OnGround", nms.onGround());
                steps.propose(entity, nms, entry);
                frame.put(runnerKey, entry);
                this.runners.put(runnerKey, new Sample(nms, nms.position(), nms.getDeltaMovement()));
            }
            range.resolve(frame, storage.get(SQUADS).getCompound("state"), scanPeriod, scanSlot);
            frame.putBoolean("ready", true);
            storage.set(FRAME, frame);
        } else {
            CompoundTag frame = storage.get(FRAME);
            for (Map.Entry<String, Sample> item : this.runners.entrySet()) {
                Sample sample = item.getValue();
                LivingEntity mob = sample.mob();
                ListTag next = frame.getCompound(item.getKey()).getList("next", 6);
                if (next.size() == 3
                    && mob.isAlive()
                    && mob.getTags().contains("mt_tide")
                    && mob.position().equals(sample.position())
                    && mob.getDeltaMovement().equals(sample.velocity())) {
                    mob.setDeltaMovement(next.getDouble(0), mob.getDeltaMovement().y, next.getDouble(2));
                }
            }
            this.runners.clear();
            storage.set(FRAME, new CompoundTag());
        }
    }

    static ListTag vector(Vec3 v) {
        ListTag list = new ListTag();
        list.add(DoubleTag.valueOf(v.x));
        list.add(DoubleTag.valueOf(v.y));
        list.add(DoubleTag.valueOf(v.z));
        return list;
    }

    private record Sample(LivingEntity mob, Vec3 position, Vec3 velocity) {
    }
}
