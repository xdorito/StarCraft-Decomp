// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompInput extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompInput;

  static function __constructor__(_: domkit.CompInput) {
    // closure : <none>@24311
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // create@24289
      return create(parent);
    } == null) {
    } else {
      // closure : <none>@24312
    }
    // __constructor__@3837
    __constructor__(this, "input", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // create@24289
      return create(parent);
    }.<none>, domkit.$CompText.inst);
    this.classValue = h2d.domkit.$InputComp;
    this.parser = domkit.$CompText.inst.parser;
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@24313
    // closure : set_width@24290
    if ((o: h2d.TextInput, v: other) -> {
      o.inputWidth = v;
    } == null) {
    } else {
      // closure : <none>@24314
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_multiline@19546
    if ((o: h2d.TextInput, b: Bool) -> {
      o.multiline = b;
    } == null) {
    } else {
      // closure : <none>@24315
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseTile@8635
    // closure : set_cursor@24291
    if ((o: h2d.TextInput, t: h2d.Tile) -> {
      o.cursorTile = t;
    } == null) {
    } else {
      // closure : <none>@24316
    }
    if (null == null) {
    } else {
      // closure : <none>@18806
    }
    // addHandler@3834
    // closure : parseTile@8635
    // closure : set_selection@24292
    if ((o: h2d.TextInput, t: h2d.Tile) -> {
      o.selectionTile = t;
    } == null) {
    } else {
      // closure : <none>@24316
    }
    if (null == null) {
    } else {
      // closure : <none>@18806
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_edit@21751
    if ((o: h2d.TextInput, b: Bool) -> {
      o.canEdit = b;
    } == null) {
    } else {
      // closure : <none>@24315
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@20517
    }
    // closure : set_backgroundColor@24293
    if ((o: h2d.TextInput, col: other) -> {
      // set_backgroundColor@12361
    } == null) {
    } else {
      // closure : <none>@24314
    }
    // closure : transitionColor@8579
    if (this.parser.transitionColor == null) {
    } else {
      // closure : <none>@20518
    }
    if (this.parser.transitionColor.<none> == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
  }
}

