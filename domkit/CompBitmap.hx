// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompBitmap extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompBitmap;

  static function __constructor__(_: domkit.CompBitmap) {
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

