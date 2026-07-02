// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.domkit.TextComp extends h2d.domkit.DrawableComp {
  var font: h2d.Font;
  var letterSpacing: Int;
  var lineSpacing: Int;
  var lineBreak: Bool;
  var maxWidth: other;
  var textAlign: other;
  var textShadow: other;
  var color: other;
  var : other;
  static var ref: domkit.CompText;

  static function set_font(t: h2d.Text, v: h2d.Font) {
    if (v == null) {
    }
  }

  static function set_lineBreak(t: h2d.Text, v: Bool) {
    // set_lineBreak@8380
  }

  static function set_textShadow(t: h2d.Text, v: other) {
    t.dropShadow = v;
  }

  static function create(parent: h2d.Object): h2d.Text {
    return new h2d.Text@1108(get(), parent);
  }

  static function set_color(t: h2d.Text, v: other) {
    if (v == null) {
    }
  }

  static function __constructor__(_: h2d.domkit.TextComp) {
    this.textAlign = [unknown enum variant];
    this.lineSpacing = 0;
    this.letterSpacing = 0;
    // __constructor__@18776
    __constructor__(this);
  }
}

