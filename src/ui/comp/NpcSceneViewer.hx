// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$NpcSceneViewer extends hl.Class {
  var ref: domkit.CompNpcSceneViewer;

  dynamic function __constructor__(parent: prefab.Npc, _: h2d.Object) {
    this.yaw = 0;
    // __constructor__@8666
    __constructor__(this, parent);
    this.scene = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("npc-scene-viewer", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("npc-scene-viewer", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("scene", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "scene"});
    this.scene = tmp1.obj;
    // loadCache@11798
    // setLighting@15688
    this.scene.setLighting(get_loader().loadCache("prefabs/lighting/encyclopedia.prefab", hrt.prefab.$Resource));
    // set_draggable@8645
    // closure : onSceneUpdateDrag@22178
    this.scene.onUpdateDrag = this.onSceneUpdateDrag;
    if (prefab == null) {
      return;
    }
    // make@14442
    var p = prefab.make(null);
    this.obj = p.obj;
    if (this.obj.x != 0) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.x = 0;
    if (this.obj.y != 0) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.y = 0;
    if (this.obj.z != -0.87) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.z = -0.87;
    // addChild@3909
    this.scene.scene.s3d.addChild(this.obj);
    // get_game@8357
    // loadCache@11798
    // loadAnimation@13677
    var anim = this.get_game().cache.loadAnimation(get_loader().loadCache("assets/Characters/Anims/Anim_Idle.fbx", hxd.res.$Model), null, null);
    // playAnimation@10357
    var cam = this.scene.scene.s3d.camera;
    cam.pos.x = 4.5;
    cam.pos.y = 0;
    cam.pos.z = 0;
    cam.target.x = 0;
    cam.target.y = 0;
    cam.target.z = 0;
  }
}

class ui.comp.NpcSceneViewer extends ui.comp.Element {
  var obj: prefab.NpcObject;
  var yaw: Float;
  var scene: ui.comp.Scene;
  static var ref: domkit.CompNpcSceneViewer;

  static function __constructor__(prefab: ui.comp.NpcSceneViewer, parent: prefab.Npc, _: h2d.Object) {
    this.yaw = 0;
    // __constructor__@8666
    __constructor__(this, parent);
    this.scene = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("npc-scene-viewer", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("npc-scene-viewer", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("scene", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "scene"});
    this.scene = tmp1.obj;
    // loadCache@11798
    // setLighting@15688
    this.scene.setLighting(get_loader().loadCache("prefabs/lighting/encyclopedia.prefab", hrt.prefab.$Resource));
    // set_draggable@8645
    // closure : onSceneUpdateDrag@22178
    this.scene.onUpdateDrag = this.onSceneUpdateDrag;
    if (prefab == null) {
      return;
    }
    // make@14442
    var p = prefab.make(null);
    this.obj = p.obj;
    if (this.obj.x != 0) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.x = 0;
    if (this.obj.y != 0) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.y = 0;
    if (this.obj.z != -0.87) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.z = -0.87;
    // addChild@3909
    this.scene.scene.s3d.addChild(this.obj);
    // get_game@8357
    // loadCache@11798
    // loadAnimation@13677
    var anim = this.get_game().cache.loadAnimation(get_loader().loadCache("assets/Characters/Anims/Anim_Idle.fbx", hxd.res.$Model), null, null);
    // playAnimation@10357
    var cam = this.scene.scene.s3d.camera;
    cam.pos.x = 4.5;
    cam.pos.y = 0;
    cam.pos.z = 0;
    cam.target.x = 0;
    cam.target.y = 0;
    cam.target.z = 0;
  }

  function set_showHelmet(_: Bool): Bool {
    if (this.obj != null) {
      // set_showHelmet@10352
      return this.obj.set_showHelmet(b);
    }
    return null;
  }

  function set_showGear(_: Bool): Bool {
    if (this.obj != null) {
      // set_showGear@10353
      return this.obj.set_showGear(b);
    }
    return null;
  }

  function set_showWatch(_: Bool): Bool {
    if (this.obj != null) {
      // set_showWatch@10354
      return this.obj.set_showWatch(b);
    }
    return null;
  }

  function sync(_: h2d.RenderContext) {
    // sync@8661
    this.sync(ctx);
    if (this.obj != null) {
      // setRotation@3948
      this.obj.setRotation(0, 0, this.yaw);
    }
  }

  function onSceneUpdateDrag(globalPos: h2d.col.PointImpl, _: h2d.col.PointImpl) {
    var radPerPixel = $Const.SceneViewerDragRotationSpeed * 3.141592653589793 / 180;
    this.yaw = this.yaw - delta.x * radPerPixel;
    this.yaw = this.yaw - delta.x * radPerPixel % 6.283185307179586 - 6.283185307179586 + 6.283185307179586;
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.NpcSceneViewer {
  return new ui.comp.NpcSceneViewer@14017(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

