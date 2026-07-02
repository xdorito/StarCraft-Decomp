// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.domkit.DrawableComp extends h2d.domkit.ObjectComp {
  var tint: h3d.Vector4Impl;
  var smooth: other;
  var colorAdjust: other;
  var tileWrap: Bool;
  var : other;
  static var ref: domkit.CompDrawable;

  static function set_tint(o: h2d.Drawable, v: h3d.Vector4Impl) {
    if (v != null) {
      o.color.x = v.x;
      o.color.y = v.y;
      o.color.z = v.z;
      o.color.w = v.w;
    } else {
      o.color.x = 1;
      o.color.y = 1;
      o.color.z = 1;
      o.color.w = 1;
    }
  }

  static function set_colorAdjust(o: h2d.Drawable, v: other) {
    // adjustColor@3331
    o.adjustColor(v);
  }

  static function __constructor__(_: h2d.domkit.DrawableComp) {
    // __constructor__@18282
    __constructor__(this);
  }
}

