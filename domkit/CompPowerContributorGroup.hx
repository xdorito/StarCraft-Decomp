// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPowerContributorGroup extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPowerContributorGroup;

  static function __constructor__(_: domkit.CompPowerContributorGroup) {
    // closure : <none>@25977
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.PowerContributorGroup@11731(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25978
    }
    // __constructor__@3837
    __constructor__(this, "power-contributor-group", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.PowerContributorGroup@11731(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.ship.$PowerContributorGroup;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

