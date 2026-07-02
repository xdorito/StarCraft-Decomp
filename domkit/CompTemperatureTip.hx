// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompTemperatureTip extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompTemperatureTip;

  static function __constructor__(_: domkit.CompTemperatureTip) {
    // closure : <none>@27415
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.TemperatureTip@17643(parent);
    } == null) {
    } else {
      // closure : <none>@27416
    }
    // __constructor__@3837
    __constructor__(this, "temperature-tip", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.TemperatureTip@17643(parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.comp.tip.$TemperatureTip;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

