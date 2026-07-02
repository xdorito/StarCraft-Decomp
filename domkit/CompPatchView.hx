// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPatchView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPatchView;

  static function __constructor__(_: domkit.CompPatchView) {
    // closure : <none>@25743
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPatchView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25744
    }
    // __constructor__@3837
    __constructor__(this, "patch-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPatchView cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.elt.$PatchView;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

