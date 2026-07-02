// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.$GroundDistortionShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.speed__ = 0;
    this.scale__ = 0;
    this.endIntensity__ = 0;
    this.startIntensity__ = 0;
    this.endDistance__ = 0;
    this.startDistance__ = 0;
    // __constructor__@28951
    __constructor__(this);
  }
}

class prefab.GroundDistortion extends hrt.prefab.rfx.RendererFX {
  var startDistance: Float;
  var endDistance: Float;
  var startIntensity: Float;
  var endIntensity: Float;
  var speed: Float;
  var scale: Float;
  var texture: <none>;
  var pass: h3d.pass.ScreenFx;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$GroundDistortion.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 15)[0] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "startDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "endDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "startIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "endIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "speed", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scale", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "texture", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[7] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: null};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 15)[8] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 15)[9] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 15)[14] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$GroundDistortion.serializablePropsFields = <none>(alloc_array([missing expr], 15));
    }
    return prefab.$GroundDistortion.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.GroundDistortion, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.scale = 1;
    this.speed = 1;
    this.endIntensity = 1;
    this.startIntensity = 0;
    this.endDistance = 1;
    this.startDistance = 0.5;
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  function makeInstance() {
    // makeInstance@4771
    this.makeInstance();
    this.pass = new h3d.pass.ScreenFx@972(new prefab.GroundDistortionShader@33306(), null);
  }

  function end(step: h3d.scene.Renderer, _: other) {
    if (step == [unknown enum variant]) {
      r.passObjects("GroundDistortion");
      // get@3727
      var ldr = r.ctx.globals.get("ldrMap");
      // math_round@16697
      // math_round@16697
      // allocTarget@3741
      var ldrCopy = allocTarget(r.ctx.textures, "ldrDistorted", math_round(r.ctx.renderResolutionWidth * 1), math_round(r.ctx.renderResolutionHeight * 1), true, null, null);
      // run@18504
      run(ldr, ldrCopy, null, null, null, null, null);
      this.pass.shader.startDistance__ = this.startDistance;
      this.pass.shader.endDistance__ = this.endDistance;
      this.pass.shader.startIntensity__ = this.startIntensity / 100;
      this.pass.shader.endIntensity__ = this.endIntensity / 100;
      this.pass.shader.speed__ = this.speed;
      this.pass.shader.scale__ = this.scale;
      this.pass.shader.source__ = ldrCopy;
      if (this.texture != null) {
        // load@11797
        // toTexture@11785
        this.pass.shader.noise__ = hxd.res.$Loader.currentInstance.load(this.texture).toTexture();
        // set_wrap@2624
      } else {
        // fromColor@2883
        this.pass.shader.noise__ = fromColor(0, null);
      }
      // render@6564
      this.pass.render();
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
    // __makeInternal@6430
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@6435
    this.copyFromDynamic(obj);
    if (obj["startDistance"] != null) {
    }
    this.startDistance = 0.5;
    if (obj["endDistance"] != null) {
    }
    this.endDistance = 1;
    if (obj["startIntensity"] != null) {
    }
    this.startIntensity = 0;
    if (obj["endIntensity"] != null) {
    }
    this.endIntensity = 1;
    if (obj["speed"] != null) {
    }
    this.speed = 1;
    if (obj["scale"] != null) {
    }
    this.scale = 1;
    this.texture = obj["texture"];
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6436
    this.copyFromOther(obj);
    obj = obj;
    this.startDistance = obj.startDistance;
    this.endDistance = obj.endDistance;
    this.startIntensity = obj.startIntensity;
    this.endIntensity = obj.endIntensity;
    this.speed = obj.speed;
    this.scale = obj.scale;
    this.texture = obj.texture;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6437
    obj = this.copyToDynamic(obj);
    if (this.startDistance != 0.5) {
      obj["startDistance"] = this.startDistance;
    }
    if (this.endDistance != 1) {
      obj["endDistance"] = this.endDistance;
    }
    if (this.startIntensity != 0) {
      obj["startIntensity"] = this.startIntensity;
    }
    if (this.endIntensity != 1) {
      obj["endIntensity"] = this.endIntensity;
    }
    if (this.speed != 1) {
      obj["speed"] = this.speed;
    }
    if (this.scale != 1) {
      obj["scale"] = this.scale;
    }
    if (this.texture != null) {
      obj["texture"] = this.texture;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6438
    this.postCloneInit();
  }
}

