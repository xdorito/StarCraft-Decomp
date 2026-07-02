// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSkillsEditor extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSkillsEditor;

  static function __constructor__(_: domkit.CompSkillsEditor) {
    // closure : <none>@27051
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SkillsEditor@2937(parent);
    } == null) {
    } else {
      // closure : <none>@27052
    }
    // __constructor__@3837
    __constructor__(this, "skills-editor", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SkillsEditor@2937(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$SkillsEditor;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

