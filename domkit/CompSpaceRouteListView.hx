// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSpaceRouteListView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSpaceRouteListView;

  static function __constructor__(_: domkit.CompSpaceRouteListView) {
    // closure : <none>@27310
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.SpaceRouteListView@18966(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27311
    }
    // __constructor__@3837
    __constructor__(this, "space-route-list-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.SpaceRouteListView@18966(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.b.$SpaceRouteListView;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

