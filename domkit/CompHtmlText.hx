// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompHtmlText extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompHtmlText;

  static function __constructor__(_: domkit.CompHtmlText) {
    // closure : <none>@20519
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // create@20290
      return create(parent);
    } == null) {
    } else {
      // closure : <none>@20520
    }
    // __constructor__@3837
    __constructor__(this, "html-text", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // create@20290
      return create(parent);
    }.<none>, domkit.$CompText.inst);
    this.classValue = h2d.domkit.$HtmlTextComp;
    this.parser = domkit.$CompText.inst.parser;
    // closure : parseBool@8582
    // closure : set_condenseWhite@20291
    if ((o: h2d.HtmlText, v: Bool) -> {
      // set_condenseWhite@8429
    } == null) {
    } else {
      // closure : <none>@20521
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_propagateInteractiveNode@20292
    if ((o: h2d.HtmlText, v: Bool) -> {
      // set_propagateInteractiveNode@8430
    } == null) {
    } else {
      // closure : <none>@20521
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseTagDefinitions@8618
    // closure : set_tags@20293
    if ((o: h2d.HtmlText, tags: hl.types.ArrayObj) -> {
      // defineHtmlTags@8413
      o.defineHtmlTags(tags);
    } == null) {
    } else {
      // closure : <none>@20522
    }
    if (null == null) {
    } else {
      // closure : <none>@20523
    }
    // addHandler@3834
  }
}

