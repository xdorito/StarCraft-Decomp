// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.$LocalVolumetricLightingObject extends hl.Class {

  dynamic function __constructor__(localVolume: h3d.scene.Object, _: hrt.prefab.l3d.LocalVolumetricLighting) {
    this.localVolume = localVolume;
    // __constructor__@3962
    __constructor__(this, parent);
    this.bounds = new h3d.col.OrientedBounds@3464();
    var prim = new h3d.prim.Cube@4362(1, 1, 1, true);
    prim = new h3d.prim.Cube@4362();
    this.shader = new hrt.prefab.l3d.LocalVolumetricShader@27479();
    this.meshInside = new h3d.scene.Mesh@794(prim, null, this);
    this.meshInside.flags = this.meshInside.flags && 2 ^ -1;
    var materialInside = this.meshInside.material;
    // set_castShadows@4571
    // setPassName@3465
    this.meshInside.material.passes.setPassName("volumetricOverlay");
    // setBlendMode@3467
    this.meshInside.material.passes.setBlendMode([unknown enum variant]);
    // set_culling@3494
    // set_depthTest@3497
    // set_depthWrite@3495
    // addShader@3472
    this.meshOutside = new h3d.scene.Mesh@794(prim, null, this);
    var materialOutside = this.meshOutside.material;
    // set_castShadows@4571
    // setPassName@3465
    this.meshOutside.material.passes.setPassName("volumetricOverlay");
    // setBlendMode@3467
    this.meshOutside.material.passes.setBlendMode([unknown enum variant]);
    // set_culling@3494
    // set_depthTest@3497
    // set_depthWrite@3495
    // addShader@3472
    // refresh@33353
    this.refresh();
  }
}

class hrt.prefab.l3d.LocalVolumetricLightingObject extends h3d.scene.Object {
  var localVolume: hrt.prefab.l3d.LocalVolumetricLighting;
  var bounds: h3d.col.OrientedBounds;
  var meshInside: h3d.scene.Mesh;
  var meshOutside: h3d.scene.Mesh;
  var boundsDisplay: h3d.scene.Graphics;
  var shader: hrt.prefab.l3d.LocalVolumetricShader;

  static function __constructor__(parent: hrt.prefab.l3d.LocalVolumetricLightingObject, localVolume: h3d.scene.Object, _: hrt.prefab.l3d.LocalVolumetricLighting) {
    this.localVolume = localVolume;
    // __constructor__@3962
    __constructor__(this, parent);
    this.bounds = new h3d.col.OrientedBounds@3464();
    var prim = new h3d.prim.Cube@4362(1, 1, 1, true);
    prim = new h3d.prim.Cube@4362();
    this.shader = new hrt.prefab.l3d.LocalVolumetricShader@27479();
    this.meshInside = new h3d.scene.Mesh@794(prim, null, this);
    this.meshInside.flags = this.meshInside.flags && 2 ^ -1;
    var materialInside = this.meshInside.material;
    // set_castShadows@4571
    // setPassName@3465
    this.meshInside.material.passes.setPassName("volumetricOverlay");
    // setBlendMode@3467
    this.meshInside.material.passes.setBlendMode([unknown enum variant]);
    // set_culling@3494
    // set_depthTest@3497
    // set_depthWrite@3495
    // addShader@3472
    this.meshOutside = new h3d.scene.Mesh@794(prim, null, this);
    var materialOutside = this.meshOutside.material;
    // set_castShadows@4571
    // setPassName@3465
    this.meshOutside.material.passes.setPassName("volumetricOverlay");
    // setBlendMode@3467
    this.meshOutside.material.passes.setBlendMode([unknown enum variant]);
    // set_culling@3494
    // set_depthTest@3497
    // set_depthWrite@3495
    // addShader@3472
    // refresh@33353
    this.refresh();
  }

  function isInside(_: h3d.scene.RenderContext): Bool {
    // closure : <none>@33366
    var nearPlaneHalfDiag = (cam: h3d.Camera) -> {
      // math_tan@16703
      var v = cam.zNear * math_tan(cam.fovY * 0.5);
      var h = v * cam.screenRatio;
      // math_sqrt@15808
      return math_sqrt(v * v + h * h);
    };
    // getAbsPos@3919
    // setMatrix@16951
    this.bounds.setMatrix(this.getAbsPos());
    if (ctx.camera.directions == null) {
      ctx.camera.directions = new h3d.MatrixImpl@649();
    }
    if (ctx.camera.initFlag && 8 == 0) {
      // calcDirections@4116
      ctx.camera.calcDirections();
    }
    var c.x = ctx.camera.pos.x + ctx.camera.directions._11 * ctx.camera.zNear;
    var c.y = ctx.camera.pos.y + ctx.camera.directions._12 * ctx.camera.zNear;
    var c.z = ctx.camera.pos.z + ctx.camera.directions._13 * ctx.camera.zNear;
    var s = new h3d.col.Sphere@953(c.x, c.y, c.z, nearPlaneHalfDiag(ctx.camera));
    return [missing expr];
  }

  function sync(_: h3d.scene.RenderContext) {
    // isInside@33351
    var inside = this.isInside(ctx);
    if (inside) {
    }
    if (this.meshInside.flags && 2 == 0) {
      this.meshOutside.flags = this.meshOutside.flags && 2 ^ -1;
      this.meshInside.flags = this.meshInside.flags || 2;
    } else {
      if (!inside) {
        if (this.meshOutside.flags && 2 == 0) {
          this.meshOutside.flags = this.meshOutside.flags || 2;
          this.meshInside.flags = this.meshInside.flags && 2 ^ -1;
        }
      }
    }
  }

  function refresh() {
    this.shader.obH__.x = 0.5;
    this.shader.obH__.y = 0.5;
    this.shader.obH__.z = 0.5;
    this.shader.shape__ = this.localVolume.shape;
    this.shader.coneTipRadius__ = this.localVolume.coneTipRadius * 0.5;
    this.shader.fogColor__.x = this.localVolume.color >> 16 && 255 / 255;
    this.shader.fogColor__.y = this.localVolume.color >> 8 && 255 / 255;
    this.shader.fogColor__.z = this.localVolume.color && 255 / 255;
    this.shader.fogColor__.w = this.localVolume.color >> 24 / 255;
    this.shader.fogDensity__ = this.localVolume.fogDensity;
    this.shader.cubeCornerRound__ = this.localVolume.cubeRoundCorner;
    // min@393
    this.shader.capsuleZscale__ = this.scaleZ / min(this.scaleX, this.scaleY);
    if (this.localVolume.showBounds) {
      // makeDebugObj@16965
      this.boundsDisplay = this.bounds.makeDebugObj();
      // lineStyle@4447
      this.boundsDisplay.lineStyle(2, 16777215, null);
      // addChild@3909
      this.addChild(this.boundsDisplay);
    } else {
      if (this.boundsDisplay != null) {
        // removeChild@3915
        this.removeChild(this.boundsDisplay);
        this.boundsDisplay = null;
      }
    }
  }
}

class hrt.prefab.l3d.LocalVolumetricLighting extends hrt.prefab.Object3D {
  var localVolumeObject: hrt.prefab.l3d.LocalVolumetricLightingObject;
  var shape: Int;
  var coneTipRadius: Float;
  var cubeRoundCorner: Float;
  var fogDensity: Float;
  var color: Int;
  var showBounds: Bool;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$LocalVolumetricLighting.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 23)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "shape", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[1] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "coneTipRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "cubeRoundCorner", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fogDensity", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[4] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "showBounds", type: [unknown enum variant]};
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
      hrt.prefab.l3d.$LocalVolumetricLighting.serializablePropsFields = <none>(alloc_array([missing expr], 23));
    }
    return hrt.prefab.l3d.$LocalVolumetricLighting.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.l3d.LocalVolumetricLighting, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.showBounds = false;
    this.color = 16777215;
    this.fogDensity = 1;
    this.cubeRoundCorner = 0;
    this.coneTipRadius = 0.5;
    this.shape = 0;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  function copy(_: hrt.prefab.Prefab) {
    // copy@4810
    this.copy(other);
  }

  function load(_: Dynamic) {
    // load@4809
    this.load(obj);
    if (obj["fogFade"] != null) {
      this.cubeRoundCorner = obj["fogFade"];
    }
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    this.localVolumeObject = new hrt.prefab.l3d.LocalVolumetricLightingObject@27496(parent3d, this);
    return this.localVolumeObject;
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    // refresh@33353
    this.localVolumeObject.refresh();
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    this.edit2(ctx);
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Shape");
    new dynobj@10325()["label"] = "Box";
    new dynobj@10325()["value"] = 0;
    [missing expr][0] = new dynobj@10325();
    [missing expr][1] = {label: "Cone", value: 1};
    [missing expr][2] = {label: "Capsule", value: 2};
    element = new hide.kit.Select@16446(element, "shape", [missing expr]);
    // closure : <none>@33367
    element.onValueChange = ctx.<none>;
    // set_label@24711
    element.fieldName = "shape";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@33368
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.shape = temp.0.get_value();
    };
    // closure : <none>@33369
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    if (this.shape == 0) {
      element = new hide.kit.Range@16892(element, "cubeRoundCorner", 0, 1);
      element = new hide.kit.Range@16892("Round Corner");
      element.fieldName = "cubeRoundCorner";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33370
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.cubeRoundCorner = temp.1.get_value();
      };
      // closure : <none>@33371
      if (this.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = this.<none>.<none>;
    }
    if (this.shape == 1) {
      element = new hide.kit.Range@16892(element, "coneTipRadius", 0, 1);
      element = new hide.kit.Range@16892("Cone Tip Radius");
      element.fieldName = "coneTipRadius";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33372
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.coneTipRadius = temp.1.get_value();
      };
      // closure : <none>@33373
      if (this.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = this.<none>.<none>;
    }
    element = new hide.kit.Category@16470(__parent, null, "Rendering");
    element = new hide.kit.Range@16892(element, "fogDensity", 0, 2);
    element = new hide.kit.Range@16892("Density");
    element.fieldName = "fogDensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33374
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fogDensity = temp.1.get_value();
    };
    // closure : <none>@33375
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Color@16489(element, "color");
    // set_label@24711
    element.fieldName = "color";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33376
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.color = temp.1.get_value();
    };
    // closure : <none>@33377
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Debug");
    element = new hide.kit.Checkbox@16484(element, "showBounds");
    // set_label@24711
    element.fieldName = "showBounds";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33378
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.showBounds = temp.1.get_value();
    };
    // closure : <none>@33379
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    var _ = true;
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
    if (obj["shape"] != null) {
    }
    this.shape = 0;
    if (obj["coneTipRadius"] != null) {
    }
    this.coneTipRadius = 0.5;
    if (obj["cubeRoundCorner"] != null) {
    }
    this.cubeRoundCorner = 0;
    if (obj["fogDensity"] != null) {
    }
    this.fogDensity = 1;
    if (obj["color"] != null) {
    }
    this.color = 16777215;
    if (obj["showBounds"] != null) {
    }
    if (obj["showBounds"]) {
    }
    this.showBounds = false;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.shape = obj.shape;
    this.coneTipRadius = obj.coneTipRadius;
    this.cubeRoundCorner = obj.cubeRoundCorner;
    this.fogDensity = obj.fogDensity;
    this.color = obj.color;
    this.showBounds = obj.showBounds;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.shape != 0) {
      obj["shape"] = this.shape;
    }
    if (this.coneTipRadius != 0.5) {
      obj["coneTipRadius"] = this.coneTipRadius;
    }
    if (this.cubeRoundCorner != 0) {
      obj["cubeRoundCorner"] = this.cubeRoundCorner;
    }
    if (this.fogDensity != 1) {
      obj["fogDensity"] = this.fogDensity;
    }
    if (this.color != 16777215) {
      obj["color"] = this.color;
    }
    if (this.showBounds != false) {
      obj["showBounds"] = this.showBounds;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

static function <none>(cam: h3d.Camera): Float {
  // math_tan@16703
  var v = cam.zNear * math_tan(cam.fovY * 0.5);
  var h = v * cam.screenRatio;
  // math_sqrt@15808
  return math_sqrt(v * v + h * h);
}

static function <none>(_: hrt.prefab.EditContext2, _: Bool) {
  // rebuildInspector@13383
  _.rebuildInspector();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.shape = temp.0.get_value();
}

static function <none>(_: hrt.prefab.l3d.LocalVolumetricLighting): Int {
  return reg0.shape;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.cubeRoundCorner = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.LocalVolumetricLighting): Float {
  return reg0.cubeRoundCorner;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.coneTipRadius = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.LocalVolumetricLighting): Float {
  return reg0.coneTipRadius;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fogDensity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.LocalVolumetricLighting): Float {
  return reg0.fogDensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.color = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.LocalVolumetricLighting): Int {
  return reg0.color;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.showBounds = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.LocalVolumetricLighting): Bool {
  return reg0.showBounds;
}

