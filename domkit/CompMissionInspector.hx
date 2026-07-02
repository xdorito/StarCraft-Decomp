// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompMissionInspector extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompMissionInspector;

  static function __constructor__(_: domkit.CompMissionInspector) {
    // closure : <none>@25015
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.MissionInspector@11780(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@25016
    }
    // __constructor__@3837
    __constructor__(this, "mission-inspector", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.MissionInspector@11780(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$MissionInspector;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

