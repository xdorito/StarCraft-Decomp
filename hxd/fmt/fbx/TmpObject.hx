// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.fbx.TmpObject {
  var index: Int;
  var model: other;
  var parent: hxd.fmt.fbx.TmpObject;
  var isJoint: Bool;
  var isMesh: Bool;
  var childs: hl.types.ArrayObj;
  var obj: h3d.scene.Object;
  var joint: h3d.anim.Joint;
  var skin: hxd.fmt.fbx.TmpObject;
  var rootJoints: hl.types.ArrayObj;

  static function __constructor__(_: hxd.fmt.fbx.TmpObject) {
    // alloc_array@333
    // <none>@334
    this.childs = <none>(alloc_array([missing expr], 0));
  }
}

