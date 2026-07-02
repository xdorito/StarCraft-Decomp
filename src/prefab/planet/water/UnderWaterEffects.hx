// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.water.UnderWater extends hrt.prefab.rfx.RendererFX {
  var waterObject: prefab.planet.water.WaterObject;
  var pass: h3d.pass.ScreenFx;
  var causticPass: h3d.pass.ScreenFx;
  var distortionPass: h3d.pass.ScreenFx;
  var lightShaftPass: h3d.pass.ScreenFx;
  var prevSunPower: Float;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.water.$UnderWater.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 8)[0] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 8)[1] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 8)[2] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 8)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.planet.water.$UnderWater.serializablePropsFields = <none>(alloc_array([missing expr], 8));
    }
    return prefab.planet.water.$UnderWater.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.planet.water.UnderWater, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  function makeInstance() {
    // makeInstance@4771
    this.makeInstance();
    this.pass = new h3d.pass.ScreenFx@972(new prefab.planet.water.UnderWaterShader@34601(), null);
    // setBlendMode@3467
    this.pass.pass.setBlendMode([unknown enum variant]);
    this.causticPass = new h3d.pass.ScreenFx@972(new prefab.planet.water.CausticShader@34568(), null);
    // setBlendMode@3467
    this.causticPass.pass.setBlendMode([unknown enum variant]);
    this.distortionPass = new h3d.pass.ScreenFx@972(new prefab.planet.water.Distortion@34579(), null);
    // setBlendMode@3467
    this.distortionPass.pass.setBlendMode([unknown enum variant]);
    this.lightShaftPass = new h3d.pass.ScreenFx@972(new prefab.planet.water.LightShaft@34590(), null);
    // setBlendMode@3467
    this.lightShaftPass.pass.setBlendMode([unknown enum variant]);
  }

  function begin(step: h3d.scene.Renderer, _: other) {
    if (step == [unknown enum variant]) {
      var renderer = r;
      var sun = renderer.sun;
      if (sun != null) {
        // underWaterExtinction@7813
        var lightExtinction = 1 - this.waterObject.underWaterExtinction(r.ctx.camera.pos);
        this.prevSunPower = sun.power;
        sun.pbr.lightColor__.x = sun.pbr.lightColor__.x * lightExtinction;
        sun.pbr.lightColor__.y = sun.pbr.lightColor__.y * lightExtinction;
        sun.pbr.lightColor__.z = sun.pbr.lightColor__.z * lightExtinction;
        renderer.pbrIndirect.irrPower__ = renderer.pbrIndirect.irrPower__ * lightExtinction;
      }
    }
  }

  function end(step: h3d.scene.Renderer, _: other) {
    var waterPrefab = this.waterObject.waterPrefab;
    if (step == [unknown enum variant]) {
      var causticTex = waterPrefab.causticTexture;
      if (causticTex != null) {
        this.causticPass.shader.normal__ = r.textures.normal;
        // load@11797
        // toTexture@11785
        this.causticPass.shader.texture__ = hxd.res.$Loader.currentInstance.load(causticTex).toTexture();
        // set_wrap@2624
        this.causticPass.shader.intensity__ = waterPrefab.causticIntensity;
        this.causticPass.shader.scale__ = waterPrefab.causticScale;
        this.causticPass.shader.scale2__ = waterPrefab.causticScale2;
        this.causticPass.shader.speed__ = waterPrefab.causticSpeed;
        this.causticPass.shader.speed2__ = waterPrefab.causticSpeed2;
        this.causticPass.shader.chromaticAberration__ = waterPrefab.chromaticAberration;
        this.causticPass.shader.waterRadius__ = this.waterObject.radius;
        this.causticPass.shader.depthRange__ = waterPrefab.causticRange;
        // render@6564
        this.causticPass.render();
      }
      var sun = r.sun;
      if (sun != null) {
        sun.power = this.prevSunPower;
      }
    }
    if (step == [unknown enum variant]) {
      this.pass.shader.waterRadius__ = this.waterObject.radius;
      this.pass.shader.endDist__ = waterPrefab.underWaterDist;
      this.pass.shader.minOpacity__ = waterPrefab.underWaterMinOpacity;
      this.pass.shader.extinction__ = waterPrefab.underWaterExtinction;
      this.pass.shader.color__ = this.waterObject.waterSurfaceShader.underWaterColor__;
      this.pass.shader.lightFactor__ = this.waterObject.lightFactor;
      // render@6564
      this.pass.render();
      this.lightShaftPass.shader.waterRadius__ = this.waterObject.radius;
      this.lightShaftPass.shader.lightFactor__ = this.waterObject.lightFactor;
      this.lightShaftPass.shader.frequency__ = waterPrefab.underWaterShaftFrequency;
      this.lightShaftPass.shader.lacunarity__ = waterPrefab.underWaterShaftLacunarity;
      this.lightShaftPass.shader.persistence__ = waterPrefab.underWaterShaftPersistence;
      this.lightShaftPass.shader.speed__ = waterPrefab.underWaterShaftSpeed;
      this.lightShaftPass.shader.speedMult__ = waterPrefab.underWaterShaftSpeedMult;
      this.lightShaftPass.shader.octaves__ = waterPrefab.underWaterShaftOctaves;
      this.lightShaftPass.shader.intensity__ = waterPrefab.underWaterShaftIntensity;
      this.lightShaftPass.shader.distance__ = waterPrefab.underWaterShaftDistance;
      this.lightShaftPass.shader.maxDepth__ = waterPrefab.underWaterShaftMaxDepth;
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@6433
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
    // __makeInternal@6430
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@6435
    this.copyFromDynamic(obj);
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6436
    this.copyFromOther(obj);
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6437
    obj = this.copyToDynamic(obj);
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6438
    this.postCloneInit();
  }
}

class prefab.planet.water.$Distortion extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.intensity__ = 0;
    this.scrollSpeed__ = 0;
    this.scale__ = 0;
    // __constructor__@6575
    __constructor__(this);
  }
}

class prefab.planet.water.$LightShaft extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.maxDepth__ = 0;
    this.speed__ = 0;
    this.intensity__ = 0;
    this.frequency__ = 0;
    this.speedMult__ = 0;
    this.persistence__ = 0;
    this.lacunarity__ = 0;
    this.octaves__ = 0;
    this.distance__ = 0;
    this.lightFactor__ = 0;
    this.waterRadius__ = 0;
    // __constructor__@28951
    __constructor__(this);
  }
}

class prefab.planet.water.$UnderWaterShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.lightFactor__ = 0;
    this.extinction__ = 0;
    this.minOpacity__ = 0;
    this.endDist__ = 0;
    this.falloff__ = 0;
    this.waterRadius__ = 0;
    // __constructor__@28951
    __constructor__(this);
  }
}

