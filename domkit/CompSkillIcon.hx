// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSkillIcon extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSkillIcon;

  static function __constructor__(_: domkit.CompSkillIcon) {
    // closure : <none>@27011
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.SkillIcon@2938(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27012
    }
    // __constructor__@3837
    __constructor__(this, "skill-icon", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.SkillIcon@2938(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$SkillIcon;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

