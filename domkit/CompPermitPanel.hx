// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPermitPanel extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPermitPanel;

  static function __constructor__(_: domkit.CompPermitPanel) {
    // closure : <none>@25784
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PermitPanel@13485(parent);
    } == null) {
    } else {
      // closure : <none>@25785
    }
    // __constructor__@3837
    __constructor__(this, "permit-panel", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PermitPanel@13485(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$PermitPanel;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@25786
    if ((o: ui.win.menu.PermitPanel, v: Float) -> {
      o.tabWidth = v;
    } == null) {
    } else {
      // closure : <none>@25787
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@25788
    if ((o: ui.win.menu.PermitPanel, v: Int) -> {
      o.visibleTabs = v;
    } == null) {
    } else {
      // closure : <none>@25789
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
  }
}

