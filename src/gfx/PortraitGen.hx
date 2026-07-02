// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.$Mode extends hl.Enum {
  var Portrait: other;

  dynamic function Custo(): other {
    return Custo(reg0);
  }
}

class gfx.$PortraitGen extends hl.Class {
  var PORTRAIT_CACHE: haxe.ds.StringMap;
  var CUSTO_CACHE: haxe.ds.EnumValueMap;

  dynamic function clearCache() {
    // iterator@537
    var c = gfx.$PortraitGen.PORTRAIT_CACHE.iterator();
    while (c.hasNext()) {
      c = c.next();
      // dispose@2617
      c.innerTex.dispose();
    }
    gfx.$PortraitGen.PORTRAIT_CACHE = new haxe.ds.StringMap@137();
    // iterator@13573
    c = gfx.$PortraitGen.CUSTO_CACHE.iterator();
    while (c.hasNext()) {
      c = c.next();
      // dispose@2617
      c.innerTex.dispose();
    }
    gfx.$PortraitGen.CUSTO_CACHE = new haxe.ds.EnumValueMap@2251();
  }

  dynamic function get(): h2d.Tile {
    if (elt == null) {
      return getDefault();
    }
    // get@532
    var tile = gfx.$PortraitGen.PORTRAIT_CACHE.get(elt);
    if (tile != null) {
      // isDisposed@8461
      if (!tile.isDisposed()) {
        return tile;
      }
    }
    // get@532
    var npc = $Game._inst.allNpcs.get(elt);
    if (npc != null) {
      // generate@25230
      var tex = new gfx.PortraitGen@16818(npc, [unknown enum variant]).generate(null, true, false);
      // fromTexture@8488
      tile = fromTexture(tex);
      // set@533
      gfx.$PortraitGen.PORTRAIT_CACHE.set(elt, tile);
      return tile;
    }
    return getDefault();
  }

  dynamic function getCusto(): h2d.Tile {
    if (custo == null) {
      return getDefault();
    }
    // get@13570
    var tile = gfx.$PortraitGen.CUSTO_CACHE.get(custo);
    if (tile != null) {
      // isDisposed@8461
      if (!tile.isDisposed()) {
        return tile;
      }
    }
    switch (custo.constructorIndex) {
      case 0:
        var id = custo.0;
        var woman = custo.1;
        var skinColor = custo.2;
        // loadCache@11798
        if (null == null) {
        } else {
          // closure : <none>@24344
        }
        // find@4788
        var npc = find(get_loader().loadCache("prefabs/specials/Custo.prefab", hrt.prefab.$Resource).reloadedVersion(), prefab.$Npc, null.<none>, null, null);
        npc.face = id;
        npc.faceColor = skinColor;
        npc.hair = null;
        npc.woman = woman;
        npc.dummy = false;
        // generate@25230
        var tex = new gfx.PortraitGen@16818(npc, Custo([unknown enum variant])).generate(null, null, null);
      case 1:
        var name = custo.0;
        woman = custo.1;
        if (name == "None") {
          name = null;
        }
        // loadCache@11798
        if (null == null) {
        } else {
          // closure : <none>@24344
        }
        // find@4788
        npc = find(get_loader().loadCache("prefabs/specials/Custo.prefab", hrt.prefab.$Resource).reloadedVersion(), prefab.$Npc, null.<none>, null, null);
        npc.face = 1;
        npc.hair = name;
        npc.woman = woman;
        npc.dummy = true;
        // generate@25230
        tex = new gfx.PortraitGen@16818(npc, Custo([unknown enum variant])).generate(null, null, null);
      case 2:
        var k = custo.0;
        // get@532
        // load@14468
        var p = load($Data.custo.byId.get(k).prefab);
        // toPrefab@11790
        if (null == null) {
        } else {
          // closure : <none>@24344
        }
        // find@4788
        npc = find(p.toPrefab().reloadedVersion(), prefab.$Npc, null.<none>, null, null);
        // generate@25230
        tex = new gfx.PortraitGen@16818(npc, Custo([unknown enum variant])).generate(null, null, null);
    }
    // fromTexture@8488
    tile = fromTexture(tex);
    // set@13569
    gfx.$PortraitGen.CUSTO_CACHE.set(custo, tile);
    return tile;
  }

  dynamic function getDefault(): h2d.Tile {
    // genNoise@2889
    // fromTexture@8488
    return fromTexture(genNoise(256));
  }

  dynamic function __constructor__(mode: prefab.Npc, _: other) {
    this.npc = npc;
    this.mode = mode;
  }
}

class gfx.PortraitGen {
  var npc: prefab.Npc;
  var mode: other;
  static var PORTRAIT_CACHE: haxe.ds.StringMap;
  static var CUSTO_CACHE: haxe.ds.EnumValueMap;

  static function clearCache() {
    // iterator@537
    var c = gfx.$PortraitGen.PORTRAIT_CACHE.iterator();
    while (c.hasNext()) {
      c = c.next();
      // dispose@2617
      c.innerTex.dispose();
    }
    gfx.$PortraitGen.PORTRAIT_CACHE = new haxe.ds.StringMap@137();
    // iterator@13573
    c = gfx.$PortraitGen.CUSTO_CACHE.iterator();
    while (c.hasNext()) {
      c = c.next();
      // dispose@2617
      c.innerTex.dispose();
    }
    gfx.$PortraitGen.CUSTO_CACHE = new haxe.ds.EnumValueMap@2251();
  }

  static function get(elt: <none>): h2d.Tile {
    if (elt == null) {
      return getDefault();
    }
    // get@532
    var tile = gfx.$PortraitGen.PORTRAIT_CACHE.get(elt);
    if (tile != null) {
      // isDisposed@8461
      if (!tile.isDisposed()) {
        return tile;
      }
    }
    // get@532
    var npc = $Game._inst.allNpcs.get(elt);
    if (npc != null) {
      // generate@25230
      var tex = new gfx.PortraitGen@16818(npc, [unknown enum variant]).generate(null, true, false);
      // fromTexture@8488
      tile = fromTexture(tex);
      // set@533
      gfx.$PortraitGen.PORTRAIT_CACHE.set(elt, tile);
      return tile;
    }
    return getDefault();
  }

  static function getCusto(custo: other): h2d.Tile {
    if (custo == null) {
      return getDefault();
    }
    // get@13570
    var tile = gfx.$PortraitGen.CUSTO_CACHE.get(custo);
    if (tile != null) {
      // isDisposed@8461
      if (!tile.isDisposed()) {
        return tile;
      }
    }
    switch (custo.constructorIndex) {
      case 0:
        var id = custo.0;
        var woman = custo.1;
        var skinColor = custo.2;
        // loadCache@11798
        if (null == null) {
        } else {
          // closure : <none>@24344
        }
        // find@4788
        var npc = find(get_loader().loadCache("prefabs/specials/Custo.prefab", hrt.prefab.$Resource).reloadedVersion(), prefab.$Npc, null.<none>, null, null);
        npc.face = id;
        npc.faceColor = skinColor;
        npc.hair = null;
        npc.woman = woman;
        npc.dummy = false;
        // generate@25230
        var tex = new gfx.PortraitGen@16818(npc, Custo([unknown enum variant])).generate(null, null, null);
      case 1:
        var name = custo.0;
        woman = custo.1;
        if (name == "None") {
          name = null;
        }
        // loadCache@11798
        if (null == null) {
        } else {
          // closure : <none>@24344
        }
        // find@4788
        npc = find(get_loader().loadCache("prefabs/specials/Custo.prefab", hrt.prefab.$Resource).reloadedVersion(), prefab.$Npc, null.<none>, null, null);
        npc.face = 1;
        npc.hair = name;
        npc.woman = woman;
        npc.dummy = true;
        // generate@25230
        tex = new gfx.PortraitGen@16818(npc, Custo([unknown enum variant])).generate(null, null, null);
      case 2:
        var k = custo.0;
        // get@532
        // load@14468
        var p = load($Data.custo.byId.get(k).prefab);
        // toPrefab@11790
        if (null == null) {
        } else {
          // closure : <none>@24344
        }
        // find@4788
        npc = find(p.toPrefab().reloadedVersion(), prefab.$Npc, null.<none>, null, null);
        // generate@25230
        tex = new gfx.PortraitGen@16818(npc, Custo([unknown enum variant])).generate(null, null, null);
    }
    // fromTexture@8488
    tile = fromTexture(tex);
    // set@13569
    gfx.$PortraitGen.CUSTO_CACHE.set(custo, tile);
    return tile;
  }

  static function getDefault(): h2d.Tile {
    // genNoise@2889
    // fromTexture@8488
    return fromTexture(genNoise(256));
  }

  static function __constructor__(npc: gfx.PortraitGen, mode: prefab.Npc, _: other) {
    this.npc = npc;
    this.mode = mode;
  }

  function generate(blur: h3d.mat.Texture, useGfxRenderer: other, _: other): h3d.mat.Texture {
    if (blur == null) {
    }
    if (useGfxRenderer == null) {
    }
    var scene = new h3d.scene.Scene@899(null, null);
    if (true) {
      var renderer = new gfx.Renderer@10392();
      // set_renderer@3967
      scene.ctx.useReverseDepth = $Main.PREFS.reverseDepth;
      // initSpacecraftGlobals@14517
      renderer.initSpacecraftGlobals();
    }
    var game = $Game._inst;
    scene.ctx.textures.cache = game.s3d.ctx.textures.cache;
    scene.ctx.textures.position = 10000;
    var res = if (this.mode == [unknown enum variant]) {
      // loadCache@11798
      get_loader().loadCache("prefabs/specials/Portrait.prefab", hrt.prefab.$Resource);
    } else {
      // loadCache@11798
      get_loader().loadCache("prefabs/specials/Custo.prefab", hrt.prefab.$Resource);
    };
    var prefab = res.reloadedVersion();
    // loadPrefab@13681
    if (null == null) {
    } else {
      // closure : <none>@24344
    }
    // find@4788
    var npc = find(prefab, prefab.$Npc, null.<none>, null, null);
    // loadPrefab@13681
    var view = game.cache.loadPrefab(res, this.npc, scene);
    // getTransform@4867
    // setTransform@3945
    view.setTransform(npc.getTransform(null));
    // getObjectByName@3907
    if (scene.getObjectByName(npc.name) != null) {
      if (scene.getObjectByName(npc.name).parent != null) {
        // removeChild@3915
        scene.getObjectByName(npc.name).parent.removeChild(scene.getObjectByName(npc.name));
      }
    }
    // closure : <none>@25423
    if (this.<none> == null) {
    } else {
      // closure : <none>@25424
    }
    // find@4788
    var cam = find(prefab, hrt.prefab.l3d.$Camera, this.<none>.<none>, null, null);
    if (cam != null) {
      // applyTo@13370
      cam.applyTo(scene.camera);
    }
    // syncOnly@3977
    scene.syncOnly(0);
    // get@4782
    // applyProps@13140
    if (tex == null) {
      var size = if (this.mode == [unknown enum variant]) {
        256;
      } else {
        128;
      };
      [missing expr][0] = [unknown enum variant];
      tex = new h3d.mat.Texture@340(size, size, game.s3d.ctx.textures.cache, null);
    }
    var engine = h3d.$Engine.CURRENT;
    // pushTarget@2552
    pushTarget(engine, tex, null, null, null);
    // clear@2560
    engine.clear(0, null, null);
    // render@3980
    scene.render(engine);
    // popTarget@2556
    engine.popTarget();
    if (true) {
      // get@4782
      // apply@25425
    }
    // alloc_array@333
    // <none>@334
    scene.ctx.textures.cache = <none>(alloc_array([missing expr], 0));
    // dispose@3973
    scene.dispose();
    return tex;
  }
}

static function <none>(c: gfx.PortraitGen, _: hrt.prefab.l3d.Camera): Bool {
  if (c.mode.constructorIndex == 1) {
    var cm = c.mode.0;
    if (cm == [unknown enum variant]) {
      if (reg1.name == "bodyCamera") {
      }
      return false;
    }
    if (cm == [unknown enum variant]) {
      if (reg1.name == "faceCamera") {
      }
      return false;
    }
    if (cm == [unknown enum variant]) {
      if (reg1.name == "hairCamera") {
      }
      return false;
    }
    if (cm == [unknown enum variant]) {
      if (reg1.name == "fullCamera") {
      }
      return false;
    }
    return true;
  }
  return true;
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

