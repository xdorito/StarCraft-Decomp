// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompFluidTankView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompFluidTankView;

  static function __constructor__(_: domkit.CompFluidTankView) {
    // closure : <none>@23491
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FluidTankView@12578(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@23492
    }
    // __constructor__@3837
    __constructor__(this, "fluid-tank-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FluidTankView@12578(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompItemView.inst);
    this.classValue = ui.comp.$FluidTankView;
    this.parser = domkit.$CompItemView.inst.parser;
  }
}

