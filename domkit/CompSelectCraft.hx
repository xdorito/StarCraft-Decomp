// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSelectCraft extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSelectCraft;

  static function __constructor__(_: domkit.CompSelectCraft) {
    // closure : <none>@26754
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectCraft cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26755
    }
    // __constructor__@3837
    __constructor__(this, "select-craft", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectCraft cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.comp.b.$SelectCraft;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

