// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.Material extends hrt.prefab.Material {
  var referenceBase: <none>;
  var tilingBase: Float;
  var referenceR: <none>;
  var tilingR: Float;
  var referenceG: <none>;
  var tilingG: Float;
  var referenceB: <none>;
  var tilingB: Float;
  var maskMode: <none>;
  var layerMask: <none>;
  var maskScale: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$Material.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 26)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "referenceBase", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "tilingBase", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "referenceR", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "tilingR", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "referenceG", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "tilingG", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "referenceB", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "tilingB", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "maskMode", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "layerMask", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[10] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "maskScale", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "wrapRepeat", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "diffuseMap", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[13] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "normalMap", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[14] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "specularMap", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[15] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "materialName", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[16] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mainPassName", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "refMatLib", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[18] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "overrides", type: PArray([unknown enum variant])};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 26)[19] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 26)[20] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[21] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[22] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[23] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[24] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 26)[25] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$Material.serializablePropsFields = <none>(alloc_array([missing expr], 26));
    }
    return prefab.$Material.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.Material, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.maskScale = 1;
    this.maskMode = "VertexColor";
    this.tilingB = 1;
    this.tilingG = 1;
    this.tilingR = 1;
    this.tilingBase = 1;
    // __constructor__@24678
    __constructor__(this, parent, contextShared);
  }

  function update(props: h3d.mat.Material, loadTexture: Dynamic, _: Function) {
    // update@24663
    this.update(mat, props, loadTexture);
    var pbrProps = props;
    // getShader@3478
    var vertexColor = mat.passes.getShader(shaders.$MaskFromVertexColor);
    // getShader@3478
    var maskTexture = mat.passes.getShader(shaders.$MaskFromTexture);
    if (pbrProps.preset == "Multilayer") {
      // getShader@3478
      var s = mat.passes.getShader(shaders.$Multilayer);
      if (s == null) {
        s = new shaders.Multilayer@33484();
        // addShader@3472
      }
      if (vertexColor != null) {
        if (this.maskMode != "VertexColor") {
          // removeShader@3476
        }
      }
      if (vertexColor == null) {
        if (this.maskMode == "VertexColor") {
          vertexColor = new shaders.MaskFromVertexColor@33482();
          // addShader@3472
        }
      }
      if (maskTexture != null) {
        if (this.maskMode == "VertexColor") {
          // removeShader@3476
        }
      }
      if (maskTexture == null) {
        if (this.maskMode != "VertexColor") {
          maskTexture = new shaders.MaskFromTexture@33483();
          // addShader@3472
        }
      }
      if (maskTexture != null) {
        if (this.layerMask != null) {
        } else {
          // fromColor@2883
        }
        maskTexture.maskTex__ = fromColor(0, null);
        // set_wrap@2624
        maskTexture.maskScale__ = this.maskScale;
      }
      // getShader@3478
      var propsValues = mat.passes.getShader(h3d.shader.pbr.$PropsValues);
      if (propsValues != null) {
      }
      s.emissiveValue__ = 0;
      s.constModified = true;
      if (this.referenceR != null) {
      }
      if (this.referenceR != "") {
      }
      s.LAYER_R__ = false;
      s.constModified = true;
      if (this.referenceG != null) {
      }
      if (this.referenceG != "") {
      }
      s.LAYER_G__ = false;
      s.constModified = true;
      if (this.referenceB != null) {
      }
      if (this.referenceB != "") {
      }
      s.LAYER_B__ = false;
      s.tilingBase__ = this.tilingBase;
      s.tilingR__ = this.tilingR;
      s.tilingG__ = this.tilingG;
      s.tilingB__ = this.tilingB;
      if (this.referenceBase != null) {
        var m = h3d.mat.$MaterialSetup.current.database();
        // load@11797
        // toPrefab@11790
        if (m != null) {
          // get_texture@4577
          s.albedo__ = m.get_texture();
          // get_normalMap@4579
          s.normal__ = m.get_normalMap();
          s.mrao__ = m.model();
          // set_wrap@2624
          // set_wrap@2624
          // set_wrap@2624
        }
      }
      if (s.LAYER_R__) {
        m = h3d.mat.$MaterialSetup.current.database();
        // load@11797
        // toPrefab@11790
        if (m != null) {
          // get_texture@4577
          s.albedoR__ = m.get_texture();
          // get_normalMap@4579
          s.normalR__ = m.get_normalMap();
          s.mraoR__ = m.model();
          // set_wrap@2624
          // set_wrap@2624
          // set_wrap@2624
        } else {
          s.constModified = true;
          s.LAYER_R__ = false;
        }
      }
      if (s.LAYER_G__) {
        m = h3d.mat.$MaterialSetup.current.database();
        // load@11797
        // toPrefab@11790
        if (m != null) {
          // get_texture@4577
          s.albedoG__ = m.get_texture();
          // get_normalMap@4579
          s.normalG__ = m.get_normalMap();
          s.mraoG__ = m.model();
          // set_wrap@2624
          // set_wrap@2624
          // set_wrap@2624
        } else {
          s.constModified = true;
          s.LAYER_G__ = false;
        }
      }
      if (s.LAYER_B__) {
        m = h3d.mat.$MaterialSetup.current.database();
        // load@11797
        // toPrefab@11790
        if (m != null) {
          // get_texture@4577
          s.albedoB__ = m.get_texture();
          // get_normalMap@4579
          s.normalB__ = m.get_normalMap();
          s.mraoB__ = m.model();
          // set_wrap@2624
          // set_wrap@2624
          // set_wrap@2624
        } else {
          s.constModified = true;
          s.LAYER_B__ = false;
        }
      }
    } else {
      if (vertexColor != null) {
        // removeShader@3476
      }
      if (maskTexture != null) {
        // removeShader@3476
      }
      // getShader@3478
      s = mat.passes.getShader(shaders.$Multilayer);
      if (s != null) {
        // removeShader@3476
      }
    }
    if (this.mainPassName != null) {
      // toLowerCase@1
      // indexOf@5
      if (0 <= this.mainPassName.toLowerCase().indexOf("decal", null)) {
        // getShader@3478
        var sv = mat.passes.getShader(h3d.shader.pbr.$StrengthValues);
        if (sv != null) {
          // removeShader@3476
        }
        sv = new h3d.shader.pbr.StrengthValues@21699(null, null, null, null);
      }
    }
  }

  function updateInstance(_: <none>) {
    // updateInstance@24666
    this.updateInstance(propName);
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@24668
    this.edit2(ctx);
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
    // __makeInternal@4767
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@24672
    this.copyFromDynamic(obj);
    this.referenceBase = obj["referenceBase"];
    if (obj["tilingBase"] != null) {
    }
    this.tilingBase = 1;
    this.referenceR = obj["referenceR"];
    if (obj["tilingR"] != null) {
    }
    this.tilingR = 1;
    this.referenceG = obj["referenceG"];
    if (obj["tilingG"] != null) {
    }
    this.tilingG = 1;
    this.referenceB = obj["referenceB"];
    if (obj["tilingB"] != null) {
    }
    this.tilingB = 1;
    if (obj["maskMode"] != null) {
    }
    this.maskMode = "VertexColor";
    this.layerMask = obj["layerMask"];
    if (obj["maskScale"] != null) {
    }
    this.maskScale = 1;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@24673
    this.copyFromOther(obj);
    obj = obj;
    this.referenceBase = obj.referenceBase;
    this.tilingBase = obj.tilingBase;
    this.referenceR = obj.referenceR;
    this.tilingR = obj.tilingR;
    this.referenceG = obj.referenceG;
    this.tilingG = obj.tilingG;
    this.referenceB = obj.referenceB;
    this.tilingB = obj.tilingB;
    this.maskMode = obj.maskMode;
    this.layerMask = obj.layerMask;
    this.maskScale = obj.maskScale;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@24674
    obj = this.copyToDynamic(obj);
    if (this.referenceBase != null) {
      obj["referenceBase"] = this.referenceBase;
    }
    if (this.tilingBase != 1) {
      obj["tilingBase"] = this.tilingBase;
    }
    if (this.referenceR != null) {
      obj["referenceR"] = this.referenceR;
    }
    if (this.tilingR != 1) {
      obj["tilingR"] = this.tilingR;
    }
    if (this.referenceG != null) {
      obj["referenceG"] = this.referenceG;
    }
    if (this.tilingG != 1) {
      obj["tilingG"] = this.tilingG;
    }
    if (this.referenceB != null) {
      obj["referenceB"] = this.referenceB;
    }
    if (this.tilingB != 1) {
      obj["tilingB"] = this.tilingB;
    }
    if (this.maskMode != "VertexColor") {
      obj["maskMode"] = this.maskMode;
    }
    if (this.layerMask != null) {
      obj["layerMask"] = this.layerMask;
    }
    if (this.maskScale != 1) {
      obj["maskScale"] = this.maskScale;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@24675
    this.postCloneInit();
  }
}

