package net.minetide.shop;

import java.util.HashMap;
import java.util.Map;
import net.minecraft.core.BlockPos;
import net.minecraft.core.registries.Registries;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.tags.TagKey;
import net.minecraft.util.Mth;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.phys.Vec3;
import org.bukkit.World;
import org.bukkit.craftbukkit.entity.CraftPlayer;
import org.bukkit.entity.Entity;
import org.bukkit.entity.Player;
import org.bukkit.scoreboard.Objective;
import org.bukkit.scoreboard.Scoreboard;

/** Proposed steps on unguarded lane segments and within one flat surveyed room.
 * The function that owns the runner decides whether to take each proposal. */
final class WaveSteps {
    private static final TagKey<Block> GROUND = TagKey.create(Registries.BLOCK,
            ResourceLocation.fromNamespaceAndPath("mttide", "field/ground"));
    private final Map<Integer, Player> players = new HashMap<>();
    private final Map<BlockPos, Integer> rooms = new HashMap<>();
    private final CompoundTag columns;
    private final Objective mode, target, x, y, z, glide, guard;
    private final int speed;

    WaveSteps(Scoreboard board, World world, CompoundTag columns) {
        this.columns = columns;
        mode = board.getObjective("mt.mode");
        target = board.getObjective("mt.target");
        x = board.getObjective("mt.x");
        y = board.getObjective("mt.y");
        z = board.getObjective("mt.z");
        glide = board.getObjective("mt.glide");
        guard = board.getObjective("mt.guard");
        var velocity = board.getObjective("mt.vec");
        speed = velocity == null ? 0 : velocity.getScore("#speed").getScore();
        var pid = board.getObjective("mt.pid");
        if (pid != null) {
            for (Player player : world.getPlayers()) {
                if (player.getScoreboardTags().contains("mt_ready")) players.put(pid.getScoreFor(player).getScore(), player);
            }
        }
    }

    void propose(Entity entity, LivingEntity mob, CompoundTag body) {
        if (speed <= 0 || speed > 185 || mode == null || !mob.onGround() || mob.hurtTime >= 4 ||
                mob.getTags().contains("mt_air_hit") || mob.getTags().contains("mt_no_path")) return;
        int state = mode.getScoreFor(entity).getScore();
        if (state == 0 && mob.getTags().contains("mt_navigating") && guard != null && guard.getScoreFor(entity).getScore() < 0) {
            lane(entity, mob, body);
        } else if (state == 1 && target != null) {
            int id = target.getScoreFor(entity).getScore();
            Player player = players.get(id);
            if (player != null) chase(mob, ((CraftPlayer) player).getHandle(), id, body);
        }
    }

    private void lane(Entity entity, LivingEntity mob, CompoundTag body) {
        if (x == null || y == null || z == null || glide == null) return;
        Vec3 pos = mob.position();
        if (pos.x < 0 || pos.x >= 128 || pos.z < 0 || pos.z >= 128 || pos.y < 64 || pos.y >= 112) return;
        int tx = x.getScoreFor(entity).getScore(), ty = y.getScoreFor(entity).getScore(), tz = z.getScoreFor(entity).getScore();
        Vec3 goal = new Vec3(tx * .001, ty * .001, tz * .001);
        if (Math.abs(pos.y - goal.y) > .03 || pos.distanceToSqr(goal) > 2.85 * 2.85) return;
        boolean smooth = glide.getScoreFor(entity).getScore() == 1;
        int dx = tx - Mth.floor(pos.x * 1000), dz = tz - Mth.floor(pos.z * 1000);
        if (Math.max(Math.abs(dx), Math.abs(dz)) <= (smooth ? 150 : 95)) return;
        if (room(mob.level(), BlockPos.containing(goal)) < 0) return;
        body.put("lane", WavePhysics.vector(stride(dx, dz, smooth, mob.getDeltaMovement().y)));
    }

    private void chase(LivingEntity mob, LivingEntity player, int pid, CompoundTag body) {
        double distance = mob.distanceToSqr(player);
        if (distance > 64 || Math.abs(mob.getY() - player.getY()) > .03) return;
        BlockPos feet = mob.blockPosition();
        if (Math.abs(mob.getY() - feet.getY()) > .029 || Math.abs(player.getY() - player.blockPosition().getY()) > .029) return;
        int source = room(mob.level(), feet);
        if (source < 0 || source != room(mob.level(), player.blockPosition())) return;
        // Keep boxed cells and partial cover on the regular collision/recovery path.
        if (!mob.hasLineOfSight(player)) return;
        var step = new CompoundTag();
        step.putInt("pid", pid);
        if (distance <= 1.35 * 1.35) {
            step.putBoolean("near", true);
        } else {
            int tx = Mth.floor(player.getX() * 100) * 10 + 1, tz = Mth.floor(player.getZ() * 100) * 10 + 1;
            int dx = tx - Mth.floor(mob.getX() * 1000), dz = tz - Mth.floor(mob.getZ() * 1000);
            int cx = Mth.floor(player.getX() * 100) - Mth.floor(mob.getX() * 100);
            int cz = Mth.floor(player.getZ() * 100) - Mth.floor(mob.getZ() * 100);
            step.putInt("dir", Math.abs(cx) >= Math.abs(cz) ? (cx > 0 ? 0 : 1) : (cz > 0 ? 2 : 3));
            step.putInt("x", tx);
            step.putInt("y", feet.getY());
            step.putInt("z", tz);
            step.putDouble("ax", tx * .001);
            step.putDouble("az", tz * .001);
            step.putBoolean("smooth", true);
            step.putString("test", "surface");
            step.put("motion", WavePhysics.vector(stride(dx, dz, true, mob.getDeltaMovement().y)));
        }
        body.put("chase", step);
    }

    // The survey encodes plain regions as 1,000,000 + region * 128 + floor.
    // Cache only for this synchronous frame so new walls and removed floors take effect.
    private int room(Level level, BlockPos feet) {
        return rooms.computeIfAbsent(feet, p -> {
            if (!level.getBlockState(p).isAir() || !level.getBlockState(p.above()).isAir() ||
                    !level.getBlockState(p.below()).is(GROUND)) return -1;
            int code = columns.getCompound("c" + p.getX() + "_" + p.getZ()).getInt("y" + p.getY()) - 1_000_000;
            return code >= 0 && code % 128 == p.getY() ? code / 128 : -1;
        });
    }

    // Same fixed-point arithmetic as move/lower_length and move/limit, including negative division.
    private Vec3 stride(int dx, int dz, boolean smooth, double vertical) {
        int length = Math.abs(dx) + Math.abs(dz);
        if (smooth && length > speed) {
            int squared = dx * dx + dz * dz;
            length = (length + squared / length) / 2;
            length = (length + squared / length) / 2;
        }
        if (length > speed) {
            dx = Math.floorDiv(dx * speed, length);
            dz = Math.floorDiv(dz * speed, length);
        }
        return new Vec3(dx * .001, vertical, dz * .001);
    }
}
