// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSegmentHud extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSegmentHud;

  static function __constructor__(_: domkit.CompSegmentHud) {
    // closure : <none>@26746
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSegmentHud cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26747
    }
    // __constructor__@3837
    __constructor__(this, "segment-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSegmentHud cannot be constructed")
    }.<none>, domkit.$CompHud.inst);
    this.classValue = ui.win.menu.galaxy.$SegmentHud;
    this.parser = domkit.$CompHud.inst.parser;
  }
}

