// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSelectPathwayHolderDialog extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSelectPathwayHolderDialog;

  static function __constructor__(_: domkit.CompSelectPathwayHolderDialog) {
    // closure : <none>@26795
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectPathwayHolderDialog cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26796
    }
    // __constructor__@3837
    __constructor__(this, "select-pathway-holder-dialog", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectPathwayHolderDialog cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$SelectPathwayHolderDialog;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

