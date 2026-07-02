// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompScaleGrid extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompScaleGrid;

  static function __constructor__(_: domkit.CompScaleGrid) {
    // closure : <none>@22711
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // create@22702
      return create(parent);
    } == null) {
    } else {
      // closure : <none>@22712
    }
    // __constructor__@3837
    __constructor__(this, "scale-grid", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // create@22702
      return create(parent);
    }.<none>, domkit.$CompDrawable.inst);
    this.classValue = h2d.domkit.$ScaleGridComp;
    this.parser = domkit.$CompDrawable.inst.parser;
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : set_width@22707
    if ((o: h2d.ScaleGrid, v: Float) -> {
      // set_width@11158
    } == null) {
    } else {
      // closure : <none>@22713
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
    // closure : set_height@22708
    if ((o: h2d.ScaleGrid, v: Float) -> {
      // set_height@11159
    } == null) {
    } else {
      // closure : <none>@22713
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_ignoreScale@22703
    if ((o: h2d.ScaleGrid, v: Bool) -> {
      // set_ignoreScale@11156
    } == null) {
    } else {
      // closure : <none>@22714
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : set_borderScale@22704
    if ((o: h2d.ScaleGrid, v: Float) -> {
      // set_borderScale@11157
    } == null) {
    } else {
      // closure : <none>@22713
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_tileBorders@22705
    if ((o: h2d.ScaleGrid, v: Bool) -> {
      // set_tileBorders@11154
    } == null) {
    } else {
      // closure : <none>@22714
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_tileCenter@22706
    if ((o: h2d.ScaleGrid, v: Bool) -> {
      // set_tileCenter@11155
    } == null) {
    } else {
      // closure : <none>@22714
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

