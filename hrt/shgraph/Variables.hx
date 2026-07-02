// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.$VariableKind extends hl.Enum {

  dynamic function KSwizzle(_: hl.types.ArrayObj): other {
    return KSwizzle(reg0, reg1);
  }

  dynamic function KVar(_: other, _: Dynamic): other {
    return KVar(reg0, reg1, reg2);
  }
}

class hrt.shgraph.$Variables extends hl.Class {
  var getGlobalNameMap_GlobalNameMap: haxe.ds.StringMap;
  var previewSelectName: <none>;
  var Globals: hl.types.ArrayObj;

  dynamic function getFullPath(): <none> {
    if (g._fullNameCache != null) {
      return g._fullNameCache;
    }
    var path = g.name;
    switch (g.varkind.constructorIndex) {
      case 0:
        var parent = g.varkind.1;
        if (parent != null) {
          if (hrt.shgraph.$Variables.Globals.length <= parent) {
          }
          // getFullPath@35730
          // __add__@21
          // __add__@21
          path = getFullPath(hrt.shgraph.$Variables.Globals.array[parent]) + "." + path;
        }
      case 1:
    }
    g._fullNameCache = path;
    return path;
  }

  dynamic function getGlobalNameMap(): haxe.ds.StringMap {
    if (hrt.shgraph.$Variables.getGlobalNameMap_GlobalNameMap == null) {
      while (hrt.shgraph.$Variables.Globals.length > 0) {
        if (hrt.shgraph.$Variables.Globals.length <= 0) {
          var g = null;
        }
        g = hrt.shgraph.$Variables.Globals.array[0];
        var id = 0;
        id++;
        if (g != null) {
          // getFullPath@35730
          // set@533
          new haxe.ds.StringMap@137().set(getFullPath(g), id);
        }
      }
      hrt.shgraph.$Variables.getGlobalNameMap_GlobalNameMap = new haxe.ds.StringMap@137();
    }
    return hrt.shgraph.$Variables.getGlobalNameMap_GlobalNameMap;
  }
}

class hrt.shgraph.Variables {
  static var getGlobalNameMap_GlobalNameMap: haxe.ds.StringMap;
  static var previewSelectName: <none>;
  static var Globals: hl.types.ArrayObj;

  static function getFullPath(g: other): <none> {
    if (g._fullNameCache != null) {
      return g._fullNameCache;
    }
    var path = g.name;
    switch (g.varkind.constructorIndex) {
      case 0:
        var parent = g.varkind.1;
        if (parent != null) {
          if (hrt.shgraph.$Variables.Globals.length <= parent) {
          }
          // getFullPath@35730
          // __add__@21
          // __add__@21
          path = getFullPath(hrt.shgraph.$Variables.Globals.array[parent]) + "." + path;
        }
      case 1:
    }
    g._fullNameCache = path;
    return path;
  }

  static function getGlobalNameMap(): haxe.ds.StringMap {
    if (hrt.shgraph.$Variables.getGlobalNameMap_GlobalNameMap == null) {
      while (hrt.shgraph.$Variables.Globals.length > 0) {
        if (hrt.shgraph.$Variables.Globals.length <= 0) {
          var g = null;
        }
        g = hrt.shgraph.$Variables.Globals.array[0];
        var id = 0;
        id++;
        if (g != null) {
          // getFullPath@35730
          // set@533
          new haxe.ds.StringMap@137().set(getFullPath(g), id);
        }
      }
      hrt.shgraph.$Variables.getGlobalNameMap_GlobalNameMap = new haxe.ds.StringMap@137();
    }
    return hrt.shgraph.$Variables.getGlobalNameMap_GlobalNameMap;
  }
}

static function <none>(): hl.types.ArrayObj {
  // alloc_array@333
  // <none>@334
  var g = <none>(alloc_array([missing expr], 0));
  new dynobj@10325()["type"] = TVec(4, [unknown enum variant]);
  new dynobj@10325()["name"] = "pixelColor";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], null, null);
  if (g.length <= 0) {
    // __expand@84
    g.__expand(0);
  }
  g.array[0] = new dynobj@10325();
  new dynobj@10325()["type"] = TVec(2, [unknown enum variant]);
  new dynobj@10325()["name"] = "calculatedUV";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], null, null);
  if (g.length <= 6) {
    // __expand@84
    g.__expand(6);
  }
  g.array[6] = new dynobj@10325();
  new dynobj@10325()["type"] = [unknown enum variant];
  new dynobj@10325()["name"] = "time";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], 5, null);
  if (g.length <= 3) {
    // __expand@84
    g.__expand(3);
  }
  g.array[3] = new dynobj@10325();
  new dynobj@10325()["type"] = TVec(2, [unknown enum variant]);
  new dynobj@10325()["name"] = "pixelSize";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], 5, null);
  if (g.length <= 4) {
    // __expand@84
    g.__expand(4);
  }
  g.array[4] = new dynobj@10325();
  new dynobj@10325()["type"] = [unknown enum variant];
  new dynobj@10325()["name"] = "global";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], null, null);
  if (g.length <= 5) {
    // __expand@84
    g.__expand(5);
  }
  g.array[5] = new dynobj@10325();
  new dynobj@10325()["type"] = [unknown enum variant];
  new dynobj@10325()["name"] = "input";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], null, null);
  if (g.length <= 7) {
    // __expand@84
    g.__expand(7);
  }
  g.array[7] = new dynobj@10325();
  new dynobj@10325()["type"] = TVec(2, [unknown enum variant]);
  new dynobj@10325()["name"] = "uv";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], 7, null);
  if (g.length <= 8) {
    // __expand@84
    g.__expand(8);
  }
  g.array[8] = new dynobj@10325();
  new dynobj@10325()["type"] = TVec(3, [unknown enum variant]);
  new dynobj@10325()["name"] = "relativePosition";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], null, null);
  if (g.length <= 9) {
    // __expand@84
    g.__expand(9);
  }
  g.array[9] = new dynobj@10325();
  new dynobj@10325()["type"] = TVec(3, [unknown enum variant]);
  new dynobj@10325()["name"] = "transformedPosition";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], null, null);
  if (g.length <= 10) {
    // __expand@84
    g.__expand(10);
  }
  g.array[10] = new dynobj@10325();
  new dynobj@10325()["type"] = TVec(4, [unknown enum variant]);
  new dynobj@10325()["name"] = "projectedPosition";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], null, null);
  if (g.length <= 11) {
    // __expand@84
    g.__expand(11);
  }
  g.array[11] = new dynobj@10325();
  new dynobj@10325()["type"] = TVec(3, [unknown enum variant]);
  new dynobj@10325()["name"] = "normal";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], 7, null);
  if (g.length <= 12) {
    // __expand@84
    g.__expand(12);
  }
  g.array[12] = new dynobj@10325();
  new dynobj@10325()["type"] = TVec(3, [unknown enum variant]);
  new dynobj@10325()["name"] = "fakeNormal";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], null, null);
  if (g.length <= 13) {
    // __expand@84
    g.__expand(13);
  }
  g.array[13] = new dynobj@10325();
  new dynobj@10325()["type"] = TVec(3, [unknown enum variant]);
  new dynobj@10325()["name"] = "transformedNormal";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], null, null);
  if (g.length <= 14) {
    // __expand@84
    g.__expand(14);
  }
  g.array[14] = new dynobj@10325();
  new dynobj@10325()["type"] = [unknown enum variant];
  new dynobj@10325()["name"] = "depth";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], null, null);
  if (g.length <= 15) {
    // __expand@84
    g.__expand(15);
  }
  g.array[15] = new dynobj@10325();
  new dynobj@10325()["type"] = [unknown enum variant];
  new dynobj@10325()["name"] = "metalness";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], null, null);
  if (g.length <= 16) {
    // __expand@84
    g.__expand(16);
  }
  g.array[16] = new dynobj@10325();
  new dynobj@10325()["type"] = [unknown enum variant];
  new dynobj@10325()["name"] = "roughness";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], null, null);
  if (g.length <= 17) {
    // __expand@84
    g.__expand(17);
  }
  g.array[17] = new dynobj@10325();
  new dynobj@10325()["type"] = [unknown enum variant];
  new dynobj@10325()["name"] = "emissive";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], null, null);
  if (g.length <= 18) {
    // __expand@84
    g.__expand(18);
  }
  g.array[18] = new dynobj@10325();
  new dynobj@10325()["type"] = [unknown enum variant];
  new dynobj@10325()["name"] = "occlusion";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], null, null);
  if (g.length <= 19) {
    // __expand@84
    g.__expand(19);
  }
  g.array[19] = new dynobj@10325();
  new dynobj@10325()["type"] = [unknown enum variant];
  new dynobj@10325()["name"] = hrt.shgraph.$Variables.previewSelectName;
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], null, -1);
  if (g.length <= 20) {
    // __expand@84
    g.__expand(20);
  }
  g.array[20] = new dynobj@10325();
  new dynobj@10325()["type"] = TVec(4, [unknown enum variant]);
  new dynobj@10325()["name"] = "_previewColor";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], null, null);
  if (g.length <= 21) {
    // __expand@84
    g.__expand(21);
  }
  g.array[21] = new dynobj@10325();
  new dynobj@10325()["type"] = TVec(3, [unknown enum variant]);
  new dynobj@10325()["name"] = "_sg_out_color";
  // alloc_array@333
  alloc_array([missing expr], 3)[0] = [unknown enum variant];
  alloc_array([missing expr], 3)[1] = [unknown enum variant];
  alloc_array([missing expr], 3)[2] = [unknown enum variant];
  // <none>@334
  new dynobj@10325()["varkind"] = KSwizzle(0, <none>(alloc_array([missing expr], 3)));
  if (g.length <= 27) {
    // __expand@84
    g.__expand(27);
  }
  g.array[27] = new dynobj@10325();
  new dynobj@10325()["type"] = [unknown enum variant];
  new dynobj@10325()["name"] = "_sg_out_alpha";
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = [unknown enum variant];
  // <none>@334
  new dynobj@10325()["varkind"] = KSwizzle(0, <none>(alloc_array([missing expr], 1)));
  if (g.length <= 28) {
    // __expand@84
    g.__expand(28);
  }
  g.array[28] = new dynobj@10325();
  new dynobj@10325()["type"] = [unknown enum variant];
  new dynobj@10325()["name"] = "particleLife";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], null, null);
  if (g.length <= 24) {
    // __expand@84
    g.__expand(24);
  }
  g.array[24] = new dynobj@10325();
  new dynobj@10325()["type"] = [unknown enum variant];
  new dynobj@10325()["name"] = "particleLifeTime";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], null, null);
  if (g.length <= 25) {
    // __expand@84
    g.__expand(25);
  }
  g.array[25] = new dynobj@10325();
  new dynobj@10325()["type"] = [unknown enum variant];
  new dynobj@10325()["name"] = "particleRandom";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], null, null);
  if (g.length <= 26) {
    // __expand@84
    g.__expand(26);
  }
  g.array[26] = new dynobj@10325();
  new dynobj@10325()["type"] = [unknown enum variant];
  new dynobj@10325()["name"] = "camera";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], null, null);
  if (g.length <= 22) {
    // __expand@84
    g.__expand(22);
  }
  g.array[22] = new dynobj@10325();
  new dynobj@10325()["type"] = TVec(3, [unknown enum variant]);
  new dynobj@10325()["name"] = "position";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], 22, null);
  if (g.length <= 23) {
    // __expand@84
    g.__expand(23);
  }
  g.array[23] = new dynobj@10325();
  // alloc_bytes@14396
  alloc_bytes(24)[0 << 3] = 0;
  0++;
  alloc_bytes(24)[0 << 3] = 0;
  0++;
  alloc_bytes(24)[0 << 3] = 0;
  0++;
  // allocF64@57
  switch (allocF64(alloc_bytes(24), 3).length) {
    default:
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Can't create a vector of size " + allocF64(alloc_bytes(24), 3).length)
    case 3:
    case 4:
  }
  // alloc_array@333
  // <none>@334
  while (allocF64(alloc_bytes(24), 3).length > 0) {
    if (allocF64(alloc_bytes(24), 3).length <= 0) {
    }
    0++;
    if (null != null) {
    }
    // push@64
  }
  new dynobj@10325()["type"] = TVec(3, [unknown enum variant]);
  new dynobj@10325()["name"] = "emitterPosition";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], null, null);
  if (null != null) {
  }
  if (null != null) {
  }
  new dynobj@10325()["__init__"] = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], hrt.shgraph.$AstTools.defPos), <none>(alloc_array([missing expr], 0))), TVec(allocF64(alloc_bytes(24), 3).length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
  if (g.length <= 29) {
    // __expand@84
    g.__expand(29);
  }
  g.array[29] = new dynobj@10325();
  new dynobj@10325()["type"] = TSampler([unknown enum variant], false);
  new dynobj@10325()["name"] = "screenShaderInput";
  new dynobj@10325()["varkind"] = KVar([unknown enum variant], 5, null);
  if (g.length <= 30) {
    // __expand@84
    g.__expand(30);
  }
  g.array[30] = new dynobj@10325();
  return g;
}

