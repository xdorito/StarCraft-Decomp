// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompColorBox extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompColorBox;

  static function __constructor__(_: domkit.CompColorBox) {
    // closure : <none>@20163
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ColorBox@2922(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@20164
    }
    // __constructor__@3837
    __constructor__(this, "color-box", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ColorBox@2922(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$ColorBox;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

