// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompNumber extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompNumber;

  static function __constructor__(_: domkit.CompNumber) {
    // closure : <none>@25185
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Number@12224(parent);
    } == null) {
    } else {
      // closure : <none>@25186
    }
    // __constructor__@3837
    __constructor__(this, "number", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Number@12224(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$Number;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@25187
    if ((o: ui.comp.Number, v: Bool) -> {
      o.invert = v;
      // update@19661
      o.update();
    } == null) {
    } else {
      // closure : <none>@25188
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@25189
    // closure : <none>@25190
    if ((o: ui.comp.Number, v: other) -> {
      o.input.inputWidth = v;
    } == null) {
    } else {
      // closure : <none>@25191
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@25192
    if ((o: ui.comp.Number, v: Int) -> {
      // set_padZeros@19659
    } == null) {
    } else {
      // closure : <none>@25193
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
  }
}

