// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCraftTip extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCraftTip;

  static function __constructor__(_: domkit.CompCraftTip) {
    // closure : <none>@21552
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.CraftTip@13687(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@21553
    }
    // __constructor__@3837
    __constructor__(this, "craft-tip", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.CraftTip@13687(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.comp.tip.$CraftTip;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

