// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompAttribute extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompAttribute;

  static function __constructor__(_: domkit.CompAttribute) {
    // closure : <none>@18964
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Attribute@2227(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@18965
    }
    // __constructor__@3837
    __constructor__(this, "attribute", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Attribute@2227(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$Attribute;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseFloat@8586
    // closure capture
    <construct0>().0 = this.parser.parseFloat;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18966
    // closure : <none>@18967
    if ((o: ui.comp.Attribute, v: other) -> {
      // set_diff@14124
    } == null) {
    } else {
      // closure : <none>@18968
    }
    if (null == null) {
    } else {
      // closure : <none>@18446
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@18969
    if ((o: ui.comp.Attribute, v: Float) -> {
      // set_value@14125
    } == null) {
    } else {
      // closure : <none>@18970
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseFloat@8586
    // closure capture
    <construct0>().0 = this.parser.parseFloat;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18971
    // closure : <none>@18972
    if ((o: ui.comp.Attribute, v: other) -> {
      // set_minValue@14126
    } == null) {
    } else {
      // closure : <none>@18968
    }
    if (null == null) {
    } else {
      // closure : <none>@18446
    }
    // addHandler@3834
    // closure : parseFloat@8586
    // closure capture
    <construct0>().0 = this.parser.parseFloat;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18973
    // closure : <none>@18974
    if ((o: ui.comp.Attribute, v: other) -> {
      // set_max@14127
    } == null) {
    } else {
      // closure : <none>@18968
    }
    if (null == null) {
    } else {
      // closure : <none>@18446
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@18975
    if ((o: ui.comp.Attribute, v: Bool) -> {
      o.showTip = v;
    } == null) {
    } else {
      // closure : <none>@18976
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

