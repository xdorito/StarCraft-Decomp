// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompEquipmentsWidget extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompEquipmentsWidget;

  static function __constructor__(_: domkit.CompEquipmentsWidget) {
    // closure : <none>@23080
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.EquipmentsWidget@14018(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@23081
    }
    // __constructor__@3837
    __constructor__(this, "equipments-widget", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.EquipmentsWidget@14018(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$EquipmentsWidget;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

