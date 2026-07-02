// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompBeaconIcon extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompBeaconIcon;

  static function __constructor__(_: domkit.CompBeaconIcon) {
    // closure : <none>@19534
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.BeaconIcon@1770(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@19535
    }
    // __constructor__@3837
    __constructor__(this, "beacon-icon", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.BeaconIcon@1770(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$BeaconIcon;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

