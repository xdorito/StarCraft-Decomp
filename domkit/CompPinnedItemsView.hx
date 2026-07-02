// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPinnedItemsView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPinnedItemsView;

  static function __constructor__(_: domkit.CompPinnedItemsView) {
    // closure : <none>@25818
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPinnedItemsView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25819
    }
    // __constructor__@3837
    __constructor__(this, "pinned-items-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPinnedItemsView cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$PinnedItemsView;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

