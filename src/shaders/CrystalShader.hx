// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.$Crystal extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.tiling__ = 0;
    this.range__ = 0;
    this.color2__ = new h3d.VectorImpl@664(0, 0, 0);
    this.color__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@3459
    __constructor__(this);
  }
}

class shaders.CrystalShader extends hrt.prefab.Shader {
  var mask: <none>;
  var color: Int;
  var color2: Int;
  var range: Float;
  var tiling: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (shaders.$CrystalShader.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 14)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mask", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "color2", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[3] = {defaultValue: 25, hasSetter: false, meta: new dynobj@10325(), name: "range", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "tiling", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[6] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 14)[7] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 14)[8] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 14)[13] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      shaders.$CrystalShader.serializablePropsFields = <none>(alloc_array([missing expr], 14));
    }
    return shaders.$CrystalShader.serializablePropsFields;
  }

  static function __constructor__(parent: shaders.CrystalShader, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.tiling = 1;
    this.range = 25;
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }

  function makeShader(): hxsl.Shader {
    return new shaders.Crystal@34854();
  }

  function updateInstance(_: <none>) {
    // updateInstance@25276
    this.updateInstance(propName);
    var sh = this.shader;
    if (this.mask == null) {
      // fromColor@2883
    } else {
      // load@11797
      // toTexture@11785
    }
    sh.mask__ = hxd.res.$Loader.currentInstance.load(this.mask).toTexture();
    // set_wrap@2624
    sh.range__ = this.range * 0.01;
    sh.tiling__ = this.tiling;
    sh.color__.x = this.color >> 16 && 255 / 255;
    sh.color__.y = this.color >> 8 && 255 / 255;
    sh.color__.z = this.color && 255 / 255;
    sh.color2__.x = this.color2 >> 16 && 255 / 255;
    sh.color2__.y = this.color2 >> 8 && 255 / 255;
    sh.color2__.z = this.color2 && 255 / 255;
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
    // copyFromDynamic@25288
    this.copyFromDynamic(obj);
    this.mask = obj["mask"];
    if (obj["color"] != null) {
    }
    this.color = 0;
    if (obj["color2"] != null) {
    }
    this.color2 = 0;
    if (obj["range"] != null) {
    }
    this.range = 25;
    if (obj["tiling"] != null) {
    }
    this.tiling = 1;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@25289
    this.copyFromOther(obj);
    obj = obj;
    this.mask = obj.mask;
    this.color = obj.color;
    this.color2 = obj.color2;
    this.range = obj.range;
    this.tiling = obj.tiling;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@25290
    obj = this.copyToDynamic(obj);
    if (this.mask != null) {
      obj["mask"] = this.mask;
    }
    if (this.color != 0) {
      obj["color"] = this.color;
    }
    if (this.color2 != 0) {
      obj["color2"] = this.color2;
    }
    if (this.range != 25) {
      obj["range"] = this.range;
    }
    if (this.tiling != 1) {
      obj["tiling"] = this.tiling;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@25291
    this.postCloneInit();
  }
}

