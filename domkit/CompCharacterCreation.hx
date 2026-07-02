// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCharacterCreation extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCharacterCreation;

  static function __constructor__(_: domkit.CompCharacterCreation) {
    // closure : <none>@20045
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCharacterCreation cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@20046
    }
    // __constructor__@3837
    __constructor__(this, "character-creation", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCharacterCreation cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$CharacterCreation;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

