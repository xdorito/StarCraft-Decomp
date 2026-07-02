// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.Camera extends hrt.prefab.Object3D {
  var fovY: Float;
  var zFar: Float;
  var zNear: Float;
  var showFrustum: Bool;
  var ortho: Bool;
  var orthoWidth: Float;
  var preview: Bool;
  var obj: h3d.scene.Object;
  var editContext2: hrt.prefab.EditContext2;
  var beforePreviewCam: h3d.Camera;
  var g: h3d.scene.Graphics;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.l3d.Camera, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.obj = null;
    this.preview = false;
    this.ortho = false;
    this.showFrustum = false;
    this.zNear = 0.02;
    this.zFar = 200;
    this.fovY = 45;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Camera.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 23)[0] = {defaultValue: 45, hasSetter: false, meta: new dynobj@10325(), name: "fovY", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[1] = {defaultValue: 200, hasSetter: false, meta: new dynobj@10325(), name: "zFar", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[2] = {defaultValue: 0.02, hasSetter: false, meta: new dynobj@10325(), name: "zNear", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "showFrustum", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "ortho", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "orthoWidth", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 23)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 23)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 23)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[10] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[15] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 23)[16] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 23)[17] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[18] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[19] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[20] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[21] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 23)[22] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$Camera.serializablePropsFields = <none>(alloc_array([missing expr], 23));
    }
    return hrt.prefab.l3d.$Camera.serializablePropsFields;
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
  }

  function drawFrustum() {
    if (!this.showFrustum) {
      if (this.g != null) {
        if (this.g != null) {
          if (this.g.parent != null) {
            // removeChild@3915
            this.g.parent.removeChild(this.g);
          }
        }
        this.g = null;
      }
      return;
    }
    if (this.g == null) {
      this.g = new h3d.scene.Graphics@2284(this.local3d);
      this.g.name = "frustumDebug";
      // setPassName@3465
      this.g.material.passes.setPassName("debuggeom");
      this.g.flags = this.g.flags || 512;
    }
    // removeChildren@3916
    this.g.removeChildren();
    // clear@4446
    this.g.clear();
    if (this.ortho) {
      var orthoBounds = new h3d.scene.Box@2287(16777215, [missing expr], null, null);
      orthoBounds = new h3d.scene.Box@2287(0, $Math.PI * 0.5, 0);
      // addChild@3909
      this.g.addChild(orthoBounds);
      return;
    }
    var c = new h3d.Camera@693(null, null, null, null, null, null);
    c = new h3d.Camera@693();
    // alloc_array@333
    // unproject@4121
    alloc_array([missing expr], 4)[0] = c.unproject(-1, 1, 0);
    // unproject@4121
    alloc_array([missing expr], 4)[1] = c.unproject(1, 1, 0);
    // unproject@4121
    alloc_array([missing expr], 4)[2] = c.unproject(1, -1, 0);
    // unproject@4121
    alloc_array([missing expr], 4)[3] = c.unproject(-1, -1, 0);
    // <none>@334
    var nearPlaneCorner = <none>(alloc_array([missing expr], 4));
    // alloc_array@333
    // unproject@4121
    alloc_array([missing expr], 4)[0] = c.unproject(-1, 1, 1);
    // unproject@4121
    alloc_array([missing expr], 4)[1] = c.unproject(1, 1, 1);
    // unproject@4121
    alloc_array([missing expr], 4)[2] = c.unproject(1, -1, 1);
    // unproject@4121
    alloc_array([missing expr], 4)[3] = c.unproject(-1, -1, 1);
    // <none>@334
    var farPlaneCorner = <none>(alloc_array([missing expr], 4));
    // lineStyle@4447
    this.g.lineStyle(1, 16777215, null);
    var last = if (nearPlaneCorner.length <= nearPlaneCorner.length - 1) {
      null;
    } else {
      nearPlaneCorner.array[nearPlaneCorner.length - 1];
    };
    // moveTo@4451
    this.g.moveTo(last.x, last.y, last.z);
    while (nearPlaneCorner.length > 0) {
      if (nearPlaneCorner.length <= 0) {
        var fc = null;
      }
      fc = nearPlaneCorner.array[0];
      0++;
      // lineTo@4453
      this.g.lineTo(fc.x, fc.y, fc.z);
    }
    last = if (farPlaneCorner.length <= farPlaneCorner.length - 1) {
      null;
    } else {
      farPlaneCorner.array[farPlaneCorner.length - 1];
    };
    // moveTo@4451
    this.g.moveTo(last.x, last.y, last.z);
    while (farPlaneCorner.length > 0) {
      if (farPlaneCorner.length <= 0) {
        fc = null;
      }
      fc = farPlaneCorner.array[0];
      0++;
      // lineTo@4453
      this.g.lineTo(fc.x, fc.y, fc.z);
    }
    var np = if (nearPlaneCorner.length <= 0) {
      null;
    } else {
      nearPlaneCorner.array[0];
    };
    var fp = if (farPlaneCorner.length <= 0) {
      null;
    } else {
      farPlaneCorner.array[0];
    };
    // moveTo@4451
    this.g.moveTo(np.x, np.y, np.z);
    // lineTo@4453
    this.g.lineTo(fp.x, fp.y, fp.z);
    np = if (nearPlaneCorner.length <= 1) {
      null;
    } else {
      nearPlaneCorner.array[1];
    };
    fp = if (farPlaneCorner.length <= 1) {
      null;
    } else {
      farPlaneCorner.array[1];
    };
    // moveTo@4451
    this.g.moveTo(np.x, np.y, np.z);
    // lineTo@4453
    this.g.lineTo(fp.x, fp.y, fp.z);
    np = if (nearPlaneCorner.length <= 2) {
      null;
    } else {
      nearPlaneCorner.array[2];
    };
    fp = if (farPlaneCorner.length <= 2) {
      null;
    } else {
      farPlaneCorner.array[2];
    };
    // moveTo@4451
    this.g.moveTo(np.x, np.y, np.z);
    // lineTo@4453
    this.g.lineTo(fp.x, fp.y, fp.z);
    np = if (nearPlaneCorner.length <= 3) {
      null;
    } else {
      nearPlaneCorner.array[3];
    };
    fp = if (farPlaneCorner.length <= 3) {
      null;
    } else {
      farPlaneCorner.array[3];
    };
    // moveTo@4451
    this.g.moveTo(np.x, np.y, np.z);
    // lineTo@4453
    this.g.lineTo(fp.x, fp.y, fp.z);
    // lineStyle@4447
    this.g.lineStyle(1, 16711680, null);
    np = if (nearPlaneCorner.length <= 0) {
      null;
    } else {
      nearPlaneCorner.array[0];
    };
    // moveTo@4451
    this.g.moveTo(np.x, np.y, np.z);
    // lineTo@4453
    this.g.lineTo(0, 0, 0);
    np = if (nearPlaneCorner.length <= 1) {
      null;
    } else {
      nearPlaneCorner.array[1];
    };
    // moveTo@4451
    this.g.moveTo(np.x, np.y, np.z);
    // lineTo@4453
    this.g.lineTo(0, 0, 0);
    np = if (nearPlaneCorner.length <= 2) {
      null;
    } else {
      nearPlaneCorner.array[2];
    };
    // moveTo@4451
    this.g.moveTo(np.x, np.y, np.z);
    // lineTo@4453
    this.g.lineTo(0, 0, 0);
    np = if (nearPlaneCorner.length <= 3) {
      null;
    } else {
      nearPlaneCorner.array[3];
    };
    // moveTo@4451
    this.g.moveTo(np.x, np.y, np.z);
    // lineTo@4453
    this.g.lineTo(0, 0, 0);
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    var cam = new hrt.prefab.l3d.CameraSyncObject@13256(parent3d);
    this.obj = cam;
    return this.obj;
  }

  function getOrthoBounds(_: Float): h3d.col.Bounds {
    var orthoBounds = new h3d.col.Bounds@672();
    var X = this.orthoWidth * 0.5;
    var Y = X / screenRatio;
    var Z = this.zFar * 0.5;
    orthoBounds.xMax = X;
    orthoBounds.yMax = Y;
    orthoBounds.xMin = -X;
    orthoBounds.yMin = -Y;
    orthoBounds.zMax = Z;
    orthoBounds.zMin = -Z;
    return orthoBounds;
  }

  function updateInstance(_: <none>) {
    // applyRFX@13371
    this.applyRFX();
    // updateInstance@4864
    this.updateInstance(p);
    // check@14
    var cso = if (hrt.prefab.l3d.$CameraSyncObject.check(this.local3d)) {
      this.local3d;
    } else {
      null;
    };
    if (cso != null) {
      cso.fovY = this.fovY;
      cso.zFar = this.zFar;
      cso.zNear = this.zNear;
      cso.enable = this.preview;
    }
    if (this.preview) {
      if (this.editContext2 != null) {
        // getScene3d@13389
        // applyTo@13370
        this.applyTo(this.editContext2.getScene3d().camera);
        // getCameraController3d@13391
        this.editContext2.getCameraController3d()["lockZPlanes"] = true;
        // getCameraController3d@13391
      }
    }
  }

  function lerp(k: hrt.prefab.l3d.Camera, _: Float): h3d.MatrixImpl {
    // getAbsPos@4870
    var start = this.getAbsPos(null);
    // getAbsPos@4870
    var target = to.getAbsPos(null);
    var qStart = new h3d.Quat@656(null, null, null, null);
    qStart = new h3d.Quat@656(start);
    var qEnd = new h3d.Quat@656(null, null, null, null);
    qEnd = new h3d.Quat@656(target);
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(qStart, qEnd, k);
    // toMatrix@4363
    var m = q.toMatrix(null);
    m._41 = start._41 + k * target._41 - start._41;
    m._42 = start._42 + k * target._42 - start._42;
    m._43 = start._43 + k * target._43 - start._43;
    return m;
  }

  function applyTo(_: h3d.Camera) {
    c.orthoBounds = null;
    var transform = null;
    transform = if (this.obj != null) {
      // getAbsPos@3919
      this.obj.getAbsPos();
    } else {
      // getAbsPos@4870
      this.getAbsPos(null);
    };
    // setTransform@4132
    c.setTransform(transform);
    var front.x = transform._11;
    var front.y = transform._12;
    var front.z = transform._13;
    // math_sqrt@15808
    front.x = front.x * 1 / math_sqrt(0);
    front.y = front.y * 1 / math_sqrt(0);
    front.z = front.z * 1 / math_sqrt(0);
    var ray = new h3d.col.Ray@1406();
    ray.px = transform._41;
    ray.py = transform._42;
    ray.pz = transform._43;
    ray.lx = front.x;
    ray.ly = front.y;
    ray.lz = front.z;
    // normalize@7425
    ray.normalize();
    var d = -ray.pz / ray.lz;
    c.target.x = ray.px + d * ray.lx;
    c.target.y = ray.py + d * ray.ly;
    c.target.z = ray.pz + d * ray.lz;
    c.fovY = this.fovY;
    c.zFar = this.zFar;
    c.zNear = this.zNear;
    if (this.ortho) {
      // getOrthoBounds@13367
      c.orthoBounds = this.getOrthoBounds(c.screenRatio);
    }
  }

  function applyRFX() {
    if (this.local3d != null) {
      // getScene@3918
    }
    if (this.local3d.getScene() == null) {
      return;
    }
    // getScene@3918
    var renderer = this.local3d.getScene().renderer;
    if (renderer == null) {
      return;
    }
    if (this.preview) {
      if (null == null) {
      } else {
        // closure : <none>@31790
      }
      // findAll@4790
      while (findAll(this, hrt.prefab.rfx.$RendererFX, null.<none>, null, null).length > 0) {
        if (findAll(this, hrt.prefab.rfx.$RendererFX, null.<none>, null, null).length <= 0) {
          var effect = null;
        }
        effect = findAll(this, hrt.prefab.rfx.$RendererFX, null.<none>, null, null).array[0];
        0++;
        // remove@74
        // push@64
      }
    } else {
      if (null == null) {
      } else {
        // closure : <none>@31790
      }
      // findAll@4790
      while (findAll(this, hrt.prefab.rfx.$RendererFX, null.<none>, null, null).length > 0) {
        if (findAll(this, hrt.prefab.rfx.$RendererFX, null.<none>, null, null).length <= 0) {
          effect = null;
        }
        effect = findAll(this, hrt.prefab.rfx.$RendererFX, null.<none>, null, null).array[0];
        0++;
        // remove@74
      }
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    this.edit2(ctx);
    this.editContext2 = ctx;
    var copy = null;
    var apply = null;
    var reset = null;
    var btnPreviewMode = null;
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Camera");
    element = new hide.kit.Range@16892(element, "fovY", 0, 180);
    element = new hide.kit.Range@16892("Fov Y");
    element.fieldName = "fovY";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32754
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.fovY = temp.0.get_value();
    };
    // closure : <none>@32755
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "zFar", 0, 1000);
    element = new hide.kit.Range@16892("ZFar");
    element.fieldName = "zFar";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32756
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.zFar = temp.1.get_value();
    };
    // closure : <none>@32757
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "zNear", 0, 10);
    element = new hide.kit.Range@16892("ZNear");
    element.fieldName = "zNear";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32758
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.zNear = temp.1.get_value();
    };
    // closure : <none>@32759
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Line@16459(element, "#Line:3");
    copy = new hide.kit.Button@16460(element, "copy", "Copy");
    apply = new hide.kit.Button@16460(element, "apply", "Apply");
    apply.singleEdit = true;
    reset = new hide.kit.Button@16460(element, "reset", "Reset");
    element = new hide.kit.Category@16470(__parent, "ortho", "Ortho");
    // set_label@24711
    element.fieldName = "ortho";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32760
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.ortho = temp.1.get_value();
    };
    // closure : <none>@32761
    element.getFieldValue = this.<none>;
    element = new hide.kit.Slider@16839(element, "orthoWidth");
    // set_label@24711
    element.fieldName = "orthoWidth";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32762
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.orthoWidth = temp.1.get_value();
    };
    // closure : <none>@32763
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Debug");
    element = new hide.kit.Checkbox@16484(element, "showFrustum");
    // set_label@24711
    element.fieldName = "showFrustum";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32764
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.showFrustum = temp.1.get_value();
    };
    // closure : <none>@32765
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    btnPreviewMode = new hide.kit.Button@16460(element, "btnPreviewMode", "Preview Mode");
    // set_highlight@24777
    btnPreviewMode.singleEdit = true;
    var _ = true;
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32766
    copy.onClick = (_: other) -> {
      // getScene3d@13389
      // copyCam@13373
      reg0.1.copyCam(reg0.0.getScene3d().camera);
      // rebuildInspector@13383
      reg0.0.rebuildInspector();
    };
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32767
    apply.onClick = (_: other) -> {
      // getScene3d@13389
      // applyTo@13370
      reg0.1.applyTo(reg0.0.getScene3d().camera);
      // getCameraController3d@13391
      var camController = reg0.0.getCameraController3d();
      camController.lockZPlanes = true;
    };
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32768
    btnPreviewMode.onClick = (_: other) -> {
      reg0.1.preview = !reg0.1.preview;
      // rebuildInspector@13383
      reg0.0.rebuildInspector();
      // getScene3d@13389
      var s3d = reg0.0.getScene3d();
      var cam = s3d.camera;
      // getCameraController3d@13391
      var camController = reg0.0.getCameraController3d();
      var renderer = s3d.renderer;
      if (reg0.1.preview) {
        // clone@4112
        reg0.1.beforePreviewCam = s3d.camera.clone();
        // updateInstance@13368
        reg0.1.updateInstance(null);
        // applyTo@13370
        reg0.1.applyTo(cam);
        if (null == null) {
        } else {
          // closure : <none>@31790
        }
        // findAll@4790
        while (findAll(reg0.1, hrt.prefab.rfx.$RendererFX, null.<none>, null, null).length > 0) {
          if (findAll(reg0.1, hrt.prefab.rfx.$RendererFX, null.<none>, null, null).length <= 0) {
            var effect = null;
          }
          effect = findAll(reg0.1, hrt.prefab.rfx.$RendererFX, null.<none>, null, null).array[0];
          0++;
          // remove@74
          // push@64
        }
        camController.lockZPlanes = true;
        var border = new hrt.prefab.rfx.Border@27043(null, null);
        // setParams@32770
        border.setParams(0.02, 255, 0.5);
        // push@64
      } else {
        if (null == null) {
        } else {
          // closure : <none>@31790
        }
        // findAll@4790
        while (findAll(reg0.1, hrt.prefab.rfx.$RendererFX, null.<none>, null, null).length > 0) {
          if (findAll(reg0.1, hrt.prefab.rfx.$RendererFX, null.<none>, null, null).length <= 0) {
            effect = null;
          }
          effect = findAll(reg0.1, hrt.prefab.rfx.$RendererFX, null.<none>, null, null).array[0];
          0++;
          // remove@74
        }
        while (renderer.effects.length > 0) {
          if (renderer.effects.length <= 0) {
            effect = null;
          }
          effect = renderer.effects.array[0];
          0++;
          // isOfType@387
          if (isOfType(effect, hrt.prefab.rfx.$Border)) {
            // remove@74
            break;
          }
        }
        // copyCam@13373
        reg0.1.copyCam(cam);
        // load@4138
        cam.load(reg0.1.beforePreviewCam);
        // closure : <none>@32792
        var floatToStringPrecision = (number: Float, precision: other) -> {
          if (precision == null) {
          }
          // math_pow@620
          number = number * math_pow(10, 4);
          // math_round@16697
          // math_pow@620
          return math_round(number) / math_pow(10, 4);
        };
        reg0.1.x = floatToStringPrecision(floatToStringPrecision(reg0.1.x, null), null);
        reg0.1.y = floatToStringPrecision(floatToStringPrecision(reg0.1.y, null), null);
        reg0.1.z = floatToStringPrecision(floatToStringPrecision(reg0.1.z, null), null);
        reg0.1.scaleX = floatToStringPrecision(floatToStringPrecision(reg0.1.scaleX, null), null);
        reg0.1.scaleY = floatToStringPrecision(floatToStringPrecision(reg0.1.scaleY, null), null);
        reg0.1.scaleZ = floatToStringPrecision(floatToStringPrecision(reg0.1.scaleZ, null), null);
        reg0.1.rotationX = floatToStringPrecision(floatToStringPrecision(reg0.1.rotationX, null), null);
        reg0.1.rotationY = floatToStringPrecision(floatToStringPrecision(reg0.1.rotationY, null), null);
        reg0.1.rotationZ = floatToStringPrecision(floatToStringPrecision(reg0.1.rotationZ, null), null);
      }
    };
  }

  function copyCam(_: h3d.Camera) {
    var transform = new h3d.MatrixImpl@649();
    // lookAtX@28084
    transform._41 = cam.pos.x;
    transform._42 = cam.pos.y;
    transform._43 = cam.pos.z;
    if (null == null) {
    } else {
      // closure : <none>@24689
    }
    // findParent@4791
    var parent = findParent(this, hrt.prefab.$Object3D, null.<none>, false, true);
    if (parent != null) {
      var invPos = new h3d.MatrixImpl@649();
      invPos._44 = 0;
      // getAbsPos@4870
      // inverse3x4@4175
      invPos.inverse3x4(parent.getAbsPos(true));
      // multiply@4170
      transform.multiply(transform, invPos);
    }
    // setTransform@4860
    this.setTransform(transform);
    this.zFar = cam.zFar;
    this.zNear = cam.zNear;
    this.fovY = cam.fovY;
    if (cam.orthoBounds != null) {
    }
    this.ortho = false;
    if (cam.orthoBounds != null) {
      this.orthoWidth = cam.orthoBounds.xMax - cam.orthoBounds.xMin;
      this.zFar = cam.orthoBounds.zMax - cam.orthoBounds.zMin;
    }
  }

  function make(_: hrt.prefab.ContextShared): hrt.prefab.Prefab {
    if (this.shared == sh) {
      sh = null;
    }
    if (sh == null) {
    }
    if (!this.shared.isInstance) {
      // makeClone@4768
      return this.makeClone(sh);
    }
    // shouldBeInstanciated@4808
    if (!this.shouldBeInstanciated()) {
      return this;
    }
    if (this.shared.root3d == null) {
      this.shared.current3d = new h3d.scene.Object@653(null);
      this.shared.root3d = new h3d.scene.Object@653(null);
    }
    // __makeInternal@4861
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4878
    this.copyFromDynamic(obj);
    if (obj["fovY"] != null) {
    }
    this.fovY = 45;
    if (obj["zFar"] != null) {
    }
    this.zFar = 200;
    if (obj["zNear"] != null) {
    }
    this.zNear = 0.02;
    if (obj["showFrustum"] != null) {
    }
    if (obj["showFrustum"]) {
    }
    this.showFrustum = false;
    if (obj["ortho"] != null) {
    }
    if (obj["ortho"]) {
    }
    this.ortho = false;
    if (obj["orthoWidth"] != null) {
    }
    this.orthoWidth = 0;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.fovY = obj.fovY;
    this.zFar = obj.zFar;
    this.zNear = obj.zNear;
    this.showFrustum = obj.showFrustum;
    this.ortho = obj.ortho;
    this.orthoWidth = obj.orthoWidth;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.fovY != 45) {
      obj["fovY"] = this.fovY;
    }
    if (this.zFar != 200) {
      obj["zFar"] = this.zFar;
    }
    if (this.zNear != 0.02) {
      obj["zNear"] = this.zNear;
    }
    if (this.showFrustum != false) {
      obj["showFrustum"] = this.showFrustum;
    }
    if (this.ortho != false) {
      obj["ortho"] = this.ortho;
    }
    if (this.orthoWidth != 0) {
      obj["orthoWidth"] = this.orthoWidth;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
    this.preview = false;
    this.obj = null;
  }
}

class hrt.prefab.l3d.$Camera extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.obj = null;
    this.preview = false;
    this.ortho = false;
    this.showFrustum = false;
    this.zNear = 0.02;
    this.zFar = 200;
    this.fovY = 45;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Camera.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 23)[0] = {defaultValue: 45, hasSetter: false, meta: new dynobj@10325(), name: "fovY", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[1] = {defaultValue: 200, hasSetter: false, meta: new dynobj@10325(), name: "zFar", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[2] = {defaultValue: 0.02, hasSetter: false, meta: new dynobj@10325(), name: "zNear", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "showFrustum", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "ortho", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "orthoWidth", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 23)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 23)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 23)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[10] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[15] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 23)[16] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 23)[17] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[18] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[19] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[20] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[21] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 23)[22] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$Camera.serializablePropsFields = <none>(alloc_array([missing expr], 23));
    }
    return hrt.prefab.l3d.$Camera.serializablePropsFields;
  }
}

class hrt.prefab.l3d.$CameraSyncObject extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Object) {
    // __constructor__@3962
    __constructor__(this, parent);
  }
}

class hrt.prefab.l3d.CameraSyncObject extends h3d.scene.Object {
  var enable: Bool;
  var fovY: Float;
  var zFar: Float;
  var zNear: Float;

  static function __constructor__(parent: hrt.prefab.l3d.CameraSyncObject, _: h3d.scene.Object) {
    // __constructor__@3962
    __constructor__(this, parent);
  }

  function sync(_: h3d.scene.RenderContext) {
    if (this.enable) {
      // getScene@3918
      var c = this.getScene().camera;
      if (c != null) {
        c.fovY = this.fovY;
        c.zFar = this.zFar;
        c.zNear = this.zNear;
      }
    }
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.fovY = temp.0.get_value();
}

static function <none>(_: hrt.prefab.l3d.Camera): Float {
  return reg0.fovY;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.zFar = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Camera): Float {
  return reg0.zFar;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.zNear = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Camera): Float {
  return reg0.zNear;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.ortho = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Camera): other {
  return reg0.ortho;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.orthoWidth = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Camera): Float {
  return reg0.orthoWidth;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.showFrustum = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Camera): Bool {
  return reg0.showFrustum;
}

static function <none>(_: other) {
  // getScene3d@13389
  // copyCam@13373
  reg0.1.copyCam(reg0.0.getScene3d().camera);
  // rebuildInspector@13383
  reg0.0.rebuildInspector();
}

static function <none>(_: other) {
  // getScene3d@13389
  // applyTo@13370
  reg0.1.applyTo(reg0.0.getScene3d().camera);
  // getCameraController3d@13391
  var camController = reg0.0.getCameraController3d();
  camController.lockZPlanes = true;
}

static function <none>(number: Float, precision: other): Float {
  if (precision == null) {
  }
  // math_pow@620
  number = number * math_pow(10, 4);
  // math_round@16697
  // math_pow@620
  return math_round(number) / math_pow(10, 4);
}

static function <none>(_: other) {
  reg0.1.preview = !reg0.1.preview;
  // rebuildInspector@13383
  reg0.0.rebuildInspector();
  // getScene3d@13389
  var s3d = reg0.0.getScene3d();
  var cam = s3d.camera;
  // getCameraController3d@13391
  var camController = reg0.0.getCameraController3d();
  var renderer = s3d.renderer;
  if (reg0.1.preview) {
    // clone@4112
    reg0.1.beforePreviewCam = s3d.camera.clone();
    // updateInstance@13368
    reg0.1.updateInstance(null);
    // applyTo@13370
    reg0.1.applyTo(cam);
    if (null == null) {
    } else {
      // closure : <none>@31790
    }
    // findAll@4790
    while (findAll(reg0.1, hrt.prefab.rfx.$RendererFX, null.<none>, null, null).length > 0) {
      if (findAll(reg0.1, hrt.prefab.rfx.$RendererFX, null.<none>, null, null).length <= 0) {
        var effect = null;
      }
      effect = findAll(reg0.1, hrt.prefab.rfx.$RendererFX, null.<none>, null, null).array[0];
      0++;
      // remove@74
      // push@64
    }
    camController.lockZPlanes = true;
    var border = new hrt.prefab.rfx.Border@27043(null, null);
    // setParams@32770
    border.setParams(0.02, 255, 0.5);
    // push@64
  } else {
    if (null == null) {
    } else {
      // closure : <none>@31790
    }
    // findAll@4790
    while (findAll(reg0.1, hrt.prefab.rfx.$RendererFX, null.<none>, null, null).length > 0) {
      if (findAll(reg0.1, hrt.prefab.rfx.$RendererFX, null.<none>, null, null).length <= 0) {
        effect = null;
      }
      effect = findAll(reg0.1, hrt.prefab.rfx.$RendererFX, null.<none>, null, null).array[0];
      0++;
      // remove@74
    }
    while (renderer.effects.length > 0) {
      if (renderer.effects.length <= 0) {
        effect = null;
      }
      effect = renderer.effects.array[0];
      0++;
      // isOfType@387
      if (isOfType(effect, hrt.prefab.rfx.$Border)) {
        // remove@74
        break;
      }
    }
    // copyCam@13373
    reg0.1.copyCam(cam);
    // load@4138
    cam.load(reg0.1.beforePreviewCam);
    // closure : <none>@32792
    var floatToStringPrecision = (number: Float, precision: other) -> {
      if (precision == null) {
      }
      // math_pow@620
      number = number * math_pow(10, 4);
      // math_round@16697
      // math_pow@620
      return math_round(number) / math_pow(10, 4);
    };
    reg0.1.x = floatToStringPrecision(floatToStringPrecision(reg0.1.x, null), null);
    reg0.1.y = floatToStringPrecision(floatToStringPrecision(reg0.1.y, null), null);
    reg0.1.z = floatToStringPrecision(floatToStringPrecision(reg0.1.z, null), null);
    reg0.1.scaleX = floatToStringPrecision(floatToStringPrecision(reg0.1.scaleX, null), null);
    reg0.1.scaleY = floatToStringPrecision(floatToStringPrecision(reg0.1.scaleY, null), null);
    reg0.1.scaleZ = floatToStringPrecision(floatToStringPrecision(reg0.1.scaleZ, null), null);
    reg0.1.rotationX = floatToStringPrecision(floatToStringPrecision(reg0.1.rotationX, null), null);
    reg0.1.rotationY = floatToStringPrecision(floatToStringPrecision(reg0.1.rotationY, null), null);
    reg0.1.rotationZ = floatToStringPrecision(floatToStringPrecision(reg0.1.rotationZ, null), null);
  }
}

