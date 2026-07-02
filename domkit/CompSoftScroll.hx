// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSoftScroll extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSoftScroll;

  static function __constructor__(_: domkit.CompSoftScroll) {
    // closure : <none>@27090
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.SoftScroll@19193(parent);
    } == null) {
    } else {
      // closure : <none>@27091
    }
    // __constructor__@3837
    __constructor__(this, "soft-scroll", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.SoftScroll@19193(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$SoftScroll;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@27092
    if ((o: ui.win.menu.SoftScroll, v: Float) -> {
      o.scrollSpeed = v;
    } == null) {
    } else {
      // closure : <none>@27093
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@27094
    if ((o: ui.win.menu.SoftScroll, v: Float) -> {
      o.interruptDuration = v;
    } == null) {
    } else {
      // closure : <none>@27093
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@27095
    if ((o: ui.win.menu.SoftScroll, v: Float) -> {
      o.startDelay = v;
    } == null) {
    } else {
      // closure : <none>@27093
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@27096
    if ((o: ui.win.menu.SoftScroll, v: Float) -> {
      o.distorsion = v;
    } == null) {
    } else {
      // closure : <none>@27093
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@27097
    if ((o: ui.win.menu.SoftScroll, v: Float) -> {
      o.fade = v;
    } == null) {
    } else {
      // closure : <none>@27093
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
  }
}

