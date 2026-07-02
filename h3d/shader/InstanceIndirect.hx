// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.$InstanceIndirectBase extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.meshLodScale__ = 1;
    this.maxDistance__ = -1;
    this.ENABLE_DISTANCE_CLIPPING__ = false;
    this.ENABLE_LOD__ = false;
    this.ENABLE_CULLING__ = false;
    this.instanceCount__ = 0;
    this.ENABLE_COUNT_BUFFER__ = false;
    // __constructor__@3459
    __constructor__(this);
  }
}

class h3d.shader.$SubPartInstanceIndirect extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.materialCommandStart__ = new hl.types.ArrayObj@45();
    this.MATERIAL_COUNT__ = 1;
    // __constructor__@30512
    __constructor__(this);
  }
}

class h3d.shader.$InstanceIndirect extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.subPartsCount__ = 0;
    this.lodCount__ = 1;
    this.radius__ = 0;
    // __constructor__@30512
    __constructor__(this);
  }
}

