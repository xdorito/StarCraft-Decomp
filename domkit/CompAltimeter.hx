// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompAltimeter extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompAltimeter;

  static function __constructor__(_: domkit.CompAltimeter) {
    // closure : <none>@18867
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompAltimeter cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@18868
    }
    // __constructor__@3837
    __constructor__(this, "altimeter", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompAltimeter cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.ship.$Altimeter;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

