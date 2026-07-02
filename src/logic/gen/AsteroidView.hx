// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.gen.$AsteroidView extends hl.Class {

  dynamic function getPrefabPath(): <none> {
    if (inf.props.prefab != null) {
      return inf.props.prefab;
    }
    // loadCache@11798
    // toString@10
    return get_loader().loadCache("prefabs/AsteroidsField/Asteroids.prefab", hrt.prefab.$Resource).entry.<field10>().toString();
  }

  dynamic function generate(pos: h3d.VectorImpl, seed: Int, asteroidCount: Int): other {
    // alloc_array@333
    // <none>@334
    // alloc_array@333
    // <none>@334
    var data = {objects: <none>(alloc_array([missing expr], 0)), prefabs: <none>(alloc_array([missing expr], 0)), uid: seed};
    var rnd = new hxd.Rand@940(seed);
    // getPrefabPath@27925
    // load@14468
    // toPrefab@11790
    var prefab = load(getPrefabPath(inf)).toPrefab().reloadedVersion();
    // closure : <none>@37263
    if ((o: hrt.prefab.Model) -> {
      if (o.name == "asteroid") {
      }
      return false;
    } == null) {
    } else {
      // closure : <none>@28712
    }
    // findAll@4790
    var assets = findAll(prefab, hrt.prefab.$Model, (o: hrt.prefab.Model) -> {
      if (o.name == "asteroid") {
      }
      return false;
    }.<none>, null, null);
    var scale = if (inf.props.scale != null) {
      inf.props.scale;
    } else {
      1;
    };
    var dmax = $Const.PlanetReferenceSize * scale;
    var count = asteroidCount * scale * scale;
    var i = 0;
    while (count > i) {
      i++;
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
      if (assets.length <= rnd.seed << 16 + rnd.seed2 && 1073741823 % assets.length) {
      }
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
      // math_sqrt@15808
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
      // push@64
    }
    var picked = new haxe.ds.IntMap@344();
    while ($Data.planetGen.all.length > 0) {
      reg30++;
      if ($Data.planetGen.all.length <= 0) {
        var g = null;
      }
      g = $Data.planetGen.all.array[0];
      if (g.files.length != 0) {
        // get@2580
      }
      if (picked.get(g.group)) {
        continue;
      }
      if (g.group != 11) {
        continue;
      }
      if (g.props.attributes != null) {
        while (g.props.attributes.length > 0) {
          reg31++;
          if (g.props.attributes.length <= 0) {
          }
          if (g.props.attributes.array[0].attribute == "AsteroidDensity") {
            break;
          }
        }
      }
      if (false) {
        // alloc_array@333
        // <none>@334
        var files = <none>(alloc_array([missing expr], 0));
        while (g.files.length > 0) {
          reg31++;
          if (g.files.length <= 0) {
            var f = null;
          }
          f = g.files.array[0];
          if (f.file != null) {
            if (f.kind == 0) {
              // push@64
            }
          }
        }
        if (files.length <= 0) {
        }
        // push@64
        // set@2579
        picked.set(g.group, true);
      }
    }
    return data;
  }
}

static function <none>(o: hrt.prefab.Model): Bool {
  if (o.name == "asteroid") {
  }
  return false;
}

