package net.minetide.shop;

import java.util.List;
import org.bukkit.Material;

enum ShopPage {
    SPECIAL("地图特殊道具",31,Material.MINECART), HOME("商店"), FORGE("铁匠"),
    WEAPONS("武器", 20, Material.IRON_SWORD),
    ITEMS("道具", 22, Material.ENDER_PEARL),
    UPGRADES("升级", 24, Material.NETHERITE_UPGRADE_SMITHING_TEMPLATE);

    static final List<ShopPage> CATEGORIES = List.of(WEAPONS, ITEMS, UPGRADES, SPECIAL);
    static final int BACK_SLOT = 40;
    final String title;
    final int slot;
    final Material icon;

    ShopPage(String title) { this(title, -1, null); }
    ShopPage(String title, int slot, Material icon) {
        this.title = title;
        this.slot = slot;
        this.icon = icon;
    }

    ShopPage destination(int slot) {
        if (this == HOME) {
            for (ShopPage category : CATEGORIES) {
                if (category.slot == slot) return category;
            }
        } else if (this != FORGE && slot == BACK_SLOT) {
            return HOME;
        }
        return null;
    }
}
