// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompStationElevator extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompStationElevator;

  static function __constructor__(_: domkit.CompStationElevator) {
    // closure : <none>@27377
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompStationElevator cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27378
    }
    // __constructor__@3837
    __constructor__(this, "station-elevator", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompStationElevator cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.elt.$StationElevator;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

