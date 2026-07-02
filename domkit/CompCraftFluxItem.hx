// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCraftFluxItem extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCraftFluxItem;

  static function __constructor__(_: domkit.CompCraftFluxItem) {
    // closure : <none>@21438
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CraftFluxItem@13648(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@21439
    }
    // __constructor__@3837
    __constructor__(this, "craft-flux-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CraftFluxItem@13648(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$CraftFluxItem;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

