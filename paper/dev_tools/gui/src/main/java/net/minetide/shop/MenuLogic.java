package net.minetide.shop;

import org.bukkit.event.inventory.ClickType;

final class MenuLogic {
    private MenuLogic() {}

    static int vaultStackAmount(int balance) {
        return Math.clamp(balance, 0, 64);
    }

    static boolean plainLeft(ClickType click, boolean emptyCursor, boolean vetoed, int rawSlot, int topSize) {
        return !vetoed && emptyCursor && click == ClickType.LEFT && rawSlot >= 0 && rawSlot < topSize;
    }

    static boolean clearClosedView(int closedCode, int viewCode, int nextRequest) {
        return nextRequest == 0 && closedCode == viewCode;
    }
}
