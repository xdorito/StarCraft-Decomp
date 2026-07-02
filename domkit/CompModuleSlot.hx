// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompModuleSlot extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompModuleSlot;

  static function __constructor__(_: domkit.CompModuleSlot) {
    // closure : <none>@25027
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.ModuleSlot@16710(parent);
    } == null) {
    } else {
      // closure : <none>@25028
    }
    // __constructor__@3837
    __constructor__(this, "module-slot", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.ModuleSlot@16710(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.editor.comp.$ModuleSlot;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

