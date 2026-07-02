// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompHudArrow extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompHudArrow;

  static function __constructor__(_: domkit.CompHudArrow) {
    // closure : <none>@24276
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.HudArrow@12248(parent);
    } == null) {
    } else {
      // closure : <none>@24277
    }
    // __constructor__@3837
    __constructor__(this, "hud-arrow", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.HudArrow@12248(parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.hud.$HudArrow;
    this.parser = domkit.$CompBaseElement.inst.parser;
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@24278
    if ((o: ui.comp.hud.HudArrow, v: Float) -> {
      o.infoMargin = v;
    } == null) {
    } else {
      // closure : <none>@24279
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
  }
}

