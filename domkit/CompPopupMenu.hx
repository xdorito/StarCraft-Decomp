// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPopupMenu extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPopupMenu;

  static function __constructor__(_: domkit.CompPopupMenu) {
    // closure : <none>@25974
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPopupMenu cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25975
    }
    // __constructor__@3837
    __constructor__(this, "popup-menu", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPopupMenu cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.comp.$PopupMenu;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

