// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.$HairShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.gradientScale__ = 0;
    this.gradientOffset__ = 0;
    this.tipMix__ = 0;
    this.tipOffset__ = 0;
    this.tipColor__ = new h3d.VectorImpl@664(0, 0, 0);
    this.rootMix__ = 0;
    this.rootOffset__ = 0;
    this.rootColor__ = new h3d.VectorImpl@664(0, 0, 0);
    this.baseColor__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@3459
    __constructor__(this);
  }
}

class prefab.$Hair extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.tipMix = 1;
    this.tipOffset = 0.5;
    this.tipColor = 16776960;
    this.rootMix = 1;
    this.rootOffset = 0.5;
    this.rootColor = 16777215;
    this.baseColor = 0;
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$Hair.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 17)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mask", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "baseColor", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[2] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "rootColor", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[3] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "rootOffset", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "rootMix", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[5] = {defaultValue: 16776960, hasSetter: false, meta: new dynobj@10325(), name: "tipColor", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[6] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "tipOffset", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "tipMix", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 17)[10] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 17)[11] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 17)[16] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$Hair.serializablePropsFields = <none>(alloc_array([missing expr], 17));
    }
    return prefab.$Hair.serializablePropsFields;
  }
}

class prefab.Hair extends hrt.prefab.Shader {
  var mask: <none>;
  var baseColor: Int;
  var rootColor: Int;
  var rootOffset: Float;
  var rootMix: Float;
  var tipColor: Int;
  var tipOffset: Float;
  var tipMix: Float;
  var tipShader: prefab.HairShader;
  var rootShader: prefab.HairShader;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: prefab.Hair, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.tipMix = 1;
    this.tipOffset = 0.5;
    this.tipColor = 16776960;
    this.rootMix = 1;
    this.rootOffset = 0.5;
    this.rootColor = 16777215;
    this.baseColor = 0;
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$Hair.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 17)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mask", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "baseColor", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[2] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "rootColor", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[3] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "rootOffset", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "rootMix", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[5] = {defaultValue: 16776960, hasSetter: false, meta: new dynobj@10325(), name: "tipColor", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[6] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "tipOffset", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "tipMix", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 17)[10] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 17)[11] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 17)[16] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$Hair.serializablePropsFields = <none>(alloc_array([missing expr], 17));
    }
    return prefab.$Hair.serializablePropsFields;
  }

  function makeShader(): hxsl.Shader {
    this.tipShader = new prefab.HairShader@16858();
    this.rootShader = new prefab.HairShader@16858();
    return new prefab.HairShader@16858();
  }

  function updateHairShader(hairPart: prefab.HairShader, _: other) {
    if (this.mask != null) {
      // load@11797
      // toTexture@11785
    } else {
      // fromColor@2883
    }
    s.mask__ = fromColor(0, null);
    s.rootColor__ = new h3d.VectorImpl@664(this.rootColor >> 16 && 255 * 0.00392156862745098, this.rootColor >> 8 && 255 * 0.00392156862745098, this.rootColor && 255 * 0.00392156862745098);
    s.rootMix__ = this.rootMix;
    s.baseColor__ = new h3d.VectorImpl@664(this.baseColor >> 16 && 255 * 0.00392156862745098, this.baseColor >> 8 && 255 * 0.00392156862745098, this.baseColor && 255 * 0.00392156862745098);
    s.tipColor__ = new h3d.VectorImpl@664(this.tipColor >> 16 && 255 * 0.00392156862745098, this.tipColor >> 8 && 255 * 0.00392156862745098, this.tipColor && 255 * 0.00392156862745098);
    s.tipMix__ = this.tipMix;
    s.tipOffset__ = this.tipOffset;
    s.rootOffset__ = this.rootOffset;
    switch (hairPart.constructorIndex) {
      case 0:
        s.gradientScale__ = 0.5;
        s.gradientOffset__ = 0;
        s.tipMix__ = s.tipMix__ * 0;
      case 1:
        s.gradientScale__ = 1;
        s.gradientOffset__ = 0;
      case 2:
        s.gradientScale__ = 0.5;
        s.gradientOffset__ = 0.5;
        s.rootMix__ = s.rootMix__ * 0;
    }
  }

  function updateInstance(_: <none>) {
    // updateInstance@25276
    this.updateInstance(propName);
    // updateHairShader@25295
    this.updateHairShader(this.rootShader, [unknown enum variant]);
    // updateHairShader@25295
    this.updateHairShader(this.shader, [unknown enum variant]);
    // updateHairShader@25295
    this.updateHairShader(this.tipShader, [unknown enum variant]);
  }

  function applyShader(mat: h3d.scene.Object, shader: h3d.mat.Material, _: hxsl.Shader) {
    // toLowerCase@1
    var matName = mat.name.toLowerCase();
    // get_texture@4577
    if (mat.get_texture() == null) {
      return;
    }
    // indexOf@5
    if (0 <= matName.indexOf("tip", null)) {
      // applyShader@25280
      this.applyShader(obj, mat, this.tipShader);
    } else {
      // indexOf@5
      if (0 <= matName.indexOf("root", null)) {
        // applyShader@25280
        this.applyShader(obj, mat, this.rootShader);
      } else {
        // applyShader@25280
        this.applyShader(obj, mat, shader);
      }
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
    // __makeInternal@4767
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@25288
    this.copyFromDynamic(obj);
    this.mask = obj["mask"];
    if (obj["baseColor"] != null) {
    }
    this.baseColor = 0;
    if (obj["rootColor"] != null) {
    }
    this.rootColor = 16777215;
    if (obj["rootOffset"] != null) {
    }
    this.rootOffset = 0.5;
    if (obj["rootMix"] != null) {
    }
    this.rootMix = 1;
    if (obj["tipColor"] != null) {
    }
    this.tipColor = 16776960;
    if (obj["tipOffset"] != null) {
    }
    this.tipOffset = 0.5;
    if (obj["tipMix"] != null) {
    }
    this.tipMix = 1;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@25289
    this.copyFromOther(obj);
    obj = obj;
    this.mask = obj.mask;
    this.baseColor = obj.baseColor;
    this.rootColor = obj.rootColor;
    this.rootOffset = obj.rootOffset;
    this.rootMix = obj.rootMix;
    this.tipColor = obj.tipColor;
    this.tipOffset = obj.tipOffset;
    this.tipMix = obj.tipMix;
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
    if (this.baseColor != 0) {
      obj["baseColor"] = this.baseColor;
    }
    if (this.rootColor != 16777215) {
      obj["rootColor"] = this.rootColor;
    }
    if (this.rootOffset != 0.5) {
      obj["rootOffset"] = this.rootOffset;
    }
    if (this.rootMix != 1) {
      obj["rootMix"] = this.rootMix;
    }
    if (this.tipColor != 16776960) {
      obj["tipColor"] = this.tipColor;
    }
    if (this.tipOffset != 0.5) {
      obj["tipOffset"] = this.tipOffset;
    }
    if (this.tipMix != 1) {
      obj["tipMix"] = this.tipMix;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@25291
    this.postCloneInit();
  }
}

