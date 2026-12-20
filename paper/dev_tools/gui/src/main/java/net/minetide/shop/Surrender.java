package net.minetide.shop;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import net.kyori.adventure.text.Component;
import net.kyori.adventure.text.event.ClickEvent;
import net.kyori.adventure.text.format.NamedTextColor;
import org.bukkit.Server;
import org.bukkit.command.Command;
import org.bukkit.command.CommandSender;
import org.bukkit.command.TabExecutor;
import org.bukkit.entity.Player;
import org.bukkit.scoreboard.Objective;
import org.bukkit.scoreboard.Scoreboard;
import org.bukkit.scoreboard.Team;

final class Surrender implements TabExecutor {
    private static final String CYAN = "mt_north", ORANGE = "mt_east";
    private final Server server;
    private final Scoreboard board;
    private final Map<String, Vote> votes = new HashMap<>();

    private static final class Vote {
        final UUID id = UUID.randomUUID();
        final Map<UUID, Boolean> ballots = new HashMap<>();
        final int round, started;
        Vote(int round, int started) { this.round = round; this.started = started; }
    }

    Surrender(Server server, Scoreboard board) { this.server = server; this.board = board; }

    private int score(String objective, String entry) {
        Objective obj = board.getObjective(objective);
        return obj == null || !obj.getScore(entry).isScoreSet() ? -1 : obj.getScore(entry).getScore();
    }

    private boolean formal() {
        return score("mtg.match", "#phase") == 1 && score("mtg.match", "#practice") == 0;
    }

    private String side(Player p, int round) {
        var tags = p.getScoreboardTags();
        if (!tags.contains("mtg.kitted") || !tags.contains("mtg.play") || !tags.contains("mtg.member")
                || tags.contains("mtg.watch") || score("mtg.round", p.getName()) != round) return "";
        Team team = board.getEntryTeam(p.getName());
        return team == null ? "" : team.getName();
    }

    private List<? extends Player> roster(String team, int round) {
        return server.getOnlinePlayers().stream().filter(p -> team.equals(side(p, round))).toList();
    }

    private static String local(Player p, String zh, String en) {
        return p.locale().getLanguage().equals("zh") ? zh : en;
    }

    private void prompt(Player p, Vote vote, int yes, int needed) {
        String count = " (" + yes + "/" + needed + ") ";
        Component message = Component.text(local(p, "本队投降投票", "Team surrender vote") + count, NamedTextColor.GOLD);
        for (String choice : List.of("yes", "no")) {
            boolean agree = choice.equals("yes");
            String label = agree ? local(p, "[同意]", "[Yes]") : local(p, "[拒绝]", "[No]");
            message = message.append(Component.text(label + " ", agree ? NamedTextColor.GREEN : NamedTextColor.RED)
                    .clickEvent(ClickEvent.runCommand("/surrender " + choice + " " + vote.id)));
        }
        p.sendMessage(message);
    }

    @Override public boolean onCommand(CommandSender sender, Command command, String label, String[] args) {
        if (!(sender instanceof Player p)) { sender.sendMessage("Use /surrender in game."); return true; }
        int round = score("mtg.match", "#round");
        String team = side(p, round);
        if (!formal() || !(CYAN.equals(team) || ORANGE.equals(team))) {
            p.sendMessage(local(p, "只有正式对局的参赛者可以投降。", "Only competitors in a ranked match can surrender."));
            return true;
        }
        if (args.length > 2 || (args.length > 0 && !List.of("yes", "no").contains(args[0]))) {
            p.sendMessage("/surrender [yes|no]"); return true;
        }
        Vote vote = votes.get(team);
        if (vote != null && (vote.round != round || expired(vote))) {
            votes.remove(team); vote = null;
        }
        var players = roster(team, round);
        if (vote == null) {
            if (args.length > 0) {
                p.sendMessage(local(p, "当前没有本队投票。", "Your team has no active vote.")); return true;
            }
            vote = new Vote(round, server.getCurrentTick());
            votes.put(team, vote);
            vote.ballots.put(p.getUniqueId(), true);
            for (Player mate : players) mate.sendMessage(p.getName() + local(mate,
                    " 发起了投降投票（30 秒）。", " started a surrender vote (30 seconds)."));
        } else if (args.length == 0) {
            prompt(p, vote, yesCount(vote, players), players.size() / 2 + 1); return true;
        } else {
            if (args.length == 2 && !vote.id.toString().equals(args[1])) {
                p.sendMessage(local(p, "这次投票已结束。", "That vote has ended.")); return true;
            }
            vote.ballots.put(p.getUniqueId(), args[0].equals("yes"));
        }
        if (!resolve(team, vote, players)) {
            int yes = yesCount(vote, players);
            for (Player mate : players) prompt(mate, vote, yes, players.size() / 2 + 1);
        }
        return true;
    }

    private boolean expired(Vote vote) { return server.getCurrentTick() - vote.started >= 600; }

    private static int yesCount(Vote vote, List<? extends Player> players) {
        return (int) players.stream().filter(p -> Boolean.TRUE.equals(vote.ballots.get(p.getUniqueId()))).count();
    }

    private boolean resolve(String team, Vote vote, List<? extends Player> players) {
        if (players.isEmpty() || expired(vote)) {
            votes.remove(team);
            for (Player p : players) p.sendMessage(local(p, "投降投票超时，对局继续。", "Surrender vote expired. Play continues."));
        } else if (yesCount(vote, players) > players.size() / 2) {
            votes.clear();
            boolean cyan = CYAN.equals(team);
            for (Player p : server.getOnlinePlayers()) {
                if (p.getScoreboardTags().contains("mtg.member")) p.sendMessage(cyan
                        ? local(p, "青队投降，橙队获胜。", "Cyan surrendered. Orange wins.")
                        : local(p, "橙队投降，青队获胜。", "Orange surrendered. Cyan wins."));
            }
            server.dispatchCommand(server.getConsoleSender(), "minecraft:function mtgame:match/win_" + (cyan ? "east" : "north"));
        } else if (players.stream().allMatch(p -> vote.ballots.containsKey(p.getUniqueId()))) {
            votes.remove(team);
            for (Player p : players) p.sendMessage(local(p, "同意票未过半，对局继续。", "No majority for surrender. Play continues."));
        } else return false;
        return true;
    }

    void tick() {
        if (votes.isEmpty()) return;
        if (!formal()) { votes.clear(); return; }
        int round = score("mtg.match", "#round");
        for (String team : List.of(CYAN, ORANGE)) {
            Vote vote = votes.get(team);
            if (vote == null) continue;
            if (vote.round != round) votes.remove(team);
            else resolve(team, vote, roster(team, round));
        }
    }

    @Override public List<String> onTabComplete(CommandSender sender, Command command, String alias, String[] args) {
        return args.length == 1 ? List.of("yes", "no").stream().filter(s -> s.startsWith(args[0])).toList() : List.of();
    }
}
