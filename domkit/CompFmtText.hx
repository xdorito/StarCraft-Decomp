// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompFmtText extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompFmtText;

  static function __constructor__(_: domkit.CompFmtText) {
    // closure : <none>@20524
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FmtText@1123(parent);
    } == null) {
    } else {
      // closure : <none>@20525
    }
    // __constructor__@3837
    __constructor__(this, "fmt-text", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FmtText@1123(parent);
    }.<none>, domkit.$CompHtmlText.inst);
    this.classValue = ui.comp.$FmtText;
    this.parser = domkit.$CompHtmlText.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@20526
    if ((o: ui.comp.FmtText, v: Bool) -> {
      // set_upper@8441
    } == null) {
    } else {
      // closure : <none>@20527
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@20528
    // closure : <none>@20529
    if ((o: ui.comp.FmtText, v: other) -> {
      // set_maxSize@8440
    } == null) {
    } else {
      // closure : <none>@20530
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@20531
    if ((o: ui.comp.FmtText, v: Float) -> {
      o.maxSizeScaleLimit = v;
    } == null) {
    } else {
      // closure : <none>@20532
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
  }
}

