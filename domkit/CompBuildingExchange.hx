// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompBuildingExchange extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompBuildingExchange;

  static function __constructor__(_: domkit.CompBuildingExchange) {
    // closure : <none>@19686
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBuildingExchange cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@19687
    }
    // __constructor__@3837
    __constructor__(this, "building-exchange", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBuildingExchange cannot be constructed")
    }.<none>, domkit.$CompExchange.inst);
    this.classValue = ui.win.$BuildingExchange;
    this.parser = domkit.$CompExchange.inst.parser;
  }
}

