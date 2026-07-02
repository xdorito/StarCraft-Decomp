// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSkillItemConfigLine extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSkillItemConfigLine;

  static function __constructor__(_: domkit.CompSkillItemConfigLine) {
    // closure : <none>@27017
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SkillItemConfigLine@19037(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@27018
    }
    // __constructor__@3837
    __constructor__(this, "skill-item-config-line", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SkillItemConfigLine@19037(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$SkillItemConfigLine;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

