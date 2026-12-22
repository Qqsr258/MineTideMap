package net.minetide.shop;

import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.UUID;
import net.kyori.adventure.text.Component;
import net.kyori.adventure.text.format.NamedTextColor;
import net.kyori.adventure.text.format.TextDecoration;
import org.bukkit.Bukkit;
import org.bukkit.GameMode;
import org.bukkit.Location;
import org.bukkit.Material;
import org.bukkit.NamespacedKey;
import org.bukkit.entity.AbstractArrow;
import org.bukkit.entity.Entity;
import org.bukkit.entity.Player;
import org.bukkit.entity.Villager;
import org.bukkit.entity.Warden;
import org.bukkit.event.EventHandler;
import org.bukkit.event.EventPriority;
import org.bukkit.event.Listener;
import org.bukkit.event.entity.EntityDamageByEntityEvent;
import org.bukkit.event.entity.ProjectileHitEvent;
import org.bukkit.event.inventory.InventoryClickEvent;
import org.bukkit.event.inventory.InventoryCloseEvent;
import org.bukkit.event.inventory.InventoryCreativeEvent;
import org.bukkit.event.inventory.InventoryDragEvent;
import org.bukkit.event.player.PlayerJoinEvent;
import org.bukkit.event.player.PlayerQuitEvent;
import org.bukkit.inventory.Inventory;
import org.bukkit.inventory.InventoryHolder;
import org.bukkit.inventory.InventoryView;
import org.bukkit.inventory.ItemFlag;
import org.bukkit.inventory.ItemStack;
import org.bukkit.inventory.meta.ItemMeta;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.scoreboard.Objective;
import org.bukkit.scoreboard.Score;
import org.bukkit.scoreboard.Scoreboard;
import org.bukkit.scoreboard.Team;

public final class MineTideShop extends JavaPlugin implements Listener {
    private final Map<UUID,Menu> menus = new HashMap<>();
    private final Map<String,Material> materials = new HashMap<>();
    private Scoreboard board;
    private AchievementTiers achievementTiers;
    private JournalEvents journal;
    private Catalog catalog;
    private LanguagePack languagePack;
    private int phase;

    private static final class Menu implements InventoryHolder {
        final UUID owner;
        final Station station;
        final ShopPage page;
        final Inventory inventory;
        Display display;

        Menu(Player player, Station station, ShopPage page) {
            owner = player.getUniqueId();
            this.station = station;
            this.page = page;
            inventory = Bukkit.createInventory(this, 54, ShopText.phrase(page.title));
        }

        @Override public Inventory getInventory() { return inventory; }
    }

    private record Display(Map<String,Integer> funds, Set<String> owned, int jobWing, boolean readyToCollect) {}

    private ArenaEditor arenaEditor;
    private LobbyArena lobbyArena;
    private StationGallery gallery;
    private StationTransit transit;
    private StationDescent descent;
    private StationStash stash;
    private StationSigns signs;
    @Override public void onEnable() {
        try (var input = Objects.requireNonNull(getResource("shop_catalog.json"), "Missing shop_catalog.json");
             var reader = new InputStreamReader(input, StandardCharsets.UTF_8)) {
            catalog = Catalog.read(reader);
        } catch (IOException error) {
            throw new IllegalStateException("Could not read shop_catalog.json", error);
        }
        for (var section : List.of(catalog.shop(), catalog.forge(), catalog.shopResources(), catalog.forgeResources())) {
            for (Catalog.Entry row : section) {
                Material material = Material.matchMaterial(row.icon());
                if (material == null || material.isAir() || !material.isItem()) {
                    throw new IllegalArgumentException("Invalid shop icon " + row.icon());
                }
                materials.put(row.icon(), material);
            }
        }
        board = getServer().getScoreboardManager().getMainScoreboard();
        var fungus=new FungusGame(this,board);
        getServer().getPluginManager().registerEvents(new ReactorGame(board,fungus),this);
        new BurdenRules(this,board);
        lobbyArena = new LobbyArena(this, board);
        achievementTiers = new AchievementTiers(this, board);
        journal = new JournalEvents(this,board,achievementTiers,fungus);
        gallery = new StationGallery(this, board, achievementTiers);
        transit = new StationTransit(this, board);
        signs = new StationSigns(this);
        var hub = new StationHub(this, board, lobbyArena, gallery);
        descent = new StationDescent(this,hub);
        stash = new StationStash(this,hub);
        var hotbar = new StationHotbar(this, hub, board);
        getServer().getPluginManager().registerEvents(lobbyArena, this);
        getServer().getScheduler().runTaskTimer(this, lobbyArena::tick, 1L, 1L);
        Surrender surrender = new Surrender(getServer(), board);
        Objects.requireNonNull(getCommand("surrender")).setExecutor(surrender);
        getServer().getScheduler().runTaskTimer(this, surrender::tick, 1L, 1L);
        saveDefaultConfig();
        try { arenaEditor = new ArenaEditor(this); }
        catch (IOException error) { throw new IllegalStateException("Cannot open arena templates", error); }
        try {
            DisplayLanguage.register(this);
            languagePack = LanguagePack.load(this);
            if (languagePack != null) getServer().getOnlinePlayers().forEach(languagePack::offer);
        } catch (IOException | IllegalArgumentException error) {
            getLogger().warning("Could not offer the MineTide language pack: " + error.getMessage());
        }
        getServer().getPluginManager().registerEvents(this, this);
        getServer().getPluginManager().registerEvents(new BaseRecovery(), this);

        getServer().getPluginManager().registerEvents(new ButtonActivation(), this);
        getServer().getPluginManager().registerEvents(new HiddenPassage(), this);
        getServer().getPluginManager().registerEvents(new BattleDamage(getServer()), this);
        getServer().getPluginManager().registerEvents(new CargoDamage(), this);
        getServer().getPluginManager().registerEvents(new GateWindDistance(this), this);
        getServer().getPluginManager().registerEvents(new AnvilInteraction(this), this);
        getServer().getPluginManager().registerEvents(new TeamMarker(hotbar), this);
        getServer().getPluginManager().registerEvents(new WaveArchers(), this);
        if (getServer().getMinecraftVersion().equals("1.21.4")) {
            getServer().getPluginManager().registerEvents(new WavePhysics(), this);
        }
        set("mtn.sys", "#gui", 60);
        getServer().getScheduler().runTaskTimer(this, this::tick, 1L, 1L);
    }

    @Override public void onDisable() {
        if (descent != null) descent.close();
        if (stash != null) stash.close();
        if (signs != null) signs.close();
        if (transit != null) transit.close();
        if (gallery != null) gallery.close();
        if (achievementTiers != null) achievementTiers.close();
        if (lobbyArena != null) lobbyArena.close();
        if (arenaEditor != null) arenaEditor.close();
        if (languagePack != null) languagePack.close();
        if (board == null) return;
        for (Player player : getServer().getOnlinePlayers()) {
            Menu menu = menus.get(player.getUniqueId());
            if (menu != null) close(player, menu);
        }
        menus.clear();
        set("mtn.sys", "#gui", 0);
    }

    private int score(String name, String entry) {
        Objective objective = board.getObjective(name);
        if (objective == null) return 0;
        Score value = objective.getScore(entry);
        return value.isScoreSet() ? value.getScore() : 0;
    }

    private void set(String name, String entry, int value) {
        Objective objective = board.getObjective(name);
        if (objective != null) objective.getScore(entry).setScore(value);
    }

    private static Menu holder(InventoryView view) {
        return view.getTopInventory().getHolder(false) instanceof Menu menu ? menu : null;
    }

    private boolean eligible(Player player, Station station) {
        if (!player.isOnline() || player.isDead() || player.getGameMode() == GameMode.SPECTATOR) return false;
        Location location = player.getLocation();
        Team team = board.getEntryTeam(player.getName());
        if (team == null || !ArenaDistricts.arena(player.getWorld())) return false;
        return !player.getWorld().getNearbyEntities(location, 6, 6, 6, entity ->
            entity instanceof Villager && entity.getScoreboardTags().contains(station.npcTag)
            && station.allows(true, team.getName(), entity.getLocation().distanceSquared(location))).isEmpty();
    }

    private void tick() {
        if (phase == 0) set("mtn.sys", "#gui", 60);
        boolean refresh = phase % 10 == 0;
        phase = (phase + 1) % 20;
        getServer().getOnlinePlayers().forEach(achievementTiers::refresh);
        Objective requests = board.getObjective("mtn.open");
        if (requests == null && menus.isEmpty()) return;
        for (Player player : getServer().getOnlinePlayers()) {
            String name = player.getName();

            int request = score("mtn.open", name);
            if (request != 0) {
                set("mtn.open", name, 0);
                Station station = Station.fromCode(request);
                if (station != null && score("mtn.view", name) == request && eligible(player, station)) {
                    open(player, station, station.forge ? ShopPage.FORGE : ShopPage.HOME);
                } else if (score("mtn.view", name) == request) {
                    set("mtn.view", name, 0);
                }
            }
            Menu menu = menus.get(player.getUniqueId());
            Menu visible = holder(player.getOpenInventory());
            if (menu == null) {
                if (visible != null) player.closeInventory();
                continue;
            }
            if (menu != visible || !validSession(player, menu)) {
                close(player, menu);
            } else if (refresh) {
                render(player, menu);
            }
        }
    }

    private boolean validSession(Player player, Menu menu) {
        return menu.owner.equals(player.getUniqueId()) && menus.get(menu.owner) == menu
            && holder(player.getOpenInventory()) == menu && score("mtn.view", player.getName()) == menu.station.code
            && score("mtn.open", player.getName()) == 0 && eligible(player, menu.station);
    }

    private void open(Player player, Station station, ShopPage page) {
        Menu next = new Menu(player, station, page);
        // Even a repeat request for the same station gets a fresh window/menu identity.
        // Opening it synchronously fires a close event for the old one.
        menus.put(next.owner, next);
        render(player, next);
        player.openInventory(next.inventory);
        if (holder(player.getOpenInventory()) != next) forget(player, next);
    }

    private void forget(Player player, Menu menu) {
        if (!menus.remove(player.getUniqueId(), menu)) return;
        String name = player.getName();
        if (MenuLogic.clearClosedView(menu.station.code, score("mtn.view", name), score("mtn.open", name))) {
            set("mtn.view", name, 0);
        }
    }

    private void close(Player player, Menu menu) {
        if (holder(player.getOpenInventory()) == menu) player.closeInventory();
        forget(player, menu);
    }

    @EventHandler(priority = EventPriority.HIGHEST, ignoreCancelled = false)
    public void onClick(InventoryClickEvent event) {
        Menu menu = holder(event.getView());
        if (menu == null) return;
        boolean vetoed = event.isCancelled();
        event.setCancelled(true);
        if (!(event.getWhoClicked() instanceof Player player) || event instanceof InventoryCreativeEvent
                || !MenuLogic.plainLeft(event.getClick(), empty(event.getCursor()), vetoed,
                                                              event.getRawSlot(), menu.inventory.getSize())) return;
        if (!validSession(player, menu)) return;
        ShopPage destination = menu.page.destination(event.getRawSlot());
        if (destination==ShopPage.SPECIAL && !specialAvailable()) return;
        if (menu.page==ShopPage.SPECIAL && event.getRawSlot()==13) {
            getServer().getScheduler().runTask(this, () -> {
                if (!empty(player.getItemOnCursor()) || !validSession(player,menu) || !specialAvailable()) return;
                journal.purchase(player,()->getServer().dispatchCommand(getServer().getConsoleSender(),"minecraft:execute as "+menu.owner+" at @s run function mtnpc:ui/act/"+(ReactorGame.enabled(board)?"ice_shield":"fungus_cart")));
                if(validSession(player,menu))render(player,menu);
            });
            return;
        }
        Catalog.Entry row = catalog.action(menu.page, event.getRawSlot());
        if (row == null && destination == null) return;
        // Bukkit is still transacting the inventory during its click event.
        // Queue each ordinary click separately; the bank checks the live balance for each one.
        getServer().getScheduler().runTask(this, () -> {
            if (!empty(player.getItemOnCursor()) || !validSession(player, menu)) return;
            if (destination != null) {
                open(player, menu.station, destination);
                return;
            }
            String command = "minecraft:execute as " + menu.owner + " at @s run function mtnpc:ui/act/" + row.id();
            if(menu.station.forge)getServer().dispatchCommand(getServer().getConsoleSender(), command);
            else journal.purchase(player,()->getServer().dispatchCommand(getServer().getConsoleSender(), command));
            if (validSession(player, menu)) render(player, menu);
        });
    }

    private static boolean empty(ItemStack stack) {
        return stack == null || stack.getAmount() == 0 || stack.getType().isAir();
    }

    private static boolean stationMob(Entity target) {
        return (target instanceof Villager || target instanceof Warden)
            && target.getScoreboardTags().contains("mtn.station");
    }

    @EventHandler(priority = EventPriority.HIGHEST, ignoreCancelled = true)
    public void onArrowHit(ProjectileHitEvent event) {
        if (event.getEntity() instanceof AbstractArrow && stationMob(event.getHitEntity())) {
            event.setCancelled(true);
        }
    }

    @EventHandler(priority = EventPriority.HIGHEST, ignoreCancelled = true)
    public void onStationDamage(EntityDamageByEntityEvent event) {
        if (stationMob(event.getEntity())) event.setCancelled(true);
    }

    @EventHandler(priority = EventPriority.HIGHEST, ignoreCancelled = false)
    public void onDrag(InventoryDragEvent event) {
        if (holder(event.getView()) != null) event.setCancelled(true);
    }

    @EventHandler(priority = EventPriority.MONITOR)
    public void onClose(InventoryCloseEvent event) {
        Menu menu = holder(event.getView());
        if (menu != null && event.getPlayer() instanceof Player player) forget(player, menu);
    }

    @EventHandler public void onJoin(PlayerJoinEvent event) {
        resetDisconnectedSession(event.getPlayer());
        if (languagePack != null) languagePack.offer(event.getPlayer());
    }
    @EventHandler public void onQuit(PlayerQuitEvent event) { resetDisconnectedSession(event.getPlayer()); }

    private void resetDisconnectedSession(Player player) {
        menus.remove(player.getUniqueId());
        for (String objective : List.of("mtn.open", "mtn.view")) {
            if (score(objective, player.getName()) != 0) set(objective, player.getName(), 0);
        }
    }

    private Display display(Player player, Station station) {
        var funds = new HashMap<String,Integer>();
        for (Catalog.Entry resource : catalog.resources(station.forge)) {
            funds.put(resource.id(), score("mtn." + resource.id(), station.account));
        }
        var owned = new HashSet<String>();
        for (Catalog.Entry row : catalog.shop()) {
            if (row.buff() && score("mtn." + row.id(), station.account) > 0) owned.add(row.id());
        }
        int job = station.forge ? score("mtn.job", player.getName()) : 0;
        return new Display(Map.copyOf(funds), Set.copyOf(owned), job,
            job != 0 && score("mtn.time", player.getName()) <= 0);
    }

    private static Component text(String chinese, NamedTextColor color, Component... arguments) {
        return ShopText.phrase(chinese, arguments).color(color).decoration(TextDecoration.ITALIC, false);
    }

    private static Component money(List<Component> values) {
        return values.stream().reduce((a, b) -> ShopText.phrase("%s、%s", a, b)).orElseThrow();
    }

    private void render(Player player, Menu menu) {
        Display current = display(player, menu.station);
        if (current.equals(menu.display)) return;
        menu.display = current;
        if (menu.page == ShopPage.HOME) {
            for (ShopPage category : ShopPage.CATEGORIES) {
                if(category==ShopPage.SPECIAL && !specialAvailable())continue;
                menu.inventory.setItem(category.slot, label(category==ShopPage.SPECIAL && ReactorGame.enabled(board) ? Material.ICE : category.icon, category.title, NamedTextColor.GOLD, "左键打开"));
            }
        } else if (!menu.station.forge) {
            menu.inventory.setItem(ShopPage.BACK_SLOT, label(Material.ARROW, "返回商店首页", NamedTextColor.YELLOW, null));
        }
        if(menu.page==ShopPage.SPECIAL && ReactorGame.enabled(board)){
            menu.inventory.setItem(13,label(Material.ICE,"寒冰护盾",NamedTextColor.AQUA,"右键消耗，4 秒内免疫岩浆块伤害"));
            var gold=label(Material.GOLD_INGOT,"2 金锭",NamedTextColor.GOLD,null);
            gold.setAmount(2);
            menu.inventory.setItem(22,gold);
        } else if(menu.page==ShopPage.SPECIAL){
            menu.inventory.setItem(13,label(Material.MINECART,"一次性矿车",NamedTextColor.GOLD,"右键铁轨乘车，下车即消失"));
            ItemStack cost=label(Material.IRON_INGOT,"3 铁锭",NamedTextColor.GRAY,null);
            cost.setAmount(3);menu.inventory.setItem(22,cost);
        }
        for (Catalog.Entry row : catalog.actions(menu.page)) {
            menu.inventory.setItem(row.slot(), button(row, menu.station, current, false));
            if (!menu.station.forge) menu.inventory.setItem(row.priceSlot(), priceStack(row));
            if (row.buff()) {
                boolean owned = current.owned.contains(row.id());
                menu.inventory.setItem(row.statusSlot(), label(owned ? Material.GREEN_DYE : Material.RED_DYE,
                    owned ? "队伍状态　已购买，全队生效" : "队伍状态　未购买",
                    owned ? NamedTextColor.GREEN : NamedTextColor.RED, row.name()));
            }
        }
        for (Catalog.Entry row : catalog.resources(menu.station.forge)) {
            menu.inventory.setItem(row.slot(), button(row, menu.station, current, true));
        }
    }

    private static ItemStack label(Material icon, String title, NamedTextColor color, String description) {
        ItemStack stack = new ItemStack(icon);
        ItemMeta meta = stack.getItemMeta();
        meta.displayName(text(title, color));
        if (description != null) meta.lore(List.of(text(description, NamedTextColor.GRAY)));
        meta.addItemFlags(ItemFlag.HIDE_ATTRIBUTES, ItemFlag.HIDE_ADDITIONAL_TOOLTIP);
        stack.setItemMeta(meta);
        return stack;
    }

    private boolean specialAvailable() {
        return FungusGame.enabled(board) || ReactorGame.enabled(board);
    }

    private Integer price(Catalog.Entry row,String currency) {
        if ("wind_charge".equals(row.id()) && "iron".equals(currency) && ReactorGame.enabled(board)) return 1;
        return row.cost().get(currency);
    }

    private ItemStack priceStack(Catalog.Entry offer) {
        for (Catalog.Entry currency : catalog.shopResources()) {
            Integer cost = price(offer,currency.id());
            if (cost == null) continue;
            ItemStack stack = new ItemStack(materials.get(currency.icon()), cost);
            ItemMeta meta = stack.getItemMeta();
            Component quantity = ShopText.phrase(currency.name()).append(Component.text(" × " + cost));
            meta.displayName(text("费用　%s", NamedTextColor.YELLOW, quantity));
            meta.lore(List.of(text(offer.name(), NamedTextColor.GRAY)));
            stack.setItemMeta(meta);
            return stack;
        }
        throw new IllegalStateException("Missing shop currency for " + offer.id());
    }

    private ItemStack button(Catalog.Entry row, Station station, Display state, boolean resource) {
        int amount = resource ? MenuLogic.vaultStackAmount(state.funds.get(row.id())) : row.amount();
        if (amount == 0) return null;
        ItemStack stack = new ItemStack(materials.get(row.icon()), amount);
        ItemMeta meta = stack.getItemMeta();
        if (meta instanceof org.bukkit.inventory.meta.PotionMeta potion && row.iconColor() != null) {
            potion.setColor(org.bukkit.Color.fromRGB(row.iconColor()));
            potion.addItemFlags(ItemFlag.HIDE_ADDITIONAL_TOOLTIP);
        }
        var lore = new ArrayList<Component>();
        for (String line : row.lore()) lore.add(text(line, NamedTextColor.GRAY));
        if (resource) {
            meta.displayName(text(row.name(), NamedTextColor.AQUA).append(Component.text(" × " + state.funds.get(row.id()))));
            lore.add(text("%s仓库 · 共享余额", NamedTextColor.DARK_AQUA, ShopText.phrase(station.teamName)));
        } else {
            meta.displayName(text(row.name(), row.buff() ? NamedTextColor.LIGHT_PURPLE : NamedTextColor.GOLD));
            var price = new ArrayList<Component>();
            var available = new ArrayList<Component>();
            boolean affordable = true;
            for (Catalog.Entry currency : catalog.resources(station.forge)) {
                Integer cost = price(row,currency.id());
                if (cost == null) continue;
                int balance = state.funds.get(currency.id());
                var name = ShopText.phrase(currency.name());
                price.add(name.append(Component.text(" × " + cost)));
                available.add(name.append(Component.text(" × " + balance)));
                affordable &= balance >= cost;
            }
            lore.add(price.isEmpty() ? text("费用　免费", NamedTextColor.YELLOW)
                                     : text("费用　%s", NamedTextColor.YELLOW, money(price)));
            if (!available.isEmpty()) lore.add(text("队伍余额　%s", affordable ? NamedTextColor.AQUA : NamedTextColor.RED,
                    money(available)));
            boolean owned = row.buff() && state.owned.contains(row.id());
            if (row.buff()) {
                lore.add(text(owned ? "队伍状态　已购买，全队生效" : "队伍状态　未购买", owned ? NamedTextColor.GREEN : NamedTextColor.GRAY));
                meta.setEnchantmentGlintOverride(owned);
            }
            boolean collect = station.forge && row.id().equals("collect");
            if (collect) {
                String status = "尚无订单";
                if (state.jobWing != 0) {
                    status = state.jobWing != station.code - 10 ? "请回接单铁匠处领取"
                        : state.readyToCollect ? "已完工" : "锻造中";
                }
                lore.add(text("当前订单　%s", NamedTextColor.AQUA, ShopText.phrase(status)));
            }
            String action = owned ? "左键查看已购提示" : "左键购买";
            if (station.forge) action = collect ? "左键领取成品" : "左键委托锻造";
            lore.add(text(action, NamedTextColor.GREEN));
        }
        meta.lore(lore);
        meta.addItemFlags(ItemFlag.HIDE_ATTRIBUTES);
        stack.setItemMeta(meta);
        return stack;
    }
}
