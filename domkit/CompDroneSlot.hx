// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDroneSlot extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDroneSlot;

  static function __constructor__(_: domkit.CompDroneSlot) {
    // closure : <none>@22695
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.b.DroneSlot@14474(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    } == null) {
    } else {
      // closure : <none>@22696
    }
    // __constructor__@3837
    __constructor__(this, "drone-slot", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.b.DroneSlot@14474(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.b.$DroneSlot;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

