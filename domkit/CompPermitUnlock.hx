// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPermitUnlock extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPermitUnlock;

  static function __constructor__(_: domkit.CompPermitUnlock) {
    // closure : <none>@25790
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PermitUnlock@17250(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25791
    }
    // __constructor__@3837
    __constructor__(this, "permit-unlock", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PermitUnlock@17250(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$PermitUnlock;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

