package net.minetide.shop;

import java.util.HashMap;
import java.util.Map;
import java.util.UUID;
import org.bukkit.GameMode;
import org.bukkit.Location;
import org.bukkit.Material;
import org.bukkit.NamespacedKey;
import org.bukkit.block.data.type.TrapDoor;
import org.bukkit.entity.Player;
import org.bukkit.event.EventHandler;
import org.bukkit.event.EventPriority;
import org.bukkit.event.Listener;
import org.bukkit.event.entity.PlayerDeathEvent;
import org.bukkit.event.player.PlayerMoveEvent;
import org.bukkit.event.player.PlayerQuitEvent;
import org.bukkit.event.player.PlayerTeleportEvent;
import org.bukkit.scoreboard.Scoreboard;

final class HiddenPassage implements Listener {
    private static final NamespacedKey OVERWORLD = NamespacedKey.minecraft("overworld");
    // The classic arena template has one hatch at (54,77,76), flush with the upper floor.
    private static final int X = 54, Z = 76, UPPER = 78, LOWER = 76;

    private record Crossing(int round, boolean descending) {}
    private final Map<UUID, Crossing> crossings = new HashMap<>();

    @EventHandler(priority = EventPriority.MONITOR, ignoreCancelled = true)
    public void onMove(PlayerMoveEvent event) {
        if (event instanceof PlayerTeleportEvent || !event.hasChangedPosition()) return;
        var player = event.getPlayer();
        var id = player.getUniqueId();
        Location from = event.getFrom(), to = event.getTo();
        double start = from.getY(), end = to.getY();
        if (from.getWorld() != to.getWorld() || !OVERWORLD.equals(to.getWorld().getKey())
                || Math.max(start, end) < LOWER || Math.min(start, end) > UPPER
                || !insideShaft(from, to)) {
            crossings.remove(id);
            return;
        }
        if (start == end) return;
        int round = eligibleRound(player);
        if (round < 0) {
            crossings.remove(id);
            return;
        }

        boolean descending = end < start;
        boolean enters = descending ? start >= UPPER && end < UPPER : start <= LOWER && end > LOWER;
        boolean leaves = descending ? start > LOWER && end <= LOWER : start < UPPER && end >= UPPER;
        // Check the physical door precisely while the feet cross its top face. Below
        // that face, a teammate may close it after a player has already dropped through.
        if ((descending && enters || !descending && leaves) && !openHatch(to)) {
            crossings.remove(id);
            return;
        }
        if (enters) crossings.put(id, new Crossing(round, descending));
        if (leaves) {
            var crossing = crossings.remove(id);
            if (crossing != null && crossing.round() == round && crossing.descending() == descending) {
                AchievementTiers.signal(player,"hidden_passage");
            }
        }
    }

    private static boolean openHatch(Location location) {
        var block = location.getWorld().getBlockAt(X, UPPER - 1, Z);
        return block.getType() == Material.WAXED_EXPOSED_COPPER_TRAPDOOR
                && block.getBlockData() instanceof TrapDoor hatch && hatch.isOpen();
    }

    // Test just the part of the movement segment between the two vertical boundaries.
    // This also handles a fast diagonal movement that crosses a boundary mid-packet.
    static boolean insideShaft(Location from, Location to) {
        double dy = to.getY() - from.getY();
        double first = 0, last = 1;
        if (dy != 0) {
            double a = (LOWER - from.getY()) / dy;
            double b = (UPPER - from.getY()) / dy;
            first = Math.max(0, Math.min(a, b));
            last = Math.min(1, Math.max(a, b));
        }
        return first <= last && insideAt(from, to, first) && insideAt(from, to, last);
    }

    private static boolean insideAt(Location from, Location to, double t) {
        double x = from.getX() + (to.getX() - from.getX()) * t;
        double z = from.getZ() + (to.getZ() - from.getZ()) * t;
        return x >= X && x < X + 1 && z >= Z && z < Z + 1;
    }

    private static int eligibleRound(Player player) {
        var tags = player.getScoreboardTags();
        if (player.isDead() || player.getGameMode() == GameMode.SPECTATOR
                || !tags.contains("mtg.member") || !tags.contains("mtg.play") || !tags.contains("mtg.kitted")
                || tags.contains("mtg.down") || tags.contains("mtg.watch")) return -1;
        var board = player.getServer().getScoreboardManager().getMainScoreboard();
        var team = board.getEntryTeam(player.getName());
        if (team == null || !(team.getName().equals("mt_north") || team.getName().equals("mt_east"))
                || score(board, "mt.maps", "#active") != 1 || score(board, "mtg.match", "#phase") != 1
                || score(board, "mtg.match", "#practice") != 0
                || score(board, "mtg.deaths", player.getName()) != 0) return -1;
        int round = score(board, "mtg.match", "#round");
        return score(board, "mtg.round", player.getName()) == round ? round : -1;
    }

    private static int score(Scoreboard board, String objective, String entry) {
        var obj = board.getObjective(objective);
        if (obj == null) return -1;
        var score = obj.getScore(entry);
        return score.isScoreSet() ? score.getScore() : -1;
    }

    @EventHandler(priority = EventPriority.MONITOR, ignoreCancelled = true)
    public void onTeleport(PlayerTeleportEvent event) {
        crossings.remove(event.getPlayer().getUniqueId());
    }

    @EventHandler(priority = EventPriority.MONITOR, ignoreCancelled = true)
    public void onDeath(PlayerDeathEvent event) {
        crossings.remove(event.getEntity().getUniqueId());
    }

    @EventHandler
    public void onQuit(PlayerQuitEvent event) {
        crossings.remove(event.getPlayer().getUniqueId());
    }
}
