// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.impl.ShaderRegisters {
  var globals: Int;
  var params: Int;
  var buffers: Int;
  var cbvCount: Int;
  var storageCount: Int;
  var textures: Int;
  var samplers: Int;
  var texturesCount: Int;
  var texturesTypes: hl.types.ArrayObj;
  var bufferTypes: hl.types.ArrayObj;
  var bufferStrides: hl.types.ArrayBytes_Int;
  var srv: other;
  var samplersView: other;
  var lastHeapCount: Int;
  var lastTextures: hl.types.ArrayObj;
  var lastTexturesBits: hl.types.ArrayBytes_Int;

  static function __constructor__(_: h3d.impl.ShaderRegisters) {
    // alloc_bytes@14396
    // allocI32@53
    this.lastTexturesBits = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.lastTextures = <none>(alloc_array([missing expr], 0));
  }
}

