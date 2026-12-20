package net.minetide.shop;

import java.util.HashMap;
import java.util.Map;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.nbt.DoubleTag;
import net.minecraft.nbt.ListTag;
import net.minecraft.nbt.Tag;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.phys.Vec3;
import org.bukkit.NamespacedKey;
import org.bukkit.World;
import org.bukkit.craftbukkit.CraftServer;
import org.bukkit.craftbukkit.entity.CraftLivingEntity;
import org.bukkit.entity.Entity;
import org.bukkit.entity.Husk;
import org.bukkit.entity.Skeleton;
import org.bukkit.event.EventHandler;
import org.bukkit.event.Listener;
import org.bukkit.event.player.PlayerAdvancementDoneEvent;
import org.bukkit.util.BoundingBox;

/** Synchronous frame I/O for the 1.21.4 datapack. Entity physics still runs after the frame. */
final class WavePhysics implements Listener {
    private static final NamespacedKey READ = new NamespacedKey("mttide", "physics/read");
    private static final NamespacedKey WRITE = new NamespacedKey("mttide", "physics/write");
    private static final ResourceLocation FRAME = ResourceLocation.fromNamespaceAndPath("mttide", "physics");
    private static final ResourceLocation COLUMNS = ResourceLocation.fromNamespaceAndPath("mttide", "field_columns");
    private static final ResourceLocation RANGE = ResourceLocation.fromNamespaceAndPath("mttide", "range");
    private static final ResourceLocation SQUADS = ResourceLocation.fromNamespaceAndPath("mttide", "squads");
    private static final BoundingBox ARENA = new BoundingBox(-2, 60, -2, 130, 116, 130);
    private record Sample(LivingEntity mob, Vec3 position, Vec3 velocity) {}
    private final Map<String, Sample> runners = new HashMap<>();

    @EventHandler
    public void onFrame(PlayerAdvancementDoneEvent event) {
        var request = event.getAdvancement().getKey();
        if (!READ.equals(request) && !WRITE.equals(request)) return;
        var witness = event.getPlayer();
        var server = (CraftServer) witness.getServer();
        var storage = server.getServer().getCommandStorage();
        if (READ.equals(request)) {
            runners.clear();
            var board = server.getScoreboardManager().getMainScoreboard();
            var objective = board.getObjective("mt.runner");
            if (objective == null) return;
            var frame = new CompoundTag();
            World world = witness.getWorld();
            var steps = new WaveSteps(board, world, storage.get(COLUMNS).getCompound("current"));
            var range = new ChaseRange(((org.bukkit.craftbukkit.CraftWorld) world).getHandle(),
                    storage.get(RANGE).getList("bases", Tag.TAG_LIST), world.getPlayers(), board.getObjective("mt.pid"));
            var squads = board.getObjective("mt.squad");
            var field = board.getObjective("mt.field");
            int period = squads == null ? 0 : squads.getScore("#scan_period").getScore();
            int slot = period > 0 && field != null ? field.getScore("#epoch").getScore() % period : -1;
            for (Entity entity : world.getNearbyEntities(ARENA, e -> e instanceof Husk || e instanceof Skeleton)) {
                var mob = ((CraftLivingEntity) entity).getHandle();
                if (!mob.getTags().contains("mt_tide") || !mob.getTags().contains("mt_fixed_runner")) continue;
                var score = objective.getScoreFor(entity);
                if (entity instanceof Husk && squads != null)
                    range.add(squads.getScoreFor(entity).getScore(), score.getScore(), mob.position());
                if (!score.isScoreSet() || score.getScore() <= 0) continue;
                String id = "r" + score.getScore();
                var body = new CompoundTag();
                body.put("Pos", vector(mob.position()));
                body.put("Motion", vector(mob.getDeltaMovement()));
                body.putShort("HurtTime", (short) mob.hurtTime);
                body.putBoolean("OnGround", mob.onGround());
                steps.propose(entity, mob, body);
                frame.put(id, body);
                runners.put(id, new Sample(mob, mob.position(), mob.getDeltaMovement()));
            }
            range.resolve(frame, storage.get(SQUADS).getCompound("state"), period, slot);
            frame.putBoolean("ready", true);
            storage.set(FRAME, frame);
        } else {
            var frame = storage.get(FRAME);
            for (var entry : runners.entrySet()) {
                Sample sample = entry.getValue();
                LivingEntity mob = sample.mob();
                var motion = frame.getCompound(entry.getKey()).getList("next", Tag.TAG_DOUBLE);
                // A hit or teleport delivered by another listener inside this frame takes priority.
                if (motion.size() == 3 && mob.isAlive() && mob.getTags().contains("mt_tide")
                        && mob.position().equals(sample.position()) && mob.getDeltaMovement().equals(sample.velocity())) {
                    mob.setDeltaMovement(motion.getDouble(0), mob.getDeltaMovement().y, motion.getDouble(2));
                }
            }
            runners.clear();
            storage.set(FRAME, new CompoundTag());
        }
    }

    static ListTag vector(Vec3 v) {
        var list = new ListTag();
        list.add(DoubleTag.valueOf(v.x));
        list.add(DoubleTag.valueOf(v.y));
        list.add(DoubleTag.valueOf(v.z));
        return list;
    }
}
