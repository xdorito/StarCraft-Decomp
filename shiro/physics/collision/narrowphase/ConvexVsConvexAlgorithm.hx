// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.narrowphase.$TransformedConvexSupport extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@12142
    __constructor__(this);
  }
}

class shiro.physics.collision.narrowphase.$ConvexVsConvexAlgorithm extends hl.Class {
  var MAX_POINT_TO_INCLUDE_ORIGIN_IN_HULL: Int;

  dynamic function getSupportWithCache(shape: shiro.physics.collision.shapes.ConvexShape, scale: other): shiro.physics.collision.shapes.ConvexSupport {
    var key = shape.shapeType;
    // get@2580
    var support = supportCache.get(key);
    if (support == null) {
      // createEmptyInstance@16346
      support = createEmptyInstance(shape.<field8>());
      // set@2579
      supportCache.set(key, support);
    }
    support.<field0>(shape, scale);
    return support;
  }

  dynamic function __constructor__() {
    this.gjk = new shiro.physics.collision.narrowphase.GJK@2000();
    this.hull = new shiro.physics.collision.narrowphase.EPAConvexHullBuilder@2001();
    this.supportCache1 = new haxe.ds.IntMap@344();
    this.supportCache2 = new haxe.ds.IntMap@344();
    this.transformedSupport = new shiro.physics.collision.narrowphase.TransformedConvexSupport@2008();
  }
}

// <failed to decompile class shiro.physics.collision.narrowphase.ConvexVsConvexAlgorithm>

class shiro.physics.collision.narrowphase.TransformedConvexSupport extends shiro.physics.collision.shapes.ConvexSupport {
  var support: shiro.physics.collision.shapes.ConvexSupport;
  var transform: other;
  var tmpdir: other;

  static function __constructor__(_: shiro.physics.collision.narrowphase.TransformedConvexSupport) {
    // __constructor__@12142
    __constructor__(this);
  }

  function init(scale: shiro.physics.collision.shapes.Shape, _: other) {
    // thrown@23
    throw thrown("Should probably not be called and not implemented")
  }

  function initWithCache(transform: shiro.physics.collision.shapes.ConvexSupport, _: other) {
    this.support = support;
    this.transform._11 = transform._11;
    this.transform._12 = transform._12;
    this.transform._13 = transform._13;
    this.transform._14 = transform._14;
    this.transform._21 = transform._21;
    this.transform._22 = transform._22;
    this.transform._23 = transform._23;
    this.transform._24 = transform._24;
    this.transform._31 = transform._31;
    this.transform._32 = transform._32;
    this.transform._33 = transform._33;
    this.transform._34 = transform._34;
    this.transform._41 = transform._41;
    this.transform._42 = transform._42;
    this.transform._43 = transform._43;
    this.transform._44 = transform._44;
  }

  function getSupportWithMargin(out: other, _: other) {
    this.tmpdir.x = dir.x * this.transform._11 + dir.y * this.transform._12 + dir.z * this.transform._13;
    this.tmpdir.y = dir.x * this.transform._21 + dir.y * this.transform._22 + dir.z * this.transform._23;
    this.tmpdir.z = dir.x * this.transform._31 + dir.y * this.transform._32 + dir.z * this.transform._33;
    this.support.<field1>(this.tmpdir, out);
    out.x = out.x * this.transform._11 + out.y * this.transform._21 + out.z * this.transform._31 + this.transform._41;
    out.y = out.x * this.transform._12 + out.y * this.transform._22 + out.z * this.transform._32 + this.transform._42;
    out.z = out.x * this.transform._13 + out.y * this.transform._23 + out.z * this.transform._33 + this.transform._43;
  }

  function getSupport(out: other, _: other) {
    this.tmpdir.x = dir.x * this.transform._11 + dir.y * this.transform._12 + dir.z * this.transform._13;
    this.tmpdir.y = dir.x * this.transform._21 + dir.y * this.transform._22 + dir.z * this.transform._23;
    this.tmpdir.z = dir.x * this.transform._31 + dir.y * this.transform._32 + dir.z * this.transform._33;
    this.support.<field2>(this.tmpdir, out);
    out.x = out.x * this.transform._11 + out.y * this.transform._21 + out.z * this.transform._31 + this.transform._41;
    out.y = out.x * this.transform._12 + out.y * this.transform._22 + out.z * this.transform._32 + this.transform._42;
    out.z = out.x * this.transform._13 + out.y * this.transform._23 + out.z * this.transform._33 + this.transform._43;
  }

  function getMargin(): Float {
    return this.support.<field3>();
  }
}

