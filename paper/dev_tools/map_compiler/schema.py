"""
Core data schemas and universal spatial invariants for MineTide maps (Maps 3, 4, 5+).
"""
from __future__ import annotations
from dataclasses import dataclass, field
from typing import Literal, Optional

Cardinal = Literal["north", "south", "east", "west"]

@dataclass(frozen=True)
class AABB:
    """Inclusive integer block bounding box [x1..x2, y1..y2, z1..z2]."""
    x1: int
    y1: int
    z1: int
    x2: int
    y2: int
    z2: int

    def __post_init__(self):
        if self.x1 > self.x2 or self.y1 > self.y2 or self.z1 > self.z2:
            raise ValueError(f"Invalid AABB {self}")

    def contains(self, x: int, y: int, z: int) -> bool:
        return self.x1 <= x <= self.x2 and self.y1 <= y <= self.y2 and self.z1 <= z <= self.z2

    @property
    def dx(self) -> int:
        return self.x2 - self.x1

    @property
    def dy(self) -> int:
        return self.y2 - self.y1

    @property
    def dz(self) -> int:
        return self.z2 - self.z1

    @property
    def volume(self) -> int:
        return (self.dx + 1) * (self.dy + 1) * (self.dz + 1)

    @property
    def center(self) -> tuple[float, float, float]:
        return ((self.x1 + self.x2 + 1) * 0.5, (self.y1 + self.y2 + 1) * 0.5, (self.z1 + self.z2 + 1) * 0.5)


# Universal Arena Envelope:
#   X/Z: -32 .. 159 (192x192 = 12x12 chunks, forceloaded during build & waves)
#   Y:    32 .. 126 (strictly below Lobby safety box Y=128..168 and < 128 for WaveSteps y%128 encoding)
UNIVERSAL_ENVELOPE = AABB(-32, 32, -32, 159, 126, 159)
LEGACY_ENVELOPE = AABB(0, 32, 0, 127, 111, 127)


@dataclass(frozen=True)
class ArenaBounds:
    x1: int
    y1: int
    z1: int
    x2: int
    y2: int
    z2: int

    def __post_init__(self):
        if (
            self.x1 < UNIVERSAL_ENVELOPE.x1
            or self.x2 > UNIVERSAL_ENVELOPE.x2
            or self.y1 < UNIVERSAL_ENVELOPE.y1
            or self.y2 > UNIVERSAL_ENVELOPE.y2
            or self.z1 < UNIVERSAL_ENVELOPE.z1
            or self.z2 > UNIVERSAL_ENVELOPE.z2
        ):
            raise ValueError(
                f"ArenaBounds {self} exceeds UNIVERSAL_ENVELOPE {UNIVERSAL_ENVELOPE} (must stay Y<=126 below Lobby)"
            )
        if self.x1 >= self.x2 or self.y1 >= self.y2 or self.z1 >= self.z2:
            raise ValueError(f"Degenerate ArenaBounds {self}")

    def to_aabb(self) -> AABB:
        return AABB(self.x1, self.y1, self.z1, self.x2, self.y2, self.z2)


@dataclass(frozen=True)
class ScreenWallSpec:
    """
    Base tactical info & live 24x21 radar display board mounted on a black_concrete wall.
    `anchor_block` is the center bottom-ish black_concrete block checked by `if loaded` / `if block`,
    and `facing` is the direction the screen faces INTO the base room (i.e. towards viewing players).
    """
    anchor_block: tuple[int, int, int]
    facing: Cardinal  # "north" (-Z), "south" (+Z), "east" (+X), "west" (-X)


@dataclass(frozen=True)
class BaseStationSpec:
    """Complete team sanctuary specification (North/Cyan team or East/Orange team)."""
    wing: Literal["north", "east"]
    spawn_block: tuple[int, int, int]  # player feet block (teleports to x+0.5, y, z+0.5)
    spawn_yaw: float
    safe_boxes: list[AABB]             # protected team base volume (excluded from monster tide, enables health recovery)
    bank_pad: AABB                     # 3x1x3 floor pad (y = feet Y of player standing on pad) for auto ore deposit
    smith_block: tuple[int, int, int]  # feet block of Weaponsmith Villager (stands at x+0.5, y, z+0.5)
    smith_yaw: float
    anvil_block: tuple[int, int, int]  # adjacent anvil block (within <=2 blocks of smith_block; decoupled AnvilInteraction auto-detects!)
    anvil_facing: Cardinal
    shop_block: tuple[int, int, int]   # feet block of Supply Merchant Villager
    shop_yaw: float
    shelf_block: tuple[int, int, int]  # decorative weapon/item display shelf block inside base
    screen_wall: ScreenWallSpec


@dataclass(frozen=True)
class OreNodeSpec:
    """MineTide regenerative ore node (`rich` central contested or `side` catwalk/flank)."""
    kind: Literal["rich", "side"]
    pos: tuple[int, int, int]


@dataclass(frozen=True)
class GatePanelSpec:
    """
    Interactive lodestone switch panel for a gate:
      - Right-click bare-handed (2.5s channel), right-click with `switchyard_pull` lever (instant),
        OR hit with a `wind_charge` from an upper catwalk (`wind_ear` Allay listener)!
    """
    panel_id: str                       # unique short slug within map, e.g. "g1_a", "g1_b"
    lodestone_pos: tuple[int, int, int] # block position of minecraft:lodestone
    bulb_pos: tuple[int, int, int]      # block position of minecraft:waxed_copper_bulb indicator
    label_pos: tuple[float, float, float]  # floating text_display status label position
    label_yaw: float = 0.0


@dataclass(frozen=True)
class GateSpec:
    """
    Dynamic switchyard choke gate (up to 6 gates per map -> 2^G prebaked monster-tide flow policies).
    Supports:
      - `gate_kind="vertical"` (default): vertical blast gate (`barrier_box`) with optional inversely
        interlocked horizontal floor bridge(s) (`linked_floor_boxes`: solid when vertical gate is CLOSED,
        dropped to air when vertical gate is OPEN!).
      - `gate_kind="floor"`: standalone horizontal copper-grate trapdoor deck(s) (`barrier_box` +
        optional `linked_floor_boxes` that open/close together; closing applies 8.0 HP mechanical shear
        + downward knockback to prevent block suffocation).
    """
    gate_id: str                        # e.g. "g1", "g2", "g3", "g4"
    display_code: str                   # short HUD/label code, e.g. "N1", "S1", "C1"
    team_hint: Literal["north", "east", "shared"]
    bit_index: int                      # 0 .. G-1 (bit weight = 1 << bit_index in #open_mask mt.gate)
    initial_open: bool
    barrier_box: AABB                   # filled with air when open, `closed_block` when closed
    closed_block: str = "minecraft:iron_bars"
    interlock_peer: Optional[str] = None  # optional gate_id that auto-closes when this gate opens
    panels: list[GatePanelSpec] = field(default_factory=list)
    gate_kind: Literal["vertical", "floor"] = "vertical"
    linked_floor_boxes: list[AABB] = field(default_factory=list)
    linked_floor_block: str = "minecraft:waxed_copper_grate"
    mutual_interlock: bool = False


@dataclass(frozen=True)
class PortalSpec:
    """Monster-tide spawn mouth and destination sink."""
    spawn_pos: tuple[int, int, int]     # walkable air feet cell (x, y, z) where squad spawns
    exit_pos: tuple[int, int, int]      # walkable air feet cell (x, y, z) that acts as march goal & despawn sink


@dataclass(frozen=True)
class TideSpec:
    """
    Monster-tide dual-wing configuration:
      - Wing 0 (`mt.from = 0`) spawns at `portal_0.spawn_pos` and marches via flow-field toward `portal_0.exit_pos`.
      - Wing 1 (`mt.from = 1`) spawns at `portal_1.spawn_pos` and marches via flow-field toward `portal_1.exit_pos`.
    """
    portal_0: PortalSpec
    portal_1: PortalSpec
    spawn_interval_ticks: int = 8


@dataclass(frozen=True)
class MidgroundHookSpec:
    """
    Map-exclusive midground sci-fi mechanism commands injected into `mtroller:maps/<slug>/*`.
    Executed automatically:
      - `load_cmds`: on map commit / reload
      - `reset_cmds`: on match start & match finish
      - `tick_cmds`: every server tick when `#build == 0` (typically gated on `#phase mtg.match matches 1`)
      - `extra_functions`: dict of `{rel_func_name: list[str]}` written under `mtgame:maps/<slug>/hazard/<rel_func_name>.mcfunction`
    """
    name: str
    description: str
    load_cmds: list[str] = field(default_factory=list)
    reset_cmds: list[str] = field(default_factory=list)
    tick_cmds: list[str] = field(default_factory=list)
    extra_functions: dict[str, list[str]] = field(default_factory=dict)
    extra_wind_targets: list[tuple[tuple[int, int, int], str, str]] = field(default_factory=list)  # (lodestone_pos, action_func, panel_slug)


@dataclass
class MapSpec:
    """Top-level specification of a custom MineTide competitive sci-fi arena."""
    map_id: int                         # 3, 4, 5, ... (must be >= 3 and != 99)
    slug: str                           # lowercase alphanumeric_underscore, e.g. "reactor", "cryolab", "collider"
    display_name: str                   # Chinese display name on Lobby selection wall, e.g. "熔核深井"
    subtitle: str                       # One-line tactical summary for rulebook & console
    bounds: ArenaBounds
    north_base: BaseStationSpec
    east_base: BaseStationSpec
    ore_nodes: list[OreNodeSpec]
    gates: list[GateSpec]
    tide: TideSpec
    midground_hook: Optional[MidgroundHookSpec] = None
    i18n_key: str = ""

    def __post_init__(self):
        if self.map_id < 3 or self.map_id == 99:
            raise ValueError(f"map_id must be >= 3 and != 99, got {self.map_id}")
        if not self.i18n_key:
            self.i18n_key = f"minetide.mapmenu.{self.slug}"
        if len(self.gates) > 6:
            raise ValueError(f"At most 6 dynamic switchyard gates supported for exact 2^G policy table, got {len(self.gates)}")
        bits = sorted(g.bit_index for g in self.gates)
        if bits != list(range(len(self.gates))):
            raise ValueError(f"Gate bit_index values must be contiguous 0..{len(self.gates)-1}, got {bits}")
