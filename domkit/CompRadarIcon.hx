// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompRadarIcon extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompRadarIcon;

  static function __constructor__(_: domkit.CompRadarIcon) {
    // closure : <none>@26187
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.RadarIcon@17973(parent);
    } == null) {
    } else {
      // closure : <none>@26188
    }
    // __constructor__@3837
    __constructor__(this, "radar-icon", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.RadarIcon@17973(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$RadarIcon;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

