"""Dragonhaven surface recipes. Run with Blender's bundled Python and NumPy."""
from pathlib import Path
from struct import pack
import hashlib
import json
import sys
import zlib

import numpy as np

ROOT = Path(__file__).resolve().parent
N = 256
# Name, sRGB swatch, mean roughness, metalness, base material, studs per repeat.
MATERIALS = [
    ("WetFlagstone", "B9AE99", .35, 0, "Slate", 12),
    ("Granite", "8C8A84", .82, .05, "Granite", 8),
    ("PolishedJade", "1F4A3D", .22, 0, "Marble", 4),
    ("RoofTile", "273542", .46, 0, "Slate", 6),
    ("CrimsonLacquer", "8E2A2A", .28, .10, "Wood", 5),
    ("ImperialGold", "C9A227", .30, 1, "Metal", 3),
    ("AgedBronze", "6B5B3E", .55, .90, "Metal", 4),
    ("NaturalWood", "845033", .64, 0, "Wood", 5),
    ("Bark", "594236", .90, 0, "Wood", 6),
    ("Foliage", "41633A", .75, 0, "Grass", 5),
    ("Cloth", "24406B", .95, 0, "Fabric", 2),
    ("IvoryHorn", "D9CDB0", .45, 0, "Marble", 3),
]


def smooth(x):
    x = x.clip(0, 1)
    return x*x*(3-2*x)


def noise(x, y, nx, ny, seed):
    """Tensor-product smooth value noise on a torus."""
    grid = np.random.default_rng(seed).uniform(-1, 1, (ny, nx))
    i, j = np.floor(x*nx).astype(int), np.floor(y*ny).astype(int)
    s, t = smooth(x*nx-i), smooth(y*ny-j)
    def row(k):
        return (1-s)*grid[k % ny, i % nx] + s*grid[k % ny, (i+1) % nx]
    return (1-t)*row(j) + t*row(j+1)


def surface(spec, dx=0, dy=0):
    name, swatch, roughness, metal, _, _ = spec
    v, u = np.mgrid[:N, :N]
    x, y = (u+dx+.5)/N, (v+dy+.5)/N
    seed = zlib.crc32(name.encode())
    def field(f, g=None, key=0):
        return noise(x, y, f, g or f, seed+f+key)
    low, mid, hi, dust = field(4), field(13), field(38), field(117)
    cloud = low + .48*mid + .24*hi + .10*dust
    tint = np.zeros((N, N, 3))
    relief = .06*hi + .03*dust
    variation = .06*cloud
    rough = .05*mid + .015*dust
    tau = np.pi*2
    if name == "WetFlagstone":
        # Stagger coursing. Hide parity changes inside mortar.
        rows = (y+.0025*cloud)*6
        r = np.floor(rows).astype(int)
        cols = (x+.003*field(16))*3+.5*(r % 2)
        c = np.floor(cols).astype(int)
        edge = np.minimum((.5-np.abs(cols%1-.5))/3, (.5-np.abs(rows%1-.5))/6)
        lip = smooth((edge-.002+hi*.002)/.013)
        grout = 1-smooth((edge-.001)/.007)
        slab = np.random.default_rng(seed).uniform(-.11, .08, (6, 3))[r%6, c%3]
        relief += 1.85*lip + .2*cloud
        variation += slab*lip - .56*grout + .04*hi
        rough += .32*grout + .09*field(6)
    elif name == "RoofTile":
        wave = np.cos(tau*x*8)
        roll = ((wave+1)*.5)**4
        row = (y*5 + .09*wave)%1
        lap = smooth(row/.09)*(1-row)
        relief += 2.8*roll + 1.85*lap
        variation += .15*roll - .34*(1-smooth(row/.12)) + .07*lap
        rough += .1*lap - .1*roll
    elif name == "Granite":
        mineral = smooth((field(78)+.2*mid-.28)*5)
        pits = smooth((-dust-.36)*6)
        variation += .14*mineral - .22*pits + .07*hi
        relief += .2*cloud + .13*mineral - .25*pits
        rough -= .11*mineral
    elif name == "PolishedJade":
        seam = np.sin(tau*(x + 2*y + .27*cloud))
        veins = np.exp(-np.abs(seam)*10)
        relief = .012*cloud + .04*veins
        variation += .21*cloud
        tint += (veins+.3*smooth(cloud))[..., None]*[23, 50, 41]
        rough -= .035*veins
    elif name in ("AgedBronze", "ImperialGold"):
        brush = field(6, 111)
        hammer = field(27)
        relief = .035*brush + .12*hammer + .036*dust
        variation = .055*brush + .042*hammer + .02*cloud
        rough += .05*brush
        if name == "AgedBronze":
            patina = smooth((cloud+.42*dust-.26)*1.6)
            tint += patina[..., None]*[-49, 16, 28]
            rough += .22*patina
            relief -= .25*patina
    elif name == "Cloth":
        warp, weft = np.cos(tau*x*64), np.cos(tau*y*64)
        shaft = np.sin(tau*32*(x+y))
        relief = .13*(warp+weft) + .16*shaft
        variation += .06*(warp+weft) + .03*shaft
        rough *= .38
    elif name == "Foliage":
        # Overlapping tapered leaves in four offset layers.
        for k in range(4):
            a = (x*7 + .33*k + .26*cloud)%1-.5
            b = (y*6 + .27*k + .22*field(5) - .52*a*(-1)**k)%1-.5
            leaf = smooth((.38-abs(a)-1.72*b*b)*16)
            rib = np.exp(-29*abs(a))
            variation += leaf*(.23-.46*b+.17*rib+.14*field(9,8,k))-.10
            relief += leaf*(.62+.28*rib)
    else:
        grain = field(18, 4)
        lines = np.sin(tau*(16*x+.55*grain+.20*low+.04*hi))
        fibers = field(111, 7)
        if name == "Bark":
            cleft = smooth((.40-abs(grain+.27*lines)) * 3)
            variation += .13*lines - .33*cleft + .10*fibers
            relief += .44*lines - .77*cleft + .26*fibers
        else:
            gloss = {"NaturalWood": 1., "CrimsonLacquer": .34, "IvoryHorn": .26}[name]
            if name == "IvoryHorn":
                lines = np.sin(tau*(7*y+.24*cloud))
            variation = gloss*(.12*lines+.16*grain+.08*fibers)
            relief = gloss*(.16*lines+.09*fibers+.12*grain)
            rough = gloss*(.08*grain+.04*fibers)

    base = np.array(list(bytes.fromhex(swatch)))
    color = base*(1+variation[..., None])+tint
    # OpenGL-style tangent space. PNG row numbers grow down the tile.
    gx = (np.roll(relief, -1, 1)-np.roll(relief, 1, 1))*.5
    gy = (np.roll(relief, -1, 0)-np.roll(relief, 1, 0))*.5
    normal = np.stack((-gx, gy, np.ones_like(gx)), axis=-1)
    normal /= np.linalg.norm(normal, axis=-1, keepdims=True)
    rough += roughness-rough.mean()
    values = dict(ColorMap=color, NormalMap=(normal+1)*127.5,
                  RoughnessMap=rough*255, MetalnessMap=np.full_like(rough, metal*255))
    return {key: np.rint(value.clip(0, 255)).astype(np.uint8) for key, value in values.items()}


def png(pixels):
    """Encode lossless RGB or scalar samples, with no workstation metadata."""
    def chunk(tag, data):
        return pack(">I", len(data))+tag+data+pack(">I", zlib.crc32(tag+data))
    h, w = pixels.shape[:2]
    header = pack(">2I5B", w, h, 8, 2 if pixels.ndim == 3 else 0, 0, 0, 0)
    scan = b"".join(b"\0"+row.tobytes() for row in pixels)
    return (b"\x89PNG\r\n\x1a\n"+chunk(b"IHDR", header)
            + chunk(b"IDAT", zlib.compress(scan, 9)) + chunk(b"IEND", b""))


def build(verify):
    results, previews = {}, []
    def save(path, data):
        if verify:
            if path.read_bytes() != data:
                raise ValueError(f"Mismatch in {path.name}")
        else:
            path.parent.mkdir(exist_ok=True)
            path.write_bytes(data)
    for spec in MATERIALS:
        name, swatch, rough, metal, base, studs = spec
        maps, shifted = surface(spec), surface(spec, 53, -37)
        hashes = {}
        for channel, pixels in maps.items():
            # Recompute across both tile boundaries and compare every pixel.
            if not np.array_equal(np.roll(pixels, (37, -53), (0, 1)), shifted[channel]):
                raise ValueError(f"Wrap error in {name}/{channel}")
            data = png(pixels)
            save(ROOT/name/(channel+".png"), data)
            hashes[channel] = hashlib.sha256(data).hexdigest()
        n = maps["NormalMap"]/127.5-1
        length_error = np.abs(np.linalg.norm(n, axis=-1)-1).max()
        r, m = [maps[c].mean()/255 for c in ("RoughnessMap", "MetalnessMap")]
        if length_error > .008 or n[:, :, 2].min() <= 0 or max(abs(r-rough), abs(m-metal)) > .003:
            raise ValueError(f"Invalid normals or response in {name}")
        results[name] = dict(swatch="#"+swatch, baseMaterial=base, studsPerTile=studs,
                             roughness=rough, metalness=metal, meanRoughness=round(r, 5),
                             meanMetalness=round(m, 5), maxNormalError=round(float(length_error), 5),
                             wrapMismatchPixels=0, sha256=hashes)
        # Albedo at left, directional relief preview at right.
        gain = (.89 - n[:, :, 0]*.54 + n[:, :, 1]*.56)[:, :, None]
        shade = (maps["ColorMap"]*gain).clip(0, 255).astype(np.uint8)
        pair = np.concatenate((maps["ColorMap"], shade), axis=1)
        previews.append(np.pad(pair, ((4,4), (4,4), (0,0)), constant_values=24))
    sheet = np.vstack([np.hstack(previews[i:i+2]) for i in range(0,len(previews),2)])
    save(ROOT/"contact.png", png(sheet))
    save(ROOT/"catalog.json", (json.dumps(results, indent=2)+"\n").encode())
    print("Verified" if verify else "Built", len(results), "sets with periodic samples and unit normals")


if __name__ == "__main__":
    build("--verify" in sys.argv)
