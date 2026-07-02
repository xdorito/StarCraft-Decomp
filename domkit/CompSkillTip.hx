// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSkillTip extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSkillTip;

  static function __constructor__(_: domkit.CompSkillTip) {
    // closure : <none>@27039
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.SkillTip@12940(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27040
    }
    // __constructor__@3837
    __constructor__(this, "skill-tip", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.SkillTip@12940(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.win.ship.$SkillTip;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

