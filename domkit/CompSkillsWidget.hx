// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSkillsWidget extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSkillsWidget;

  static function __constructor__(_: domkit.CompSkillsWidget) {
    // closure : <none>@27053
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.SkillsWidget@2261(parent);
    } == null) {
    } else {
      // closure : <none>@27054
    }
    // __constructor__@3837
    __constructor__(this, "skills-widget", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.SkillsWidget@2261(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$SkillsWidget;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

