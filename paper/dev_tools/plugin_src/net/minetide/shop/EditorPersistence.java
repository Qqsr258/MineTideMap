package net.minetide.shop;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.bukkit.Bukkit;
import org.bukkit.GameMode;
import org.bukkit.NamespacedKey;
import org.bukkit.World;
import org.bukkit.block.Block;
import org.bukkit.block.BlockFace;
import org.bukkit.block.BlockState;
import org.bukkit.block.data.Bisected;
import org.bukkit.block.data.BlockData;
import org.bukkit.block.data.MultipleFacing;
import org.bukkit.block.data.type.Stairs;
import org.bukkit.block.data.type.Wall;
import org.bukkit.entity.Player;
import org.bukkit.event.block.BlockBreakEvent;
import org.bukkit.event.block.BlockMultiPlaceEvent;
import org.bukkit.event.block.BlockPlaceEvent;
import org.bukkit.event.player.PlayerBucketEmptyEvent;
import org.bukkit.event.player.PlayerBucketFillEvent;
import org.bukkit.scoreboard.Objective;
import org.bukkit.scoreboard.Score;
import org.bukkit.scoreboard.Scoreboard;

/**
 * Automatically records Creative-mode block edits inside the MineTide arena envelope
 * (-32..159, 32..126, -32..159) per active map into
 * {@code mtgame/function/maps/<slug>/arena/custom_edits.mcfunction}, and replays
 * them instantaneously in-memory whenever the arena is rebuilt or reset.
 */
final class EditorPersistence {
    private static final NamespacedKey OVERWORLD = NamespacedKey.minecraft("overworld");
    private static final int MIN_X = -32;
    private static final int MAX_X = 159;
    private static final int MIN_Y = 32;
    private static final int MAX_Y = 126;
    private static final int MIN_Z = -32;
    private static final int MAX_Z = 159;

    private static final BlockFace[] FACES = {
        BlockFace.NORTH, BlockFace.SOUTH, BlockFace.EAST, BlockFace.WEST, BlockFace.UP, BlockFace.DOWN
    };

    private static final Pattern ENTRY_PAT = Pattern.compile(
        "\"map_id\"\\s*:\\s*(\\d+)[\\s\\S]*?\"slug\"\\s*:\\s*\"([a-z0-9_]+)\""
    );
    private static final Pattern SETBLOCK_PAT = Pattern.compile(
        "^setblock\\s+(-?\\d+)\\s+(-?\\d+)\\s+(-?\\d+)\\s+(.+)$"
    );

    private final MineTideShop plugin;
    private final Path serverRoot;
    private final Map<Integer, String> mapSlugs = new HashMap<>();
    private final Map<Integer, LinkedHashMap<Long, String>> editsByMap = new HashMap<>();
    private final Set<Integer> dirtyMaps = new HashSet<>();
    private int flushCountdown = 0;

    EditorPersistence(MineTideShop plugin) {
        this.plugin = plugin;
        Path wc = plugin.getServer().getWorldContainer().toPath().toAbsolutePath().normalize();
        this.serverRoot = Files.exists(wc.resolve("MineTide")) ? wc : Paths.get(".").toAbsolutePath().normalize();
        reloadRegistryAndDiskEdits();
    }

    static long pack(int x, int y, int z) {
        return (((long) (x + 2048) & 0xFFFL) << 24)
            | (((long) (y + 512) & 0xFFFL) << 12)
            | ((long) (z + 2048) & 0xFFFL);
    }

    static int unpackX(long k) {
        return (int) ((k >>> 24) & 0xFFFL) - 2048;
    }

    static int unpackY(long k) {
        return (int) ((k >>> 12) & 0xFFFL) - 512;
    }

    static int unpackZ(long k) {
        return (int) (k & 0xFFFL) - 2048;
    }

    static boolean inEnvelope(int x, int y, int z) {
        return x >= MIN_X && x <= MAX_X && y >= MIN_Y && y <= MAX_Y && z >= MIN_Z && z <= MAX_Z;
    }

    private void reloadRegistryAndDiskEdits() {
        mapSlugs.put(1, "classic");
        mapSlugs.put(2, "shaft");
        mapSlugs.put(3, "reactor");
        mapSlugs.put(4, "cryolab");
        mapSlugs.put(5, "collider");

        Path regPath = serverRoot.resolve("dev_tools").resolve("map_registry.json");
        if (Files.isRegularFile(regPath)) {
            try {
                String json = Files.readString(regPath, StandardCharsets.UTF_8);
                Matcher m = ENTRY_PAT.matcher(json);
                while (m.find()) {
                    int id = Integer.parseInt(m.group(1));
                    String slug = m.group(2);
                    mapSlugs.put(id, slug);
                }
            } catch (Exception e) {
                plugin.getLogger().warning("Could not parse map_registry.json: " + e.getMessage());
            }
        }

        for (Map.Entry<Integer, String> entry : mapSlugs.entrySet()) {
            int mapId = entry.getKey();
            Path file = customEditsPath(entry.getValue());
            LinkedHashMap<Long, String> mapEdits = new LinkedHashMap<>();
            if (Files.isRegularFile(file)) {
                try {
                    for (String raw : Files.readAllLines(file, StandardCharsets.UTF_8)) {
                        String line = raw.trim();
                        if (line.isEmpty() || line.startsWith("#")) {
                            continue;
                        }
                        Matcher sm = SETBLOCK_PAT.matcher(line);
                        if (sm.matches()) {
                            int x = Integer.parseInt(sm.group(1));
                            int y = Integer.parseInt(sm.group(2));
                            int z = Integer.parseInt(sm.group(3));
                            String state = sm.group(4).trim();
                            if (inEnvelope(x, y, z)) {
                                mapEdits.put(pack(x, y, z), state);
                            }
                        }
                    }
                } catch (IOException e) {
                    plugin.getLogger().warning("Failed reading " + file + ": " + e.getMessage());
                }
            }
            editsByMap.put(mapId, mapEdits);
        }
    }

    private Path customEditsPath(String slug) {
        return serverRoot.resolve("MineTide")
            .resolve("datapacks")
            .resolve("minetide_npcs")
            .resolve("data")
            .resolve("mtgame")
            .resolve("function")
            .resolve("maps")
            .resolve(slug)
            .resolve("arena")
            .resolve("custom_edits.mcfunction");
    }

    private int getScore(String objectiveName, String holder) {
        Scoreboard board = plugin.getServer().getScoreboardManager().getMainScoreboard();
        Objective obj = board.getObjective(objectiveName);
        if (obj == null) {
            return 0;
        }
        Score sc = obj.getScore(holder);
        return sc.isScoreSet() ? sc.getScore() : 0;
    }

    private void setScore(String objectiveName, String holder, int value) {
        Scoreboard board = plugin.getServer().getScoreboardManager().getMainScoreboard();
        Objective obj = board.getObjective(objectiveName);
        if (obj != null) {
            obj.getScore(holder).setScore(value);
        }
    }

    private int resolveEditableMap(Player player, World world) {
        if (player == null || player.getGameMode() != GameMode.CREATIVE) {
            return -1;
        }
        if (world == null || !OVERWORLD.equals(world.getKey())) {
            return -1;
        }
        if (getScore("mt.maps", "#build") > 0) {
            return -1;
        }
        int phase = getScore("mtg.match", "#phase");
        int practice = getScore("mtg.match", "#practice");
        if (phase != 0 && practice != 1) {
            return -1;
        }
        int active = getScore("mt.maps", "#active");
        if (active <= 0) {
            active = 1;
        }
        if (!mapSlugs.containsKey(active)) {
            reloadRegistryAndDiskEdits();
            if (!mapSlugs.containsKey(active)) {
                return -1;
            }
        }
        return active;
    }

    private static boolean isConnectable(BlockData bd) {
        return bd instanceof Stairs
            || bd instanceof Wall
            || bd instanceof MultipleFacing
            || bd instanceof Bisected;
    }

    private void scheduleCapture(int mapId, World world, List<Block> primary) {
        List<int[]> primaryCoords = new ArrayList<>(primary.size());
        Set<Long> primarySet = new HashSet<>();
        Map<Long, String> neighborBefore = new LinkedHashMap<>();

        for (Block b : primary) {
            if (b != null && inEnvelope(b.getX(), b.getY(), b.getZ())) {
                long k = pack(b.getX(), b.getY(), b.getZ());
                if (primarySet.add(k)) {
                    primaryCoords.add(new int[]{b.getX(), b.getY(), b.getZ()});
                }
            }
        }
        if (primaryCoords.isEmpty()) {
            return;
        }

        for (int[] c : primaryCoords) {
            Block center = world.getBlockAt(c[0], c[1], c[2]);
            for (BlockFace face : FACES) {
                Block nb = center.getRelative(face);
                if (inEnvelope(nb.getX(), nb.getY(), nb.getZ())) {
                    long nk = pack(nb.getX(), nb.getY(), nb.getZ());
                    if (!primarySet.contains(nk) && !neighborBefore.containsKey(nk)) {
                        neighborBefore.put(nk, nb.getBlockData().getAsString(true));
                    }
                }
            }
        }

        plugin.getServer().getScheduler().runTask(plugin, () -> {
            if (getScore("mt.maps", "#build") > 0) {
                return;
            }
            LinkedHashMap<Long, String> mapEdits = editsByMap.computeIfAbsent(mapId, k -> new LinkedHashMap<>());
            for (int[] c : primaryCoords) {
                Block b = world.getBlockAt(c[0], c[1], c[2]);
                long k = pack(c[0], c[1], c[2]);
                String state = b.getBlockData().getAsString(true);
                mapEdits.remove(k);
                mapEdits.put(k, state);
            }
            for (Map.Entry<Long, String> entry : neighborBefore.entrySet()) {
                long nk = entry.getKey();
                int nx = unpackX(nk);
                int ny = unpackY(nk);
                int nz = unpackZ(nk);
                Block nb = world.getBlockAt(nx, ny, nz);
                BlockData nbd = nb.getBlockData();
                String after = nbd.getAsString(true);
                if (!after.equals(entry.getValue()) || isConnectable(nbd)) {
                    if (!after.equals(entry.getValue()) || mapEdits.containsKey(nk) || !nb.getType().isAir()) {
                        if (!after.equals(entry.getValue()) || isConnectable(nbd)) {
                            mapEdits.remove(nk);
                            mapEdits.put(nk, after);
                        }
                    }
                }
            }
            dirtyMaps.add(mapId);
            flushCountdown = 10;
        });
    }

    void handlePlace(BlockPlaceEvent event) {
        int mapId = resolveEditableMap(event.getPlayer(), event.getBlockPlaced().getWorld());
        if (mapId < 0) {
            return;
        }
        List<Block> blocks = new ArrayList<>(2);
        blocks.add(event.getBlockPlaced());
        if (event instanceof BlockMultiPlaceEvent multi) {
            for (BlockState st : multi.getReplacedBlockStates()) {
                blocks.add(st.getBlock());
            }
        }
        scheduleCapture(mapId, event.getBlockPlaced().getWorld(), blocks);
    }

    void handleBreak(BlockBreakEvent event) {
        int mapId = resolveEditableMap(event.getPlayer(), event.getBlock().getWorld());
        if (mapId < 0) {
            return;
        }
        scheduleCapture(mapId, event.getBlock().getWorld(), List.of(event.getBlock()));
    }

    void handleBucketEmpty(PlayerBucketEmptyEvent event) {
        int mapId = resolveEditableMap(event.getPlayer(), event.getBlock().getWorld());
        if (mapId < 0) {
            return;
        }
        scheduleCapture(mapId, event.getBlock().getWorld(), List.of(event.getBlock(), event.getBlockClicked()));
    }

    void handleBucketFill(PlayerBucketFillEvent event) {
        int mapId = resolveEditableMap(event.getPlayer(), event.getBlock().getWorld());
        if (mapId < 0) {
            return;
        }
        scheduleCapture(mapId, event.getBlock().getWorld(), List.of(event.getBlock(), event.getBlockClicked()));
    }

    private void flushMapToDisk(int mapId) {
        String slug = mapSlugs.get(mapId);
        if (slug == null) {
            return;
        }
        Path path = customEditsPath(slug);
        LinkedHashMap<Long, String> mapEdits = editsByMap.get(mapId);
        StringBuilder sb = new StringBuilder();
        sb.append("# Auto-generated Creative Editor block patches for map ").append(mapId).append(" (").append(slug).append(")\n");
        if (mapEdits != null && !mapEdits.isEmpty()) {
            for (Map.Entry<Long, String> e : mapEdits.entrySet()) {
                long k = e.getKey();
                sb.append("setblock ")
                  .append(unpackX(k)).append(' ')
                  .append(unpackY(k)).append(' ')
                  .append(unpackZ(k)).append(' ')
                  .append(e.getValue()).append('\n');
            }
        }
        try {
            Files.createDirectories(path.getParent());
            Files.writeString(path, sb.toString(), StandardCharsets.UTF_8);
        } catch (IOException ex) {
            plugin.getLogger().warning("Failed writing custom_edits for " + slug + ": " + ex.getMessage());
        }
    }

    void flushAllDirty() {
        if (dirtyMaps.isEmpty()) {
            return;
        }
        for (int mapId : new ArrayList<>(dirtyMaps)) {
            flushMapToDisk(mapId);
        }
        dirtyMaps.clear();
    }

    private void applyEditsToWorld(int mapId) {
        LinkedHashMap<Long, String> mapEdits = editsByMap.get(mapId);
        if (mapEdits == null || mapEdits.isEmpty()) {
            return;
        }
        World overworld = plugin.getServer().getWorld(OVERWORLD);
        if (overworld == null) {
            return;
        }
        for (Map.Entry<Long, String> e : mapEdits.entrySet()) {
            long k = e.getKey();
            int x = unpackX(k);
            int y = unpackY(k);
            int z = unpackZ(k);
            if (!inEnvelope(x, y, z)) {
                continue;
            }
            try {
                BlockData bd = Bukkit.createBlockData(e.getValue());
                overworld.getBlockAt(x, y, z).setBlockData(bd, false);
            } catch (IllegalArgumentException ignored) {
            }
        }
    }

    private void clearEditsForMap(int mapId) {
        LinkedHashMap<Long, String> mapEdits = editsByMap.get(mapId);
        if (mapEdits != null) {
            mapEdits.clear();
        }
        dirtyMaps.remove(mapId);
        flushMapToDisk(mapId);
    }

    void tick() {
        if (getScore("mtg.match", "#apply_edits") == 1) {
            setScore("mtg.match", "#apply_edits", 0);
            int active = getScore("mt.maps", "#active");
            if (active >= 1) {
                applyEditsToWorld(active);
            }
        }
        if (getScore("mtg.match", "#clear_edits") == 1) {
            setScore("mtg.match", "#clear_edits", 0);
            int active = getScore("mt.maps", "#active");
            if (active >= 1) {
                clearEditsForMap(active);
            }
        }
        if (flushCountdown > 0) {
            flushCountdown--;
            if (flushCountdown == 0) {
                flushAllDirty();
            }
        }
    }
}
