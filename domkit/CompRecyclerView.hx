// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompRecyclerView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompRecyclerView;

  static function __constructor__(_: domkit.CompRecyclerView) {
    // closure : <none>@26273
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompRecyclerView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26274
    }
    // __constructor__@3837
    __constructor__(this, "recycler-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompRecyclerView cannot be constructed")
    }.<none>, domkit.$CompProductionBuildingView.inst);
    this.classValue = ui.win.b.$RecyclerView;
    this.parser = domkit.$CompProductionBuildingView.inst.parser;
  }
}

