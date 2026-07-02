// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCorpoTip extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCorpoTip;

  static function __constructor__(_: domkit.CompCorpoTip) {
    // closure : <none>@21416
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.CorpoTip@12136(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21417
    }
    // __constructor__@3837
    __constructor__(this, "corpo-tip", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.CorpoTip@12136(args.array(0), parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.comp.tip.$CorpoTip;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

