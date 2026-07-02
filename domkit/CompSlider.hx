// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSlider extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSlider;

  static function __constructor__(_: domkit.CompSlider) {
    // closure : <none>@27063
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Slider@2904(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27064
    }
    // __constructor__@3837
    __constructor__(this, "slider", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Slider@2904(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$Slider;
    this.parser = domkit.$CompBaseElement.inst.parser;
    // closure : parseInt@8585
    // closure : <none>@27065
    if ((o: ui.comp.Slider, v: Int) -> {
      // set_width@15633
    } == null) {
    } else {
      // closure : <none>@27066
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@27067
    if ((o: ui.comp.Slider, v: Int) -> {
      // set_height@15634
    } == null) {
    } else {
      // closure : <none>@27066
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
  }
}

