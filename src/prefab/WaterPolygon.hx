// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.$DistortionFromNormal extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.intensity__ = 0;
    // __constructor__@3459
    __constructor__(this);
  }
}

class prefab.WaterPolygon extends hrt.prefab.l3d.Polygon {
  var shader: prefab.WaterPolygonShader;
  var distortionShader: prefab.DistortionFromNormal;
  var colorGradient: Dynamic;
  var roughness: Float;
  var metalness: Float;
  var opacityPower: Float;
  var minOpacity: Float;
  var maxDepth: Float;
  var normalMap: <none>;
  var waveIntensity: Float;
  var waveScale: Float;
  var waveSpeed: Float;
  var secondWaveScale: Float;
  var secondWaveRotate: Float;
  var secondWaveSpeed: Float;
  var depthOffset: Float;
  var distortion: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$WaterPolygon.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 33)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "colorGradient", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[1] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "roughness", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "metalness", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[3] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "opacityPower", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[4] = {defaultValue: 0.3, hasSetter: false, meta: new dynobj@10325(), name: "minOpacity", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[5] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "maxDepth", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "normalMap", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "waveIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "waveScale", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "waveSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "secondWaveScale", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[11] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "secondWaveRotate", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "secondWaveSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[13] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "depthOffset", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[14] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "distortion", type: [unknown enum variant]};
      alloc_array([missing expr], 33)[15] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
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
      prefab.$WaterPolygon.serializablePropsFields = <none>(alloc_array([missing expr], 33));
    }
    return prefab.$WaterPolygon.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.WaterPolygon, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.distortion = 0.5;
    this.depthOffset = 0.1;
    this.waveSpeed = 1;
    this.waveScale = 1;
    this.waveIntensity = 1;
    this.normalMap = null;
    this.maxDepth = 5;
    this.minOpacity = 0.3;
    this.opacityPower = 5;
    this.metalness = 0;
    this.roughness = 0.1;
    // __constructor__@20963
    __constructor__(this, parent, contextShared);
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    var obj = new h3d.scene.Mesh@794(null, null, parent);
    // setPassName@3465
    obj.material.passes.setPassName("decal");
    // setBlendMode@3467
    obj.material.passes.setBlendMode([unknown enum variant]);
    // set_depthWrite@3495
    // set_castShadows@4571
    this.shader = new prefab.WaterPolygonShader@14894();
    this.distortionShader = new prefab.DistortionFromNormal@33761();
    return obj;
  }

  function updateInstance(_: <none>) {
    // updateInstance@20972
    this.updateInstance(propName);
    if (this.shader != null) {
      if (this.colorGradient == null) {
        // fromColor@2883
      } else {
        // getTextureFromValue@31532
      }
      this.shader.colorGradient__ = getTextureFromValue(this.colorGradient, null);
      // set_wrap@2624
      this.shader.roughnessValue__ = this.roughness;
      this.shader.opacityPower__ = this.opacityPower;
      this.shader.maxDepth__ = this.maxDepth;
      if (this.normalMap != null) {
      } else {
        // fromColor@2883
      }
      this.shader.normalMap__ = fromColor(8355839, null);
      // set_wrap@2624
      this.shader.waveIntensity__ = this.waveIntensity;
      this.shader.waveScale__ = this.waveScale;
      this.shader.waveSpeed__ = this.waveSpeed;
      this.shader.secondWaveScale__ = this.secondWaveScale;
      // math_cos@16700
      // math_sin@16701
      this.shader.secondWaveRotate__.x = math_cos(this.secondWaveRotate * 3.141592653589793 / 180);
      this.shader.secondWaveRotate__.y = math_sin(this.secondWaveRotate * 3.141592653589793 / 180);
      this.shader.secondWaveRotate__.z = 0;
      this.shader.secondWaveSpeed__ = this.secondWaveSpeed;
      this.shader.metalnessValue__ = this.metalness;
      this.shader.minOpacity__ = this.minOpacity;
    }
    if (this.distortionShader != null) {
      this.distortionShader.intensity__ = this.distortion;
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    this.edit2(ctx);
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Color");
    element = new hide.kit.Texture@24885(element, "colorGradient");
    // set_label@24711
    element.fieldName = "colorGradient";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@38930
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.colorGradient = temp.0.get_value();
    };
    // closure : <none>@38931
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "roughness", 0, 1);
    element = new hide.kit.Range@16892("Roughness");
    element.fieldName = "roughness";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38932
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.roughness = temp.1.get_value();
    };
    // closure : <none>@38933
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "metalness", 0, 1);
    element = new hide.kit.Range@16892("Metalness");
    element.fieldName = "metalness";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38934
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.metalness = temp.1.get_value();
    };
    // closure : <none>@38935
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "opacityPower", 0, 5);
    element = new hide.kit.Range@16892("Opacity Power");
    element.fieldName = "opacityPower";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38936
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.opacityPower = temp.1.get_value();
    };
    // closure : <none>@38937
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "maxDepth", 0, 4);
    element = new hide.kit.Range@16892("Lake Max Depth");
    element.fieldName = "maxDepth";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38938
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.maxDepth = temp.1.get_value();
    };
    // closure : <none>@38939
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "minOpacity", 0, 1);
    element = new hide.kit.Range@16892("Min Opacity");
    element.fieldName = "minOpacity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38940
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.minOpacity = temp.1.get_value();
    };
    // closure : <none>@38941
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Wave");
    element = new hide.kit.File@16481(element, "normalMap");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "normalMap";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38942
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.normalMap = temp.1.get_value();
    };
    // closure : <none>@38943
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "waveIntensity", 0, 10);
    element = new hide.kit.Range@16892("Wave Intensity");
    element.fieldName = "waveIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38944
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.waveIntensity = temp.1.get_value();
    };
    // closure : <none>@38945
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "waveScale", 0, 4);
    element = new hide.kit.Range@16892("Wave Scale");
    element.fieldName = "waveScale";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38946
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.waveScale = temp.1.get_value();
    };
    // closure : <none>@38947
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "waveSpeed", 0, 1);
    element = new hide.kit.Range@16892("Wave Speed");
    element.fieldName = "waveSpeed";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38948
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.waveSpeed = temp.1.get_value();
    };
    // closure : <none>@38949
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "secondWaveScale", 0, 4);
    element = new hide.kit.Range@16892("2d Wave Scale");
    element.fieldName = "secondWaveScale";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38950
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.secondWaveScale = temp.1.get_value();
    };
    // closure : <none>@38951
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "secondWaveRotate", -180, 180);
    element = new hide.kit.Range@16892("2d Wave Rotate");
    element.fieldName = "secondWaveRotate";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38952
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.secondWaveRotate = temp.1.get_value();
    };
    // closure : <none>@38953
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "secondWaveSpeed", 0, 1);
    element = new hide.kit.Range@16892("2d Wave Speed");
    element.fieldName = "secondWaveSpeed";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38954
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.secondWaveSpeed = temp.1.get_value();
    };
    // closure : <none>@38955
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Distortion");
    element = new hide.kit.Range@16892(element, "distortion", 0, 1);
    element = new hide.kit.Range@16892("Distortion");
    element.fieldName = "distortion";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38956
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.distortion = temp.1.get_value();
    };
    // closure : <none>@38957
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Misc");
    element = new hide.kit.Range@16892(element, "depthOffset", 0, 1);
    element = new hide.kit.Range@16892("Depth Offset");
    element.fieldName = "depthOffset";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38958
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.depthOffset = temp.1.get_value();
    };
    // closure : <none>@38959
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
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
    // copyFromDynamic@20980
    this.copyFromDynamic(obj);
    this.colorGradient = obj["colorGradient"];
    if (obj["roughness"] != null) {
    }
    this.roughness = 0.1;
    if (obj["metalness"] != null) {
    }
    this.metalness = 0;
    if (obj["opacityPower"] != null) {
    }
    this.opacityPower = 5;
    if (obj["minOpacity"] != null) {
    }
    this.minOpacity = 0.3;
    if (obj["maxDepth"] != null) {
    }
    this.maxDepth = 5;
    this.normalMap = obj["normalMap"];
    if (obj["waveIntensity"] != null) {
    }
    this.waveIntensity = 1;
    if (obj["waveScale"] != null) {
    }
    this.waveScale = 1;
    if (obj["waveSpeed"] != null) {
    }
    this.waveSpeed = 1;
    if (obj["secondWaveScale"] != null) {
    }
    this.secondWaveScale = 0;
    if (obj["secondWaveRotate"] != null) {
    }
    this.secondWaveRotate = 0;
    if (obj["secondWaveSpeed"] != null) {
    }
    this.secondWaveSpeed = 0;
    if (obj["depthOffset"] != null) {
    }
    this.depthOffset = 0.1;
    if (obj["distortion"] != null) {
    }
    this.distortion = 0.5;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@20981
    this.copyFromOther(obj);
    obj = obj;
    this.colorGradient = obj.colorGradient;
    this.roughness = obj.roughness;
    this.metalness = obj.metalness;
    this.opacityPower = obj.opacityPower;
    this.minOpacity = obj.minOpacity;
    this.maxDepth = obj.maxDepth;
    this.normalMap = obj.normalMap;
    this.waveIntensity = obj.waveIntensity;
    this.waveScale = obj.waveScale;
    this.waveSpeed = obj.waveSpeed;
    this.secondWaveScale = obj.secondWaveScale;
    this.secondWaveRotate = obj.secondWaveRotate;
    this.secondWaveSpeed = obj.secondWaveSpeed;
    this.depthOffset = obj.depthOffset;
    this.distortion = obj.distortion;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@20982
    obj = this.copyToDynamic(obj);
    if (this.colorGradient != null) {
      obj["colorGradient"] = this.colorGradient;
    }
    if (this.roughness != 0.1) {
      obj["roughness"] = this.roughness;
    }
    if (this.metalness != 0) {
      obj["metalness"] = this.metalness;
    }
    if (this.opacityPower != 5) {
      obj["opacityPower"] = this.opacityPower;
    }
    if (this.minOpacity != 0.3) {
      obj["minOpacity"] = this.minOpacity;
    }
    if (this.maxDepth != 5) {
      obj["maxDepth"] = this.maxDepth;
    }
    if (this.normalMap != null) {
      obj["normalMap"] = this.normalMap;
    }
    if (this.waveIntensity != 1) {
      obj["waveIntensity"] = this.waveIntensity;
    }
    if (this.waveScale != 1) {
      obj["waveScale"] = this.waveScale;
    }
    if (this.waveSpeed != 1) {
      obj["waveSpeed"] = this.waveSpeed;
    }
    if (this.secondWaveScale != 0) {
      obj["secondWaveScale"] = this.secondWaveScale;
    }
    if (this.secondWaveRotate != 0) {
      obj["secondWaveRotate"] = this.secondWaveRotate;
    }
    if (this.secondWaveSpeed != 0) {
      obj["secondWaveSpeed"] = this.secondWaveSpeed;
    }
    if (this.depthOffset != 0.1) {
      obj["depthOffset"] = this.depthOffset;
    }
    if (this.distortion != 0.5) {
      obj["distortion"] = this.distortion;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@20983
    this.postCloneInit();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.colorGradient = temp.0.get_value();
}

static function <none>(_: prefab.WaterPolygon): Dynamic {
  return reg0.colorGradient;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.roughness = temp.1.get_value();
}

static function <none>(_: prefab.WaterPolygon): Float {
  return reg0.roughness;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.metalness = temp.1.get_value();
}

static function <none>(_: prefab.WaterPolygon): Float {
  return reg0.metalness;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.opacityPower = temp.1.get_value();
}

static function <none>(_: prefab.WaterPolygon): Float {
  return reg0.opacityPower;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.maxDepth = temp.1.get_value();
}

static function <none>(_: prefab.WaterPolygon): Float {
  return reg0.maxDepth;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.minOpacity = temp.1.get_value();
}

static function <none>(_: prefab.WaterPolygon): Float {
  return reg0.minOpacity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.normalMap = temp.1.get_value();
}

static function <none>(_: prefab.WaterPolygon): <none> {
  return reg0.normalMap;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.waveIntensity = temp.1.get_value();
}

static function <none>(_: prefab.WaterPolygon): Float {
  return reg0.waveIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.waveScale = temp.1.get_value();
}

static function <none>(_: prefab.WaterPolygon): Float {
  return reg0.waveScale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.waveSpeed = temp.1.get_value();
}

static function <none>(_: prefab.WaterPolygon): Float {
  return reg0.waveSpeed;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.secondWaveScale = temp.1.get_value();
}

static function <none>(_: prefab.WaterPolygon): Float {
  return reg0.secondWaveScale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.secondWaveRotate = temp.1.get_value();
}

static function <none>(_: prefab.WaterPolygon): Float {
  return reg0.secondWaveRotate;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.secondWaveSpeed = temp.1.get_value();
}

static function <none>(_: prefab.WaterPolygon): Float {
  return reg0.secondWaveSpeed;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.distortion = temp.1.get_value();
}

static function <none>(_: prefab.WaterPolygon): Float {
  return reg0.distortion;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.depthOffset = temp.1.get_value();
}

static function <none>(_: prefab.WaterPolygon): Float {
  return reg0.depthOffset;
}

