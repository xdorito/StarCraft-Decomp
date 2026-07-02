// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSkillBar extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSkillBar;

  static function __constructor__(_: domkit.CompSkillBar) {
    // closure : <none>@27009
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSkillBar cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27010
    }
    // __constructor__@3837
    __constructor__(this, "skill-bar", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSkillBar cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.ship.$SkillBar;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

