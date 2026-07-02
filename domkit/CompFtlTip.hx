// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompFtlTip extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompFtlTip;

  static function __constructor__(_: domkit.CompFtlTip) {
    // closure : <none>@23681
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.FtlTip@14393(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@23682
    }
    // __constructor__@3837
    __constructor__(this, "ftl-tip", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.FtlTip@14393(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompTipContent.inst);
    this.classValue = ui.comp.tip.$FtlTip;
    this.parser = domkit.$CompTipContent.inst.parser;
  }
}

