// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPermits extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPermits;

  static function __constructor__(_: domkit.CompPermits) {
    // closure : <none>@21310
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPermits cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21311
    }
    // __constructor__@3837
    __constructor__(this, "permits", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPermits cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$Permits;
    this.parser = domkit.$CompMenuWindow.inst.parser;
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@21312
    if ((o: ui.win.menu.Permits, v: Float) -> {
      o.scrollSpeed = v;
    } == null) {
    } else {
      // closure : <none>@21313
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@21314
    if ((o: ui.win.menu.Permits, v: Int) -> {
      o.treeWidth = v;
    } == null) {
    } else {
      // closure : <none>@21315
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@21316
    if ((o: ui.win.menu.Permits, v: Int) -> {
      o.treeHeight = v;
    } == null) {
    } else {
      // closure : <none>@21315
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@21317
    if ((o: ui.win.menu.Permits, v: Float) -> {
      o.zoomMin = v;
    } == null) {
    } else {
      // closure : <none>@21313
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
    // closure : <none>@21318
    if ((o: ui.win.menu.Permits, v: Float) -> {
      o.zoomMax = v;
    } == null) {
    } else {
      // closure : <none>@21313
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
    // closure : <none>@21319
    if ((o: ui.win.menu.Permits, v: Float) -> {
      o.lineLength = v;
    } == null) {
    } else {
      // closure : <none>@21313
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : <none>@21320
    if ((o: ui.win.menu.Permits, v: Int) -> {
      o.lineColorHover = v;
    } == null) {
    } else {
      // closure : <none>@21315
    }
    if (null == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@21321
    if ((o: ui.win.menu.Permits, v: Float) -> {
      o.glowLengthHover = v;
    } == null) {
    } else {
      // closure : <none>@21313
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
    // closure : <none>@21322
    if ((o: ui.win.menu.Permits, v: Float) -> {
      o.glowAlphaHover = v;
    } == null) {
    } else {
      // closure : <none>@21313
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
    // closure : <none>@21323
    if ((o: ui.win.menu.Permits, v: Float) -> {
      o.glowGainHover = v;
    } == null) {
    } else {
      // closure : <none>@21313
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : <none>@21324
    if ((o: ui.win.menu.Permits, v: Int) -> {
      o.lineColorSelect = v;
    } == null) {
    } else {
      // closure : <none>@21315
    }
    if (null == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@21325
    if ((o: ui.win.menu.Permits, v: Float) -> {
      o.glowGainSelect = v;
    } == null) {
    } else {
      // closure : <none>@21313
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
    // closure : <none>@21326
    if ((o: ui.win.menu.Permits, v: Float) -> {
      o.glowLengthSelect = v;
    } == null) {
    } else {
      // closure : <none>@21313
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
    // closure : <none>@21327
    if ((o: ui.win.menu.Permits, v: Float) -> {
      o.glowAlphaSelect = v;
    } == null) {
    } else {
      // closure : <none>@21313
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : <none>@21328
    if ((o: ui.win.menu.Permits, v: Int) -> {
      o.lineColorUnselect = v;
    } == null) {
    } else {
      // closure : <none>@21315
    }
    if (null == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@21329
    if ((o: ui.win.menu.Permits, v: Float) -> {
      o.glowAlphaUnselect = v;
    } == null) {
    } else {
      // closure : <none>@21313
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
    // closure : <none>@21330
    if ((o: ui.win.menu.Permits, v: Float) -> {
      o.glowLengthUnselect = v;
    } == null) {
    } else {
      // closure : <none>@21313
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
    // closure : <none>@21331
    if ((o: ui.win.menu.Permits, v: Float) -> {
      o.glowGainUnselect = v;
    } == null) {
    } else {
      // closure : <none>@21313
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
    // closure : <none>@21332
    if ((o: ui.win.menu.Permits, v: Float) -> {
      if (v != o.nodeMarginX) {
        o.nodeMarginX = v;
        o.needRebuild = true;
      }
    } == null) {
    } else {
      // closure : <none>@21313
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
    // closure : <none>@21333
    if ((o: ui.win.menu.Permits, v: Float) -> {
      if (v != o.nodeMarginY) {
        o.nodeMarginY = v;
        o.needRebuild = true;
      }
    } == null) {
    } else {
      // closure : <none>@21313
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
  }
}

