// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.vlm.$DebugView extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.power__ = 0;
    this.irrRotation__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@3459
    __constructor__(this);
  }
}

class hrt.prefab.vlm.$BoundsClipping extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    // __constructor__@3459
    __constructor__(this);
  }
}

class hrt.prefab.vlm.$LightProbeObject extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Object) {
    var probeMaterial = h3d.mat.$MaterialSetup.current.database();
    // __constructor__@4413
    __constructor__(this, defaultUnitCube(), probeMaterial, parent);
    // set_castShadows@4571
    // setPassName@3465
    this.material.passes.setPassName("lightProbe");
    this.boundClippingShader = new hrt.prefab.vlm.BoundsClipping@29020();
    // addShader@3472
    this.indirectShader = new h3d.shader.pbr.Indirect@10387();
    this.indirectShader.constModified = true;
    this.indirectShader.drawIndirectDiffuse__ = true;
    this.indirectShader.constModified = true;
    this.indirectShader.drawIndirectSpecular__ = true;
    this.indirectShader.constModified = true;
    this.indirectShader.showSky__ = false;
    this.indirectShader.constModified = true;
    this.indirectShader.gammaCorrect__ = false;
    // addShader@3472
    // setBlendMode@3467
    this.material.passes.setBlendMode([unknown enum variant]);
    // set_depthTest@3497
    // set_culling@3494
    // set_depthWrite@3495
    this.boundFadeShader = new hrt.prefab.vlm.BoundsFade@29005();
    // addShader@3472
  }
}

class hrt.prefab.vlm.LightProbeObject extends h3d.scene.Mesh {
  var env: h3d.scene.pbr.Environment;
  var indirectShader: h3d.shader.pbr.Indirect;
  var boundClippingShader: hrt.prefab.vlm.BoundsClipping;
  var boundFadeShader: hrt.prefab.vlm.BoundsFade;
  var fadeDist: Float;
  var fadeMode: <none>;
  var shape: <none>;

  static function __constructor__(parent: hrt.prefab.vlm.LightProbeObject, _: h3d.scene.Object) {
    var probeMaterial = h3d.mat.$MaterialSetup.current.database();
    // __constructor__@4413
    __constructor__(this, defaultUnitCube(), probeMaterial, parent);
    // set_castShadows@4571
    // setPassName@3465
    this.material.passes.setPassName("lightProbe");
    this.boundClippingShader = new hrt.prefab.vlm.BoundsClipping@29020();
    // addShader@3472
    this.indirectShader = new h3d.shader.pbr.Indirect@10387();
    this.indirectShader.constModified = true;
    this.indirectShader.drawIndirectDiffuse__ = true;
    this.indirectShader.constModified = true;
    this.indirectShader.drawIndirectSpecular__ = true;
    this.indirectShader.constModified = true;
    this.indirectShader.showSky__ = false;
    this.indirectShader.constModified = true;
    this.indirectShader.gammaCorrect__ = false;
    // addShader@3472
    // setBlendMode@3467
    this.material.passes.setBlendMode([unknown enum variant]);
    // set_depthTest@3497
    // set_culling@3494
    // set_depthWrite@3495
    this.boundFadeShader = new hrt.prefab.vlm.BoundsFade@29005();
    // addShader@3472
  }

  function clear() {
    // get_env@14687
    if (this.env.get_env() != null) {
      // get_env@14687
      // clear@2612
      this.env.get_env().clear(0, null, null);
      // get_env@14687
      this.env.get_env().realloc = null;
    }
    if (this.env.diffuse != null) {
      // clear@2612
      this.env.diffuse.clear(0, null, null);
      this.env.diffuse.realloc = null;
    }
    if (this.env.specular != null) {
      // clear@2612
      this.env.specular.clear(0, null, null);
      this.env.specular.realloc = null;
    }
  }

  function onRemove() {
    // onRemove@4404
    this.onRemove();
    if (this.env != null) {
      // dispose@14688
      this.env.dispose();
    }
  }

  function emit(_: h3d.scene.RenderContext) {
    if (this.env != null) {
      if (this.env.diffuse != null) {
      }
    }
    if (this.env.specular == null) {
      return;
    }
    this.indirectShader.cameraPosition__ = ctx.camera.pos;
    // get_lut@14686
    this.indirectShader.irrLut__ = this.env.get_lut();
    this.indirectShader.irrDiffuse__ = this.env.diffuse;
    this.indirectShader.irrSpecular__ = this.env.specular;
    this.indirectShader.irrSpecularLevels__ = this.env.specLevels;
    this.indirectShader.irrPower__ = this.env.power * this.env.power;
    // math_cos@16700
    // math_sin@16701
    this.indirectShader.irrRotation__.x = math_cos(this.env.rotation);
    this.indirectShader.irrRotation__.y = math_sin(this.env.rotation);
    this.indirectShader.irrRotation__.z = 0;
    var r = ctx.scene.renderer;
    if (r != null) {
      // getShader@3478
      if (this.material.passes.getShader(h3d.shader.pbr.$PropsImport) == null) {
        // addShader@3472
      }
      var props = r.props;
      this.indirectShader.emissivePower__ = props.emissive;
    }
    // getAbsPos@3919
    // math_sqrt@15808
    // math_sqrt@15808
    // math_sqrt@15808
    this.boundFadeShader.scale__.x = math_sqrt(this.getAbsPos()._11 * this.getAbsPos()._11 + this.getAbsPos()._12 * this.getAbsPos()._12 + this.getAbsPos()._13 * this.getAbsPos()._13) * -1;
    this.boundFadeShader.scale__.y = math_sqrt(this.getAbsPos()._21 * this.getAbsPos()._21 + this.getAbsPos()._22 * this.getAbsPos()._22 + this.getAbsPos()._23 * this.getAbsPos()._23) * -1;
    this.boundFadeShader.scale__.z = math_sqrt(this.getAbsPos()._31 * this.getAbsPos()._31 + this.getAbsPos()._32 * this.getAbsPos()._32 + this.getAbsPos()._33 * this.getAbsPos()._33) * -1;
    this.boundFadeShader.fadeDist__ = this.fadeDist;
    this.boundFadeShader.constModified = true;
    if (this.shape == "Cylinder") {
    }
    this.boundFadeShader.CYLINDRICAL__ = false;
    if (this.fadeMode != null) {
      if (this.fadeMode.length == 6) {
        // string_compare@2484
      }
    }
    if (string_compare(this.fadeMode.bytes, "Linear", this.fadeMode.length) != 0) {
      if (this.fadeMode != null) {
        if (this.fadeMode.length == 4) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.fadeMode.bytes, "Pow2", this.fadeMode.length) != 0) {
      if (this.fadeMode != null) {
        if (this.fadeMode.length == 10) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.fadeMode.bytes, "Smoothstep", this.fadeMode.length) != 0) {
    } else {
      this.boundFadeShader.constModified = true;
      this.boundFadeShader.POWER2__ = false;
      this.boundFadeShader.constModified = true;
      this.boundFadeShader.SMOOTHSTEP__ = false;
      this.boundFadeShader.constModified = true;
      this.boundFadeShader.POWER2__ = true;
      this.boundFadeShader.constModified = true;
      this.boundFadeShader.SMOOTHSTEP__ = false;
      this.boundFadeShader.constModified = true;
      this.boundFadeShader.POWER2__ = false;
      this.boundFadeShader.constModified = true;
      this.boundFadeShader.SMOOTHSTEP__ = true;
    }
    // emit@4400
    this.emit(ctx);
  }
}

class hrt.prefab.vlm.LightProbe extends hrt.prefab.Object3D {
  var mode: <none>;
  var fadeDist: Float;
  var fadeMode: <none>;
  var shape: <none>;
  var texturePath: <none>;
  var hdrMax: Float;
  var rotation: Float;
  var bounce: Int;
  var emissive: Float;
  var power: Float;
  var sampleBits: Int;
  var diffSize: Int;
  var specSize: Int;
  var ignoredSpecLevels: Int;
  var debugDisplay: Bool;
  var sphereRadius: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.vlm.$LightProbe.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 33)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mode", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "fadeDist", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "fadeMode", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "shape", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "texturePath", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[5] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "hdrMax", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "bounce", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "emissive", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "power", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[10] = {defaultValue: 12, hasSetter: false, meta: new dynobj@10325(), name: "sampleBits", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[11] = {defaultValue: 16, hasSetter: false, meta: new dynobj@10325(), name: "diffSize", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[12] = {defaultValue: 64, hasSetter: false, meta: new dynobj@10325(), name: "specSize", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[13] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "ignoredSpecLevels", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[14] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "debugDisplay", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[15] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "sphereRadius", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 33)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 33)[17] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 33)[18] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[19] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[20] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[21] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[22] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[23] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[24] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[25] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 33)[26] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 33)[27] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 33)[28] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 33)[29] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 33)[30] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 33)[31] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 33)[32] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.vlm.$LightProbe.serializablePropsFields = <none>(alloc_array([missing expr], 33));
    }
    return hrt.prefab.vlm.$LightProbe.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.vlm.LightProbe, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.sphereRadius = 0.5;
    this.debugDisplay = true;
    this.ignoredSpecLevels = 2;
    this.specSize = 64;
    this.diffSize = 16;
    this.sampleBits = 12;
    this.power = 1;
    this.emissive = 1;
    this.bounce = 1;
    this.rotation = 0;
    this.hdrMax = 10;
    this.texturePath = null;
    this.shape = "Cube";
    this.fadeMode = "Linear";
    this.fadeDist = 0;
    this.mode = "Texture";
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  function makeInstance() {
    var root = this;
    while (root._parent != null) {
      root = root._parent;
    }
    if (null == null) {
    } else {
      // closure : <none>@35249
    }
    // findAll@4790
    var probeList = findAll(root, hrt.prefab.vlm.$LightProbe, null.<none>, null, null);
    var curIndex = 0;
    var needCheck = true;
    while (needCheck) {
      needCheck = false;
      while (probeList.length > 0) {
        if (probeList.length <= 0) {
          var p = null;
        }
        p = probeList.array[0];
        0++;
        if (p != root) {
          if (p.name != null) {
            // itos@24
            // __alloc__@16
            // __add__@21
            // indexOf@5
            if (p.name.indexOf("_" + curIndex, null) != -1) {
              reg13++;
              needCheck = true;
              continue;
            }
          }
        }
      }
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    this.name = "lightProbe_" + reg13;
    var lpo = new hrt.prefab.vlm.LightProbeObject@29028(this.shared.current3d);
    // set_castShadows@4571
    // setPassName@3465
    lpo.material.passes.setPassName("lightProbe");
    lpo.flags = lpo.flags || 1024;
    this.local3d = lpo;
    this.local3d.name = this.name;
    if (this.texturePath == null) {
    }
    // updateInstance@35238
    root.updateInstance("texturePath");
  }

  function getPreloadFiles(): hl.types.ArrayObj {
    if (this.mode == "Texture") {
      if (this.texturePath != null) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = this.texturePath;
        // <none>@334
        return <none>(alloc_array([missing expr], 1));
      }
    }
    // alloc_array@333
    // <none>@334
    return <none>(alloc_array([missing expr], 0));
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    var lpo = this.local3d;
    lpo.fadeDist = this.fadeDist;
    lpo.fadeMode = this.fadeMode;
    lpo.shape = this.shape;
    var minScale = if (this.shape == "Cylinder") {
      // getAbsPos@4870
      // math_sqrt@15808
      // math_sqrt@15808
      // math_sqrt@15808
      // getAbsPos@4870
      // math_sqrt@15808
      // math_sqrt@15808
      // math_sqrt@15808
      math_sqrt(this.getAbsPos(null)._21 * this.getAbsPos(null)._21 + this.getAbsPos(null)._22 * this.getAbsPos(null)._22 + this.getAbsPos(null)._23 * this.getAbsPos(null)._23) * -1;
    } else {
      math_sqrt(this.getAbsPos(null)._11 * this.getAbsPos(null)._11 + this.getAbsPos(null)._12 * this.getAbsPos(null)._12 + this.getAbsPos(null)._13 * this.getAbsPos(null)._13) * -1;
    };
    // getAbsPos@4870
    this.getAbsPos(null)._11 = minScale;
    // getAbsPos@4870
    this.getAbsPos(null)._22 = minScale;
    if (propName == "mode") {
      if (lpo.env != null) {
        // dispose@14688
        lpo.env.dispose();
        lpo.env = null;
      }
    }
    if (this.mode != null) {
      if (this.mode.length == 7) {
        // string_compare@2484
      }
    }
    if (string_compare(this.mode.bytes, "Capture", this.mode.length) != 0) {
      if (this.mode != null) {
        if (this.mode.length == 7) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.mode.bytes, "Texture", this.mode.length) != 0) {
    } else {
      if (lpo.env == null) {
      }
      var needCompute = false;
      if (propName != "texturePath") {
      }
      if (propName == "mode") {
        var t = if (this.texturePath == null) {
          null;
        } else {
          this.shared.root2d(this.texturePath, null);
        };
        if (t != null) {
          needCompute = true;
        }
      }
      if (lpo.env != null) {
        if (lpo.env.specSize != this.specSize) {
          if (lpo.env.specular != null) {
          }
          needCompute = true;
        }
        if (lpo.env.diffSize != this.diffSize) {
          if (lpo.env.diffuse != null) {
          }
          needCompute = true;
        }
        if (propName != "hdrMax") {
        }
        if (propName == "sampleBits") {
          needCompute = true;
        }
        if (needCompute) {
          if (lpo.env.source.flags && 512 != 0) {
            // closure : compute@14692
          }
        }
      }
    }
  }

  function updatePreviewSphere() {}

  function applyTransform() {
    // applyTransform@4866
    this.applyTransform();
    // updatePreviewSphere@35239
    this.updatePreviewSphere();
  }

  function saveBinary(_: h3d.scene.pbr.Environment) {
    // alloc_array@333
    // <none>@334
    // capturePixels@2621
    // push@64
    // capturePixels@2621
    // push@64
    // capturePixels@2621
    // push@64
    // capturePixels@2621
    // push@64
    // capturePixels@2621
    // push@64
    // capturePixels@2621
    // push@64
    // toDDSLayers@2930
    var diffuse = toDDSLayers(<none>(alloc_array([missing expr], 0)), true);
    // alloc_array@333
    // <none>@334
    // getMipLevels@14693
    while (env.getMipLevels() > 0) {
      var mip = 0;
      mip++;
      // capturePixels@2621
      // push@64
    }
    // getMipLevels@14693
    while (env.getMipLevels() > 0) {
      mip = 0;
      mip++;
      // capturePixels@2621
      // push@64
    }
    // getMipLevels@14693
    while (env.getMipLevels() > 0) {
      mip = 0;
      mip++;
      // capturePixels@2621
      // push@64
    }
    // getMipLevels@14693
    while (env.getMipLevels() > 0) {
      mip = 0;
      mip++;
      // capturePixels@2621
      // push@64
    }
    // getMipLevels@14693
    while (env.getMipLevels() > 0) {
      mip = 0;
      mip++;
      // capturePixels@2621
      // push@64
    }
    // getMipLevels@14693
    while (env.getMipLevels() > 0) {
      mip = 0;
      mip++;
      // capturePixels@2621
      // push@64
    }
    // toDDSLayers@2930
    var specular = toDDSLayers(<none>(alloc_array([missing expr], 0)), true);
    var totalBytes = 8;
    // alloc@350
    var data = alloc(totalBytes);
    var curPos = 0;
    // setInt32@363
    data.setInt32(curPos, env.sampleBits);
    curPos = curPos + 4;
    // setInt32@363
    data.setInt32(curPos, env.ignoredSpecLevels);
    curPos = curPos + 4;
    // savePrefabDat@4826
    savePrefabDat(this.shared, "envd", "dds", this.name, diffuse);
    // savePrefabDat@4826
    savePrefabDat(this.shared, "envs", "dds", this.name, specular);
    // savePrefabDat@4826
    savePrefabDat(this.shared, "data", "bake", this.name, data);
  }

  function loadBinary(_: h3d.scene.pbr.Environment): Bool {
    // loadPrefabDat@4824
    var diffuse = this.shared.loadPrefabDat("envd", "dds", this.name);
    // loadPrefabDat@4824
    var specular = this.shared.loadPrefabDat("envs", "dds", this.name);
    // loadPrefabDat@4824
    var data = this.shared.loadPrefabDat("data", "bake", this.name);
    if (data != null) {
      if (specular != null) {
      }
    }
    if (diffuse == null) {
      return false;
    }
    // toImage@11788
    // toTexture@7802
    env.diffuse = diffuse.toImage().toTexture();
    env.diffSize = env.diffuse.width;
    // toImage@11788
    // toTexture@7802
    env.specular = specular.toImage().toTexture();
    // set_mipMap@2622
    env.specSize = env.specular.width;
    // getMipLevels@14693
    env.specLevels = env.getMipLevels() - env.ignoredSpecLevels;
    var curPos = 0;
    var bytes = data.entry.name();
    // getInt32@361
    env.sampleBits = bytes.getInt32(curPos);
    curPos = curPos + 4;
    // getInt32@361
    env.ignoredSpecLevels = bytes.getInt32(curPos);
    curPos = curPos + 4;
    return true;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    this.edit2(ctx);
    var bakeBtn = null;
    var clearBtn = null;
    var exportBtn = null;
    var importBtn = null;
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Probe");
    element = new hide.kit.Select@16446(element, "mode", null);
    // closure : <none>@35250
    element.onValueChange = ctx.<none>;
    // set_label@24711
    if (element.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = {label: "Texture", value: "Texture"};
      alloc_array([missing expr], 2)[1] = {label: "Capture", value: "Capture"};
      // <none>@334
      // setEntries@24759
      element.setEntries(<none>(alloc_array([missing expr], 2)));
    }
    element.fieldName = "mode";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@35251
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.mode = temp.0.get_value();
    };
    // closure : <none>@35252
    element.getFieldValue = this.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Environment");
    if (this.mode == "Texture") {
      element = new hide.kit.File@16481(element, "texturePath");
      element.type = "texture";
      // set_label@24711
      element.fieldName = "texturePath";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@35253
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.texturePath = temp.1.get_value();
      };
      // closure : <none>@35254
      element.getFieldValue = this.<none>;
    }
    if (this.mode == "Texture") {
      element = new hide.kit.Slider@16839(element, "rotation");
      element.min = 0;
      // syncValueUI@25244
      element.syncValueUI();
      element.max = 360;
      // syncValueUI@25244
      element.syncValueUI();
      element.wrap = true;
      // set_label@24711
      element.fieldName = "rotation";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@35255
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.rotation = temp.1.get_value();
      };
      // closure : <none>@35256
      if (this.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = this.<none>.<none>;
    }
    element = new hide.kit.Range@16892(element, "power", 0, 10);
    element = new hide.kit.Range@16892("Power");
    element.fieldName = "power";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@35257
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.power = temp.1.get_value();
    };
    // closure : <none>@35258
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    if (this.mode == "Capture") {
      element = new hide.kit.Range@16892(element, "bounce", 1, 3);
      element = new hide.kit.Range@16892("Bounce");
      element.int = true;
      element.fieldName = "bounce";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@35259
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.bounce = temp.1.get_value();
      };
      // closure : <none>@35260
      if (this.<none> == null) {
      } else {
        // closure : <none>@24796
      }
      element.getFieldValue = this.<none>.<none>;
    }
    if (this.mode == "Capture") {
      element = new hide.kit.Range@16892(element, "emissive", 0, 1);
      element = new hide.kit.Range@16892("Emissive");
      element.fieldName = "emissive";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@35261
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.emissive = temp.1.get_value();
      };
      // closure : <none>@35262
      if (this.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = this.<none>.<none>;
    }
    if (this.mode == "Capture") {
      element = new hide.kit.Line@16459(element, "#Line:5");
      element.full = true;
      bakeBtn = new hide.kit.Button@16460(element, "bakeBtn", "Bake");
      clearBtn = new hide.kit.Button@16460(element, "clearBtn", "Clear");
    }
    if (this.mode == "Capture") {
      element = new hide.kit.Line@16459(element, "#Line:6");
      element.full = true;
      exportBtn = new hide.kit.Button@16460(element, "exportBtn", "Export");
      importBtn = new hide.kit.Button@16460(element, "importBtn", "Import");
    }
    element = new hide.kit.Category@16470(__parent, null, "Resolution");
    element = new hide.kit.Range@16892(element, "diffSize", 1, 512);
    element = new hide.kit.Range@16892("Diffuse");
    element.int = true;
    element.fieldName = "diffSize";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@35263
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.diffSize = temp.1.get_value();
    };
    // closure : <none>@35264
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "specSize", 1, 2048);
    element = new hide.kit.Range@16892("Specular");
    element.int = true;
    element.fieldName = "specSize";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@35265
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.specSize = temp.1.get_value();
    };
    // closure : <none>@35266
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "sampleBits", 1, 12);
    element = new hide.kit.Range@16892("Sample Count");
    element.int = true;
    element.fieldName = "sampleBits";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@35267
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.sampleBits = temp.1.get_value();
    };
    // closure : <none>@35268
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "ignoredSpecLevels", 0, 3);
    element = new hide.kit.Range@16892("Ignored Spec Levels");
    element.int = true;
    element.fieldName = "ignoredSpecLevels";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@35269
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.ignoredSpecLevels = temp.1.get_value();
    };
    // closure : <none>@35270
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Fade");
    element = new hide.kit.Select@16446(element, "fadeMode", null);
    // set_label@24711
    if (element.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = {label: "Linear", value: "Linear"};
      alloc_array([missing expr], 3)[1] = {label: "Smoothstep", value: "Smoothstep"};
      alloc_array([missing expr], 3)[2] = {label: "Pow 2", value: "Pow2"};
      // <none>@334
      // setEntries@24759
      element.setEntries(<none>(alloc_array([missing expr], 3)));
    }
    element.fieldName = "fadeMode";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@35271
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fadeMode = temp.1.get_value();
    };
    // closure : <none>@35272
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "fadeDist", 0, 10);
    element = new hide.kit.Range@16892("Fade Dist");
    element.fieldName = "fadeDist";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@35273
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fadeDist = temp.1.get_value();
    };
    // closure : <none>@35274
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Shape");
    element = new hide.kit.Select@16446(element, "shape", null);
    // set_label@24711
    if (element.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = {label: "Cube", value: "Cube"};
      alloc_array([missing expr], 2)[1] = {label: "Cylinder", value: "Cylinder"};
      // <none>@334
      // setEntries@24759
      element.setEntries(<none>(alloc_array([missing expr], 2)));
    }
    element.fieldName = "shape";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@35275
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.shape = temp.1.get_value();
    };
    // closure : <none>@35276
    element.getFieldValue = this.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Debug");
    element = new hide.kit.Checkbox@16484(element, "debugDisplay");
    // set_label@24711
    element.fieldName = "debugDisplay";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@35277
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.debugDisplay = temp.1.get_value();
    };
    // closure : <none>@35278
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "sphereRadius", 0.1, 4);
    element = new hide.kit.Range@16892("Sphere Radius");
    element.fieldName = "sphereRadius";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@35279
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.sphereRadius = temp.1.get_value();
    };
    // closure : <none>@35280
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    var _ = true;
    if (this.mode == "Capture") {
      // closure capture
      <construct0>().0 = ctx;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@35281
      bakeBtn.onClick = (_: other) -> {
        var lpo = reg0.1.local3d;
        var captureSize = reg0.1.specSize;
        // createTextures@14691
        lpo.env.createTextures();
        // clear@35231
        lpo.clear();
        // get_env@14687
        if (lpo.env.get_env() != null) {
          // get_env@14687
        }
        if (lpo.env.get_env().width != captureSize) {
          // get_env@14687
          if (lpo.env.get_env() != null) {
            // get_env@14687
            // dispose@2617
            lpo.env.get_env().dispose();
          }
          [missing expr][0] = [unknown enum variant];
          [missing expr][1] = [unknown enum variant];
        }
        var probeBaker = new hrt.prefab.vlm.ProbeBaker@29058();
        if (reg0.1.bounce > 1) {
          [missing expr][0] = [unknown enum variant];
          [missing expr][1] = [unknown enum variant];
          var tmPTexturePath = new h3d.mat.Texture@340(captureSize, captureSize, [missing expr], [unknown enum variant]);
          var curCapture = tmPTexturePath;
          var b = 0;
          while (reg0.1.bounce > b) {
            b++;
            curCapture = [missing expr];
          }
        }
      };
      // closure : <none>@35294
      clearBtn.onClick = this.<none>;
      // closure : <none>@35295
      exportBtn.onClick = ctx.<none>;
      // closure : <none>@35296
      importBtn.onClick = ctx.<none>;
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
    if (obj["mode"] != null) {
    }
    this.mode = "Texture";
    if (obj["fadeDist"] != null) {
    }
    this.fadeDist = 0;
    if (obj["fadeMode"] != null) {
    }
    this.fadeMode = "Linear";
    if (obj["shape"] != null) {
    }
    this.shape = "Cube";
    this.texturePath = obj["texturePath"];
    if (obj["hdrMax"] != null) {
    }
    this.hdrMax = 10;
    if (obj["rotation"] != null) {
    }
    this.rotation = 0;
    if (obj["bounce"] != null) {
    }
    this.bounce = 1;
    if (obj["emissive"] != null) {
    }
    this.emissive = 1;
    if (obj["power"] != null) {
    }
    this.power = 1;
    if (obj["sampleBits"] != null) {
    }
    this.sampleBits = 12;
    if (obj["diffSize"] != null) {
    }
    this.diffSize = 16;
    if (obj["specSize"] != null) {
    }
    this.specSize = 64;
    if (obj["ignoredSpecLevels"] != null) {
    }
    this.ignoredSpecLevels = 2;
    if (obj["debugDisplay"] != null) {
    }
    this.debugDisplay = true;
    if (obj["sphereRadius"] != null) {
    }
    this.sphereRadius = 0.5;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.mode = obj.mode;
    this.fadeDist = obj.fadeDist;
    this.fadeMode = obj.fadeMode;
    this.shape = obj.shape;
    this.texturePath = obj.texturePath;
    this.hdrMax = obj.hdrMax;
    this.rotation = obj.rotation;
    this.bounce = obj.bounce;
    this.emissive = obj.emissive;
    this.power = obj.power;
    this.sampleBits = obj.sampleBits;
    this.diffSize = obj.diffSize;
    this.specSize = obj.specSize;
    this.ignoredSpecLevels = obj.ignoredSpecLevels;
    this.debugDisplay = obj.debugDisplay;
    this.sphereRadius = obj.sphereRadius;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.mode != "Texture") {
      obj["mode"] = this.mode;
    }
    if (this.fadeDist != 0) {
      obj["fadeDist"] = this.fadeDist;
    }
    if (this.fadeMode != "Linear") {
      obj["fadeMode"] = this.fadeMode;
    }
    if (this.shape != "Cube") {
      obj["shape"] = this.shape;
    }
    if (this.texturePath != null) {
      obj["texturePath"] = this.texturePath;
    }
    if (this.hdrMax != 10) {
      obj["hdrMax"] = this.hdrMax;
    }
    if (this.rotation != 0) {
      obj["rotation"] = this.rotation;
    }
    if (this.bounce != 1) {
      obj["bounce"] = this.bounce;
    }
    if (this.emissive != 1) {
      obj["emissive"] = this.emissive;
    }
    if (this.power != 1) {
      obj["power"] = this.power;
    }
    if (this.sampleBits != 12) {
      obj["sampleBits"] = this.sampleBits;
    }
    if (this.diffSize != 16) {
      obj["diffSize"] = this.diffSize;
    }
    if (this.specSize != 64) {
      obj["specSize"] = this.specSize;
    }
    if (this.ignoredSpecLevels != 2) {
      obj["ignoredSpecLevels"] = this.ignoredSpecLevels;
    }
    if (this.debugDisplay != true) {
      obj["debugDisplay"] = this.debugDisplay;
    }
    if (this.sphereRadius != 0.5) {
      obj["sphereRadius"] = this.sphereRadius;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(b: hrt.prefab.EditContext2, _: Bool) {
  // rebuildInspector@13383
  b.rebuildInspector();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.mode = temp.0.get_value();
}

static function <none>(_: hrt.prefab.vlm.LightProbe): <none> {
  return reg0.mode;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.texturePath = temp.1.get_value();
}

static function <none>(_: hrt.prefab.vlm.LightProbe): <none> {
  return reg0.texturePath;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.rotation = temp.1.get_value();
}

static function <none>(_: hrt.prefab.vlm.LightProbe): Float {
  return reg0.rotation;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.power = temp.1.get_value();
}

static function <none>(_: hrt.prefab.vlm.LightProbe): Float {
  return reg0.power;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.bounce = temp.1.get_value();
}

static function <none>(_: hrt.prefab.vlm.LightProbe): Int {
  return reg0.bounce;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.emissive = temp.1.get_value();
}

static function <none>(_: hrt.prefab.vlm.LightProbe): Float {
  return reg0.emissive;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.diffSize = temp.1.get_value();
}

static function <none>(_: hrt.prefab.vlm.LightProbe): Int {
  return reg0.diffSize;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.specSize = temp.1.get_value();
}

static function <none>(_: hrt.prefab.vlm.LightProbe): Int {
  return reg0.specSize;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.sampleBits = temp.1.get_value();
}

static function <none>(_: hrt.prefab.vlm.LightProbe): Int {
  return reg0.sampleBits;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.ignoredSpecLevels = temp.1.get_value();
}

static function <none>(_: hrt.prefab.vlm.LightProbe): Int {
  return reg0.ignoredSpecLevels;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fadeMode = temp.1.get_value();
}

static function <none>(_: hrt.prefab.vlm.LightProbe): <none> {
  return reg0.fadeMode;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fadeDist = temp.1.get_value();
}

static function <none>(_: hrt.prefab.vlm.LightProbe): Float {
  return reg0.fadeDist;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.shape = temp.1.get_value();
}

static function <none>(_: hrt.prefab.vlm.LightProbe): <none> {
  return reg0.shape;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.debugDisplay = temp.1.get_value();
}

static function <none>(_: hrt.prefab.vlm.LightProbe): Bool {
  return reg0.debugDisplay;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.sphereRadius = temp.1.get_value();
}

static function <none>(_: hrt.prefab.vlm.LightProbe): Float {
  return reg0.sphereRadius;
}

static function <none>(_: other) {
  var lpo = reg0.1.local3d;
  var captureSize = reg0.1.specSize;
  // createTextures@14691
  lpo.env.createTextures();
  // clear@35231
  lpo.clear();
  // get_env@14687
  if (lpo.env.get_env() != null) {
    // get_env@14687
  }
  if (lpo.env.get_env().width != captureSize) {
    // get_env@14687
    if (lpo.env.get_env() != null) {
      // get_env@14687
      // dispose@2617
      lpo.env.get_env().dispose();
    }
    [missing expr][0] = [unknown enum variant];
    [missing expr][1] = [unknown enum variant];
  }
  var probeBaker = new hrt.prefab.vlm.ProbeBaker@29058();
  if (reg0.1.bounce > 1) {
    [missing expr][0] = [unknown enum variant];
    [missing expr][1] = [unknown enum variant];
    var tmPTexturePath = new h3d.mat.Texture@340(captureSize, captureSize, [missing expr], [unknown enum variant]);
    var curCapture = tmPTexturePath;
    var b = 0;
    while (reg0.1.bounce > b) {
      b++;
      curCapture = [missing expr];
    }
  }
}

static function <none>(_: hrt.prefab.vlm.LightProbe) {
  var lpo = reg0.local3d;
  // createTextures@14691
  lpo.env.createTextures();
  // clear@35231
  lpo.clear();
  // savePrefabDat@4826
  savePrefabDat(reg0.shared, "envd", "dds", reg0.name, null);
  // savePrefabDat@4826
  savePrefabDat(reg0.shared, "envs", "dds", reg0.name, null);
  // savePrefabDat@4826
  savePrefabDat(reg0.shared, "data", "bake", reg0.name, null);
}

static function <none>(_: hrt.prefab.EditContext2) {
  // quickError@13397
  reg0.quickError("Not implemented. Use old editor");
}

static function <none>(_: hrt.prefab.EditContext2) {
  // quickError@13397
  reg0.quickError("Not implemented. Use old editor");
}

