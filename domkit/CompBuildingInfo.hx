// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompBuildingInfo extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompBuildingInfo;

  static function __constructor__(_: domkit.CompBuildingInfo) {
    // closure : <none>@19738
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.BuildingInfo@12270(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@19739
    }
    // __constructor__@3837
    __constructor__(this, "building-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.BuildingInfo@12270(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.b.$BuildingInfo;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

