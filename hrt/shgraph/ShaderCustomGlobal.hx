// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.$ShaderCustomGlobal extends hl.Class {
  var types: haxe.ds.StringMap;

  dynamic function __constructor__() {
    this.type = "vec4";
    this.name = "";
    // __constructor__@29104
    __constructor__(this);
  }
}

class hrt.shgraph.ShaderCustomGlobal extends hrt.shgraph.ShaderNode {
  var name: <none>;
  var type: <none>;
  var outputs: hl.types.ArrayObj;
  static var types: haxe.ds.StringMap;

  static function __constructor__(_: hrt.shgraph.ShaderCustomGlobal) {
    this.type = "vec4";
    this.name = "";
    // __constructor__@29104
    __constructor__(this);
  }

  function getOutputs(): hl.types.ArrayObj {
    if (this.outputs == null) {
      // get@532
      if (hrt.shgraph.$ShaderCustomGlobal.types.get(this.type) != null) {
      }
      // alloc_array@333
      if (null != null) {
      }
      alloc_array([missing expr], 1)[0] = {name: "output", type: SgFloat(4)};
      // <none>@334
      this.outputs = <none>(alloc_array([missing expr], 1));
    }
    return this.outputs;
  }

  function generate(_: hrt.shgraph.NodeGenContext) {
    var v = null;
    if (this.name != null) {
    }
    v = if (this.name.length > 0) {
      // get@532
      if (hrt.shgraph.$ShaderCustomGlobal.types.get(this.type) != null) {
      }
      if (null != null) {
      }
      ctx.previewDomain(new hxsl.TVar@438(0, this.name, [missing expr], [unknown enum variant], null, [missing expr]));
    } else {
      if (hrt.shgraph.$ShaderCustomGlobal.types.get(this.type) != null) {
      }
      if (null != null) {
      }
      [missing expr][0 << 3] = 0;
      0++;
      [missing expr][0 << 3] = 0;
      0++;
      [missing expr][0 << 3] = 0;
      0++;
      [missing expr][0 << 3] = 1;
      0++;
      switch ([missing expr].length) {
        default:
          throw hrt.shgraph.$ShaderCustomGlobal.types.get(this.type)
        case 3:
        case 4:
      }
      while ([missing expr].length > 0) {
        if ([missing expr].length <= 0) {
        }
        0++;
        if (null != null) {
        }
      }
      if (null != null) {
      }
      if (null != null) {
      }
      new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], hrt.shgraph.$AstTools.defPos), [missing expr]), TVec([missing expr].length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
    };
    if (v.t.constructorIndex == 10) {
      var uv = ctx.domain(6);
      if (null != null) {
      }
      [missing expr][0] = v;
      [missing expr][1] = uv;
      if (null != null) {
      }
    }
  }
}

static function <none>(): haxe.ds.StringMap {
  // set@533
  new haxe.ds.StringMap@137().set("vec4", {display: "Vec4", type: SgFloat(4)});
  // set@533
  new haxe.ds.StringMap@137().set("vec3", {display: "Vec3", type: SgFloat(3)});
  // set@533
  new haxe.ds.StringMap@137().set("vec2", {display: "Vec2", type: SgFloat(2)});
  // set@533
  new haxe.ds.StringMap@137().set("float", {display: "Float", type: SgFloat(1)});
  // set@533
  new haxe.ds.StringMap@137().set("int", {display: "Int", type: [unknown enum variant]});
  // set@533
  new haxe.ds.StringMap@137().set("bool", {display: "Bool", type: [unknown enum variant]});
  // set@533
  new haxe.ds.StringMap@137().set("sampler", {display: "Sampler", type: [unknown enum variant]});
  return new haxe.ds.StringMap@137();
}

