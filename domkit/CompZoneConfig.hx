// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompZoneConfig extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompZoneConfig;

  static function __constructor__(_: domkit.CompZoneConfig) {
    // closure : <none>@27632
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompZoneConfig cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27633
    }
    // __constructor__@3837
    __constructor__(this, "zone-config", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompZoneConfig cannot be constructed")
    }.<none>, domkit.$CompFarmView.inst);
    this.classValue = ui.win.b.$ZoneConfig;
    this.parser = domkit.$CompFarmView.inst.parser;
  }
}

