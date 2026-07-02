// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.shapes.$SubShape extends hl.Class {

  dynamic function __constructor__(position: shiro.physics.collision.shapes.Shape, rotation: other, _: other) {
    this.shape = shape;
    this.position.x = position.x;
    this.position.y = position.y;
    this.position.z = position.z;
    if (0 - rotation.value.x * 0 - rotation.value.x + 0 - rotation.value.y * 0 - rotation.value.y + 0 - rotation.value.z * 0 - rotation.value.z + 1 - rotation.value.w * 1 - rotation.value.w > 0.000000000001) {
    }
    if (true) {
      this.isRotationIdentity = true;
      this.rotation.value.x = 0;
      this.rotation.value.y = 0;
      this.rotation.value.z = 0;
      this.rotation.value.w = 1;
    } else {
      this.isRotationIdentity = false;
      this.rotation.value.x = rotation.value.x;
      this.rotation.value.y = rotation.value.y;
      this.rotation.value.z = rotation.value.z;
      this.rotation.value.w = rotation.value.w;
    }
  }
}

class shiro.physics.collision.shapes.$CompoundShape extends hl.Class {

  dynamic function __constructor__() {
    this.shapeType = 7;
    // alloc_array@333
    // <none>@334
    this.subShapes = <none>(alloc_array([missing expr], 0));
    this.localBounds = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(340282347000000000000000000000000000000, 340282347000000000000000000000000000000, 340282347000000000000000000000000000000), new shiro.physics.math.Vec3Impl@1637(-340282347000000000000000000000000000000, -340282347000000000000000000000000000000, -340282347000000000000000000000000000000));
  }
}

class shiro.physics.collision.shapes.CompoundShape extends shiro.physics.collision.shapes.Shape {
  var subShapes: hl.types.ArrayObj;
  var localBounds: other;
  var tmpVec: other;

  static function __constructor__(_: shiro.physics.collision.shapes.CompoundShape) {
    this.shapeType = 7;
    // alloc_array@333
    // <none>@334
    this.subShapes = <none>(alloc_array([missing expr], 0));
    this.localBounds = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(340282347000000000000000000000000000000, 340282347000000000000000000000000000000, 340282347000000000000000000000000000000), new shiro.physics.math.Vec3Impl@1637(-340282347000000000000000000000000000000, -340282347000000000000000000000000000000, -340282347000000000000000000000000000000));
  }

  function toString(): <none> {
    // alloc_array@333
    // <none>@334
    while (this.subShapes.length > 0) {
      if (this.subShapes.length <= 0) {
        var s = null;
      }
      s = this.subShapes.array[0];
      0++;
      // push@64
    }
    // string@388
    // __add__@21
    return "Compound" + string(<none>(alloc_array([missing expr], 0)));
  }

  function mustBeStatic(): Bool {
    while (this.subShapes.length > 0) {
      if (this.subShapes.length <= 0) {
        var sub = null;
      }
      sub = this.subShapes.array[0];
      0++;
      if (sub.shape.<field1>()) {
        return true;
      }
    }
    return false;
  }

  function getLocalBounds(): other {
    return this.localBounds;
  }

  function getLocalBoundsToBuffer(_: other) {
    out.min.x = this.localBounds.min.x;
    out.min.y = this.localBounds.min.y;
    out.min.z = this.localBounds.min.z;
    out.max.x = this.localBounds.max.x;
    out.max.y = this.localBounds.max.y;
    out.max.z = this.localBounds.max.z;
  }

  function getSurfaceNormal(_: other): other {
    // thrown@23
    throw thrown("Not implemented")
  }

  function raycast(scale: other, transform: other, infos: other, _: other): Bool {
    // thrown@23
    throw thrown("Should not be called directly")
  }

  function addSubShape(position: shiro.physics.collision.shapes.Shape, rotation: other, _: other) {
    if (position == null) {
      position = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    }
    if (rotation == null) {
      rotation = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    }
    var qrot = new shiro.physics.math.Quat@1885(0, 0, 0, 1);
    var sub = new shiro.physics.collision.shapes.SubShape@36074(shape, position, qrot);
    if (!sub.isRotationIdentity) {
    }
    if (true) {
    } else {
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
    }
    var m = sub.transform;
  }

  function isScaleValid(_: other): Bool {
    if (0.000001 <= scale.x) {
      if (0.000001 <= scale.y) {
      }
    }
    return false;
    return true;
    var valid = true;
    while (this.subShapes.length > 0) {
      if (this.subShapes.length <= 0) {
        var sub = null;
      }
      sub = this.subShapes.array[0];
      0++;
      if (!sub.isRotationIdentity) {
      }
      if (true) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (!false) {
        valid = false;
        break;
      }
      if (!sub.isRotationIdentity) {
      }
      if (true) {
      }
      this.tmpVec.x = 1 - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z * scale.x * 1 - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y + sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w * scale.y * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y + sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w * scale.z * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w + 0 * 0;
      this.tmpVec.y = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w * scale.x * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w + 1 - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x * scale.y * 1 - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w * scale.z * sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w + 0 * 0;
      this.tmpVec.z = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w * scale.x * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w * scale.y * sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w + 1 - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y * scale.z * 1 - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y + 0 * 0;
      if (!sub.shape.<field6>(this.tmpVec)) {
        valid = false;
        break;
      }
    }
    return valid;
  }

  function makeScaleValid(_: other) {
    scale.x = -0.000001;
    scale.y = -0.000001;
    scale.z = -0.000001;
    if (0.000001 <= scale.x) {
      if (0.000001 <= scale.y) {
      }
    }
    while (this.subShapes.length > 0) {
      if (this.subShapes.length <= 0) {
      }
      0++;
      if (!this.subShapes.array[0].isRotationIdentity) {
      }
      if (true) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (!false) {
        break;
      }
      if (!this.subShapes.array[0].isRotationIdentity) {
      }
      if (true) {
      }
      this.tmpVec.x = 1 - this.subShapes.array[0].rotation.value.y + this.subShapes.array[0].rotation.value.y * this.subShapes.array[0].rotation.value.y - this.subShapes.array[0].rotation.value.z + this.subShapes.array[0].rotation.value.z * this.subShapes.array[0].rotation.value.z * scale.x * 1 - this.subShapes.array[0].rotation.value.y + this.subShapes.array[0].rotation.value.y * this.subShapes.array[0].rotation.value.y - this.subShapes.array[0].rotation.value.z + this.subShapes.array[0].rotation.value.z * this.subShapes.array[0].rotation.value.z + this.subShapes.array[0].rotation.value.x + this.subShapes.array[0].rotation.value.x * this.subShapes.array[0].rotation.value.y + this.subShapes.array[0].rotation.value.z + this.subShapes.array[0].rotation.value.z * this.subShapes.array[0].rotation.value.w * scale.y * this.subShapes.array[0].rotation.value.x + this.subShapes.array[0].rotation.value.x * this.subShapes.array[0].rotation.value.y + this.subShapes.array[0].rotation.value.z + this.subShapes.array[0].rotation.value.z * this.subShapes.array[0].rotation.value.w + this.subShapes.array[0].rotation.value.x + this.subShapes.array[0].rotation.value.x * this.subShapes.array[0].rotation.value.z - this.subShapes.array[0].rotation.value.y + this.subShapes.array[0].rotation.value.y * this.subShapes.array[0].rotation.value.w * scale.z * this.subShapes.array[0].rotation.value.x + this.subShapes.array[0].rotation.value.x * this.subShapes.array[0].rotation.value.z - this.subShapes.array[0].rotation.value.y + this.subShapes.array[0].rotation.value.y * this.subShapes.array[0].rotation.value.w + 0 * 0;
      this.tmpVec.y = this.subShapes.array[0].rotation.value.x + this.subShapes.array[0].rotation.value.x * this.subShapes.array[0].rotation.value.y - this.subShapes.array[0].rotation.value.z + this.subShapes.array[0].rotation.value.z * this.subShapes.array[0].rotation.value.w * scale.x * this.subShapes.array[0].rotation.value.x + this.subShapes.array[0].rotation.value.x * this.subShapes.array[0].rotation.value.y - this.subShapes.array[0].rotation.value.z + this.subShapes.array[0].rotation.value.z * this.subShapes.array[0].rotation.value.w + 1 - this.subShapes.array[0].rotation.value.z + this.subShapes.array[0].rotation.value.z * this.subShapes.array[0].rotation.value.z - this.subShapes.array[0].rotation.value.x + this.subShapes.array[0].rotation.value.x * this.subShapes.array[0].rotation.value.x * scale.y * 1 - this.subShapes.array[0].rotation.value.z + this.subShapes.array[0].rotation.value.z * this.subShapes.array[0].rotation.value.z - this.subShapes.array[0].rotation.value.x + this.subShapes.array[0].rotation.value.x * this.subShapes.array[0].rotation.value.x + this.subShapes.array[0].rotation.value.y + this.subShapes.array[0].rotation.value.y * this.subShapes.array[0].rotation.value.z + this.subShapes.array[0].rotation.value.x + this.subShapes.array[0].rotation.value.x * this.subShapes.array[0].rotation.value.w * scale.z * this.subShapes.array[0].rotation.value.y + this.subShapes.array[0].rotation.value.y * this.subShapes.array[0].rotation.value.z + this.subShapes.array[0].rotation.value.x + this.subShapes.array[0].rotation.value.x * this.subShapes.array[0].rotation.value.w + 0 * 0;
      this.tmpVec.z = this.subShapes.array[0].rotation.value.x + this.subShapes.array[0].rotation.value.x * this.subShapes.array[0].rotation.value.z + this.subShapes.array[0].rotation.value.y + this.subShapes.array[0].rotation.value.y * this.subShapes.array[0].rotation.value.w * scale.x * this.subShapes.array[0].rotation.value.x + this.subShapes.array[0].rotation.value.x * this.subShapes.array[0].rotation.value.z + this.subShapes.array[0].rotation.value.y + this.subShapes.array[0].rotation.value.y * this.subShapes.array[0].rotation.value.w + this.subShapes.array[0].rotation.value.y + this.subShapes.array[0].rotation.value.y * this.subShapes.array[0].rotation.value.z - this.subShapes.array[0].rotation.value.x + this.subShapes.array[0].rotation.value.x * this.subShapes.array[0].rotation.value.w * scale.y * this.subShapes.array[0].rotation.value.y + this.subShapes.array[0].rotation.value.y * this.subShapes.array[0].rotation.value.z - this.subShapes.array[0].rotation.value.x + this.subShapes.array[0].rotation.value.x * this.subShapes.array[0].rotation.value.w + 1 - this.subShapes.array[0].rotation.value.x + this.subShapes.array[0].rotation.value.x * this.subShapes.array[0].rotation.value.x - this.subShapes.array[0].rotation.value.y + this.subShapes.array[0].rotation.value.y * this.subShapes.array[0].rotation.value.y * scale.z * 1 - this.subShapes.array[0].rotation.value.x + this.subShapes.array[0].rotation.value.x * this.subShapes.array[0].rotation.value.x - this.subShapes.array[0].rotation.value.y + this.subShapes.array[0].rotation.value.y * this.subShapes.array[0].rotation.value.y + 0 * 0;
      if (!this.subShapes.array[0].shape.<field6>(this.tmpVec)) {
        break;
      }
    }
    if (false) {
      return;
    }
    scale.x = scale.x + scale.y + scale.z / 3;
    scale.y = scale.x + scale.y + scale.z / 3;
    scale.z = scale.x + scale.y + scale.z / 3;
  }
}

class shiro.physics.collision.shapes.SubShape {
  var shape: shiro.physics.collision.shapes.Shape;
  var position: other;
  var rotation: other;
  var isRotationIdentity: Bool;
  var transform: other;

  static function __constructor__(shape: shiro.physics.collision.shapes.SubShape, position: shiro.physics.collision.shapes.Shape, rotation: other, _: other) {
    this.shape = shape;
    this.position.x = position.x;
    this.position.y = position.y;
    this.position.z = position.z;
    if (0 - rotation.value.x * 0 - rotation.value.x + 0 - rotation.value.y * 0 - rotation.value.y + 0 - rotation.value.z * 0 - rotation.value.z + 1 - rotation.value.w * 1 - rotation.value.w > 0.000000000001) {
    }
    if (true) {
      this.isRotationIdentity = true;
      this.rotation.value.x = 0;
      this.rotation.value.y = 0;
      this.rotation.value.z = 0;
      this.rotation.value.w = 1;
    } else {
      this.isRotationIdentity = false;
      this.rotation.value.x = rotation.value.x;
      this.rotation.value.y = rotation.value.y;
      this.rotation.value.z = rotation.value.z;
      this.rotation.value.w = rotation.value.w;
    }
  }

  function getTransformMatrix(_: other): other {
    if (!this.isRotationIdentity) {
    }
    if (true) {
    } else {
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
    }
    this.transform._11 = 1 - this.rotation.value.y + this.rotation.value.y * this.rotation.value.y - this.rotation.value.z + this.rotation.value.z * this.rotation.value.z;
    this.transform._12 = this.rotation.value.x + this.rotation.value.x * this.rotation.value.y + this.rotation.value.z + this.rotation.value.z * this.rotation.value.w;
    this.transform._13 = this.rotation.value.x + this.rotation.value.x * this.rotation.value.z - this.rotation.value.y + this.rotation.value.y * this.rotation.value.w;
    this.transform._14 = 0;
    this.transform._21 = this.rotation.value.x + this.rotation.value.x * this.rotation.value.y - this.rotation.value.z + this.rotation.value.z * this.rotation.value.w;
    this.transform._22 = 1 - this.rotation.value.z + this.rotation.value.z * this.rotation.value.z - this.rotation.value.x + this.rotation.value.x * this.rotation.value.x;
    this.transform._23 = this.rotation.value.y + this.rotation.value.y * this.rotation.value.z + this.rotation.value.x + this.rotation.value.x * this.rotation.value.w;
    this.transform._24 = 0;
    this.transform._31 = this.rotation.value.x + this.rotation.value.x * this.rotation.value.z + this.rotation.value.y + this.rotation.value.y * this.rotation.value.w;
    this.transform._32 = this.rotation.value.y + this.rotation.value.y * this.rotation.value.z - this.rotation.value.x + this.rotation.value.x * this.rotation.value.w;
    this.transform._33 = 1 - this.rotation.value.x + this.rotation.value.x * this.rotation.value.x - this.rotation.value.y + this.rotation.value.y * this.rotation.value.y;
    this.transform._34 = 0;
    this.transform._41 = 0;
    this.transform._42 = 0;
    this.transform._43 = 0;
    this.transform._44 = 1;
    this.transform._11 = this.transform._11 + this.position.x * pscale.x * this.transform._14;
    this.transform._12 = this.transform._12 + this.position.y * pscale.y * this.transform._14;
    this.transform._13 = this.transform._13 + this.position.z * pscale.z * this.transform._14;
    this.transform._21 = this.transform._21 + this.position.x * pscale.x * this.transform._24;
    this.transform._22 = this.transform._22 + this.position.y * pscale.y * this.transform._24;
    this.transform._23 = this.transform._23 + this.position.z * pscale.z * this.transform._24;
    this.transform._31 = this.transform._31 + this.position.x * pscale.x * this.transform._34;
    this.transform._32 = this.transform._32 + this.position.y * pscale.y * this.transform._34;
    this.transform._33 = this.transform._33 + this.position.z * pscale.z * this.transform._34;
    this.transform._41 = this.transform._41 + this.position.x * pscale.x * this.transform._44;
    this.transform._42 = this.transform._42 + this.position.y * pscale.y * this.transform._44;
    this.transform._43 = this.transform._43 + this.position.z * pscale.z * this.transform._44;
    return this.transform;
  }

  function transformScale(_: other): other {
    var nscale = new shiro.physics.math.Vec3Impl@1637(1, 1, 1);
    if (!this.isRotationIdentity) {
    }
    if (true) {
      nscale.x = pscale.x;
      nscale.y = pscale.y;
      nscale.z = pscale.z;
    } else {
      nscale.x = 1 - this.rotation.value.y + this.rotation.value.y * this.rotation.value.y - this.rotation.value.z + this.rotation.value.z * this.rotation.value.z * pscale.x * 1 - this.rotation.value.y + this.rotation.value.y * this.rotation.value.y - this.rotation.value.z + this.rotation.value.z * this.rotation.value.z + this.rotation.value.x + this.rotation.value.x * this.rotation.value.y + this.rotation.value.z + this.rotation.value.z * this.rotation.value.w * pscale.y * this.rotation.value.x + this.rotation.value.x * this.rotation.value.y + this.rotation.value.z + this.rotation.value.z * this.rotation.value.w + this.rotation.value.x + this.rotation.value.x * this.rotation.value.z - this.rotation.value.y + this.rotation.value.y * this.rotation.value.w * pscale.z * this.rotation.value.x + this.rotation.value.x * this.rotation.value.z - this.rotation.value.y + this.rotation.value.y * this.rotation.value.w + 0 * 0;
      nscale.y = this.rotation.value.x + this.rotation.value.x * this.rotation.value.y - this.rotation.value.z + this.rotation.value.z * this.rotation.value.w * pscale.x * this.rotation.value.x + this.rotation.value.x * this.rotation.value.y - this.rotation.value.z + this.rotation.value.z * this.rotation.value.w + 1 - this.rotation.value.z + this.rotation.value.z * this.rotation.value.z - this.rotation.value.x + this.rotation.value.x * this.rotation.value.x * pscale.y * 1 - this.rotation.value.z + this.rotation.value.z * this.rotation.value.z - this.rotation.value.x + this.rotation.value.x * this.rotation.value.x + this.rotation.value.y + this.rotation.value.y * this.rotation.value.z + this.rotation.value.x + this.rotation.value.x * this.rotation.value.w * pscale.z * this.rotation.value.y + this.rotation.value.y * this.rotation.value.z + this.rotation.value.x + this.rotation.value.x * this.rotation.value.w + 0 * 0;
      nscale.z = this.rotation.value.x + this.rotation.value.x * this.rotation.value.z + this.rotation.value.y + this.rotation.value.y * this.rotation.value.w * pscale.x * this.rotation.value.x + this.rotation.value.x * this.rotation.value.z + this.rotation.value.y + this.rotation.value.y * this.rotation.value.w + this.rotation.value.y + this.rotation.value.y * this.rotation.value.z - this.rotation.value.x + this.rotation.value.x * this.rotation.value.w * pscale.y * this.rotation.value.y + this.rotation.value.y * this.rotation.value.z - this.rotation.value.x + this.rotation.value.x * this.rotation.value.w + 1 - this.rotation.value.x + this.rotation.value.x * this.rotation.value.x - this.rotation.value.y + this.rotation.value.y * this.rotation.value.y * pscale.z * 1 - this.rotation.value.x + this.rotation.value.x * this.rotation.value.x - this.rotation.value.y + this.rotation.value.y * this.rotation.value.y + 0 * 0;
    }
    return nscale;
  }

  function isScaleValid(_: other): Bool {
    if (!this.isRotationIdentity) {
    }
    if (true) {
      return true;
    }
    if (false) {
    }
    if (false) {
    }
    if (false) {
    }
    if (false) {
    }
    if (false) {
    }
    if (false) {
    }
    if (false) {
    }
    return false;
    return false;
  }
}

