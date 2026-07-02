// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.ExternVarDef {
  var v: hxsl.TVar;
  var defValue: Dynamic;
  var __init__: hxsl.TExpr;
  var paramIndex: other;

  static function __constructor__(v: hrt.shgraph.ExternVarDef, defValue: hxsl.TVar, __init__: Dynamic, paramIndex: hxsl.TExpr, _: other) {
    this.paramIndex = null;
    this.v = v;
    this.defValue = defValue;
    this.__init__ = __init__;
    if (paramIndex != null) {
      this.paramIndex = paramIndex;
    }
  }
}

