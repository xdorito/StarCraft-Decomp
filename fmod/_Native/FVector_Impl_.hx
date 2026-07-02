// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class fmod._Native.FVector_Impl_ {

  static function toVector(this: other): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x, -this.z, this.y);
  }

  static function _hx_new(x: other, y: other, z: other): other {
    return new fmod.FVectorImpl@8955(x, y, z);
  }

  static function fromVector(vector: h3d.VectorImpl): other {
    return new fmod.FVectorImpl@8955(vector.x, vector.z, -vector.y);
  }
}

