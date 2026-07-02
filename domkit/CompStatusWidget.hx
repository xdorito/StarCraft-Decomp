// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompStatusWidget extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompStatusWidget;

  static function __constructor__(_: domkit.CompStatusWidget) {
    // closure : <none>@27386
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.StatusWidget@2262(parent);
    } == null) {
    } else {
      // closure : <none>@27387
    }
    // __constructor__@3837
    __constructor__(this, "status-widget", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.StatusWidget@2262(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$StatusWidget;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

