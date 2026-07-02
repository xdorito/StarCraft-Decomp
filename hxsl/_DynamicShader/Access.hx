// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl._DynamicShader.Access {
  var kind: Int;
  var index: Int;
  var fields: hl.types.ArrayObj;

  static function __constructor__(kind: hxsl._DynamicShader.Access, index: Int, fields: Int, _: hl.types.ArrayObj) {
    this.kind = kind;
    this.index = index;
    this.fields = fields;
  }
}

