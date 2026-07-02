// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.$CoverageShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    // __constructor__@3459
    __constructor__(this);
  }
}

class prefab.$ComputeCoverageShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    // __constructor__@3459
    __constructor__(this);
  }
}

class prefab.$CoverageObject extends hl.Class {

  dynamic function __constructor__(parent: h3d.prim.Primitive, _: h3d.scene.Object) {
    // __constructor__@4413
    __constructor__(this, prim, null, parent);
    this.coverageBuffer = new h3d.GPUCounter@11723(2);
    // setPassName@3465
    this.material.passes.setPassName("coverage");
    // depth@3468
    this.material.passes.depth(false, [unknown enum variant], true);
    // setBlendMode@3467
    this.material.passes.setBlendMode([unknown enum variant]);
    // set_culling@3494
    // set_castShadows@4571
    this.computeCoverageShader = new prefab.ComputeCoverageShader@14383();
    // addShader@3472
    this.coverageShader = new prefab.CoverageShader@14384();
  }
}

class prefab.$CoveragePolygon extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@20963
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$CoveragePolygon.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "color", type: null};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 18)[11] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 18)[12] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 18)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$CoveragePolygon.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return prefab.$CoveragePolygon.serializablePropsFields;
  }
}

class prefab.CoverageObject extends h3d.scene.Mesh {
  var coverageBuffer: h3d.GPUCounter;
  var computeCoverageShader: prefab.ComputeCoverageShader;
  var coverageShader: prefab.CoverageShader;

  static function __constructor__(prim: prefab.CoverageObject, parent: h3d.prim.Primitive, _: h3d.scene.Object) {
    // __constructor__@4413
    __constructor__(this, prim, null, parent);
    this.coverageBuffer = new h3d.GPUCounter@11723(2);
    // setPassName@3465
    this.material.passes.setPassName("coverage");
    // depth@3468
    this.material.passes.depth(false, [unknown enum variant], true);
    // setBlendMode@3467
    this.material.passes.setBlendMode([unknown enum variant]);
    // set_culling@3494
    // set_castShadows@4571
    this.computeCoverageShader = new prefab.ComputeCoverageShader@14383();
    // addShader@3472
    this.coverageShader = new prefab.CoverageShader@14384();
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@3931
    this.sync(ctx);
    // reset@5944
    this.coverageBuffer.reset();
    this.computeCoverageShader.coverageBuffer__ = this.coverageBuffer.buffer;
    this.coverageShader.coverageBuffer__ = this.coverageBuffer.buffer;
  }

  function onRemove() {
    // dispose@5940
    this.coverageBuffer.dispose();
    // onRemove@4404
    this.onRemove();
  }
}

class prefab.CoveragePolygon extends hrt.prefab.l3d.Polygon {
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: prefab.CoveragePolygon, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@20963
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$CoveragePolygon.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "color", type: null};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 18)[11] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 18)[12] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 18)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$CoveragePolygon.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return prefab.$CoveragePolygon.serializablePropsFields;
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    // makePrimitive@20973
    var primitive = this.makePrimitive();
    var coverageObj = new prefab.CoverageObject@14382(primitive, parent);
    return coverageObj;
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
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@20981
    this.copyFromOther(obj);
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@20982
    obj = this.copyToDynamic(obj);
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@20983
    this.postCloneInit();
  }
}

