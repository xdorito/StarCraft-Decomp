// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompFtoilTip extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompFtoilTip;

  static function __constructor__(_: domkit.CompFtoilTip) {
    // closure : <none>@23686
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.FTOilTip@15473(parent);
    } == null) {
    } else {
      // closure : <none>@23687
    }
    // __constructor__@3837
    __constructor__(this, "ftoil-tip", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.FTOilTip@15473(parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.comp.tip.$FTOilTip;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

