// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompShuttlePadView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompShuttlePadView;

  static function __constructor__(_: domkit.CompShuttlePadView) {
    // closure : <none>@26985
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompShuttlePadView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26986
    }
    // __constructor__@3837
    __constructor__(this, "shuttle-pad-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompShuttlePadView cannot be constructed")
    }.<none>, domkit.$CompWarehouseView.inst);
    this.classValue = ui.win.b.$ShuttlePadView;
    this.parser = domkit.$CompWarehouseView.inst.parser;
  }
}

