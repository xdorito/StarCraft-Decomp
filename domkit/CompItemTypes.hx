// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompItemTypes extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompItemTypes;

  static function __constructor__(_: domkit.CompItemTypes) {
    // closure : <none>@24391
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemTypes@16111(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24392
    }
    // __constructor__@3837
    __constructor__(this, "item-types", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemTypes@16111(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$ItemTypes;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

