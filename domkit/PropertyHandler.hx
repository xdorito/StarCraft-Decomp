// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.PropertyHandler {
  var parser: Function;
  var defaultValue: Dynamic;
  var apply: Function;
  var transition: Function;

  static function __constructor__(parser: domkit.PropertyHandler, def: Function, applyType: Dynamic, _: Function) {
    this.parser = parser;
    this.defaultValue = def;
    this.apply = applyType;
  }
}

