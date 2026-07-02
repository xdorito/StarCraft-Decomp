// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.math.$ScaleHelper extends hl.Class {
  var SCALE_MIN: Float;
  var SCALE_TOLERANCE_SQ: Float;

  dynamic function makeNonZero(): other {
    var sx = scale.x;
    sx = 0.000001;
    sx = -sx;
    var sy = scale.y;
    sy = 0.000001;
    sy = -sy;
    var sz = scale.z;
    sz = 0.000001;
    sz = -sz;
    return new shiro.physics.math.Vec3Impl@1637(sx, sy, sz);
  }

  dynamic function isUniformXY(): Bool {
    var s2.x = scale.y;
    var s2.y = scale.x;
    var s2.z = scale.z;
    return false;
  }

  dynamic function makeUniform(): other {
    var avg = scale.x + scale.y + scale.z / 3;
    return new shiro.physics.math.Vec3Impl@1637(avg, avg, avg);
  }

  dynamic function makeUniformXY(): other {
    var avg = scale.x + scale.y * 0.5;
    return new shiro.physics.math.Vec3Impl@1637(avg, avg, scale.z);
  }

  dynamic function isNotScaled(): Bool {
    return false;
  }

  dynamic function canScaleBeRotated(scale: other): Bool {
    var _this._11 = 1 - rotation.value.y + rotation.value.y * rotation.value.y - rotation.value.z + rotation.value.z * rotation.value.z;
    var _this._12 = rotation.value.x + rotation.value.x * rotation.value.y + rotation.value.z + rotation.value.z * rotation.value.w;
    var _this._13 = rotation.value.x + rotation.value.x * rotation.value.z - rotation.value.y + rotation.value.y * rotation.value.w;
    var _this._14 = 0;
    var _this._21 = rotation.value.x + rotation.value.x * rotation.value.y - rotation.value.z + rotation.value.z * rotation.value.w;
    var _this._22 = 1 - rotation.value.z + rotation.value.z * rotation.value.z - rotation.value.x + rotation.value.x * rotation.value.x;
    var _this._23 = rotation.value.y + rotation.value.y * rotation.value.z + rotation.value.x + rotation.value.x * rotation.value.w;
    var _this._24 = 0;
    var _this._31 = rotation.value.x + rotation.value.x * rotation.value.z + rotation.value.y + rotation.value.y * rotation.value.w;
    var _this._32 = rotation.value.y + rotation.value.y * rotation.value.z - rotation.value.x + rotation.value.x * rotation.value.w;
    var _this._33 = 1 - rotation.value.x + rotation.value.x * rotation.value.x - rotation.value.y + rotation.value.y * rotation.value.y;
    var _this._34 = 0;
    var _this._41 = 0;
    var _this._42 = 0;
    var _this._43 = 0;
    var _this._44 = 1;
    var childScale._11 = _this._11 * scale.x * _this._11 + _this._12 * scale.y * _this._12 + _this._13 * scale.z * _this._13 + _this._14 * _this._14;
    var childScale._12 = _this._11 * scale.x * _this._21 + _this._12 * scale.y * _this._22 + _this._13 * scale.z * _this._23 + _this._14 * _this._24;
    var childScale._13 = _this._11 * scale.x * _this._31 + _this._12 * scale.y * _this._32 + _this._13 * scale.z * _this._33 + _this._14 * _this._34;
    var childScale._14 = _this._11 * scale.x * _this._41 + _this._12 * scale.y * _this._42 + _this._13 * scale.z * _this._43 + _this._14 * _this._44;
    var childScale._21 = _this._21 * scale.x * _this._11 + _this._22 * scale.y * _this._12 + _this._23 * scale.z * _this._13 + _this._24 * _this._14;
    var childScale._22 = _this._21 * scale.x * _this._21 + _this._22 * scale.y * _this._22 + _this._23 * scale.z * _this._23 + _this._24 * _this._24;
    var childScale._23 = _this._21 * scale.x * _this._31 + _this._22 * scale.y * _this._32 + _this._23 * scale.z * _this._33 + _this._24 * _this._34;
    var childScale._24 = _this._21 * scale.x * _this._41 + _this._22 * scale.y * _this._42 + _this._23 * scale.z * _this._43 + _this._24 * _this._44;
    var childScale._31 = _this._31 * scale.x * _this._11 + _this._32 * scale.y * _this._12 + _this._33 * scale.z * _this._13 + _this._34 * _this._14;
    var childScale._32 = _this._31 * scale.x * _this._21 + _this._32 * scale.y * _this._22 + _this._33 * scale.z * _this._23 + _this._34 * _this._24;
    var childScale._33 = _this._31 * scale.x * _this._31 + _this._32 * scale.y * _this._32 + _this._33 * scale.z * _this._33 + _this._34 * _this._34;
    var childScale._34 = _this._31 * scale.x * _this._41 + _this._32 * scale.y * _this._42 + _this._33 * scale.z * _this._43 + _this._34 * _this._44;
    var childScale._41 = _this._41 * scale.x * _this._11 + _this._42 * scale.y * _this._12 + _this._43 * scale.z * _this._13 + _this._44 * _this._14;
    var childScale._42 = _this._41 * scale.x * _this._21 + _this._42 * scale.y * _this._22 + _this._43 * scale.z * _this._23 + _this._44 * _this._24;
    var childScale._43 = _this._41 * scale.x * _this._31 + _this._42 * scale.y * _this._32 + _this._43 * scale.z * _this._33 + _this._44 * _this._34;
    var childScale._44 = _this._41 * scale.x * _this._41 + _this._42 * scale.y * _this._42 + _this._43 * scale.z * _this._43 + _this._44 * _this._44;
    var epsilon = 0.00001;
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

  dynamic function isNearZero(): Bool {
    var abs.x = -scale.x;
    abs.x = scale.x;
    var abs.y = -scale.y;
    abs.y = scale.y;
    var abs.z = -scale.z;
    abs.z = scale.z;
    if (0.000001 <= abs.x) {
      if (0.000001 <= abs.y) {
      }
    }
    if (0.000001 <= abs.z) {
    }
    return true;
  }

  dynamic function isUniform(): Bool {
    var s2.x = scale.y;
    var s2.y = scale.z;
    var s2.z = scale.x;
    return false;
  }

  dynamic function rotateScale(scale: other): other {
    var _this._11 = 1 - rotation.value.y + rotation.value.y * rotation.value.y - rotation.value.z + rotation.value.z * rotation.value.z;
    var _this._12 = rotation.value.x + rotation.value.x * rotation.value.y + rotation.value.z + rotation.value.z * rotation.value.w;
    var _this._13 = rotation.value.x + rotation.value.x * rotation.value.z - rotation.value.y + rotation.value.y * rotation.value.w;
    var _this._14 = 0;
    var _this._21 = rotation.value.x + rotation.value.x * rotation.value.y - rotation.value.z + rotation.value.z * rotation.value.w;
    var _this._22 = 1 - rotation.value.z + rotation.value.z * rotation.value.z - rotation.value.x + rotation.value.x * rotation.value.x;
    var _this._23 = rotation.value.y + rotation.value.y * rotation.value.z + rotation.value.x + rotation.value.x * rotation.value.w;
    var _this._24 = 0;
    var _this._31 = rotation.value.x + rotation.value.x * rotation.value.z + rotation.value.y + rotation.value.y * rotation.value.w;
    var _this._32 = rotation.value.y + rotation.value.y * rotation.value.z - rotation.value.x + rotation.value.x * rotation.value.w;
    var _this._33 = 1 - rotation.value.x + rotation.value.x * rotation.value.x - rotation.value.y + rotation.value.y * rotation.value.y;
    var _this._34 = 0;
    var _this._41 = 0;
    var _this._42 = 0;
    var _this._43 = 0;
    var _this._44 = 1;
    var childScale._11 = _this._11 * scale.x * _this._11 + _this._12 * scale.y * _this._12 + _this._13 * scale.z * _this._13 + _this._14 * _this._14;
    var childScale._12 = _this._11 * scale.x * _this._21 + _this._12 * scale.y * _this._22 + _this._13 * scale.z * _this._23 + _this._14 * _this._24;
    var childScale._13 = _this._11 * scale.x * _this._31 + _this._12 * scale.y * _this._32 + _this._13 * scale.z * _this._33 + _this._14 * _this._34;
    var childScale._14 = _this._11 * scale.x * _this._41 + _this._12 * scale.y * _this._42 + _this._13 * scale.z * _this._43 + _this._14 * _this._44;
    var childScale._21 = _this._21 * scale.x * _this._11 + _this._22 * scale.y * _this._12 + _this._23 * scale.z * _this._13 + _this._24 * _this._14;
    var childScale._22 = _this._21 * scale.x * _this._21 + _this._22 * scale.y * _this._22 + _this._23 * scale.z * _this._23 + _this._24 * _this._24;
    var childScale._23 = _this._21 * scale.x * _this._31 + _this._22 * scale.y * _this._32 + _this._23 * scale.z * _this._33 + _this._24 * _this._34;
    var childScale._24 = _this._21 * scale.x * _this._41 + _this._22 * scale.y * _this._42 + _this._23 * scale.z * _this._43 + _this._24 * _this._44;
    var childScale._31 = _this._31 * scale.x * _this._11 + _this._32 * scale.y * _this._12 + _this._33 * scale.z * _this._13 + _this._34 * _this._14;
    var childScale._32 = _this._31 * scale.x * _this._21 + _this._32 * scale.y * _this._22 + _this._33 * scale.z * _this._23 + _this._34 * _this._24;
    var childScale._33 = _this._31 * scale.x * _this._31 + _this._32 * scale.y * _this._32 + _this._33 * scale.z * _this._33 + _this._34 * _this._34;
    var childScale._34 = _this._31 * scale.x * _this._41 + _this._32 * scale.y * _this._42 + _this._33 * scale.z * _this._43 + _this._34 * _this._44;
    var childScale._41 = _this._41 * scale.x * _this._11 + _this._42 * scale.y * _this._12 + _this._43 * scale.z * _this._13 + _this._44 * _this._14;
    var childScale._42 = _this._41 * scale.x * _this._21 + _this._42 * scale.y * _this._22 + _this._43 * scale.z * _this._23 + _this._44 * _this._24;
    var childScale._43 = _this._41 * scale.x * _this._31 + _this._42 * scale.y * _this._32 + _this._43 * scale.z * _this._33 + _this._44 * _this._34;
    var childScale._44 = _this._41 * scale.x * _this._41 + _this._42 * scale.y * _this._42 + _this._43 * scale.z * _this._43 + _this._44 * _this._44;
    return new shiro.physics.math.Vec3Impl@1637(childScale._11, childScale._22, childScale._33);
  }
}

class shiro.physics.math.ScaleHelper {
  static var SCALE_MIN: Float;
  static var SCALE_TOLERANCE_SQ: Float;

  static function makeNonZero(scale: other): other {
    var sx = scale.x;
    sx = 0.000001;
    sx = -sx;
    var sy = scale.y;
    sy = 0.000001;
    sy = -sy;
    var sz = scale.z;
    sz = 0.000001;
    sz = -sz;
    return new shiro.physics.math.Vec3Impl@1637(sx, sy, sz);
  }

  static function isUniformXY(scale: other): Bool {
    var s2.x = scale.y;
    var s2.y = scale.x;
    var s2.z = scale.z;
    return false;
  }

  static function makeUniform(scale: other): other {
    var avg = scale.x + scale.y + scale.z / 3;
    return new shiro.physics.math.Vec3Impl@1637(avg, avg, avg);
  }

  static function makeUniformXY(scale: other): other {
    var avg = scale.x + scale.y * 0.5;
    return new shiro.physics.math.Vec3Impl@1637(avg, avg, scale.z);
  }

  static function isNotScaled(scale: other): Bool {
    return false;
  }

  static function canScaleBeRotated(rotation: other, scale: other): Bool {
    var _this._11 = 1 - rotation.value.y + rotation.value.y * rotation.value.y - rotation.value.z + rotation.value.z * rotation.value.z;
    var _this._12 = rotation.value.x + rotation.value.x * rotation.value.y + rotation.value.z + rotation.value.z * rotation.value.w;
    var _this._13 = rotation.value.x + rotation.value.x * rotation.value.z - rotation.value.y + rotation.value.y * rotation.value.w;
    var _this._14 = 0;
    var _this._21 = rotation.value.x + rotation.value.x * rotation.value.y - rotation.value.z + rotation.value.z * rotation.value.w;
    var _this._22 = 1 - rotation.value.z + rotation.value.z * rotation.value.z - rotation.value.x + rotation.value.x * rotation.value.x;
    var _this._23 = rotation.value.y + rotation.value.y * rotation.value.z + rotation.value.x + rotation.value.x * rotation.value.w;
    var _this._24 = 0;
    var _this._31 = rotation.value.x + rotation.value.x * rotation.value.z + rotation.value.y + rotation.value.y * rotation.value.w;
    var _this._32 = rotation.value.y + rotation.value.y * rotation.value.z - rotation.value.x + rotation.value.x * rotation.value.w;
    var _this._33 = 1 - rotation.value.x + rotation.value.x * rotation.value.x - rotation.value.y + rotation.value.y * rotation.value.y;
    var _this._34 = 0;
    var _this._41 = 0;
    var _this._42 = 0;
    var _this._43 = 0;
    var _this._44 = 1;
    var childScale._11 = _this._11 * scale.x * _this._11 + _this._12 * scale.y * _this._12 + _this._13 * scale.z * _this._13 + _this._14 * _this._14;
    var childScale._12 = _this._11 * scale.x * _this._21 + _this._12 * scale.y * _this._22 + _this._13 * scale.z * _this._23 + _this._14 * _this._24;
    var childScale._13 = _this._11 * scale.x * _this._31 + _this._12 * scale.y * _this._32 + _this._13 * scale.z * _this._33 + _this._14 * _this._34;
    var childScale._14 = _this._11 * scale.x * _this._41 + _this._12 * scale.y * _this._42 + _this._13 * scale.z * _this._43 + _this._14 * _this._44;
    var childScale._21 = _this._21 * scale.x * _this._11 + _this._22 * scale.y * _this._12 + _this._23 * scale.z * _this._13 + _this._24 * _this._14;
    var childScale._22 = _this._21 * scale.x * _this._21 + _this._22 * scale.y * _this._22 + _this._23 * scale.z * _this._23 + _this._24 * _this._24;
    var childScale._23 = _this._21 * scale.x * _this._31 + _this._22 * scale.y * _this._32 + _this._23 * scale.z * _this._33 + _this._24 * _this._34;
    var childScale._24 = _this._21 * scale.x * _this._41 + _this._22 * scale.y * _this._42 + _this._23 * scale.z * _this._43 + _this._24 * _this._44;
    var childScale._31 = _this._31 * scale.x * _this._11 + _this._32 * scale.y * _this._12 + _this._33 * scale.z * _this._13 + _this._34 * _this._14;
    var childScale._32 = _this._31 * scale.x * _this._21 + _this._32 * scale.y * _this._22 + _this._33 * scale.z * _this._23 + _this._34 * _this._24;
    var childScale._33 = _this._31 * scale.x * _this._31 + _this._32 * scale.y * _this._32 + _this._33 * scale.z * _this._33 + _this._34 * _this._34;
    var childScale._34 = _this._31 * scale.x * _this._41 + _this._32 * scale.y * _this._42 + _this._33 * scale.z * _this._43 + _this._34 * _this._44;
    var childScale._41 = _this._41 * scale.x * _this._11 + _this._42 * scale.y * _this._12 + _this._43 * scale.z * _this._13 + _this._44 * _this._14;
    var childScale._42 = _this._41 * scale.x * _this._21 + _this._42 * scale.y * _this._22 + _this._43 * scale.z * _this._23 + _this._44 * _this._24;
    var childScale._43 = _this._41 * scale.x * _this._31 + _this._42 * scale.y * _this._32 + _this._43 * scale.z * _this._33 + _this._44 * _this._34;
    var childScale._44 = _this._41 * scale.x * _this._41 + _this._42 * scale.y * _this._42 + _this._43 * scale.z * _this._43 + _this._44 * _this._44;
    var epsilon = 0.00001;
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

  static function isNearZero(scale: other): Bool {
    var abs.x = -scale.x;
    abs.x = scale.x;
    var abs.y = -scale.y;
    abs.y = scale.y;
    var abs.z = -scale.z;
    abs.z = scale.z;
    if (0.000001 <= abs.x) {
      if (0.000001 <= abs.y) {
      }
    }
    if (0.000001 <= abs.z) {
    }
    return true;
  }

  static function isUniform(scale: other): Bool {
    var s2.x = scale.y;
    var s2.y = scale.z;
    var s2.z = scale.x;
    return false;
  }

  static function rotateScale(rotation: other, scale: other): other {
    var _this._11 = 1 - rotation.value.y + rotation.value.y * rotation.value.y - rotation.value.z + rotation.value.z * rotation.value.z;
    var _this._12 = rotation.value.x + rotation.value.x * rotation.value.y + rotation.value.z + rotation.value.z * rotation.value.w;
    var _this._13 = rotation.value.x + rotation.value.x * rotation.value.z - rotation.value.y + rotation.value.y * rotation.value.w;
    var _this._14 = 0;
    var _this._21 = rotation.value.x + rotation.value.x * rotation.value.y - rotation.value.z + rotation.value.z * rotation.value.w;
    var _this._22 = 1 - rotation.value.z + rotation.value.z * rotation.value.z - rotation.value.x + rotation.value.x * rotation.value.x;
    var _this._23 = rotation.value.y + rotation.value.y * rotation.value.z + rotation.value.x + rotation.value.x * rotation.value.w;
    var _this._24 = 0;
    var _this._31 = rotation.value.x + rotation.value.x * rotation.value.z + rotation.value.y + rotation.value.y * rotation.value.w;
    var _this._32 = rotation.value.y + rotation.value.y * rotation.value.z - rotation.value.x + rotation.value.x * rotation.value.w;
    var _this._33 = 1 - rotation.value.x + rotation.value.x * rotation.value.x - rotation.value.y + rotation.value.y * rotation.value.y;
    var _this._34 = 0;
    var _this._41 = 0;
    var _this._42 = 0;
    var _this._43 = 0;
    var _this._44 = 1;
    var childScale._11 = _this._11 * scale.x * _this._11 + _this._12 * scale.y * _this._12 + _this._13 * scale.z * _this._13 + _this._14 * _this._14;
    var childScale._12 = _this._11 * scale.x * _this._21 + _this._12 * scale.y * _this._22 + _this._13 * scale.z * _this._23 + _this._14 * _this._24;
    var childScale._13 = _this._11 * scale.x * _this._31 + _this._12 * scale.y * _this._32 + _this._13 * scale.z * _this._33 + _this._14 * _this._34;
    var childScale._14 = _this._11 * scale.x * _this._41 + _this._12 * scale.y * _this._42 + _this._13 * scale.z * _this._43 + _this._14 * _this._44;
    var childScale._21 = _this._21 * scale.x * _this._11 + _this._22 * scale.y * _this._12 + _this._23 * scale.z * _this._13 + _this._24 * _this._14;
    var childScale._22 = _this._21 * scale.x * _this._21 + _this._22 * scale.y * _this._22 + _this._23 * scale.z * _this._23 + _this._24 * _this._24;
    var childScale._23 = _this._21 * scale.x * _this._31 + _this._22 * scale.y * _this._32 + _this._23 * scale.z * _this._33 + _this._24 * _this._34;
    var childScale._24 = _this._21 * scale.x * _this._41 + _this._22 * scale.y * _this._42 + _this._23 * scale.z * _this._43 + _this._24 * _this._44;
    var childScale._31 = _this._31 * scale.x * _this._11 + _this._32 * scale.y * _this._12 + _this._33 * scale.z * _this._13 + _this._34 * _this._14;
    var childScale._32 = _this._31 * scale.x * _this._21 + _this._32 * scale.y * _this._22 + _this._33 * scale.z * _this._23 + _this._34 * _this._24;
    var childScale._33 = _this._31 * scale.x * _this._31 + _this._32 * scale.y * _this._32 + _this._33 * scale.z * _this._33 + _this._34 * _this._34;
    var childScale._34 = _this._31 * scale.x * _this._41 + _this._32 * scale.y * _this._42 + _this._33 * scale.z * _this._43 + _this._34 * _this._44;
    var childScale._41 = _this._41 * scale.x * _this._11 + _this._42 * scale.y * _this._12 + _this._43 * scale.z * _this._13 + _this._44 * _this._14;
    var childScale._42 = _this._41 * scale.x * _this._21 + _this._42 * scale.y * _this._22 + _this._43 * scale.z * _this._23 + _this._44 * _this._24;
    var childScale._43 = _this._41 * scale.x * _this._31 + _this._42 * scale.y * _this._32 + _this._43 * scale.z * _this._33 + _this._44 * _this._34;
    var childScale._44 = _this._41 * scale.x * _this._41 + _this._42 * scale.y * _this._42 + _this._43 * scale.z * _this._43 + _this._44 * _this._44;
    return new shiro.physics.math.Vec3Impl@1637(childScale._11, childScale._22, childScale._33);
  }
}

