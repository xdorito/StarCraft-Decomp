// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompTipContent extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompTipContent;

  static function __constructor__(_: domkit.CompTipContent) {
    // closure : <none>@19034
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.TipContent@2222(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@19035
    }
    // __constructor__@3837
    __constructor__(this, "tip-content", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.TipContent@2222(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.tip.$TipContent;
    this.parser = domkit.$CompBaseElement.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@19036
    if ((o: ui.comp.tip.TipContent, v: Bool) -> {
      o.keepIfOutside = v;
    } == null) {
    } else {
      // closure : <none>@19037
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

