// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompProgressBarElement extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompProgressBarElement;

  static function __constructor__(_: domkit.CompProgressBarElement) {
    // closure : <none>@26116
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ProgressBarElement@17879(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26117
    }
    // __constructor__@3837
    __constructor__(this, "progress-bar-element", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ProgressBarElement@17879(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$ProgressBarElement;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : <none>@26118
    if ((o: ui.comp.ProgressBarElement, v: Int) -> {
      // set_previewColor@26093
    } == null) {
    } else {
      // closure : <none>@26119
    }
    if (null == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : <none>@26120
    if ((o: ui.comp.ProgressBarElement, v: Int) -> {
      // set_progressColor@26091
    } == null) {
    } else {
      // closure : <none>@26119
    }
    if (null == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : <none>@26121
    if ((o: ui.comp.ProgressBarElement, v: Int) -> {
      // set_progressBorderColor@26092
    } == null) {
    } else {
      // closure : <none>@26119
    }
    if (null == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : <none>@26122
    if ((o: ui.comp.ProgressBarElement, v: Int) -> {
      // set_previewBorderColor@26094
    } == null) {
    } else {
      // closure : <none>@26119
    }
    if (null == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@26123
    if ((o: ui.comp.ProgressBarElement, v: Int) -> {
      // set_tileMargin@26095
    } == null) {
    } else {
      // closure : <none>@26119
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
  }
}

