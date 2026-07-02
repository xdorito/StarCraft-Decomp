// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompWarehouseRouteFilter extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompWarehouseRouteFilter;

  static function __constructor__(_: domkit.CompWarehouseRouteFilter) {
    // closure : <none>@27583
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.WarehouseRouteFilter@19696(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27584
    }
    // __constructor__@3837
    __constructor__(this, "warehouse-route-filter", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.WarehouseRouteFilter@19696(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.b.$WarehouseRouteFilter;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

