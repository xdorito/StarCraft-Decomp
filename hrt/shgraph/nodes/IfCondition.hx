// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.nodes.$IfCondition extends hl.Class {
  var getInputs_inputs: hl.types.ArrayObj;
  var getOutputs_output: hl.types.ArrayObj;

  dynamic function __constructor__() {
    // __constructor__@29104
    __constructor__(this);
  }
}

class hrt.shgraph.nodes.IfCondition extends hrt.shgraph.ShaderNode {
  static var getInputs_inputs: hl.types.ArrayObj;
  static var getOutputs_output: hl.types.ArrayObj;

  static function __constructor__(_: hrt.shgraph.nodes.IfCondition) {
    // __constructor__@29104
    __constructor__(this);
  }

  function getOutputs(): hl.types.ArrayObj {
    return hrt.shgraph.nodes.$IfCondition.getOutputs_output;
  }

  function getInputs(): hl.types.ArrayObj {
    return hrt.shgraph.nodes.$IfCondition.getInputs_inputs;
  }

  function generate(_: hrt.shgraph.NodeGenContext) {
    // getInput@29120
    var cond = ctx.getInput(0, ConstBool(true));
    // getInput@29120
    var vTrue = ctx.getInput(1, Const(1));
    // getInput@29120
    var vFalse = ctx.getInput(2, Const(0));
    // closure : ConstraintFloat@29159
    // getType@29118
    var outType = ctx.getType(SgGeneric(0, (newType: other, previousType: other) -> {
      // closure : <none>@35778
      var getN = (type: other) -> {
        if (type == null) {
          return null;
        }
        switch (type.constructorIndex) {
          default:
            return null;
            return 1;
            if (type.1.constructorIndex == 1) {
              var n = type.0;
              return n;
            }
            return null;
        }
      };
      if (getN(newType) != null) {
        var oldN = getN(newType);
        var newN = oldN;
      } else {
        if (previousType != null) {
          return previousType;
        }
        return [unknown enum variant];
      }
      if (getN(previousType) != null) {
        oldN = getN(previousType);
      }
      var maxN = if (oldN > newN) {
        oldN;
      } else {
        newN;
      };
      switch (maxN) {
        default:
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("invalid float size " + maxN)
          return [unknown enum variant];
          return TVec(reg11, [unknown enum variant]);
      }
    }));
    if (reg13 == null) {
    }
    if (null != null) {
    }
    if (hrt.shgraph.$AstTools.defPos != null) {
    }
    var v = new hxsl.TVar@438(allocVarId(), "output", reg13, [unknown enum variant], null, null);
    if (null != null) {
    }
    ctx.currentPreviewId(new hxsl.TExpr@506(TVarDecl(v, new hxsl.TExpr@506(TIf(cond, vTrue, vFalse), [unknown enum variant], hrt.shgraph.$AstTools.defPos)), v.type, hrt.shgraph.$AstTools.defPos));
    if (null != null) {
    }
    if (null != null) {
    }
  }
}

