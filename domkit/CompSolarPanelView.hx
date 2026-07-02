// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSolarPanelView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSolarPanelView;

  static function __constructor__(_: domkit.CompSolarPanelView) {
    // closure : <none>@27158
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSolarPanelView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27159
    }
    // __constructor__@3837
    __constructor__(this, "solar-panel-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSolarPanelView cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.input.persona.$SolarPanelView;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

