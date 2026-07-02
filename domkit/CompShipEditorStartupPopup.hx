// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompShipEditorStartupPopup extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompShipEditorStartupPopup;

  static function __constructor__(_: domkit.CompShipEditorStartupPopup) {
    // closure : <none>@26832
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompShipEditorStartupPopup cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26833
    }
    // __constructor__@3837
    __constructor__(this, "ship-editor-startup-popup", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompShipEditorStartupPopup cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.editor.$ShipEditorStartupPopup;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

