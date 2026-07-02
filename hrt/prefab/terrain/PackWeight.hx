// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.terrain.$PackWeight extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.mask__ = new hl.types.ArrayObj@45();
    this.weightCount__ = 0;
    // __constructor__@6575
    __constructor__(this);
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = new h3d.Vector4Impl@323(1, 0, 0, 0);
    alloc_array([missing expr], 4)[1] = new h3d.Vector4Impl@323(0, 1, 0, 0);
    alloc_array([missing expr], 4)[2] = new h3d.Vector4Impl@323(0, 0, 1, 0);
    alloc_array([missing expr], 4)[3] = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.mask__ = new hl.types.ArrayObj@45();
  }
}

