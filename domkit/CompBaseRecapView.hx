// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompBaseRecapView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompBaseRecapView;

  static function __constructor__(_: domkit.CompBaseRecapView) {
    // closure : <none>@18984
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBaseRecapView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@18985
    }
    // __constructor__@3837
    __constructor__(this, "base-recap-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBaseRecapView cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.b.$BaseRecapView;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

