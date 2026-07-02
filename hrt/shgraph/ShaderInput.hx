// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.$ShaderInput extends hl.Class {
  var availableInputs: haxe.ds.StringMap;

  dynamic function __constructor__(_: <none>) {
    if (variable == null) {
    }
    this.variable = "pixelColor";
    // __constructor__@29104
    __constructor__(this);
    this.variable = "pixelColor";
  }
}

class hrt.shgraph.$InputKind extends hl.Enum {

  dynamic function ICustom(_: other): other {
    return ICustom(reg0, reg1);
  }

  dynamic function IGlobal(): other {
    return IGlobal(reg0);
  }
}

// <failed to decompile class hrt.shgraph.ShaderInput>

static function <none>(ctx: hrt.shgraph.NodeGenContext): hxsl.TExpr {
  // alloc_array@333
  alloc_array([missing expr], 3)[0] = [unknown enum variant];
  alloc_array([missing expr], 3)[1] = [unknown enum variant];
  alloc_array([missing expr], 3)[2] = [unknown enum variant];
  // <none>@334
  if (<none>(alloc_array([missing expr], 3)).length == 1) {
  }
  if (null != null) {
  }
  return new hxsl.TExpr@506(TSwiz(ctx.domain(0), <none>(alloc_array([missing expr], 3))), TVec(<none>(alloc_array([missing expr], 3)).length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
}

static function <none>(ctx: hrt.shgraph.NodeGenContext): hxsl.TExpr {
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = [unknown enum variant];
  // <none>@334
  if (<none>(alloc_array([missing expr], 1)).length == 1) {
  }
  if (null != null) {
  }
  return new hxsl.TExpr@506(TSwiz(ctx.domain(0), <none>(alloc_array([missing expr], 1))), TVec(<none>(alloc_array([missing expr], 1)).length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
}

static function <none>(): haxe.ds.StringMap {
  // closure : <none>@42687
  // set@533
  new haxe.ds.StringMap@137().set("pixelColor", {display: "Pixel Color", k: ICustom((ctx: hrt.shgraph.NodeGenContext) -> {
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = [unknown enum variant];
    // <none>@334
    if (<none>(alloc_array([missing expr], 3)).length == 1) {
    }
    if (null != null) {
    }
    return new hxsl.TExpr@506(TSwiz(ctx.domain(0), <none>(alloc_array([missing expr], 3))), TVec(<none>(alloc_array([missing expr], 3)).length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
  }, TVec(3, [unknown enum variant]))});
  // closure : <none>@42688
  // set@533
  new haxe.ds.StringMap@137().set("alpha", {display: "Alpha", k: ICustom((ctx: hrt.shgraph.NodeGenContext) -> {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    if (<none>(alloc_array([missing expr], 1)).length == 1) {
    }
    if (null != null) {
    }
    return new hxsl.TExpr@506(TSwiz(ctx.domain(0), <none>(alloc_array([missing expr], 1))), TVec(<none>(alloc_array([missing expr], 1)).length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
  }, [unknown enum variant])});
  // set@533
  new haxe.ds.StringMap@137().set("calculatedUV", {display: "UV", k: IGlobal(6)});
  // set@533
  new haxe.ds.StringMap@137().set("relativePosition", {display: "Position (Object Space)", k: IGlobal(9)});
  // set@533
  new haxe.ds.StringMap@137().set("transformedPosition", {display: "Position (World Space)", k: IGlobal(10)});
  // set@533
  new haxe.ds.StringMap@137().set("projectedPosition", {display: "Position (View Space)", k: IGlobal(11)});
  // set@533
  new haxe.ds.StringMap@137().set("emitterPosition", {display: "Emitter Position (World Space)", k: IGlobal(29)});
  // set@533
  new haxe.ds.StringMap@137().set("normal", {display: "Normal (Object Space)", k: IGlobal(12)});
  // set@533
  new haxe.ds.StringMap@137().set("transformedNormal", {display: "Normal (World Space)", k: IGlobal(14)});
  // set@533
  new haxe.ds.StringMap@137().set("depth", {display: "Depth", k: IGlobal(15)});
  // set@533
  new haxe.ds.StringMap@137().set("metalness", {display: "Metalness", k: IGlobal(16)});
  // set@533
  new haxe.ds.StringMap@137().set("roughness", {display: "Roughness", k: IGlobal(17)});
  // set@533
  new haxe.ds.StringMap@137().set("emissive", {display: "Emissive", k: IGlobal(18)});
  // set@533
  new haxe.ds.StringMap@137().set("occlusion", {display: "Occlusion", k: IGlobal(19)});
  // set@533
  new haxe.ds.StringMap@137().set("uv", {display: "Source UV", k: IGlobal(8)});
  return new haxe.ds.StringMap@137();
}

