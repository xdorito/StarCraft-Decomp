// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPlayerMissionList extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPlayerMissionList;

  static function __constructor__(_: domkit.CompPlayerMissionList) {
    // closure : <none>@25959
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerMissionList@17703(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@25960
    }
    // __constructor__@3837
    __constructor__(this, "player-mission-list", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerMissionList@17703(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompDropdown.inst);
    this.classValue = ui.win.menu.$PlayerMissionList;
    this.parser = domkit.$CompDropdown.inst.parser;
  }
}

