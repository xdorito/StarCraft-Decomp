// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompBuildingHud extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompBuildingHud;

  static function __constructor__(_: domkit.CompBuildingHud) {
    // closure : <none>@19732
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.BuildingHud@12259(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@19733
    }
    // __constructor__@3837
    __constructor__(this, "building-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.BuildingHud@12259(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompSpaceObjectHud.inst);
    this.classValue = ui.comp.hud.$BuildingHud;
    this.parser = domkit.$CompSpaceObjectHud.inst.parser;
  }
}

