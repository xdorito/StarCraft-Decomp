// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSpaceRouteItemField extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSpaceRouteItemField;

  static function __constructor__(_: domkit.CompSpaceRouteItemField) {
    // closure : <none>@27298
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.SpaceRouteItemField@19353(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27299
    }
    // __constructor__@3837
    __constructor__(this, "space-route-item-field", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.SpaceRouteItemField@19353(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.b.$SpaceRouteItemField;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

