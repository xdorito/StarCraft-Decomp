// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPersonaModelView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPersonaModelView;

  static function __constructor__(_: domkit.CompPersonaModelView) {
    // closure : <none>@25803
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PersonaModelView@14014(parent);
    } == null) {
    } else {
      // closure : <none>@25804
    }
    // __constructor__@3837
    __constructor__(this, "persona-model-view", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PersonaModelView@14014(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$PersonaModelView;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

