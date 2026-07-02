// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.domkit.VideoComp extends h2d.domkit.DrawableComp {
  var src: hxd.res.Any;
  var loop: Bool;
  var : other;
  static var ref: domkit.CompVideo;

  static function __constructor__(_: h2d.domkit.VideoComp) {
    // __constructor__@18776
    __constructor__(this);
  }

  static function set_loop(o: h2d.Video, v: Bool) {
    // set_loop@22375
  }

  static function create(parent: h2d.Object): h2d.Video {
    return new h2d.Video@5601(parent);
  }

  static function set_src(o: h2d.Video, v: hxd.res.Resource) {
    // loadResource@22378
    o.loadResource(v, null);
  }
}

