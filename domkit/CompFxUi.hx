// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompFxUi extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompFxUi;

  static function __constructor__(_: domkit.CompFxUi) {
    // closure : <none>@23739
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FxUi@2244(parent);
    } == null) {
    } else {
      // closure : <none>@23740
    }
    // __constructor__@3837
    __constructor__(this, "fx-ui", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FxUi@2244(parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$FxUi;
    this.parser = domkit.$CompBaseElement.inst.parser;
    // closure : parseString@8576
    // closure : <none>@23741
    if ((o: ui.comp.FxUi, v: <none>) -> {
      // set_src@14037
    } == null) {
    } else {
      // closure : <none>@23742
    }
    if (null == null) {
    } else {
      // closure : <none>@19771
    }
    // addHandler@3834
  }
}

