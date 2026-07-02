// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompItemStudy extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompItemStudy;

  static function __constructor__(_: domkit.CompItemStudy) {
    // closure : <none>@24385
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ItemStudy@16101(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@24386
    }
    // __constructor__@3837
    __constructor__(this, "item-study", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ItemStudy@16101(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$ItemStudy;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

