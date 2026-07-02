// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.ConvertField {
  var path: <none>;
  var index: Int;
  var same: Bool;
  var defaultValue: Dynamic;
  var from: other;
  var to: other;
  var conv: Function;
  var written: Bool;

  static function __constructor__(path: hxbit.ConvertField, from: <none>, to: other, _: other) {
    this.path = path;
    this.from = from;
    this.to = to;
  }
}

