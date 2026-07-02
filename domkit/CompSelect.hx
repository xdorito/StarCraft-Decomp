// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSelect extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSelect;

  static function __constructor__(_: domkit.CompSelect) {
    // closure : <none>@26752
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Select@11635(parent);
    } == null) {
    } else {
      // closure : <none>@26753
    }
    // __constructor__@3837
    __constructor__(this, "select", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Select@11635(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$Select;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

