// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompFluidGatherView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompFluidGatherView;

  static function __constructor__(_: domkit.CompFluidGatherView) {
    // closure : <none>@23486
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFluidGatherView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@23487
    }
    // __constructor__@3837
    __constructor__(this, "fluid-gather-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFluidGatherView cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.ship.$FluidGatherView;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

