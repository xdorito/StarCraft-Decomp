// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompResourceHud extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompResourceHud;

  static function __constructor__(_: domkit.CompResourceHud) {
    // closure : <none>@26276
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.ResourceHud@1769(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26277
    }
    // __constructor__@3837
    __constructor__(this, "resource-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.ResourceHud@1769(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.hud.$ResourceHud;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

