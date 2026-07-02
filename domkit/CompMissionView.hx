// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompMissionView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompMissionView;

  static function __constructor__(_: domkit.CompMissionView) {
    // closure : <none>@25017
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompMissionView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25018
    }
    // __constructor__@3837
    __constructor__(this, "mission-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompMissionView cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$MissionView;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

