package net.minetide.shop;

enum Station {
    NORTH_SHOP(1, "mt_north", "#north", "青队", false),
    EAST_SHOP(2, "mt_east", "#east", "橙队", false),
    NORTH_FORGE(11, "mt_north", "#north", "青队", true),
    EAST_FORGE(12, "mt_east", "#east", "橙队", true);

    final int code;
    final String team, account, teamName;
    final boolean forge;
    final String npcTag;

    Station(int code, String team, String account, String teamName, boolean forge) {
        this.code = code;
        this.team = team;
        this.account = account;
        this.teamName = teamName;
        this.forge = forge;
        npcTag = "station_" + account.substring(1) + (forge ? "_smith" : "_shop");
    }

    static Station fromCode(int code) {
        return switch (code) {
            case 1 -> NORTH_SHOP;
            case 2 -> EAST_SHOP;
            case 11 -> NORTH_FORGE;
            case 12 -> EAST_FORGE;
            default -> null;
        };
    }

    boolean allows(boolean overworld, String currentTeam, double distanceSquared) {
        return overworld && team.equals(currentTeam) && distanceSquared <= 36.0;
    }
}
