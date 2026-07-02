// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompModuleList extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompModuleList;

  static function __constructor__(_: domkit.CompModuleList) {
    // closure : <none>@25022
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ModuleList@15426(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25023
    }
    // __constructor__@3837
    __constructor__(this, "module-list", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ModuleList@15426(args.array(0), parent);
    }.<none>, domkit.$CompItemFilteredView.inst);
    this.classValue = ui.win.menu.$ModuleList;
    this.parser = domkit.$CompItemFilteredView.inst.parser;
  }
}

