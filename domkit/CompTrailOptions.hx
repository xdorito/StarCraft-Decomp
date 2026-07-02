// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompTrailOptions extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompTrailOptions;

  static function __constructor__(_: domkit.CompTrailOptions) {
    // closure : <none>@27471
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.TrailOptions@15425(parent);
    } == null) {
    } else {
      // closure : <none>@27472
    }
    // __constructor__@3837
    __constructor__(this, "trail-options", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.TrailOptions@15425(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$TrailOptions;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

