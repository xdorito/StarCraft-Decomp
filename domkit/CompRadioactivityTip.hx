// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompRadioactivityTip extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompRadioactivityTip;

  static function __constructor__(_: domkit.CompRadioactivityTip) {
    // closure : <none>@26193
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.RadioactivityTip@17644(parent);
    } == null) {
    } else {
      // closure : <none>@26194
    }
    // __constructor__@3837
    __constructor__(this, "radioactivity-tip", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.RadioactivityTip@17644(parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.comp.tip.$RadioactivityTip;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

