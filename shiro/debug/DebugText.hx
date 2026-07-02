// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.debug.DebugText extends h2d.Text {
  var : other;
  static var ref: domkit.CompDebugText;

  static function __constructor__(parent: shiro.debug.DebugText, _: h2d.Object) {
    // __constructor__@8403
    __constructor__(this, get(), parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-text", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-text", null);
    }
  }
}

