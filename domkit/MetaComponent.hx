// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompBaseElement extends domkit.Component {
  var parser: lib.CssParser;
  static var parseBackgroundType_withParam: hl.types.ArrayObj;
  static var parseBackgroundType_withoutParam: hl.types.ArrayObj;
  static var parseBackgroundType_all: hl.types.ArrayObj;
  static var parseBackgroundType_idents: hl.types.ArrayObj;
  static var parseBackgroundType_fallback: hl.types.ArrayObj;
  static var inst: domkit.CompBaseElement;

  static function __constructor__(_: domkit.CompBaseElement) {
    // closure : <none>@18833
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.BaseElement@1094(parent);
    } == null) {
    } else {
      // closure : <none>@18834
    }
    // __constructor__@3837
    __constructor__(this, "base-element", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.BaseElement@1094(parent);
    }.<none>, domkit.$CompFlow.inst);
    this.classValue = ui.comp.$BaseElement;
    this.parser = domkit.$CompFlow.inst.parser;
    // closure : parseBackgroundType@11065
    // closure : <none>@18835
    if ((o: ui.comp.BaseElement, v: other) -> {
      // set_backgroundType@8365
    } == null) {
    } else {
      // closure : <none>@18836
    }
    if (null == null) {
    } else {
      // closure : <none>@18837
    }
    // addHandler@3834
  }

  function parseBackgroundType(_: other): other {
    switch (css.constructorIndex) {
      default:
        // invalidProp@8574
        return this.parser.invalidProp(null);
        var i = css.0;
        // indexOf@75
        var idx = domkit.$CompBaseElement.parseBackgroundType_idents.indexOf(i, null);
        if (0 > idx) {
          // indexOf@75
          idx = domkit.$CompBaseElement.parseBackgroundType_fallback.indexOf(i, null);
        }
        if (0 > idx) {
          // __add__@21
          // join@61
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " should be " + domkit.$CompBaseElement.parseBackgroundType_idents.join("|"));
        }
        var named = if (domkit.$CompBaseElement.parseBackgroundType_all.length <= idx) {
          null;
        } else {
          domkit.$CompBaseElement.parseBackgroundType_all.array[idx];
        };
        // contains@73
        if (domkit.$CompBaseElement.parseBackgroundType_withoutParam.contains(named)) {
          // createEnumIndex@16371
          return createEnumIndex(ui.comp.$BackgroundType, idx, null);
        }
        // __add__@21
        // invalidProp@8574
        return this.parser.invalidProp(i + " requires parameters");
        i = css.0;
        var callArgs = css.1;
        // indexOf@75
        idx = domkit.$CompBaseElement.parseBackgroundType_idents.indexOf(i, null);
        if (0 > idx) {
          // indexOf@75
          idx = domkit.$CompBaseElement.parseBackgroundType_fallback.indexOf(i, null);
        }
        if (0 > idx) {
          // __add__@21
          // join@61
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " should be " + domkit.$CompBaseElement.parseBackgroundType_idents.join("|"));
        }
        named = if (domkit.$CompBaseElement.parseBackgroundType_all.length <= idx) {
          null;
        } else {
          domkit.$CompBaseElement.parseBackgroundType_all.array[idx];
        };
        // contains@73
        if (!domkit.$CompBaseElement.parseBackgroundType_withParam.contains(named)) {
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " requires no parameters");
        }
        // __add__@21
        // join@61
        // __add__@21
        // invalidProp@8574
        return this.parser.invalidProp(i + " should be " + domkit.$CompBaseElement.parseBackgroundType_idents.join("|"));
    }
  }
}

class domkit.$CompFmtText extends hl.Class {
  var inst: domkit.CompFmtText;

  dynamic function __constructor__() {
    // closure : <none>@20524
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FmtText@1123(parent);
    } == null) {
    } else {
      // closure : <none>@20525
    }
    // __constructor__@3837
    __constructor__(this, "fmt-text", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FmtText@1123(parent);
    }.<none>, domkit.$CompHtmlText.inst);
    this.classValue = ui.comp.$FmtText;
    this.parser = domkit.$CompHtmlText.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@20526
    if ((o: ui.comp.FmtText, v: Bool) -> {
      // set_upper@8441
    } == null) {
    } else {
      // closure : <none>@20527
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
    // closure : <none>@20528
    // closure : <none>@20529
    if ((o: ui.comp.FmtText, v: other) -> {
      // set_maxSize@8440
    } == null) {
    } else {
      // closure : <none>@20530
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
    // closure : <none>@20531
    if ((o: ui.comp.FmtText, v: Float) -> {
      o.maxSizeScaleLimit = v;
    } == null) {
    } else {
      // closure : <none>@20532
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
  }
}

class domkit.CompElement extends domkit.Component {
  var parser: lib.CssParser;
  static var parseTipPosition_withParam: hl.types.ArrayObj;
  static var parseTipPosition_withoutParam: hl.types.ArrayObj;
  static var parseTipPosition_all: hl.types.ArrayObj;
  static var parseTipPosition_idents: hl.types.ArrayObj;
  static var parseTipPosition_fallback: hl.types.ArrayObj;
  static var inst: domkit.CompElement;

  static function __constructor__(_: domkit.CompElement) {
    // closure : <none>@18951
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Element@1100(parent);
    } == null) {
    } else {
      // closure : <none>@18952
    }
    // __constructor__@3837
    __constructor__(this, "element", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Element@1100(parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$Element;
    this.parser = domkit.$CompBaseElement.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@18953
    if ((o: ui.comp.Element, v: Bool) -> {
    } == null) {
    } else {
      // closure : <none>@18954
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@18955
    if ((o: ui.comp.Element, v: Bool) -> {
      // set_pulsing@8662
    } == null) {
    } else {
      // closure : <none>@18954
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseTipPosition@8697
    // closure : <none>@18956
    if ((o: ui.comp.Element, v: other) -> {
      o.tipPosition = v;
    } == null) {
    } else {
      // closure : <none>@18957
    }
    if (null == null) {
    } else {
      // closure : <none>@18958
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@18959
    if ((o: ui.comp.Element, v: Bool) -> {
      o.propagateOver = v;
    } == null) {
    } else {
      // closure : <none>@18954
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@18960
    if ((o: ui.comp.Element, v: Bool) -> {
      o.disableOver = v;
    } == null) {
    } else {
      // closure : <none>@18954
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@18961
    if ((o: ui.comp.Element, v: Bool) -> {
      o.overIfDisable = v;
    } == null) {
    } else {
      // closure : <none>@18954
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@18962
    if ((o: ui.comp.Element, v: Bool) -> {
      o.soundEnable = v;
    } == null) {
    } else {
      // closure : <none>@18954
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@18963
    if ((o: ui.comp.Element, v: Bool) -> {
      // set_interact@8642
    } == null) {
    } else {
      // closure : <none>@18954
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }

  function parseTipPosition(_: other): other {
    switch (css.constructorIndex) {
      default:
        // invalidProp@8574
        return this.parser.invalidProp(null);
        var i = css.0;
        // indexOf@75
        var idx = domkit.$CompElement.parseTipPosition_idents.indexOf(i, null);
        if (0 > idx) {
          // indexOf@75
          idx = domkit.$CompElement.parseTipPosition_fallback.indexOf(i, null);
        }
        if (0 > idx) {
          // __add__@21
          // join@61
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " should be " + domkit.$CompElement.parseTipPosition_idents.join("|"));
        }
        var named = if (domkit.$CompElement.parseTipPosition_all.length <= idx) {
          null;
        } else {
          domkit.$CompElement.parseTipPosition_all.array[idx];
        };
        // contains@73
        if (domkit.$CompElement.parseTipPosition_withoutParam.contains(named)) {
          // createEnumIndex@16371
          return createEnumIndex(ui.comp.$TipPosition, idx, null);
        }
        // __add__@21
        // invalidProp@8574
        return this.parser.invalidProp(i + " requires parameters");
        i = css.0;
        var callArgs = css.1;
        // indexOf@75
        idx = domkit.$CompElement.parseTipPosition_idents.indexOf(i, null);
        if (0 > idx) {
          // indexOf@75
          idx = domkit.$CompElement.parseTipPosition_fallback.indexOf(i, null);
        }
        if (0 > idx) {
          // __add__@21
          // join@61
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " should be " + domkit.$CompElement.parseTipPosition_idents.join("|"));
        }
        named = if (domkit.$CompElement.parseTipPosition_all.length <= idx) {
          null;
        } else {
          domkit.$CompElement.parseTipPosition_all.array[idx];
        };
        // contains@73
        if (!domkit.$CompElement.parseTipPosition_withParam.contains(named)) {
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " requires no parameters");
        }
        // __add__@21
        // join@61
        // __add__@21
        // invalidProp@8574
        return this.parser.invalidProp(i + " should be " + domkit.$CompElement.parseTipPosition_idents.join("|"));
    }
  }
}

class domkit.$CompElement extends hl.Class {
  var parseTipPosition_withParam: hl.types.ArrayObj;
  var parseTipPosition_withoutParam: hl.types.ArrayObj;
  var parseTipPosition_all: hl.types.ArrayObj;
  var parseTipPosition_idents: hl.types.ArrayObj;
  var parseTipPosition_fallback: hl.types.ArrayObj;
  var inst: domkit.CompElement;

  dynamic function __constructor__() {
    // closure : <none>@18951
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Element@1100(parent);
    } == null) {
    } else {
      // closure : <none>@18952
    }
    // __constructor__@3837
    __constructor__(this, "element", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Element@1100(parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$Element;
    this.parser = domkit.$CompBaseElement.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@18953
    if ((o: ui.comp.Element, v: Bool) -> {
    } == null) {
    } else {
      // closure : <none>@18954
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@18955
    if ((o: ui.comp.Element, v: Bool) -> {
      // set_pulsing@8662
    } == null) {
    } else {
      // closure : <none>@18954
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseTipPosition@8697
    // closure : <none>@18956
    if ((o: ui.comp.Element, v: other) -> {
      o.tipPosition = v;
    } == null) {
    } else {
      // closure : <none>@18957
    }
    if (null == null) {
    } else {
      // closure : <none>@18958
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@18959
    if ((o: ui.comp.Element, v: Bool) -> {
      o.propagateOver = v;
    } == null) {
    } else {
      // closure : <none>@18954
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@18960
    if ((o: ui.comp.Element, v: Bool) -> {
      o.disableOver = v;
    } == null) {
    } else {
      // closure : <none>@18954
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@18961
    if ((o: ui.comp.Element, v: Bool) -> {
      o.overIfDisable = v;
    } == null) {
    } else {
      // closure : <none>@18954
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@18962
    if ((o: ui.comp.Element, v: Bool) -> {
      o.soundEnable = v;
    } == null) {
    } else {
      // closure : <none>@18954
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@18963
    if ((o: ui.comp.Element, v: Bool) -> {
      // set_interact@8642
    } == null) {
    } else {
      // closure : <none>@18954
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

class domkit.$CompProgressBar extends hl.Class {
  var inst: domkit.CompProgressBar;

  dynamic function __constructor__() {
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

class domkit.CompWindow extends domkit.Component {
  var parser: lib.CssParser;
  static var parseWindowGroup_withParam: hl.types.ArrayObj;
  static var parseWindowGroup_withoutParam: hl.types.ArrayObj;
  static var parseWindowGroup_all: hl.types.ArrayObj;
  static var parseWindowGroup_idents: hl.types.ArrayObj;
  static var parseWindowGroup_fallback: hl.types.ArrayObj;
  static var inst: domkit.CompWindow;

  static function __constructor__(_: domkit.CompWindow) {
    // closure : <none>@18840
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompWindow cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@18841
    }
    // __constructor__@3837
    __constructor__(this, "window", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompWindow cannot be constructed")
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.$Window;
    this.parser = domkit.$CompBaseElement.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@18842
    if ((o: ui.Window, v: Bool) -> {
      // set_enableClose@10232
    } == null) {
    } else {
      // closure : <none>@18843
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@18844
    if ((o: ui.Window, v: Bool) -> {
      // set_enableModal@10234
    } == null) {
    } else {
      // closure : <none>@18843
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@18845
    if ((o: ui.Window, v: Bool) -> {
      // set_defaultStyle@10230
    } == null) {
    } else {
      // closure : <none>@18843
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseWindowGroup@10271
    // closure : <none>@18846
    if ((o: ui.Window, v: other) -> {
      // set_windowGroup@10239
    } == null) {
    } else {
      // closure : <none>@18847
    }
    if (null == null) {
    } else {
      // closure : <none>@18848
    }
    // addHandler@3834
  }

  function parseWindowGroup(_: other): other {
    switch (css.constructorIndex) {
      default:
        // invalidProp@8574
        return this.parser.invalidProp(null);
        var i = css.0;
        // indexOf@75
        var idx = domkit.$CompWindow.parseWindowGroup_idents.indexOf(i, null);
        if (0 > idx) {
          // indexOf@75
          idx = domkit.$CompWindow.parseWindowGroup_fallback.indexOf(i, null);
        }
        if (0 > idx) {
          // __add__@21
          // join@61
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " should be " + domkit.$CompWindow.parseWindowGroup_idents.join("|"));
        }
        var named = if (domkit.$CompWindow.parseWindowGroup_all.length <= idx) {
          null;
        } else {
          domkit.$CompWindow.parseWindowGroup_all.array[idx];
        };
        // contains@73
        if (domkit.$CompWindow.parseWindowGroup_withoutParam.contains(named)) {
          // createEnumIndex@16371
          return createEnumIndex(ui.$WindowGroup, idx, null);
        }
        // __add__@21
        // invalidProp@8574
        return this.parser.invalidProp(i + " requires parameters");
        i = css.0;
        var callArgs = css.1;
        // indexOf@75
        idx = domkit.$CompWindow.parseWindowGroup_idents.indexOf(i, null);
        if (0 > idx) {
          // indexOf@75
          idx = domkit.$CompWindow.parseWindowGroup_fallback.indexOf(i, null);
        }
        if (0 > idx) {
          // __add__@21
          // join@61
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " should be " + domkit.$CompWindow.parseWindowGroup_idents.join("|"));
        }
        named = if (domkit.$CompWindow.parseWindowGroup_all.length <= idx) {
          null;
        } else {
          domkit.$CompWindow.parseWindowGroup_all.array[idx];
        };
        // contains@73
        if (!domkit.$CompWindow.parseWindowGroup_withParam.contains(named)) {
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " requires no parameters");
        }
        // __add__@21
        // join@61
        // __add__@21
        // invalidProp@8574
        return this.parser.invalidProp(i + " should be " + domkit.$CompWindow.parseWindowGroup_idents.join("|"));
    }
  }
}

class domkit.$CompIcon extends hl.Class {
  var inst: domkit.CompIcon;

  dynamic function __constructor__() {
    // closure : <none>@24287
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Icon@1164(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@24288
    }
    // __constructor__@3837
    __constructor__(this, "icon", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Icon@1164(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$Icon;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompWindow extends hl.Class {
  var parseWindowGroup_withParam: hl.types.ArrayObj;
  var parseWindowGroup_withoutParam: hl.types.ArrayObj;
  var parseWindowGroup_all: hl.types.ArrayObj;
  var parseWindowGroup_idents: hl.types.ArrayObj;
  var parseWindowGroup_fallback: hl.types.ArrayObj;
  var inst: domkit.CompWindow;

  dynamic function __constructor__() {
    // closure : <none>@18840
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompWindow cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@18841
    }
    // __constructor__@3837
    __constructor__(this, "window", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompWindow cannot be constructed")
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.$Window;
    this.parser = domkit.$CompBaseElement.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@18842
    if ((o: ui.Window, v: Bool) -> {
      // set_enableClose@10232
    } == null) {
    } else {
      // closure : <none>@18843
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@18844
    if ((o: ui.Window, v: Bool) -> {
      // set_enableModal@10234
    } == null) {
    } else {
      // closure : <none>@18843
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@18845
    if ((o: ui.Window, v: Bool) -> {
      // set_defaultStyle@10230
    } == null) {
    } else {
      // closure : <none>@18843
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseWindowGroup@10271
    // closure : <none>@18846
    if ((o: ui.Window, v: other) -> {
      // set_windowGroup@10239
    } == null) {
    } else {
      // closure : <none>@18847
    }
    if (null == null) {
    } else {
      // closure : <none>@18848
    }
    // addHandler@3834
  }
}

class domkit.$CompButton extends hl.Class {
  var parseButtonStyle_withParam: hl.types.ArrayObj;
  var parseButtonStyle_withoutParam: hl.types.ArrayObj;
  var parseButtonStyle_all: hl.types.ArrayObj;
  var parseButtonStyle_idents: hl.types.ArrayObj;
  var parseButtonStyle_fallback: hl.types.ArrayObj;
  var parseIconKind_all: hl.types.ArrayObj;
  var parseIconKind_idents: hl.types.ArrayObj;
  var parseIconKind_names: hl.types.ArrayObj;
  var parseIconKind_fallback: hl.types.ArrayObj;
  var inst: domkit.CompButton;

  dynamic function __constructor__() {
    // closure : <none>@19766
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Button@1105(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@19767
    }
    // __constructor__@3837
    __constructor__(this, "button", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Button@1105(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$Button;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseIconKind@10296
    // closure capture
    <construct0>().0 = this.parseIconKind;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@19768
    // closure : <none>@19769
    if ((o: ui.comp.Button, v: <none>) -> {
      // set_icon@10286
    } == null) {
    } else {
      // closure : <none>@19770
    }
    if (null == null) {
    } else {
      // closure : <none>@19771
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@19772
    if ((o: ui.comp.Button, v: Bool) -> {
    } == null) {
    } else {
      // closure : <none>@19773
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@19774
    if ((o: ui.comp.Button, v: Bool) -> {
      // set_isTab@10292
    } == null) {
    } else {
      // closure : <none>@19773
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@19775
    if ((o: ui.comp.Button, v: Bool) -> {
      // set_selectable@10291
    } == null) {
    } else {
      // closure : <none>@19773
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseButtonStyle@10297
    // closure : <none>@19776
    if ((o: ui.comp.Button, v: other) -> {
      // set_style@10281
    } == null) {
    } else {
      // closure : <none>@19777
    }
    if (null == null) {
    } else {
      // closure : <none>@19778
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@19779
    if ((o: ui.comp.Button, v: Bool) -> {
      o.allowSpamClick = v;
    } == null) {
    } else {
      // closure : <none>@19773
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

class domkit.CompButton extends domkit.Component {
  var parser: lib.CssParser;
  static var parseButtonStyle_withParam: hl.types.ArrayObj;
  static var parseButtonStyle_withoutParam: hl.types.ArrayObj;
  static var parseButtonStyle_all: hl.types.ArrayObj;
  static var parseButtonStyle_idents: hl.types.ArrayObj;
  static var parseButtonStyle_fallback: hl.types.ArrayObj;
  static var parseIconKind_all: hl.types.ArrayObj;
  static var parseIconKind_idents: hl.types.ArrayObj;
  static var parseIconKind_names: hl.types.ArrayObj;
  static var parseIconKind_fallback: hl.types.ArrayObj;
  static var inst: domkit.CompButton;

  static function __constructor__(_: domkit.CompButton) {
    // closure : <none>@19766
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Button@1105(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@19767
    }
    // __constructor__@3837
    __constructor__(this, "button", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Button@1105(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$Button;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseIconKind@10296
    // closure capture
    <construct0>().0 = this.parseIconKind;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@19768
    // closure : <none>@19769
    if ((o: ui.comp.Button, v: <none>) -> {
      // set_icon@10286
    } == null) {
    } else {
      // closure : <none>@19770
    }
    if (null == null) {
    } else {
      // closure : <none>@19771
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@19772
    if ((o: ui.comp.Button, v: Bool) -> {
    } == null) {
    } else {
      // closure : <none>@19773
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@19774
    if ((o: ui.comp.Button, v: Bool) -> {
      // set_isTab@10292
    } == null) {
    } else {
      // closure : <none>@19773
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@19775
    if ((o: ui.comp.Button, v: Bool) -> {
      // set_selectable@10291
    } == null) {
    } else {
      // closure : <none>@19773
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseButtonStyle@10297
    // closure : <none>@19776
    if ((o: ui.comp.Button, v: other) -> {
      // set_style@10281
    } == null) {
    } else {
      // closure : <none>@19777
    }
    if (null == null) {
    } else {
      // closure : <none>@19778
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@19779
    if ((o: ui.comp.Button, v: Bool) -> {
      o.allowSpamClick = v;
    } == null) {
    } else {
      // closure : <none>@19773
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }

  function parseIconKind(_: other): <none> {
    if (css.constructorIndex == 0) {
      var i = css.0;
      // indexOf@75
      var idx = domkit.$CompButton.parseIconKind_idents.indexOf(i, null);
      if (0 > idx) {
        // indexOf@75
        idx = domkit.$CompButton.parseIconKind_names.indexOf(i, null);
      }
      if (0 > idx) {
        // indexOf@75
        idx = domkit.$CompButton.parseIconKind_fallback.indexOf(i, null);
      }
      if (0 > idx) {
        // __add__@21
        // invalidProp@8574
        return this.parser.invalidProp(i + " is not part of IconKind");
      }
      if (domkit.$CompButton.parseIconKind_all.length <= idx) {
      }
      return domkit.$CompButton.parseIconKind_all.array[idx];
    }
    // invalidProp@8574
    return this.parser.invalidProp(null);
  }

  function parseButtonStyle(_: other): other {
    switch (css.constructorIndex) {
      default:
        // invalidProp@8574
        return this.parser.invalidProp(null);
        var i = css.0;
        // indexOf@75
        var idx = domkit.$CompButton.parseButtonStyle_idents.indexOf(i, null);
        if (0 > idx) {
          // indexOf@75
          idx = domkit.$CompButton.parseButtonStyle_fallback.indexOf(i, null);
        }
        if (0 > idx) {
          // __add__@21
          // join@61
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " should be " + domkit.$CompButton.parseButtonStyle_idents.join("|"));
        }
        var named = if (domkit.$CompButton.parseButtonStyle_all.length <= idx) {
          null;
        } else {
          domkit.$CompButton.parseButtonStyle_all.array[idx];
        };
        // contains@73
        if (domkit.$CompButton.parseButtonStyle_withoutParam.contains(named)) {
          // createEnumIndex@16371
          return createEnumIndex(ui.comp.$ButtonStyle, idx, null);
        }
        // __add__@21
        // invalidProp@8574
        return this.parser.invalidProp(i + " requires parameters");
        i = css.0;
        var callArgs = css.1;
        // indexOf@75
        idx = domkit.$CompButton.parseButtonStyle_idents.indexOf(i, null);
        if (0 > idx) {
          // indexOf@75
          idx = domkit.$CompButton.parseButtonStyle_fallback.indexOf(i, null);
        }
        if (0 > idx) {
          // __add__@21
          // join@61
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " should be " + domkit.$CompButton.parseButtonStyle_idents.join("|"));
        }
        named = if (domkit.$CompButton.parseButtonStyle_all.length <= idx) {
          null;
        } else {
          domkit.$CompButton.parseButtonStyle_all.array[idx];
        };
        // contains@73
        if (!domkit.$CompButton.parseButtonStyle_withParam.contains(named)) {
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " requires no parameters");
        }
        // __add__@21
        // join@61
        // __add__@21
        // invalidProp@8574
        return this.parser.invalidProp(i + " should be " + domkit.$CompButton.parseButtonStyle_idents.join("|"));
    }
  }
}

class domkit.$CompPersonaHealthBar extends hl.Class {
  var inst: domkit.CompPersonaHealthBar;

  dynamic function __constructor__() {
    // closure : <none>@25792
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPersonaHealthBar cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25793
    }
    // __constructor__@3837
    __constructor__(this, "persona-health-bar", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPersonaHealthBar cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.persona.$PersonaHealthBar;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompWarning extends hl.Class {
  var inst: domkit.CompWarning;

  dynamic function __constructor__() {
    // closure : <none>@27599
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompWarning cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27600
    }
    // __constructor__@3837
    __constructor__(this, "warning", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompWarning cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$Warning;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompWarningElement extends hl.Class {
  var inst: domkit.CompWarningElement;

  dynamic function __constructor__() {
    // closure : <none>@27602
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.WarningElement@1097(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27603
    }
    // __constructor__@3837
    __constructor__(this, "warning-element", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.WarningElement@1097(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.$WarningElement;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompBeaconIcon extends hl.Class {
  var inst: domkit.CompBeaconIcon;

  dynamic function __constructor__() {
    // closure : <none>@19534
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.BeaconIcon@1770(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@19535
    }
    // __constructor__@3837
    __constructor__(this, "beacon-icon", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.BeaconIcon@1770(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$BeaconIcon;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompHud extends hl.Class {
  var inst: domkit.CompHud;

  dynamic function __constructor__() {
    // closure : <none>@24138
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompHud cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24139
    }
    // __constructor__@3837
    __constructor__(this, "hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompHud cannot be constructed")
    }.<none>, domkit.$CompObject.inst);
    this.classValue = ui.comp.$Hud;
    this.parser = domkit.$CompObject.inst.parser;
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@24140
    if ((o: ui.comp.Hud, v: Float) -> {
      if (o.isGalaxy) {
        o.offsetX = -v;
      } else {
        o.offsetZ = v;
      }
    } == null) {
    } else {
      // closure : <none>@24141
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
  }
}

class domkit.$CompBaseElement extends hl.Class {
  var parseBackgroundType_withParam: hl.types.ArrayObj;
  var parseBackgroundType_withoutParam: hl.types.ArrayObj;
  var parseBackgroundType_all: hl.types.ArrayObj;
  var parseBackgroundType_idents: hl.types.ArrayObj;
  var parseBackgroundType_fallback: hl.types.ArrayObj;
  var inst: domkit.CompBaseElement;

  dynamic function __constructor__() {
    // closure : <none>@18833
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.BaseElement@1094(parent);
    } == null) {
    } else {
      // closure : <none>@18834
    }
    // __constructor__@3837
    __constructor__(this, "base-element", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.BaseElement@1094(parent);
    }.<none>, domkit.$CompFlow.inst);
    this.classValue = ui.comp.$BaseElement;
    this.parser = domkit.$CompFlow.inst.parser;
    // closure : parseBackgroundType@11065
    // closure : <none>@18835
    if ((o: ui.comp.BaseElement, v: other) -> {
      // set_backgroundType@8365
    } == null) {
    } else {
      // closure : <none>@18836
    }
    if (null == null) {
    } else {
      // closure : <none>@18837
    }
    // addHandler@3834
  }
}

class domkit.$CompResourceHud extends hl.Class {
  var inst: domkit.CompResourceHud;

  dynamic function __constructor__() {
    // closure : <none>@26276
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.ResourceHud@1769(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26277
    }
    // __constructor__@3837
    __constructor__(this, "resource-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.ResourceHud@1769(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.hud.$ResourceHud;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompDebugBaseInteractiveComp extends hl.Class {
  var inst: domkit.CompDebugBaseInteractiveComp;

  dynamic function __constructor__() {
    // closure : <none>@21742
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseInteractiveComp@2358(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21743
    }
    // __constructor__@3837
    __constructor__(this, "debug-base-interactive-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseInteractiveComp@2358(args.array(0), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$DebugBaseInteractiveComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

class domkit.$CompBatchHeader extends hl.Class {
  var inst: domkit.CompBatchHeader;

  dynamic function __constructor__() {
    // closure : <none>@18991
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.BatchHeader@2375(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@18992
    }
    // __constructor__@3837
    __constructor__(this, "batch-header", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.BatchHeader@2375(args.array(0), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$BatchHeader;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

class domkit.$CompDebugBaseInputComp extends hl.Class {
  var inst: domkit.CompDebugBaseInputComp;

  dynamic function __constructor__() {
    // closure : <none>@21755
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseInputComp@2355(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@21756
    }
    // __constructor__@3837
    __constructor__(this, "debug-base-input-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseInputComp@2355(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$DebugBaseInputComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

class domkit.$CompBatchInspectorWindow extends hl.Class {
  var inst: domkit.CompBatchInspectorWindow;

  dynamic function __constructor__() {
    // closure : <none>@19000
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.BatchInspectorWindow@2374(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@19001
    }
    // __constructor__@3837
    __constructor__(this, "batch-inspector-window", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.BatchInspectorWindow@2374(args.array(0), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$BatchInspectorWindow;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

class domkit.$CompDebugBaseComp extends hl.Class {
  var inst: domkit.CompDebugBaseComp;

  dynamic function __constructor__() {
    // closure : <none>@18989
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseComp@2352(parent);
    } == null) {
    } else {
      // closure : <none>@18990
    }
    // __constructor__@3837
    __constructor__(this, "debug-base-comp", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseComp@2352(parent);
    }.<none>, domkit.$CompFlow.inst);
    this.classValue = shiro.debug.$DebugBaseComp;
    this.parser = domkit.$CompFlow.inst.parser;
  }
}

class domkit.$CompBatchInspectorComp extends hl.Class {
  var inst: domkit.CompBatchInspectorComp;

  dynamic function __constructor__() {
    // closure : <none>@18993
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.BatchInspectorComp@2373(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@18994
    }
    // __constructor__@3837
    __constructor__(this, "batch-inspector-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.BatchInspectorComp@2373(args.array(0), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$BatchInspectorComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

class domkit.$CompBatchLine extends hl.Class {
  var inst: domkit.CompBatchLine;

  dynamic function __constructor__() {
    // closure : <none>@19022
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.BatchLine@11718(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@19023
    }
    // __constructor__@3837
    __constructor__(this, "batch-line", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.BatchLine@11718(args.array(0), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$BatchLine;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

class domkit.$CompSceneInspectorObjectComp extends hl.Class {
  var inst: domkit.CompSceneInspectorObjectComp;

  dynamic function __constructor__() {
    // closure : <none>@26709
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.SceneInspectorObjectComp@2366(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26710
    }
    // __constructor__@3837
    __constructor__(this, "scene-inspector-object-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.SceneInspectorObjectComp@2366(args.array(0), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$SceneInspectorObjectComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

class domkit.$CompDebugBaseTooltipComp extends hl.Class {
  var inst: domkit.CompDebugBaseTooltipComp;

  dynamic function __constructor__() {
    // closure : <none>@21761
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseTooltipComp@2367(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@21762
    }
    // __constructor__@3837
    __constructor__(this, "debug-base-tooltip-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseTooltipComp@2367(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompDebugBaseInteractiveComp.inst);
    this.classValue = shiro.debug.$DebugBaseTooltipComp;
    this.parser = domkit.$CompDebugBaseInteractiveComp.inst.parser;
  }
}

class domkit.$CompSceneInspectorObject2dComp extends hl.Class {
  var inst: domkit.CompSceneInspectorObject2dComp;

  dynamic function __constructor__() {
    // closure : <none>@26711
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.SceneInspectorObject2dComp@2369(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@26712
    }
    // __constructor__@3837
    __constructor__(this, "scene-inspector-object2d-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.SceneInspectorObject2dComp@2369(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompSceneInspectorObjectComp.inst);
    this.classValue = shiro.debug.$SceneInspectorObject2dComp;
    this.parser = domkit.$CompSceneInspectorObjectComp.inst.parser;
  }
}

class domkit.$CompSceneInspectorObject3dComp extends hl.Class {
  var inst: domkit.CompSceneInspectorObject3dComp;

  dynamic function __constructor__() {
    // closure : <none>@26714
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.SceneInspectorObject3dComp@2368(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@26715
    }
    // __constructor__@3837
    __constructor__(this, "scene-inspector-object3d-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.SceneInspectorObject3dComp@2368(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompSceneInspectorObjectComp.inst);
    this.classValue = shiro.debug.$SceneInspectorObject3dComp;
    this.parser = domkit.$CompSceneInspectorObjectComp.inst.parser;
  }
}

class domkit.$CompSceneInspectorInfoComp extends hl.Class {
  var inst: domkit.CompSceneInspectorInfoComp;

  dynamic function __constructor__() {
    // closure : <none>@26706
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.SceneInspectorInfoComp@2365(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@26707
    }
    // __constructor__@3837
    __constructor__(this, "scene-inspector-info-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.SceneInspectorInfoComp@2365(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompDebugBaseInteractiveComp.inst);
    this.classValue = shiro.debug.$SceneInspectorInfoComp;
    this.parser = domkit.$CompDebugBaseInteractiveComp.inst.parser;
  }
}

class domkit.$CompSceneInspectorComp extends hl.Class {
  var inst: domkit.CompSceneInspectorComp;

  dynamic function __constructor__() {
    // closure : <none>@26701
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.SceneInspectorComp@2364(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26702
    }
    // __constructor__@3837
    __constructor__(this, "scene-inspector-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.SceneInspectorComp@2364(args.array(0), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$SceneInspectorComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

class domkit.$CompDebugBaseCheckboxComp extends hl.Class {
  var inst: domkit.CompDebugBaseCheckboxComp;

  dynamic function __constructor__() {
    // closure : <none>@21744
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseCheckboxComp@2360(parent);
    } == null) {
    } else {
      // closure : <none>@21745
    }
    // __constructor__@3837
    __constructor__(this, "debug-base-checkbox-comp", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseCheckboxComp@2360(parent);
    }.<none>, domkit.$CompDebugBaseInteractiveComp.inst);
    this.classValue = shiro.debug.$DebugBaseCheckboxComp;
    this.parser = domkit.$CompDebugBaseInteractiveComp.inst.parser;
  }
}

class domkit.$CompDebugBaseInputCheckboxComp extends hl.Class {
  var inst: domkit.CompDebugBaseInputCheckboxComp;

  dynamic function __constructor__() {
    // closure : <none>@21749
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseInputCheckboxComp@2359(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21750
    }
    // __constructor__@3837
    __constructor__(this, "debug-base-input-checkbox-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseInputCheckboxComp@2359(args.array(0), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$DebugBaseInputCheckboxComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

class domkit.$CompVarWatcherEditCategoryComp extends hl.Class {
  var inst: domkit.CompVarWatcherEditCategoryComp;

  dynamic function __constructor__() {
    // closure : <none>@27544
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherEditCategoryComp@2362(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27545
    }
    // __constructor__@3837
    __constructor__(this, "var-watcher-edit-category-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherEditCategoryComp@2362(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$VarWatcherEditCategoryComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

class domkit.$CompDebugBaseDropdownComp extends hl.Class {
  var inst: domkit.CompDebugBaseDropdownComp;

  dynamic function __constructor__() {
    // closure : <none>@21747
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseDropdownComp@2357(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@21748
    }
    // __constructor__@3837
    __constructor__(this, "debug-base-dropdown-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseDropdownComp@2357(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$DebugBaseDropdownComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

class domkit.$CompDebugBaseSelectComp extends hl.Class {
  var inst: domkit.CompDebugBaseSelectComp;

  dynamic function __constructor__() {
    // closure : <none>@21758
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseSelectComp@2356(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    } == null) {
    } else {
      // closure : <none>@21759
    }
    // __constructor__@3837
    __constructor__(this, "debug-base-select-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugBaseSelectComp@2356(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$DebugBaseSelectComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

class domkit.$CompVarWatcherEditWatchComp extends hl.Class {
  var inst: domkit.CompVarWatcherEditWatchComp;

  dynamic function __constructor__() {
    // closure : <none>@27546
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherEditWatchComp@2354(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27547
    }
    // __constructor__@3837
    __constructor__(this, "var-watcher-edit-watch-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherEditWatchComp@2354(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$VarWatcherEditWatchComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

class domkit.$CompVarWatcherLineComp extends hl.Class {
  var inst: domkit.CompVarWatcherLineComp;

  dynamic function __constructor__() {
    // closure : <none>@27550
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherLineComp@19613(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@27551
    }
    // __constructor__@3837
    __constructor__(this, "var-watcher-line-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherLineComp@19613(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompDebugBaseInteractiveComp.inst);
    this.classValue = shiro.debug.$VarWatcherLineComp;
    this.parser = domkit.$CompDebugBaseInteractiveComp.inst.parser;
  }
}

class domkit.$CompVarWatcherGenLineComp extends hl.Class {
  var inst: domkit.CompVarWatcherGenLineComp;

  dynamic function __constructor__() {
    // closure : <none>@27548
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherGenLineComp@19612(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@27549
    }
    // __constructor__@3837
    __constructor__(this, "var-watcher-gen-line-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherGenLineComp@19612(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$VarWatcherGenLineComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

class domkit.$CompVarWatcherCategoryComp extends hl.Class {
  var inst: domkit.CompVarWatcherCategoryComp;

  dynamic function __constructor__() {
    // closure : <none>@27538
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherCategoryComp@19606(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@27539
    }
    // __constructor__@3837
    __constructor__(this, "var-watcher-category-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherCategoryComp@19606(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$VarWatcherCategoryComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

class domkit.$CompVarWatcherComp extends hl.Class {
  var inst: domkit.CompVarWatcherComp;

  dynamic function __constructor__() {
    // closure : <none>@27542
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherComp@2353(parent);
    } == null) {
    } else {
      // closure : <none>@27543
    }
    // __constructor__@3837
    __constructor__(this, "var-watcher-comp", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.VarWatcherComp@2353(parent);
    }.<none>, domkit.$CompDebugBaseComp.inst);
    this.classValue = shiro.debug.$VarWatcherComp;
    this.parser = domkit.$CompDebugBaseComp.inst.parser;
  }
}

class domkit.$CompHostileLock extends hl.Class {
  var inst: domkit.CompHostileLock;

  dynamic function __constructor__() {
    // closure : <none>@24274
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompHostileLock cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24275
    }
    // __constructor__@3837
    __constructor__(this, "hostile-lock", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompHostileLock cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.ship.$HostileLock;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompLifeBar extends hl.Class {
  var inst: domkit.CompLifeBar;

  dynamic function __constructor__() {
    // closure : <none>@24442
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.u.LifeBar@2292(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24443
    }
    // __constructor__@3837
    __constructor__(this, "life-bar", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.u.LifeBar@2292(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.u.$LifeBar;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompTargetLock extends hl.Class {
  var inst: domkit.CompTargetLock;

  dynamic function __constructor__() {
    // closure : <none>@27406
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTargetLock cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27407
    }
    // __constructor__@3837
    __constructor__(this, "target-lock", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTargetLock cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.ship.$TargetLock;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompPinnedContractsView extends hl.Class {
  var inst: domkit.CompPinnedContractsView;

  dynamic function __constructor__() {
    // closure : <none>@25814
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPinnedContractsView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25815
    }
    // __constructor__@3837
    __constructor__(this, "pinned-contracts-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPinnedContractsView cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$PinnedContractsView;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompPinnedItemsView extends hl.Class {
  var inst: domkit.CompPinnedItemsView;

  dynamic function __constructor__() {
    // closure : <none>@25818
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPinnedItemsView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25819
    }
    // __constructor__@3837
    __constructor__(this, "pinned-items-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPinnedItemsView cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$PinnedItemsView;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompMovieBars extends hl.Class {
  var inst: domkit.CompMovieBars;

  dynamic function __constructor__() {
    // closure : <none>@25029
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompMovieBars cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25030
    }
    // __constructor__@3837
    __constructor__(this, "movie-bars", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompMovieBars cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$MovieBars;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompCustoButton extends hl.Class {
  var inst: domkit.CompCustoButton;

  dynamic function __constructor__() {
    // closure : <none>@21706
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CustoButton@2274(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21707
    }
    // __constructor__@3837
    __constructor__(this, "custo-button", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CustoButton@2274(args.array(0), parent);
    }.<none>, domkit.$CompButton.inst);
    this.classValue = ui.comp.$CustoButton;
    this.parser = domkit.$CompButton.inst.parser;
  }
}

class domkit.$CompOverlayAlert extends hl.Class {
  var inst: domkit.CompOverlayAlert;

  dynamic function __constructor__() {
    // closure : <none>@25214
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.OverlayAlert@12518(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25215
    }
    // __constructor__@3837
    __constructor__(this, "overlay-alert", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.OverlayAlert@12518(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.$OverlayAlert;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompOverlayAlerts extends hl.Class {
  var inst: domkit.CompOverlayAlerts;

  dynamic function __constructor__() {
    // closure : <none>@25216
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompOverlayAlerts cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25217
    }
    // __constructor__@3837
    __constructor__(this, "overlay-alerts", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompOverlayAlerts cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$OverlayAlerts;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompColoredValue extends hl.Class {
  var inst: domkit.CompColoredValue;

  dynamic function __constructor__() {
    // closure : <none>@20533
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.ColoredValue@2271(parent);
    } == null) {
    } else {
      // closure : <none>@20534
    }
    // __constructor__@3837
    __constructor__(this, "colored-value", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.ColoredValue@2271(parent);
    }.<none>, domkit.$CompFmtText.inst);
    this.classValue = ui.win.ship.$ColoredValue;
    this.parser = domkit.$CompFmtText.inst.parser;
  }
}

class domkit.$CompBatteryInfo extends hl.Class {
  var inst: domkit.CompBatteryInfo;

  dynamic function __constructor__() {
    // closure : <none>@19027
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBatteryInfo cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@19028
    }
    // __constructor__@3837
    __constructor__(this, "battery-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBatteryInfo cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.ship.$BatteryInfo;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompFluidGatherView extends hl.Class {
  var inst: domkit.CompFluidGatherView;

  dynamic function __constructor__() {
    // closure : <none>@23486
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFluidGatherView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@23487
    }
    // __constructor__@3837
    __constructor__(this, "fluid-gather-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFluidGatherView cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.ship.$FluidGatherView;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompResourceIcon extends hl.Class {
  var inst: domkit.CompResourceIcon;

  dynamic function __constructor__() {
    // closure : <none>@26278
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ResourceIcon@2268(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@26279
    }
    // __constructor__@3837
    __constructor__(this, "resource-icon", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ResourceIcon@2268(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$ResourceIcon;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompNearbyResourceRadarWidget extends hl.Class {
  var inst: domkit.CompNearbyResourceRadarWidget;

  dynamic function __constructor__() {
    // closure : <none>@25150
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.NearbyResourceRadarWidget@2267(parent);
    } == null) {
    } else {
      // closure : <none>@25151
    }
    // __constructor__@3837
    __constructor__(this, "nearby-resource-radar-widget", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.NearbyResourceRadarWidget@2267(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$NearbyResourceRadarWidget;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompScrollBitmap extends hl.Class {
  var inst: domkit.CompScrollBitmap;

  dynamic function __constructor__() {
    // closure : <none>@26742
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.ScrollBitmap@2265(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26743
    }
    // __constructor__@3837
    __constructor__(this, "scroll-bitmap", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.ScrollBitmap@2265(args.array(0), parent);
    }.<none>, domkit.$CompBitmap.inst);
    this.classValue = ui.win.ship.$ScrollBitmap;
    this.parser = domkit.$CompBitmap.inst.parser;
  }
}

class domkit.$CompAltimeter extends hl.Class {
  var inst: domkit.CompAltimeter;

  dynamic function __constructor__() {
    // closure : <none>@18867
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompAltimeter cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@18868
    }
    // __constructor__@3837
    __constructor__(this, "altimeter", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompAltimeter cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.ship.$Altimeter;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompSkillIcon extends hl.Class {
  var inst: domkit.CompSkillIcon;

  dynamic function __constructor__() {
    // closure : <none>@27011
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.SkillIcon@2938(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27012
    }
    // __constructor__@3837
    __constructor__(this, "skill-icon", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.SkillIcon@2938(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$SkillIcon;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompSkillsWidget extends hl.Class {
  var inst: domkit.CompSkillsWidget;

  dynamic function __constructor__() {
    // closure : <none>@27053
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.SkillsWidget@2261(parent);
    } == null) {
    } else {
      // closure : <none>@27054
    }
    // __constructor__@3837
    __constructor__(this, "skills-widget", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.SkillsWidget@2261(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$SkillsWidget;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompProgressWidget extends hl.Class {
  var inst: domkit.CompProgressWidget;

  dynamic function __constructor__() {
    // closure : <none>@26126
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ProgressWidget@2237(parent);
    } == null) {
    } else {
      // closure : <none>@26127
    }
    // __constructor__@3837
    __constructor__(this, "progress-widget", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ProgressWidget@2237(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$ProgressWidget;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@26128
    if ((o: ui.comp.ProgressWidget, v: Bool) -> {
      // set_inversed@13921
    } == null) {
    } else {
      // closure : <none>@26129
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@26130
    if ((o: ui.comp.ProgressWidget, v: Int) -> {
      // set_elementCount@13930
    } == null) {
    } else {
      // closure : <none>@26131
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
    // closure : <none>@26132
    if ((o: ui.comp.ProgressWidget, v: Float) -> {
      // set_progress@13928
    } == null) {
    } else {
      // closure : <none>@26133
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
    // closure : <none>@26134
    if ((o: ui.comp.ProgressWidget, v: Float) -> {
      // set_overProgress@13929
    } == null) {
    } else {
      // closure : <none>@26133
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
    // closure : <none>@26135
    if ((o: ui.comp.ProgressWidget, v: Int) -> {
      // set_previewColor@13931
    } == null) {
    } else {
      // closure : <none>@26131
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
    // closure : <none>@26136
    if ((o: ui.comp.ProgressWidget, v: Int) -> {
      // set_progressColor@13932
    } == null) {
    } else {
      // closure : <none>@26131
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
    // closure : <none>@26137
    if ((o: ui.comp.ProgressWidget, v: Int) -> {
      // set_changeColor@13933
    } == null) {
    } else {
      // closure : <none>@26131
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
    // closure : <none>@26138
    if ((o: ui.comp.ProgressWidget, v: Int) -> {
      // set_delayedColor@13934
    } == null) {
    } else {
      // closure : <none>@26131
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
    // closure : <none>@26139
    if ((o: ui.comp.ProgressWidget, v: Int) -> {
      // set_overProgressColor@13935
    } == null) {
    } else {
      // closure : <none>@26131
    }
    if (null == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseTile@8635
    // closure : <none>@26140
    if ((o: ui.comp.ProgressWidget, v: h2d.Tile) -> {
      // set_progressGradientColor@13936
    } == null) {
    } else {
      // closure : <none>@26141
    }
    if (null == null) {
    } else {
      // closure : <none>@18806
    }
    // addHandler@3834
    // closure : parseTile@8635
    // closure : <none>@26142
    if ((o: ui.comp.ProgressWidget, v: h2d.Tile) -> {
      // set_indexMask@13937
    } == null) {
    } else {
      // closure : <none>@26141
    }
    if (null == null) {
    } else {
      // closure : <none>@18806
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@26143
    if ((o: ui.comp.ProgressWidget, v: Float) -> {
      // set_continuousPower@13923
    } == null) {
    } else {
      // closure : <none>@26133
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@26144
    if ((o: ui.comp.ProgressWidget, v: Bool) -> {
      // set_continuous@13922
    } == null) {
    } else {
      // closure : <none>@26129
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@26145
    if ((o: ui.comp.ProgressWidget, v: Bool) -> {
      // set_flipX@13926
    } == null) {
    } else {
      // closure : <none>@26129
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@26146
    if ((o: ui.comp.ProgressWidget, v: Bool) -> {
      // set_flipY@13927
    } == null) {
    } else {
      // closure : <none>@26129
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
    // closure : <none>@26147
    if ((o: ui.comp.ProgressWidget, v: Float) -> {
      o.delaySpeed = v;
    } == null) {
    } else {
      // closure : <none>@26133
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
    // closure : <none>@26148
    if ((o: ui.comp.ProgressWidget, v: Float) -> {
      o.delayStart = v;
    } == null) {
    } else {
      // closure : <none>@26133
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
  }
}

class domkit.$CompSpeedWidget extends hl.Class {
  var inst: domkit.CompSpeedWidget;

  dynamic function __constructor__() {
    // closure : <none>@27314
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.SpeedWidget@2263(parent);
    } == null) {
    } else {
      // closure : <none>@27315
    }
    // __constructor__@3837
    __constructor__(this, "speed-widget", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.SpeedWidget@2263(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$SpeedWidget;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompStatusWidget extends hl.Class {
  var inst: domkit.CompStatusWidget;

  dynamic function __constructor__() {
    // closure : <none>@27386
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.StatusWidget@2262(parent);
    } == null) {
    } else {
      // closure : <none>@27387
    }
    // __constructor__@3837
    __constructor__(this, "status-widget", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.StatusWidget@2262(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$StatusWidget;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompSkillBar extends hl.Class {
  var inst: domkit.CompSkillBar;

  dynamic function __constructor__() {
    // closure : <none>@27009
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSkillBar cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27010
    }
    // __constructor__@3837
    __constructor__(this, "skill-bar", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSkillBar cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.ship.$SkillBar;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompMissionViewItem extends hl.Class {
  var inst: domkit.CompMissionViewItem;

  dynamic function __constructor__() {
    // closure : <none>@25019
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.MissionViewItem@16684(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25020
    }
    // __constructor__@3837
    __constructor__(this, "mission-view-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.MissionViewItem@16684(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.$MissionViewItem;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompMissionView extends hl.Class {
  var inst: domkit.CompMissionView;

  dynamic function __constructor__() {
    // closure : <none>@25017
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompMissionView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25018
    }
    // __constructor__@3837
    __constructor__(this, "mission-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompMissionView cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$MissionView;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompChatHud extends hl.Class {
  var inst: domkit.CompChatHud;

  dynamic function __constructor__() {
    // closure : <none>@20048
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ChatHud@2246(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@20049
    }
    // __constructor__@3837
    __constructor__(this, "chat-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ChatHud@2246(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.$ChatHud;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompFxUi extends hl.Class {
  var inst: domkit.CompFxUi;

  dynamic function __constructor__() {
    // closure : <none>@23739
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FxUi@2244(parent);
    } == null) {
    } else {
      // closure : <none>@23740
    }
    // __constructor__@3837
    __constructor__(this, "fx-ui", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FxUi@2244(parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$FxUi;
    this.parser = domkit.$CompBaseElement.inst.parser;
    // closure : parseString@8576
    // closure : <none>@23741
    if ((o: ui.comp.FxUi, v: <none>) -> {
      // set_src@14037
    } == null) {
    } else {
      // closure : <none>@23742
    }
    if (null == null) {
    } else {
      // closure : <none>@19771
    }
    // addHandler@3834
  }
}

class domkit.$CompRadialFillIcon extends hl.Class {
  var inst: domkit.CompRadialFillIcon;

  dynamic function __constructor__() {
    // closure : <none>@26189
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.RadialFillIcon@2242(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@26190
    }
    // __constructor__@3837
    __constructor__(this, "radial-fill-icon", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.RadialFillIcon@2242(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompIcon.inst);
    this.classValue = ui.comp.$RadialFillIcon;
    this.parser = domkit.$CompIcon.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@26191
    if ((o: ui.comp.RadialFillIcon, v: Bool) -> {
      // set_invert@14088
    } == null) {
    } else {
      // closure : <none>@26192
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

class domkit.$CompHeatWidget extends hl.Class {
  var inst: domkit.CompHeatWidget;

  dynamic function __constructor__() {
    // closure : <none>@24272
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.HeatWidget@2241(parent);
    } == null) {
    } else {
      // closure : <none>@24273
    }
    // __constructor__@3837
    __constructor__(this, "heat-widget", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.HeatWidget@2241(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$HeatWidget;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompHazardWidget extends hl.Class {
  var inst: domkit.CompHazardWidget;

  dynamic function __constructor__() {
    // closure : <none>@24261
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.HazardWidget@2236(parent);
    } == null) {
    } else {
      // closure : <none>@24262
    }
    // __constructor__@3837
    __constructor__(this, "hazard-widget", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.HazardWidget@2236(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$HazardWidget;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompSimpleBar extends hl.Class {
  var inst: domkit.CompSimpleBar;

  dynamic function __constructor__() {
    // closure : <none>@26987
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SimpleBar@2232(parent);
    } == null) {
    } else {
      // closure : <none>@26988
    }
    // __constructor__@3837
    __constructor__(this, "simple-bar", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SimpleBar@2232(parent);
    }.<none>, domkit.$CompBitmap.inst);
    this.classValue = ui.comp.$SimpleBar;
    this.parser = domkit.$CompBitmap.inst.parser;
  }
}

class domkit.$CompItemIcon extends hl.Class {
  var inst: domkit.CompItemIcon;

  dynamic function __constructor__() {
    // closure : <none>@24347
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemIcon@2231(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24348
    }
    // __constructor__@3837
    __constructor__(this, "item-icon", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemIcon@2231(args.array(0), parent);
    }.<none>, domkit.$CompBitmap.inst);
    this.classValue = ui.comp.$ItemIcon;
    this.parser = domkit.$CompBitmap.inst.parser;
  }
}

class domkit.$CompAttribute extends hl.Class {
  var inst: domkit.CompAttribute;

  dynamic function __constructor__() {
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

class domkit.$CompGraviteInfos extends hl.Class {
  var inst: domkit.CompGraviteInfos;

  dynamic function __constructor__() {
    // closure : <none>@24253
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.GraviteInfos@2235(parent);
    } == null) {
    } else {
      // closure : <none>@24254
    }
    // __constructor__@3837
    __constructor__(this, "gravite-infos", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.GraviteInfos@2235(parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.ship.$GraviteInfos;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompDiscoverableInfos extends hl.Class {
  var inst: domkit.CompDiscoverableInfos;

  dynamic function __constructor__() {
    // closure : <none>@22666
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.DiscoverableInfos@2234(parent);
    } == null) {
    } else {
      // closure : <none>@22667
    }
    // __constructor__@3837
    __constructor__(this, "discoverable-infos", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.DiscoverableInfos@2234(parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.ship.$DiscoverableInfos;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompResourcesInfos extends hl.Class {
  var inst: domkit.CompResourcesInfos;

  dynamic function __constructor__() {
    // closure : <none>@26286
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.ResourcesInfos@2233(parent);
    } == null) {
    } else {
      // closure : <none>@26287
    }
    // __constructor__@3837
    __constructor__(this, "resources-infos", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.ResourcesInfos@2233(parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.ship.$ResourcesInfos;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompGlobalHuds extends hl.Class {
  var inst: domkit.CompGlobalHuds;

  dynamic function __constructor__() {
    // closure : <none>@24235
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGlobalHuds cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24236
    }
    // __constructor__@3837
    __constructor__(this, "global-huds", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGlobalHuds cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$GlobalHuds;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompTipContent extends hl.Class {
  var inst: domkit.CompTipContent;

  dynamic function __constructor__() {
    // closure : <none>@19034
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.TipContent@2222(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@19035
    }
    // __constructor__@3837
    __constructor__(this, "tip-content", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.TipContent@2222(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.tip.$TipContent;
    this.parser = domkit.$CompBaseElement.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@19036
    if ((o: ui.comp.tip.TipContent, v: Bool) -> {
      o.keepIfOutside = v;
    } == null) {
    } else {
      // closure : <none>@19037
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

class domkit.$CompLayout extends hl.Class {
  var inst: domkit.CompLayout;

  dynamic function __constructor__() {
    // closure : <none>@24420
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Layout@2217(parent);
    } == null) {
    } else {
      // closure : <none>@24421
    }
    // __constructor__@3837
    __constructor__(this, "layout", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Layout@2217(parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$Layout;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompDebugSound extends hl.Class {
  var inst: domkit.CompDebugSound;

  dynamic function __constructor__() {
    // closure : <none>@22242
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugSound cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22243
    }
    // __constructor__@3837
    __constructor__(this, "debug-sound", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugSound cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugSound;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompProfileInfo extends hl.Class {
  var inst: domkit.CompProfileInfo;

  dynamic function __constructor__() {
    // closure : <none>@26088
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompProfileInfo cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26089
    }
    // __constructor__@3837
    __constructor__(this, "profile-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompProfileInfo cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$ProfileInfo;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompConnectingDialog extends hl.Class {
  var inst: domkit.CompConnectingDialog;

  dynamic function __constructor__() {
    // closure : <none>@20676
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompConnectingDialog cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@20677
    }
    // __constructor__@3837
    __constructor__(this, "connecting-dialog", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompConnectingDialog cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$ConnectingDialog;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompCheckbox extends hl.Class {
  var inst: domkit.CompCheckbox;

  dynamic function __constructor__() {
    // closure : <none>@20069
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Checkbox@2947(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@20070
    }
    // __constructor__@3837
    __constructor__(this, "checkbox", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Checkbox@2947(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$Checkbox;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompTitleTip extends hl.Class {
  var inst: domkit.CompTitleTip;

  dynamic function __constructor__() {
    // closure : <none>@19038
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.TitleTip@2945(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@19039
    }
    // __constructor__@3837
    __constructor__(this, "title-tip", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.TitleTip@2945(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompTipContent.inst);
    this.classValue = ui.comp.tip.$TitleTip;
    this.parser = domkit.$CompTipContent.inst.parser;
  }
}

class domkit.$CompSkillSelector extends hl.Class {
  var inst: domkit.CompSkillSelector;

  dynamic function __constructor__() {
    // closure : <none>@27027
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SkillSelector@2946(parent);
    } == null) {
    } else {
      // closure : <none>@27028
    }
    // __constructor__@3837
    __constructor__(this, "skill-selector", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SkillSelector@2946(parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.comp.$SkillSelector;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

class domkit.$CompSelectItem extends hl.Class {
  var inst: domkit.CompSelectItem;

  dynamic function __constructor__() {
    // closure : <none>@26786
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectItem cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26787
    }
    // __constructor__@3837
    __constructor__(this, "select-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectItem cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$SelectItem;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompPopupMenu extends hl.Class {
  var inst: domkit.CompPopupMenu;

  dynamic function __constructor__() {
    // closure : <none>@25974
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPopupMenu cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25975
    }
    // __constructor__@3837
    __constructor__(this, "popup-menu", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPopupMenu cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.comp.$PopupMenu;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompSkillItemConfigPopup extends hl.Class {
  var inst: domkit.CompSkillItemConfigPopup;

  dynamic function __constructor__() {
    // closure : <none>@27025
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSkillItemConfigPopup cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27026
    }
    // __constructor__@3837
    __constructor__(this, "skill-item-config-popup", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSkillItemConfigPopup cannot be constructed")
    }.<none>, domkit.$CompPopupMenu.inst);
    this.classValue = ui.comp.$SkillItemConfigPopup;
    this.parser = domkit.$CompPopupMenu.inst.parser;
  }
}

class domkit.$CompSkillsEditor extends hl.Class {
  var inst: domkit.CompSkillsEditor;

  dynamic function __constructor__() {
    // closure : <none>@27051
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SkillsEditor@2937(parent);
    } == null) {
    } else {
      // closure : <none>@27052
    }
    // __constructor__@3837
    __constructor__(this, "skills-editor", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SkillsEditor@2937(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$SkillsEditor;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompShipSkillsEditor extends hl.Class {
  var inst: domkit.CompShipSkillsEditor;

  dynamic function __constructor__() {
    // closure : <none>@26840
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.ShipSkillsEditor@2936(parent);
    } == null) {
    } else {
      // closure : <none>@26841
    }
    // __constructor__@3837
    __constructor__(this, "ship-skills-editor", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.ShipSkillsEditor@2936(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$ShipSkillsEditor;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompStatsView extends hl.Class {
  var inst: domkit.CompStatsView;

  dynamic function __constructor__() {
    // closure : <none>@27381
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.StatsView@2935(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27382
    }
    // __constructor__@3837
    __constructor__(this, "stats-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.StatsView@2935(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$StatsView;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompUIElement extends hl.Class {
  var inst: domkit.CompUIElement;

  dynamic function __constructor__() {
    // closure : <none>@21728
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.UIElement@2913(parent);
    } == null) {
    } else {
      // closure : <none>@21729
    }
    // __constructor__@3837
    __constructor__(this, "u-i-element", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.UIElement@2913(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.editor.$UIElement;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompShipStats extends hl.Class {
  var inst: domkit.CompShipStats;

  dynamic function __constructor__() {
    // closure : <none>@26843
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.ShipStats@2934(parent);
    } == null) {
    } else {
      // closure : <none>@26844
    }
    // __constructor__@3837
    __constructor__(this, "ship-stats", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.ShipStats@2934(parent);
    }.<none>, domkit.$CompUIElement.inst);
    this.classValue = ui.win.editor.$ShipStats;
    this.parser = domkit.$CompUIElement.inst.parser;
  }
}

class domkit.$CompFilteredView extends hl.Class {
  var inst: domkit.CompFilteredView;

  dynamic function __constructor__() {
    // closure : <none>@22291
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FilteredView@2929(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22292
    }
    // __constructor__@3837
    __constructor__(this, "filtered-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FilteredView@2929(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$FilteredView;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@22293
    if ((o: ui.comp.FilteredView, v: Bool) -> {
      // set_showCategories@15482
    } == null) {
    } else {
      // closure : <none>@22294
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

class domkit.$CompFilterCategories extends hl.Class {
  var inst: domkit.CompFilterCategories;

  dynamic function __constructor__() {
    // closure : <none>@23278
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FilterCategories@2931(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@23279
    }
    // __constructor__@3837
    __constructor__(this, "filter-categories", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FilterCategories@2931(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$FilterCategories;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@23280
    if ((o: ui.comp.FilterCategories, v: Bool) -> {
      // set_right@15540
    } == null) {
    } else {
      // closure : <none>@23281
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

class domkit.$CompEditorFilteredView extends hl.Class {
  var inst: domkit.CompEditorFilteredView;

  dynamic function __constructor__() {
    // closure : <none>@22807
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.EditorFilteredView@2933(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@22808
    }
    // __constructor__@3837
    __constructor__(this, "editor-filtered-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.EditorFilteredView@2933(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompFilteredView.inst);
    this.classValue = ui.win.editor.comp.$EditorFilteredView;
    this.parser = domkit.$CompFilteredView.inst.parser;
  }
}

class domkit.$CompMaterialItem extends hl.Class {
  var inst: domkit.CompMaterialItem;

  dynamic function __constructor__() {
    // closure : <none>@24654
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.MaterialItem@16375(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24655
    }
    // __constructor__@3837
    __constructor__(this, "material-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.MaterialItem@16375(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.editor.comp.$MaterialItem;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompMaterialSelection extends hl.Class {
  var inst: domkit.CompMaterialSelection;

  dynamic function __constructor__() {
    // closure : <none>@25007
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.MaterialSelection@2927(parent);
    } == null) {
    } else {
      // closure : <none>@25008
    }
    // __constructor__@3837
    __constructor__(this, "material-selection", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.MaterialSelection@2927(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.editor.comp.$MaterialSelection;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompColorBox extends hl.Class {
  var inst: domkit.CompColorBox;

  dynamic function __constructor__() {
    // closure : <none>@20163
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ColorBox@2922(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@20164
    }
    // __constructor__@3837
    __constructor__(this, "color-box", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ColorBox@2922(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$ColorBox;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompCustomColorBox extends hl.Class {
  var inst: domkit.CompCustomColorBox;

  dynamic function __constructor__() {
    // closure : <none>@21708
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CustomColorBox@12602(parent);
    } == null) {
    } else {
      // closure : <none>@21709
    }
    // __constructor__@3837
    __constructor__(this, "custom-color-box", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CustomColorBox@12602(parent);
    }.<none>, domkit.$CompColorBox.inst);
    this.classValue = ui.comp.$CustomColorBox;
    this.parser = domkit.$CompColorBox.inst.parser;
  }
}

class domkit.$CompColorShade extends hl.Class {
  var inst: domkit.CompColorShade;

  dynamic function __constructor__() {
    // closure : <none>@20271
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ColorShade@12601(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@20272
    }
    // __constructor__@3837
    __constructor__(this, "color-shade", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ColorShade@12601(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$ColorShade;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompColorPalette extends hl.Class {
  var inst: domkit.CompColorPalette;

  dynamic function __constructor__() {
    // closure : <none>@20261
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.ColorPalette@2923(parent);
    } == null) {
    } else {
      // closure : <none>@20262
    }
    // __constructor__@3837
    __constructor__(this, "color-palette", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.ColorPalette@2923(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.editor.comp.$ColorPalette;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompTabs extends hl.Class {
  var inst: domkit.CompTabs;

  dynamic function __constructor__() {
    // closure : <none>@27404
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Tabs@2926(parent);
    } == null) {
    } else {
      // closure : <none>@27405
    }
    // __constructor__@3837
    __constructor__(this, "tabs", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Tabs@2926(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$Tabs;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompCustomSelection extends hl.Class {
  var inst: domkit.CompCustomSelection;

  dynamic function __constructor__() {
    // closure : <none>@21730
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.CustomSelection@2925(parent);
    } == null) {
    } else {
      // closure : <none>@21731
    }
    // __constructor__@3837
    __constructor__(this, "custom-selection", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.CustomSelection@2925(parent);
    }.<none>, domkit.$CompUIElement.inst);
    this.classValue = ui.win.editor.$CustomSelection;
    this.parser = domkit.$CompUIElement.inst.parser;
  }
}

class domkit.$CompSlider extends hl.Class {
  var inst: domkit.CompSlider;

  dynamic function __constructor__() {
    // closure : <none>@27063
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Slider@2904(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27064
    }
    // __constructor__@3837
    __constructor__(this, "slider", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Slider@2904(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$Slider;
    this.parser = domkit.$CompBaseElement.inst.parser;
    // closure : parseInt@8585
    // closure : <none>@27065
    if ((o: ui.comp.Slider, v: Int) -> {
      // set_width@15633
    } == null) {
    } else {
      // closure : <none>@27066
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@27067
    if ((o: ui.comp.Slider, v: Int) -> {
      // set_height@15634
    } == null) {
    } else {
      // closure : <none>@27066
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
  }
}

class domkit.$CompSliderElt extends hl.Class {
  var inst: domkit.CompSliderElt;

  dynamic function __constructor__() {
    // closure : <none>@27071
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SliderElt@2921(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@27072
    }
    // __constructor__@3837
    __constructor__(this, "slider-elt", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SliderElt@2921(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$SliderElt;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompDecalSelection extends hl.Class {
  var inst: domkit.CompDecalSelection;

  dynamic function __constructor__() {
    // closure : <none>@22363
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.DecalSelection@2920(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22364
    }
    // __constructor__@3837
    __constructor__(this, "decal-selection", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.DecalSelection@2920(args.array(0), parent);
    }.<none>, domkit.$CompUIElement.inst);
    this.classValue = ui.win.editor.$DecalSelection;
    this.parser = domkit.$CompUIElement.inst.parser;
  }
}

class domkit.$CompScene extends hl.Class {
  var inst: domkit.CompScene;

  dynamic function __constructor__() {
    // closure : <none>@26696
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Scene@2917(parent);
    } == null) {
    } else {
      // closure : <none>@26697
    }
    // __constructor__@3837
    __constructor__(this, "scene", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Scene@2917(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$Scene;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@20517
    }
    // closure : <none>@26698
    if ((o: ui.comp.Scene, v: other) -> {
      // set_skyColor@15687
    } == null) {
    } else {
      // closure : <none>@26699
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
  }
}

class domkit.$CompItemSceneViewer extends hl.Class {
  var inst: domkit.CompItemSceneViewer;

  dynamic function __constructor__() {
    // closure : <none>@24376
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemSceneViewer@2915(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@24377
    }
    // __constructor__@3837
    __constructor__(this, "item-scene-viewer", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemSceneViewer@2915(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$ItemSceneViewer;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@24378
    if ((o: ui.comp.ItemSceneViewer, v: Float) -> {
      // set_zoom@15674
    } == null) {
    } else {
      // closure : <none>@24379
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
  }
}

class domkit.$CompFlipButton extends hl.Class {
  var inst: domkit.CompFlipButton;

  dynamic function __constructor__() {
    // closure : <none>@23344
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.FlipButton@15097(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@23345
    }
    // __constructor__@3837
    __constructor__(this, "flip-button", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.FlipButton@15097(args.array(0), parent);
    }.<none>, domkit.$CompButton.inst);
    this.classValue = ui.win.editor.comp.$FlipButton;
    this.parser = domkit.$CompButton.inst.parser;
  }
}

class domkit.$CompGroupSelection extends hl.Class {
  var inst: domkit.CompGroupSelection;

  dynamic function __constructor__() {
    // closure : <none>@24259
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.GroupSelection@2919(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24260
    }
    // __constructor__@3837
    __constructor__(this, "group-selection", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.GroupSelection@2919(args.array(0), parent);
    }.<none>, domkit.$CompUIElement.inst);
    this.classValue = ui.win.editor.$GroupSelection;
    this.parser = domkit.$CompUIElement.inst.parser;
  }
}

class domkit.$CompSingleSelection extends hl.Class {
  var inst: domkit.CompSingleSelection;

  dynamic function __constructor__() {
    // closure : <none>@26999
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.SingleSelection@2914(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27000
    }
    // __constructor__@3837
    __constructor__(this, "single-selection", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.SingleSelection@2914(args.array(0), parent);
    }.<none>, domkit.$CompUIElement.inst);
    this.classValue = ui.win.editor.$SingleSelection;
    this.parser = domkit.$CompUIElement.inst.parser;
  }
}

class domkit.$CompFollowPieceElt extends hl.Class {
  var inst: domkit.CompFollowPieceElt;

  dynamic function __constructor__() {
    // closure : <none>@23497
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.FollowPieceElt@12647(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@23498
    }
    // __constructor__@3837
    __constructor__(this, "follow-piece-elt", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.FollowPieceElt@12647(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.editor.comp.$FollowPieceElt;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompColorPicker extends hl.Class {
  var inst: domkit.CompColorPicker;

  dynamic function __constructor__() {
    // closure : <none>@20269
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompColorPicker cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@20270
    }
    // __constructor__@3837
    __constructor__(this, "color-picker", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompColorPicker cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$ColorPicker;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompShipEditor extends hl.Class {
  var inst: domkit.CompShipEditor;

  dynamic function __constructor__() {
    // closure : <none>@26822
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompShipEditor cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26823
    }
    // __constructor__@3837
    __constructor__(this, "ship-editor", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompShipEditor cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.editor.$ShipEditor;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompIntercom extends hl.Class {
  var inst: domkit.CompIntercom;

  dynamic function __constructor__() {
    // closure : <none>@24326
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompIntercom cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24327
    }
    // __constructor__@3837
    __constructor__(this, "intercom", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompIntercom cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$Intercom;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompConfirm extends hl.Class {
  var inst: domkit.CompConfirm;

  dynamic function __constructor__() {
    // closure : <none>@20671
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompConfirm cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@20672
    }
    // __constructor__@3837
    __constructor__(this, "confirm", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompConfirm cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$Confirm;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompKeyDialog extends hl.Class {
  var inst: domkit.CompKeyDialog;

  dynamic function __constructor__() {
    // closure : <none>@24393
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompKeyDialog cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24394
    }
    // __constructor__@3837
    __constructor__(this, "key-dialog", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompKeyDialog cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.menu.$KeyDialog;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompMenuWindow extends hl.Class {
  var inst: domkit.CompMenuWindow;

  dynamic function __constructor__() {
    // closure : <none>@21089
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompMenuWindow cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21090
    }
    // __constructor__@3837
    __constructor__(this, "menu-window", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompMenuWindow cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.menu.$MenuWindow;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompEncyclopedia extends hl.Class {
  var inst: domkit.CompEncyclopedia;

  dynamic function __constructor__() {
    // closure : <none>@22864
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompEncyclopedia cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22865
    }
    // __constructor__@3837
    __constructor__(this, "encyclopedia", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompEncyclopedia cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$Encyclopedia;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

class domkit.$CompChatWindow extends hl.Class {
  var inst: domkit.CompChatWindow;

  dynamic function __constructor__() {
    // closure : <none>@20066
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompChatWindow cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@20067
    }
    // __constructor__@3837
    __constructor__(this, "chat-window", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompChatWindow cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$ChatWindow;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompEmoteSelector extends hl.Class {
  var inst: domkit.CompEmoteSelector;

  dynamic function __constructor__() {
    // closure : <none>@22812
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompEmoteSelector cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22813
    }
    // __constructor__@3837
    __constructor__(this, "emote-selector", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompEmoteSelector cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$EmoteSelector;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompDebugItems extends hl.Class {
  var inst: domkit.CompDebugItems;

  dynamic function __constructor__() {
    // closure : <none>@22001
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugItems cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22002
    }
    // __constructor__@3837
    __constructor__(this, "debug-items", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugItems cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugItems;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompStorage extends hl.Class {
  var inst: domkit.CompStorage;

  dynamic function __constructor__() {
    // closure : <none>@22297
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Storage@10498(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22298
    }
    // __constructor__@3837
    __constructor__(this, "storage", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Storage@10498(args.array(0), parent);
    }.<none>, domkit.$CompItemFilteredView.inst);
    this.classValue = ui.comp.$Storage;
    this.parser = domkit.$CompItemFilteredView.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@22299
    if ((o: ui.comp.Storage, v: Bool) -> {
      o.highlightChanges = v;
    } == null) {
    } else {
      // closure : <none>@22300
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

class domkit.$CompItemView extends hl.Class {
  var inst: domkit.CompItemView;

  dynamic function __constructor__() {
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

class domkit.$CompItemFilteredView extends hl.Class {
  var inst: domkit.CompItemFilteredView;

  dynamic function __constructor__() {
    // closure : <none>@22295
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemFilteredView@10497(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22296
    }
    // __constructor__@3837
    __constructor__(this, "item-filtered-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemFilteredView@10497(args.array(0), parent);
    }.<none>, domkit.$CompFilteredView.inst);
    this.classValue = ui.comp.$ItemFilteredView;
    this.parser = domkit.$CompFilteredView.inst.parser;
  }
}

class domkit.$CompDebugStorage extends hl.Class {
  var inst: domkit.CompDebugStorage;

  dynamic function __constructor__() {
    // closure : <none>@22301
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugStorage@10499(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22302
    }
    // __constructor__@3837
    __constructor__(this, "debug-storage", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugStorage@10499(args.array(0), parent);
    }.<none>, domkit.$CompStorage.inst);
    this.classValue = ui.win.debug.$DebugStorage;
    this.parser = domkit.$CompStorage.inst.parser;
  }
}

class domkit.$CompDebugPlanet extends hl.Class {
  var inst: domkit.CompDebugPlanet;

  dynamic function __constructor__() {
    // closure : <none>@22207
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugPlanet cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22208
    }
    // __constructor__@3837
    __constructor__(this, "debug-planet", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugPlanet cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugPlanet;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompDebugOptions extends hl.Class {
  var inst: domkit.CompDebugOptions;

  dynamic function __constructor__() {
    // closure : <none>@22121
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugOptions cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22122
    }
    // __constructor__@3837
    __constructor__(this, "debug-options", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugOptions cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugOptions;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompDebugHelp extends hl.Class {
  var inst: domkit.CompDebugHelp;

  dynamic function __constructor__() {
    // closure : <none>@21999
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugHelp cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22000
    }
    // __constructor__@3837
    __constructor__(this, "debug-help", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugHelp cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugHelp;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompDebugTeleportTo extends hl.Class {
  var inst: domkit.CompDebugTeleportTo;

  dynamic function __constructor__() {
    // closure : <none>@22320
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugTeleportTo cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22321
    }
    // __constructor__@3837
    __constructor__(this, "debug-teleport-to", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugTeleportTo cannot be constructed")
    }.<none>, domkit.$CompDebugTeleportFrame.inst);
    this.classValue = ui.win.debug.$DebugTeleportTo;
    this.parser = domkit.$CompDebugTeleportFrame.inst.parser;
  }
}

class domkit.$CompDebugTeleportFrame extends hl.Class {
  var inst: domkit.CompDebugTeleportFrame;

  dynamic function __constructor__() {
    // closure : <none>@22311
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugTeleportFrame cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22312
    }
    // __constructor__@3837
    __constructor__(this, "debug-teleport-frame", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugTeleportFrame cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugTeleportFrame;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompPlayerInfo extends hl.Class {
  var inst: domkit.CompPlayerInfo;

  dynamic function __constructor__() {
    // closure : <none>@25902
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPlayerInfo cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25903
    }
    // __constructor__@3837
    __constructor__(this, "player-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPlayerInfo cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$PlayerInfo;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

class domkit.$CompPermits extends hl.Class {
  var inst: domkit.CompPermits;

  dynamic function __constructor__() {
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

class domkit.$CompPlayerInventory extends hl.Class {
  var inst: domkit.CompPlayerInventory;

  dynamic function __constructor__() {
    // closure : <none>@25928
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPlayerInventory cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25929
    }
    // __constructor__@3837
    __constructor__(this, "player-inventory", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPlayerInventory cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$PlayerInventory;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

class domkit.$CompShipView extends hl.Class {
  var inst: domkit.CompShipView;

  dynamic function __constructor__() {
    // closure : <none>@26861
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompShipView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26862
    }
    // __constructor__@3837
    __constructor__(this, "ship-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompShipView cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$ShipView;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

class domkit.$CompPlayerMissions extends hl.Class {
  var inst: domkit.CompPlayerMissions;

  dynamic function __constructor__() {
    // closure : <none>@25963
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPlayerMissions cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25964
    }
    // __constructor__@3837
    __constructor__(this, "player-missions", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPlayerMissions cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$PlayerMissions;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

class domkit.$CompGalaxy extends hl.Class {
  var inst: domkit.CompGalaxy;

  dynamic function __constructor__() {
    // closure : <none>@23837
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGalaxy cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@23838
    }
    // __constructor__@3837
    __constructor__(this, "galaxy", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGalaxy cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.galaxy.$Galaxy;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

class domkit.$CompCorpoInfo extends hl.Class {
  var inst: domkit.CompCorpoInfo;

  dynamic function __constructor__() {
    // closure : <none>@21095
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoInfo cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21096
    }
    // __constructor__@3837
    __constructor__(this, "corpo-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoInfo cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$CorpoInfo;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

class domkit.$CompSoftShop extends hl.Class {
  var inst: domkit.CompSoftShop;

  dynamic function __constructor__() {
    // closure : <none>@27098
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSoftShop cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27099
    }
    // __constructor__@3837
    __constructor__(this, "soft-shop", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSoftShop cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$SoftShop;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

class domkit.$CompMainMenu extends hl.Class {
  var inst: domkit.CompMainMenu;

  dynamic function __constructor__() {
    // closure : <none>@24592
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompMainMenu cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24593
    }
    // __constructor__@3837
    __constructor__(this, "main-menu", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompMainMenu cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$MainMenu;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

class domkit.$CompDynamicBackground extends hl.Class {
  var parseBackgroundBlendMode_all: hl.types.ArrayBytes_Int;
  var parseBackgroundBlendMode_idents: hl.types.ArrayObj;
  var parseBackgroundBlendMode_names: hl.types.ArrayObj;
  var parseBackgroundBlendMode_fallback: hl.types.ArrayObj;
  var parseBackgroundImageMode_all: hl.types.ArrayBytes_Int;
  var parseBackgroundImageMode_idents: hl.types.ArrayObj;
  var parseBackgroundImageMode_names: hl.types.ArrayObj;
  var parseBackgroundImageMode_fallback: hl.types.ArrayObj;
  var inst: domkit.CompDynamicBackground;

  dynamic function __constructor__() {
    // closure : <none>@22715
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.ui.DynamicBackground@11223(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22716
    }
    // __constructor__@3837
    __constructor__(this, "dynamic-background", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.ui.DynamicBackground@11223(args.array(0), parent);
    }.<none>, domkit.$CompScaleGrid.inst);
    this.classValue = shiro.ui.$DynamicBackground;
    this.parser = domkit.$CompScaleGrid.inst.parser;
    // closure : parseBox@8589
    // closure : <none>@22717
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_margin@18129
    } == null) {
    } else {
      // closure : <none>@22718
    }
    if (null == null) {
    } else {
      // closure : <none>@18429
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@22719
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_marginLeft@18130
    } == null) {
    } else {
      // closure : <none>@22720
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@22721
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_marginRight@18131
    } == null) {
    } else {
      // closure : <none>@22720
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@22722
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_marginTop@18132
    } == null) {
    } else {
      // closure : <none>@22720
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@22723
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_marginBottom@18133
    } == null) {
    } else {
      // closure : <none>@22720
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : <none>@22724
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_background@18134
    } == null) {
    } else {
      // closure : <none>@22720
    }
    // closure : transitionColor@8579
    if (this.parser.transitionColor == null) {
    } else {
      // closure : <none>@22725
    }
    if (this.parser.transitionColor.<none> == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@22726
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_backgroundAlpha@18135
    } == null) {
    } else {
      // closure : <none>@22727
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
    // closure : <none>@22728
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_smoothSpan@18127
    } == null) {
    } else {
      // closure : <none>@22727
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseBoxF@8632
    // closure : <none>@22729
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      o.borderRadius = v;
    } == null) {
    } else {
      // closure : <none>@22730
    }
    if (null == null) {
    } else {
      // closure : <none>@22731
    }
    // addHandler@3834
    // closure : parseBoxF@8632
    // closure : <none>@22732
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      o.borderBevel = v;
    } == null) {
    } else {
      // closure : <none>@22730
    }
    if (null == null) {
    } else {
      // closure : <none>@22731
    }
    // addHandler@3834
    // closure : parseBgBorderStyle@8631
    // closure : <none>@22733
    if ((o: shiro.ui.DynamicBackground, v: hl.types.ArrayObj) -> {
      // set_borderStyle@18128
    } == null) {
    } else {
      // closure : <none>@22734
    }
    if (null == null) {
    } else {
      // closure : <none>@20523
    }
    // addHandler@3834
    // closure : parseBgShadow@8625
    // closure : <none>@22735
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_shadow@18136
    } == null) {
    } else {
      // closure : <none>@22736
    }
    if (null == null) {
    } else {
      // closure : <none>@22737
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@22738
    if ((o: shiro.ui.DynamicBackground, v: Bool) -> {
      // set_shadowInset@18137
    } == null) {
    } else {
      // closure : <none>@22739
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : <none>@22740
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_shadowColor@18138
    } == null) {
    } else {
      // closure : <none>@22720
    }
    // closure : transitionColor@8579
    if (this.parser.transitionColor == null) {
    } else {
      // closure : <none>@22725
    }
    if (this.parser.transitionColor.<none> == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@22741
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_shadowAlpha@18139
    } == null) {
    } else {
      // closure : <none>@22727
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
    // closure : <none>@22742
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_shadowOffsetX@18140
    } == null) {
    } else {
      // closure : <none>@22727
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
    // closure : <none>@22743
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_shadowOffsetY@18141
    } == null) {
    } else {
      // closure : <none>@22727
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
    // closure : <none>@22744
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_shadowBlurRadius@18142
    } == null) {
    } else {
      // closure : <none>@22727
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
    // closure : <none>@22745
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_shadowSpreadRadius@18143
    } == null) {
    } else {
      // closure : <none>@22727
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
    // closure : <none>@22746
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_shadowSpreadRadiusX@18144
    } == null) {
    } else {
      // closure : <none>@22727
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
    // closure : <none>@22747
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_shadowSpreadRadiusY@18145
    } == null) {
    } else {
      // closure : <none>@22727
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseBgImage@8626
    // closure : <none>@22748
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_image@18147
    } == null) {
    } else {
      // closure : <none>@22749
    }
    if (null == null) {
    } else {
      // closure : <none>@22750
    }
    // addHandler@3834
    // closure : parseTile@8635
    // closure : <none>@22751
    if ((o: shiro.ui.DynamicBackground, v: h2d.Tile) -> {
      // set_imageTile@18148
    } == null) {
    } else {
      // closure : <none>@22752
    }
    if (null == null) {
    } else {
      // closure : <none>@18806
    }
    // addHandler@3834
    // closure : parseTilePos@8603
    // closure : <none>@22753
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_imageTilePos@18149
    } == null) {
    } else {
      // closure : <none>@22754
    }
    if (null == null) {
    } else {
      // closure : <none>@19590
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@22755
    // closure : <none>@22756
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_imageTilePosX@18150
    } == null) {
    } else {
      // closure : <none>@22757
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@22758
    // closure : <none>@22759
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_imageTilePosY@18151
    } == null) {
    } else {
      // closure : <none>@22757
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@22760
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_imageOffsetX@18152
    } == null) {
    } else {
      // closure : <none>@22720
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@22761
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_imageOffsetY@18153
    } == null) {
    } else {
      // closure : <none>@22720
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseFloat@8586
    // closure capture
    <construct0>().0 = this.parser.parseFloat;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@22762
    // closure : <none>@22763
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_imageAlpha@18154
    } == null) {
    } else {
      // closure : <none>@22764
    }
    if (null == null) {
    } else {
      // closure : <none>@18446
    }
    // addHandler@3834
    // closure : parseAngleRad@8615
    if (this.parser.parseAngleRad == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@22765
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_imageAngle@18155
    } == null) {
    } else {
      // closure : <none>@22727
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
    // closure : <none>@22766
    // closure : <none>@22767
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_imageScale@18156
    } == null) {
    } else {
      // closure : <none>@22764
    }
    if (null == null) {
    } else {
      // closure : <none>@18446
    }
    // addHandler@3834
    // closure : parseBgBlend@8630
    // closure : <none>@22768
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_imageBlend@18157
    } == null) {
    } else {
      // closure : <none>@22757
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseBgImageMode@8627
    if (this.parser.parseBgImageMode == null) {
    } else {
      // closure : <none>@20517
    }
    // closure : <none>@22769
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_imageMode@18158
    } == null) {
    } else {
      // closure : <none>@22757
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseBgGradient@8628
    // closure : <none>@22770
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_gradient@18159
    } == null) {
    } else {
      // closure : <none>@22771
    }
    if (null == null) {
    } else {
      // closure : <none>@22772
    }
    // addHandler@3834
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : <none>@22773
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_gradientColor1@18160
    } == null) {
    } else {
      // closure : <none>@22720
    }
    // closure : transitionColor@8579
    if (this.parser.transitionColor == null) {
    } else {
      // closure : <none>@22725
    }
    if (this.parser.transitionColor.<none> == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : <none>@22774
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_gradientColor2@18161
    } == null) {
    } else {
      // closure : <none>@22720
    }
    // closure : transitionColor@8579
    if (this.parser.transitionColor == null) {
    } else {
      // closure : <none>@22725
    }
    if (this.parser.transitionColor.<none> == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseAngleRad@8615
    if (this.parser.parseAngleRad == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@22775
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_gradientAngle@18162
    } == null) {
    } else {
      // closure : <none>@22727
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
    // closure : <none>@22776
    // closure : <none>@22777
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_gradientAlpha@18163
    } == null) {
    } else {
      // closure : <none>@22764
    }
    if (null == null) {
    } else {
      // closure : <none>@18446
    }
    // addHandler@3834
    // closure : parseBgBlend@8630
    // closure : <none>@22778
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_gradientBlend@18164
    } == null) {
    } else {
      // closure : <none>@22757
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parsePath@8581
    // closure : <none>@22779
    if ((o: shiro.ui.DynamicBackground, v: <none>) -> {
      // set_borderTex@18165
    } == null) {
    } else {
      // closure : <none>@22780
    }
    if (null == null) {
    } else {
      // closure : <none>@19771
    }
    // addHandler@3834
    // closure : parseBgOutline@8629
    // closure : <none>@22781
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_outline@18166
    } == null) {
    } else {
      // closure : <none>@22782
    }
    if (null == null) {
    } else {
      // closure : <none>@22783
    }
    // addHandler@3834
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : <none>@22784
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_outlineColor@18167
    } == null) {
    } else {
      // closure : <none>@22720
    }
    // closure : transitionColor@8579
    if (this.parser.transitionColor == null) {
    } else {
      // closure : <none>@22725
    }
    if (this.parser.transitionColor.<none> == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseBoxF@8632
    // closure : <none>@22785
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_outlineThickness@18168
    } == null) {
    } else {
      // closure : <none>@22730
    }
    // closure : transitionBoxF@8633
    if (this.parser.transitionBoxF == null) {
    } else {
      // closure : <none>@22731
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@22786
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_outlineOffset@18169
    } == null) {
    } else {
      // closure : <none>@22727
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
    // closure : <none>@22787
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_outlineAlpha@18170
    } == null) {
    } else {
      // closure : <none>@22727
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
  }
}

class domkit.CompDynamicBackground extends domkit.Component {
  var parser: lib.CssParser;
  static var parseBackgroundBlendMode_all: hl.types.ArrayBytes_Int;
  static var parseBackgroundBlendMode_idents: hl.types.ArrayObj;
  static var parseBackgroundBlendMode_names: hl.types.ArrayObj;
  static var parseBackgroundBlendMode_fallback: hl.types.ArrayObj;
  static var parseBackgroundImageMode_all: hl.types.ArrayBytes_Int;
  static var parseBackgroundImageMode_idents: hl.types.ArrayObj;
  static var parseBackgroundImageMode_names: hl.types.ArrayObj;
  static var parseBackgroundImageMode_fallback: hl.types.ArrayObj;
  static var inst: domkit.CompDynamicBackground;

  static function __constructor__(_: domkit.CompDynamicBackground) {
    // closure : <none>@22715
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.ui.DynamicBackground@11223(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22716
    }
    // __constructor__@3837
    __constructor__(this, "dynamic-background", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.ui.DynamicBackground@11223(args.array(0), parent);
    }.<none>, domkit.$CompScaleGrid.inst);
    this.classValue = shiro.ui.$DynamicBackground;
    this.parser = domkit.$CompScaleGrid.inst.parser;
    // closure : parseBox@8589
    // closure : <none>@22717
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_margin@18129
    } == null) {
    } else {
      // closure : <none>@22718
    }
    if (null == null) {
    } else {
      // closure : <none>@18429
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@22719
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_marginLeft@18130
    } == null) {
    } else {
      // closure : <none>@22720
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@22721
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_marginRight@18131
    } == null) {
    } else {
      // closure : <none>@22720
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@22722
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_marginTop@18132
    } == null) {
    } else {
      // closure : <none>@22720
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@22723
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_marginBottom@18133
    } == null) {
    } else {
      // closure : <none>@22720
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : <none>@22724
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_background@18134
    } == null) {
    } else {
      // closure : <none>@22720
    }
    // closure : transitionColor@8579
    if (this.parser.transitionColor == null) {
    } else {
      // closure : <none>@22725
    }
    if (this.parser.transitionColor.<none> == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@22726
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_backgroundAlpha@18135
    } == null) {
    } else {
      // closure : <none>@22727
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
    // closure : <none>@22728
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_smoothSpan@18127
    } == null) {
    } else {
      // closure : <none>@22727
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseBoxF@8632
    // closure : <none>@22729
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      o.borderRadius = v;
    } == null) {
    } else {
      // closure : <none>@22730
    }
    if (null == null) {
    } else {
      // closure : <none>@22731
    }
    // addHandler@3834
    // closure : parseBoxF@8632
    // closure : <none>@22732
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      o.borderBevel = v;
    } == null) {
    } else {
      // closure : <none>@22730
    }
    if (null == null) {
    } else {
      // closure : <none>@22731
    }
    // addHandler@3834
    // closure : parseBgBorderStyle@8631
    // closure : <none>@22733
    if ((o: shiro.ui.DynamicBackground, v: hl.types.ArrayObj) -> {
      // set_borderStyle@18128
    } == null) {
    } else {
      // closure : <none>@22734
    }
    if (null == null) {
    } else {
      // closure : <none>@20523
    }
    // addHandler@3834
    // closure : parseBgShadow@8625
    // closure : <none>@22735
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_shadow@18136
    } == null) {
    } else {
      // closure : <none>@22736
    }
    if (null == null) {
    } else {
      // closure : <none>@22737
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@22738
    if ((o: shiro.ui.DynamicBackground, v: Bool) -> {
      // set_shadowInset@18137
    } == null) {
    } else {
      // closure : <none>@22739
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : <none>@22740
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_shadowColor@18138
    } == null) {
    } else {
      // closure : <none>@22720
    }
    // closure : transitionColor@8579
    if (this.parser.transitionColor == null) {
    } else {
      // closure : <none>@22725
    }
    if (this.parser.transitionColor.<none> == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@22741
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_shadowAlpha@18139
    } == null) {
    } else {
      // closure : <none>@22727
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
    // closure : <none>@22742
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_shadowOffsetX@18140
    } == null) {
    } else {
      // closure : <none>@22727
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
    // closure : <none>@22743
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_shadowOffsetY@18141
    } == null) {
    } else {
      // closure : <none>@22727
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
    // closure : <none>@22744
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_shadowBlurRadius@18142
    } == null) {
    } else {
      // closure : <none>@22727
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
    // closure : <none>@22745
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_shadowSpreadRadius@18143
    } == null) {
    } else {
      // closure : <none>@22727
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
    // closure : <none>@22746
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_shadowSpreadRadiusX@18144
    } == null) {
    } else {
      // closure : <none>@22727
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
    // closure : <none>@22747
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_shadowSpreadRadiusY@18145
    } == null) {
    } else {
      // closure : <none>@22727
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseBgImage@8626
    // closure : <none>@22748
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_image@18147
    } == null) {
    } else {
      // closure : <none>@22749
    }
    if (null == null) {
    } else {
      // closure : <none>@22750
    }
    // addHandler@3834
    // closure : parseTile@8635
    // closure : <none>@22751
    if ((o: shiro.ui.DynamicBackground, v: h2d.Tile) -> {
      // set_imageTile@18148
    } == null) {
    } else {
      // closure : <none>@22752
    }
    if (null == null) {
    } else {
      // closure : <none>@18806
    }
    // addHandler@3834
    // closure : parseTilePos@8603
    // closure : <none>@22753
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_imageTilePos@18149
    } == null) {
    } else {
      // closure : <none>@22754
    }
    if (null == null) {
    } else {
      // closure : <none>@19590
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@22755
    // closure : <none>@22756
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_imageTilePosX@18150
    } == null) {
    } else {
      // closure : <none>@22757
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@22758
    // closure : <none>@22759
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_imageTilePosY@18151
    } == null) {
    } else {
      // closure : <none>@22757
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@22760
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_imageOffsetX@18152
    } == null) {
    } else {
      // closure : <none>@22720
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@22761
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_imageOffsetY@18153
    } == null) {
    } else {
      // closure : <none>@22720
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseFloat@8586
    // closure capture
    <construct0>().0 = this.parser.parseFloat;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@22762
    // closure : <none>@22763
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_imageAlpha@18154
    } == null) {
    } else {
      // closure : <none>@22764
    }
    if (null == null) {
    } else {
      // closure : <none>@18446
    }
    // addHandler@3834
    // closure : parseAngleRad@8615
    if (this.parser.parseAngleRad == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@22765
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_imageAngle@18155
    } == null) {
    } else {
      // closure : <none>@22727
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
    // closure : <none>@22766
    // closure : <none>@22767
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_imageScale@18156
    } == null) {
    } else {
      // closure : <none>@22764
    }
    if (null == null) {
    } else {
      // closure : <none>@18446
    }
    // addHandler@3834
    // closure : parseBgBlend@8630
    // closure : <none>@22768
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_imageBlend@18157
    } == null) {
    } else {
      // closure : <none>@22757
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseBgImageMode@8627
    if (this.parser.parseBgImageMode == null) {
    } else {
      // closure : <none>@20517
    }
    // closure : <none>@22769
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_imageMode@18158
    } == null) {
    } else {
      // closure : <none>@22757
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseBgGradient@8628
    // closure : <none>@22770
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_gradient@18159
    } == null) {
    } else {
      // closure : <none>@22771
    }
    if (null == null) {
    } else {
      // closure : <none>@22772
    }
    // addHandler@3834
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : <none>@22773
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_gradientColor1@18160
    } == null) {
    } else {
      // closure : <none>@22720
    }
    // closure : transitionColor@8579
    if (this.parser.transitionColor == null) {
    } else {
      // closure : <none>@22725
    }
    if (this.parser.transitionColor.<none> == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : <none>@22774
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_gradientColor2@18161
    } == null) {
    } else {
      // closure : <none>@22720
    }
    // closure : transitionColor@8579
    if (this.parser.transitionColor == null) {
    } else {
      // closure : <none>@22725
    }
    if (this.parser.transitionColor.<none> == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseAngleRad@8615
    if (this.parser.parseAngleRad == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@22775
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_gradientAngle@18162
    } == null) {
    } else {
      // closure : <none>@22727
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
    // closure : <none>@22776
    // closure : <none>@22777
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_gradientAlpha@18163
    } == null) {
    } else {
      // closure : <none>@22764
    }
    if (null == null) {
    } else {
      // closure : <none>@18446
    }
    // addHandler@3834
    // closure : parseBgBlend@8630
    // closure : <none>@22778
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_gradientBlend@18164
    } == null) {
    } else {
      // closure : <none>@22757
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parsePath@8581
    // closure : <none>@22779
    if ((o: shiro.ui.DynamicBackground, v: <none>) -> {
      // set_borderTex@18165
    } == null) {
    } else {
      // closure : <none>@22780
    }
    if (null == null) {
    } else {
      // closure : <none>@19771
    }
    // addHandler@3834
    // closure : parseBgOutline@8629
    // closure : <none>@22781
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_outline@18166
    } == null) {
    } else {
      // closure : <none>@22782
    }
    if (null == null) {
    } else {
      // closure : <none>@22783
    }
    // addHandler@3834
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : <none>@22784
    if ((o: shiro.ui.DynamicBackground, v: Int) -> {
      // set_outlineColor@18167
    } == null) {
    } else {
      // closure : <none>@22720
    }
    // closure : transitionColor@8579
    if (this.parser.transitionColor == null) {
    } else {
      // closure : <none>@22725
    }
    if (this.parser.transitionColor.<none> == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseBoxF@8632
    // closure : <none>@22785
    if ((o: shiro.ui.DynamicBackground, v: other) -> {
      // set_outlineThickness@18168
    } == null) {
    } else {
      // closure : <none>@22730
    }
    // closure : transitionBoxF@8633
    if (this.parser.transitionBoxF == null) {
    } else {
      // closure : <none>@22731
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@22786
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_outlineOffset@18169
    } == null) {
    } else {
      // closure : <none>@22727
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
    // closure : <none>@22787
    if ((o: shiro.ui.DynamicBackground, v: Float) -> {
      // set_outlineAlpha@18170
    } == null) {
    } else {
      // closure : <none>@22727
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
  }

  function parseBackgroundImageMode(_: other): Int {
    if (css.constructorIndex == 0) {
      var i = css.0;
      // indexOf@75
      var idx = domkit.$CompDynamicBackground.parseBackgroundImageMode_idents.indexOf(i, null);
      if (0 > idx) {
        // indexOf@75
        idx = domkit.$CompDynamicBackground.parseBackgroundImageMode_names.indexOf(i, null);
      }
      if (0 > idx) {
        // indexOf@75
        idx = domkit.$CompDynamicBackground.parseBackgroundImageMode_fallback.indexOf(i, null);
      }
      if (0 > idx) {
        // __add__@21
        // invalidProp@8574
        return this.parser.invalidProp(i + " should be center|fit|repeat|stretch");
      }
      if (domkit.$CompDynamicBackground.parseBackgroundImageMode_all.length <= idx) {
      }
      return domkit.$CompDynamicBackground.parseBackgroundImageMode_all.bytes[idx << 2];
    }
    // invalidProp@8574
    return this.parser.invalidProp(null);
  }

  function parseBackgroundBlendMode(_: other): Int {
    if (css.constructorIndex == 0) {
      var i = css.0;
      // indexOf@75
      var idx = domkit.$CompDynamicBackground.parseBackgroundBlendMode_idents.indexOf(i, null);
      if (0 > idx) {
        // indexOf@75
        idx = domkit.$CompDynamicBackground.parseBackgroundBlendMode_names.indexOf(i, null);
      }
      if (0 > idx) {
        // indexOf@75
        idx = domkit.$CompDynamicBackground.parseBackgroundBlendMode_fallback.indexOf(i, null);
      }
      if (0 > idx) {
        // __add__@21
        // invalidProp@8574
        return this.parser.invalidProp(i + " should be alpha|add|multiply");
      }
      if (domkit.$CompDynamicBackground.parseBackgroundBlendMode_all.length <= idx) {
      }
      return domkit.$CompDynamicBackground.parseBackgroundBlendMode_all.bytes[idx << 2];
    }
    // invalidProp@8574
    return this.parser.invalidProp(null);
  }
}

class domkit.$CompObject extends hl.Class {
  var parseBlendMode_withParam: hl.types.ArrayObj;
  var parseBlendMode_withoutParam: hl.types.ArrayObj;
  var parseBlendMode_all: hl.types.ArrayObj;
  var parseBlendMode_idents: hl.types.ArrayObj;
  var parseBlendMode_fallback: hl.types.ArrayObj;
  var inst: domkit.CompObject;

  dynamic function __constructor__() {
    // closure : <none>@18409
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new h2d.Object@425(parent);
    } == null) {
    } else {
      // closure : <none>@18410
    }
    // __constructor__@3837
    __constructor__(this, "object", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new h2d.Object@425(parent);
    }.<none>, null);
    this.classValue = h2d.domkit.$ObjectComp;
    this.parser = new lib.CssParser@1469();
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@18412
    if ((o: h2d.Object, v: Float) -> {
      o.posChanged = true;
      o.x = v;
    } == null) {
    } else {
      // closure : <none>@18413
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
    // closure : <none>@18415
    if ((o: h2d.Object, v: Float) -> {
      o.posChanged = true;
      o.y = v;
    } == null) {
    } else {
      // closure : <none>@18413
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
    // closure : <none>@18416
    if ((o: h2d.Object, v: Float) -> {
      o.alpha = v;
    } == null) {
    } else {
      // closure : <none>@18413
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseAngleDeg@8616
    if (this.parser.parseAngleDeg == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : set_rotation@18256
    if ((o: h2d.Object, v: Float) -> {
      o.posChanged = true;
      o.rotation = v * $Math.PI / 180;
    } == null) {
    } else {
      // closure : <none>@18413
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_visible@18257
    if ((o: h2d.Object, v: Bool) -> {
    } == null) {
    } else {
      // closure : <none>@18417
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseScale@8594
    // closure : set_scale@18258
    if ((o: h2d.Object, v: other) -> {
      if (v != null) {
        o.posChanged = true;
        o.scaleX = v.x;
        o.posChanged = true;
        o.scaleY = v.y;
      } else {
        o.posChanged = true;
        o.scaleX = 1;
        o.posChanged = true;
        o.scaleY = 1;
      }
    } == null) {
    } else {
      // closure : <none>@18419
    }
    if (null == null) {
    } else {
      // closure : <none>@18420
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@18421
    if ((o: h2d.Object, v: Float) -> {
      o.posChanged = true;
      o.scaleX = v;
    } == null) {
    } else {
      // closure : <none>@18413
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
    // closure : <none>@18422
    if ((o: h2d.Object, v: Float) -> {
      o.posChanged = true;
      o.scaleY = v;
    } == null) {
    } else {
      // closure : <none>@18413
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseBlendMode@18283
    // closure : set_blend@18261
    if ((o: h2d.Object, b: other) -> {
      o.blendMode = b;
    } == null) {
    } else {
      // closure : <none>@18423
    }
    if (null == null) {
    } else {
      // closure : <none>@18424
    }
    // addHandler@3834
    // closure : parseFilter@8612
    // closure : set_filter@18259
    if ((o: h2d.Object, f: h2d.filter.Filter) -> {
      // set_filter@3095
    } == null) {
    } else {
      // closure : <none>@18425
    }
    if (null == null) {
    } else {
      // closure : <none>@18426
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_filterSmooth@18260
    if ((o: h2d.Object, b: Bool) -> {
      if (o.filter != null) {
        o.filter.smooth = b;
      }
    } == null) {
    } else {
      // closure : <none>@18417
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseMarginBox@8620
    if (this.parser.parseMarginBox == null) {
    } else {
      // closure : <none>@18427
    }
    // closure : set_margin@18263
    if ((o: h2d.Object, v: other) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        if (v == null) {
          p.paddingBottom = 0;
          p.paddingTop = 0;
          p.paddingRight = 0;
          p.paddingLeft = 0;
        } else {
          p.paddingLeft = v.left;
          p.paddingRight = v.right;
          p.paddingTop = v.top;
          p.paddingBottom = v.bottom;
        }
      }
    } == null) {
    } else {
      // closure : <none>@18428
    }
    if (null == null) {
    } else {
      // closure : <none>@18429
    }
    // addHandler@3834
    // closure : parseMargin@8619
    if (this.parser.parseMargin == null) {
    } else {
      // closure : <none>@18430
    }
    if (this.parser.parseMargin.<none> == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : set_marginLeft@18264
    if ((o: h2d.Object, v: Int) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.paddingLeft = v;
      }
    } == null) {
    } else {
      // closure : <none>@18432
    }
    if (null == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseMargin@8619
    if (this.parser.parseMargin == null) {
    } else {
      // closure : <none>@18430
    }
    if (this.parser.parseMargin.<none> == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : set_marginRight@18265
    if ((o: h2d.Object, v: Int) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.paddingRight = v;
      }
    } == null) {
    } else {
      // closure : <none>@18432
    }
    if (null == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseMargin@8619
    if (this.parser.parseMargin == null) {
    } else {
      // closure : <none>@18430
    }
    if (this.parser.parseMargin.<none> == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : set_marginTop@18266
    if ((o: h2d.Object, v: Int) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.paddingTop = v;
      }
    } == null) {
    } else {
      // closure : <none>@18432
    }
    if (null == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseMargin@8619
    if (this.parser.parseMargin == null) {
    } else {
      // closure : <none>@18430
    }
    if (this.parser.parseMargin.<none> == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : set_marginBottom@18267
    if ((o: h2d.Object, v: Int) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.paddingBottom = v;
      }
    } == null) {
    } else {
      // closure : <none>@18432
    }
    if (null == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseAlign@8606
    // closure : set_align@18268
    if ((o: h2d.Object, v: other) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        if (v == null) {
        }
        p.horizontalAlign = v.h;
        if (v == null) {
        }
        p.verticalAlign = v.v;
      }
    } == null) {
    } else {
      // closure : <none>@18434
    }
    if (null == null) {
    } else {
      // closure : <none>@18435
    }
    // addHandler@3834
    // closure : parseHAlign@8604
    // closure : set_halign@18269
    if ((o: h2d.Object, v: other) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.horizontalAlign = v;
      }
    } == null) {
    } else {
      // closure : <none>@18436
    }
    if (null == null) {
    } else {
      // closure : <none>@18437
    }
    // addHandler@3834
    // closure : parseVAlign@8605
    // closure : set_valign@18270
    if ((o: h2d.Object, v: other) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.verticalAlign = v;
      }
    } == null) {
    } else {
      // closure : <none>@18436
    }
    if (null == null) {
    } else {
      // closure : <none>@18437
    }
    // addHandler@3834
    // closure : parsePosition@8596
    if (this.parser.parsePosition == null) {
    } else {
      // closure : <none>@18438
    }
    // closure : set_position@18271
    if ((o: h2d.Object, v: Bool) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        // set_isAbsolute@11079
      }
    } == null) {
    } else {
      // closure : <none>@18417
    }
    if (null == null) {
    } else {
      // closure : <none>@18439
    }
    // addHandler@3834
    // closure : parseXY@8588
    // closure : set_offset@18272
    if ((o: h2d.Object, v: other) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        if (v == null) {
        }
        p.offsetX = v.x;
        if (v == null) {
        }
        p.offsetY = v.y;
      }
    } == null) {
    } else {
      // closure : <none>@18419
    }
    if (null == null) {
    } else {
      // closure : <none>@18420
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : set_offsetX@18273
    if ((o: h2d.Object, v: Int) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.offsetX = v;
      }
    } == null) {
    } else {
      // closure : <none>@18432
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : set_offsetY@18274
    if ((o: h2d.Object, v: Int) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.offsetY = v;
      }
    } == null) {
    } else {
      // closure : <none>@18432
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18441
    // closure : set_minWidth@18275
    if ((o: h2d.Object, v: other) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.minWidth = v;
      }
    } == null) {
    } else {
      // closure : <none>@18442
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18443
    // closure : set_minHeight@18276
    if ((o: h2d.Object, v: other) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.minHeight = v;
      }
    } == null) {
    } else {
      // closure : <none>@18442
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_forceLineBreak@18280
    if ((o: h2d.Object, v: Bool) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.lineBreak = v;
      }
    } == null) {
    } else {
      // closure : <none>@18417
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseFloat@8586
    // closure capture
    <construct0>().0 = this.parser.parseFloat;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18444
    // closure : set_autoSize@18277
    if ((o: h2d.Object, v: other) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.autoSizeWidth = v;
        p.autoSizeHeight = v;
      }
    } == null) {
    } else {
      // closure : <none>@18445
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
    // closure : <none>@18447
    // closure : set_autoSizeWidth@18278
    if ((o: h2d.Object, v: other) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.autoSizeWidth = v;
      }
    } == null) {
    } else {
      // closure : <none>@18445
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
    // closure : <none>@18448
    // closure : set_autoSizeHeight@18279
    if ((o: h2d.Object, v: other) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.autoSizeHeight = v;
      }
    } == null) {
    } else {
      // closure : <none>@18445
    }
    if (null == null) {
    } else {
      // closure : <none>@18446
    }
    // addHandler@3834
  }
}

class domkit.CompObject extends domkit.Component {
  var parser: lib.CssParser;
  static var parseBlendMode_withParam: hl.types.ArrayObj;
  static var parseBlendMode_withoutParam: hl.types.ArrayObj;
  static var parseBlendMode_all: hl.types.ArrayObj;
  static var parseBlendMode_idents: hl.types.ArrayObj;
  static var parseBlendMode_fallback: hl.types.ArrayObj;
  static var inst: domkit.CompObject;

  static function __constructor__(_: domkit.CompObject) {
    // closure : <none>@18409
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new h2d.Object@425(parent);
    } == null) {
    } else {
      // closure : <none>@18410
    }
    // __constructor__@3837
    __constructor__(this, "object", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new h2d.Object@425(parent);
    }.<none>, null);
    this.classValue = h2d.domkit.$ObjectComp;
    this.parser = new lib.CssParser@1469();
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@18412
    if ((o: h2d.Object, v: Float) -> {
      o.posChanged = true;
      o.x = v;
    } == null) {
    } else {
      // closure : <none>@18413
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
    // closure : <none>@18415
    if ((o: h2d.Object, v: Float) -> {
      o.posChanged = true;
      o.y = v;
    } == null) {
    } else {
      // closure : <none>@18413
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
    // closure : <none>@18416
    if ((o: h2d.Object, v: Float) -> {
      o.alpha = v;
    } == null) {
    } else {
      // closure : <none>@18413
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseAngleDeg@8616
    if (this.parser.parseAngleDeg == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : set_rotation@18256
    if ((o: h2d.Object, v: Float) -> {
      o.posChanged = true;
      o.rotation = v * $Math.PI / 180;
    } == null) {
    } else {
      // closure : <none>@18413
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_visible@18257
    if ((o: h2d.Object, v: Bool) -> {
    } == null) {
    } else {
      // closure : <none>@18417
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseScale@8594
    // closure : set_scale@18258
    if ((o: h2d.Object, v: other) -> {
      if (v != null) {
        o.posChanged = true;
        o.scaleX = v.x;
        o.posChanged = true;
        o.scaleY = v.y;
      } else {
        o.posChanged = true;
        o.scaleX = 1;
        o.posChanged = true;
        o.scaleY = 1;
      }
    } == null) {
    } else {
      // closure : <none>@18419
    }
    if (null == null) {
    } else {
      // closure : <none>@18420
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@18421
    if ((o: h2d.Object, v: Float) -> {
      o.posChanged = true;
      o.scaleX = v;
    } == null) {
    } else {
      // closure : <none>@18413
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
    // closure : <none>@18422
    if ((o: h2d.Object, v: Float) -> {
      o.posChanged = true;
      o.scaleY = v;
    } == null) {
    } else {
      // closure : <none>@18413
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseBlendMode@18283
    // closure : set_blend@18261
    if ((o: h2d.Object, b: other) -> {
      o.blendMode = b;
    } == null) {
    } else {
      // closure : <none>@18423
    }
    if (null == null) {
    } else {
      // closure : <none>@18424
    }
    // addHandler@3834
    // closure : parseFilter@8612
    // closure : set_filter@18259
    if ((o: h2d.Object, f: h2d.filter.Filter) -> {
      // set_filter@3095
    } == null) {
    } else {
      // closure : <none>@18425
    }
    if (null == null) {
    } else {
      // closure : <none>@18426
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_filterSmooth@18260
    if ((o: h2d.Object, b: Bool) -> {
      if (o.filter != null) {
        o.filter.smooth = b;
      }
    } == null) {
    } else {
      // closure : <none>@18417
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseMarginBox@8620
    if (this.parser.parseMarginBox == null) {
    } else {
      // closure : <none>@18427
    }
    // closure : set_margin@18263
    if ((o: h2d.Object, v: other) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        if (v == null) {
          p.paddingBottom = 0;
          p.paddingTop = 0;
          p.paddingRight = 0;
          p.paddingLeft = 0;
        } else {
          p.paddingLeft = v.left;
          p.paddingRight = v.right;
          p.paddingTop = v.top;
          p.paddingBottom = v.bottom;
        }
      }
    } == null) {
    } else {
      // closure : <none>@18428
    }
    if (null == null) {
    } else {
      // closure : <none>@18429
    }
    // addHandler@3834
    // closure : parseMargin@8619
    if (this.parser.parseMargin == null) {
    } else {
      // closure : <none>@18430
    }
    if (this.parser.parseMargin.<none> == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : set_marginLeft@18264
    if ((o: h2d.Object, v: Int) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.paddingLeft = v;
      }
    } == null) {
    } else {
      // closure : <none>@18432
    }
    if (null == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseMargin@8619
    if (this.parser.parseMargin == null) {
    } else {
      // closure : <none>@18430
    }
    if (this.parser.parseMargin.<none> == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : set_marginRight@18265
    if ((o: h2d.Object, v: Int) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.paddingRight = v;
      }
    } == null) {
    } else {
      // closure : <none>@18432
    }
    if (null == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseMargin@8619
    if (this.parser.parseMargin == null) {
    } else {
      // closure : <none>@18430
    }
    if (this.parser.parseMargin.<none> == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : set_marginTop@18266
    if ((o: h2d.Object, v: Int) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.paddingTop = v;
      }
    } == null) {
    } else {
      // closure : <none>@18432
    }
    if (null == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseMargin@8619
    if (this.parser.parseMargin == null) {
    } else {
      // closure : <none>@18430
    }
    if (this.parser.parseMargin.<none> == null) {
    } else {
      // closure : <none>@18431
    }
    // closure : set_marginBottom@18267
    if ((o: h2d.Object, v: Int) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.paddingBottom = v;
      }
    } == null) {
    } else {
      // closure : <none>@18432
    }
    if (null == null) {
    } else {
      // closure : <none>@18433
    }
    // addHandler@3834
    // closure : parseAlign@8606
    // closure : set_align@18268
    if ((o: h2d.Object, v: other) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        if (v == null) {
        }
        p.horizontalAlign = v.h;
        if (v == null) {
        }
        p.verticalAlign = v.v;
      }
    } == null) {
    } else {
      // closure : <none>@18434
    }
    if (null == null) {
    } else {
      // closure : <none>@18435
    }
    // addHandler@3834
    // closure : parseHAlign@8604
    // closure : set_halign@18269
    if ((o: h2d.Object, v: other) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.horizontalAlign = v;
      }
    } == null) {
    } else {
      // closure : <none>@18436
    }
    if (null == null) {
    } else {
      // closure : <none>@18437
    }
    // addHandler@3834
    // closure : parseVAlign@8605
    // closure : set_valign@18270
    if ((o: h2d.Object, v: other) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.verticalAlign = v;
      }
    } == null) {
    } else {
      // closure : <none>@18436
    }
    if (null == null) {
    } else {
      // closure : <none>@18437
    }
    // addHandler@3834
    // closure : parsePosition@8596
    if (this.parser.parsePosition == null) {
    } else {
      // closure : <none>@18438
    }
    // closure : set_position@18271
    if ((o: h2d.Object, v: Bool) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        // set_isAbsolute@11079
      }
    } == null) {
    } else {
      // closure : <none>@18417
    }
    if (null == null) {
    } else {
      // closure : <none>@18439
    }
    // addHandler@3834
    // closure : parseXY@8588
    // closure : set_offset@18272
    if ((o: h2d.Object, v: other) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        if (v == null) {
        }
        p.offsetX = v.x;
        if (v == null) {
        }
        p.offsetY = v.y;
      }
    } == null) {
    } else {
      // closure : <none>@18419
    }
    if (null == null) {
    } else {
      // closure : <none>@18420
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : set_offsetX@18273
    if ((o: h2d.Object, v: Int) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.offsetX = v;
      }
    } == null) {
    } else {
      // closure : <none>@18432
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : set_offsetY@18274
    if ((o: h2d.Object, v: Int) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.offsetY = v;
      }
    } == null) {
    } else {
      // closure : <none>@18432
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18441
    // closure : set_minWidth@18275
    if ((o: h2d.Object, v: other) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.minWidth = v;
      }
    } == null) {
    } else {
      // closure : <none>@18442
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18443
    // closure : set_minHeight@18276
    if ((o: h2d.Object, v: other) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.minHeight = v;
      }
    } == null) {
    } else {
      // closure : <none>@18442
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_forceLineBreak@18280
    if ((o: h2d.Object, v: Bool) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.lineBreak = v;
      }
    } == null) {
    } else {
      // closure : <none>@18417
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseFloat@8586
    // closure capture
    <construct0>().0 = this.parser.parseFloat;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18444
    // closure : set_autoSize@18277
    if ((o: h2d.Object, v: other) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.autoSizeWidth = v;
        p.autoSizeHeight = v;
      }
    } == null) {
    } else {
      // closure : <none>@18445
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
    // closure : <none>@18447
    // closure : set_autoSizeWidth@18278
    if ((o: h2d.Object, v: other) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.autoSizeWidth = v;
      }
    } == null) {
    } else {
      // closure : <none>@18445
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
    // closure : <none>@18448
    // closure : set_autoSizeHeight@18279
    if ((o: h2d.Object, v: other) -> {
      // getFlowProps@18262
      var p = getFlowProps(o);
      if (p != null) {
        p.autoSizeHeight = v;
      }
    } == null) {
    } else {
      // closure : <none>@18445
    }
    if (null == null) {
    } else {
      // closure : <none>@18446
    }
    // addHandler@3834
  }

  function parseBlendMode(_: other): other {
    switch (css.constructorIndex) {
      default:
        // invalidProp@8574
        return this.parser.invalidProp(null);
        var i = css.0;
        // indexOf@75
        var idx = domkit.$CompObject.parseBlendMode_idents.indexOf(i, null);
        if (0 > idx) {
          // indexOf@75
          idx = domkit.$CompObject.parseBlendMode_fallback.indexOf(i, null);
        }
        if (0 > idx) {
          // __add__@21
          // join@61
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " should be " + domkit.$CompObject.parseBlendMode_idents.join("|"));
        }
        var named = if (domkit.$CompObject.parseBlendMode_all.length <= idx) {
          null;
        } else {
          domkit.$CompObject.parseBlendMode_all.array[idx];
        };
        // contains@73
        if (domkit.$CompObject.parseBlendMode_withoutParam.contains(named)) {
          // createEnumIndex@16371
          return createEnumIndex(h2d.$BlendMode, idx, null);
        }
        // __add__@21
        // invalidProp@8574
        return this.parser.invalidProp(i + " requires parameters");
        i = css.0;
        var callArgs = css.1;
        // indexOf@75
        idx = domkit.$CompObject.parseBlendMode_idents.indexOf(i, null);
        if (0 > idx) {
          // indexOf@75
          idx = domkit.$CompObject.parseBlendMode_fallback.indexOf(i, null);
        }
        if (0 > idx) {
          // __add__@21
          // join@61
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " should be " + domkit.$CompObject.parseBlendMode_idents.join("|"));
        }
        named = if (domkit.$CompObject.parseBlendMode_all.length <= idx) {
          null;
        } else {
          domkit.$CompObject.parseBlendMode_all.array[idx];
        };
        // contains@73
        if (!domkit.$CompObject.parseBlendMode_withParam.contains(named)) {
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " requires no parameters");
        }
        // __add__@21
        // join@61
        // __add__@21
        // invalidProp@8574
        return this.parser.invalidProp(i + " should be " + domkit.$CompObject.parseBlendMode_idents.join("|"));
    }
  }
}

class domkit.$CompFlow extends hl.Class {
  var parseFlowLayout_withParam: hl.types.ArrayObj;
  var parseFlowLayout_withoutParam: hl.types.ArrayObj;
  var parseFlowLayout_all: hl.types.ArrayObj;
  var parseFlowLayout_idents: hl.types.ArrayObj;
  var parseFlowLayout_fallback: hl.types.ArrayObj;
  var parseFlowOverflow_withParam: hl.types.ArrayObj;
  var parseFlowOverflow_withoutParam: hl.types.ArrayObj;
  var parseFlowOverflow_all: hl.types.ArrayObj;
  var parseFlowOverflow_idents: hl.types.ArrayObj;
  var parseFlowOverflow_fallback: hl.types.ArrayObj;
  var inst: domkit.CompFlow;

  dynamic function __constructor__() {
    // closure : <none>@18791
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new h2d.Flow@1073(parent);
    } == null) {
    } else {
      // closure : <none>@18792
    }
    // __constructor__@3837
    __constructor__(this, "flow", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new h2d.Flow@1073(parent);
    }.<none>, domkit.$CompObject.inst);
    this.classValue = h2d.domkit.$FlowComp;
    this.parser = domkit.$CompObject.inst.parser;
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18793
    // closure : set_minWidth@18449
    if ((o: h2d.Flow, v: other) -> {
    } == null) {
    } else {
      // closure : <none>@18794
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18795
    // closure : set_minHeight@18450
    if ((o: h2d.Flow, v: other) -> {
      // set_minHeight@8335
    } == null) {
    } else {
      // closure : <none>@18794
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18796
    // closure : set_width@18451
    if ((o: h2d.Flow, v: other) -> {
      // set_maxWidth@8331
    } == null) {
    } else {
      // closure : <none>@18794
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18797
    // closure : set_height@18452
    if ((o: h2d.Flow, v: other) -> {
      // set_maxHeight@8332
      // set_minHeight@8335
    } == null) {
    } else {
      // closure : <none>@18794
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18798
    // closure : <none>@18799
    if ((o: h2d.Flow, v: other) -> {
      // set_maxWidth@8331
    } == null) {
    } else {
      // closure : <none>@18794
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18800
    // closure : <none>@18801
    if ((o: h2d.Flow, v: other) -> {
      // set_maxHeight@8332
    } == null) {
    } else {
      // closure : <none>@18794
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_backgroundId@18465
    if ((o: h2d.Flow, id: Bool) -> {
      if (o.backgroundTile == null) {
        if (!id) {
          return;
        }
        // fromColor@8485
        // set_backgroundTile@8342
      }
      var bg = o.background;
      if (bg.dom != null) {
      }
      if (false != id) {
        if (id) {
          // create@3841
        }
        bg.dom = null;
      }
    } == null) {
    } else {
      // closure : <none>@18802
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseFlowBackground@8610
    // closure : set_background@18456
    if ((o: h2d.Flow, v: other) -> {
      if (v == null) {
        // set_backgroundTile@8342
        // set_borderHeight@8346
        // set_borderWidth@8343
      } else {
        // set_backgroundTile@8342
        // set_borderLeft@8344
        // set_borderTop@8347
        // set_borderRight@8345
        // set_borderBottom@8348
      }
    } == null) {
    } else {
      // closure : <none>@18803
    }
    // closure : transitionFlowBackground@8609
    if (this.parser.transitionFlowBackground == null) {
    } else {
      // closure : <none>@18804
    }
    // addHandler@3834
    // closure : parseTile@8635
    // closure : set_backgroundTile@18457
    if ((o: h2d.Flow, t: h2d.Tile) -> {
      // set_backgroundTile@8342
    } == null) {
    } else {
      // closure : <none>@18805
    }
    if (null == null) {
    } else {
      // closure : <none>@18806
    }
    // addHandler@3834
    // closure : parseTilePos@8603
    if (this.parser.parseTilePos == null) {
    } else {
      // closure : <none>@18807
    }
    // closure : set_backgroundTilePos@18459
    if ((o: h2d.Flow, pos: other) -> {
      // setTilePos@18460
      // set_backgroundTile@8342
    } == null) {
    } else {
      // closure : <none>@18808
    }
    if (null == null) {
    } else {
      // closure : <none>@18809
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18810
    // closure : set_backgroundTilePosX@18461
    if ((o: h2d.Flow, x: Int) -> {
      // setTilePosX@18462
      // set_backgroundTile@8342
    } == null) {
    } else {
      // closure : <none>@18811
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18812
    // closure : set_backgroundTilePosY@18463
    if ((o: h2d.Flow, y: Int) -> {
      // setTilePosY@18464
      // set_backgroundTile@8342
    } == null) {
    } else {
      // closure : <none>@18811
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
    // closure : set_backgroundAlpha@18466
    if ((o: h2d.Flow, v: Float) -> {
      var bg = o.background;
      if (bg == null) {
        return;
      }
      bg.alpha = v;
    } == null) {
    } else {
      // closure : <none>@18813
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure capture
    <construct0>().0 = this.parser.parseBool;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18814
    // closure : set_backgroundSmooth@18467
    if ((o: h2d.Flow, v: other) -> {
      var bg = o.background;
      if (bg == null) {
        return;
      }
      bg.smooth = v;
    } == null) {
    } else {
      // closure : <none>@18815
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_backgroundRepeat@18458
    if ((o: h2d.Flow, v: Bool) -> {
      if (o.background != null) {
        // set_tileCenter@11155
        // set_tileBorders@11154
      }
    } == null) {
    } else {
      // closure : <none>@18802
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure capture
    <construct0>().0 = this.parser.parseBool;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18816
    // closure : <none>@18817
    if ((o: h2d.Flow, v: other) -> {
      // set_debug@8291
    } == null) {
    } else {
      // closure : <none>@18815
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseFlowLayout@18486
    // closure : set_layout@18471
    if ((o: h2d.Flow, v: other) -> {
      // set_layout@8287
    } == null) {
    } else {
      // closure : <none>@18818
    }
    if (null == null) {
    } else {
      // closure : <none>@18819
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_vertical@18473
    if ((o: h2d.Flow, v: Bool) -> {
      if (v) {
      }
      // set_layout@8287
    } == null) {
    } else {
      // closure : <none>@18802
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_horizontal@18474
    if ((o: h2d.Flow, v: other) -> {
      // set_layout@8287
    } == null) {
    } else {
      // closure : <none>@18815
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_stack@18475
    if ((o: h2d.Flow, v: Bool) -> {
      if (v) {
      }
      // set_layout@8287
    } == null) {
    } else {
      // closure : <none>@18802
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@18820
    if ((o: h2d.Flow, v: Bool) -> {
      // set_multiline@8296
    } == null) {
    } else {
      // closure : <none>@18802
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBox@8589
    // closure : set_padding@18470
    if ((o: h2d.Flow, v: other) -> {
      if (v == null) {
        // set_padding@8301
      } else {
        // set_paddingLeft@8311
        // set_paddingRight@8312
        // set_paddingTop@8313
        // set_paddingBottom@8314
      }
    } == null) {
    } else {
      // closure : <none>@18821
    }
    if (null == null) {
    } else {
      // closure : <none>@18429
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@18822
    if ((o: h2d.Flow, v: Int) -> {
      // set_paddingLeft@8311
    } == null) {
    } else {
      // closure : <none>@18811
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@18823
    if ((o: h2d.Flow, v: Int) -> {
      // set_paddingRight@8312
    } == null) {
    } else {
      // closure : <none>@18811
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@18824
    if ((o: h2d.Flow, v: Int) -> {
      // set_paddingTop@8313
    } == null) {
    } else {
      // closure : <none>@18811
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@18825
    if ((o: h2d.Flow, v: Int) -> {
      // set_paddingBottom@8314
    } == null) {
    } else {
      // closure : <none>@18811
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : set_hspacing@18476
    if ((o: h2d.Flow, v: Int) -> {
      // set_horizontalSpacing@8336
    } == null) {
    } else {
      // closure : <none>@18811
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : set_vspacing@18477
    if ((o: h2d.Flow, v: Int) -> {
      // set_verticalSpacing@8337
    } == null) {
    } else {
      // closure : <none>@18811
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseDimension@8595
    // closure : set_spacing@18478
    if ((o: h2d.Flow, v: other) -> {
      if (v == null) {
        // set_verticalSpacing@8337
        // set_horizontalSpacing@8336
      } else {
        // set_horizontalSpacing@8336
        // set_verticalSpacing@8337
      }
    } == null) {
    } else {
      // closure : <none>@18826
    }
    if (null == null) {
    } else {
      // closure : <none>@18420
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_fillWidth@18479
    if ((o: h2d.Flow, v: Bool) -> {
    } == null) {
    } else {
      // closure : <none>@18802
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_fillHeight@18480
    if ((o: h2d.Flow, v: Bool) -> {
      // set_fillHeight@8316
    } == null) {
    } else {
      // closure : <none>@18802
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseFlowOverflow@18485
    // closure : set_overflow@18481
    if ((o: h2d.Flow, v: other) -> {
      // set_overflow@8295
      if (v == [unknown enum variant]) {
        if (o.scrollBar.dom == null) {
          // create@3841
          o.scrollBar.dom = create("flow", o.scrollBar, null);
          // addClass@3794
          o.scrollBar.dom.addClass("scrollbar");
        }
        if (o.scrollBarCursor.dom == null) {
          // create@3841
          o.scrollBarCursor.dom = create("flow", o.scrollBarCursor, null);
          // addClass@3794
          o.scrollBarCursor.dom.addClass("cursor");
        }
      }
    } == null) {
    } else {
      // closure : <none>@18827
    }
    if (null == null) {
    } else {
      // closure : <none>@18828
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : set_scrollWheelSpeed@18482
    if ((o: h2d.Flow, v: Float) -> {
      o.scrollWheelSpeed = v;
    } == null) {
    } else {
      // closure : <none>@18813
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_reverse@18483
    if ((o: h2d.Flow, v: Bool) -> {
      // set_reverse@8297
    } == null) {
    } else {
      // closure : <none>@18802
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseAlign@8606
    // closure : set_contentAlign@18455
    if ((o: h2d.Flow, v: other) -> {
      if (v == null) {
        // set_verticalAlign@8292
        // set_horizontalAlign@8290
      } else {
        // set_horizontalAlign@8290
        // set_verticalAlign@8292
      }
    } == null) {
    } else {
      // closure : <none>@18829
    }
    if (null == null) {
    } else {
      // closure : <none>@18435
    }
    // addHandler@3834
    // closure : parseVAlign@8605
    // closure : set_contentValign@18453
    if ((o: h2d.Flow, a: other) -> {
      // set_verticalAlign@8292
    } == null) {
    } else {
      // closure : <none>@18830
    }
    if (null == null) {
    } else {
      // closure : <none>@18437
    }
    // addHandler@3834
    // closure : parseHAlign@8604
    // closure : set_contentHalign@18454
    if ((o: h2d.Flow, a: other) -> {
      // set_horizontalAlign@8290
    } == null) {
    } else {
      // closure : <none>@18830
    }
    if (null == null) {
    } else {
      // closure : <none>@18437
    }
    // addHandler@3834
    // closure : parseCursor@8611
    // closure : set_cursor@18468
    if ((o: h2d.Flow, c: other) -> {
      if (o.interactive == null) {
        // set_enableInteractive@8338
      }
      // set_cursor@3757
    } == null) {
    } else {
      // closure : <none>@18831
    }
    if (null == null) {
    } else {
      // closure : <none>@18832
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_propagate@18469
    if ((o: h2d.Flow, b: Bool) -> {
      if (o.interactive == null) {
        // set_enableInteractive@8338
      }
      o.interactive.propagateEvents = b;
      if (b) {
        // set_cursor@3757
      } else {
        if (o.interactive.cursor == null) {
          // set_cursor@3757
        }
      }
    } == null) {
    } else {
      // closure : <none>@18802
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_inlineBlock@18472
    if ((o: h2d.Flow, v: Bool) -> {
      o.isInline = !v;
    } == null) {
    } else {
      // closure : <none>@18802
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

class domkit.CompFlow extends domkit.Component {
  var parser: lib.CssParser;
  static var parseFlowLayout_withParam: hl.types.ArrayObj;
  static var parseFlowLayout_withoutParam: hl.types.ArrayObj;
  static var parseFlowLayout_all: hl.types.ArrayObj;
  static var parseFlowLayout_idents: hl.types.ArrayObj;
  static var parseFlowLayout_fallback: hl.types.ArrayObj;
  static var parseFlowOverflow_withParam: hl.types.ArrayObj;
  static var parseFlowOverflow_withoutParam: hl.types.ArrayObj;
  static var parseFlowOverflow_all: hl.types.ArrayObj;
  static var parseFlowOverflow_idents: hl.types.ArrayObj;
  static var parseFlowOverflow_fallback: hl.types.ArrayObj;
  static var inst: domkit.CompFlow;

  static function __constructor__(_: domkit.CompFlow) {
    // closure : <none>@18791
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new h2d.Flow@1073(parent);
    } == null) {
    } else {
      // closure : <none>@18792
    }
    // __constructor__@3837
    __constructor__(this, "flow", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new h2d.Flow@1073(parent);
    }.<none>, domkit.$CompObject.inst);
    this.classValue = h2d.domkit.$FlowComp;
    this.parser = domkit.$CompObject.inst.parser;
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18793
    // closure : set_minWidth@18449
    if ((o: h2d.Flow, v: other) -> {
    } == null) {
    } else {
      // closure : <none>@18794
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18795
    // closure : set_minHeight@18450
    if ((o: h2d.Flow, v: other) -> {
      // set_minHeight@8335
    } == null) {
    } else {
      // closure : <none>@18794
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18796
    // closure : set_width@18451
    if ((o: h2d.Flow, v: other) -> {
      // set_maxWidth@8331
    } == null) {
    } else {
      // closure : <none>@18794
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18797
    // closure : set_height@18452
    if ((o: h2d.Flow, v: other) -> {
      // set_maxHeight@8332
      // set_minHeight@8335
    } == null) {
    } else {
      // closure : <none>@18794
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18798
    // closure : <none>@18799
    if ((o: h2d.Flow, v: other) -> {
      // set_maxWidth@8331
    } == null) {
    } else {
      // closure : <none>@18794
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18800
    // closure : <none>@18801
    if ((o: h2d.Flow, v: other) -> {
      // set_maxHeight@8332
    } == null) {
    } else {
      // closure : <none>@18794
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_backgroundId@18465
    if ((o: h2d.Flow, id: Bool) -> {
      if (o.backgroundTile == null) {
        if (!id) {
          return;
        }
        // fromColor@8485
        // set_backgroundTile@8342
      }
      var bg = o.background;
      if (bg.dom != null) {
      }
      if (false != id) {
        if (id) {
          // create@3841
        }
        bg.dom = null;
      }
    } == null) {
    } else {
      // closure : <none>@18802
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseFlowBackground@8610
    // closure : set_background@18456
    if ((o: h2d.Flow, v: other) -> {
      if (v == null) {
        // set_backgroundTile@8342
        // set_borderHeight@8346
        // set_borderWidth@8343
      } else {
        // set_backgroundTile@8342
        // set_borderLeft@8344
        // set_borderTop@8347
        // set_borderRight@8345
        // set_borderBottom@8348
      }
    } == null) {
    } else {
      // closure : <none>@18803
    }
    // closure : transitionFlowBackground@8609
    if (this.parser.transitionFlowBackground == null) {
    } else {
      // closure : <none>@18804
    }
    // addHandler@3834
    // closure : parseTile@8635
    // closure : set_backgroundTile@18457
    if ((o: h2d.Flow, t: h2d.Tile) -> {
      // set_backgroundTile@8342
    } == null) {
    } else {
      // closure : <none>@18805
    }
    if (null == null) {
    } else {
      // closure : <none>@18806
    }
    // addHandler@3834
    // closure : parseTilePos@8603
    if (this.parser.parseTilePos == null) {
    } else {
      // closure : <none>@18807
    }
    // closure : set_backgroundTilePos@18459
    if ((o: h2d.Flow, pos: other) -> {
      // setTilePos@18460
      // set_backgroundTile@8342
    } == null) {
    } else {
      // closure : <none>@18808
    }
    if (null == null) {
    } else {
      // closure : <none>@18809
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18810
    // closure : set_backgroundTilePosX@18461
    if ((o: h2d.Flow, x: Int) -> {
      // setTilePosX@18462
      // set_backgroundTile@8342
    } == null) {
    } else {
      // closure : <none>@18811
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18812
    // closure : set_backgroundTilePosY@18463
    if ((o: h2d.Flow, y: Int) -> {
      // setTilePosY@18464
      // set_backgroundTile@8342
    } == null) {
    } else {
      // closure : <none>@18811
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
    // closure : set_backgroundAlpha@18466
    if ((o: h2d.Flow, v: Float) -> {
      var bg = o.background;
      if (bg == null) {
        return;
      }
      bg.alpha = v;
    } == null) {
    } else {
      // closure : <none>@18813
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure capture
    <construct0>().0 = this.parser.parseBool;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18814
    // closure : set_backgroundSmooth@18467
    if ((o: h2d.Flow, v: other) -> {
      var bg = o.background;
      if (bg == null) {
        return;
      }
      bg.smooth = v;
    } == null) {
    } else {
      // closure : <none>@18815
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_backgroundRepeat@18458
    if ((o: h2d.Flow, v: Bool) -> {
      if (o.background != null) {
        // set_tileCenter@11155
        // set_tileBorders@11154
      }
    } == null) {
    } else {
      // closure : <none>@18802
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure capture
    <construct0>().0 = this.parser.parseBool;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@18816
    // closure : <none>@18817
    if ((o: h2d.Flow, v: other) -> {
      // set_debug@8291
    } == null) {
    } else {
      // closure : <none>@18815
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseFlowLayout@18486
    // closure : set_layout@18471
    if ((o: h2d.Flow, v: other) -> {
      // set_layout@8287
    } == null) {
    } else {
      // closure : <none>@18818
    }
    if (null == null) {
    } else {
      // closure : <none>@18819
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_vertical@18473
    if ((o: h2d.Flow, v: Bool) -> {
      if (v) {
      }
      // set_layout@8287
    } == null) {
    } else {
      // closure : <none>@18802
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_horizontal@18474
    if ((o: h2d.Flow, v: other) -> {
      // set_layout@8287
    } == null) {
    } else {
      // closure : <none>@18815
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_stack@18475
    if ((o: h2d.Flow, v: Bool) -> {
      if (v) {
      }
      // set_layout@8287
    } == null) {
    } else {
      // closure : <none>@18802
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@18820
    if ((o: h2d.Flow, v: Bool) -> {
      // set_multiline@8296
    } == null) {
    } else {
      // closure : <none>@18802
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBox@8589
    // closure : set_padding@18470
    if ((o: h2d.Flow, v: other) -> {
      if (v == null) {
        // set_padding@8301
      } else {
        // set_paddingLeft@8311
        // set_paddingRight@8312
        // set_paddingTop@8313
        // set_paddingBottom@8314
      }
    } == null) {
    } else {
      // closure : <none>@18821
    }
    if (null == null) {
    } else {
      // closure : <none>@18429
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@18822
    if ((o: h2d.Flow, v: Int) -> {
      // set_paddingLeft@8311
    } == null) {
    } else {
      // closure : <none>@18811
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@18823
    if ((o: h2d.Flow, v: Int) -> {
      // set_paddingRight@8312
    } == null) {
    } else {
      // closure : <none>@18811
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@18824
    if ((o: h2d.Flow, v: Int) -> {
      // set_paddingTop@8313
    } == null) {
    } else {
      // closure : <none>@18811
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@18825
    if ((o: h2d.Flow, v: Int) -> {
      // set_paddingBottom@8314
    } == null) {
    } else {
      // closure : <none>@18811
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : set_hspacing@18476
    if ((o: h2d.Flow, v: Int) -> {
      // set_horizontalSpacing@8336
    } == null) {
    } else {
      // closure : <none>@18811
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : set_vspacing@18477
    if ((o: h2d.Flow, v: Int) -> {
      // set_verticalSpacing@8337
    } == null) {
    } else {
      // closure : <none>@18811
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseDimension@8595
    // closure : set_spacing@18478
    if ((o: h2d.Flow, v: other) -> {
      if (v == null) {
        // set_verticalSpacing@8337
        // set_horizontalSpacing@8336
      } else {
        // set_horizontalSpacing@8336
        // set_verticalSpacing@8337
      }
    } == null) {
    } else {
      // closure : <none>@18826
    }
    if (null == null) {
    } else {
      // closure : <none>@18420
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_fillWidth@18479
    if ((o: h2d.Flow, v: Bool) -> {
    } == null) {
    } else {
      // closure : <none>@18802
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_fillHeight@18480
    if ((o: h2d.Flow, v: Bool) -> {
      // set_fillHeight@8316
    } == null) {
    } else {
      // closure : <none>@18802
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseFlowOverflow@18485
    // closure : set_overflow@18481
    if ((o: h2d.Flow, v: other) -> {
      // set_overflow@8295
      if (v == [unknown enum variant]) {
        if (o.scrollBar.dom == null) {
          // create@3841
          o.scrollBar.dom = create("flow", o.scrollBar, null);
          // addClass@3794
          o.scrollBar.dom.addClass("scrollbar");
        }
        if (o.scrollBarCursor.dom == null) {
          // create@3841
          o.scrollBarCursor.dom = create("flow", o.scrollBarCursor, null);
          // addClass@3794
          o.scrollBarCursor.dom.addClass("cursor");
        }
      }
    } == null) {
    } else {
      // closure : <none>@18827
    }
    if (null == null) {
    } else {
      // closure : <none>@18828
    }
    // addHandler@3834
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : set_scrollWheelSpeed@18482
    if ((o: h2d.Flow, v: Float) -> {
      o.scrollWheelSpeed = v;
    } == null) {
    } else {
      // closure : <none>@18813
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_reverse@18483
    if ((o: h2d.Flow, v: Bool) -> {
      // set_reverse@8297
    } == null) {
    } else {
      // closure : <none>@18802
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseAlign@8606
    // closure : set_contentAlign@18455
    if ((o: h2d.Flow, v: other) -> {
      if (v == null) {
        // set_verticalAlign@8292
        // set_horizontalAlign@8290
      } else {
        // set_horizontalAlign@8290
        // set_verticalAlign@8292
      }
    } == null) {
    } else {
      // closure : <none>@18829
    }
    if (null == null) {
    } else {
      // closure : <none>@18435
    }
    // addHandler@3834
    // closure : parseVAlign@8605
    // closure : set_contentValign@18453
    if ((o: h2d.Flow, a: other) -> {
      // set_verticalAlign@8292
    } == null) {
    } else {
      // closure : <none>@18830
    }
    if (null == null) {
    } else {
      // closure : <none>@18437
    }
    // addHandler@3834
    // closure : parseHAlign@8604
    // closure : set_contentHalign@18454
    if ((o: h2d.Flow, a: other) -> {
      // set_horizontalAlign@8290
    } == null) {
    } else {
      // closure : <none>@18830
    }
    if (null == null) {
    } else {
      // closure : <none>@18437
    }
    // addHandler@3834
    // closure : parseCursor@8611
    // closure : set_cursor@18468
    if ((o: h2d.Flow, c: other) -> {
      if (o.interactive == null) {
        // set_enableInteractive@8338
      }
      // set_cursor@3757
    } == null) {
    } else {
      // closure : <none>@18831
    }
    if (null == null) {
    } else {
      // closure : <none>@18832
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_propagate@18469
    if ((o: h2d.Flow, b: Bool) -> {
      if (o.interactive == null) {
        // set_enableInteractive@8338
      }
      o.interactive.propagateEvents = b;
      if (b) {
        // set_cursor@3757
      } else {
        if (o.interactive.cursor == null) {
          // set_cursor@3757
        }
      }
    } == null) {
    } else {
      // closure : <none>@18802
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_inlineBlock@18472
    if ((o: h2d.Flow, v: Bool) -> {
      o.isInline = !v;
    } == null) {
    } else {
      // closure : <none>@18802
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }

  function parseFlowOverflow(_: other): other {
    switch (css.constructorIndex) {
      default:
        // invalidProp@8574
        return this.parser.invalidProp(null);
        var i = css.0;
        // indexOf@75
        var idx = domkit.$CompFlow.parseFlowOverflow_idents.indexOf(i, null);
        if (0 > idx) {
          // indexOf@75
          idx = domkit.$CompFlow.parseFlowOverflow_fallback.indexOf(i, null);
        }
        if (0 > idx) {
          // __add__@21
          // join@61
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " should be " + domkit.$CompFlow.parseFlowOverflow_idents.join("|"));
        }
        var named = if (domkit.$CompFlow.parseFlowOverflow_all.length <= idx) {
          null;
        } else {
          domkit.$CompFlow.parseFlowOverflow_all.array[idx];
        };
        // contains@73
        if (domkit.$CompFlow.parseFlowOverflow_withoutParam.contains(named)) {
          // createEnumIndex@16371
          return createEnumIndex(h2d.$FlowOverflow, idx, null);
        }
        // __add__@21
        // invalidProp@8574
        return this.parser.invalidProp(i + " requires parameters");
        i = css.0;
        var callArgs = css.1;
        // indexOf@75
        idx = domkit.$CompFlow.parseFlowOverflow_idents.indexOf(i, null);
        if (0 > idx) {
          // indexOf@75
          idx = domkit.$CompFlow.parseFlowOverflow_fallback.indexOf(i, null);
        }
        if (0 > idx) {
          // __add__@21
          // join@61
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " should be " + domkit.$CompFlow.parseFlowOverflow_idents.join("|"));
        }
        named = if (domkit.$CompFlow.parseFlowOverflow_all.length <= idx) {
          null;
        } else {
          domkit.$CompFlow.parseFlowOverflow_all.array[idx];
        };
        // contains@73
        if (!domkit.$CompFlow.parseFlowOverflow_withParam.contains(named)) {
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " requires no parameters");
        }
        // __add__@21
        // join@61
        // __add__@21
        // invalidProp@8574
        return this.parser.invalidProp(i + " should be " + domkit.$CompFlow.parseFlowOverflow_idents.join("|"));
    }
  }

  function parseFlowLayout(_: other): other {
    switch (css.constructorIndex) {
      default:
        // invalidProp@8574
        return this.parser.invalidProp(null);
        var i = css.0;
        // indexOf@75
        var idx = domkit.$CompFlow.parseFlowLayout_idents.indexOf(i, null);
        if (0 > idx) {
          // indexOf@75
          idx = domkit.$CompFlow.parseFlowLayout_fallback.indexOf(i, null);
        }
        if (0 > idx) {
          // __add__@21
          // join@61
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " should be " + domkit.$CompFlow.parseFlowLayout_idents.join("|"));
        }
        var named = if (domkit.$CompFlow.parseFlowLayout_all.length <= idx) {
          null;
        } else {
          domkit.$CompFlow.parseFlowLayout_all.array[idx];
        };
        // contains@73
        if (domkit.$CompFlow.parseFlowLayout_withoutParam.contains(named)) {
          // createEnumIndex@16371
          return createEnumIndex(h2d.$FlowLayout, idx, null);
        }
        // __add__@21
        // invalidProp@8574
        return this.parser.invalidProp(i + " requires parameters");
        i = css.0;
        var callArgs = css.1;
        // indexOf@75
        idx = domkit.$CompFlow.parseFlowLayout_idents.indexOf(i, null);
        if (0 > idx) {
          // indexOf@75
          idx = domkit.$CompFlow.parseFlowLayout_fallback.indexOf(i, null);
        }
        if (0 > idx) {
          // __add__@21
          // join@61
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " should be " + domkit.$CompFlow.parseFlowLayout_idents.join("|"));
        }
        named = if (domkit.$CompFlow.parseFlowLayout_all.length <= idx) {
          null;
        } else {
          domkit.$CompFlow.parseFlowLayout_all.array[idx];
        };
        // contains@73
        if (!domkit.$CompFlow.parseFlowLayout_withParam.contains(named)) {
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " requires no parameters");
        }
        // __add__@21
        // join@61
        // __add__@21
        // invalidProp@8574
        return this.parser.invalidProp(i + " should be " + domkit.$CompFlow.parseFlowLayout_idents.join("|"));
    }
  }
}

class domkit.$CompDrawable extends hl.Class {
  var inst: domkit.CompDrawable;

  dynamic function __constructor__() {
    // closure : <none>@19574
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new h2d.Drawable@432(parent);
    } == null) {
    } else {
      // closure : <none>@19575
    }
    // __constructor__@3837
    __constructor__(this, "drawable", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new h2d.Drawable@432(parent);
    }.<none>, domkit.$CompObject.inst);
    this.classValue = h2d.domkit.$DrawableComp;
    this.parser = domkit.$CompObject.inst.parser;
    // closure : parseColorF@8598
    // closure : set_tint@18774
    if ((o: h2d.Drawable, v: h3d.Vector4Impl) -> {
      if (v != null) {
        o.color.x = v.x;
        o.color.y = v.y;
        o.color.z = v.z;
        o.color.w = v.w;
      } else {
        o.color.x = 1;
        o.color.y = 1;
        o.color.z = 1;
        o.color.w = 1;
      }
    } == null) {
    } else {
      // closure : <none>@19576
    }
    // closure : transitionColorF@8597
    if (this.parser.transitionColorF == null) {
    } else {
      // closure : <none>@19577
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure capture
    <construct0>().0 = this.parser.parseBool;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@19578
    // closure : <none>@19579
    if ((o: h2d.Drawable, v: other) -> {
      o.smooth = v;
    } == null) {
    } else {
      // closure : <none>@19580
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseColorAdjust@8614
    // closure : set_colorAdjust@18775
    if ((o: h2d.Drawable, v: other) -> {
      // adjustColor@3331
      o.adjustColor(v);
    } == null) {
    } else {
      // closure : <none>@19581
    }
    // closure : transitionColorAdjust@8613
    if (this.parser.transitionColorAdjust == null) {
    } else {
      // closure : <none>@19582
    }
    if (this.parser.transitionColorAdjust.<none> == null) {
    } else {
      // closure : <none>@19583
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@19584
    if ((o: h2d.Drawable, v: Bool) -> {
      // set_tileWrap@3326
    } == null) {
    } else {
      // closure : <none>@19585
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

class domkit.$CompBitmap extends hl.Class {
  var inst: domkit.CompBitmap;

  dynamic function __constructor__() {
    // closure : <none>@19586
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // create@18778
      return create(parent);
    } == null) {
    } else {
      // closure : <none>@19587
    }
    // __constructor__@3837
    __constructor__(this, "bitmap", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // create@18778
      return create(parent);
    }.<none>, domkit.$CompDrawable.inst);
    this.classValue = h2d.domkit.$BitmapComp;
    this.parser = domkit.$CompDrawable.inst.parser;
    // closure : parseTile@8635
    // closure : set_src@18779
    if ((o: h2d.Bitmap, t: h2d.Tile) -> {
      if (t == null) {
        // fromColor@8485
      }
      // set_tile@10266
    } == null) {
    } else {
      // closure : <none>@19588
    }
    if (null == null) {
    } else {
      // closure : <none>@18806
    }
    // addHandler@3834
    // closure : parseTilePos@8603
    // closure : set_srcPos@18780
    if ((o: h2d.Bitmap, pos: other) -> {
      // setTilePos@18460
      // set_tile@10266
    } == null) {
    } else {
      // closure : <none>@19589
    }
    if (null == null) {
    } else {
      // closure : <none>@19590
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure capture
    <construct0>().0 = this.parser.parseBool;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@19591
    // closure : set_srcFlipX@18783
    if ((o: h2d.Bitmap, b: Bool) -> {
      // setTileFlipX@18784
      // set_tile@10266
    } == null) {
    } else {
      // closure : <none>@19592
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure capture
    <construct0>().0 = this.parser.parseBool;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@19593
    // closure : set_srcFlipY@18785
    if ((o: h2d.Bitmap, b: Bool) -> {
      // setTileFlipY@18786
      // set_tile@10266
    } == null) {
    } else {
      // closure : <none>@19592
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
    // closure : <none>@19594
    // closure : set_srcPosX@18781
    if ((o: h2d.Bitmap, x: Int) -> {
      // setTilePosX@18462
      // set_tile@10266
    } == null) {
    } else {
      // closure : <none>@19595
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure capture
    <construct0>().0 = this.parser.parseInt;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@19596
    // closure : set_srcPosY@18782
    if ((o: h2d.Bitmap, y: Int) -> {
      // setTilePosY@18464
      // set_tile@10266
    } == null) {
    } else {
      // closure : <none>@19595
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseFloat@8586
    // closure capture
    <construct0>().0 = this.parser.parseFloat;
    // closure capture
    <construct0>().1 = this.parser;
    // closure : <none>@19597
    // closure : set_width@18787
    if ((o: h2d.Bitmap, v: other) -> {
      // set_width@10264
    } == null) {
    } else {
      // closure : <none>@19598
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
    // closure : <none>@19599
    // closure : set_height@18788
    if ((o: h2d.Bitmap, v: other) -> {
      // set_height@10265
    } == null) {
    } else {
      // closure : <none>@19598
    }
    if (null == null) {
    } else {
      // closure : <none>@18446
    }
    // addHandler@3834
  }
}

class domkit.$CompSelect extends hl.Class {
  var inst: domkit.CompSelect;

  dynamic function __constructor__() {
    // closure : <none>@26752
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Select@11635(parent);
    } == null) {
    } else {
      // closure : <none>@26753
    }
    // __constructor__@3837
    __constructor__(this, "select", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Select@11635(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$Select;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompInputTextPopup extends hl.Class {
  var inst: domkit.CompInputTextPopup;

  dynamic function __constructor__() {
    // closure : <none>@24319
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompInputTextPopup cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24320
    }
    // __constructor__@3837
    __constructor__(this, "input-text-popup", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompInputTextPopup cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$InputTextPopup;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompDialogChoice extends hl.Class {
  var inst: domkit.CompDialogChoice;

  dynamic function __constructor__() {
    // closure : <none>@22664
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.DialogChoice@14438(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    } == null) {
    } else {
      // closure : <none>@22665
    }
    // __constructor__@3837
    __constructor__(this, "dialog-choice", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.DialogChoice@14438(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.$DialogChoice;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompDialog extends hl.Class {
  var inst: domkit.CompDialog;

  dynamic function __constructor__() {
    // closure : <none>@22662
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDialog cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22663
    }
    // __constructor__@3837
    __constructor__(this, "dialog", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDialog cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$Dialog;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompBaseRecapView extends hl.Class {
  var inst: domkit.CompBaseRecapView;

  dynamic function __constructor__() {
    // closure : <none>@18984
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBaseRecapView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@18985
    }
    // __constructor__@3837
    __constructor__(this, "base-recap-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBaseRecapView cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.b.$BaseRecapView;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompDebugText extends hl.Class {
  var inst: domkit.CompDebugText;

  dynamic function __constructor__() {
    // closure : <none>@22322
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugText@11713(parent);
    } == null) {
    } else {
      // closure : <none>@22323
    }
    // __constructor__@3837
    __constructor__(this, "debug-text", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.debug.DebugText@11713(parent);
    }.<none>, domkit.$CompText.inst);
    this.classValue = shiro.debug.$DebugText;
    this.parser = domkit.$CompText.inst.parser;
  }
}

class domkit.$CompPowerContributorGroup extends hl.Class {
  var inst: domkit.CompPowerContributorGroup;

  dynamic function __constructor__() {
    // closure : <none>@25977
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.PowerContributorGroup@11731(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25978
    }
    // __constructor__@3837
    __constructor__(this, "power-contributor-group", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.PowerContributorGroup@11731(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.ship.$PowerContributorGroup;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompBatteryTip extends hl.Class {
  var inst: domkit.CompBatteryTip;

  dynamic function __constructor__() {
    // closure : <none>@19040
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.BatteryTip@11747(parent);
    } == null) {
    } else {
      // closure : <none>@19041
    }
    // __constructor__@3837
    __constructor__(this, "battery-tip", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.BatteryTip@11747(parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.comp.tip.$BatteryTip;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

class domkit.$CompMissionInspector extends hl.Class {
  var inst: domkit.CompMissionInspector;

  dynamic function __constructor__() {
    // closure : <none>@25015
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.MissionInspector@11780(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@25016
    }
    // __constructor__@3837
    __constructor__(this, "mission-inspector", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.MissionInspector@11780(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$MissionInspector;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompGalaxyHoverHud extends hl.Class {
  var inst: domkit.CompGalaxyHoverHud;

  dynamic function __constructor__() {
    // closure : <none>@24142
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGalaxyHoverHud cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24143
    }
    // __constructor__@3837
    __constructor__(this, "galaxy-hover-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGalaxyHoverHud cannot be constructed")
    }.<none>, domkit.$CompHud.inst);
    this.classValue = ui.win.menu.galaxy.$GalaxyHoverHud;
    this.parser = domkit.$CompHud.inst.parser;
  }
}

class domkit.$CompGalaxyTargetHud extends hl.Class {
  var inst: domkit.CompGalaxyTargetHud;

  dynamic function __constructor__() {
    // closure : <none>@24155
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGalaxyTargetHud cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24156
    }
    // __constructor__@3837
    __constructor__(this, "galaxy-target-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGalaxyTargetHud cannot be constructed")
    }.<none>, domkit.$CompHud.inst);
    this.classValue = ui.win.menu.galaxy.$GalaxyTargetHud;
    this.parser = domkit.$CompHud.inst.parser;
  }
}

class domkit.$CompGalaxyBodyHud extends hl.Class {
  var inst: domkit.CompGalaxyBodyHud;

  dynamic function __constructor__() {
    // closure : <none>@22615
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.GalaxyBodyHud@11774(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22616
    }
    // __constructor__@3837
    __constructor__(this, "galaxy-body-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.GalaxyBodyHud@11774(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$GalaxyBodyHud;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompSegmentHud extends hl.Class {
  var inst: domkit.CompSegmentHud;

  dynamic function __constructor__() {
    // closure : <none>@26746
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSegmentHud cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26747
    }
    // __constructor__@3837
    __constructor__(this, "segment-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSegmentHud cannot be constructed")
    }.<none>, domkit.$CompHud.inst);
    this.classValue = ui.win.menu.galaxy.$SegmentHud;
    this.parser = domkit.$CompHud.inst.parser;
  }
}

class domkit.$CompSegmentInspector extends hl.Class {
  var inst: domkit.CompSegmentInspector;

  dynamic function __constructor__() {
    // closure : <none>@26748
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.SegmentInspector@11771(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26749
    }
    // __constructor__@3837
    __constructor__(this, "segment-inspector", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.SegmentInspector@11771(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$SegmentInspector;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompGalaxyInspector extends hl.Class {
  var inst: domkit.CompGalaxyInspector;

  dynamic function __constructor__() {
    // closure : <none>@24144
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.GalaxyInspector@11770(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@24145
    }
    // __constructor__@3837
    __constructor__(this, "galaxy-inspector", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.GalaxyInspector@11770(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$GalaxyInspector;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompGalaxyOverlay extends hl.Class {
  var inst: domkit.CompGalaxyOverlay;

  dynamic function __constructor__() {
    // closure : <none>@24153
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.GalaxyOverlay@11769(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24154
    }
    // __constructor__@3837
    __constructor__(this, "galaxy-overlay", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.GalaxyOverlay@11769(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$GalaxyOverlay;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompSystemInspector extends hl.Class {
  var inst: domkit.CompSystemInspector;

  dynamic function __constructor__() {
    // closure : <none>@27401
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.SystemInspector@11768(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27402
    }
    // __constructor__@3837
    __constructor__(this, "system-inspector", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.SystemInspector@11768(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$SystemInspector;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompSolarSystemOverlay extends hl.Class {
  var inst: domkit.CompSolarSystemOverlay;

  dynamic function __constructor__() {
    // closure : <none>@27162
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.SolarSystemOverlay@11767(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27163
    }
    // __constructor__@3837
    __constructor__(this, "solar-system-overlay", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.SolarSystemOverlay@11767(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$SolarSystemOverlay;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompPlanetOverlay extends hl.Class {
  var inst: domkit.CompPlanetOverlay;

  dynamic function __constructor__() {
    // closure : <none>@25888
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.PlanetOverlay@11765(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@25889
    }
    // __constructor__@3837
    __constructor__(this, "planet-overlay", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.PlanetOverlay@11765(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$PlanetOverlay;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompBeacon extends hl.Class {
  var inst: domkit.CompBeacon;

  dynamic function __constructor__() {
    // closure : <none>@19532
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.Beacon@11766(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    } == null) {
    } else {
      // closure : <none>@19533
    }
    // __constructor__@3837
    __constructor__(this, "beacon", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.Beacon@11766(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$Beacon;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompList extends hl.Class {
  var inst: domkit.CompList;

  dynamic function __constructor__() {
    // closure : <none>@24449
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.List@11782(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24450
    }
    // __constructor__@3837
    __constructor__(this, "list", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.List@11782(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$List;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompPlanetInspector extends hl.Class {
  var inst: domkit.CompPlanetInspector;

  dynamic function __constructor__() {
    // closure : <none>@25820
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.PlanetInspector@11781(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@25821
    }
    // __constructor__@3837
    __constructor__(this, "planet-inspector", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.PlanetInspector@11781(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$PlanetInspector;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompPlayerTag extends hl.Class {
  var inst: domkit.CompPlayerTag;

  dynamic function __constructor__() {
    // closure : <none>@25972
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.PlayerTag@11793(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@25973
    }
    // __constructor__@3837
    __constructor__(this, "player-tag", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.PlayerTag@11793(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$PlayerTag;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompCorpoTag extends hl.Class {
  var inst: domkit.CompCorpoTag;

  dynamic function __constructor__() {
    // closure : <none>@21414
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CorpoTag@11794(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21415
    }
    // __constructor__@3837
    __constructor__(this, "corpo-tag", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CorpoTag@11794(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$CorpoTag;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompCorpoTip extends hl.Class {
  var inst: domkit.CompCorpoTip;

  dynamic function __constructor__() {
    // closure : <none>@21416
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.CorpoTip@12136(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21417
    }
    // __constructor__@3837
    __constructor__(this, "corpo-tip", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.CorpoTip@12136(args.array(0), parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.comp.tip.$CorpoTip;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

class domkit.$CompBetaFeedback extends hl.Class {
  var inst: domkit.CompBetaFeedback;

  dynamic function __constructor__() {
    // closure : <none>@19549
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBetaFeedback cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@19550
    }
    // __constructor__@3837
    __constructor__(this, "beta-feedback", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBetaFeedback cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$BetaFeedback;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompStorageExchange extends hl.Class {
  var inst: domkit.CompStorageExchange;

  dynamic function __constructor__() {
    // closure : <none>@27390
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.StorageExchange@12218(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27391
    }
    // __constructor__@3837
    __constructor__(this, "storage-exchange", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.StorageExchange@12218(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompStorage.inst);
    this.classValue = ui.win.$StorageExchange;
    this.parser = domkit.$CompStorage.inst.parser;
  }
}

class domkit.$CompExchange extends hl.Class {
  var inst: domkit.CompExchange;

  dynamic function __constructor__() {
    // closure : <none>@19679
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompExchange cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@19680
    }
    // __constructor__@3837
    __constructor__(this, "exchange", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompExchange cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$Exchange;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompNumber extends hl.Class {
  var inst: domkit.CompNumber;

  dynamic function __constructor__() {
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

class domkit.$CompModifiableItem extends hl.Class {
  var inst: domkit.CompModifiableItem;

  dynamic function __constructor__() {
    // closure : <none>@19911
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ModifiableItem@12222(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@19912
    }
    // __constructor__@3837
    __constructor__(this, "modifiable-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ModifiableItem@12222(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompItemView.inst);
    this.classValue = ui.win.$ModifiableItem;
    this.parser = domkit.$CompItemView.inst.parser;
  }
}

class domkit.$CompBuildingExchange extends hl.Class {
  var inst: domkit.CompBuildingExchange;

  dynamic function __constructor__() {
    // closure : <none>@19686
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBuildingExchange cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@19687
    }
    // __constructor__@3837
    __constructor__(this, "building-exchange", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBuildingExchange cannot be constructed")
    }.<none>, domkit.$CompExchange.inst);
    this.classValue = ui.win.$BuildingExchange;
    this.parser = domkit.$CompExchange.inst.parser;
  }
}

class domkit.$CompHudArrow extends hl.Class {
  var inst: domkit.CompHudArrow;

  dynamic function __constructor__() {
    // closure : <none>@24276
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.HudArrow@12248(parent);
    } == null) {
    } else {
      // closure : <none>@24277
    }
    // __constructor__@3837
    __constructor__(this, "hud-arrow", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.HudArrow@12248(parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.hud.$HudArrow;
    this.parser = domkit.$CompBaseElement.inst.parser;
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@24278
    if ((o: ui.comp.hud.HudArrow, v: Float) -> {
      o.infoMargin = v;
    } == null) {
    } else {
      // closure : <none>@24279
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
  }
}

class domkit.$CompSpaceObjectHud extends hl.Class {
  var inst: domkit.CompSpaceObjectHud;

  dynamic function __constructor__() {
    // closure : <none>@19725
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.SpaceObjectHud@12247(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    } == null) {
    } else {
      // closure : <none>@19726
    }
    // __constructor__@3837
    __constructor__(this, "space-object-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.SpaceObjectHud@12247(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.hud.$SpaceObjectHud;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@19727
    if ((o: ui.comp.hud.SpaceObjectHud, v: Bool) -> {
      o.visibleFPS = v;
    } == null) {
    } else {
      // closure : <none>@19728
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@19729
    if ((o: ui.comp.hud.SpaceObjectHud, v: Bool) -> {
      o.visibleShip = v;
    } == null) {
    } else {
      // closure : <none>@19728
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@19730
    if ((o: ui.comp.hud.SpaceObjectHud, v: Bool) -> {
      o.showDistance = v;
    } == null) {
    } else {
      // closure : <none>@19728
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@19731
    if ((o: ui.comp.hud.SpaceObjectHud, v: Bool) -> {
      o.checkLineOfSight = v;
    } == null) {
    } else {
      // closure : <none>@19728
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

class domkit.$CompHudArrowDefaultInfo extends hl.Class {
  var inst: domkit.CompHudArrowDefaultInfo;

  dynamic function __constructor__() {
    // closure : <none>@24280
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.HudArrowDefaultInfo@12253(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24281
    }
    // __constructor__@3837
    __constructor__(this, "hud-arrow-default-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.HudArrowDefaultInfo@12253(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.hud.$HudArrowDefaultInfo;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompBuildingHud extends hl.Class {
  var inst: domkit.CompBuildingHud;

  dynamic function __constructor__() {
    // closure : <none>@19732
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.BuildingHud@12259(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@19733
    }
    // __constructor__@3837
    __constructor__(this, "building-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.BuildingHud@12259(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompSpaceObjectHud.inst);
    this.classValue = ui.comp.hud.$BuildingHud;
    this.parser = domkit.$CompSpaceObjectHud.inst.parser;
  }
}

class domkit.$CompBuildingInfo extends hl.Class {
  var inst: domkit.CompBuildingInfo;

  dynamic function __constructor__() {
    // closure : <none>@19738
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.BuildingInfo@12270(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@19739
    }
    // __constructor__@3837
    __constructor__(this, "building-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.BuildingInfo@12270(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.b.$BuildingInfo;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompPowerInfo extends hl.Class {
  var inst: domkit.CompPowerInfo;

  dynamic function __constructor__() {
    // closure : <none>@25999
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.PowerInfo@12277(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26000
    }
    // __constructor__@3837
    __constructor__(this, "power-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.PowerInfo@12277(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.b.$PowerInfo;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompBuildingWindow extends hl.Class {
  var inst: domkit.CompBuildingWindow;

  dynamic function __constructor__() {
    // closure : <none>@19750
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBuildingWindow cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@19751
    }
    // __constructor__@3837
    __constructor__(this, "building-window", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBuildingWindow cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.b.$BuildingWindow;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompBusSelector extends hl.Class {
  var inst: domkit.CompBusSelector;

  dynamic function __constructor__() {
    // closure : <none>@19759
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBusSelector cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@19760
    }
    // __constructor__@3837
    __constructor__(this, "bus-selector", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBusSelector cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$BusSelector;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompTrade extends hl.Class {
  var inst: domkit.CompTrade;

  dynamic function __constructor__() {
    // closure : <none>@19795
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTrade cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@19796
    }
    // __constructor__@3837
    __constructor__(this, "trade", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTrade cannot be constructed")
    }.<none>, domkit.$CompExchange.inst);
    this.classValue = ui.win.$Trade;
    this.parser = domkit.$CompExchange.inst.parser;
  }
}

class domkit.$CompCost extends hl.Class {
  var inst: domkit.CompCost;

  dynamic function __constructor__() {
    // closure : <none>@21424
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Cost@12357(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21425
    }
    // __constructor__@3837
    __constructor__(this, "cost", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Cost@12357(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$Cost;
    this.parser = domkit.$CompBaseElement.inst.parser;
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@21426
    if ((o: ui.comp.Cost, v: Float) -> {
      // set_cost@19803
    } == null) {
    } else {
      // closure : <none>@21427
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@21428
    if ((o: ui.comp.Cost, v: Bool) -> {
      // set_sign@19805
    } == null) {
    } else {
      // closure : <none>@21429
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : <none>@21430
    if ((o: ui.comp.Cost, v: Bool) -> {
      // set_buy@19804
    } == null) {
    } else {
      // closure : <none>@21429
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

class domkit.$CompBuyout extends hl.Class {
  var inst: domkit.CompBuyout;

  dynamic function __constructor__() {
    // closure : <none>@19833
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBuyout cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@19834
    }
    // __constructor__@3837
    __constructor__(this, "buyout", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBuyout cannot be constructed")
    }.<none>, domkit.$CompTrade.inst);
    this.classValue = ui.win.elt.$Buyout;
    this.parser = domkit.$CompTrade.inst.parser;
  }
}

class domkit.$CompFixedSizeCost extends hl.Class {
  var inst: domkit.CompFixedSizeCost;

  dynamic function __constructor__() {
    // closure : <none>@23282
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FixedSizeCost@12371(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@23283
    }
    // __constructor__@3837
    __constructor__(this, "fixed-size-cost", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FixedSizeCost@12371(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$FixedSizeCost;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompBuyoutItem extends hl.Class {
  var inst: domkit.CompBuyoutItem;

  dynamic function __constructor__() {
    // closure : <none>@19913
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.BuyoutItem@12370(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    } == null) {
    } else {
      // closure : <none>@19914
    }
    // __constructor__@3837
    __constructor__(this, "buyout-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.BuyoutItem@12370(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    }.<none>, domkit.$CompModifiableItem.inst);
    this.classValue = ui.win.elt.$BuyoutItem;
    this.parser = domkit.$CompModifiableItem.inst.parser;
  }
}

class domkit.$CompItemTip extends hl.Class {
  var inst: domkit.CompItemTip;

  dynamic function __constructor__() {
    // closure : <none>@24387
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.ItemTip@12389(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24388
    }
    // __constructor__@3837
    __constructor__(this, "item-tip", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.ItemTip@12389(args.array(0), parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.comp.tip.$ItemTip;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

class domkit.$CompCapsuleExchange extends hl.Class {
  var inst: domkit.CompCapsuleExchange;

  dynamic function __constructor__() {
    // closure : <none>@19978
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCapsuleExchange cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@19979
    }
    // __constructor__@3837
    __constructor__(this, "capsule-exchange", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCapsuleExchange cannot be constructed")
    }.<none>, domkit.$CompExchange.inst);
    this.classValue = ui.win.b.$CapsuleExchange;
    this.parser = domkit.$CompExchange.inst.parser;
  }
}

class domkit.$CompStorageCapacities extends hl.Class {
  var inst: domkit.CompStorageCapacities;

  dynamic function __constructor__() {
    // closure : <none>@19991
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.StorageCapacities@12468(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@19992
    }
    // __constructor__@3837
    __constructor__(this, "storage-capacities", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.StorageCapacities@12468(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$StorageCapacities;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompTimer extends hl.Class {
  var inst: domkit.CompTimer;

  dynamic function __constructor__() {
    // closure : <none>@27422
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Timer@12472(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27423
    }
    // __constructor__@3837
    __constructor__(this, "timer", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Timer@12472(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$Timer;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompCapsuleStorageHeader extends hl.Class {
  var inst: domkit.CompCapsuleStorageHeader;

  dynamic function __constructor__() {
    // closure : <none>@19993
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.b.CapsuleStorageHeader@12471(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@19994
    }
    // __constructor__@3837
    __constructor__(this, "capsule-storage-header", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.b.CapsuleStorageHeader@12471(args.array(0), parent);
    }.<none>, domkit.$CompStorageCapacities.inst);
    this.classValue = ui.comp.b.$CapsuleStorageHeader;
    this.parser = domkit.$CompStorageCapacities.inst.parser;
  }
}

class domkit.$CompCargoLossWindow extends hl.Class {
  var inst: domkit.CompCargoLossWindow;

  dynamic function __constructor__() {
    // closure : <none>@19998
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCargoLossWindow cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@19999
    }
    // __constructor__@3837
    __constructor__(this, "cargo-loss-window", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCargoLossWindow cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$CargoLossWindow;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompCategoryBanner extends hl.Class {
  var inst: domkit.CompCategoryBanner;

  dynamic function __constructor__() {
    // closure : <none>@20002
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CategoryBanner@12487(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@20003
    }
    // __constructor__@3837
    __constructor__(this, "category-banner", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CategoryBanner@12487(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$CategoryBanner;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompCharacterCreation extends hl.Class {
  var inst: domkit.CompCharacterCreation;

  dynamic function __constructor__() {
    // closure : <none>@20045
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCharacterCreation cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@20046
    }
    // __constructor__@3837
    __constructor__(this, "character-creation", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCharacterCreation cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$CharacterCreation;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompChooseShipPopup extends hl.Class {
  var inst: domkit.CompChooseShipPopup;

  dynamic function __constructor__() {
    // closure : <none>@20078
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompChooseShipPopup cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@20079
    }
    // __constructor__@3837
    __constructor__(this, "choose-ship-popup", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompChooseShipPopup cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.editor.$ChooseShipPopup;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompFluidTankView extends hl.Class {
  var inst: domkit.CompFluidTankView;

  dynamic function __constructor__() {
    // closure : <none>@23491
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FluidTankView@12578(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@23492
    }
    // __constructor__@3837
    __constructor__(this, "fluid-tank-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FluidTankView@12578(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompItemView.inst);
    this.classValue = ui.comp.$FluidTankView;
    this.parser = domkit.$CompItemView.inst.parser;
  }
}

class domkit.$CompCisternView extends hl.Class {
  var inst: domkit.CompCisternView;

  dynamic function __constructor__() {
    // closure : <none>@20161
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCisternView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@20162
    }
    // __constructor__@3837
    __constructor__(this, "cistern-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCisternView cannot be constructed")
    }.<none>, domkit.$CompBuildingWindow.inst);
    this.classValue = ui.win.b.$CisternView;
    this.parser = domkit.$CompBuildingWindow.inst.parser;
  }
}

class domkit.$CompColorGroup extends hl.Class {
  var inst: domkit.CompColorGroup;

  dynamic function __constructor__() {
    // closure : <none>@20172
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ColorGroup@12599(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@20173
    }
    // __constructor__@3837
    __constructor__(this, "color-group", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ColorGroup@12599(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$ColorGroup;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompDropdown extends hl.Class {
  var inst: domkit.CompDropdown;

  dynamic function __constructor__() {
    // closure : <none>@22698
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Dropdown@12678(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22699
    }
    // __constructor__@3837
    __constructor__(this, "dropdown", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Dropdown@12678(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$Dropdown;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompDecalElt extends hl.Class {
  var inst: domkit.CompDecalElt;

  dynamic function __constructor__() {
    // closure : <none>@22354
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.DecalElt@12676(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@22355
    }
    // __constructor__@3837
    __constructor__(this, "decal-elt", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.DecalElt@12676(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.editor.comp.$DecalElt;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompLoadBlueprint extends hl.Class {
  var inst: domkit.CompLoadBlueprint;

  dynamic function __constructor__() {
    // closure : <none>@24463
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompLoadBlueprint cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24464
    }
    // __constructor__@3837
    __constructor__(this, "load-blueprint", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompLoadBlueprint cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.editor.$LoadBlueprint;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompText extends hl.Class {
  var parseAlign_withParam: hl.types.ArrayObj;
  var parseAlign_withoutParam: hl.types.ArrayObj;
  var parseAlign_all: hl.types.ArrayObj;
  var parseAlign_idents: hl.types.ArrayObj;
  var parseAlign_fallback: hl.types.ArrayObj;
  var inst: domkit.CompText;

  dynamic function __constructor__() {
    // closure : <none>@20501
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // create@20282
      return create(parent);
    } == null) {
    } else {
      // closure : <none>@20502
    }
    // __constructor__@3837
    __constructor__(this, "text", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // create@20282
      return create(parent);
    }.<none>, domkit.$CompDrawable.inst);
    this.classValue = h2d.domkit.$TextComp;
    this.parser = domkit.$CompDrawable.inst.parser;
    // closure : parseFont@8607
    // closure : set_font@20283
    if ((t: h2d.Text, v: h2d.Font) -> {
      if (v == null) {
      }
    } == null) {
    } else {
      // closure : <none>@20503
    }
    if (null == null) {
    } else {
      // closure : <none>@20504
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@20505
    if ((o: h2d.Text, v: Int) -> {
      // set_letterSpacing@8378
    } == null) {
    } else {
      // closure : <none>@20506
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@20507
    if ((o: h2d.Text, v: Int) -> {
      // set_lineSpacing@8379
    } == null) {
    } else {
      // closure : <none>@20506
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_lineBreak@20285
    if ((t: h2d.Text, v: Bool) -> {
      // set_lineBreak@8380
    } == null) {
    } else {
      // closure : <none>@20508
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
    // closure : <none>@20509
    // closure : <none>@20510
    if ((o: h2d.Text, v: other) -> {
      if (v != null) {
      }
      // set_maxWidth@8397
    } == null) {
    } else {
      // closure : <none>@20511
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseAlign@20288
    // closure : <none>@20512
    if ((o: h2d.Text, v: other) -> {
      // set_textAlign@8377
    } == null) {
    } else {
      // closure : <none>@20513
    }
    if (null == null) {
    } else {
      // closure : <none>@20514
    }
    // addHandler@3834
    // closure : parseTextShadow@8608
    // closure : set_textShadow@20284
    if ((t: h2d.Text, v: other) -> {
      t.dropShadow = v;
    } == null) {
    } else {
      // closure : <none>@20515
    }
    if (null == null) {
    } else {
      // closure : <none>@20516
    }
    // addHandler@3834
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@20517
    }
    // closure : set_color@20286
    if ((t: h2d.Text, v: other) -> {
      if (v == null) {
      }
    } == null) {
    } else {
      // closure : <none>@20511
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

class domkit.CompText extends domkit.Component {
  var parser: lib.CssParser;
  static var parseAlign_withParam: hl.types.ArrayObj;
  static var parseAlign_withoutParam: hl.types.ArrayObj;
  static var parseAlign_all: hl.types.ArrayObj;
  static var parseAlign_idents: hl.types.ArrayObj;
  static var parseAlign_fallback: hl.types.ArrayObj;
  static var inst: domkit.CompText;

  static function __constructor__(_: domkit.CompText) {
    // closure : <none>@20501
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // create@20282
      return create(parent);
    } == null) {
    } else {
      // closure : <none>@20502
    }
    // __constructor__@3837
    __constructor__(this, "text", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // create@20282
      return create(parent);
    }.<none>, domkit.$CompDrawable.inst);
    this.classValue = h2d.domkit.$TextComp;
    this.parser = domkit.$CompDrawable.inst.parser;
    // closure : parseFont@8607
    // closure : set_font@20283
    if ((t: h2d.Text, v: h2d.Font) -> {
      if (v == null) {
      }
    } == null) {
    } else {
      // closure : <none>@20503
    }
    if (null == null) {
    } else {
      // closure : <none>@20504
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@20505
    if ((o: h2d.Text, v: Int) -> {
      // set_letterSpacing@8378
    } == null) {
    } else {
      // closure : <none>@20506
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@20507
    if ((o: h2d.Text, v: Int) -> {
      // set_lineSpacing@8379
    } == null) {
    } else {
      // closure : <none>@20506
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_lineBreak@20285
    if ((t: h2d.Text, v: Bool) -> {
      // set_lineBreak@8380
    } == null) {
    } else {
      // closure : <none>@20508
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
    // closure : <none>@20509
    // closure : <none>@20510
    if ((o: h2d.Text, v: other) -> {
      if (v != null) {
      }
      // set_maxWidth@8397
    } == null) {
    } else {
      // closure : <none>@20511
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseAlign@20288
    // closure : <none>@20512
    if ((o: h2d.Text, v: other) -> {
      // set_textAlign@8377
    } == null) {
    } else {
      // closure : <none>@20513
    }
    if (null == null) {
    } else {
      // closure : <none>@20514
    }
    // addHandler@3834
    // closure : parseTextShadow@8608
    // closure : set_textShadow@20284
    if ((t: h2d.Text, v: other) -> {
      t.dropShadow = v;
    } == null) {
    } else {
      // closure : <none>@20515
    }
    if (null == null) {
    } else {
      // closure : <none>@20516
    }
    // addHandler@3834
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@20517
    }
    // closure : set_color@20286
    if ((t: h2d.Text, v: other) -> {
      if (v == null) {
      }
    } == null) {
    } else {
      // closure : <none>@20511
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

  function parseAlign(_: other): other {
    switch (css.constructorIndex) {
      default:
        // invalidProp@8574
        return this.parser.invalidProp(null);
        var i = css.0;
        // indexOf@75
        var idx = domkit.$CompText.parseAlign_idents.indexOf(i, null);
        if (0 > idx) {
          // indexOf@75
          idx = domkit.$CompText.parseAlign_fallback.indexOf(i, null);
        }
        if (0 > idx) {
          // __add__@21
          // join@61
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " should be " + domkit.$CompText.parseAlign_idents.join("|"));
        }
        var named = if (domkit.$CompText.parseAlign_all.length <= idx) {
          null;
        } else {
          domkit.$CompText.parseAlign_all.array[idx];
        };
        // contains@73
        if (domkit.$CompText.parseAlign_withoutParam.contains(named)) {
          // createEnumIndex@16371
          return createEnumIndex(h2d.$Align, idx, null);
        }
        // __add__@21
        // invalidProp@8574
        return this.parser.invalidProp(i + " requires parameters");
        i = css.0;
        var callArgs = css.1;
        // indexOf@75
        idx = domkit.$CompText.parseAlign_idents.indexOf(i, null);
        if (0 > idx) {
          // indexOf@75
          idx = domkit.$CompText.parseAlign_fallback.indexOf(i, null);
        }
        if (0 > idx) {
          // __add__@21
          // join@61
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " should be " + domkit.$CompText.parseAlign_idents.join("|"));
        }
        named = if (domkit.$CompText.parseAlign_all.length <= idx) {
          null;
        } else {
          domkit.$CompText.parseAlign_all.array[idx];
        };
        // contains@73
        if (!domkit.$CompText.parseAlign_withParam.contains(named)) {
          // __add__@21
          // invalidProp@8574
          return this.parser.invalidProp(i + " requires no parameters");
        }
        // __add__@21
        // join@61
        // __add__@21
        // invalidProp@8574
        return this.parser.invalidProp(i + " should be " + domkit.$CompText.parseAlign_idents.join("|"));
    }
  }
}

class domkit.$CompHtmlText extends hl.Class {
  var inst: domkit.CompHtmlText;

  dynamic function __constructor__() {
    // closure : <none>@20519
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // create@20290
      return create(parent);
    } == null) {
    } else {
      // closure : <none>@20520
    }
    // __constructor__@3837
    __constructor__(this, "html-text", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // create@20290
      return create(parent);
    }.<none>, domkit.$CompText.inst);
    this.classValue = h2d.domkit.$HtmlTextComp;
    this.parser = domkit.$CompText.inst.parser;
    // closure : parseBool@8582
    // closure : set_condenseWhite@20291
    if ((o: h2d.HtmlText, v: Bool) -> {
      // set_condenseWhite@8429
    } == null) {
    } else {
      // closure : <none>@20521
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_propagateInteractiveNode@20292
    if ((o: h2d.HtmlText, v: Bool) -> {
      // set_propagateInteractiveNode@8430
    } == null) {
    } else {
      // closure : <none>@20521
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
    // closure : parseTagDefinitions@8618
    // closure : set_tags@20293
    if ((o: h2d.HtmlText, tags: hl.types.ArrayObj) -> {
      // defineHtmlTags@8413
      o.defineHtmlTags(tags);
    } == null) {
    } else {
      // closure : <none>@20522
    }
    if (null == null) {
    } else {
      // closure : <none>@20523
    }
    // addHandler@3834
  }
}

class domkit.$CompColumnHeader extends hl.Class {
  var inst: domkit.CompColumnHeader;

  dynamic function __constructor__() {
    // closure : <none>@20539
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ColumnHeader@12890(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@20540
    }
    // __constructor__@3837
    __constructor__(this, "column-header", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ColumnHeader@12890(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$ColumnHeader;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompUnitTargetPositioning extends hl.Class {
  var inst: domkit.CompUnitTargetPositioning;

  dynamic function __constructor__() {
    // closure : <none>@27490
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.UnitTargetPositioning@12901(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27491
    }
    // __constructor__@3837
    __constructor__(this, "unit-target-positioning", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.UnitTargetPositioning@12901(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.ship.$UnitTargetPositioning;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompShipElement extends hl.Class {
  var inst: domkit.CompShipElement;

  dynamic function __constructor__() {
    // closure : <none>@26834
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.ShipElement@12902(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26835
    }
    // __constructor__@3837
    __constructor__(this, "ship-element", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.ShipElement@12902(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.ship.$ShipElement;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompCombatDebug extends hl.Class {
  var inst: domkit.CompCombatDebug;

  dynamic function __constructor__() {
    // closure : <none>@20555
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCombatDebug cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@20556
    }
    // __constructor__@3837
    __constructor__(this, "combat-debug", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCombatDebug cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.ship.$CombatDebug;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompCombatTimeline extends hl.Class {
  var inst: domkit.CompCombatTimeline;

  dynamic function __constructor__() {
    // closure : <none>@20669
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.CombatTimeline@12912(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@20670
    }
    // __constructor__@3837
    __constructor__(this, "combat-timeline", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.CombatTimeline@12912(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.ship.$CombatTimeline;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompSkillTip extends hl.Class {
  var inst: domkit.CompSkillTip;

  dynamic function __constructor__() {
    // closure : <none>@27039
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.SkillTip@12940(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27040
    }
    // __constructor__@3837
    __constructor__(this, "skill-tip", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.SkillTip@12940(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.win.ship.$SkillTip;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

class domkit.$CompConstInput extends hl.Class {
  var inst: domkit.CompConstInput;

  dynamic function __constructor__() {
    // closure : <none>@20681
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.ConstInput@13017(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@20682
    }
    // __constructor__@3837
    __constructor__(this, "const-input", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.ConstInput@13017(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.debug.$ConstInput;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompContractInfo extends hl.Class {
  var inst: domkit.CompContractInfo;

  dynamic function __constructor__() {
    // closure : <none>@20795
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.ContractInfo@13024(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    } == null) {
    } else {
      // closure : <none>@20796
    }
    // __constructor__@3837
    __constructor__(this, "contract-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.ContractInfo@13024(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.elt.$ContractInfo;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompContractList extends hl.Class {
  var inst: domkit.CompContractList;

  dynamic function __constructor__() {
    // closure : <none>@20815
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompContractList cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@20816
    }
    // __constructor__@3837
    __constructor__(this, "contract-list", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompContractList cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.elt.$ContractList;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompCorpoAssets extends hl.Class {
  var inst: domkit.CompCorpoAssets;

  dynamic function __constructor__() {
    // closure : <none>@21044
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CorpoAssets@13081(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21045
    }
    // __constructor__@3837
    __constructor__(this, "corpo-assets", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CorpoAssets@13081(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$CorpoAssets;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompStationHud extends hl.Class {
  var inst: domkit.CompStationHud;

  dynamic function __constructor__() {
    // closure : <none>@27379
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.StationHud@13329(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@27380
    }
    // __constructor__@3837
    __constructor__(this, "station-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.StationHud@13329(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompSpaceObjectHud.inst);
    this.classValue = ui.comp.hud.$StationHud;
    this.parser = domkit.$CompSpaceObjectHud.inst.parser;
  }
}

class domkit.$CompCorpoCreate extends hl.Class {
  var inst: domkit.CompCorpoCreate;

  dynamic function __constructor__() {
    // closure : <none>@21086
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoCreate cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21087
    }
    // __constructor__@3837
    __constructor__(this, "corpo-create", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoCreate cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.menu.$CorpoCreate;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompCorpoItem extends hl.Class {
  var inst: domkit.CompCorpoItem;

  dynamic function __constructor__() {
    // closure : <none>@21121
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.CorpoItem@13415(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    } == null) {
    } else {
      // closure : <none>@21122
    }
    // __constructor__@3837
    __constructor__(this, "corpo-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.CorpoItem@13415(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    }.<none>, domkit.$CompModifiableItem.inst);
    this.classValue = ui.win.elt.$CorpoItem;
    this.parser = domkit.$CompModifiableItem.inst.parser;
  }
}

class domkit.$CompMarketOrderTip extends hl.Class {
  var inst: domkit.CompMarketOrderTip;

  dynamic function __constructor__() {
    // closure : <none>@24594
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.MarketOrderTip@13416(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@24595
    }
    // __constructor__@3837
    __constructor__(this, "market-order-tip", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.MarketOrderTip@13416(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompItemTip.inst);
    this.classValue = ui.win.elt.$MarketOrderTip;
    this.parser = domkit.$CompItemTip.inst.parser;
  }
}

class domkit.$CompCorpoLog extends hl.Class {
  var inst: domkit.CompCorpoLog;

  dynamic function __constructor__() {
    // closure : <none>@21135
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CorpoLog@13436(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21136
    }
    // __constructor__@3837
    __constructor__(this, "corpo-log", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CorpoLog@13436(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$CorpoLog;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompCorpoPage extends hl.Class {
  var inst: domkit.CompCorpoPage;

  dynamic function __constructor__() {
    // closure : <none>@21220
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CorpoPage@13451(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21221
    }
    // __constructor__@3837
    __constructor__(this, "corpo-page", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CorpoPage@13451(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$CorpoPage;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompCorpoTransfer extends hl.Class {
  var inst: domkit.CompCorpoTransfer;

  dynamic function __constructor__() {
    // closure : <none>@21422
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoTransfer cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21423
    }
    // __constructor__@3837
    __constructor__(this, "corpo-transfer", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoTransfer cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.menu.$CorpoTransfer;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompCorpoSetup extends hl.Class {
  var inst: domkit.CompCorpoSetup;

  dynamic function __constructor__() {
    // closure : <none>@21395
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoSetup cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21396
    }
    // __constructor__@3837
    __constructor__(this, "corpo-setup", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoSetup cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$CorpoSetup;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

class domkit.$CompPermitPanel extends hl.Class {
  var inst: domkit.CompPermitPanel;

  dynamic function __constructor__() {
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

class domkit.$CompPermitItem extends hl.Class {
  var inst: domkit.CompPermitItem;

  dynamic function __constructor__() {
    // closure : <none>@25776
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PermitItem@13488(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@25777
    }
    // __constructor__@3837
    __constructor__(this, "permit-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PermitItem@13488(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$PermitItem;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseInt@8585
    // closure : <none>@25778
    if ((o: ui.win.menu.PermitItem, v: Int) -> {
      o.visibleRewards = v;
    } == null) {
    } else {
      // closure : <none>@25779
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
  }
}

class domkit.$CompPermitNode extends hl.Class {
  var inst: domkit.CompPermitNode;

  dynamic function __constructor__() {
    // closure : <none>@25780
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PermitNode@13487(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@25781
    }
    // __constructor__@3837
    __constructor__(this, "permit-node", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PermitNode@13487(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$PermitNode;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompCorpoPermits extends hl.Class {
  var inst: domkit.CompCorpoPermits;

  dynamic function __constructor__() {
    // closure : <none>@21350
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoPermits cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21351
    }
    // __constructor__@3837
    __constructor__(this, "corpo-permits", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoPermits cannot be constructed")
    }.<none>, domkit.$CompPermits.inst);
    this.classValue = ui.win.menu.$CorpoPermits;
    this.parser = domkit.$CompPermits.inst.parser;
  }
}

class domkit.$CompCorpoTabs extends hl.Class {
  var inst: domkit.CompCorpoTabs;

  dynamic function __constructor__() {
    // closure : <none>@21412
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CorpoTabs@13561(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21413
    }
    // __constructor__@3837
    __constructor__(this, "corpo-tabs", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CorpoTabs@13561(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$CorpoTabs;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompCorpoRankings extends hl.Class {
  var inst: domkit.CompCorpoRankings;

  dynamic function __constructor__() {
    // closure : <none>@21381
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoRankings cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21382
    }
    // __constructor__@3837
    __constructor__(this, "corpo-rankings", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoRankings cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$CorpoRankings;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

class domkit.$CompCorpoStorage extends hl.Class {
  var inst: domkit.CompCorpoStorage;

  dynamic function __constructor__() {
    // closure : <none>@21409
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoStorage cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21410
    }
    // __constructor__@3837
    __constructor__(this, "corpo-storage", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCorpoStorage cannot be constructed")
    }.<none>, domkit.$CompTrade.inst);
    this.classValue = ui.win.elt.$CorpoStorage;
    this.parser = domkit.$CompTrade.inst.parser;
  }
}

class domkit.$CompCraftFluxItem extends hl.Class {
  var inst: domkit.CompCraftFluxItem;

  dynamic function __constructor__() {
    // closure : <none>@21438
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CraftFluxItem@13648(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@21439
    }
    // __constructor__@3837
    __constructor__(this, "craft-flux-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CraftFluxItem@13648(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$CraftFluxItem;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompCraftFlux extends hl.Class {
  var inst: domkit.CompCraftFlux;

  dynamic function __constructor__() {
    // closure : <none>@21436
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CraftFlux@13646(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21437
    }
    // __constructor__@3837
    __constructor__(this, "craft-flux", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CraftFlux@13646(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$CraftFlux;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompCraftRecipe extends hl.Class {
  var inst: domkit.CompCraftRecipe;

  dynamic function __constructor__() {
    // closure : <none>@21455
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CraftRecipe@13659(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@21456
    }
    // __constructor__@3837
    __constructor__(this, "craft-recipe", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CraftRecipe@13659(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$CraftRecipe;
    this.parser = domkit.$CompBaseElement.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@21457
    if ((o: ui.comp.CraftRecipe, v: Bool) -> {
      o.navigate = v;
    } == null) {
    } else {
      // closure : <none>@21458
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

class domkit.$CompCraftTip extends hl.Class {
  var inst: domkit.CompCraftTip;

  dynamic function __constructor__() {
    // closure : <none>@21552
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.CraftTip@13687(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@21553
    }
    // __constructor__@3837
    __constructor__(this, "craft-tip", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.CraftTip@13687(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.comp.tip.$CraftTip;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

class domkit.$CompItemCategories extends hl.Class {
  var inst: domkit.CompItemCategories;

  dynamic function __constructor__() {
    // closure : <none>@24329
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemCategories@13699(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24330
    }
    // __constructor__@3837
    __constructor__(this, "item-categories", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemCategories@13699(args.array(0), parent);
    }.<none>, domkit.$CompFilterCategories.inst);
    this.classValue = ui.comp.$ItemCategories;
    this.parser = domkit.$CompFilterCategories.inst.parser;
  }
}

class domkit.$CompRecipesList extends hl.Class {
  var inst: domkit.CompRecipesList;

  dynamic function __constructor__() {
    // closure : <none>@26204
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.RecipesList@13697(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@26205
    }
    // __constructor__@3837
    __constructor__(this, "recipes-list", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.RecipesList@13697(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompFilteredView.inst);
    this.classValue = ui.comp.$RecipesList;
    this.parser = domkit.$CompFilteredView.inst.parser;
  }
}

class domkit.$CompRecipesFilteredView extends hl.Class {
  var inst: domkit.CompRecipesFilteredView;

  dynamic function __constructor__() {
    // closure : <none>@26206
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.RecipesFilteredView@13698(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26207
    }
    // __constructor__@3837
    __constructor__(this, "recipes-filtered-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.RecipesFilteredView@13698(args.array(0), parent);
    }.<none>, domkit.$CompRecipesList.inst);
    this.classValue = ui.win.elt.$RecipesFilteredView;
    this.parser = domkit.$CompRecipesList.inst.parser;
  }
}

class domkit.$CompCraftViewItem extends hl.Class {
  var inst: domkit.CompCraftViewItem;

  dynamic function __constructor__() {
    // closure : <none>@21693
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.CraftViewItem@13693(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@21694
    }
    // __constructor__@3837
    __constructor__(this, "craft-view-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.CraftViewItem@13693(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.elt.$CraftViewItem;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompCraftView extends hl.Class {
  var inst: domkit.CompCraftView;

  dynamic function __constructor__() {
    // closure : <none>@21671
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCraftView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21672
    }
    // __constructor__@3837
    __constructor__(this, "craft-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCraftView cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.elt.$CraftView;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompCredits extends hl.Class {
  var inst: domkit.CompCredits;

  dynamic function __constructor__() {
    // closure : <none>@21699
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCredits cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21700
    }
    // __constructor__@3837
    __constructor__(this, "credits", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCredits cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.menu.$Credits;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompCreditsGroup extends hl.Class {
  var inst: domkit.CompCreditsGroup;

  dynamic function __constructor__() {
    // closure : <none>@21703
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CreditsGroup@13759(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@21704
    }
    // __constructor__@3837
    __constructor__(this, "credits-group", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CreditsGroup@13759(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$CreditsGroup;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompDamagePopup extends hl.Class {
  var inst: domkit.CompDamagePopup;

  dynamic function __constructor__() {
    // closure : <none>@21735
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.DamagePopup@13808(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@21736
    }
    // __constructor__@3837
    __constructor__(this, "damage-popup", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.DamagePopup@13808(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$DamagePopup;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompDebugCombatView extends hl.Class {
  var inst: domkit.CompDebugCombatView;

  dynamic function __constructor__() {
    // closure : <none>@21769
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugCombatView@13866(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21770
    }
    // __constructor__@3837
    __constructor__(this, "debug-combat-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugCombatView@13866(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$DebugCombatView;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompDebugCombats extends hl.Class {
  var inst: domkit.CompDebugCombats;

  dynamic function __constructor__() {
    // closure : <none>@21776
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugCombats cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21777
    }
    // __constructor__@3837
    __constructor__(this, "debug-combats", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugCombats cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugCombats;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompDebugDockingPath extends hl.Class {
  var inst: domkit.CompDebugDockingPath;

  dynamic function __constructor__() {
    // closure : <none>@21791
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugDockingPath cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21792
    }
    // __constructor__@3837
    __constructor__(this, "debug-docking-path", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugDockingPath cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugDockingPath;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompDebugEval extends hl.Class {
  var inst: domkit.CompDebugEval;

  dynamic function __constructor__() {
    // closure : <none>@21809
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugEval cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21810
    }
    // __constructor__@3837
    __constructor__(this, "debug-eval", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugEval cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugEval;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompDebugFarm extends hl.Class {
  var inst: domkit.CompDebugFarm;

  dynamic function __constructor__() {
    // closure : <none>@21994
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugFarm cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@21995
    }
    // __constructor__@3837
    __constructor__(this, "debug-farm", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugFarm cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugFarm;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompDebugLobby extends hl.Class {
  var inst: domkit.CompDebugLobby;

  dynamic function __constructor__() {
    // closure : <none>@22046
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugLobby cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22047
    }
    // __constructor__@3837
    __constructor__(this, "debug-lobby", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugLobby cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugLobby;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompDebugLobbyEntry extends hl.Class {
  var inst: domkit.CompDebugLobbyEntry;

  dynamic function __constructor__() {
    // closure : <none>@22049
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugLobbyEntry@13947(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@22050
    }
    // __constructor__@3837
    __constructor__(this, "debug-lobby-entry", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugLobbyEntry@13947(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$DebugLobbyEntry;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompSpinBox extends hl.Class {
  var inst: domkit.CompSpinBox;

  dynamic function __constructor__() {
    // closure : <none>@27316
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.SpinBox@13967(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27317
    }
    // __constructor__@3837
    __constructor__(this, "spin-box", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.SpinBox@13967(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$SpinBox;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompListViewItem extends hl.Class {
  var inst: domkit.CompListViewItem;

  dynamic function __constructor__() {
    // closure : <none>@24454
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.ListViewItem@13969(parent);
    } == null) {
    } else {
      // closure : <none>@24455
    }
    // __constructor__@3837
    __constructor__(this, "list-view-item", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.ListViewItem@13969(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$ListViewItem;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompListView extends hl.Class {
  var inst: domkit.CompListView;

  dynamic function __constructor__() {
    // closure : <none>@24452
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.ListView@13968(parent);
    } == null) {
    } else {
      // closure : <none>@24453
    }
    // __constructor__@3837
    __constructor__(this, "list-view", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.ListView@13968(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$ListView;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompDebugLoot extends hl.Class {
  var inst: domkit.CompDebugLoot;

  dynamic function __constructor__() {
    // closure : <none>@22110
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugLoot cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22111
    }
    // __constructor__@3837
    __constructor__(this, "debug-loot", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugLoot cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugLoot;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompDebugPersonaCusto extends hl.Class {
  var inst: domkit.CompDebugPersonaCusto;

  dynamic function __constructor__() {
    // closure : <none>@22192
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugPersonaCusto cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22193
    }
    // __constructor__@3837
    __constructor__(this, "debug-persona-custo", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugPersonaCusto cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugPersonaCusto;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompEquipableItem extends hl.Class {
  var inst: domkit.CompEquipableItem;

  dynamic function __constructor__() {
    // closure : <none>@23076
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.EquipableItem@14921(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@23077
    }
    // __constructor__@3837
    __constructor__(this, "equipable-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.EquipableItem@14921(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompItemView.inst);
    this.classValue = ui.win.menu.$EquipableItem;
    this.parser = domkit.$CompItemView.inst.parser;
  }
}

class domkit.$CompEquipmentsWidget extends hl.Class {
  var inst: domkit.CompEquipmentsWidget;

  dynamic function __constructor__() {
    // closure : <none>@23080
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.EquipmentsWidget@14018(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@23081
    }
    // __constructor__@3837
    __constructor__(this, "equipments-widget", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.EquipmentsWidget@14018(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$EquipmentsWidget;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompLoadoutStorage extends hl.Class {
  var inst: domkit.CompLoadoutStorage;

  dynamic function __constructor__() {
    // closure : <none>@24467
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.LoadoutStorage@14019(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@24468
    }
    // __constructor__@3837
    __constructor__(this, "loadout-storage", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.LoadoutStorage@14019(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompStorage.inst);
    this.classValue = ui.win.menu.$LoadoutStorage;
    this.parser = domkit.$CompStorage.inst.parser;
  }
}

class domkit.$CompNpcSceneViewer extends hl.Class {
  var inst: domkit.CompNpcSceneViewer;

  dynamic function __constructor__() {
    // closure : <none>@25169
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.NpcSceneViewer@14017(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25170
    }
    // __constructor__@3837
    __constructor__(this, "npc-scene-viewer", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.NpcSceneViewer@14017(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$NpcSceneViewer;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompSelectCusto extends hl.Class {
  var inst: domkit.CompSelectCusto;

  dynamic function __constructor__() {
    // closure : <none>@26760
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectCusto cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26761
    }
    // __constructor__@3837
    __constructor__(this, "select-custo", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectCusto cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.menu.$SelectCusto;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompPersonaModelView extends hl.Class {
  var inst: domkit.CompPersonaModelView;

  dynamic function __constructor__() {
    // closure : <none>@25803
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PersonaModelView@14014(parent);
    } == null) {
    } else {
      // closure : <none>@25804
    }
    // __constructor__@3837
    __constructor__(this, "persona-model-view", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PersonaModelView@14014(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$PersonaModelView;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompDebugPlanetSpaceBases extends hl.Class {
  var inst: domkit.CompDebugPlanetSpaceBases;

  dynamic function __constructor__() {
    // closure : <none>@22228
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugPlanetSpaceBases@14025(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22229
    }
    // __constructor__@3837
    __constructor__(this, "debug-planet-space-bases", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugPlanetSpaceBases@14025(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$DebugPlanetSpaceBases;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompDebugPlanetResources extends hl.Class {
  var inst: domkit.CompDebugPlanetResources;

  dynamic function __constructor__() {
    // closure : <none>@22219
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugPlanetResources@14026(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22220
    }
    // __constructor__@3837
    __constructor__(this, "debug-planet-resources", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugPlanetResources@14026(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$DebugPlanetResources;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompDebugResourceItem extends hl.Class {
  var inst: domkit.CompDebugResourceItem;

  dynamic function __constructor__() {
    // closure : <none>@22231
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugResourceItem@14052(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@22232
    }
    // __constructor__@3837
    __constructor__(this, "debug-resource-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugResourceItem@14052(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$DebugResourceItem;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompDebugSpaceBaseContent extends hl.Class {
  var inst: domkit.CompDebugSpaceBaseContent;

  dynamic function __constructor__() {
    // closure : <none>@22269
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugSpaceBaseContent@14060(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22270
    }
    // __constructor__@3837
    __constructor__(this, "debug-space-base-content", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugSpaceBaseContent@14060(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$DebugSpaceBaseContent;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompDebugSpaceBaseItem extends hl.Class {
  var inst: domkit.CompDebugSpaceBaseItem;

  dynamic function __constructor__() {
    // closure : <none>@22271
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugSpaceBaseItem@14064(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22272
    }
    // __constructor__@3837
    __constructor__(this, "debug-space-base-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugSpaceBaseItem@14064(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$DebugSpaceBaseItem;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompDebugShip extends hl.Class {
  var inst: domkit.CompDebugShip;

  dynamic function __constructor__() {
    // closure : <none>@22238
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugShip cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22239
    }
    // __constructor__@3837
    __constructor__(this, "debug-ship", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugShip cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugShip;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompSoundParam extends hl.Class {
  var inst: domkit.CompSoundParam;

  dynamic function __constructor__() {
    // closure : <none>@27238
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.SoundParam@14092(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27239
    }
    // __constructor__@3837
    __constructor__(this, "sound-param", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.SoundParam@14092(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.debug.$SoundParam;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompDebugSoundPlayer extends hl.Class {
  var inst: domkit.CompDebugSoundPlayer;

  dynamic function __constructor__() {
    // closure : <none>@22252
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugSoundPlayer cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22253
    }
    // __constructor__@3837
    __constructor__(this, "debug-sound-player", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugSoundPlayer cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugSoundPlayer;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompDebugZone extends hl.Class {
  var inst: domkit.CompDebugZone;

  dynamic function __constructor__() {
    // closure : <none>@22352
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugZone@14240(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@22353
    }
    // __constructor__@3837
    __constructor__(this, "debug-zone", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugZone@14240(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$DebugZone;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompDemoEnd extends hl.Class {
  var inst: domkit.CompDemoEnd;

  dynamic function __constructor__() {
    // closure : <none>@22407
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDemoEnd cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22408
    }
    // __constructor__@3837
    __constructor__(this, "demo-end", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDemoEnd cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.menu.$DemoEnd;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompDetailedGalaxyBodyHud extends hl.Class {
  var inst: domkit.CompDetailedGalaxyBodyHud;

  dynamic function __constructor__() {
    // closure : <none>@22617
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.DetailedGalaxyBodyHud@14285(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22618
    }
    // __constructor__@3837
    __constructor__(this, "detailed-galaxy-body-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.DetailedGalaxyBodyHud@14285(args.array(0), parent);
    }.<none>, domkit.$CompGalaxyBodyHud.inst);
    this.classValue = ui.win.menu.galaxy.$DetailedGalaxyBodyHud;
    this.parser = domkit.$CompGalaxyBodyHud.inst.parser;
  }
}

class domkit.$CompSystemHud extends hl.Class {
  var inst: domkit.CompSystemHud;

  dynamic function __constructor__() {
    // closure : <none>@27399
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.SystemHud@14391(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27400
    }
    // __constructor__@3837
    __constructor__(this, "system-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.SystemHud@14391(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompSpaceObjectHud.inst);
    this.classValue = ui.comp.hud.$SystemHud;
    this.parser = domkit.$CompSpaceObjectHud.inst.parser;
  }
}

class domkit.$CompFtlTip extends hl.Class {
  var inst: domkit.CompFtlTip;

  dynamic function __constructor__() {
    // closure : <none>@23681
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.FtlTip@14393(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@23682
    }
    // __constructor__@3837
    __constructor__(this, "ftl-tip", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.FtlTip@14393(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompTipContent.inst);
    this.classValue = ui.comp.tip.$FtlTip;
    this.parser = domkit.$CompTipContent.inst.parser;
  }
}

class domkit.$CompItemSlot extends hl.Class {
  var inst: domkit.CompItemSlot;

  dynamic function __constructor__() {
    // closure : <none>@24380
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemSlot@14475(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24381
    }
    // __constructor__@3837
    __constructor__(this, "item-slot", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemSlot@14475(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$ItemSlot;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompDroneSlot extends hl.Class {
  var inst: domkit.CompDroneSlot;

  dynamic function __constructor__() {
    // closure : <none>@22695
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.b.DroneSlot@14474(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    } == null) {
    } else {
      // closure : <none>@22696
    }
    // __constructor__@3837
    __constructor__(this, "drone-slot", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.b.DroneSlot@14474(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.b.$DroneSlot;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompScaleGrid extends hl.Class {
  var inst: domkit.CompScaleGrid;

  dynamic function __constructor__() {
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

class domkit.$CompEditBeacon extends hl.Class {
  var inst: domkit.CompEditBeacon;

  dynamic function __constructor__() {
    // closure : <none>@22793
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompEditBeacon cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22794
    }
    // __constructor__@3837
    __constructor__(this, "edit-beacon", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompEditBeacon cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ent.ux.$EditBeacon;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompEditorItemView extends hl.Class {
  var inst: domkit.CompEditorItemView;

  dynamic function __constructor__() {
    // closure : <none>@22809
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.EditorItemView@14682(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22810
    }
    // __constructor__@3837
    __constructor__(this, "editor-item-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.EditorItemView@14682(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.editor.comp.$EditorItemView;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompEncyclopediaFilteredView extends hl.Class {
  var inst: domkit.CompEncyclopediaFilteredView;

  dynamic function __constructor__() {
    // closure : <none>@22868
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.EncyclopediaFilteredView@14719(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@22869
    }
    // __constructor__@3837
    __constructor__(this, "encyclopedia-filtered-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.EncyclopediaFilteredView@14719(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompItemFilteredView.inst);
    this.classValue = ui.win.menu.$EncyclopediaFilteredView;
    this.parser = domkit.$CompItemFilteredView.inst.parser;
  }
}

class domkit.$CompItemInfo extends hl.Class {
  var inst: domkit.CompItemInfo;

  dynamic function __constructor__() {
    // closure : <none>@24352
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemInfo@14718(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24353
    }
    // __constructor__@3837
    __constructor__(this, "item-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemInfo@14718(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$ItemInfo;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompEncyclopediaItemView extends hl.Class {
  var inst: domkit.CompEncyclopediaItemView;

  dynamic function __constructor__() {
    // closure : <none>@22994
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.EncyclopediaItemView@14717(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@22995
    }
    // __constructor__@3837
    __constructor__(this, "encyclopedia-item-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.EncyclopediaItemView@14717(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$EncyclopediaItemView;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompEnemyHud extends hl.Class {
  var inst: domkit.CompEnemyHud;

  dynamic function __constructor__() {
    // closure : <none>@23074
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.EnemyHud@14914(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@23075
    }
    // __constructor__@3837
    __constructor__(this, "enemy-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.EnemyHud@14914(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompSpaceObjectHud.inst);
    this.classValue = ui.comp.hud.$EnemyHud;
    this.parser = domkit.$CompSpaceObjectHud.inst.parser;
  }
}

class domkit.$CompProductionStorage extends hl.Class {
  var inst: domkit.CompProductionStorage;

  dynamic function __constructor__() {
    // closure : <none>@26085
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.ProductionStorage@14947(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@26086
    }
    // __constructor__@3837
    __constructor__(this, "production-storage", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.ProductionStorage@14947(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompStorage.inst);
    this.classValue = ui.win.b.$ProductionStorage;
    this.parser = domkit.$CompStorage.inst.parser;
  }
}

class domkit.$CompProgressTime extends hl.Class {
  var inst: domkit.CompProgressTime;

  dynamic function __constructor__() {
    // closure : <none>@26124
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ProgressTime@14946(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26125
    }
    // __constructor__@3837
    __constructor__(this, "progress-time", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ProgressTime@14946(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$ProgressTime;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompProductionBuildingView extends hl.Class {
  var inst: domkit.CompProductionBuildingView;

  dynamic function __constructor__() {
    // closure : <none>@23114
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompProductionBuildingView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@23115
    }
    // __constructor__@3837
    __constructor__(this, "production-building-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompProductionBuildingView cannot be constructed")
    }.<none>, domkit.$CompBuildingWindow.inst);
    this.classValue = ui.win.b.$ProductionBuildingView;
    this.parser = domkit.$CompBuildingWindow.inst.parser;
  }
}

class domkit.$CompExtractorView extends hl.Class {
  var inst: domkit.CompExtractorView;

  dynamic function __constructor__() {
    // closure : <none>@23184
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompExtractorView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@23185
    }
    // __constructor__@3837
    __constructor__(this, "extractor-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompExtractorView cannot be constructed")
    }.<none>, domkit.$CompProductionBuildingView.inst);
    this.classValue = ui.win.b.$ExtractorView;
    this.parser = domkit.$CompProductionBuildingView.inst.parser;
  }
}

class domkit.$CompFTOilCisternView extends hl.Class {
  var inst: domkit.CompFTOilCisternView;

  dynamic function __constructor__() {
    // closure : <none>@23224
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFTOilCisternView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@23225
    }
    // __constructor__@3837
    __constructor__(this, "f-t-oil-cistern-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFTOilCisternView cannot be constructed")
    }.<none>, domkit.$CompBuildingWindow.inst);
    this.classValue = ui.win.b.$FTOilCisternView;
    this.parser = domkit.$CompBuildingWindow.inst.parser;
  }
}

class domkit.$CompFactoryView extends hl.Class {
  var inst: domkit.CompFactoryView;

  dynamic function __constructor__() {
    // closure : <none>@23254
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFactoryView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@23255
    }
    // __constructor__@3837
    __constructor__(this, "factory-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFactoryView cannot be constructed")
    }.<none>, domkit.$CompProductionBuildingView.inst);
    this.classValue = ui.win.b.$FactoryView;
    this.parser = domkit.$CompProductionBuildingView.inst.parser;
  }
}

class domkit.$CompSelectCraft extends hl.Class {
  var inst: domkit.CompSelectCraft;

  dynamic function __constructor__() {
    // closure : <none>@26754
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectCraft cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26755
    }
    // __constructor__@3837
    __constructor__(this, "select-craft", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectCraft cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.comp.b.$SelectCraft;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompFarmView extends hl.Class {
  var inst: domkit.CompFarmView;

  dynamic function __constructor__() {
    // closure : <none>@23260
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFarmView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@23261
    }
    // __constructor__@3837
    __constructor__(this, "farm-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFarmView cannot be constructed")
    }.<none>, domkit.$CompBuildingWindow.inst);
    this.classValue = ui.win.b.$FarmView;
    this.parser = domkit.$CompBuildingWindow.inst.parser;
  }
}

class domkit.$CompFarmConfig extends hl.Class {
  var inst: domkit.CompFarmConfig;

  dynamic function __constructor__() {
    // closure : <none>@23275
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFarmConfig cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@23276
    }
    // __constructor__@3837
    __constructor__(this, "farm-config", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFarmConfig cannot be constructed")
    }.<none>, domkit.$CompFarmView.inst);
    this.classValue = ui.win.b.$FarmConfig;
    this.parser = domkit.$CompFarmView.inst.parser;
  }
}

class domkit.$CompSupplementsStorage extends hl.Class {
  var inst: domkit.CompSupplementsStorage;

  dynamic function __constructor__() {
    // closure : <none>@27397
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.SupplementsStorage@15020(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@27398
    }
    // __constructor__@3837
    __constructor__(this, "supplements-storage", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.SupplementsStorage@15020(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompStorage.inst);
    this.classValue = ui.win.b.$SupplementsStorage;
    this.parser = domkit.$CompStorage.inst.parser;
  }
}

class domkit.$CompFlightRadarEntry extends hl.Class {
  var inst: domkit.CompFlightRadarEntry;

  dynamic function __constructor__() {
    // closure : <none>@23337
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.FlightRadarEntry@15047(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@23338
    }
    // __constructor__@3837
    __constructor__(this, "flight-radar-entry", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.FlightRadarEntry@15047(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$FlightRadarEntry;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompFlightRadar extends hl.Class {
  var inst: domkit.CompFlightRadar;

  dynamic function __constructor__() {
    // closure : <none>@23313
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFlightRadar cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@23314
    }
    // __constructor__@3837
    __constructor__(this, "flight-radar", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFlightRadar cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.ship.$FlightRadar;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompFlightRadarUnitHud extends hl.Class {
  var inst: domkit.CompFlightRadarUnitHud;

  dynamic function __constructor__() {
    // closure : <none>@23340
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.FlightRadarUnitHud@15051(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@23341
    }
    // __constructor__@3837
    __constructor__(this, "flight-radar-unit-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.FlightRadarUnitHud@15051(args.array(0), parent);
    }.<none>, domkit.$CompSpaceObjectHud.inst);
    this.classValue = ui.win.ship.$FlightRadarUnitHud;
    this.parser = domkit.$CompSpaceObjectHud.inst.parser;
  }
}

class domkit.$CompFlightRadarGroupHud extends hl.Class {
  var inst: domkit.CompFlightRadarGroupHud;

  dynamic function __constructor__() {
    // closure : <none>@23342
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.FlightRadarGroupHud@15052(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@23343
    }
    // __constructor__@3837
    __constructor__(this, "flight-radar-group-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.FlightRadarGroupHud@15052(args.array(0), parent);
    }.<none>, domkit.$CompFlightRadarUnitHud.inst);
    this.classValue = ui.win.ship.$FlightRadarGroupHud;
    this.parser = domkit.$CompFlightRadarUnitHud.inst.parser;
  }
}

class domkit.$CompFlightRadarArrowInfo extends hl.Class {
  var inst: domkit.CompFlightRadarArrowInfo;

  dynamic function __constructor__() {
    // closure : <none>@23318
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.FlightRadarArrowInfo@15063(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@23319
    }
    // __constructor__@3837
    __constructor__(this, "flight-radar-arrow-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.FlightRadarArrowInfo@15063(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.ship.$FlightRadarArrowInfo;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompFloatingLifeBar extends hl.Class {
  var inst: domkit.CompFloatingLifeBar;

  dynamic function __constructor__() {
    // closure : <none>@23482
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.input.FloatingLifeBar@15132(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@23483
    }
    // __constructor__@3837
    __constructor__(this, "floating-life-bar", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.input.FloatingLifeBar@15132(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.input.$FloatingLifeBar;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompFluidView extends hl.Class {
  var inst: domkit.CompFluidView;

  dynamic function __constructor__() {
    // closure : <none>@23495
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FluidView@15331(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@23496
    }
    // __constructor__@3837
    __constructor__(this, "fluid-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FluidView@15331(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompItemView.inst);
    this.classValue = ui.comp.$FluidView;
    this.parser = domkit.$CompItemView.inst.parser;
  }
}

class domkit.$CompModuleList extends hl.Class {
  var inst: domkit.CompModuleList;

  dynamic function __constructor__() {
    // closure : <none>@25022
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ModuleList@15426(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25023
    }
    // __constructor__@3837
    __constructor__(this, "module-list", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ModuleList@15426(args.array(0), parent);
    }.<none>, domkit.$CompItemFilteredView.inst);
    this.classValue = ui.win.menu.$ModuleList;
    this.parser = domkit.$CompItemFilteredView.inst.parser;
  }
}

class domkit.$CompShipModelView extends hl.Class {
  var inst: domkit.CompShipModelView;

  dynamic function __constructor__() {
    // closure : <none>@26838
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ShipModelView@15424(parent);
    } == null) {
    } else {
      // closure : <none>@26839
    }
    // __constructor__@3837
    __constructor__(this, "ship-model-view", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ShipModelView@15424(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$ShipModelView;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompTrailOptions extends hl.Class {
  var inst: domkit.CompTrailOptions;

  dynamic function __constructor__() {
    // closure : <none>@27471
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.TrailOptions@15425(parent);
    } == null) {
    } else {
      // closure : <none>@27472
    }
    // __constructor__@3837
    __constructor__(this, "trail-options", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.TrailOptions@15425(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$TrailOptions;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompPlayerHud extends hl.Class {
  var inst: domkit.CompPlayerHud;

  dynamic function __constructor__() {
    // closure : <none>@25797
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.PlayerHud@15433(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@25798
    }
    // __constructor__@3837
    __constructor__(this, "player-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.PlayerHud@15433(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompSpaceObjectHud.inst);
    this.classValue = ui.comp.hud.$PlayerHud;
    this.parser = domkit.$CompSpaceObjectHud.inst.parser;
  }
}

class domkit.$CompFtoilTip extends hl.Class {
  var inst: domkit.CompFtoilTip;

  dynamic function __constructor__() {
    // closure : <none>@23686
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.FTOilTip@15473(parent);
    } == null) {
    } else {
      // closure : <none>@23687
    }
    // __constructor__@3837
    __constructor__(this, "ftoil-tip", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.FTOilTip@15473(parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.comp.tip.$FTOilTip;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

class domkit.$CompPlayerGalaxyBodyHud extends hl.Class {
  var inst: domkit.CompPlayerGalaxyBodyHud;

  dynamic function __constructor__() {
    // closure : <none>@25890
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.PlayerGalaxyBodyHud@15526(parent);
    } == null) {
    } else {
      // closure : <none>@25891
    }
    // __constructor__@3837
    __constructor__(this, "player-galaxy-body-hud", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.PlayerGalaxyBodyHud@15526(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$PlayerGalaxyBodyHud;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompGalaxyBackground extends hl.Class {
  var inst: domkit.CompGalaxyBackground;

  dynamic function __constructor__() {
    // closure : <none>@23839
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.GalaxyBackground@15536(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@23840
    }
    // __constructor__@3837
    __constructor__(this, "galaxy-background", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.GalaxyBackground@15536(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.menu.galaxy.$GalaxyBackground;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompSectorHud extends hl.Class {
  var inst: domkit.CompSectorHud;

  dynamic function __constructor__() {
    // closure : <none>@26744
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.SectorHud@15591(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@26745
    }
    // __constructor__@3837
    __constructor__(this, "sector-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.SectorHud@15591(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$SectorHud;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompGalaxyBodyDetail extends hl.Class {
  var inst: domkit.CompGalaxyBodyDetail;

  dynamic function __constructor__() {
    // closure : <none>@24135
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.GalaxyBodyDetail@15603(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@24136
    }
    // __constructor__@3837
    __constructor__(this, "galaxy-body-detail", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.GalaxyBodyDetail@15603(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$GalaxyBodyDetail;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompSimpleGalaxyBodyHud extends hl.Class {
  var inst: domkit.CompSimpleGalaxyBodyHud;

  dynamic function __constructor__() {
    // closure : <none>@26989
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.SimpleGalaxyBodyHud@15800(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26990
    }
    // __constructor__@3837
    __constructor__(this, "simple-galaxy-body-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.SimpleGalaxyBodyHud@15800(args.array(0), parent);
    }.<none>, domkit.$CompGalaxyBodyHud.inst);
    this.classValue = ui.win.menu.galaxy.$SimpleGalaxyBodyHud;
    this.parser = domkit.$CompGalaxyBodyHud.inst.parser;
  }
}

class domkit.$CompGeneratorView extends hl.Class {
  var inst: domkit.CompGeneratorView;

  dynamic function __constructor__() {
    // closure : <none>@24227
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGeneratorView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24228
    }
    // __constructor__@3837
    __constructor__(this, "generator-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGeneratorView cannot be constructed")
    }.<none>, domkit.$CompProductionBuildingView.inst);
    this.classValue = ui.win.b.$GeneratorView;
    this.parser = domkit.$CompProductionBuildingView.inst.parser;
  }
}

class domkit.$CompGeneric extends hl.Class {
  var inst: domkit.CompGeneric;

  dynamic function __constructor__() {
    // closure : <none>@24233
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGeneric cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24234
    }
    // __constructor__@3837
    __constructor__(this, "generic", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGeneric cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$Generic;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompGraph extends hl.Class {
  var inst: domkit.CompGraph;

  dynamic function __constructor__() {
    // closure : <none>@24246
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Graph@15865(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24247
    }
    // __constructor__@3837
    __constructor__(this, "graph", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Graph@15865(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$Graph;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@24248
    if ((o: ui.comp.Graph, v: Float) -> {
      o.width = v;
    } == null) {
    } else {
      // closure : <none>@24249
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
    // closure : <none>@24250
    if ((o: ui.comp.Graph, v: Float) -> {
      o.height = v;
    } == null) {
    } else {
      // closure : <none>@24249
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@24251
    if ((o: ui.comp.Graph, v: Int) -> {
      o.graphPadding = v;
    } == null) {
    } else {
      // closure : <none>@24252
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
  }
}

class domkit.$CompHealthGauge extends hl.Class {
  var inst: domkit.CompHealthGauge;

  dynamic function __constructor__() {
    // closure : <none>@24265
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.persona.HealthGauge@15905(parent);
    } == null) {
    } else {
      // closure : <none>@24266
    }
    // __constructor__@3837
    __constructor__(this, "health-gauge", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.persona.HealthGauge@15905(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.persona.$HealthGauge;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompHealthTip extends hl.Class {
  var inst: domkit.CompHealthTip;

  dynamic function __constructor__() {
    // closure : <none>@24270
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.HealthTip@15910(parent);
    } == null) {
    } else {
      // closure : <none>@24271
    }
    // __constructor__@3837
    __constructor__(this, "health-tip", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.HealthTip@15910(parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.comp.tip.$HealthTip;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

class domkit.$CompHullTip extends hl.Class {
  var inst: domkit.CompHullTip;

  dynamic function __constructor__() {
    // closure : <none>@24285
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.HullTip@15942(parent);
    } == null) {
    } else {
      // closure : <none>@24286
    }
    // __constructor__@3837
    __constructor__(this, "hull-tip", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.HullTip@15942(parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.comp.tip.$HullTip;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

class domkit.$CompInput extends hl.Class {
  var inst: domkit.CompInput;

  dynamic function __constructor__() {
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

class domkit.$CompItemDetail extends hl.Class {
  var inst: domkit.CompItemDetail;

  dynamic function __constructor__() {
    // closure : <none>@24345
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ItemDetail@16034(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@24346
    }
    // __constructor__@3837
    __constructor__(this, "item-detail", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ItemDetail@16034(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$ItemDetail;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompItemPopup extends hl.Class {
  var inst: domkit.CompItemPopup;

  dynamic function __constructor__() {
    // closure : <none>@24357
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemPopup@16067(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24358
    }
    // __constructor__@3837
    __constructor__(this, "item-popup", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemPopup@16067(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$ItemPopup;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompItemStudy extends hl.Class {
  var inst: domkit.CompItemStudy;

  dynamic function __constructor__() {
    // closure : <none>@24385
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ItemStudy@16101(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@24386
    }
    // __constructor__@3837
    __constructor__(this, "item-study", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ItemStudy@16101(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$ItemStudy;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompItemTypes extends hl.Class {
  var inst: domkit.CompItemTypes;

  dynamic function __constructor__() {
    // closure : <none>@24391
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemTypes@16111(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24392
    }
    // __constructor__@3837
    __constructor__(this, "item-types", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemTypes@16111(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.comp.$ItemTypes;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompKeybindComp extends hl.Class {
  var inst: domkit.CompKeybindComp;

  dynamic function __constructor__() {
    // closure : <none>@24404
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.KeybindComp@16122(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24405
    }
    // __constructor__@3837
    __constructor__(this, "keybind-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.KeybindComp@16122(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$KeybindComp;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompKeybindListView extends hl.Class {
  var inst: domkit.CompKeybindListView;

  dynamic function __constructor__() {
    // closure : <none>@24418
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.KeybindListView@16131(parent);
    } == null) {
    } else {
      // closure : <none>@24419
    }
    // __constructor__@3837
    __constructor__(this, "keybind-list-view", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.KeybindListView@16131(parent);
    }.<none>, domkit.$CompFilteredView.inst);
    this.classValue = ui.win.menu.$KeybindListView;
    this.parser = domkit.$CompFilteredView.inst.parser;
  }
}

class domkit.$CompNotification extends hl.Class {
  var inst: domkit.CompNotification;

  dynamic function __constructor__() {
    // closure : <none>@24429
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompNotification cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24430
    }
    // __constructor__@3837
    __constructor__(this, "notification", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompNotification cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$Notification;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompUnlockedRecipes extends hl.Class {
  var inst: domkit.CompUnlockedRecipes;

  dynamic function __constructor__() {
    // closure : <none>@27493
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompUnlockedRecipes cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27494
    }
    // __constructor__@3837
    __constructor__(this, "unlocked-recipes", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompUnlockedRecipes cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$UnlockedRecipes;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompLevelUpNotification extends hl.Class {
  var inst: domkit.CompLevelUpNotification;

  dynamic function __constructor__() {
    // closure : <none>@24440
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompLevelUpNotification cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24441
    }
    // __constructor__@3837
    __constructor__(this, "level-up-notification", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompLevelUpNotification cannot be constructed")
    }.<none>, domkit.$CompNotification.inst);
    this.classValue = ui.win.$LevelUpNotification;
    this.parser = domkit.$CompNotification.inst.parser;
  }
}

class domkit.$CompToast extends hl.Class {
  var inst: domkit.CompToast;

  dynamic function __constructor__() {
    // closure : <none>@27424
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.Toast@16174(args.array(0), args.array(1), args.array(2), args.array(3), args.array(4), args.array(5), args.array(6), args.array(7), parent);
    } == null) {
    } else {
      // closure : <none>@27425
    }
    // __constructor__@3837
    __constructor__(this, "toast", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.Toast@16174(args.array(0), args.array(1), args.array(2), args.array(3), args.array(4), args.array(5), args.array(6), args.array(7), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$Toast;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompLocateResource extends hl.Class {
  var inst: domkit.CompLocateResource;

  dynamic function __constructor__() {
    // closure : <none>@24487
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompLocateResource cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24488
    }
    // __constructor__@3837
    __constructor__(this, "locate-resource", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompLocateResource cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.elt.$LocateResource;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompLootDetails extends hl.Class {
  var inst: domkit.CompLootDetails;

  dynamic function __constructor__() {
    // closure : <none>@24497
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.LootDetails@16237(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24498
    }
    // __constructor__@3837
    __constructor__(this, "loot-details", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.LootDetails@16237(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$LootDetails;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompMenuButton extends hl.Class {
  var inst: domkit.CompMenuButton;

  dynamic function __constructor__() {
    // closure : <none>@25010
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.MenuButton@16288(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@25011
    }
    // __constructor__@3837
    __constructor__(this, "menu-button", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.MenuButton@16288(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.menu.$MenuButton;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompMenuOption extends hl.Class {
  var inst: domkit.CompMenuOption;

  dynamic function __constructor__() {
    // closure : <none>@25013
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.MenuOption@16291(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@25014
    }
    // __constructor__@3837
    __constructor__(this, "menu-option", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.MenuOption@16291(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.menu.$MenuOption;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

class domkit.$CompMarketplace extends hl.Class {
  var inst: domkit.CompMarketplace;

  dynamic function __constructor__() {
    // closure : <none>@24636
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompMarketplace cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24637
    }
    // __constructor__@3837
    __constructor__(this, "marketplace", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompMarketplace cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.elt.$Marketplace;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompMask extends hl.Class {
  var inst: domkit.CompMask;

  dynamic function __constructor__() {
    // closure : <none>@24649
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // create@24638
      return create(parent);
    } == null) {
    } else {
      // closure : <none>@24650
    }
    // __constructor__@3837
    __constructor__(this, "mask", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // create@24638
      return create(parent);
    }.<none>, domkit.$CompObject.inst);
    this.classValue = h2d.domkit.$MaskComp;
    this.parser = domkit.$CompObject.inst.parser;
    // closure : parseInt@8585
    // closure : <none>@24651
    if ((o: h2d.Mask, v: Int) -> {
      o.width = v;
    } == null) {
    } else {
      // closure : <none>@24652
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@24653
    if ((o: h2d.Mask, v: Int) -> {
      o.height = v;
    } == null) {
    } else {
      // closure : <none>@24652
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
  }
}

class domkit.$CompModuleSlot extends hl.Class {
  var inst: domkit.CompModuleSlot;

  dynamic function __constructor__() {
    // closure : <none>@25027
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.ModuleSlot@16710(parent);
    } == null) {
    } else {
      // closure : <none>@25028
    }
    // __constructor__@3837
    __constructor__(this, "module-slot", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.ModuleSlot@16710(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.editor.comp.$ModuleSlot;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompRadarBlip extends hl.Class {
  var inst: domkit.CompRadarBlip;

  dynamic function __constructor__() {
    // closure : <none>@26151
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.RadarBlip@17964(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@26152
    }
    // __constructor__@3837
    __constructor__(this, "radar-blip", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.RadarBlip@17964(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$RadarBlip;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompRadarArrow extends hl.Class {
  var inst: domkit.CompRadarArrow;

  dynamic function __constructor__() {
    // closure : <none>@26149
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.RadarArrow@17957(parent);
    } == null) {
    } else {
      // closure : <none>@26150
    }
    // __constructor__@3837
    __constructor__(this, "radar-arrow", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.RadarArrow@17957(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$RadarArrow;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompRadarIcon extends hl.Class {
  var inst: domkit.CompRadarIcon;

  dynamic function __constructor__() {
    // closure : <none>@26187
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.RadarIcon@17973(parent);
    } == null) {
    } else {
      // closure : <none>@26188
    }
    // __constructor__@3837
    __constructor__(this, "radar-icon", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.RadarIcon@17973(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$RadarIcon;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompRadarCursor extends hl.Class {
  var inst: domkit.CompRadarCursor;

  dynamic function __constructor__() {
    // closure : <none>@26153
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.RadarCursor@17971(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    } == null) {
    } else {
      // closure : <none>@26154
    }
    // __constructor__@3837
    __constructor__(this, "radar-cursor", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.RadarCursor@17971(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$RadarCursor;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompResourceRadar extends hl.Class {
  var inst: domkit.CompResourceRadar;

  dynamic function __constructor__() {
    // closure : <none>@26284
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompResourceRadar cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26285
    }
    // __constructor__@3837
    __constructor__(this, "resource-radar", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompResourceRadar cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.ship.$ResourceRadar;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompNumpad extends hl.Class {
  var inst: domkit.CompNumpad;

  dynamic function __constructor__() {
    // closure : <none>@25211
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompNumpad cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25212
    }
    // __constructor__@3837
    __constructor__(this, "numpad", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompNumpad cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.elt.$Numpad;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompPackSlot extends hl.Class {
  var inst: domkit.CompPackSlot;

  dynamic function __constructor__() {
    // closure : <none>@25723
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PackSlot@16805(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@25724
    }
    // __constructor__@3837
    __constructor__(this, "pack-slot", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PackSlot@16805(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$PackSlot;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseInt@8585
    // closure : <none>@25725
    if ((o: ui.win.menu.PackSlot, v: Int) -> {
      o.cellSize = v;
    } == null) {
    } else {
      // closure : <none>@25726
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
    // closure : parseInt@8585
    // closure : <none>@25727
    if ((o: ui.win.menu.PackSlot, v: Int) -> {
      o.cellSpacing = v;
    } == null) {
    } else {
      // closure : <none>@25726
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
  }
}

class domkit.$CompPackDetail extends hl.Class {
  var inst: domkit.CompPackDetail;

  dynamic function __constructor__() {
    // closure : <none>@25228
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PackDetail@16804(parent);
    } == null) {
    } else {
      // closure : <none>@25229
    }
    // __constructor__@3837
    __constructor__(this, "pack-detail", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PackDetail@16804(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$PackDetail;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompPatchView extends hl.Class {
  var inst: domkit.CompPatchView;

  dynamic function __constructor__() {
    // closure : <none>@25743
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPatchView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25744
    }
    // __constructor__@3837
    __constructor__(this, "patch-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPatchView cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.elt.$PatchView;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompPathwayDestinationFilteredView extends hl.Class {
  var inst: domkit.CompPathwayDestinationFilteredView;

  dynamic function __constructor__() {
    // closure : <none>@25759
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.PathwayDestinationFilteredView@17227(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25760
    }
    // __constructor__@3837
    __constructor__(this, "pathway-destination-filtered-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.PathwayDestinationFilteredView@17227(args.array(0), parent);
    }.<none>, domkit.$CompFilteredView.inst);
    this.classValue = ui.win.$PathwayDestinationFilteredView;
    this.parser = domkit.$CompFilteredView.inst.parser;
  }
}

class domkit.$CompPathwayHolderView extends hl.Class {
  var inst: domkit.CompPathwayHolderView;

  dynamic function __constructor__() {
    // closure : <none>@25768
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPathwayHolderView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25769
    }
    // __constructor__@3837
    __constructor__(this, "pathway-holder-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPathwayHolderView cannot be constructed")
    }.<none>, domkit.$CompBuildingWindow.inst);
    this.classValue = ui.win.b.$PathwayHolderView;
    this.parser = domkit.$CompBuildingWindow.inst.parser;
  }
}

class domkit.$CompPermitUnlock extends hl.Class {
  var inst: domkit.CompPermitUnlock;

  dynamic function __constructor__() {
    // closure : <none>@25790
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PermitUnlock@17250(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25791
    }
    // __constructor__@3837
    __constructor__(this, "permit-unlock", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PermitUnlock@17250(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$PermitUnlock;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompPersonaHud extends hl.Class {
  var inst: domkit.CompPersonaHud;

  dynamic function __constructor__() {
    // closure : <none>@25799
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.PersonaHud@17302(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25800
    }
    // __constructor__@3837
    __constructor__(this, "persona-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.PersonaHud@17302(args.array(0), parent);
    }.<none>, domkit.$CompPlayerHud.inst);
    this.classValue = ui.comp.hud.$PersonaHud;
    this.parser = domkit.$CompPlayerHud.inst.parser;
  }
}

class domkit.$CompPinnedContract extends hl.Class {
  var inst: domkit.CompPinnedContract;

  dynamic function __constructor__() {
    // closure : <none>@25812
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.PinnedContract@17318(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25813
    }
    // __constructor__@3837
    __constructor__(this, "pinned-contract", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.PinnedContract@17318(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.$PinnedContract;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompTemperatureTip extends hl.Class {
  var inst: domkit.CompTemperatureTip;

  dynamic function __constructor__() {
    // closure : <none>@27415
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.TemperatureTip@17643(parent);
    } == null) {
    } else {
      // closure : <none>@27416
    }
    // __constructor__@3837
    __constructor__(this, "temperature-tip", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.TemperatureTip@17643(parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.comp.tip.$TemperatureTip;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

class domkit.$CompRadioactivityTip extends hl.Class {
  var inst: domkit.CompRadioactivityTip;

  dynamic function __constructor__() {
    // closure : <none>@26193
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.RadioactivityTip@17644(parent);
    } == null) {
    } else {
      // closure : <none>@26194
    }
    // __constructor__@3837
    __constructor__(this, "radioactivity-tip", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.tip.RadioactivityTip@17644(parent);
    }.<none>, domkit.$CompTitleTip.inst);
    this.classValue = ui.comp.tip.$RadioactivityTip;
    this.parser = domkit.$CompTitleTip.inst.parser;
  }
}

class domkit.$CompPlayerInventoryStorage extends hl.Class {
  var inst: domkit.CompPlayerInventoryStorage;

  dynamic function __constructor__() {
    // closure : <none>@25941
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerInventoryStorage@17655(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@25942
    }
    // __constructor__@3837
    __constructor__(this, "player-inventory-storage", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerInventoryStorage@17655(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompStorage.inst);
    this.classValue = ui.win.menu.$PlayerInventoryStorage;
    this.parser = domkit.$CompStorage.inst.parser;
  }
}

class domkit.$CompPlayerInventoryItemView extends hl.Class {
  var inst: domkit.CompPlayerInventoryItemView;

  dynamic function __constructor__() {
    // closure : <none>@25931
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerInventoryItemView@17654(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25932
    }
    // __constructor__@3837
    __constructor__(this, "player-inventory-item-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerInventoryItemView@17654(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$PlayerInventoryItemView;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompPlayerInventoryStorageItem extends hl.Class {
  var inst: domkit.CompPlayerInventoryStorageItem;

  dynamic function __constructor__() {
    // closure : <none>@25943
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerInventoryStorageItem@17673(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@25944
    }
    // __constructor__@3837
    __constructor__(this, "player-inventory-storage-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerInventoryStorageItem@17673(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompItemView.inst);
    this.classValue = ui.win.menu.$PlayerInventoryStorageItem;
    this.parser = domkit.$CompItemView.inst.parser;
  }
}

class domkit.$CompPlayerMissionDetails extends hl.Class {
  var inst: domkit.CompPlayerMissionDetails;

  dynamic function __constructor__() {
    // closure : <none>@25953
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerMissionDetails@17695(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@25954
    }
    // __constructor__@3837
    __constructor__(this, "player-mission-details", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerMissionDetails@17695(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$PlayerMissionDetails;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompPlayerMissionList extends hl.Class {
  var inst: domkit.CompPlayerMissionList;

  dynamic function __constructor__() {
    // closure : <none>@25959
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerMissionList@17703(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@25960
    }
    // __constructor__@3837
    __constructor__(this, "player-mission-list", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerMissionList@17703(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompDropdown.inst);
    this.classValue = ui.win.menu.$PlayerMissionList;
    this.parser = domkit.$CompDropdown.inst.parser;
  }
}

class domkit.$CompPlayerProgression extends hl.Class {
  var inst: domkit.CompPlayerProgression;

  dynamic function __constructor__() {
    // closure : <none>@25970
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerProgression@17717(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25971
    }
    // __constructor__@3837
    __constructor__(this, "player-progression", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.PlayerProgression@17717(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$PlayerProgression;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompPowerStorageInfo extends hl.Class {
  var inst: domkit.CompPowerStorageInfo;

  dynamic function __constructor__() {
    // closure : <none>@26004
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.PowerStorageInfo@17817(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26005
    }
    // __constructor__@3837
    __constructor__(this, "power-storage-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.PowerStorageInfo@17817(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.b.$PowerStorageInfo;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompPowerStorageView extends hl.Class {
  var inst: domkit.CompPowerStorageView;

  dynamic function __constructor__() {
    // closure : <none>@26010
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPowerStorageView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26011
    }
    // __constructor__@3837
    __constructor__(this, "power-storage-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPowerStorageView cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.b.$PowerStorageView;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompPowerTransmitterView extends hl.Class {
  var inst: domkit.CompPowerTransmitterView;

  dynamic function __constructor__() {
    // closure : <none>@26073
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPowerTransmitterView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26074
    }
    // __constructor__@3837
    __constructor__(this, "power-transmitter-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPowerTransmitterView cannot be constructed")
    }.<none>, domkit.$CompBuildingWindow.inst);
    this.classValue = ui.win.b.$PowerTransmitterView;
    this.parser = domkit.$CompBuildingWindow.inst.parser;
  }
}

class domkit.$CompSelectTransmitter extends hl.Class {
  var inst: domkit.CompSelectTransmitter;

  dynamic function __constructor__() {
    // closure : <none>@26818
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectTransmitter cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26819
    }
    // __constructor__@3837
    __constructor__(this, "select-transmitter", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectTransmitter cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.b.$SelectTransmitter;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompProductionItem extends hl.Class {
  var inst: domkit.CompProductionItem;

  dynamic function __constructor__() {
    // closure : <none>@26078
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.ProductionItem@17842(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    } == null) {
    } else {
      // closure : <none>@26079
    }
    // __constructor__@3837
    __constructor__(this, "production-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.ProductionItem@17842(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    }.<none>, domkit.$CompModifiableItem.inst);
    this.classValue = ui.win.b.$ProductionItem;
    this.parser = domkit.$CompModifiableItem.inst.parser;
  }
}

class domkit.$CompProgressBarElement extends hl.Class {
  var inst: domkit.CompProgressBarElement;

  dynamic function __constructor__() {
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

class domkit.$CompRecipesItem extends hl.Class {
  var inst: domkit.CompRecipesItem;

  dynamic function __constructor__() {
    // closure : <none>@26209
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.RecipesItem@18050(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@26210
    }
    // __constructor__@3837
    __constructor__(this, "recipes-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.RecipesItem@18050(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.elt.$RecipesItem;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompScienceStudyView extends hl.Class {
  var inst: domkit.CompScienceStudyView;

  dynamic function __constructor__() {
    // closure : <none>@26722
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.ScienceStudyView@18072(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@26723
    }
    // __constructor__@3837
    __constructor__(this, "science-study-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.ScienceStudyView@18072(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.elt.$ScienceStudyView;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompSelectedScienceRecipe extends hl.Class {
  var inst: domkit.CompSelectedScienceRecipe;

  dynamic function __constructor__() {
    // closure : <none>@26820
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.SelectedScienceRecipe@18071(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26821
    }
    // __constructor__@3837
    __constructor__(this, "selected-science-recipe", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.SelectedScienceRecipe@18071(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.elt.$SelectedScienceRecipe;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompScienceView extends hl.Class {
  var inst: domkit.CompScienceView;

  dynamic function __constructor__() {
    // closure : <none>@26740
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompScienceView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26741
    }
    // __constructor__@3837
    __constructor__(this, "science-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompScienceView cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.elt.$ScienceView;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompRecipesView extends hl.Class {
  var inst: domkit.CompRecipesView;

  dynamic function __constructor__() {
    // closure : <none>@26241
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.RecipesView@18069(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26242
    }
    // __constructor__@3837
    __constructor__(this, "recipes-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.RecipesView@18069(args.array(0), parent);
    }.<none>, domkit.$CompFilteredView.inst);
    this.classValue = ui.win.elt.$RecipesView;
    this.parser = domkit.$CompFilteredView.inst.parser;
  }
}

class domkit.$CompRecyclerView extends hl.Class {
  var inst: domkit.CompRecyclerView;

  dynamic function __constructor__() {
    // closure : <none>@26273
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompRecyclerView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26274
    }
    // __constructor__@3837
    __constructor__(this, "recycler-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompRecyclerView cannot be constructed")
    }.<none>, domkit.$CompProductionBuildingView.inst);
    this.classValue = ui.win.b.$RecyclerView;
    this.parser = domkit.$CompProductionBuildingView.inst.parser;
  }
}

class domkit.$CompRespawnSelector extends hl.Class {
  var inst: domkit.CompRespawnSelector;

  dynamic function __constructor__() {
    // closure : <none>@26303
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompRespawnSelector cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26304
    }
    // __constructor__@3837
    __constructor__(this, "respawn-selector", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompRespawnSelector cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$RespawnSelector;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompRespawnTimer extends hl.Class {
  var inst: domkit.CompRespawnTimer;

  dynamic function __constructor__() {
    // closure : <none>@26307
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompRespawnTimer cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26308
    }
    // __constructor__@3837
    __constructor__(this, "respawn-timer", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompRespawnTimer cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$RespawnTimer;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompRoamingHud extends hl.Class {
  var inst: domkit.CompRoamingHud;

  dynamic function __constructor__() {
    // closure : <none>@26313
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ent.RoamingHud@18181(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26314
    }
    // __constructor__@3837
    __constructor__(this, "roaming-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ent.RoamingHud@18181(args.array(0), parent);
    }.<none>, domkit.$CompSpaceObjectHud.inst);
    this.classValue = ent.$RoamingHud;
    this.parser = domkit.$CompSpaceObjectHud.inst.parser;
  }
}

class domkit.$CompRouteDestinationFilteredView extends hl.Class {
  var inst: domkit.CompRouteDestinationFilteredView;

  dynamic function __constructor__() {
    // closure : <none>@26424
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.RouteDestinationFilteredView@18189(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@26425
    }
    // __constructor__@3837
    __constructor__(this, "route-destination-filtered-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.RouteDestinationFilteredView@18189(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompFilteredView.inst);
    this.classValue = ui.win.b.$RouteDestinationFilteredView;
    this.parser = domkit.$CompFilteredView.inst.parser;
  }
}

class domkit.$CompSelectDeployBuilding extends hl.Class {
  var inst: domkit.CompSelectDeployBuilding;

  dynamic function __constructor__() {
    // closure : <none>@26778
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectDeployBuilding cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26779
    }
    // __constructor__@3837
    __constructor__(this, "select-deploy-building", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectDeployBuilding cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.b.$SelectDeployBuilding;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompSelectDeployTip extends hl.Class {
  var inst: domkit.CompSelectDeployTip;

  dynamic function __constructor__() {
    // closure : <none>@26780
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.SelectDeployTip@18789(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26781
    }
    // __constructor__@3837
    __constructor__(this, "select-deploy-tip", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.SelectDeployTip@18789(args.array(0), parent);
    }.<none>, domkit.$CompItemTip.inst);
    this.classValue = ui.win.b.$SelectDeployTip;
    this.parser = domkit.$CompItemTip.inst.parser;
  }
}

class domkit.$CompSelectPathwayHolderDialog extends hl.Class {
  var inst: domkit.CompSelectPathwayHolderDialog;

  dynamic function __constructor__() {
    // closure : <none>@26795
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectPathwayHolderDialog cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26796
    }
    // __constructor__@3837
    __constructor__(this, "select-pathway-holder-dialog", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectPathwayHolderDialog cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$SelectPathwayHolderDialog;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompSelectSpaceRouteDestinationDialog extends hl.Class {
  var inst: domkit.CompSelectSpaceRouteDestinationDialog;

  dynamic function __constructor__() {
    // closure : <none>@26805
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectSpaceRouteDestinationDialog cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26806
    }
    // __constructor__@3837
    __constructor__(this, "select-space-route-destination-dialog", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectSpaceRouteDestinationDialog cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.b.$SelectSpaceRouteDestinationDialog;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompTransmitterList extends hl.Class {
  var inst: domkit.CompTransmitterList;

  dynamic function __constructor__() {
    // closure : <none>@27487
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.TransmitterList@18841(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27488
    }
    // __constructor__@3837
    __constructor__(this, "transmitter-list", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.TransmitterList@18841(args.array(0), parent);
    }.<none>, domkit.$CompFilteredView.inst);
    this.classValue = ui.win.b.$TransmitterList;
    this.parser = domkit.$CompFilteredView.inst.parser;
  }
}

class domkit.$CompShipEditorStartupPopup extends hl.Class {
  var inst: domkit.CompShipEditorStartupPopup;

  dynamic function __constructor__() {
    // closure : <none>@26832
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompShipEditorStartupPopup cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26833
    }
    // __constructor__@3837
    __constructor__(this, "ship-editor-startup-popup", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompShipEditorStartupPopup cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.editor.$ShipEditorStartupPopup;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompShopCategories extends hl.Class {
  var inst: domkit.CompShopCategories;

  dynamic function __constructor__() {
    // closure : <none>@26870
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ShopCategories@18923(parent);
    } == null) {
    } else {
      // closure : <none>@26871
    }
    // __constructor__@3837
    __constructor__(this, "shop-categories", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ShopCategories@18923(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$ShopCategories;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompShopCredits extends hl.Class {
  var inst: domkit.CompShopCredits;

  dynamic function __constructor__() {
    // closure : <none>@26876
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompShopCredits cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26877
    }
    // __constructor__@3837
    __constructor__(this, "shop-credits", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompShopCredits cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$ShopCredits;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

class domkit.$CompShopTabs extends hl.Class {
  var inst: domkit.CompShopTabs;

  dynamic function __constructor__() {
    // closure : <none>@26889
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ShopTabs@18939(parent);
    } == null) {
    } else {
      // closure : <none>@26890
    }
    // __constructor__@3837
    __constructor__(this, "shop-tabs", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ShopTabs@18939(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$ShopTabs;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompWarehouseView extends hl.Class {
  var inst: domkit.CompWarehouseView;

  dynamic function __constructor__() {
    // closure : <none>@26906
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompWarehouseView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26907
    }
    // __constructor__@3837
    __constructor__(this, "warehouse-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompWarehouseView cannot be constructed")
    }.<none>, domkit.$CompBuildingWindow.inst);
    this.classValue = ui.win.b.$WarehouseView;
    this.parser = domkit.$CompBuildingWindow.inst.parser;
  }
}

class domkit.$CompWarehouseStorage extends hl.Class {
  var inst: domkit.CompWarehouseStorage;

  dynamic function __constructor__() {
    // closure : <none>@27597
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.WarehouseStorage@18957(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27598
    }
    // __constructor__@3837
    __constructor__(this, "warehouse-storage", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.WarehouseStorage@18957(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompStorage.inst);
    this.classValue = ui.win.b.$WarehouseStorage;
    this.parser = domkit.$CompStorage.inst.parser;
  }
}

class domkit.$CompSpaceRouteListItem extends hl.Class {
  var inst: domkit.CompSpaceRouteListItem;

  dynamic function __constructor__() {
    // closure : <none>@27305
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.SpaceRouteListItem@19378(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27306
    }
    // __constructor__@3837
    __constructor__(this, "space-route-list-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.SpaceRouteListItem@19378(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.b.$SpaceRouteListItem;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompSpaceRouteListView extends hl.Class {
  var inst: domkit.CompSpaceRouteListView;

  dynamic function __constructor__() {
    // closure : <none>@27310
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.SpaceRouteListView@18966(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27311
    }
    // __constructor__@3837
    __constructor__(this, "space-route-list-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.SpaceRouteListView@18966(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.b.$SpaceRouteListView;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompShuttlePadView extends hl.Class {
  var inst: domkit.CompShuttlePadView;

  dynamic function __constructor__() {
    // closure : <none>@26985
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompShuttlePadView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26986
    }
    // __constructor__@3837
    __constructor__(this, "shuttle-pad-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompShuttlePadView cannot be constructed")
    }.<none>, domkit.$CompWarehouseView.inst);
    this.classValue = ui.win.b.$ShuttlePadView;
    this.parser = domkit.$CompWarehouseView.inst.parser;
  }
}

class domkit.$CompSkillAttribList extends hl.Class {
  var inst: domkit.CompSkillAttribList;

  dynamic function __constructor__() {
    // closure : <none>@27004
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.SkillAttribList@19006(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27005
    }
    // __constructor__@3837
    __constructor__(this, "skill-attrib-list", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.SkillAttribList@19006(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$SkillAttribList;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompSkillItemConfigLine extends hl.Class {
  var inst: domkit.CompSkillItemConfigLine;

  dynamic function __constructor__() {
    // closure : <none>@27017
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SkillItemConfigLine@19037(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@27018
    }
    // __constructor__@3837
    __constructor__(this, "skill-item-config-line", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SkillItemConfigLine@19037(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$SkillItemConfigLine;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompSoftScroll extends hl.Class {
  var inst: domkit.CompSoftScroll;

  dynamic function __constructor__() {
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

class domkit.$CompSolarPanelView extends hl.Class {
  var inst: domkit.CompSolarPanelView;

  dynamic function __constructor__() {
    // closure : <none>@27158
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSolarPanelView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27159
    }
    // __constructor__@3837
    __constructor__(this, "solar-panel-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSolarPanelView cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.input.persona.$SolarPanelView;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompSoundObjectInfo extends hl.Class {
  var inst: domkit.CompSoundObjectInfo;

  dynamic function __constructor__() {
    // closure : <none>@27175
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.audio.SoundObjectInfo@19241(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27176
    }
    // __constructor__@3837
    __constructor__(this, "sound-object-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.audio.SoundObjectInfo@19241(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompFlow.inst);
    this.classValue = shiro.audio.$SoundObjectInfo;
    this.parser = domkit.$CompFlow.inst.parser;
  }
}

class domkit.$CompSoundObjectInfoGroup extends hl.Class {
  var inst: domkit.CompSoundObjectInfoGroup;

  dynamic function __constructor__() {
    // closure : <none>@27181
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.audio.SoundObjectInfoGroup@19251(parent);
    } == null) {
    } else {
      // closure : <none>@27182
    }
    // __constructor__@3837
    __constructor__(this, "sound-object-info-group", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.audio.SoundObjectInfoGroup@19251(parent);
    }.<none>, domkit.$CompFlow.inst);
    this.classValue = shiro.audio.$SoundObjectInfoGroup;
    this.parser = domkit.$CompFlow.inst.parser;
  }
}

class domkit.$CompSoundObjectInspector extends hl.Class {
  var inst: domkit.CompSoundObjectInspector;

  dynamic function __constructor__() {
    // closure : <none>@27236
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.audio.SoundObjectInspector@19329(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27237
    }
    // __constructor__@3837
    __constructor__(this, "sound-object-inspector", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new shiro.audio.SoundObjectInspector@19329(args.array(0), parent);
    }.<none>, domkit.$CompFlow.inst);
    this.classValue = shiro.audio.$SoundObjectInspector;
    this.parser = domkit.$CompFlow.inst.parser;
  }
}

class domkit.$CompSpaceLocation extends hl.Class {
  var inst: domkit.CompSpaceLocation;

  dynamic function __constructor__() {
    // closure : <none>@27243
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SpaceLocation@19346(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27244
    }
    // __constructor__@3837
    __constructor__(this, "space-location", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SpaceLocation@19346(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$SpaceLocation;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompSpaceRouteItemField extends hl.Class {
  var inst: domkit.CompSpaceRouteItemField;

  dynamic function __constructor__() {
    // closure : <none>@27298
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.SpaceRouteItemField@19353(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27299
    }
    // __constructor__@3837
    __constructor__(this, "space-route-item-field", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.SpaceRouteItemField@19353(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.b.$SpaceRouteItemField;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompSpaceRouteConfigDialog extends hl.Class {
  var inst: domkit.CompSpaceRouteConfigDialog;

  dynamic function __constructor__() {
    // closure : <none>@27295
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSpaceRouteConfigDialog cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27296
    }
    // __constructor__@3837
    __constructor__(this, "space-route-config-dialog", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSpaceRouteConfigDialog cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.b.$SpaceRouteConfigDialog;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompStateExchange extends hl.Class {
  var inst: domkit.CompStateExchange;

  dynamic function __constructor__() {
    // closure : <none>@27363
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompStateExchange cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27364
    }
    // __constructor__@3837
    __constructor__(this, "state-exchange", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompStateExchange cannot be constructed")
    }.<none>, domkit.$CompExchange.inst);
    this.classValue = ui.win.$StateExchange;
    this.parser = domkit.$CompExchange.inst.parser;
  }
}

class domkit.$CompStationElevator extends hl.Class {
  var inst: domkit.CompStationElevator;

  dynamic function __constructor__() {
    // closure : <none>@27377
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompStationElevator cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27378
    }
    // __constructor__@3837
    __constructor__(this, "station-elevator", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompStationElevator cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.elt.$StationElevator;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompTechnologyXp extends hl.Class {
  var inst: domkit.CompTechnologyXp;

  dynamic function __constructor__() {
    // closure : <none>@27413
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTechnologyXp cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27414
    }
    // __constructor__@3837
    __constructor__(this, "technology-xp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTechnologyXp cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.b.$TechnologyXp;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompTextNotification extends hl.Class {
  var inst: domkit.CompTextNotification;

  dynamic function __constructor__() {
    // closure : <none>@27420
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTextNotification cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27421
    }
    // __constructor__@3837
    __constructor__(this, "text-notification", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTextNotification cannot be constructed")
    }.<none>, domkit.$CompNotification.inst);
    this.classValue = ui.win.$TextNotification;
    this.parser = domkit.$CompNotification.inst.parser;
  }
}

class domkit.$CompTorchlightBattery extends hl.Class {
  var inst: domkit.CompTorchlightBattery;

  dynamic function __constructor__() {
    // closure : <none>@27463
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTorchlightBattery cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27464
    }
    // __constructor__@3837
    __constructor__(this, "torchlight-battery", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTorchlightBattery cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.elt.$TorchlightBattery;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompTransferQuadrant extends hl.Class {
  var inst: domkit.CompTransferQuadrant;

  dynamic function __constructor__() {
    // closure : <none>@27482
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTransferQuadrant cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27483
    }
    // __constructor__@3837
    __constructor__(this, "transfer-quadrant", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompTransferQuadrant cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.elt.$TransferQuadrant;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

class domkit.$CompVideo extends hl.Class {
  var inst: domkit.CompVideo;

  dynamic function __constructor__() {
    // closure : <none>@27563
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // create@27552
      return create(parent);
    } == null) {
    } else {
      // closure : <none>@27564
    }
    // __constructor__@3837
    __constructor__(this, "video", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // create@27552
      return create(parent);
    }.<none>, domkit.$CompDrawable.inst);
    this.classValue = h2d.domkit.$VideoComp;
    this.parser = domkit.$CompDrawable.inst.parser;
    // closure : parseResource@8600
    // closure : set_src@27553
    if ((o: h2d.Video, v: hxd.res.Resource) -> {
      // loadResource@22378
      o.loadResource(v, null);
    } == null) {
    } else {
      // closure : <none>@27565
    }
    if (null == null) {
    } else {
      // closure : <none>@27566
    }
    // addHandler@3834
    // closure : parseBool@8582
    // closure : set_loop@27554
    if ((o: h2d.Video, v: Bool) -> {
      // set_loop@22375
    } == null) {
    } else {
      // closure : <none>@27567
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

class domkit.$CompWarehouseRouteFilter extends hl.Class {
  var inst: domkit.CompWarehouseRouteFilter;

  dynamic function __constructor__() {
    // closure : <none>@27583
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.WarehouseRouteFilter@19696(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27584
    }
    // __constructor__@3837
    __constructor__(this, "warehouse-route-filter", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.b.WarehouseRouteFilter@19696(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.b.$WarehouseRouteFilter;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

class domkit.$CompXpGainNotification extends hl.Class {
  var inst: domkit.CompXpGainNotification;

  dynamic function __constructor__() {
    // closure : <none>@27613
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompXpGainNotification cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27614
    }
    // __constructor__@3837
    __constructor__(this, "xp-gain-notification", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompXpGainNotification cannot be constructed")
    }.<none>, domkit.$CompNotification.inst);
    this.classValue = ui.win.$XpGainNotification;
    this.parser = domkit.$CompNotification.inst.parser;
  }
}

class domkit.$CompZoneConfig extends hl.Class {
  var inst: domkit.CompZoneConfig;

  dynamic function __constructor__() {
    // closure : <none>@27632
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompZoneConfig cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27633
    }
    // __constructor__@3837
    __constructor__(this, "zone-config", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompZoneConfig cannot be constructed")
    }.<none>, domkit.$CompFarmView.inst);
    this.classValue = ui.win.b.$ZoneConfig;
    this.parser = domkit.$CompFarmView.inst.parser;
  }
}

static function <none>(o: ui.comp.BaseElement, v: other) {
  // set_backgroundType@8365
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.Window {
  // thrown@23
  throw thrown("CompWindow cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.Altimeter {
  // thrown@23
  throw thrown("CompAltimeter cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.BaseRecapView {
  // thrown@23
  throw thrown("CompBaseRecapView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.BatteryInfo {
  // thrown@23
  throw thrown("CompBatteryInfo cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.comp.tip.TipContent, v: Bool) {
  o.keepIfOutside = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.BetaFeedback {
  // thrown@23
  throw thrown("CompBetaFeedback cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.Exchange {
  // thrown@23
  throw thrown("CompExchange cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.BuildingExchange {
  // thrown@23
  throw thrown("CompBuildingExchange cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.BuildingWindow {
  // thrown@23
  throw thrown("CompBuildingWindow cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.BusSelector {
  // thrown@23
  throw thrown("CompBusSelector cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.Trade {
  // thrown@23
  throw thrown("CompTrade cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.Buyout {
  // thrown@23
  throw thrown("CompBuyout cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.CapsuleExchange {
  // thrown@23
  throw thrown("CompCapsuleExchange cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.CargoLossWindow {
  // thrown@23
  throw thrown("CompCargoLossWindow cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.CharacterCreation {
  // thrown@23
  throw thrown("CompCharacterCreation cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ChatWindow {
  // thrown@23
  throw thrown("CompChatWindow cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.editor.ChooseShipPopup {
  // thrown@23
  throw thrown("CompChooseShipPopup cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.CisternView {
  // thrown@23
  throw thrown("CompCisternView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ColorPicker {
  // thrown@23
  throw thrown("CompColorPicker cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.CombatDebug {
  // thrown@23
  throw thrown("CompCombatDebug cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.Confirm {
  // thrown@23
  throw thrown("CompConfirm cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ConnectingDialog {
  // thrown@23
  throw thrown("CompConnectingDialog cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.ContractList {
  // thrown@23
  throw thrown("CompContractList cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.CorpoCreate {
  // thrown@23
  throw thrown("CompCorpoCreate cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.MenuWindow {
  // thrown@23
  throw thrown("CompMenuWindow cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.CorpoInfo {
  // thrown@23
  throw thrown("CompCorpoInfo cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.Permits {
  // thrown@23
  throw thrown("CompPermits cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.CorpoPermits {
  // thrown@23
  throw thrown("CompCorpoPermits cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.CorpoRankings {
  // thrown@23
  throw thrown("CompCorpoRankings cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.CorpoSetup {
  // thrown@23
  throw thrown("CompCorpoSetup cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.CorpoStorage {
  // thrown@23
  throw thrown("CompCorpoStorage cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.CorpoTransfer {
  // thrown@23
  throw thrown("CompCorpoTransfer cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.comp.CraftRecipe, v: Bool) {
  o.navigate = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.CraftView {
  // thrown@23
  throw thrown("CompCraftView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.Credits {
  // thrown@23
  throw thrown("CompCredits cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugCombats {
  // thrown@23
  throw thrown("CompDebugCombats cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugDockingPath {
  // thrown@23
  throw thrown("CompDebugDockingPath cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugEval {
  // thrown@23
  throw thrown("CompDebugEval cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugFarm {
  // thrown@23
  throw thrown("CompDebugFarm cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugHelp {
  // thrown@23
  throw thrown("CompDebugHelp cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugItems {
  // thrown@23
  throw thrown("CompDebugItems cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugLobby {
  // thrown@23
  throw thrown("CompDebugLobby cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugLoot {
  // thrown@23
  throw thrown("CompDebugLoot cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugOptions {
  // thrown@23
  throw thrown("CompDebugOptions cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugPersonaCusto {
  // thrown@23
  throw thrown("CompDebugPersonaCusto cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugPlanet {
  // thrown@23
  throw thrown("CompDebugPlanet cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugShip {
  // thrown@23
  throw thrown("CompDebugShip cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugSound {
  // thrown@23
  throw thrown("CompDebugSound cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugSoundPlayer {
  // thrown@23
  throw thrown("CompDebugSoundPlayer cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.comp.FilteredView, v: Bool) {
  // set_showCategories@15482
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.comp.Storage, v: Bool) {
  o.highlightChanges = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugTeleportFrame {
  // thrown@23
  throw thrown("CompDebugTeleportFrame cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugTeleportTo {
  // thrown@23
  throw thrown("CompDebugTeleportTo cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.DemoEnd {
  // thrown@23
  throw thrown("CompDemoEnd cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.Dialog {
  // thrown@23
  throw thrown("CompDialog cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ent.ux.EditBeacon {
  // thrown@23
  throw thrown("CompEditBeacon cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.EmoteSelector {
  // thrown@23
  throw thrown("CompEmoteSelector cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.Encyclopedia {
  // thrown@23
  throw thrown("CompEncyclopedia cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.ProductionBuildingView {
  // thrown@23
  throw thrown("CompProductionBuildingView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.ExtractorView {
  // thrown@23
  throw thrown("CompExtractorView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.FTOilCisternView {
  // thrown@23
  throw thrown("CompFTOilCisternView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.FactoryView {
  // thrown@23
  throw thrown("CompFactoryView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.FarmView {
  // thrown@23
  throw thrown("CompFarmView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.FarmConfig {
  // thrown@23
  throw thrown("CompFarmConfig cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.comp.FilterCategories, v: Bool) {
  // set_right@15540
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.FlightRadar {
  // thrown@23
  throw thrown("CompFlightRadar cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.FluidGatherView {
  // thrown@23
  throw thrown("CompFluidGatherView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.comp.FxUi, v: <none>) {
  // set_src@14037
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.galaxy.Galaxy {
  // thrown@23
  throw thrown("CompGalaxy cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.Hud {
  // thrown@23
  throw thrown("CompHud cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.comp.Hud, v: Float) {
  if (o.isGalaxy) {
    o.offsetX = -v;
  } else {
    o.offsetZ = v;
  }
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.galaxy.GalaxyHoverHud {
  // thrown@23
  throw thrown("CompGalaxyHoverHud cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.galaxy.GalaxyTargetHud {
  // thrown@23
  throw thrown("CompGalaxyTargetHud cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.GeneratorView {
  // thrown@23
  throw thrown("CompGeneratorView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.Generic {
  // thrown@23
  throw thrown("CompGeneric cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.GlobalHuds {
  // thrown@23
  throw thrown("CompGlobalHuds cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.HostileLock {
  // thrown@23
  throw thrown("CompHostileLock cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.comp.hud.HudArrow, v: Float) {
  o.infoMargin = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.InputTextPopup {
  // thrown@23
  throw thrown("CompInputTextPopup cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.Intercom {
  // thrown@23
  throw thrown("CompIntercom cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.comp.ItemSceneViewer, v: Float) {
  // set_zoom@15674
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.KeyDialog {
  // thrown@23
  throw thrown("CompKeyDialog cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.Notification {
  // thrown@23
  throw thrown("CompNotification cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.LevelUpNotification {
  // thrown@23
  throw thrown("CompLevelUpNotification cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.editor.LoadBlueprint {
  // thrown@23
  throw thrown("CompLoadBlueprint cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.LocateResource {
  // thrown@23
  throw thrown("CompLocateResource cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.MainMenu {
  // thrown@23
  throw thrown("CompMainMenu cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.Marketplace {
  // thrown@23
  throw thrown("CompMarketplace cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.MissionView {
  // thrown@23
  throw thrown("CompMissionView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.MovieBars {
  // thrown@23
  throw thrown("CompMovieBars cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.Numpad {
  // thrown@23
  throw thrown("CompNumpad cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.OverlayAlerts {
  // thrown@23
  throw thrown("CompOverlayAlerts cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.PatchView {
  // thrown@23
  throw thrown("CompPatchView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.PathwayHolderView {
  // thrown@23
  throw thrown("CompPathwayHolderView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.win.menu.PermitItem, v: Int) {
  o.visibleRewards = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.persona.PersonaHealthBar {
  // thrown@23
  throw thrown("CompPersonaHealthBar cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.PinnedContractsView {
  // thrown@23
  throw thrown("CompPinnedContractsView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.PinnedItemsView {
  // thrown@23
  throw thrown("CompPinnedItemsView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.PlayerInfo {
  // thrown@23
  throw thrown("CompPlayerInfo cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.PlayerInventory {
  // thrown@23
  throw thrown("CompPlayerInventory cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.PlayerMissions {
  // thrown@23
  throw thrown("CompPlayerMissions cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.PopupMenu {
  // thrown@23
  throw thrown("CompPopupMenu cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.PowerStorageView {
  // thrown@23
  throw thrown("CompPowerStorageView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.PowerTransmitterView {
  // thrown@23
  throw thrown("CompPowerTransmitterView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.ProfileInfo {
  // thrown@23
  throw thrown("CompProfileInfo cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.comp.RadialFillIcon, v: Bool) {
  // set_invert@14088
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.RecyclerView {
  // thrown@23
  throw thrown("CompRecyclerView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.ResourceRadar {
  // thrown@23
  throw thrown("CompResourceRadar cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.RespawnSelector {
  // thrown@23
  throw thrown("CompRespawnSelector cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.RespawnTimer {
  // thrown@23
  throw thrown("CompRespawnTimer cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.comp.Scene, v: other) {
  // set_skyColor@15687
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.ScienceView {
  // thrown@23
  throw thrown("CompScienceView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.galaxy.SegmentHud {
  // thrown@23
  throw thrown("CompSegmentHud cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.b.SelectCraft {
  // thrown@23
  throw thrown("CompSelectCraft cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.SelectCusto {
  // thrown@23
  throw thrown("CompSelectCusto cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.SelectDeployBuilding {
  // thrown@23
  throw thrown("CompSelectDeployBuilding cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.SelectItem {
  // thrown@23
  throw thrown("CompSelectItem cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.SelectPathwayHolderDialog {
  // thrown@23
  throw thrown("CompSelectPathwayHolderDialog cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.SelectSpaceRouteDestinationDialog {
  // thrown@23
  throw thrown("CompSelectSpaceRouteDestinationDialog cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.SelectTransmitter {
  // thrown@23
  throw thrown("CompSelectTransmitter cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.editor.ShipEditor {
  // thrown@23
  throw thrown("CompShipEditor cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.editor.ShipEditorStartupPopup {
  // thrown@23
  throw thrown("CompShipEditorStartupPopup cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.ShipView {
  // thrown@23
  throw thrown("CompShipView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.ShopCredits {
  // thrown@23
  throw thrown("CompShopCredits cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.WarehouseView {
  // thrown@23
  throw thrown("CompWarehouseView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.ShuttlePadView {
  // thrown@23
  throw thrown("CompShuttlePadView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.SkillBar {
  // thrown@23
  throw thrown("CompSkillBar cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.SkillItemConfigPopup {
  // thrown@23
  throw thrown("CompSkillItemConfigPopup cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.SoftShop {
  // thrown@23
  throw thrown("CompSoftShop cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.input.persona.SolarPanelView {
  // thrown@23
  throw thrown("CompSolarPanelView cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.SpaceRouteConfigDialog {
  // thrown@23
  throw thrown("CompSpaceRouteConfigDialog cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.StateExchange {
  // thrown@23
  throw thrown("CompStateExchange cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.StationElevator {
  // thrown@23
  throw thrown("CompStationElevator cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.TargetLock {
  // thrown@23
  throw thrown("CompTargetLock cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.TechnologyXp {
  // thrown@23
  throw thrown("CompTechnologyXp cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.TextNotification {
  // thrown@23
  throw thrown("CompTextNotification cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.TorchlightBattery {
  // thrown@23
  throw thrown("CompTorchlightBattery cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.TransferQuadrant {
  // thrown@23
  throw thrown("CompTransferQuadrant cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.UnlockedRecipes {
  // thrown@23
  throw thrown("CompUnlockedRecipes cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.Warning {
  // thrown@23
  throw thrown("CompWarning cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.XpGainNotification {
  // thrown@23
  throw thrown("CompXpGainNotification cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.ZoneConfig {
  // thrown@23
  throw thrown("CompZoneConfig cannot be constructed")
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

