// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPowerInfo extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPowerInfo;

  static function __constructor__(_: domkit.CompPowerInfo) {
    // closure : <none>@25999
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.PowerInfo@12277(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26000
    }
    // __constructor__@3837
    __constructor__(this, "power-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.PowerInfo@12277(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.b.$PowerInfo;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

