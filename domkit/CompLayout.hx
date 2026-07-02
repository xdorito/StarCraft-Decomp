// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompLayout extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompLayout;

  static function __constructor__(_: domkit.CompLayout) {
    // closure : <none>@24420
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Layout@2217(parent);
    } == null) {
    } else {
      // closure : <none>@24421
    }
    // __constructor__@3837
    __constructor__(this, "layout", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Layout@2217(parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$Layout;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

