// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSpaceRouteListItem extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSpaceRouteListItem;

  static function __constructor__(_: domkit.CompSpaceRouteListItem) {
    // closure : <none>@27305
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.SpaceRouteListItem@19378(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27306
    }
    // __constructor__@3837
    __constructor__(this, "space-route-list-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.SpaceRouteListItem@19378(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.b.$SpaceRouteListItem;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

