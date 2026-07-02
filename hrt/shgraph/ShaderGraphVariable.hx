// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.ShaderGraphVariable {
  var name: <none>;
  var type: other;
  var defValue: Dynamic;
  var isColor: Bool;
  var isGlobal: Bool;

  static function __constructor__(name: hrt.shgraph.ShaderGraphVariable, type: <none>, defValue: other, isColor: Dynamic, isGlobal: other, _: other) {
    this.isGlobal = false;
    this.isColor = false;
    this.name = name;
    this.type = type;
    this.defValue = defValue;
    if (isColor != null) {
      this.isColor = isColor;
    }
    if (isGlobal != null) {
      this.isGlobal = isGlobal;
    }
  }
}

