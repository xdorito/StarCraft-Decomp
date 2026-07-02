// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSliderElt extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSliderElt;

  static function __constructor__(_: domkit.CompSliderElt) {
    // closure : <none>@27071
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SliderElt@2921(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@27072
    }
    // __constructor__@3837
    __constructor__(this, "slider-elt", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SliderElt@2921(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$SliderElt;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

