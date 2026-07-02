// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.math._Mat.Mat_Impl_ {

  static function toHeaps(this: other): h3d.MatrixImpl {
    var m = new h3d.MatrixImpl@649();
    m._11 = this._11;
    m._12 = this._12;
    m._13 = this._13;
    m._14 = this._14;
    m._21 = this._21;
    m._22 = this._22;
    m._23 = this._23;
    m._24 = this._24;
    m._31 = this._31;
    m._32 = this._32;
    m._33 = this._33;
    m._34 = this._34;
    m._41 = this._41;
    m._42 = this._42;
    m._43 = this._43;
    m._44 = this._44;
    return m;
  }

  static function identity(): other {
    var m = new shiro.physics.math.MatImpl@1994();
    m._11 = 1;
    m._12 = 0;
    m._13 = 0;
    m._14 = 0;
    m._21 = 0;
    m._22 = 1;
    m._23 = 0;
    m._24 = 0;
    m._31 = 0;
    m._32 = 0;
    m._33 = 1;
    m._34 = 0;
    m._41 = 0;
    m._42 = 0;
    m._43 = 0;
    m._44 = 1;
    return m;
  }

  static function multiplied(this: other, m: other): other {
    var mout = new shiro.physics.math.MatImpl@1994();
    mout._11 = this._11 * m._11 + this._12 * m._21 + this._13 * m._31 + this._14 * m._41;
    mout._12 = this._11 * m._12 + this._12 * m._22 + this._13 * m._32 + this._14 * m._42;
    mout._13 = this._11 * m._13 + this._12 * m._23 + this._13 * m._33 + this._14 * m._43;
    mout._14 = this._11 * m._14 + this._12 * m._24 + this._13 * m._34 + this._14 * m._44;
    mout._21 = this._21 * m._11 + this._22 * m._21 + this._23 * m._31 + this._24 * m._41;
    mout._22 = this._21 * m._12 + this._22 * m._22 + this._23 * m._32 + this._24 * m._42;
    mout._23 = this._21 * m._13 + this._22 * m._23 + this._23 * m._33 + this._24 * m._43;
    mout._24 = this._21 * m._14 + this._22 * m._24 + this._23 * m._34 + this._24 * m._44;
    mout._31 = this._31 * m._11 + this._32 * m._21 + this._33 * m._31 + this._34 * m._41;
    mout._32 = this._31 * m._12 + this._32 * m._22 + this._33 * m._32 + this._34 * m._42;
    mout._33 = this._31 * m._13 + this._32 * m._23 + this._33 * m._33 + this._34 * m._43;
    mout._34 = this._31 * m._14 + this._32 * m._24 + this._33 * m._34 + this._34 * m._44;
    mout._41 = this._41 * m._11 + this._42 * m._21 + this._43 * m._31 + this._44 * m._41;
    mout._42 = this._41 * m._12 + this._42 * m._22 + this._43 * m._32 + this._44 * m._42;
    mout._43 = this._41 * m._13 + this._42 * m._23 + this._43 * m._33 + this._44 * m._43;
    mout._44 = this._41 * m._14 + this._42 * m._24 + this._43 * m._34 + this._44 * m._44;
    return mout;
  }

  static function _hx_new(): other {
    return new shiro.physics.math.MatImpl@1994();
  }

  static function fromHeaps(m: h3d.MatrixImpl): other {
    var mat = new shiro.physics.math.MatImpl@1994();
    mat._11 = m._11;
    mat._12 = m._12;
    mat._13 = m._13;
    mat._14 = m._14;
    mat._21 = m._21;
    mat._22 = m._22;
    mat._23 = m._23;
    mat._24 = m._24;
    mat._31 = m._31;
    mat._32 = m._32;
    mat._33 = m._33;
    mat._34 = m._34;
    mat._41 = m._41;
    mat._42 = m._42;
    mat._43 = m._43;
    mat._44 = m._44;
    return mat;
  }
}

