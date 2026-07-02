// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCheckbox extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCheckbox;

  static function __constructor__(_: domkit.CompCheckbox) {
    // closure : <none>@20069
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Checkbox@2947(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@20070
    }
    // __constructor__@3837
    __constructor__(this, "checkbox", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Checkbox@2947(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$Checkbox;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

