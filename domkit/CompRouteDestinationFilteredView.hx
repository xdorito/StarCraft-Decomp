// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompRouteDestinationFilteredView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompRouteDestinationFilteredView;

  static function __constructor__(_: domkit.CompRouteDestinationFilteredView) {
    // closure : <none>@26424
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.RouteDestinationFilteredView@18189(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@26425
    }
    // __constructor__@3837
    __constructor__(this, "route-destination-filtered-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.RouteDestinationFilteredView@18189(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompFilteredView.inst);
    this.classValue = ui.win.b.$RouteDestinationFilteredView;
    this.parser = domkit.$CompFilteredView.inst.parser;
  }
}

