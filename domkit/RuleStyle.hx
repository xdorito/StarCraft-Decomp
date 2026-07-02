// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.RuleStyle {
  var p: domkit.Property;
  var value: other;
  var lastHandler: domkit.PropertyHandler;
  var lastValue: Dynamic;
  var next: domkit.RuleStyle;
  var pos: other;

  static function __constructor__(p: domkit.RuleStyle, value: domkit.Property, pos: other, _: other) {
    this.p = p;
    this.value = value;
    this.pos = pos;
  }
}

