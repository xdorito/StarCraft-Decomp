// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompBatteryTip extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompBatteryTip;

  static function __constructor__(_: domkit.CompBatteryTip) {
    // closure : <none>@19040
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.BatteryTip@11747(parent);
    } == null) {
    } else {
      // closure : <none>@19041
    }
    // __constructor__@3837
    __constructor__(this, "battery-tip", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.BatteryTip@11747(parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.comp.tip.$BatteryTip;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

