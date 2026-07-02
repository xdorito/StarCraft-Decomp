// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.RuleTransition {
  var p: domkit.Property;
  var time: Float;
  var curve: domkit.Curve;
  var next: domkit.RuleTransition;

  static function __constructor__(p: domkit.RuleTransition, time: domkit.Property, curve: Float, _: domkit.Curve) {
    this.p = p;
    this.time = time;
    this.curve = curve;
  }
}

