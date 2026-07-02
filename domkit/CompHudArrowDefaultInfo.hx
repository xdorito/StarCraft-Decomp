// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompHudArrowDefaultInfo extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompHudArrowDefaultInfo;

  static function __constructor__(_: domkit.CompHudArrowDefaultInfo) {
    // closure : <none>@24280
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.HudArrowDefaultInfo@12253(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24281
    }
    // __constructor__@3837
    __constructor__(this, "hud-arrow-default-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.HudArrowDefaultInfo@12253(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.hud.$HudArrowDefaultInfo;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

