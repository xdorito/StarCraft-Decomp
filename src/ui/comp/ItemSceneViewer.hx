// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.ItemSceneViewer extends ui.comp.Element {
  var item: st.ItemBase;
  var zoom: Float;
  var obj: h3d.scene.Object;
  var keepFx: Bool;
  var minFov: Float;
  var maxFov: Float;
  var rotationMode: other;
  var prevYaw: Float;
  var prevPitch: Float;
  var camDist: Float;
  var logo: h2d.Bitmap;
  var scene: ui.comp.Scene;
  static var yaw: Float;
  static var pitch: Float;
  static var targetFov: Float;
  static var lastItemKind: <none>;
  static var ref: domkit.CompItemSceneViewer;

  static function getTile(data: other): h2d.Tile {
    // fromData@15698
    var view = fromData(data);
    var scene = view.scene.scene.s3d;
    view.scene.scene.s3d.ctx.useReverseDepth = $Main.PREFS.reverseDepth;
    // syncOnly@3977
    scene.syncOnly(0);
    var size = if (data.texSize != null) {
      data.texSize;
    } else {
      512;
    };
    [missing expr][0] = [unknown enum variant];
    var tex = new h3d.mat.Texture@340(size, size, [missing expr], null);
    var engine = h3d.$Engine.CURRENT;
    if (view != null) {
      if (view.parent != null) {
        view.parent.visible(view);
      }
    }
    tex = new h3d.mat.Texture@340();
    return [missing expr];
  }

  static function __constructor__(item: ui.comp.ItemSceneViewer, keepFx: st.ItemBase, parent: other, _: h2d.Object) {
    if (keepFx == null) {
    }
    this.rotationMode = [unknown enum variant];
    this.zoom = 1;
    this.keepFx = false;
    // __constructor__@8666
    __constructor__(this, parent);
    this.logo = null;
    this.scene = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("item-scene-viewer", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("item-scene-viewer", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "brand"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("bitmap", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "logo"});
    this.logo = tmp2.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("scene", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "scene"});
    this.scene = tmp3.obj;
    // initScene@15668
    this.initScene();
    // initCamera@15669
    this.initCamera();
    // set_item@15675
  }

  static function fromData(data: other): ui.comp.ItemSceneViewer {
    if (data.keepFx != null) {
    }
    if (data.keepFx) {
    }
    if (data.yaw != null) {
    }
    // setYaw@15679
    new ui.comp.ItemSceneViewer@2915(data.item, false, null).setYaw($Const.ItemGenYaw * 3.141592653589793 / 180);
    if (data.pitch != null) {
    }
    // setPitch@15680
    new ui.comp.ItemSceneViewer@2915(data.item, false, null).setPitch($Const.ItemGenPitch * 3.141592653589793 / 180);
    var itemObj = if (new ui.comp.ItemSceneViewer@2915(data.item, false, null).obj.children.length <= 0) {
      null;
    } else {
      new ui.comp.ItemSceneViewer@2915(data.item, false, null).obj.children.array[0];
    };
    if (data.rotationMode != null) {
      // set_rotationMode@15673
    }
    if (data.camDist != null) {
      // setCamDist@15681
      new ui.comp.ItemSceneViewer@2915(data.item, false, null).setCamDist(data.camDist);
    }
    if (data.camTargetOffset != null) {
      // offsetCameraTarget@15671
      new ui.comp.ItemSceneViewer@2915(data.item, false, null).offsetCameraTarget(data.camTargetOffset.x, data.camTargetOffset.y, data.camTargetOffset.z);
    }
    if (data.objectOffset != null) {
      // offsetObject@15672
      new ui.comp.ItemSceneViewer@2915(data.item, false, null).offsetObject(data.objectOffset.x, data.objectOffset.y, data.objectOffset.z);
    }
    if (data.primaryColor != null) {
      // applyMaterialColor@21711
      applyMaterialColor(itemObj, data.primaryColor, null);
    }
    if (data.secondaryColor != null) {
      // applyMaterialColor@21711
      applyMaterialColor(itemObj, data.secondaryColor, true);
    }
    if (data.customMaterial != null) {
      // applyCustomMaterial@21710
      applyCustomMaterial(itemObj, data.customMaterial);
    }
    if (data.trailKind != null) {
      // get@532
      var trailInfo = $Data.custo.byId.get(data.trailKind);
      // applyEngineColors@23382
      applyEngineColors(itemObj, trailInfo);
      // closure : <none>@24359
      // findAll@3898
      var trails = itemObj.findAll((c: h3d.scene.Object) -> {
        // check@14
        if (hrt.prefab.l3d.$TrailObj.check(c)) {
        }
        return null;
      }, null);
      while (trails.length > 0) {
        if (trails.length <= 0) {
          var t = null;
        }
        t = trails.array[0];
        0++;
        // setConstantSpeed@6229
        t.setConstantSpeed(-100, 0, 0);
        var i = 0;
        while (100 > i) {
          i++;
          // update@6247
          t.update(0.1);
        }
      }
    }
    return new ui.comp.ItemSceneViewer@2915(data.item, false, null);
  }

  static function autoScale(obj: h3d.scene.Object, maxLength: other) {
    if (maxLength == null) {
      maxLength = $Const.ItemViewerMaxLength;
    }
    // getBounds@3903
    var bounds = obj.getBounds(null, obj);
    // math_sqrt@15808
    var radius = math_sqrt(bounds.xMax - bounds.xMin * bounds.xMax - bounds.xMin + bounds.yMax - bounds.yMin * bounds.yMax - bounds.yMin + bounds.zMax - bounds.zMin * bounds.zMax - bounds.zMin) * 0.5;
    var scale = 0;
    scale = 1;
    scale = maxLength / radius;
    scale = 1;
    if (obj.scaleX != scale) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.scaleX = scale;
    if (obj.scaleY != scale) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.scaleY = scale;
    if (obj.scaleZ != scale) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.scaleZ = scale;
    if (true) {
      obj.flags = obj.flags || 1;
    } else {
      obj.flags = obj.flags && 1 ^ -1;
    }
    if (true) {
      if (obj.flags && 131072 != 0) {
        obj.flags = obj.flags || 262144;
      }
    }
  }

  static function fitToSphere(cam: h3d.Camera, bounds: h3d.col.Bounds) {
    // math_sqrt@15808
    var boundingSphereRadius = math_sqrt(bounds.xMax - bounds.xMin * bounds.xMax - bounds.xMin + bounds.yMax - bounds.yMin * bounds.yMax - bounds.yMin + bounds.zMax - bounds.zMin * bounds.zMax - bounds.zMin) * 0.5;
    // math_sin@16701
    var dist = boundingSphereRadius / math_sin(cam.fovY * 0.5 * 3.141592653589793 / 180);
    dist = 5;
    var c.x = bounds.xMin + bounds.xMax * 0.5;
    var c.y = bounds.yMin + bounds.yMax * 0.5;
    var c.z = bounds.zMin + bounds.zMax * 0.5;
    cam.target.x = c.x;
    cam.target.y = c.y;
    cam.target.z = c.z;
    // math_sqrt@15808
    var p.x = cam.target.x - cam.pos.x * 1 / math_sqrt(0) * dist;
    var p.y = cam.target.y - cam.pos.y * 1 / math_sqrt(0) * dist;
    var p.z = cam.target.z - cam.pos.z * 1 / math_sqrt(0) * dist;
    cam.pos.x = cam.target.x + p.x;
    cam.pos.y = cam.target.y + p.y;
    cam.pos.z = cam.target.z + p.z;
    // update@4123
    cam.update();
  }

  function initScene() {
    // loadCache@11798
    // setLighting@15688
    this.scene.setLighting(get_loader().loadCache("prefabs/lighting/encyclopedia.prefab", hrt.prefab.$Resource));
    // set_draggable@8645
    // closure : onSceneUpdateDrag@15677
    this.scene.onUpdateDrag = this.onSceneUpdateDrag;
    // closure : <none>@24360
    this.scene.interactive.onWheel = this.<none>;
  }

  function initCamera() {
    // loadCache@11798
    var prefab = get_loader().loadCache("prefabs/lighting/encyclopedia.prefab", hrt.prefab.$Resource).reloadedVersion();
    if (prefab == null) {
      return;
    }
    var cam = this.scene.scene.s3d.camera;
    // get@4782
    var pcam = prefab.get(hrt.prefab.l3d.$Camera, null);
    // applyTo@13370
    pcam.applyTo(cam);
    cam.pos.x = 1;
    cam.pos.y = 0;
    cam.pos.z = 0;
    cam.target.x = 0;
    cam.target.y = 0;
    cam.target.z = 0;
    // update@4123
    cam.update();
    this.minFov = cam.fovY / 2;
    this.maxFov = cam.fovY;
    ui.comp.$ItemSceneViewer.targetFov = this.maxFov;
  }

  function resetCamera() {
    ui.comp.$ItemSceneViewer.yaw = -0.5235987755982988;
    ui.comp.$ItemSceneViewer.pitch = 0.6108652381980153;
  }

  function offsetCameraTarget(y: Float, z: Float, _: Float) {
    this.scene.scene.s3d.camera.target.x = this.scene.scene.s3d.camera.target.x + x;
    this.scene.scene.s3d.camera.target.y = this.scene.scene.s3d.camera.target.y + y;
    this.scene.scene.s3d.camera.target.z = this.scene.scene.s3d.camera.target.z + z;
    // updateCameraPosition@15683
    this.updateCameraPosition();
  }

  function offsetObject(y: Float, z: Float, _: Float) {
    var itemObj = if (this.obj.children.length <= 0) {
      null;
    } else {
      this.obj.children.array[0];
    };
    if (itemObj.x != itemObj.x + x) {
      if (true) {
        itemObj.flags = itemObj.flags || 1;
      } else {
        itemObj.flags = itemObj.flags && 1 ^ -1;
      }
      if (true) {
        if (itemObj.flags && 131072 != 0) {
          itemObj.flags = itemObj.flags || 262144;
        }
      }
    }
    itemObj.x = itemObj.x + x;
    if (itemObj.y != itemObj.y + y) {
      if (true) {
        itemObj.flags = itemObj.flags || 1;
      } else {
        itemObj.flags = itemObj.flags && 1 ^ -1;
      }
      if (true) {
        if (itemObj.flags && 131072 != 0) {
          itemObj.flags = itemObj.flags || 262144;
        }
      }
    }
    itemObj.y = itemObj.y + y;
    if (itemObj.z != itemObj.z + z) {
      if (true) {
        itemObj.flags = itemObj.flags || 1;
      } else {
        itemObj.flags = itemObj.flags && 1 ^ -1;
      }
      if (true) {
        if (itemObj.flags && 131072 != 0) {
          itemObj.flags = itemObj.flags || 262144;
        }
      }
    }
    itemObj.z = itemObj.z + z;
  }

  function set_rotationMode(_: other): other {
    if (this.rotationMode == v) {
      return v;
    }
    this.rotationMode = v;
    if (v == [unknown enum variant]) {
      if (this.obj != null) {
        // setRotation@3948
        this.obj.setRotation(0, 0, 0);
      }
    }
    // updateRotation@15682
    this.updateRotation();
    return v;
  }

  function set_zoom(_: Float): Float {
    if (this.obj.scaleX != v) {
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
    this.obj.scaleX = v;
    if (this.obj.scaleY != v) {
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
    this.obj.scaleY = v;
    if (this.obj.scaleZ != v) {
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
    this.obj.scaleZ = v;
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
    return v;
  }

  function set_item(_: st.ItemBase): st.ItemBase {
    if (item == null) {
    }
    if (this.item != null) {
      if (item != null) {
      }
    }
    if (null) {
      return item;
    }
    this.item = item;
    if (this.obj != null) {
      if (this.obj != null) {
        if (this.obj.parent != null) {
          // removeChild@3915
          this.obj.parent.removeChild(this.obj);
        }
      }
    }
    // set_visible@3102
    if (item == null) {
      return null;
    }
    // getInfo@6670
    var inf = item.getInfo();
    var kind = inf.id;
    if (ui.comp.$ItemSceneViewer.lastItemKind != kind) {
      ui.comp.$ItemSceneViewer.lastItemKind = kind;
      // resetCamera@15670
      this.resetCamera();
    }
    var o = new gfx.ItemObject@16082(item, null, this.keepFx, null);
    o = new gfx.ItemObject@16082(null);
    this.obj = new h3d.scene.Object@653(this.scene.scene.s3d);
    // addChild@3909
    this.obj.addChild(o);
    if (inf.visual.brandLogo != null) {
      // set_visible@3102
      // getTile@13707
      // set_tile@10266
    }
    // isType@6650
    if (item.isType("Building")) {
      // isType@6650
    }
    var isBuilding = if (!item.isType("BaseBuilding_Deco")) {
      true;
    } else {
      false;
    };
    // getBounds@3903
    var b = o.getBounds(null, null);
    if (isBuilding) {
      b.zMin = 0;
      var sh = new shaders.utils.HeightAlphaKill@16083();
      sh.constModified = true;
      sh.LOCAL_POSITION__ = false;
      while (this.obj.children(null, null).length > 0) {
        if (this.obj.children(null, null).length <= 0) {
          var m = null;
        }
        m = this.obj.children(null, null).array[0];
        0++;
        // addShader@3472
      }
    }
    b.zMin = 0;
    var c.x = b.xMin + b.xMax * 0.5;
    var c.y = b.yMin + b.yMax * 0.5;
    var c.z = b.zMin + b.zMax * 0.5;
    if (o.x != o.x - c.x) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.x = o.x - c.x;
    if (o.y != o.y - c.y) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.y = o.y - c.y;
    if (o.z != o.z - b.zMin) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.z = o.z - b.zMin;
    // getBounds@3903
    var bounds = this.obj.getBounds(null, this.obj);
    if (isBuilding) {
      bounds.zMin = 0;
    }
    // fitToSphere@15701
    fitToSphere(this.scene.scene.s3d.camera, bounds);
    // math_sqrt@15808
    this.camDist = math_sqrt(this.scene.scene.s3d.camera.target.x - this.scene.scene.s3d.camera.pos.x * this.scene.scene.s3d.camera.target.x - this.scene.scene.s3d.camera.pos.x + this.scene.scene.s3d.camera.target.y - this.scene.scene.s3d.camera.pos.y * this.scene.scene.s3d.camera.target.y - this.scene.scene.s3d.camera.pos.y + this.scene.scene.s3d.camera.target.z - this.scene.scene.s3d.camera.pos.z * this.scene.scene.s3d.camera.target.z - this.scene.scene.s3d.camera.pos.z);
    return item;
  }

  function setObject(_: h3d.scene.Object) {
    // set_visible@3102
    if (this.obj == null) {
      this.obj = new h3d.scene.Object@653(null);
    }
    // removeChildren@3916
    this.obj.removeChildren();
    if (o == null) {
      return;
    }
    // addChild@3909
    this.obj.addChild(o);
    if (this.rotationMode == [unknown enum variant]) {
      // setRotation@3948
      this.obj.setRotation(0, 0, ui.comp.$ItemSceneViewer.yaw);
    }
    // autoScale@15700
    autoScale(o, null);
    if (o.x != 0) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.x = 0;
    if (o.y != 0) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.y = 0;
    if (o.z != 0) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.z = 0;
    // getBounds@3903
    var b = o.getBounds(null, null);
    var c.x = b.xMin + b.xMax * 0.5;
    var c.y = b.yMin + b.yMax * 0.5;
    var c.z = b.zMin + b.zMax * 0.5;
    if (o.x != o.x - c.x) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.x = o.x - c.x;
    if (o.y != o.y - c.y) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.y = o.y - c.y;
    if (o.z != o.z - b.zMin) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.z = o.z - b.zMin;
    // addChild@3909
    this.scene.scene.s3d.addChild(this.obj);
    // getBounds@3903
    // fitToSphere@15701
    fitToSphere(this.scene.scene.s3d.camera, this.obj.getBounds(null, this.obj));
    // math_sqrt@15808
    this.camDist = math_sqrt(this.scene.scene.s3d.camera.target.x - this.scene.scene.s3d.camera.pos.x * this.scene.scene.s3d.camera.target.x - this.scene.scene.s3d.camera.pos.x + this.scene.scene.s3d.camera.target.y - this.scene.scene.s3d.camera.pos.y * this.scene.scene.s3d.camera.target.y - this.scene.scene.s3d.camera.pos.y + this.scene.scene.s3d.camera.target.z - this.scene.scene.s3d.camera.pos.z * this.scene.scene.s3d.camera.target.z - this.scene.scene.s3d.camera.pos.z);
  }

  function onSceneUpdateDrag(globalPos: h2d.col.PointImpl, _: h2d.col.PointImpl) {
    var radPerPixel = $Const.SceneViewerDragRotationSpeed * 3.141592653589793 / 180;
    ui.comp.$ItemSceneViewer.pitch = ui.comp.$ItemSceneViewer.pitch + delta.y * radPerPixel;
    ui.comp.$ItemSceneViewer.yaw = ui.comp.$ItemSceneViewer.yaw - delta.x * radPerPixel;
    if (this.item != null) {
      // get_type@1433
    }
    if (null != null) {
    }
    var minPitch = -89 * 3.141592653589793 / 180;
    var maxPitch = 1.5533430342749535;
    ui.comp.$ItemSceneViewer.pitch = ui.comp.$ItemSceneViewer.pitch;
    ui.comp.$ItemSceneViewer.yaw = ui.comp.$ItemSceneViewer.yaw % 6.283185307179586 - 6.283185307179586 + 6.283185307179586;
  }

  function sync(_: h2d.RenderContext) {
    // sync@8661
    this.sync(ctx);
    var cam = this.scene.scene.s3d.camera;
    // math_pow@620
    cam.fovY = cam.fovY + 1 - math_pow($Const.CameraZoomLag, ctx.elapsedTime * hxd.$Timer.wantedFPS) * ui.comp.$ItemSceneViewer.targetFov - cam.fovY;
    if (this.prevYaw != ui.comp.$ItemSceneViewer.yaw) {
      this.prevYaw = ui.comp.$ItemSceneViewer.yaw;
      // updateRotation@15682
      this.updateRotation();
    }
    if (this.prevPitch != ui.comp.$ItemSceneViewer.pitch) {
      this.prevPitch = ui.comp.$ItemSceneViewer.pitch;
      // updateCameraPosition@15683
      this.updateCameraPosition();
    }
  }

  function setYaw(_: Float) {
    ui.comp.$ItemSceneViewer.yaw = v;
    // updateRotation@15682
    this.updateRotation();
  }

  function setPitch(_: Float) {
    ui.comp.$ItemSceneViewer.pitch = v;
    // updateCameraPosition@15683
    this.updateCameraPosition();
  }

  function setCamDist(_: Float) {
    this.camDist = v;
    // updateCameraPosition@15683
    this.updateCameraPosition();
  }

  function updateRotation() {
    if (this.rotationMode == [unknown enum variant]) {
      if (this.obj != null) {
        // setRotation@3948
        this.obj.setRotation(0, 0, ui.comp.$ItemSceneViewer.yaw);
      }
    } else {
      // updateCameraPosition@15683
      this.updateCameraPosition();
    }
  }

  function updateCameraPosition() {
    var cam = this.scene.scene.s3d.camera;
    // math_cos@16700
    var px = math_cos(ui.comp.$ItemSceneViewer.pitch) * this.camDist;
    var py = 0;
    // math_sin@16701
    var pz = math_sin(ui.comp.$ItemSceneViewer.pitch) * this.camDist;
    if (this.rotationMode == [unknown enum variant]) {
      var d = px;
      // math_cos@16700
      px = d * math_cos(-ui.comp.$ItemSceneViewer.yaw);
      // math_sin@16701
      py = d * math_sin(-ui.comp.$ItemSceneViewer.yaw);
    }
    cam.pos.x = cam.target.x + px;
    cam.pos.y = cam.target.y + py;
    cam.pos.z = cam.target.z + pz;
  }
}

class ui.comp.$ItemSceneViewer extends hl.Class {
  var yaw: Float;
  var pitch: Float;
  var targetFov: Float;
  var lastItemKind: <none>;
  var ref: domkit.CompItemSceneViewer;

  dynamic function getTile(): h2d.Tile {
    // fromData@15698
    var view = fromData(data);
    var scene = view.scene.scene.s3d;
    view.scene.scene.s3d.ctx.useReverseDepth = $Main.PREFS.reverseDepth;
    // syncOnly@3977
    scene.syncOnly(0);
    var size = if (data.texSize != null) {
      data.texSize;
    } else {
      512;
    };
    [missing expr][0] = [unknown enum variant];
    var tex = new h3d.mat.Texture@340(size, size, [missing expr], null);
    var engine = h3d.$Engine.CURRENT;
    if (view != null) {
      if (view.parent != null) {
        view.parent.visible(view);
      }
    }
    tex = new h3d.mat.Texture@340();
    return [missing expr];
  }

  dynamic function __constructor__(keepFx: st.ItemBase, parent: other, _: h2d.Object) {
    if (keepFx == null) {
    }
    this.rotationMode = [unknown enum variant];
    this.zoom = 1;
    this.keepFx = false;
    // __constructor__@8666
    __constructor__(this, parent);
    this.logo = null;
    this.scene = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("item-scene-viewer", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("item-scene-viewer", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "brand"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("bitmap", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "logo"});
    this.logo = tmp2.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("scene", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "scene"});
    this.scene = tmp3.obj;
    // initScene@15668
    this.initScene();
    // initCamera@15669
    this.initCamera();
    // set_item@15675
  }

  dynamic function fromData(): ui.comp.ItemSceneViewer {
    if (data.keepFx != null) {
    }
    if (data.keepFx) {
    }
    if (data.yaw != null) {
    }
    // setYaw@15679
    new ui.comp.ItemSceneViewer@2915(data.item, false, null).setYaw($Const.ItemGenYaw * 3.141592653589793 / 180);
    if (data.pitch != null) {
    }
    // setPitch@15680
    new ui.comp.ItemSceneViewer@2915(data.item, false, null).setPitch($Const.ItemGenPitch * 3.141592653589793 / 180);
    var itemObj = if (new ui.comp.ItemSceneViewer@2915(data.item, false, null).obj.children.length <= 0) {
      null;
    } else {
      new ui.comp.ItemSceneViewer@2915(data.item, false, null).obj.children.array[0];
    };
    if (data.rotationMode != null) {
      // set_rotationMode@15673
    }
    if (data.camDist != null) {
      // setCamDist@15681
      new ui.comp.ItemSceneViewer@2915(data.item, false, null).setCamDist(data.camDist);
    }
    if (data.camTargetOffset != null) {
      // offsetCameraTarget@15671
      new ui.comp.ItemSceneViewer@2915(data.item, false, null).offsetCameraTarget(data.camTargetOffset.x, data.camTargetOffset.y, data.camTargetOffset.z);
    }
    if (data.objectOffset != null) {
      // offsetObject@15672
      new ui.comp.ItemSceneViewer@2915(data.item, false, null).offsetObject(data.objectOffset.x, data.objectOffset.y, data.objectOffset.z);
    }
    if (data.primaryColor != null) {
      // applyMaterialColor@21711
      applyMaterialColor(itemObj, data.primaryColor, null);
    }
    if (data.secondaryColor != null) {
      // applyMaterialColor@21711
      applyMaterialColor(itemObj, data.secondaryColor, true);
    }
    if (data.customMaterial != null) {
      // applyCustomMaterial@21710
      applyCustomMaterial(itemObj, data.customMaterial);
    }
    if (data.trailKind != null) {
      // get@532
      var trailInfo = $Data.custo.byId.get(data.trailKind);
      // applyEngineColors@23382
      applyEngineColors(itemObj, trailInfo);
      // closure : <none>@24359
      // findAll@3898
      var trails = itemObj.findAll((c: h3d.scene.Object) -> {
        // check@14
        if (hrt.prefab.l3d.$TrailObj.check(c)) {
        }
        return null;
      }, null);
      while (trails.length > 0) {
        if (trails.length <= 0) {
          var t = null;
        }
        t = trails.array[0];
        0++;
        // setConstantSpeed@6229
        t.setConstantSpeed(-100, 0, 0);
        var i = 0;
        while (100 > i) {
          i++;
          // update@6247
          t.update(0.1);
        }
      }
    }
    return new ui.comp.ItemSceneViewer@2915(data.item, false, null);
  }

  dynamic function autoScale(maxLength: other) {
    if (maxLength == null) {
      maxLength = $Const.ItemViewerMaxLength;
    }
    // getBounds@3903
    var bounds = obj.getBounds(null, obj);
    // math_sqrt@15808
    var radius = math_sqrt(bounds.xMax - bounds.xMin * bounds.xMax - bounds.xMin + bounds.yMax - bounds.yMin * bounds.yMax - bounds.yMin + bounds.zMax - bounds.zMin * bounds.zMax - bounds.zMin) * 0.5;
    var scale = 0;
    scale = 1;
    scale = maxLength / radius;
    scale = 1;
    if (obj.scaleX != scale) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.scaleX = scale;
    if (obj.scaleY != scale) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.scaleY = scale;
    if (obj.scaleZ != scale) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.scaleZ = scale;
    if (true) {
      obj.flags = obj.flags || 1;
    } else {
      obj.flags = obj.flags && 1 ^ -1;
    }
    if (true) {
      if (obj.flags && 131072 != 0) {
        obj.flags = obj.flags || 262144;
      }
    }
  }

  dynamic function fitToSphere(bounds: h3d.col.Bounds) {
    // math_sqrt@15808
    var boundingSphereRadius = math_sqrt(bounds.xMax - bounds.xMin * bounds.xMax - bounds.xMin + bounds.yMax - bounds.yMin * bounds.yMax - bounds.yMin + bounds.zMax - bounds.zMin * bounds.zMax - bounds.zMin) * 0.5;
    // math_sin@16701
    var dist = boundingSphereRadius / math_sin(cam.fovY * 0.5 * 3.141592653589793 / 180);
    dist = 5;
    var c.x = bounds.xMin + bounds.xMax * 0.5;
    var c.y = bounds.yMin + bounds.yMax * 0.5;
    var c.z = bounds.zMin + bounds.zMax * 0.5;
    cam.target.x = c.x;
    cam.target.y = c.y;
    cam.target.z = c.z;
    // math_sqrt@15808
    var p.x = cam.target.x - cam.pos.x * 1 / math_sqrt(0) * dist;
    var p.y = cam.target.y - cam.pos.y * 1 / math_sqrt(0) * dist;
    var p.z = cam.target.z - cam.pos.z * 1 / math_sqrt(0) * dist;
    cam.pos.x = cam.target.x + p.x;
    cam.pos.y = cam.target.y + p.y;
    cam.pos.z = cam.target.z + p.z;
    // update@4123
    cam.update();
  }
}

static function <none>(c: h3d.scene.Object): hrt.prefab.l3d.TrailObj {
  // check@14
  if (hrt.prefab.l3d.$TrailObj.check(c)) {
  }
  return null;
}

static function <none>(event: ui.comp.ItemSceneViewer, _: hxd.Event) {
  var k = 1.1;
  ui.comp.$ItemSceneViewer.targetFov = ui.comp.$ItemSceneViewer.targetFov * k;
  ui.comp.$ItemSceneViewer.targetFov = ui.comp.$ItemSceneViewer.targetFov / k;
  ui.comp.$ItemSceneViewer.targetFov = ui.comp.$ItemSceneViewer.targetFov;
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.ItemSceneViewer {
  return new ui.comp.ItemSceneViewer@2915(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

