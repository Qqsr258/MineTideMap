package net.minetide.shop;

import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import java.io.Reader;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

record Catalog(List<Entry> shop, List<Entry> forge, List<Entry> shopResources, List<Entry> forgeResources) {
    record Entry(String id, int slot, String icon, String name, List<String> lore,
                 Map<String,Integer> cost, boolean buff, int amount, Integer iconColor, ShopPage page) {
        int priceSlot() { return slot + 9; }
        int statusSlot() { return slot + 18; }
    }

    static Catalog read(Reader reader) {
        JsonObject document = JsonParser.parseReader(reader).getAsJsonObject();
        var catalog = new Catalog(rows(document, "shop", "slot"), rows(document, "forge", "slot"),
            rows(document, "resources", "slot"), rows(document, "resources", "forge_slot"));
        for (ShopPage page : ShopPage.values()) {
            boolean smith = page == ShopPage.FORGE;
            Set<String> currencies = new HashSet<>();
            Set<Integer> occupied = new HashSet<>();
            if (page == ShopPage.HOME) ShopPage.CATEGORIES.forEach(category -> occupied.add(category.slot));
            else if (!smith) occupied.add(ShopPage.BACK_SLOT);
            for (Entry row : catalog.resources(smith)) {
                currencies.add(row.id);
                occupy(occupied, row.slot, row.id);
            }
            for (Entry row : catalog.actions(page)) {
                if (!currencies.containsAll(row.cost.keySet()) || (!smith && row.cost.size() != 1))
                    throw new IllegalArgumentException("Invalid currency for " + row.id);
                occupy(occupied, row.slot, row.id);
                if (!smith) occupy(occupied, row.priceSlot(), row.id);
                if (row.buff != (page == ShopPage.UPGRADES))
                    throw new IllegalArgumentException("Invalid upgrade page for " + row.id);
                if (row.buff) occupy(occupied, row.statusSlot(), row.id);
            }
        }
        return catalog;
    }

    private static void occupy(Set<Integer> occupied, int slot, String id) {
        if (slot < 0 || slot >= 54 || !occupied.add(slot))
            throw new IllegalArgumentException("Invalid or repeated slot " + slot + " for " + id);
    }

    private static List<Entry> rows(JsonObject document, String section, String slotField) {
        var rows = new ArrayList<Entry>();
        Set<String> ids = new HashSet<>();
        for (JsonElement element : document.getAsJsonArray(section)) {
            JsonObject row = element.getAsJsonObject();
            String id = row.get("id").getAsString();
            if (section.equals("resources") && !row.has(slotField)) continue;
            int slot = row.get(slotField).getAsInt();
            if (!id.matches("[a-z0-9_]+") || !ids.add(id)) {
                throw new IllegalArgumentException("Invalid or repeated " + section + " entry: " + id + " / " + slot);
            }
            ShopPage page = null;
            if (section.equals("shop")) {
                page = ShopPage.valueOf(row.get("page").getAsString().toUpperCase(Locale.ROOT));
                if (!ShopPage.CATEGORIES.contains(page)) throw new IllegalArgumentException("Invalid page for " + id);
            }
            var lore = new ArrayList<String>();
            row.getAsJsonArray("lore").forEach(line -> lore.add(line.getAsString()));
            var cost = new LinkedHashMap<String,Integer>();
            if (row.has("cost")) {
                row.getAsJsonObject("cost").asMap().forEach((resource, price) -> {
                    int quantity = price.getAsInt();
                    if (quantity <= 0) throw new IllegalArgumentException("Invalid cost for " + id);
                    cost.put(resource, quantity);
                });
            }
            int amount = row.has("amount") ? row.get("amount").getAsInt() : 1;
            if (amount < 1 || amount > 99) throw new IllegalArgumentException("Invalid amount for " + id);
            rows.add(new Entry(id, slot, row.get("icon").getAsString(), row.get("name").getAsString(),
                List.copyOf(lore), Map.copyOf(cost), row.has("buff") && row.get("buff").getAsBoolean(), amount,
                row.has("icon_color") ? row.get("icon_color").getAsInt() : null, page));
        }
        return List.copyOf(rows);
    }

    List<Entry> actions(ShopPage page) {
        if (page == ShopPage.FORGE) return forge;
        return shop.stream().filter(row -> row.page == page).toList();
    }
    List<Entry> resources(boolean smith) { return smith ? forgeResources : shopResources; }

    Entry action(ShopPage page, int slot) {
        for (Entry row : actions(page)) {
            if (row.slot == slot) return row;
        }
        return null;
    }
}
