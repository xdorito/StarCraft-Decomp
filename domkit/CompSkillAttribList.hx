// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSkillAttribList extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSkillAttribList;

  static function __constructor__(_: domkit.CompSkillAttribList) {
    // closure : <none>@27004
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.SkillAttribList@19006(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27005
    }
    // __constructor__@3837
    __constructor__(this, "skill-attrib-list", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.SkillAttribList@19006(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$SkillAttribList;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

