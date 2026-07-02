// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompNumpad extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompNumpad;

  static function __constructor__(_: domkit.CompNumpad) {
    // closure : <none>@25211
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompNumpad cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25212
    }
    // __constructor__@3837
    __constructor__(this, "numpad", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompNumpad cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.elt.$Numpad;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

