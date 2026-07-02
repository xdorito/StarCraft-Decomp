// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompProgressWidget extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompProgressWidget;

  static function __constructor__(_: domkit.CompProgressWidget) {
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

