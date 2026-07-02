// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompItemTip extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompItemTip;

  static function __constructor__(_: domkit.CompItemTip) {
    // closure : <none>@24387
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.ItemTip@12389(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24388
    }
    // __constructor__@3837
    __constructor__(this, "item-tip", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.ItemTip@12389(args.array(0), parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.comp.tip.$ItemTip;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

