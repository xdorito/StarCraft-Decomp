// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.domkit.ObjectComp {
  var x: Float;
  var y: Float;
  var alpha: Float;
  var rotation: Float;
  var visible: Bool;
  var scale: other;
  var scaleX: Float;
  var scaleY: Float;
  var blend: other;
  var filter: h2d.filter.Filter;
  var filterSmooth: Bool;
  var margin: other;
  var marginLeft: Int;
  var marginRight: Int;
  var marginTop: Int;
  var marginBottom: Int;
  var align: other;
  var halign: other;
  var valign: other;
  var position: Bool;
  var offset: other;
  var offsetX: Int;
  var offsetY: Int;
  var minWidth: other;
  var minHeight: other;
  var forceLineBreak: Bool;
  var autoSize: other;
  var autoSizeWidth: other;
  var autoSizeHeight: other;
  var : other;
  var : other;
  static var _: Bool;
  static var ref: domkit.CompObject;

  static function set_minWidth(o: h2d.Object, v: other) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.minWidth = v;
    }
  }

  static function set_marginLeft(o: h2d.Object, v: Int) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.paddingLeft = v;
    }
  }

  static function set_autoSize(o: h2d.Object, v: other) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.autoSizeWidth = v;
      p.autoSizeHeight = v;
    }
  }

  static function set_filterSmooth(o: h2d.Object, b: Bool) {
    if (o.filter != null) {
      o.filter.smooth = b;
    }
  }

  static function set_offset(o: h2d.Object, v: other) {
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
  }

  static function set_minHeight(o: h2d.Object, v: other) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.minHeight = v;
    }
  }

  static function set_offsetX(o: h2d.Object, v: Int) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.offsetX = v;
    }
  }

  static function __constructor__(_: h2d.domkit.ObjectComp) {
    this.marginBottom = 0;
    this.marginTop = 0;
    this.marginRight = 0;
    this.marginLeft = 0;
    this.blend = [unknown enum variant];
    this.scaleY = 1;
    this.scaleX = 1;
    this.visible = true;
    this.alpha = 1;
  }

  static function set_margin(o: h2d.Object, v: other) {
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
  }

  static function set_autoSizeHeight(o: h2d.Object, v: other) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.autoSizeHeight = v;
    }
  }

  static function set_filter(o: h2d.Object, f: h2d.filter.Filter) {
    // set_filter@3095
  }

  static function set_align(o: h2d.Object, v: other) {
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
  }

  static function set_offsetY(o: h2d.Object, v: Int) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.offsetY = v;
    }
  }

  static function set_scale(o: h2d.Object, v: other) {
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
  }

  static function set_blend(o: h2d.Object, b: other) {
    o.blendMode = b;
  }

  static function set_marginTop(o: h2d.Object, v: Int) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.paddingTop = v;
    }
  }

  static function set_marginBottom(o: h2d.Object, v: Int) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.paddingBottom = v;
    }
  }

  static function set_visible(o: h2d.Object, v: Bool) {}

  static function set_position(o: h2d.Object, v: Bool) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      // set_isAbsolute@11079
    }
  }

  static function set_marginRight(o: h2d.Object, v: Int) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.paddingRight = v;
    }
  }

  static function getFlowProps(o: h2d.Object): h2d.FlowProperties {
    // check@14
    var p = if (h2d.$Flow.check(o.parent)) {
      o.parent;
    } else {
      null;
    };
    if (p == null) {
      return null;
    }
    // getProperties@8284
    return p.getProperties(o);
  }

  static function updateComponentId(p: domkit.Properties) {
    // toString@18093
    p.obj.name = toString(p.id);
  }

  static function set_rotation(o: h2d.Object, v: Float) {
    o.posChanged = true;
    o.rotation = v * $Math.PI / 180;
  }

  static function set_valign(o: h2d.Object, v: other) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.verticalAlign = v;
    }
  }

  static function set_forceLineBreak(o: h2d.Object, v: Bool) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.lineBreak = v;
    }
  }

  static function set_halign(o: h2d.Object, v: other) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.horizontalAlign = v;
    }
  }

  static function set_autoSizeWidth(o: h2d.Object, v: other) {
    // getFlowProps@18262
    var p = getFlowProps(o);
    if (p != null) {
      p.autoSizeWidth = v;
    }
  }
}

