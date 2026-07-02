// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPlayerProgression extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPlayerProgression;

  static function __constructor__(_: domkit.CompPlayerProgression) {
    // closure : <none>@25970
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerProgression@17717(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25971
    }
    // __constructor__@3837
    __constructor__(this, "player-progression", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerProgression@17717(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$PlayerProgression;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

