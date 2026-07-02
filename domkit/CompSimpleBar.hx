// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSimpleBar extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSimpleBar;

  static function __constructor__(_: domkit.CompSimpleBar) {
    // closure : <none>@26987
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SimpleBar@2232(parent);
    } == null) {
    } else {
      // closure : <none>@26988
    }
    // __constructor__@3837
    __constructor__(this, "simple-bar", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SimpleBar@2232(parent);
    }.<none>, domkit.$CompBitmap.inst);
    this.classValue = ui.comp.$SimpleBar;
    this.parser = domkit.$CompBitmap.inst.parser;
  }
}

