// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene._Batcher.MeshInstance {
  var relPos: h3d.MatrixImpl;
  var batchID: Int;
  var subMeshID: Int;
  var materials: hl.types.ArrayObj;

  static function __constructor__(relPos: h3d.scene._Batcher.MeshInstance, batchID: h3d.MatrixImpl, subMeshID: Int, materials: Int, _: hl.types.ArrayObj) {
    this.relPos = relPos;
    this.batchID = batchID;
    this.subMeshID = subMeshID;
    this.materials = materials;
  }
}

