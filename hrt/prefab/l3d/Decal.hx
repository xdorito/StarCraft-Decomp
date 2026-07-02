// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.$Decal extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.normalFadeEnd = 1;
    this.normalFadeStart = 0;
    this.normalFade = false;
    this.blendMode = [unknown enum variant];
    this.autoAlpha = true;
    this.centered = true;
    this.renderMode = "Default";
    this.emissive = 0;
    this.fadeEnd = 1;
    this.fadeStart = 0;
    this.fadePower = 1;
    this.emissiveStrength = 0;
    this.pbrStrength = 1;
    this.normalStrength = 1;
    this.albedoStrength = 1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Decal.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 36)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "albedoMap", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "normalMap", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "pbrMap", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "albedoStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "normalStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "pbrStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "emissiveStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fadePower", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "fadeStart", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fadeEnd", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "emissive", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[11] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "renderMode", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "centered", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "autoAlpha", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[14] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "drawOrder", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "normalFade", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "normalFadeStart", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[17] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "normalFadeEnd", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[18] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "refMatLib", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 36)[19] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 36)[20] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 36)[21] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[22] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[23] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[24] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[25] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[26] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[27] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[28] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 36)[29] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 36)[30] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[31] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[32] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[33] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[34] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 36)[35] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$Decal.serializablePropsFields = <none>(alloc_array([missing expr], 36));
    }
    return hrt.prefab.l3d.$Decal.serializablePropsFields;
  }
}

class hrt.prefab.l3d.Decal extends hrt.prefab.Object3D {
  var albedoMap: <none>;
  var normalMap: <none>;
  var pbrMap: <none>;
  var albedoStrength: Float;
  var normalStrength: Float;
  var pbrStrength: Float;
  var emissiveStrength: Float;
  var fadePower: Float;
  var fadeStart: Float;
  var fadeEnd: Float;
  var emissive: Float;
  var renderMode: <none>;
  var centered: Bool;
  var autoAlpha: Bool;
  var blendMode: other;
  var drawOrder: <none>;
  var normalFade: Bool;
  var normalFadeStart: Float;
  var normalFadeEnd: Float;
  var refMatLib: <none>;
  var editorIcon2: hrt.impl.EditorIcon;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.l3d.Decal, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.normalFadeEnd = 1;
    this.normalFadeStart = 0;
    this.normalFade = false;
    this.blendMode = [unknown enum variant];
    this.autoAlpha = true;
    this.centered = true;
    this.renderMode = "Default";
    this.emissive = 0;
    this.fadeEnd = 1;
    this.fadeStart = 0;
    this.fadePower = 1;
    this.emissiveStrength = 0;
    this.pbrStrength = 1;
    this.normalStrength = 1;
    this.albedoStrength = 1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Decal.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 36)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "albedoMap", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "normalMap", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "pbrMap", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "albedoStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "normalStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "pbrStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "emissiveStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fadePower", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "fadeStart", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fadeEnd", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "emissive", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[11] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "renderMode", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "centered", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "autoAlpha", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[14] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "drawOrder", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "normalFade", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "normalFadeStart", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[17] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "normalFadeEnd", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[18] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "refMatLib", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 36)[19] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 36)[20] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 36)[21] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[22] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[23] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[24] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[25] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[26] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[27] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 36)[28] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 36)[29] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 36)[30] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[31] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[32] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[33] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 36)[34] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 36)[35] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$Decal.serializablePropsFields = <none>(alloc_array([missing expr], 36));
    }
    return hrt.prefab.l3d.$Decal.serializablePropsFields;
  }

  function save(): Dynamic {
    // save@4811
    var obj = this.save();
    if (this.blendMode != [unknown enum variant]) {
      obj["blendMode"] = this.blendMode.constructorIndex;
    }
    return obj;
  }

  function copy(_: hrt.prefab.Prefab) {
    // copy@4810
    this.copy(_tmp_obj);
    this.blendMode = _tmp_obj["blendMode"];
  }

  function load(_: Dynamic) {
    // load@4809
    this.load(obj);
    if (obj["blendMode"] != null) {
      // createEnumIndex@16371
      this.blendMode = createEnumIndex(h2d.$BlendMode, obj["blendMode"], null);
    }
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    var mesh = new h3d.scene.pbr.Decal@16957(defaultUnitCube(), null, parent3d);
    if (this.renderMode != null) {
      if (this.renderMode.length == 16) {
        // string_compare@2484
      }
    }
    if (string_compare(this.renderMode.bytes, "AfterTonemapping", this.renderMode.length) != 0) {
      if (this.renderMode != null) {
        if (this.renderMode.length == 17) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.renderMode.bytes, "BeforeTonemapping", this.renderMode.length) != 0) {
      if (this.renderMode != null) {
        if (this.renderMode.length == 7) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.renderMode.bytes, "Default", this.renderMode.length) != 0) {
      if (this.renderMode != null) {
        if (this.renderMode.length == 7) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.renderMode.bytes, "Terrain", this.renderMode.length) != 0) {
    } else {
      // getShader@3478
      var shader = mesh.material.passes.getShader(h3d.shader.pbr.$DecalOverlay);
      if (shader == null) {
        shader = new h3d.shader.pbr.DecalOverlay@24538();
        // addShader@3472
      }
      // setPassName@3465
      mesh.material.passes.setPassName("afterTonemappingDecal");
      // getShader@3478
      shader = mesh.material.passes.getShader(h3d.shader.pbr.$DecalOverlay);
      if (shader == null) {
        shader = new h3d.shader.pbr.DecalOverlay@24538();
        // addShader@3472
      }
      // setPassName@3465
      mesh.material.passes.setPassName("beforeTonemappingDecal");
      // getShader@3478
      shader = mesh.material.passes.getShader(h3d.shader.pbr.$DecalPBR);
      if (shader == null) {
        shader = new h3d.shader.pbr.DecalPBR@2910();
        // addShader@3472
      }
    }
    // set_depthWrite@3495
    // set_depthTest@3497
    // set_culling@3494
    // set_castShadows@4571
    return mesh;
  }

  function makeInteractive(): other {
    if (this.editorIcon2 != null) {
      var int = new h3d.scene.Interactive@898([missing expr], this.editorIcon2);
      if (int.flags && 2048 != 0) {
      }
      if (true != false) {
        if (true) {
          int.flags = int.flags || 1;
        } else {
          int.flags = int.flags && 1 ^ -1;
        }
        if (true) {
          if (int.flags && 131072 != 0) {
            int.flags = int.flags || 262144;
          }
        }
      }
      int.flags = int.flags || 2048;
      int.propagateEvents = true;
      int.enableRightButton = true;
      if (int == null) {
      } else {
        if (int. == null) {
          int. = int;
        }
      }
      return int;
    }
    // makeInteractive@4876
    return this.makeInteractive();
  }

  function updateRenderParams() {
    // check@14
    var mesh = if (h3d.scene.$Mesh.check(this.local3d)) {
      this.local3d;
    } else {
      null;
    };
    if (mesh == null) {
      return;
    }
    if (this.refMatLib != null) {
      if (this.refMatLib != "") {
        // lastIndexOf@6
        // substring@9
        var refMatLibPath = this.refMatLib.substring(0, this.refMatLib.lastIndexOf("/", null));
        // lastIndexOf@6
        // substring@9
        var refMatName = this.refMatLib.substring(this.refMatLib.lastIndexOf("/", null) + 1, null);
        // load@11797
        // toPrefab@11790
        var prefabLib = hxd.res.$Loader.currentInstance.load(refMatLibPath).toPrefab().reloadedVersion();
        while (prefabLib.<field12>(hrt.prefab.$Material, null).length > 0) {
          if (prefabLib.<field12>(hrt.prefab.$Material, null).length <= 0) {
            var c = null;
          }
          c = prefabLib.<field12>(hrt.prefab.$Material, null).array[0];
          0++;
          if (c.name != refMatName) {
            continue;
          }
          // check@14
          if (hrt.prefab.$Material.check(c)) {
            var mat = c;
          }
          mat = null;
          this.albedoMap = mat.diffuseMap;
          this.normalMap = mat.normalMap;
          this.pbrMap = mat.specularMap;
          // field@15987
          var materialSetup = field(mat.props, h3d.mat.$MaterialSetup.current.name);
          // field@15987
          this.emissive = field(materialSetup, "emissive");
          // field@15987
          var blend = field(materialSetup, "blend");
          if (blend != null) {
            if (blend.length == 3) {
              // string_compare@2484
            }
          }
          if (string_compare(blend.bytes, "Add", blend.length) != 0) {
            if (blend != null) {
              if (blend.length == 5) {
                // string_compare@2484
              }
            }
            if (string_compare(blend.bytes, "Alpha", blend.length) != 0) {
              if (blend != null) {
                if (blend.length == 8) {
                  // string_compare@2484
                }
              }
              if (string_compare(blend.bytes, "Multiply", blend.length) != 0) {
                this.blendMode = [unknown enum variant];
              }
            }
          }
          // createEnum@16345
          this.blendMode = createEnum(h2d.$BlendMode, blend, null);
        }
      }
    }
    // setBlendMode@3467
    mesh.material.passes.setBlendMode(this.blendMode);
    // parseInt@389
    mesh.material.passes.layer = parseInt(this.drawOrder);
    if (this.renderMode != null) {
      if (this.renderMode.length == 16) {
        // string_compare@2484
      }
    }
    if (string_compare(this.renderMode.bytes, "AfterTonemapping", this.renderMode.length) != 0) {
      if (this.renderMode != null) {
        if (this.renderMode.length == 17) {
          // string_compare@2484
        }
      }
      if (string_compare(this.renderMode.bytes, "BeforeTonemapping", this.renderMode.length) != 0) {
        if (this.renderMode != null) {
          if (this.renderMode.length == 7) {
            // string_compare@2484
          }
        }
      }
    }
    if (string_compare(this.renderMode.bytes, "Default", this.renderMode.length) != 0) {
      if (this.renderMode != null) {
        if (this.renderMode.length == 7) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.renderMode.bytes, "Terrain", this.renderMode.length) != 0) {
    } else {
      // getShader@3478
      var shader = mesh.material.passes.getShader(h3d.shader.pbr.$DecalOverlay);
      if (shader != null) {
        if (this.albedoMap != null) {
        }
        shader.colorTexture__ = null;
        if (shader.colorTexture__ != null) {
          // set_wrap@2624
        }
        shader.constModified = true;
        shader.CENTERED__ = this.centered;
        shader.constModified = true;
        if (this.renderMode == "BeforeTonemapping") {
        }
        shader.GAMMA_CORRECT__ = false;
        shader.constModified = true;
        shader.AUTO_ALPHA__ = this.autoAlpha;
        shader.emissive__ = this.emissive;
        shader.fadePower__ = this.fadePower;
        shader.fadeStart__ = this.fadeStart;
        shader.fadeEnd__ = this.fadeEnd;
        shader.constModified = true;
        shader.USE_NORMAL_FADE__ = this.normalFade;
        shader.normalFadeStart__ = this.normalFadeStart;
        shader.normalFadeEnd__ = this.normalFadeEnd;
      }
      // getShader@3478
      shader = mesh.material.passes.getShader(h3d.shader.pbr.$DecalPBR);
      if (shader != null) {
        if (this.albedoMap != null) {
        }
        shader.albedoTexture__ = null;
        if (this.normalMap != null) {
        }
        shader.normalTexture__ = null;
        if (shader.albedoTexture__ != null) {
          // set_wrap@2624
        }
        if (shader.normalTexture__ != null) {
          // set_wrap@2624
        }
        shader.albedoStrength__ = this.albedoStrength;
        shader.normalStrength__ = this.normalStrength;
        shader.pbrStrength__ = this.pbrStrength;
        shader.emissiveStrength__ = this.emissiveStrength;
        shader.constModified = true;
        if (this.albedoStrength != 0) {
        }
        if (shader.albedoTexture__ != null) {
        }
        shader.USE_ALBEDO__ = false;
        shader.constModified = true;
        if (this.normalStrength != 0) {
        }
        if (shader.normalTexture__ != null) {
        }
        shader.USE_NORMAL__ = false;
        shader.constModified = true;
        shader.CENTERED__ = this.centered;
        shader.fadePower__ = this.fadePower;
        shader.fadeStart__ = this.fadeStart;
        shader.fadeEnd__ = this.fadeEnd;
        shader.constModified = true;
        shader.USE_NORMAL_FADE__ = this.normalFade;
        shader.normalFadeStart__ = this.normalFadeStart;
        shader.normalFadeEnd__ = this.normalFadeEnd;
      }
      var pbrTexture = if (this.pbrMap != null) {
        this.shared.root2d(this.pbrMap, null);
      } else {
        null;
      };
      if (pbrTexture != null) {
        // getShader@3478
        var propsTexture = mesh.material.passes.getShader(h3d.shader.pbr.$PropsTexture);
        if (propsTexture == null) {
          // addShader@3472
          propsTexture = mesh.material.passes.addShader(new h3d.shader.pbr.PropsTexture@13247(null));
        }
        propsTexture.texture__ = pbrTexture;
        // set_wrap@2624
        propsTexture.emissiveValue__ = this.emissive;
      } else {
        // getShader@3478
        // removeShader@3476
      }
      if (this.renderMode == "Default") {
        if (this.emissiveStrength != 0) {
          // setPassName@3465
          mesh.material.passes.setPassName("emissiveDecal");
        } else {
          // setPassName@3465
          mesh.material.passes.setPassName("decal");
        }
      } else {
        // setPassName@3465
        mesh.material.passes.setPassName("terrainDecal");
      }
    }
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    // updateRenderParams@32807
    this.updateRenderParams();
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
    this.albedoMap = obj["albedoMap"];
    this.normalMap = obj["normalMap"];
    this.pbrMap = obj["pbrMap"];
    if (obj["albedoStrength"] != null) {
    }
    this.albedoStrength = 1;
    if (obj["normalStrength"] != null) {
    }
    this.normalStrength = 1;
    if (obj["pbrStrength"] != null) {
    }
    this.pbrStrength = 1;
    if (obj["emissiveStrength"] != null) {
    }
    this.emissiveStrength = 0;
    if (obj["fadePower"] != null) {
    }
    this.fadePower = 1;
    if (obj["fadeStart"] != null) {
    }
    this.fadeStart = 0;
    if (obj["fadeEnd"] != null) {
    }
    this.fadeEnd = 1;
    if (obj["emissive"] != null) {
    }
    this.emissive = 0;
    if (obj["renderMode"] != null) {
    }
    this.renderMode = "Default";
    if (obj["centered"] != null) {
    }
    this.centered = true;
    if (obj["autoAlpha"] != null) {
    }
    this.autoAlpha = true;
    this.drawOrder = obj["drawOrder"];
    if (obj["normalFade"] != null) {
    }
    if (obj["normalFade"]) {
    }
    this.normalFade = false;
    if (obj["normalFadeStart"] != null) {
    }
    this.normalFadeStart = 0;
    if (obj["normalFadeEnd"] != null) {
    }
    this.normalFadeEnd = 1;
    this.refMatLib = obj["refMatLib"];
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.albedoMap = obj.albedoMap;
    this.normalMap = obj.normalMap;
    this.pbrMap = obj.pbrMap;
    this.albedoStrength = obj.albedoStrength;
    this.normalStrength = obj.normalStrength;
    this.pbrStrength = obj.pbrStrength;
    this.emissiveStrength = obj.emissiveStrength;
    this.fadePower = obj.fadePower;
    this.fadeStart = obj.fadeStart;
    this.fadeEnd = obj.fadeEnd;
    this.emissive = obj.emissive;
    this.renderMode = obj.renderMode;
    this.centered = obj.centered;
    this.autoAlpha = obj.autoAlpha;
    this.blendMode = obj.blendMode;
    this.drawOrder = obj.drawOrder;
    this.normalFade = obj.normalFade;
    this.normalFadeStart = obj.normalFadeStart;
    this.normalFadeEnd = obj.normalFadeEnd;
    this.refMatLib = obj.refMatLib;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.albedoMap != null) {
      obj["albedoMap"] = this.albedoMap;
    }
    if (this.normalMap != null) {
      obj["normalMap"] = this.normalMap;
    }
    if (this.pbrMap != null) {
      obj["pbrMap"] = this.pbrMap;
    }
    if (this.albedoStrength != 1) {
      obj["albedoStrength"] = this.albedoStrength;
    }
    if (this.normalStrength != 1) {
      obj["normalStrength"] = this.normalStrength;
    }
    if (this.pbrStrength != 1) {
      obj["pbrStrength"] = this.pbrStrength;
    }
    if (this.emissiveStrength != 0) {
      obj["emissiveStrength"] = this.emissiveStrength;
    }
    if (this.fadePower != 1) {
      obj["fadePower"] = this.fadePower;
    }
    if (this.fadeStart != 0) {
      obj["fadeStart"] = this.fadeStart;
    }
    if (this.fadeEnd != 1) {
      obj["fadeEnd"] = this.fadeEnd;
    }
    if (this.emissive != 0) {
      obj["emissive"] = this.emissive;
    }
    if (this.renderMode != "Default") {
      obj["renderMode"] = this.renderMode;
    }
    if (this.centered != true) {
      obj["centered"] = this.centered;
    }
    if (this.autoAlpha != true) {
      obj["autoAlpha"] = this.autoAlpha;
    }
    if (this.drawOrder != null) {
      obj["drawOrder"] = this.drawOrder;
    }
    if (this.normalFade != false) {
      obj["normalFade"] = this.normalFade;
    }
    if (this.normalFadeStart != 0) {
      obj["normalFadeStart"] = this.normalFadeStart;
    }
    if (this.normalFadeEnd != 1) {
      obj["normalFadeEnd"] = this.normalFadeEnd;
    }
    if (this.refMatLib != null) {
      obj["refMatLib"] = this.refMatLib;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

