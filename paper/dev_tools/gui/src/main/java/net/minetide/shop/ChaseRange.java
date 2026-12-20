package net.minetide.shop;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.PriorityQueue;
import it.unimi.dsi.fastutil.longs.Long2ByteOpenHashMap;
import net.minecraft.core.BlockPos;
import net.minecraft.core.registries.Registries;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.nbt.ListTag;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.tags.BlockTags;
import net.minecraft.tags.TagKey;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.SlabBlock;
import net.minecraft.world.level.block.StairBlock;
import net.minecraft.world.level.block.state.properties.Half;
import net.minecraft.world.level.block.state.properties.SlabType;
import net.minecraft.world.phys.Vec3;
import org.bukkit.craftbukkit.entity.CraftPlayer;
import org.bukkit.entity.Player;
import org.bukkit.scoreboard.Objective;

/** Shortest feasible local walk within eight blocks. All caches expire at frame end. */
final class ChaseRange {
    private static final int UNIT = 1_000_000, LIMIT = 8 * UNIT;
    private static final TagKey<Block> CLEAR = tag("field/clear"), GROUND = tag("field/ground");
    private static final int OPEN = 1, SUPPORT = 2, LOW_STAIR = 4, LOW_SLAB = 8;
    private static final int[][] DIRECTIONS = {{1,0},{-1,0},{0,1},{0,-1},{1,1},{1,-1},{-1,1},{-1,-1}};

    private record Target(int pid, Vec3 feet) {}
    private record Pair(Vec3 from, Vec3 to) {}
    private record Node(Vec3 feet, int used, int key, double estimate) implements Comparable<Node> {
        public int compareTo(Node other) { return Double.compare(estimate, other.estimate); }
    }
    private final Level level;
    private final List<int[]> bases = new ArrayList<>();
    private final List<Target> players = new ArrayList<>();
    private final Long2ByteOpenHashMap blocks = new Long2ByteOpenHashMap();
    private final Long2ByteOpenHashMap clearance = new Long2ByteOpenHashMap();
    private final BlockPos.MutableBlockPos cursor = new BlockPos.MutableBlockPos();
    private final Map<Pair, Boolean> results = new HashMap<>();
    private record Member(int runner, Vec3 feet) {}
    private final Map<Integer,List<Member>> parties = new HashMap<>();

    ChaseRange(Level level, ListTag protectedBoxes, List<Player> online, Objective serial) {
        this.level = level;
        for (int i = 0; i < protectedBoxes.size(); i++) {
            ListTag row = protectedBoxes.getList(i);
            int[] box = new int[6];
            for (int j = 0; j < box.length; j++) box[j] = row.getInt(j);
            bases.add(box);
        }
        if (serial != null) for (Player player : online) {
            if (player.getScoreboardTags().contains("mt_ready"))
                players.add(new Target(serial.getScoreFor(player).getScore(), ((CraftPlayer)player).getHandle().position()));
        }
    }

    void add(int squad, int runner, Vec3 feet) {
        parties.computeIfAbsent(squad, ignored -> new ArrayList<>(3)).add(new Member(runner, feet));
    }

    void resolve(CompoundTag frame, CompoundTag state, int period, int slot) {
        if (players.isEmpty()) return;
        for (var party : parties.entrySet()) {
            int id = party.getKey();
            // Newly spawned or imported members are initialized by the datapack.
            if (!state.contains("g" + id) || party.getValue().stream().anyMatch(m -> m.runner <= 0)) continue;
            int tracked = state.getCompound("g" + id).getInt("target");
            var result = new CompoundTag();
            frame.put("g" + id, result);
            Target current = players.stream().filter(p -> p.pid == tracked).findFirst().orElse(null);
            // A single walkable pair renews the lease for the whole squad.
            if (current != null && party.getValue().stream().anyMatch(m -> reachable(m,current))) {
                result.putInt("held", tracked);
                continue;
            }
            if (period > 0 && id % period != slot) continue;
            for (Member member : party.getValue()) {
                Target found = players.stream().filter(p -> p != current && member.feet.distanceToSqr(p.feet) <= 64)
                        .sorted(Comparator.comparingDouble(p -> member.feet.distanceToSqr(p.feet)))
                        .filter(p -> reachable(member,p)).findFirst().orElse(null);
                if (found != null) {
                    result.putInt("picker", member.runner);
                    result.putInt("pid", found.pid);
                    break;
                }
            }
        }
    }

    private boolean reachable(Member member, Target target) {
        if (member.feet.distanceToSqr(target.feet) > 64) return false;
        return results.computeIfAbsent(new Pair(member.feet,target.feet), p -> walk(p.from,p.to));
    }

    private static TagKey<Block> tag(String path) {
        return TagKey.create(Registries.BLOCK, ResourceLocation.fromNamespaceAndPath("mttide", path));
    }

    private int flags(int x, int y, int z) {
        long key = BlockPos.asLong(x,y,z);
        int cached = blocks.get(key);
        if (cached != 0) return cached - 1;
        var state = level.getBlockState(cursor.set(x,y,z));
        int bits = (state.is(CLEAR) ? OPEN : 0) | (state.is(GROUND) ? SUPPORT : 0)
                | (state.is(BlockTags.STAIRS) && state.getValue(StairBlock.HALF) == Half.BOTTOM ? LOW_STAIR : 0)
                | (state.is(BlockTags.SLABS) && state.getValue(SlabBlock.TYPE) == SlabType.BOTTOM ? LOW_SLAB : 0);
        blocks.put(key, (byte)(bits + 1));
        return bits;
    }

    private boolean stance(Vec3 p) {
        int x = (int)Math.floor(p.x), y = (int)Math.floor(p.y), z = (int)Math.floor(p.z);
        int x0 = (int)Math.floor(p.x-.29), x1 = (int)Math.floor(p.x+.29);
        int z0 = (int)Math.floor(p.z-.29), z1 = (int)Math.floor(p.z+.29);
        int below = (int)Math.floor(p.y-.5);
        // Same touched columns and same half-height give identical clearance.
        // Only terrain is shared. Route lengths retain both exact feet positions.
        long key = BlockPos.asLong(x+x0+x1, y+below, z+z0+z1);
        byte cached = clearance.get(key);
        if (cached != 0) return cached > 0;
        boolean ok = canStand(x,y,z,below,x0,x1,z0,z1);
        clearance.put(key, (byte)(ok ? 1 : -1));
        return ok;
    }

    private boolean canStand(int x, int y, int z, int below, int x0, int x1, int z0, int z1) {
        for (int[] b : bases) {
            if (x >= b[0] && y >= b[1] && z >= b[2] && x <= b[3] && y <= b[4] && z <= b[5]) return false;
        }
        int tread = flags(x,y,z) & (LOW_STAIR | LOW_SLAB);
        if (tread != 0 && (tread & flags(x,below,z)) != 0) y++;
        else if ((flags(x,y-1,z) & SUPPORT) == 0) return false;
        for (int i=x0; i<=x1; i++) for (int j=z0; j<=z1; j++)
            if ((flags(i,y,j) & flags(i,y+1,j) & OPEN) == 0) return false;
        return true;
    }

    private boolean direct(Vec3 from, Vec3 to) {
        Vec3 delta = to.subtract(from);
        double length = delta.length();
        if (length <= .25) return true;
        Vec3 step = delta.scale(.25 / length);
        Vec3 point = from;
        for (double walked=.25; walked < length; walked+=.25) {
            point = point.add(step);
            if (!stance(point)) return false;
        }
        return true;
    }

    private boolean walk(Vec3 from, Vec3 to) {
        if (!stance(from) || !stance(to)) return false;
        if (direct(from,to)) return true;
        var queue = new PriorityQueue<Node>();
        Map<Integer,Integer> best = new HashMap<>();
        queue.add(new Node(from,0,0,from.distanceTo(to)));
        best.put(0,0);
        while (!queue.isEmpty()) {
            Node n = queue.remove();
            if (n.used != best.get(n.key)) continue;
            if (n.used != 0 && direct(n.feet,to)) return true;
            for (int[] d : DIRECTIONS) {
                int dx = d[0], dz = d[1];
                boolean diagonal = dx != 0 && dz != 0;
                if (diagonal && (!stance(n.feet.add(dx,0,0)) || !stance(n.feet.add(0,0,dz)))) continue;
                for (int dy = diagonal ? 0 : 1; dy >= (diagonal ? 0 : -3); dy--) {
                    int cost = n.used + (int)Math.ceil(Math.sqrt(dx*dx + dy*dy + dz*dz) * UNIT);
                    if (cost > LIMIT) continue;
                    int key = n.key + dx + 32*dz + 1024*dy;
                    if (cost >= best.getOrDefault(key,Integer.MAX_VALUE)) continue;
                    Vec3 next = n.feet.add(dx,dy,dz);
                    double estimate = cost + next.distanceTo(to)*UNIT;
                    if (estimate > LIMIT + 1e-8 || !stance(next) || !headroom(n.feet,dx,dy,dz)) continue;
                    best.put(key,cost);
                    queue.add(new Node(next,cost,key,estimate));
                }
            }
        }
        return false;
    }

    private boolean headroom(Vec3 p, int dx, int dy, int dz) {
        BlockPos b = BlockPos.containing(p);
        if (dy > 0) return (flags(b.getX(),b.getY()+2,b.getZ()) & OPEN) != 0;
        if (dy < 0) for (int h=dy+2; h<=1; h++)
            if ((flags(b.getX()+dx,b.getY()+h,b.getZ()+dz) & OPEN) == 0) return false;
        return true;
    }
}
