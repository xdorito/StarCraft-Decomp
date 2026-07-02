// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompOverlayAlert extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompOverlayAlert;

  static function __constructor__(_: domkit.CompOverlayAlert) {
    // closure : <none>@25214
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.OverlayAlert@12518(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25215
    }
    // __constructor__@3837
    __constructor__(this, "overlay-alert", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.OverlayAlert@12518(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.$OverlayAlert;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

