// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.MeshSprayObject extends hrt.prefab.l3d.SprayObject {
  var batches: hl.types.ArrayObj;
  var batchesMap: haxe.ds.IntMap;

  static function __constructor__(spray: hrt.prefab.l3d.MeshSprayObject, parent: hrt.prefab.l3d.Spray, _: h3d.scene.Object) {
    this.batchesMap = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.batches = <none>(alloc_array([missing expr], 0));
    // __constructor__@33406
    __constructor__(this, spray, parent);
  }
}

