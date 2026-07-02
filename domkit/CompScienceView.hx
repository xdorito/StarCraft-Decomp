// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompScienceView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompScienceView;

  static function __constructor__(_: domkit.CompScienceView) {
    // closure : <none>@26740
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompScienceView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26741
    }
    // __constructor__@3837
    __constructor__(this, "science-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompScienceView cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.elt.$ScienceView;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

