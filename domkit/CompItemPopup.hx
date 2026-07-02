// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompItemPopup extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompItemPopup;

  static function __constructor__(_: domkit.CompItemPopup) {
    // closure : <none>@24357
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemPopup@16067(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24358
    }
    // __constructor__@3837
    __constructor__(this, "item-popup", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemPopup@16067(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$ItemPopup;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

