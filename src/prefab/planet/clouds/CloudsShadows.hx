// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.clouds.$CloudsShadowsShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.steps__ = 4;
    this.planetCenter__ = new h3d.VectorImpl@664(0, 0, 0);
    this.intensity__ = 0;
    this.alpha__ = 0;
    // __constructor__@39726
    __constructor__(this);
  }
}

class prefab.planet.clouds.CloudsShadows extends hrt.prefab.rfx.RendererFX {
  var shader: prefab.planet.clouds.CloudsShadowsShader;
  var pass: h3d.pass.ScreenFx;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.clouds.$CloudsShadows.serializablePropsFields == null) {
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
      prefab.planet.clouds.$CloudsShadows.serializablePropsFields = <none>(alloc_array([missing expr], 8));
    }
    return prefab.planet.clouds.$CloudsShadows.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.planet.clouds.CloudsShadows, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.pass = new h3d.pass.ScreenFx@972(new h3d.shader.ScreenShader@973(), null);
    this.shader = new prefab.planet.clouds.CloudsShadowsShader@34269();
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  function __newInit(c: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(p, c);
    // setBlendMode@3467
    this.pass.pass.setBlendMode([unknown enum variant]);
    // addShader@3472
  }

  function end(step: h3d.scene.Renderer, _: other) {
    if (getCloudsQuality() == 0) {
      return;
    }
    // type_enum_eq@16377
    if (type_enum_eq(step, Custom("afterFullScreenLights"))) {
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
    this.shader = new prefab.planet.clouds.CloudsShadowsShader@34269();
    this.pass = new h3d.pass.ScreenFx@972(new h3d.shader.ScreenShader@973(), null);
  }
}

