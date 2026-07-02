// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.nodes.$Fresnel extends hl.Class {
  var SRC: <none>;
  var _variablesInfos: haxe.ds.IntMap;

  dynamic function __constructor__() {
    this.REVERSE = false;
    this.ALPHA_ADD = false;
    this.ALPHA = false;
    this.RGB = true;
    // __constructor__@29126
    __constructor__(this);
  }
}

class hrt.shgraph.nodes.Fresnel extends hrt.shgraph.ShaderNodeHxsl {
  var RGB: Bool;
  var ALPHA: Bool;
  var ALPHA_ADD: Bool;
  var REVERSE: Bool;
  static var SRC: <none>;
  static var _variablesInfos: haxe.ds.IntMap;

  static function __constructor__(_: hrt.shgraph.nodes.Fresnel) {
    this.REVERSE = false;
    this.ALPHA_ADD = false;
    this.ALPHA = false;
    this.RGB = true;
    // __constructor__@29126
    __constructor__(this);
  }

  function getConstValue(_: <none>): other {
    if (name != null) {
      if (name.length == 5) {
        // string_compare@2484
      }
    }
    if (string_compare(name.bytes, "ALPHA", name.length) != 0) {
      if (name != null) {
        if (name.length == 9) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(name.bytes, "ALPHA_ADD", name.length) != 0) {
      if (name != null) {
        if (name.length == 7) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(name.bytes, "REVERSE", name.length) != 0) {
      if (name != null) {
        if (name.length == 3) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(name.bytes, "RGB", name.length) != 0) {
      return 0;
      if (this.ALPHA) {
        return 1;
      }
      return 0;
      if (this.ALPHA_ADD) {
        return 1;
      }
      return 0;
      if (this.REVERSE) {
        return 1;
      }
      return 0;
    }
    if (this.RGB) {
      return 1;
    }
    return 0;
  }
}

