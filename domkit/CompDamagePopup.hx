// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDamagePopup extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDamagePopup;

  static function __constructor__(_: domkit.CompDamagePopup) {
    // closure : <none>@21735
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.DamagePopup@13808(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@21736
    }
    // __constructor__@3837
    __constructor__(this, "damage-popup", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.DamagePopup@13808(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$DamagePopup;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

