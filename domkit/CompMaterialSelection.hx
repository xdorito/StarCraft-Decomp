// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompMaterialSelection extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompMaterialSelection;

  static function __constructor__(_: domkit.CompMaterialSelection) {
    // closure : <none>@25007
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.MaterialSelection@2927(parent);
    } == null) {
    } else {
      // closure : <none>@25008
    }
    // __constructor__@3837
    __constructor__(this, "material-selection", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.MaterialSelection@2927(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.editor.comp.$MaterialSelection;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

