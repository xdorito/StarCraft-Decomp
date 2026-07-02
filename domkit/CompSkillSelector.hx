// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSkillSelector extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSkillSelector;

  static function __constructor__(_: domkit.CompSkillSelector) {
    // closure : <none>@27027
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SkillSelector@2946(parent);
    } == null) {
    } else {
      // closure : <none>@27028
    }
    // __constructor__@3837
    __constructor__(this, "skill-selector", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SkillSelector@2946(parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.comp.$SkillSelector;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

