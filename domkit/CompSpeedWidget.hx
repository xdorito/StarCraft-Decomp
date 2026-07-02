// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSpeedWidget extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSpeedWidget;

  static function __constructor__(_: domkit.CompSpeedWidget) {
    // closure : <none>@27314
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.SpeedWidget@2263(parent);
    } == null) {
    } else {
      // closure : <none>@27315
    }
    // __constructor__@3837
    __constructor__(this, "speed-widget", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.SpeedWidget@2263(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$SpeedWidget;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

