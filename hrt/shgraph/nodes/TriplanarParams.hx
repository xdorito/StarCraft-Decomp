// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.nodes.$TriplanarParams extends hl.Class {
  var SRC: <none>;
  var _variablesInfos: haxe.ds.IntMap;

  dynamic function __constructor__() {
    this.mode = "World";
    // __constructor__@29126
    __constructor__(this);
  }
}

class hrt.shgraph.nodes.TriplanarParams extends hrt.shgraph.ShaderNodeHxsl {
  var mode: <none>;
  static var SRC: <none>;
  static var _variablesInfos: haxe.ds.IntMap;

  static function __constructor__(_: hrt.shgraph.nodes.TriplanarParams) {
    this.mode = "World";
    // __constructor__@29126
    __constructor__(this);
  }

  function getConstValue(_: <none>): other {
    if (name == "MODE") {
      if (this.mode != null) {
        if (this.mode.length == 5) {
          // string_compare@2484
        }
      }
      if (string_compare(this.mode.bytes, "Local", this.mode.length) != 0) {
        if (this.mode != null) {
          if (this.mode.length == 13) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.mode.bytes, "LocalRotation", this.mode.length) != 0) {
        if (this.mode != null) {
          if (this.mode.length == 5) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(this.mode.bytes, "World", this.mode.length) != 0) {
        return 0;
        return 1;
        return 2;
      }
      return 0;
    }
    return 0;
  }
}

