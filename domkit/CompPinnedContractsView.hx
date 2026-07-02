// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPinnedContractsView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPinnedContractsView;

  static function __constructor__(_: domkit.CompPinnedContractsView) {
    // closure : <none>@25814
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPinnedContractsView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25815
    }
    // __constructor__@3837
    __constructor__(this, "pinned-contracts-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPinnedContractsView cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$PinnedContractsView;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

