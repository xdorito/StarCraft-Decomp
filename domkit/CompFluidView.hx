// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompFluidView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompFluidView;

  static function __constructor__(_: domkit.CompFluidView) {
    // closure : <none>@23495
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FluidView@15331(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@23496
    }
    // __constructor__@3837
    __constructor__(this, "fluid-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FluidView@15331(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompItemView.inst);
    this.classValue = ui.comp.$FluidView;
    this.parser = domkit.$CompItemView.inst.parser;
  }
}

