// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.nodes.$Color extends hl.Class {
  var getOutputs_output: hl.types.ArrayObj;

  dynamic function __constructor__() {
    this.a = 1;
    this.b = 0;
    this.g = 0;
    this.r = 0;
    // __constructor__@35743
    __constructor__(this);
  }
}

class hrt.shgraph.nodes.Color extends hrt.shgraph.ShaderConst {
  var r: Float;
  var g: Float;
  var b: Float;
  var a: Float;
  static var getOutputs_output: hl.types.ArrayObj;

  static function __constructor__(_: hrt.shgraph.nodes.Color) {
    this.a = 1;
    this.b = 0;
    this.g = 0;
    this.r = 0;
    // __constructor__@35743
    __constructor__(this);
  }

  function getOutputs(): hl.types.ArrayObj {
    return hrt.shgraph.nodes.$Color.getOutputs_output;
  }

  function generate(_: hrt.shgraph.NodeGenContext) {
    // alloc_bytes@14396
    alloc_bytes(32)[0 << 3] = this.r;
    0++;
    alloc_bytes(32)[0 << 3] = this.g;
    0++;
    alloc_bytes(32)[0 << 3] = this.b;
    0++;
    alloc_bytes(32)[0 << 3] = this.a;
    0++;
    // allocF64@57
    switch (allocF64(alloc_bytes(32), 4).length) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Can't create a vector of size " + allocF64(alloc_bytes(32), 4).length)
      case 3:
      case 4:
    }
    // alloc_array@333
    // <none>@334
    while (allocF64(alloc_bytes(32), 4).length > 0) {
      if (allocF64(alloc_bytes(32), 4).length <= 0) {
      }
      0++;
      if (null != null) {
      }
      // push@64
    }
    if (null != null) {
    }
    if (null != null) {
    }
    // setOutput@29117
    ctx.setOutput(0, new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], hrt.shgraph.$AstTools.defPos), <none>(alloc_array([missing expr], 0))), TVec(allocF64(alloc_bytes(32), 4).length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos));
    // addPreview@29114
    ctx.addPreview(new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], hrt.shgraph.$AstTools.defPos), <none>(alloc_array([missing expr], 0))), TVec(allocF64(alloc_bytes(32), 4).length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos));
  }
}

