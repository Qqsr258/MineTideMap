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

final class WaveSteps {
    private static final TagKey<Block> GROUND = TagKey.create(
        Registries.BLOCK,
        ResourceLocation.fromNamespaceAndPath("mttide", "field/ground")
    );

    private final Map<Integer, Player> players = new HashMap<>();
    private final Map<BlockPos, Integer> rooms = new HashMap<>();
    private final CompoundTag columns;
    private final Objective mode;
    private final Objective target;
    private final Objective x;
    private final Objective y;
    private final Objective z;
    private final Objective glide;
    private final Objective guard;
    private final int speed;

    WaveSteps(Scoreboard scoreboard, World world, CompoundTag columns) {
        this.columns = columns;
        this.mode = scoreboard.getObjective("mt.mode");
        this.target = scoreboard.getObjective("mt.target");
        this.x = scoreboard.getObjective("mt.x");
        this.y = scoreboard.getObjective("mt.y");
        this.z = scoreboard.getObjective("mt.z");
        this.glide = scoreboard.getObjective("mt.glide");
        this.guard = scoreboard.getObjective("mt.guard");
        Objective vecObj = scoreboard.getObjective("mt.vec");
        this.speed = (vecObj == null) ? 0 : vecObj.getScore("#speed").getScore();
        Objective pidObj = scoreboard.getObjective("mt.pid");
        if (pidObj != null) {
            for (Player player : world.getPlayers()) {
                if (player.getScoreboardTags().contains("mt_ready")) {
                    this.players.put(pidObj.getScoreFor(player).getScore(), player);
                }
            }
        }
    }

    void propose(Entity bukkitEntity, LivingEntity mob, CompoundTag out) {
        if (this.speed <= 0 || this.speed > 185 || this.mode == null
            || !mob.onGround() || mob.hurtTime >= 4
            || mob.getTags().contains("mt_air_hit")
            || mob.getTags().contains("mt_no_path")) {
            return;
        }
        int m = this.mode.getScoreFor(bukkitEntity).getScore();
        if (m == 0
            && mob.getTags().contains("mt_navigating")
            && this.guard != null
            && this.guard.getScoreFor(bukkitEntity).getScore() < 0) {
            lane(bukkitEntity, mob, out);
        } else if (m == 1 && this.target != null) {
            int pid = this.target.getScoreFor(bukkitEntity).getScore();
            Player player = this.players.get(pid);
            if (player != null) {
                chase(mob, ((CraftPlayer) player).getHandle(), pid, out);
            }
        }
    }

    private void lane(Entity bukkitEntity, LivingEntity mob, CompoundTag out) {
        if (this.x == null || this.y == null || this.z == null || this.glide == null) {
            return;
        }
        Vec3 pos = mob.position();
        // Expanded bounds matching WavePhysics.ARENA (-64..255 X/Z, 32..127 Y; strictly < 128 for y%128 encoding & below Lobby)
        if (pos.x < -64.0 || pos.x >= 256.0 || pos.z < -64.0 || pos.z >= 256.0 || pos.y < 32.0 || pos.y >= 128.0) {
            return;
        }
        int tx = this.x.getScoreFor(bukkitEntity).getScore();
        int ty = this.y.getScoreFor(bukkitEntity).getScore();
        int tz = this.z.getScoreFor(bukkitEntity).getScore();
        Vec3 targetPos = new Vec3(tx * 0.001, ty * 0.001, tz * 0.001);
        if (Math.abs(pos.y - targetPos.y) > 0.03 || pos.distanceToSqr(targetPos) > 8.1225) {
            return;
        }
        boolean gliding = this.glide.getScoreFor(bukkitEntity).getScore() == 1;
        int dx = tx - Mth.floor(pos.x * 1000.0);
        int dz = tz - Mth.floor(pos.z * 1000.0);
        if (Math.max(Math.abs(dx), Math.abs(dz)) <= (gliding ? 150 : 95)) {
            return;
        }
        if (room(mob.level(), BlockPos.containing(targetPos)) < 0) {
            return;
        }
        out.put("lane", WavePhysics.vector(stride(dx, dz, gliding, mob.getDeltaMovement().y)));
    }

    private void chase(LivingEntity mob, LivingEntity targetPlayer, int pid, CompoundTag out) {
        double distSq = mob.distanceToSqr(targetPlayer);
        if (distSq > 64.0 || Math.abs(mob.getY() - targetPlayer.getY()) > 0.03) {
            return;
        }
        BlockPos mobBlock = mob.blockPosition();
        if (Math.abs(mob.getY() - mobBlock.getY()) > 0.029
            || Math.abs(targetPlayer.getY() - targetPlayer.blockPosition().getY()) > 0.029) {
            return;
        }
        int r = room(mob.level(), mobBlock);
        if (r < 0 || r != room(mob.level(), targetPlayer.blockPosition())) {
            return;
        }
        if (!mob.hasLineOfSight(targetPlayer)) {
            return;
        }
        CompoundTag chaseTag = new CompoundTag();
        chaseTag.putInt("pid", pid);
        if (distSq <= 1.8225000000000002) {
            chaseTag.putBoolean("near", true);
        } else {
            int aimX = Mth.floor(targetPlayer.getX() * 100.0) * 10 + 1;
            int aimZ = Mth.floor(targetPlayer.getZ() * 100.0) * 10 + 1;
            int dx = aimX - Mth.floor(mob.getX() * 1000.0);
            int dz = aimZ - Mth.floor(mob.getZ() * 1000.0);
            int dirX = Mth.floor(targetPlayer.getX() * 100.0) - Mth.floor(mob.getX() * 100.0);
            int dirZ = Mth.floor(targetPlayer.getZ() * 100.0) - Mth.floor(mob.getZ() * 100.0);
            int dir;
            if (Math.abs(dirX) >= Math.abs(dirZ)) {
                dir = (dirX > 0) ? 0 : 1;
            } else {
                dir = (dirZ > 0) ? 2 : 3;
            }
            chaseTag.putInt("dir", dir);
            chaseTag.putInt("x", aimX);
            chaseTag.putInt("y", mobBlock.getY());
            chaseTag.putInt("z", aimZ);
            chaseTag.putDouble("ax", aimX * 0.001);
            chaseTag.putDouble("az", aimZ * 0.001);
            chaseTag.putBoolean("smooth", true);
            chaseTag.putString("test", "surface");
            chaseTag.put("motion", WavePhysics.vector(stride(dx, dz, true, mob.getDeltaMovement().y)));
        }
        out.put("chase", chaseTag);
    }

    private int room(Level level, BlockPos pos) {
        return this.rooms.computeIfAbsent(pos, p -> {
            if (!level.getBlockState(p).isAir()
                || !level.getBlockState(p.above()).isAir()
                || !level.getBlockState(p.below()).is(GROUND)) {
                return -1;
            }
            int val = this.columns.getCompound("c" + p.getX() + "_" + p.getZ()).getInt("y" + p.getY()) - 1000000;
            if (val >= 0 && (val % 128) == p.getY()) {
                return val / 128;
            }
            return -1;
        });
    }

    private Vec3 stride(int dx, int dz, boolean smooth, double dy) {
        int norm = Math.abs(dx) + Math.abs(dz);
        if (smooth && norm > this.speed) {
            int sq = dx * dx + dz * dz;
            norm = (norm + sq / norm) / 2;
            norm = (norm + sq / norm) / 2;
        }
        if (norm > this.speed) {
            dx = Math.floorDiv(dx * this.speed, norm);
            dz = Math.floorDiv(dz * this.speed, norm);
        }
        return new Vec3(dx * 0.001, dy, dz * 0.001);
    }
}
