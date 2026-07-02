// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDrawable extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDrawable;

  static function __constructor__(_: domkit.CompDrawable) {
    // closure : <none>@19574
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new h2d.Drawable@432(parent);
    } == null) {
    } else {
      // closure : <none>@19575
    }
    // __constructor__@3837
    __constructor__(this, "drawable", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new h2d.Drawable@432(parent);
    }.<none>, domkit.$CompObject.inst);
    this.classValue = h2d.domkit.$DrawableComp;
    this.parser = domkit.$CompObject.inst.parser;
    // closure : parseColorF@8598
    // closure : set_tint@18774
    if ((o: h2d.Drawable, v: h3d.Vector4Impl) -> {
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
    } == null) {
    } else {
      // closure : <none>@19576
    }
    // closure : transitionColorF@8597
    if (this.parser.transitionColorF == null) {
    } else {
      // closure : <none>@19577
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure capture
    <construct0>().0 = this.parser.parseBool;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@19578
    // closure : <none>@19579
    if ((o: h2d.Drawable, v: other) -> {
      o.smooth = v;
    } == null) {
    } else {
      // closure : <none>@19580
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseColorAdjust@8614
    // closure : set_colorAdjust@18775
    if ((o: h2d.Drawable, v: other) -> {
      // adjustColor@3331
      o.adjustColor(v);
    } == null) {
    } else {
      // closure : <none>@19581
    }
    // closure : transitionColorAdjust@8613
    if (this.parser.transitionColorAdjust == null) {
    } else {
      // closure : <none>@19582
    }
    if (this.parser.transitionColorAdjust.<none> == null) {
    } else {
      // closure : <none>@19583
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@19584
    if ((o: h2d.Drawable, v: Bool) -> {
      // set_tileWrap@3326
    } == null) {
    } else {
      // closure : <none>@19585
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

