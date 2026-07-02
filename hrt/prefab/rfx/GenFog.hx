// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.$GenFogFunc extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    // __constructor__@28951
    __constructor__(this);
  }
}

class hrt.prefab.rfx.$GenFogShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.dotThreshold__ = 0;
    this.lightColor__ = new h3d.VectorImpl@664(0, 0, 0);
    this.lightDirection__ = new h3d.VectorImpl@664(0, 0, 0);
    this.noiseAmount__ = new h3d.VectorImpl@664(0, 0, 0);
    this.noiseSpeed__ = 0;
    this.noiseScale__ = 0;
    this.useNoise__ = false;
    this.position__ = new h3d.VectorImpl@664(0, 0, 0);
    this.usePosition__ = false;
    this.endColor__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.startColor__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.heightOpacity__ = 0;
    this.heightScale__ = 0;
    this.startHeight__ = 0;
    this.cameraDistance__ = 0;
    this.distanceOpacity__ = 0;
    this.distanceScale__ = 0;
    this.startDistance__ = 0;
    this.intensity__ = 0;
  }
}

class hrt.prefab.rfx.$GenFogBlendShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.dotThreshold2__ = 0;
    this.lightColor2__ = new h3d.VectorImpl@664(0, 0, 0);
    this.lightDirection2__ = new h3d.VectorImpl@664(0, 0, 0);
    this.noiseAmount2__ = new h3d.VectorImpl@664(0, 0, 0);
    this.noiseSpeed2__ = 0;
    this.noiseScale2__ = 0;
    this.useNoise2__ = false;
    this.position2__ = new h3d.VectorImpl@664(0, 0, 0);
    this.usePosition2__ = false;
    this.endColor2__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.startColor2__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.heightOpacity2__ = 0;
    this.heightScale2__ = 0;
    this.startHeight2__ = 0;
    this.distanceOpacity2__ = 0;
    this.distanceScale2__ = 0;
    this.startDistance2__ = 0;
    this.intensity2__ = 0;
    this.dotThreshold1__ = 0;
    this.lightColor1__ = new h3d.VectorImpl@664(0, 0, 0);
    this.lightDirection1__ = new h3d.VectorImpl@664(0, 0, 0);
    this.noiseAmount1__ = new h3d.VectorImpl@664(0, 0, 0);
    this.noiseSpeed1__ = 0;
    this.noiseScale1__ = 0;
    this.useNoise1__ = false;
    this.position1__ = new h3d.VectorImpl@664(0, 0, 0);
    this.usePosition1__ = false;
    this.endColor1__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.startColor1__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.heightOpacity1__ = 0;
    this.heightScale1__ = 0;
    this.startHeight1__ = 0;
    this.distanceOpacity1__ = 0;
    this.distanceScale1__ = 0;
    this.startDistance1__ = 0;
    this.intensity1__ = 0;
    this.cameraDistance__ = 0;
    this.blendFactor__ = 0;
  }
}

class hrt.prefab.rfx.$GenFog extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.lightAngle = 90;
    this.lightColor = 16777215;
    this.intensity = 1;
    this.fogPassBlend = null;
    this.fogPass = null;
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$GenFog.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 29)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 29)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "startDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 29)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "endDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 29)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "distanceOpacity", type: [unknown enum variant]};
      alloc_array([missing expr], 29)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "distanceFixed", type: [unknown enum variant]};
      alloc_array([missing expr], 29)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "startHeight", type: [unknown enum variant]};
      alloc_array([missing expr], 29)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "endHeight", type: [unknown enum variant]};
      alloc_array([missing expr], 29)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "heightOpacity", type: [unknown enum variant]};
      alloc_array([missing expr], 29)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "startOpacity", type: [unknown enum variant]};
      alloc_array([missing expr], 29)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "endOpacity", type: [unknown enum variant]};
      alloc_array([missing expr], 29)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "startColor", type: [unknown enum variant]};
      alloc_array([missing expr], 29)[11] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "endColor", type: [unknown enum variant]};
      alloc_array([missing expr], 29)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "renderMode", type: [unknown enum variant]};
      alloc_array([missing expr], 29)[13] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "noise", type: null};
      alloc_array([missing expr], 29)[14] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "posX", type: [unknown enum variant]};
      alloc_array([missing expr], 29)[15] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "posY", type: [unknown enum variant]};
      alloc_array([missing expr], 29)[16] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "posZ", type: [unknown enum variant]};
      alloc_array([missing expr], 29)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "usePosition", type: [unknown enum variant]};
      alloc_array([missing expr], 29)[18] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "lightColor", type: [unknown enum variant]};
      alloc_array([missing expr], 29)[19] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "lightColorAmount", type: [unknown enum variant]};
      alloc_array([missing expr], 29)[20] = {defaultValue: 90, hasSetter: false, meta: new dynobj@10325(), name: "lightAngle", type: [unknown enum variant]};
      alloc_array([missing expr], 29)[21] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 29)[22] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 29)[23] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 29)[24] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 29)[25] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 29)[26] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 29)[27] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 29)[28] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$GenFog.serializablePropsFields = <none>(alloc_array([missing expr], 29));
    }
    return hrt.prefab.rfx.$GenFog.serializablePropsFields;
  }
}

// <failed to decompile class hrt.prefab.rfx.GenFog>

static function <none>(f: hrt.prefab.rfx.GenFog, _: Float) {
  f.fogPassBlend.shader.blendFactor__ = reg1;
}

