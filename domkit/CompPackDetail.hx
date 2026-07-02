// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPackDetail extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPackDetail;

  static function __constructor__(_: domkit.CompPackDetail) {
    // closure : <none>@25228
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PackDetail@16804(parent);
    } == null) {
    } else {
      // closure : <none>@25229
    }
    // __constructor__@3837
    __constructor__(this, "pack-detail", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PackDetail@16804(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$PackDetail;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

