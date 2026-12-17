"""
Reverse-engineering spatial & ore-embedding analyzer for vanilla MineTide maps:
  - Map 1: `classic` (`mtgame/function/arena/part/*.mcfunction` + `mtgame/function/maps/classic/ore/tick.mcfunction`)
  - Map 2: `shaft`   (`mtgame/function/maps/shaft/arena/part/*.mcfunction` + `mtgame/function/maps/shaft/ore/tick.mcfunction`)

Reconstructs the exact 3D voxel grids in [0..127, 32..126, 0..127] by replaying all `fill` and `setblock`
commands in part order (0..N-1), then computes:
  1. Walkable floor elevation (Y) distribution & vertical relief (min/max/quantiles).
  2. True ceiling headroom (clear air height above walkable cells) distribution & corridor widths.
  3. Cover / obstacle density (1-3 block local cover pillars, walls, slabs, stairs near walkable cells).
  4. Ore node embedding statistics: number of solid adjacent faces (out of 6), exposed faces, height above
     adjacent walkable floor, and surrounding host-rock / vein decoration blocks.
"""
from __future__ import annotations

import collections
import pathlib
import re
import statistics

ROOT = pathlib.Path(__file__).resolve().parent.parent
NPCS = ROOT / "MineTide/datapacks/minetide_npcs/data/mtgame/function"

AIR_LIKE = {
    "minecraft:air",
    "minecraft:cave_air",
    "minecraft:void_air",
    "minecraft:light",
}


def base_id(block_str: str) -> str:
    s = block_str.split("[", 1)[0].split("{", 1)[0].strip()
    return s if ":" in s else f"minecraft:{s}"


def is_passable(b: str) -> bool:
    bid = base_id(b)
    if bid in AIR_LIKE:
        return True
    for suf in ("_button", "_pressure_plate", "_carpet", "_sign", "_banner", "torch", "rail", "vine", "ladder"):
        if bid.endswith(suf):
            return True
    return False


def is_walkable_floor(b: str) -> bool:
    bid = base_id(b)
    if is_passable(b):
        return False
    if bid in ("minecraft:water", "minecraft:lava", "minecraft:cobweb", "minecraft:powder_snow"):
        return False
    if bid.endswith(("_fence", "_wall", "_pane", "_door", "_trapdoor", "_fence_gate")) or bid in (
        "minecraft:iron_bars",
        "minecraft:chain",
        "minecraft:end_rod",
        "minecraft:lightning_rod",
        "minecraft:pointed_dripstone",
    ):
        return False
    return True


def load_map_voxels(part_dir: pathlib.Path) -> dict[tuple[int, int, int], str]:
    files = sorted(part_dir.glob("*.mcfunction"), key=lambda p: int(p.stem))
    grid: dict[tuple[int, int, int], str] = {}
    re_set = re.compile(r"(?:^|\brun\s+)setblock\s+(-?\d+)\s+(-?\d+)\s+(-?\d+)\s+(\S+)")
    re_fill = re.compile(r"(?:^|\brun\s+)fill\s+(-?\d+)\s+(-?\d+)\s+(-?\d+)\s+(-?\d+)\s+(-?\d+)\s+(-?\d+)\s+(\S+)(?:\s+(hollow))?")
    for fp in files:
        for raw in fp.read_text("utf-8").splitlines():
            line = raw.strip()
            if not line or line.startswith("#"):
                continue
            ms = re_set.search(line)
            if ms:
                x, y, z = int(ms.group(1)), int(ms.group(2)), int(ms.group(3))
                blk = ms.group(4)
                if blk == "minecraft:air":
                    grid.pop((x, y, z), None)
                else:
                    grid[(x, y, z)] = blk
                continue
            mf = re_fill.search(line)
            if mf:
                x1, y1, z1 = int(mf.group(1)), int(mf.group(2)), int(mf.group(3))
                x2, y2, z2 = int(mf.group(4)), int(mf.group(5)), int(mf.group(6))
                if x1 > x2:
                    x1, x2 = x2, x1
                if y1 > y2:
                    y1, y2 = y2, y1
                if z1 > z2:
                    z1, z2 = z2, z1
                blk = mf.group(7)
                mode = mf.group(8) or "replace"
                if mode == "hollow":
                    for y in range(y1, y2 + 1):
                        for z in range(z1, z2 + 1):
                            for x in range(x1, x2 + 1):
                                on_edge = x in (x1, x2) or y in (y1, y2) or z in (z1, z2)
                                if on_edge:
                                    grid[(x, y, z)] = blk
                                else:
                                    grid.pop((x, y, z), None)
                else:
                    if blk == "minecraft:air":
                        for y in range(y1, y2 + 1):
                            for z in range(z1, z2 + 1):
                                for x in range(x1, x2 + 1):
                                    grid.pop((x, y, z), None)
                    else:
                        for y in range(y1, y2 + 1):
                            for z in range(z1, z2 + 1):
                                for x in range(x1, x2 + 1):
                                    grid[(x, y, z)] = blk
    return grid


def parse_ores(ore_tick_fp: pathlib.Path) -> list[tuple[str, int, int, int]]:
    ores: list[tuple[str, int, int, int]] = []
    seen: set[str] = set()
    pat = re.compile(r"if score (#(?:rich|side)\d+) mt\.ore matches -1 in minecraft:overworld positioned (-?\d+) (-?\d+) (-?\d+)")
    for line in ore_tick_fp.read_text("utf-8").splitlines():
        m = pat.search(line)
        if m and m.group(1) not in seen:
            seen.add(m.group(1))
            ores.append((m.group(1), int(m.group(2)), int(m.group(3)), int(m.group(4))))
    return ores


def analyze_map(name: str, part_dir: pathlib.Path, ore_tick_fp: pathlib.Path) -> None:
    print(f"\n{'=' * 72}")
    print(f"VANILLA MAP ANALYSIS: {name}")
    print(f"{'=' * 72}")
    grid = load_map_voxels(part_dir)
    ores = parse_ores(ore_tick_fp)

    def get(x: int, y: int, z: int) -> str:
        return grid.get((x, y, z), "minecraft:air")

    xs = [k[0] for k in grid]
    ys = [k[1] for k in grid]
    zs = [k[2] for k in grid]
    print(f"Non-air blocks: {len(grid):,} | Bounding box: X={min(xs)}..{max(xs)}, Y={min(ys)}..{max(ys)}, Z={min(zs)}..{max(zs)}")

    # Find interior walkable cells (2-block head clearance + solid roof within <= 25 blocks so outer roof top isn't counted!)
    walkable: set[tuple[int, int, int]] = set()
    headrooms: list[int] = []
    floor_ys: list[int] = []
    for (x, yf, z), blk in grid.items():
        if yf >= 120 or not is_walkable_floor(blk):
            continue
        y = yf + 1
        if not (is_passable(get(x, y, z)) and is_passable(get(x, y + 1, z))):
            continue
        # Measure clear headroom up to ceiling
        h = 0
        hit_ceil = False
        for dy in range(0, 30):
            if is_passable(get(x, y + dy, z)):
                h += 1
            else:
                hit_ceil = True
                break
        if not hit_ceil:
            continue  # exterior roof top exposed to sky
        walkable.add((x, y, z))
        headrooms.append(h)
        floor_ys.append(y)

    headrooms_sorted = sorted(headrooms)
    n = len(headrooms_sorted)
    p25 = headrooms_sorted[int(n * 0.25)]
    p50 = headrooms_sorted[int(n * 0.50)]
    p75 = headrooms_sorted[int(n * 0.75)]
    p90 = headrooms_sorted[int(n * 0.90)]
    p99 = headrooms_sorted[int(n * 0.99)]
    print(f"Interior walkable cells: {len(walkable):,}")
    print(
        f"Feet Y distribution: min={min(floor_ys)}, max={max(floor_ys)}, span={max(floor_ys)-min(floor_ys)} blocks, "
        f"top Y levels={collections.Counter(floor_ys).most_common(6)}"
    )
    print(
        f"Ceiling headroom (net height): min={min(headrooms)}, p25={p25}, median={p50}, p75={p75}, p90={p90}, p99={p99}, max={max(headrooms)}"
    )
    hr_buckets = collections.Counter(
        "2-3" if h <= 3 else "4-6" if h <= 6 else "7-9" if h <= 9 else "10-14" if h <= 14 else "15+"
        for h in headrooms
    )
    print(f"Headroom histogram: {dict(hr_buckets)}")

    # Corridor span / width measurement along X and Z across walkable cells
    spans_min_axis: list[int] = []
    cover_adj = 0
    for (x, y, z) in walkable:
        # Measure contiguous walkable/air run at level y along X and Z
        wx = 1
        for d in (1, -1):
            step = 1
            while step <= 30 and is_passable(get(x + d * step, y, z)) and is_passable(get(x + d * step, y + 1, z)):
                wx += 1
                step += 1
        wz = 1
        for d in (1, -1):
            step = 1
            while step <= 30 and is_passable(get(x, y, z + d * step)) and is_passable(get(x, y + 1, z + d * step)):
                wz += 1
                step += 1
        spans_min_axis.append(min(wx, wz))
        # Check if within 1 block of a solid wall / cover pillar at body/eye height
        if any(not is_passable(get(x + dx, y, z + dz)) or not is_passable(get(x + dx, y + 1, z + dz)) for dx, dz in ((1,0),(-1,0),(0,1),(0,-1))):
            cover_adj += 1

    sm = sorted(spans_min_axis)
    print(
        f"Passage width (min(span_x, span_z)): p25={sm[int(n*0.25)]}, median={sm[int(n*0.5)]}, "
        f"p75={sm[int(n*0.75)]}, p90={sm[int(n*0.9)]} | Wall/Cover-adjacent ratio: {cover_adj/len(walkable)*100:.1f}%"
    )

    # Ore embedding analysis!
    DIRS6 = ((1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1))
    solid_counts: list[int] = []
    host_Counter: collections.Counter[str] = collections.Counter()
    rel_heights: collections.Counter[int] = collections.Counter()
    sample_ores: list[str] = []
    for node_id, ox, oy, oz in ores:
        solid_n = 0
        neighbors_desc = []
        for dx, dy, dz in DIRS6:
            nb = get(ox + dx, oy + dy, oz + dz)
            if not is_passable(nb):
                solid_n += 1
                host_Counter[base_id(nb)] += 1
            neighbors_desc.append(base_id(nb).replace("minecraft:", ""))
        solid_counts.append(solid_n)
        # Find nearest walkable feet Y within horizontal distance <= 2
        near_ys = [wy for (wx, wy, wz) in walkable if abs(wx - ox) <= 2 and abs(wz - oz) <= 2 and abs(wy - oy) <= 3]
        if near_ys:
            best_wy = min(near_ys, key=lambda wy: abs(wy - oy))
            rel_heights[oy - best_wy] += 1
        if len(sample_ores) < 8:
            sample_ores.append(f"  {node_id} ({ox},{oy},{oz}): solid_faces={solid_n}/6, block={base_id(get(ox,oy,oz))}")

    print(f"Ore count: {len(ores)} (rich={sum(1 for o in ores if 'rich' in o[0])}, side={sum(1 for o in ores if 'side' in o[0])})")
    print(f"Ore solid adjacent faces (out of 6): min={min(solid_counts)}, median={statistics.median(solid_counts)}, max={max(solid_counts)}, counts={dict(collections.Counter(solid_counts))}")
    print(f"Ore height relative to miner feet Y (oy - feet_y): {dict(rel_heights)} (0=foot level, 1=eye/chest level, 2=overhead)")
    print(f"Top host-rock / vein blocks around ores: {host_Counter.most_common(10)}")
    print("Sample ore nodes:")
    for s in sample_ores:
        print(s)


def main() -> None:
    analyze_map("Map 1: classic (怪潮矿井)", NPCS / "arena/part", NPCS / "maps/classic/ore/tick.mcfunction")
    analyze_map("Map 2: shaft (双路矿井)", NPCS / "maps/shaft/arena/part", NPCS / "maps/shaft/ore/tick.mcfunction")


if __name__ == "__main__":
    main()
