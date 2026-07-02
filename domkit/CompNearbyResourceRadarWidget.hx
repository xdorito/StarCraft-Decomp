// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompNearbyResourceRadarWidget extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompNearbyResourceRadarWidget;

  static function __constructor__(_: domkit.CompNearbyResourceRadarWidget) {
    // closure : <none>@25150
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.NearbyResourceRadarWidget@2267(parent);
    } == null) {
    } else {
      // closure : <none>@25151
    }
    // __constructor__@3837
    __constructor__(this, "nearby-resource-radar-widget", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.NearbyResourceRadarWidget@2267(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$NearbyResourceRadarWidget;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

