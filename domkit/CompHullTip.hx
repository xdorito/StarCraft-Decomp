// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompHullTip extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompHullTip;

  static function __constructor__(_: domkit.CompHullTip) {
    // closure : <none>@24285
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.HullTip@15942(parent);
    } == null) {
    } else {
      // closure : <none>@24286
    }
    // __constructor__@3837
    __constructor__(this, "hull-tip", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.HullTip@15942(parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.comp.tip.$HullTip;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

