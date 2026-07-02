// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDropdown extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDropdown;

  static function __constructor__(_: domkit.CompDropdown) {
    // closure : <none>@22698
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Dropdown@12678(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22699
    }
    // __constructor__@3837
    __constructor__(this, "dropdown", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Dropdown@12678(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$Dropdown;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

