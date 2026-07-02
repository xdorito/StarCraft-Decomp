// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompFixedSizeCost extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompFixedSizeCost;

  static function __constructor__(_: domkit.CompFixedSizeCost) {
    // closure : <none>@23282
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FixedSizeCost@12371(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@23283
    }
    // __constructor__@3837
    __constructor__(this, "fixed-size-cost", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FixedSizeCost@12371(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$FixedSizeCost;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

