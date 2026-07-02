// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCraftFlux extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCraftFlux;

  static function __constructor__(_: domkit.CompCraftFlux) {
    // closure : <none>@21436
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CraftFlux@13646(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21437
    }
    // __constructor__@3837
    __constructor__(this, "craft-flux", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CraftFlux@13646(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$CraftFlux;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

