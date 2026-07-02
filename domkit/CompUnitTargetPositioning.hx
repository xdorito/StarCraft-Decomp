// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompUnitTargetPositioning extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompUnitTargetPositioning;

  static function __constructor__(_: domkit.CompUnitTargetPositioning) {
    // closure : <none>@27490
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.UnitTargetPositioning@12901(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27491
    }
    // __constructor__@3837
    __constructor__(this, "unit-target-positioning", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.UnitTargetPositioning@12901(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.ship.$UnitTargetPositioning;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

