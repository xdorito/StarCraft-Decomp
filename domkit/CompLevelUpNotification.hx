// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompLevelUpNotification extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompLevelUpNotification;

  static function __constructor__(_: domkit.CompLevelUpNotification) {
    // closure : <none>@24440
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompLevelUpNotification cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24441
    }
    // __constructor__@3837
    __constructor__(this, "level-up-notification", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompLevelUpNotification cannot be constructed")
    }.<none>, domkit.$CompNotification.inst);
    this.classValue = ui.win.$LevelUpNotification;
    this.parser = domkit.$CompNotification.inst.parser;
  }
}

