// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.nodes.$Sampler extends hl.Class {
  var SRC: <none>;
  var _variablesInfos: haxe.ds.IntMap;

  dynamic function __constructor__() {
    this.wrap = "Repeat";
    this.filter = "Linear";
    // __constructor__@29126
    __constructor__(this);
  }
}

class hrt.shgraph.nodes.Sampler extends hrt.shgraph.ShaderNodeHxsl {
  var filter: <none>;
  var wrap: <none>;
  static var SRC: <none>;
  static var _variablesInfos: haxe.ds.IntMap;

  static function __constructor__(_: hrt.shgraph.nodes.Sampler) {
    this.wrap = "Repeat";
    this.filter = "Linear";
    // __constructor__@29126
    __constructor__(this);
  }

  function getConstValue(_: <none>): other {
    if (name != null) {
      if (name.length == 6) {
        // string_compare@2484
      }
    }
    if (string_compare(name.bytes, "filter", name.length) != 0) {
      if (name != null) {
        if (name.length == 4) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(name.bytes, "wrap", name.length) != 0) {
      return null;
      if (this.filter == "Nearest") {
        return 0;
      }
      return 1;
    }
    if (this.wrap == "Clamp") {
      return 0;
    }
    if (this.wrap == "ClampX") {
      return 2;
    }
    if (this.wrap == "ClampY") {
      return 3;
    }
    return 1;
  }
}

