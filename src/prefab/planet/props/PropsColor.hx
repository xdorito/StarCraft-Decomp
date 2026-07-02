// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.props.$PropsColorShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.useAlpha__ = false;
    this.amount__ = 0;
    this.category__ = 0;
    // __constructor__@3459
    __constructor__(this);
  }
}

class prefab.planet.props.PropsColorShader extends hxsl.Shader {
  var category__: Int;
  var gradient__: h3d.mat.Texture;
  var amount__: Float;
  var useAlpha__: Bool;
  static var SRC: <none>;
  static var _SHADER: hxsl.SharedShader;
  static var _MODULE: <none>;

  static function __constructor__(_: prefab.planet.props.PropsColorShader) {
    this.useAlpha__ = false;
    this.amount__ = 0;
    this.category__ = 0;
    // __constructor__@3459
    __constructor__(this);
  }

  function setGradientFromPlanet(_: prefab.planet.PlanetObject) {
    // createEnumIndex@16371
    switch (createEnumIndex(prefab.planet.props.$Category, this.category__, null).constructorIndex) {
      case 0:
        var g = po.planetPrefab.propsGradient;
      case 1:
        g = po.planetPrefab.bigPropsGradient;
      case 2:
        g = po.planetPrefab.grassGradient;
    }
    if (g != null) {
      // getTextureType@31205
    }
    if (getTextureType(g) != "gradient") {
      // fromColor@2883
      this.gradient__ = fromColor(16711935, null);
    } else {
      // getTextureFromValue@31532
      this.gradient__ = getTextureFromValue(g, null);
    }
  }

  function get_category(): Int {
    return this.category__;
  }

  function set_category(_: Int): Int {
    this.category__ = _v;
    return _v;
  }

  function get_gradient(): h3d.mat.Texture {
    return this.gradient__;
  }

  function set_gradient(_: h3d.mat.Texture): h3d.mat.Texture {
    this.gradient__ = _v;
    return _v;
  }

  function get_amount(): Float {
    return this.amount__;
  }

  function set_amount(_: Float): Float {
    this.amount__ = _v;
    return _v;
  }

  function get_useAlpha(): Bool {
    return this.useAlpha__;
  }

  function set_useAlpha(_: Bool): Bool {
    this.useAlpha__ = _v;
    return _v;
  }

  function updateConstants(_: hxsl.Globals) {
    this.constBits = 0;
    // updateConstantsFinal@3350
    this.updateConstantsFinal(globals);
  }

  function getParamValue(_: Int): Dynamic {
    switch (index) {
      case 0:
        return this.category__;
        return this.gradient__;
        return this.amount__;
        return this.useAlpha__;
    }
    return null;
  }

  function getParamFloatValue(_: Int): Float {
    switch (index) {
      case 0:
        return this.category__;
        return this.amount__;
    }
    return 0;
  }

  function setParamIndexValue(val: Int, _: Dynamic) {
    switch (index) {
      case 0:
        this.category__ = val;
      case 1:
        this.gradient__ = val;
      case 2:
        this.amount__ = val;
      case 3:
        this.useAlpha__ = val;
    }
  }

  function setParamIndexFloatValue(val: Int, _: Float) {
    if (index == 2) {
      this.amount__ = val;
    }
  }

  function writeParam(type: Int, out: other, pos: hl.Bytes, _: Int) {
    switch (index) {
      default:
        // writeParam@3348
        writeParam(this, index, type, out, pos);
      case 0:
        // i32ToFloat@22700
        out[pos << 2] = i32ToFloat(this.category__);
      case 1:
        // writeParam@3348
        writeParam(this, index, type, out, pos);
      case 2:
        out[pos << 2] = this.amount__;
      case 3:
        if (this.useAlpha__) {
        }
        out[pos << 2] = 0;
    }
  }

  function clone(): hxsl.Shader {
    // createEmptyInstance@16346
    var s = createEmptyInstance(prefab.planet.props.$PropsColorShader);
    s.shader = this.shader;
    s.category__ = this.category__;
    s.gradient__ = this.gradient__;
    s.amount__ = this.amount__;
    s.useAlpha__ = this.useAlpha__;
    return s;
  }
}

class prefab.planet.props.PropsColor extends hrt.prefab.Shader {
  var category: other;
  var gradient: Dynamic;
  var useAlpha: Bool;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.props.$PropsColor.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 12)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "category", type: PEnum("prefab.planet.props.Category")};
      alloc_array([missing expr], 12)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "gradient", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[2] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "useAlpha", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[4] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 12)[5] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 12)[6] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 12)[7] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 12)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 12)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 12)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 12)[11] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.planet.props.$PropsColor.serializablePropsFields = <none>(alloc_array([missing expr], 12));
    }
    return prefab.planet.props.$PropsColor.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.planet.props.PropsColor, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.useAlpha = false;
    this.category = [unknown enum variant];
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }

  function makeShader(): hxsl.Shader {
    return new prefab.planet.props.PropsColorShader@34414();
  }

  function updateInstance(_: <none>) {
    // updateInstance@25276
    this.updateInstance(propName);
    var sh = this.shader;
    // getTextureFromValue@31532
    sh.gradient__ = getTextureFromValue(this.gradient, [unknown enum variant]);
    sh.useAlpha__ = this.useAlpha;
    sh.category__ = this.category.constructorIndex;
  }

  function applyShader(material: h3d.scene.Object, shader: h3d.mat.Material, _: hxsl.Shader) {
    // addSelfShader@3473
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
    // isOfType@387
    if (!isOfType(obj["category"], $String)) {
    }
    if (obj["category"] == null) {
      // enumOrNullByName@31754
    }
    this.category = obj["category"];
    this.gradient = obj["gradient"];
    if (obj["useAlpha"] != null) {
    }
    if (obj["useAlpha"]) {
    }
    this.useAlpha = false;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@25289
    this.copyFromOther(obj);
    obj = obj;
    this.category = obj.category;
    this.gradient = obj.gradient;
    this.useAlpha = obj.useAlpha;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@25290
    obj = this.copyToDynamic(obj);
    if (this.category != [unknown enum variant]) {
      // enumConstructor@16378
      obj["category"] = enumConstructor(this.category);
    }
    if (this.gradient != null) {
      obj["gradient"] = this.gradient;
    }
    if (this.useAlpha != false) {
      obj["useAlpha"] = this.useAlpha;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@25291
    this.postCloneInit();
  }
}

