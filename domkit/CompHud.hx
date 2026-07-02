// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompHud extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompHud;

  static function __constructor__(_: domkit.CompHud) {
    // closure : <none>@24138
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompHud cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24139
    }
    // __constructor__@3837
    __constructor__(this, "hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompHud cannot be constructed")
    }.<none>, domkit.$CompObject.inst);
    this.classValue = ui.comp.$Hud;
    this.parser = domkit.$CompObject.inst.parser;
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@24140
    if ((o: ui.comp.Hud, v: Float) -> {
      if (o.isGalaxy) {
        o.offsetX = -v;
      } else {
        o.offsetZ = v;
      }
    } == null) {
    } else {
      // closure : <none>@24141
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
  }
}

