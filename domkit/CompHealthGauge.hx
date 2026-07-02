// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompHealthGauge extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompHealthGauge;

  static function __constructor__(_: domkit.CompHealthGauge) {
    // closure : <none>@24265
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.persona.HealthGauge@15905(parent);
    } == null) {
    } else {
      // closure : <none>@24266
    }
    // __constructor__@3837
    __constructor__(this, "health-gauge", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.persona.HealthGauge@15905(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.persona.$HealthGauge;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

