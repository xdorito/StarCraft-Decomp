// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSkillItemConfigPopup extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSkillItemConfigPopup;

  static function __constructor__(_: domkit.CompSkillItemConfigPopup) {
    // closure : <none>@27025
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSkillItemConfigPopup cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27026
    }
    // __constructor__@3837
    __constructor__(this, "skill-item-config-popup", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSkillItemConfigPopup cannot be constructed")
    }.<none>, domkit.$CompPopupMenu.inst);
    this.classValue = ui.comp.$SkillItemConfigPopup;
    this.parser = domkit.$CompPopupMenu.inst.parser;
  }
}

