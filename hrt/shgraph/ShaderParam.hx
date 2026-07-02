// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.$ShaderParam extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@29104
    __constructor__(this);
  }
}

class hrt.shgraph.ShaderParam extends hrt.shgraph.ShaderNode {
  var parameterId: Int;
  var perInstance: Bool;

  static function __constructor__(_: hrt.shgraph.ShaderParam) {
    // __constructor__@29104
    __constructor__(this);
  }

  function getOutputs(): hl.types.ArrayObj {
    // getVariable@35801
    var variable = this.getVariable();
    switch (variable.type.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Unhandled var type " + string(variable.type))
        var t = SgFloat(1);
      case 5:
        var n = variable.type.0;
        t = SgFloat(n);
      case 10:
        t = [unknown enum variant];
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: variable.name, type: t};
    // <none>@334
    return <none>(alloc_array([missing expr], 1));
  }

  function generate(_: hrt.shgraph.NodeGenContext) {
    // getVariable@35801
    var variable = this.getVariable();
    var v = ctx.explicitVarNames(variable.name, variable.type);
    // setOutput@29117
    ctx.setOutput(0, v);
    if (v.t.constructorIndex == 10) {
      var uv = ctx.domain(6);
      if (null != null) {
      }
      [missing expr][0] = v;
      [missing expr][1] = uv;
      if (null != null) {
      }
      // addPreview@29114
      ctx.addPreview(new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], hrt.shgraph.$AstTools.defPos), [missing expr]), TVec(4, [unknown enum variant]), hrt.shgraph.$AstTools.defPos));
    } else {
      // addPreview@29114
      ctx.addPreview(v);
    }
  }

  function getVariable(): hxsl.TVar {
    // getParameter@25444
    return this.graph.parent.getParameter(this.parameterId).variable;
  }

  function loadProperties(_: Dynamic) {
    // field@15987
    this.parameterId = field(props, "parameterId");
    // field@15987
    this.perInstance = field(props, "perInstance");
  }

  function saveProperties(): Dynamic {
    var parameters = {parameterId: this.parameterId, perInstance: this.perInstance};
    return parameters;
  }
}

