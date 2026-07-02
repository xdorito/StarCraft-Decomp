// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSelectItem extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSelectItem;

  static function __constructor__(_: domkit.CompSelectItem) {
    // closure : <none>@26786
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectItem cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26787
    }
    // __constructor__@3837
    __constructor__(this, "select-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectItem cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$SelectItem;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

