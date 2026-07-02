// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompLifeBar extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompLifeBar;

  static function __constructor__(_: domkit.CompLifeBar) {
    // closure : <none>@24442
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.u.LifeBar@2292(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24443
    }
    // __constructor__@3837
    __constructor__(this, "life-bar", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.u.LifeBar@2292(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.u.$LifeBar;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

