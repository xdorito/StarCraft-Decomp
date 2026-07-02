// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompMask extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompMask;

  static function __constructor__(_: domkit.CompMask) {
    // closure : <none>@24649
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // create@24638
      return create(parent);
    } == null) {
    } else {
      // closure : <none>@24650
    }
    // __constructor__@3837
    __constructor__(this, "mask", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // create@24638
      return create(parent);
    }.<none>, domkit.$CompObject.inst);
    this.classValue = h2d.domkit.$MaskComp;
    this.parser = domkit.$CompObject.inst.parser;
    // closure : parseInt@8585
    // closure : <none>@24651
    if ((o: h2d.Mask, v: Int) -> {
      o.width = v;
    } == null) {
    } else {
      // closure : <none>@24652
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@24653
    if ((o: h2d.Mask, v: Int) -> {
      o.height = v;
    } == null) {
    } else {
      // closure : <none>@24652
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
  }
}

