// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompListViewItem extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompListViewItem;

  static function __constructor__(_: domkit.CompListViewItem) {
    // closure : <none>@24454
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.ListViewItem@13969(parent);
    } == null) {
    } else {
      // closure : <none>@24455
    }
    // __constructor__@3837
    __constructor__(this, "list-view-item", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.ListViewItem@13969(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$ListViewItem;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

