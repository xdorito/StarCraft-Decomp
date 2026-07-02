// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPlayerMissionDetails extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPlayerMissionDetails;

  static function __constructor__(_: domkit.CompPlayerMissionDetails) {
    // closure : <none>@25953
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerMissionDetails@17695(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@25954
    }
    // __constructor__@3837
    __constructor__(this, "player-mission-details", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerMissionDetails@17695(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$PlayerMissionDetails;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

