// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompListView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompListView;

  static function __constructor__(_: domkit.CompListView) {
    // closure : <none>@24452
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.ListView@13968(parent);
    } == null) {
    } else {
      // closure : <none>@24453
    }
    // __constructor__@3837
    __constructor__(this, "list-view", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.ListView@13968(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$ListView;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

