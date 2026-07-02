// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompVideo extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompVideo;

  static function __constructor__(_: domkit.CompVideo) {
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

