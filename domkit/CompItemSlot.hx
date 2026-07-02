// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompItemSlot extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompItemSlot;

  static function __constructor__(_: domkit.CompItemSlot) {
    // closure : <none>@24380
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemSlot@14475(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24381
    }
    // __constructor__@3837
    __constructor__(this, "item-slot", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemSlot@14475(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$ItemSlot;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

