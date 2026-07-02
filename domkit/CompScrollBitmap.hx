// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompScrollBitmap extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompScrollBitmap;

  static function __constructor__(_: domkit.CompScrollBitmap) {
    // closure : <none>@26742
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.ScrollBitmap@2265(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26743
    }
    // __constructor__@3837
    __constructor__(this, "scroll-bitmap", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.ScrollBitmap@2265(args.array(0), parent);
    }.<none>, domkit.$CompBitmap.inst);
    this.classValue = ui.win.ship.$ScrollBitmap;
    this.parser = domkit.$CompBitmap.inst.parser;
  }
}

