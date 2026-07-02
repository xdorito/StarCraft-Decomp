// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompChooseShipPopup extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompChooseShipPopup;

  static function __constructor__(_: domkit.CompChooseShipPopup) {
    // closure : <none>@20078
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompChooseShipPopup cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@20079
    }
    // __constructor__@3837
    __constructor__(this, "choose-ship-popup", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompChooseShipPopup cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.editor.$ChooseShipPopup;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

