// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompItemView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompItemView;

  static function __constructor__(_: domkit.CompItemView) {
    // closure : <none>@19893
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemView@4323(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@19894
    }
    // __constructor__@3837
    __constructor__(this, "item-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemView@4323(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$ItemView;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseString@8576
    // closure : <none>@19895
    if ((o: ui.comp.ItemView, v: <none>) -> {
      // set_suffix@15896
    } == null) {
    } else {
      // closure : <none>@19896
    }
    if (null == null) {
    } else {
      // closure : <none>@19771
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@19897
    // closure : <none>@19898
    if ((o: ui.comp.ItemView, v: other) -> {
      // set_max@15891
    } == null) {
    } else {
      // closure : <none>@19899
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@19900
    if ((o: ui.comp.ItemView, v: Bool) -> {
      o.showTip = v;
    } == null) {
    } else {
      // closure : <none>@19901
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
    // closure : <none>@19902
    // closure : <none>@19903
    if ((o: ui.comp.ItemView, v: other) -> {
      // set_count@15889
    } == null) {
    } else {
      // closure : <none>@19899
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@19904
    if ((o: ui.comp.ItemView, v: Bool) -> {
      // set_maxIsRequired@15892
    } == null) {
    } else {
      // closure : <none>@19901
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@19905
    if ((o: ui.comp.ItemView, v: Bool) -> {
      // set_isCost@15893
    } == null) {
    } else {
      // closure : <none>@19901
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@19906
    if ((o: ui.comp.ItemView, v: Int) -> {
      // set_zeroPad@15890
    } == null) {
    } else {
      // closure : <none>@19907
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@19908
    if ((o: ui.comp.ItemView, v: Bool) -> {
      // set_known@15894
    } == null) {
    } else {
      // closure : <none>@19901
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseString@8576
    // closure : <none>@19909
    if ((o: ui.comp.ItemView, v: <none>) -> {
      // set_countStr@15895
    } == null) {
    } else {
      // closure : <none>@19896
    }
    if (null == null) {
    } else {
      // closure : <none>@19771
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@19910
    if ((o: ui.comp.ItemView, v: Bool) -> {
      // set_pinned@15886
    } == null) {
    } else {
      // closure : <none>@19901
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

