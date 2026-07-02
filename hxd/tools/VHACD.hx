// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.tools.$Parameters extends hl.Class {

  dynamic function __constructor__() {
    this.findBestPlane = false;
    this.minEdgeLength = 2;
    this.asyncACD = false;
    this.maxNumVerticesPerCH = 64;
    this.fillMode = 0;
    this.shrinkWrap = true;
    this.maxRecursionDepth = 10;
    this.minimumVolumePercentErrorAllowed = 1;
    this.maxResolution = 400000;
    this.maxConvexHulls = 64;
    this._unused2 = 0 << 32 || 0 && haxe._Int64.$Int64_Impl_.MASK;
    this._unused1 = 0 << 32 || 0 && haxe._Int64.$Int64_Impl_.MASK;
    this._unused0 = 0 << 32 || 0 && haxe._Int64.$Int64_Impl_.MASK;
  }
}

class hxd.tools.$ConvexHull extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.tools.$VHACD extends hl.Class {

  dynamic function __constructor__() {
    this.instance = create_vhacd();
  }
}

class hxd.tools.VHACD {
  var instance: other;

  static function __constructor__(_: hxd.tools.VHACD) {
    this.instance = create_vhacd();
  }

  function compute(countPoints: hl.Bytes, triangles: Int, countTriangle: hl.Bytes, params: Int, _: other): Bool {
    // vhacd_compute@36821
    return vhacd_compute(this.instance, points, countPoints, triangles, countTriangle, params);
  }

  function getConvexHullCount(): Int {
    // vhacd_get_n_convex_hulls@36823
    return vhacd_get_n_convex_hulls(this.instance);
  }

  function getConvexHull(convexHull: Int, _: other): Bool {
    // vhacd_get_convex_hull@36824
    return vhacd_get_convex_hull(this.instance, index, convexHull);
  }

  function clean() {
    // vhacd_clean@36819
    vhacd_clean(this.instance);
  }

  function release() {
    // vhacd_release@36820
    vhacd_release(this.instance);
    this.instance = null;
  }
}

