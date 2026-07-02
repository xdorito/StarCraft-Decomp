// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompHealthTip extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompHealthTip;

  static function __constructor__(_: domkit.CompHealthTip) {
    // closure : <none>@24270
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.HealthTip@15910(parent);
    } == null) {
    } else {
      // closure : <none>@24271
    }
    // __constructor__@3837
    __constructor__(this, "health-tip", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.HealthTip@15910(parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.comp.tip.$HealthTip;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

