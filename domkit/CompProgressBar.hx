// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompProgressBar extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompProgressBar;

  static function __constructor__(_: domkit.CompProgressBar) {
    // closure : <none>@26102
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ProgressBar@1162(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@26103
    }
    // __constructor__@3837
    __constructor__(this, "progress-bar", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ProgressBar@1162(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$ProgressBar;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@26104
    if ((o: ui.comp.ProgressBar, v: Bool) -> {
      // set_displayInt@8678
    } == null) {
    } else {
      // closure : <none>@26105
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@26106
    if ((o: ui.comp.ProgressBar, v: Bool) -> {
      // set_inversed@8679
    } == null) {
    } else {
      // closure : <none>@26105
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@26107
    if ((o: ui.comp.ProgressBar, v: Bool) -> {
      // set_addPreview@8677
    } == null) {
    } else {
      // closure : <none>@26105
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@26108
    if ((o: ui.comp.ProgressBar, v: Bool) -> {
      // set_showMax@8676
    } == null) {
    } else {
      // closure : <none>@26105
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseString@8576
    // closure : <none>@26109
    if ((o: ui.comp.ProgressBar, v: <none>) -> {
      // set_suffix@8680
    } == null) {
    } else {
      // closure : <none>@26110
    }
    if (null == null) {
    } else {
      // closure : <none>@19771
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@26111
    if ((o: ui.comp.ProgressBar, v: Bool) -> {
      // set_showText@8682
    } == null) {
    } else {
      // closure : <none>@26105
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@26112
    if ((o: ui.comp.ProgressBar, v: Int) -> {
      // set_elementWidth@8674
    } == null) {
    } else {
      // closure : <none>@26113
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@26114
    if ((o: ui.comp.ProgressBar, v: Int) -> {
      // set_elementCount@8675
    } == null) {
    } else {
      // closure : <none>@26113
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@26115
    if ((o: ui.comp.ProgressBar, v: Bool) -> {
      // set_small@8673
    } == null) {
    } else {
      // closure : <none>@26105
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

