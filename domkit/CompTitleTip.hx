// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompTitleTip extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompTitleTip;

  static function __constructor__(_: domkit.CompTitleTip) {
    // closure : <none>@19038
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.TitleTip@2945(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@19039
    }
    // __constructor__@3837
    __constructor__(this, "title-tip", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.TitleTip@2945(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompTipContent.inst);
    this.classValue = ui.comp.tip.$TitleTip;
    this.parser = domkit.$CompTipContent.inst.parser;
  }
}

