// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompWarehouseView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompWarehouseView;

  static function __constructor__(_: domkit.CompWarehouseView) {
    // closure : <none>@26906
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompWarehouseView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26907
    }
    // __constructor__@3837
    __constructor__(this, "warehouse-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompWarehouseView cannot be constructed")
    }.<none>, domkit.$CompBuildingWindow.inst);
    this.classValue = ui.win.b.$WarehouseView;
    this.parser = domkit.$CompBuildingWindow.inst.parser;
  }
}

