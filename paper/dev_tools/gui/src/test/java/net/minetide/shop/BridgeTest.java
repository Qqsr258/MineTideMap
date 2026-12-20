package net.minetide.shop;

import java.io.InputStreamReader;
import java.net.InetSocketAddress;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.util.Objects;
import org.bukkit.event.inventory.ClickType;

public final class BridgeTest {
    private static void check(boolean value, String message) {
        if (!value) throw new AssertionError(message);
    }

    public static void main(String[] args) throws Exception {
        languagePack();
        for (ClickType type : ClickType.values()) {
            check(MenuLogic.plainLeft(type, true, false, 10, 54) == (type == ClickType.LEFT), "click type " + type);
        }
        check(!MenuLogic.plainLeft(ClickType.LEFT, false, false, 10, 54), "occupied cursor");
        check(!MenuLogic.plainLeft(ClickType.LEFT, true, true, 10, 54), "externally vetoed");
        check(!MenuLogic.plainLeft(ClickType.LEFT, true, false, 54, 54), "bottom inventory");
        check(!MenuLogic.plainLeft(ClickType.LEFT, true, false, -999, 54), "outside");
        for (int[] sample : new int[][]{{0, 0}, {1, 1}, {19, 19}, {63, 63}, {64, 64}, {65, 64}, {Integer.MAX_VALUE, 64}}) {
            check(MenuLogic.vaultStackAmount(sample[0]) == sample[1], "vault stack amount for " + sample[0]);
        }
        for (int code : new int[]{1,2,11,12}) {
            Station station = Station.fromCode(code);
            check(station != null && station.code == code, "station code");
            check(station.allows(true, station.team, 36.0), "range inclusive");
            check(!station.allows(true, station.team, 36.01), "outside station");
            check(!station.allows(false, station.team, 0.0), "other world");
            check(!station.allows(true, "unrelated", 0.0), "other team");
        }
        check(Station.fromCode(3) == null, "unrecognized station");
        check(MenuLogic.clearClosedView(1,1,0), "close own view");
        check(!MenuLogic.clearClosedView(1,2,0), "new different view");
        check(!MenuLogic.clearClosedView(1,1,1), "next same-code opening");
        try (var input = Objects.requireNonNull(BridgeTest.class.getResourceAsStream("/shop_catalog.json"));
             var reader = new InputStreamReader(input, StandardCharsets.UTF_8)) {
            Catalog catalog = Catalog.read(reader);
            check(catalog.actions(ShopPage.HOME).isEmpty(), "home has no purchasable slots");
            for (ShopPage page : ShopPage.CATEGORIES) {
                check(ShopPage.HOME.destination(page.slot) == page, "category navigation " + page);
                check(page.destination(ShopPage.BACK_SLOT) == ShopPage.HOME, "back navigation " + page);
                for (var row : catalog.actions(page)) {
                    if (page != ShopPage.ITEMS) {
                        check(catalog.action(page, 9 * (row.slot() / 9) + 8 - row.slot() % 9) != null,
                            "mirrored product slot for " + row.id());
                    }
                    check(catalog.action(page, row.priceSlot()) == null, "read-only price " + row.id());
                    if (row.buff()) check(catalog.action(page, row.statusSlot()) == null, "read-only status " + row.id());
                }
            }
            check(ShopPage.HOME.destination(19) == null && ShopPage.FORGE.destination(40) == null, "empty navigation");
            check(ShopPage.WEAPONS.icon == org.bukkit.Material.IRON_SWORD
                && ShopPage.ITEMS.icon == org.bukkit.Material.ENDER_PEARL
                && ShopPage.UPGRADES.icon == org.bukkit.Material.NETHERITE_UPGRADE_SMITHING_TEMPLATE, "category icons");
            check(catalog.shop().size() == 22, "number of products");
            check(catalog.shop().stream().noneMatch(row -> row.id().equals("reflect_scute")), "removed product");
            offer(catalog, ShopPage.ITEMS, 0, "steak", "cooked_beef", 3, "iron", 1);
            offer(catalog, ShopPage.ITEMS, 1, "apple", "golden_apple", 1, "gold", 1);
            offer(catalog, ShopPage.ITEMS, 2, "lever", "tripwire_hook", 2, "gold", 1);
            offer(catalog, ShopPage.ITEMS, 3, "wind_charge", "wind_charge", 1, "iron", 3);
            offer(catalog, ShopPage.ITEMS, 4, "recall", "paper", 1, "diamond", 2);
            offer(catalog, ShopPage.ITEMS, 5, "blink", "ender_eye", 1, "diamond", 1);
            offer(catalog, ShopPage.ITEMS, 6, "fishing_rod", "fishing_rod", 1, "iron", 3);
            offer(catalog, ShopPage.ITEMS, 7, "escape_potion", "splash_potion", 1, "gold", 3);
            for (int slot = 0; slot < 8; slot++) {
                check(catalog.action(ShopPage.ITEMS, slot).priceSlot() == slot + 9, "price below item " + slot);
            }
            for (int slot = 8; slot < 54; slot++) {
                check(catalog.action(ShopPage.ITEMS, slot) == null, "no item purchase at " + slot);
            }
            offer(catalog, ShopPage.WEAPONS, 10, "stone_axe", "stone_axe", 1, "gold", 2);
            offer(catalog, ShopPage.WEAPONS, 13, "crossbow", "crossbow", 1, "iron", 5);
            offer(catalog, ShopPage.WEAPONS, 15, "slow_arrow", "tipped_arrow", 10, "gold", 2);
            offer(catalog, ShopPage.WEAPONS, 16, "harm_arrow", "tipped_arrow", 6, "gold", 4);
            String[] upgrades = {"speed", "haste", "strength", "resistance", "vitality", "backpack", "smith_boost"};
            int[] prices = {3, 2, 3, 2, 5, 4, 5};
            for (int i = 0; i < upgrades.length; i++) {
                var row = catalog.action(ShopPage.UPGRADES, 10 + i);
                check(row.id().equals(upgrades[i]) && row.buff() && row.cost().equals(java.util.Map.of("diamond", prices[i])),
                    "team upgrade " + upgrades[i]);
                check(row.priceSlot() == 19 + i && row.statusSlot() == 28 + i, "stacked upgrade indicators");
            }
            check(catalog.shopResources().stream().map(Catalog.Entry::id).toList()
                    .equals(java.util.List.of("iron", "gold", "diamond")), "visible shop balances");
            for (int i = 0; i < 3; i++) check(catalog.shopResources().get(i).slot() == 48 + i, "centered shop balances");
            check(catalog.forgeResources().stream().anyMatch(row -> row.id().equals("emerald") && row.slot() == 52), "forge emerald bank");
            check(catalog.action(ShopPage.FORGE, 14).id().equals("diamond"), "forge action");
            check(catalog.action(ShopPage.FORGE, 31).id().equals("collect"), "forge collection slot");
        }
        System.out.println("PASS click variants, cursor, bounds, ownership, range, session replacement, catalog slots and price");
    }

    private static void offer(Catalog catalog, ShopPage page, int slot, String id, String icon, int quantity, String currency, int price) {
        var row = catalog.action(page, slot);
        check(row != null && row.id().equals(id) && row.icon().equals(icon) && row.amount() == quantity
            && row.cost().equals(java.util.Map.of(currency, price)), "offer " + id);
    }

    private static void languagePack() throws Exception {
        var stick = (net.kyori.adventure.text.TranslatableComponent) ShopText.phrase("速度击退棒");
        check(stick.key().equals("minetide.text.c6cba0abec7d") && "速度击退棒".equals(stick.fallback()), "shared language key");
        byte[] payload = "abc".getBytes(StandardCharsets.UTF_8);
        try (var pack = new LanguagePack(payload, "127.0.0.1", 0, "")) {
            String url = pack.url(InetSocketAddress.createUnresolved("127.0.0.1", 25565));
            check(url.endsWith("/minetide/a9993e364706816aba3e25717850c26c9cd0d89d.zip"), "content-addressed URL");
            check(pack.url(InetSocketAddress.createUnresolved("::1", 25565)).startsWith("http://[::1]:"), "IPv6 URL");
            try (HttpClient client = HttpClient.newHttpClient()) {
                var response = client.send(HttpRequest.newBuilder(URI.create(url)).build(), HttpResponse.BodyHandlers.ofByteArray());
                check(response.statusCode() == 200 && java.util.Arrays.equals(response.body(), payload), "download bytes");
                for (String suffix : new String[]{"/other", "?file=other"}) {
                    check(client.send(HttpRequest.newBuilder(URI.create(url + suffix)).build(),
                            HttpResponse.BodyHandlers.discarding()).statusCode() == 404, "exact URL only");
                }
                var post = HttpRequest.newBuilder(URI.create(url)).POST(HttpRequest.BodyPublishers.noBody()).build();
                check(client.send(post, HttpResponse.BodyHandlers.discarding()).statusCode() == 405, "read-only endpoint");
            }
        }
        String cdn = "https://example.com/minetide.zip";
        try (var pack = new LanguagePack(payload, "127.0.0.1", 0, cdn)) {
            check(pack.url(null).equals(cdn), "external URL override");
        }
        System.out.println("PASS language key, Chinese fallback, pack bytes, hash, IPv6, immutable URL and external URL");
    }
}
