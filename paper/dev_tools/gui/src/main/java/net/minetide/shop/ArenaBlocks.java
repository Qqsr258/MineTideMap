package net.minetide.shop;

import java.io.IOException;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;
import net.minecraft.core.BlockPos;
import net.minecraft.core.registries.Registries;
import net.minecraft.nbt.*;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.Clearable;
import net.minecraft.world.entity.ai.village.poi.PoiTypes;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.levelgen.Heightmap;
import net.minecraft.world.level.block.entity.BlockEntity;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.chunk.LevelChunk;
import net.minecraft.world.level.chunk.LevelChunkSection;

/** One arena, split into 16-cube sections in chunk order. No entity or match data is serialized. */
final class ArenaBlocks {
    // The original switch template also owns a six-block cap at (22..27,112,107).
    private static final int CAP = 8 * 8 * 5;
    static final int SECTIONS = CAP + 1;
    int size(int i) { return !fungus && i == CAP ? 6 : VOLUME; }
    private int local(int i, int n) { return !fungus && i == CAP ? 11 * 16 + 6 + n : n; }
    private static final int VOLUME = 4096;
    private record Tile(int[] states, Map<Integer, CompoundTag> entities) {}
    private final Tile[] tiles;
    private final boolean fungus;
    ArenaBlocks(){this(false);}
    ArenaBlocks(boolean fungus){
        this.fungus=fungus;
        tiles=new Tile[fungus ? 400 : SECTIONS];
    }
    int count(){return tiles.length;}
    static ArenaBlocks blankRim(){
        ArenaBlocks r=new ArenaBlocks(true);
        r.paletteId(net.minecraft.world.level.block.Blocks.AIR.defaultBlockState());
        Tile air=new Tile(new int[VOLUME],Map.of());
        java.util.Arrays.fill(r.tiles,air);
        return r;
    }
    boolean shared(int i){return x(i)<128 && z(i)<128 && y(i)<112;}
    private final List<BlockState> palette = new ArrayList<>();
    private final Map<BlockState, Integer> indices = new IdentityHashMap<>();

    private int x(int i) { return fungus ? (i/4%10)*16 : i == CAP ? 16 : i / 5 % 8 * 16; }
    private int z(int i) { return fungus ? (i/40)*16 : i == CAP ? 96 : i / 5 / 8 * 16; }
    private int y(int i) { return fungus ? 64+i%4*16 : i == CAP ? 112 : 32 + i % 5 * 16; }
    private static int index(BlockPos p) {
        return ((p.getY() & 15) << 8) | ((p.getZ() & 15) << 4) | (p.getX() & 15);
    }
    private int paletteId(BlockState state) {
        Integer id = indices.get(state);
        if (id != null) return id;
        int next = palette.size();
        indices.put(state, next);
        palette.add(state);
        return next;
    }
    void capture(ServerLevel level, int i) {
        LevelChunk chunk = level.getChunk(x(i) >> 4, z(i) >> 4);
        LevelChunkSection section = chunk.getSection(level.getSectionIndex(y(i)));
        int[] states = new int[size(i)];
        for (int n = 0; n < states.length; n++) {
            int j = local(i,n);
            states[n] = paletteId(section.getBlockState(j & 15, j >> 8, (j >> 4) & 15));
        }
        Map<Integer, CompoundTag> entities = new HashMap<>();
        for (var pos : chunk.getBlockEntitiesPos()) {
            if ((pos.getY() >> 4) != (y(i) >> 4)) continue;
            if (!fungus && i == CAP && (index(pos) < local(i,0) || index(pos) > local(i,5))) continue;
            BlockEntity entity = chunk.getBlockEntity(pos);
            if (entity != null) entities.put(index(pos), entity.saveWithId(level.registryAccess()));
        }
        tiles[i] = new Tile(states, entities);
    }
    // No block entities, POIs, fluids, drops, placement/removal or neighbour
    // behaviour. Air changes require rebuilding column heights and lighting.
    private static final java.util.Set<Block> TERRAIN = java.util.Set.of(
        Blocks.AIR,
        Blocks.STONE, Blocks.DEEPSLATE, Blocks.COBBLED_DEEPSLATE, Blocks.SMOOTH_BASALT,
        Blocks.ANDESITE, Blocks.GRANITE, Blocks.DIORITE, Blocks.TUFF, Blocks.CALCITE,
        Blocks.DRIPSTONE_BLOCK, Blocks.BLACKSTONE, Blocks.DIRT, Blocks.PACKED_ICE, Blocks.BLUE_ICE);

    boolean endsChunk(int i) {
        return fungus ? i % 4 == 3 : i < CAP && i % 5 == 4;
    }

    void finishChunk(ServerLevel level, int i) {
        int cx=x(i) >> 4, cz=z(i) >> 4;
        LevelChunk chunk=level.getChunk(cx,cz);
        // Prime scans the complete column, including lobby blocks above the arena.
        // A fully cleared column must start with the world's minimum height.
        var types=java.util.EnumSet.noneOf(Heightmap.Types.class);
        for (var entry : chunk.getHeightmaps()) {
            types.add(entry.getKey());
            java.util.Arrays.fill(entry.getValue().getRawData(), 0L);
        }
        Heightmap.primeHeightmaps(chunk,types);
        chunk.markUnsaved();
        level.getWorld().refreshChunk(cx,cz);
    }

    /** Resume within a tile after the per-tick budget expires. */
    int restore(ServerLevel level, int i, int start, long deadline, boolean switching) {
        int x = x(i), y = y(i), z = z(i);
        LevelChunk chunk = level.getChunk(x >> 4, z >> 4);
        LevelChunkSection section = chunk.getSection(level.getSectionIndex(y));
        Tile tile = tiles[i];
        var pos = new BlockPos.MutableBlockPos();
        boolean bulk = switching && (fungus || i != CAP);
        boolean empty = section.hasOnlyAir();
        int end = tile.states.length;
        for (int n = start; n < tile.states.length; n++) {
            int j = local(i,n);
            int dx = j & 15, dy = j >> 8, dz = (j >> 4) & 15;
            BlockState want = palette.get(tile.states[n]);
            BlockState have = section.getBlockState(dx, dy, dz);
            if (have != want || want.hasBlockEntity()) {
                pos.set(x+dx,y+dy,z+dz);
                if (have != want) {
                    if (have.hasBlockEntity() && have.getBlock() != want.getBlock()) {
                        Clearable.tryClear(level.getBlockEntity(pos));
                        level.removeBlockEntity(pos);
                    }
                    // Ordinary terrain needs heightmaps, lighting, block callbacks and saving,
                    // but no per-block packet or navigation update during a lobby switch.
                    if (bulk && TERRAIN.contains(have.getBlock()) && TERRAIN.contains(want.getBlock())) {
                        section.setBlockState(dx, dy, dz, want, false);
                    } else if (bulk && !have.hasBlockEntity() && !want.hasBlockEntity()
                            && !PoiTypes.hasPoi(have) && !PoiTypes.hasPoi(want)) {
                        chunk.setBlockState(pos, want, false);
                    } else {
                        level.setBlock(pos, want, Block.UPDATE_CLIENTS | Block.UPDATE_KNOWN_SHAPE | Block.UPDATE_SUPPRESS_DROPS);
                    }
                }
                CompoundTag saved = tile.entities.get(j);
                if (saved != null) {
                    BlockEntity entity = level.getBlockEntity(pos);
                    if (entity == null) throw new IllegalStateException("Missing block entity at " + pos);
                    if (!saved.equals(entity.saveWithId(level.registryAccess()))) {
                        entity.loadWithComponents(saved.copy(), level.registryAccess());
                        entity.setChanged();
                        level.sendBlockUpdated(pos, want, want, Block.UPDATE_CLIENTS);
                    }
                }
            }
            if ((n & 63) == 63 && System.nanoTime() >= deadline) {
                end=n+1;
                break;
            }
        }
        if (bulk && empty != section.hasOnlyAir()) {
            var source=level.getChunkSource();
            source.getLightEngine().updateSectionStatus(new BlockPos(x,y,z), section.hasOnlyAir());
            source.onSectionEmptinessChanged(x>>4,y>>4,z>>4,section.hasOnlyAir());
        }
        return end;
    }
    void save(Path file) throws IOException {
        CompoundTag root = new CompoundTag();
        root.putInt("format", 1);
        ListTag states = new ListTag();
        for (BlockState s : palette) states.add(NbtUtils.writeBlockState(s));
        root.put("palette", states);
        ListTag sections = new ListTag();
        for (Tile tile : tiles) {
            CompoundTag data = new CompoundTag(), entities = new CompoundTag();
            data.putIntArray("states", tile.states);
            tile.entities.forEach((p,t) -> entities.put(p.toString(), t));
            data.put("block_entities", entities);
            sections.add(data);
        }
        root.put("sections", sections);
        NbtIo.writeCompressed(root,file);
    }
    static ArenaBlocks read(Path file, ServerLevel level) throws IOException {
        CompoundTag root = NbtIo.readCompressed(file,NbtAccounter.create(256L << 20));
        var result = new ArenaBlocks(file.getFileName().toString().equals("fungus.nbt"));
        for (var entry : root.getList("palette", Tag.TAG_COMPOUND))
            result.palette.add(NbtUtils.readBlockState(level.registryAccess().lookupOrThrow(Registries.BLOCK), (CompoundTag)entry));
        var sections = root.getList("sections", Tag.TAG_COMPOUND);
        if (root.getInt("format") != 1 || sections.size() != result.count() || result.palette.isEmpty())
            throw new IOException("Invalid MineTide arena template: " + file);
        for (int i=0;i<result.count();i++) {
            var data=sections.getCompound(i);
            int[] values=data.getIntArray("states");
            if(values.length!=result.size(i)) throw new IOException("Incomplete arena section " + i);
            for(int id:values) if(id<0 || id>=result.palette.size()) throw new IOException("Invalid palette index");
            Map<Integer,CompoundTag> entities=new HashMap<>();
            var tags=data.getCompound("block_entities");
            for(String key:tags.getAllKeys()) entities.put(Integer.parseInt(key),tags.getCompound(key));
            result.tiles[i]=new Tile(values,entities);
        }
        return result;
    }
}
