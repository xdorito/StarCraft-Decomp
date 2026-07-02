// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompRadarArrow extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompRadarArrow;

  static function __constructor__(_: domkit.CompRadarArrow) {
    // closure : <none>@26149
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.RadarArrow@17957(parent);
    } == null) {
    } else {
      // closure : <none>@26150
    }
    // __constructor__@3837
    __constructor__(this, "radar-arrow", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.RadarArrow@17957(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$RadarArrow;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

