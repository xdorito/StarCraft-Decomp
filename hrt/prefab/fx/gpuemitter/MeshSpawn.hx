// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.gpuemitter.$MeshSpawn extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@32168
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.gpuemitter.$MeshSpawn.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 9)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 9)[1] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 9)[2] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 9)[3] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[4] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 9)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.gpuemitter.$MeshSpawn.serializablePropsFields = <none>(alloc_array([missing expr], 9));
    }
    return hrt.prefab.fx.gpuemitter.$MeshSpawn.serializablePropsFields;
  }
}

class hrt.prefab.fx.gpuemitter.MeshSpawnShader extends hrt.prefab.fx.gpuemitter.ComputeUtils {
  var mesh: h3d.scene.Mesh;
  var tmpMat: h3d.MatrixImpl;
  var JOINTS_BUFFER_SIZE__: Int;
  var vertexCount__: Int;
  var vbuf__: h3d.Buffer;
  var absPosInv__: h3d.MatrixImpl;
  var bonesMatrixes__: h3d.Buffer;
  static var SRC: <none>;
  static var _SHADER: hxsl.SharedShader;
  static var _MODULE: <none>;

  static function __constructor__(_: hrt.prefab.fx.gpuemitter.MeshSpawnShader) {
    this.absPosInv__ = new h3d.MatrixImpl@649();
    this.vertexCount__ = 0;
    this.JOINTS_BUFFER_SIZE__ = 0;
    this.tmpMat = new h3d.MatrixImpl@649();
    // __constructor__@31879
    __constructor__(this);
  }

  function attachTo(_: h3d.scene.Mesh) {
    if (this.vbuf__ != null) {
      // dispose@2691
      this.vbuf__.dispose();
    }
    this.mesh = m;
    var originalBuffer = this.mesh.primitive.buffer;
    if (128 > originalBuffer.vertices) {
    }
    this.vertexCount__ = 128;
    this.vertexCount__ = originalBuffer.vertices;
    // math_floor@619
    var skip = math_floor(originalBuffer.vertices / this.vertexCount__);
    var alloc = get();
    // isOfType@387
    var fmt = if (isOfType(m, h3d.scene.$Skin)) {
      // alloc_array@333
      alloc_array([missing expr], 6)[0] = new hxd.BufferInput@16981("position", 3, 0);
      alloc_array([missing expr], 6)[1] = new hxd.BufferInput@16981("padding", 1, 0);
      alloc_array([missing expr], 6)[2] = new hxd.BufferInput@16981("normal", 3, 0);
      alloc_array([missing expr], 6)[3] = new hxd.BufferInput@16981("padding2", 1, 0);
      alloc_array([missing expr], 6)[4] = new hxd.BufferInput@16981("weights", 3, 0);
      alloc_array([missing expr], 6)[5] = new hxd.BufferInput@16981("indexes", 9, 0);
      // <none>@334
      // make@2726
      make(<none>(alloc_array([missing expr], 6)));
    } else {
      // alloc_array@333
      alloc_array([missing expr], 4)[0] = new hxd.BufferInput@16981("position", 3, 0);
      alloc_array([missing expr], 4)[1] = new hxd.BufferInput@16981("padding", 1, 0);
      alloc_array([missing expr], 4)[2] = new hxd.BufferInput@16981("normal", 3, 0);
      alloc_array([missing expr], 4)[3] = new hxd.BufferInput@16981("padding2", 1, 0);
      // <none>@334
      // make@2726
      make(<none>(alloc_array([missing expr], 4)));
    };
    this.constModified = true;
    this.vbuf__ = alloc.<field0>(this.vertexCount__, fmt, 3);
    // allocFloats@4510
    var floatBuffer = alloc.allocFloats(this.vertexCount__ * this.vbuf__.format.stride);
    // alloc_array@333
    // <none>@334
    while (this.vertexCount__ > 0) {
      var i = 0;
      i++;
      while (this.vbuf__.format.stride > 0) {
        var j = 0;
        j++;
        if ([missing expr].vertexes.length <= i * skip * this.vbuf__.format.stride + j) {
        }
        if (floatBuffer.length <= i * this.vbuf__.format.stride + j) {
        }
        floatBuffer.bytes[i * this.vbuf__.format.stride + j << 2] = [missing expr].vertexes.bytes[i * skip * this.vbuf__.format.stride + j << 2];
      }
    }
  }

  function onDispatch(_: hrt.prefab.fx.gpuemitter.GPUEmitterObject) {
    // onDispatch@32089
    this.onDispatch(emitter);
    var parentInvert = new h3d.MatrixImpl@649();
    // getAbsPos@3919
    // load@4183
    parentInvert.load(emitter.parent.getAbsPos());
    // initInverse@4176
    parentInvert.initInverse(parentInvert);
    // getAbsPos@3919
    // load@4183
    this.tmpMat.load(this.mesh.getAbsPos());
    if (this.mesh.defaultTransform != null) {
      // getAbsPos@3919
      // getInverse@4173
      this.tmpMat._11 = this.mesh.getAbsPos()._11 * this.mesh.defaultTransform.getInverse(null)._11 + this.mesh.getAbsPos()._12 * this.mesh.defaultTransform.getInverse(null)._21 + this.mesh.getAbsPos()._13 * this.mesh.defaultTransform.getInverse(null)._31;
      this.tmpMat._12 = this.mesh.getAbsPos()._11 * this.mesh.defaultTransform.getInverse(null)._12 + this.mesh.getAbsPos()._12 * this.mesh.defaultTransform.getInverse(null)._22 + this.mesh.getAbsPos()._13 * this.mesh.defaultTransform.getInverse(null)._32;
      this.tmpMat._13 = this.mesh.getAbsPos()._11 * this.mesh.defaultTransform.getInverse(null)._13 + this.mesh.getAbsPos()._12 * this.mesh.defaultTransform.getInverse(null)._23 + this.mesh.getAbsPos()._13 * this.mesh.defaultTransform.getInverse(null)._33;
      this.tmpMat._14 = 0;
      this.tmpMat._21 = this.mesh.getAbsPos()._21 * this.mesh.defaultTransform.getInverse(null)._11 + this.mesh.getAbsPos()._22 * this.mesh.defaultTransform.getInverse(null)._21 + this.mesh.getAbsPos()._23 * this.mesh.defaultTransform.getInverse(null)._31;
      this.tmpMat._22 = this.mesh.getAbsPos()._21 * this.mesh.defaultTransform.getInverse(null)._12 + this.mesh.getAbsPos()._22 * this.mesh.defaultTransform.getInverse(null)._22 + this.mesh.getAbsPos()._23 * this.mesh.defaultTransform.getInverse(null)._32;
      this.tmpMat._23 = this.mesh.getAbsPos()._21 * this.mesh.defaultTransform.getInverse(null)._13 + this.mesh.getAbsPos()._22 * this.mesh.defaultTransform.getInverse(null)._23 + this.mesh.getAbsPos()._23 * this.mesh.defaultTransform.getInverse(null)._33;
      this.tmpMat._24 = 0;
      this.tmpMat._31 = this.mesh.getAbsPos()._31 * this.mesh.defaultTransform.getInverse(null)._11 + this.mesh.getAbsPos()._32 * this.mesh.defaultTransform.getInverse(null)._21 + this.mesh.getAbsPos()._33 * this.mesh.defaultTransform.getInverse(null)._31;
      this.tmpMat._32 = this.mesh.getAbsPos()._31 * this.mesh.defaultTransform.getInverse(null)._12 + this.mesh.getAbsPos()._32 * this.mesh.defaultTransform.getInverse(null)._22 + this.mesh.getAbsPos()._33 * this.mesh.defaultTransform.getInverse(null)._32;
      this.tmpMat._33 = this.mesh.getAbsPos()._31 * this.mesh.defaultTransform.getInverse(null)._13 + this.mesh.getAbsPos()._32 * this.mesh.defaultTransform.getInverse(null)._23 + this.mesh.getAbsPos()._33 * this.mesh.defaultTransform.getInverse(null)._33;
      this.tmpMat._34 = 0;
      this.tmpMat._41 = this.mesh.getAbsPos()._41 * this.mesh.defaultTransform.getInverse(null)._11 + this.mesh.getAbsPos()._42 * this.mesh.defaultTransform.getInverse(null)._21 + this.mesh.getAbsPos()._43 * this.mesh.defaultTransform.getInverse(null)._31 + this.mesh.defaultTransform.getInverse(null)._41;
      this.tmpMat._42 = this.mesh.getAbsPos()._41 * this.mesh.defaultTransform.getInverse(null)._12 + this.mesh.getAbsPos()._42 * this.mesh.defaultTransform.getInverse(null)._22 + this.mesh.getAbsPos()._43 * this.mesh.defaultTransform.getInverse(null)._32 + this.mesh.defaultTransform.getInverse(null)._42;
      this.tmpMat._43 = this.mesh.getAbsPos()._41 * this.mesh.defaultTransform.getInverse(null)._13 + this.mesh.getAbsPos()._42 * this.mesh.defaultTransform.getInverse(null)._23 + this.mesh.getAbsPos()._43 * this.mesh.defaultTransform.getInverse(null)._33 + this.mesh.defaultTransform.getInverse(null)._43;
      this.tmpMat._44 = 1;
    }
    parentInvert._11 = this.tmpMat._11 * parentInvert._11 + this.tmpMat._12 * parentInvert._21 + this.tmpMat._13 * parentInvert._31;
    parentInvert._12 = this.tmpMat._11 * parentInvert._12 + this.tmpMat._12 * parentInvert._22 + this.tmpMat._13 * parentInvert._32;
    parentInvert._13 = this.tmpMat._11 * parentInvert._13 + this.tmpMat._12 * parentInvert._23 + this.tmpMat._13 * parentInvert._33;
    parentInvert._14 = 0;
    parentInvert._21 = this.tmpMat._21 * parentInvert._11 + this.tmpMat._22 * parentInvert._21 + this.tmpMat._23 * parentInvert._31;
    parentInvert._22 = this.tmpMat._21 * parentInvert._12 + this.tmpMat._22 * parentInvert._22 + this.tmpMat._23 * parentInvert._32;
    parentInvert._23 = this.tmpMat._21 * parentInvert._13 + this.tmpMat._22 * parentInvert._23 + this.tmpMat._23 * parentInvert._33;
    parentInvert._24 = 0;
    parentInvert._31 = this.tmpMat._31 * parentInvert._11 + this.tmpMat._32 * parentInvert._21 + this.tmpMat._33 * parentInvert._31;
    parentInvert._32 = this.tmpMat._31 * parentInvert._12 + this.tmpMat._32 * parentInvert._22 + this.tmpMat._33 * parentInvert._32;
    parentInvert._33 = this.tmpMat._31 * parentInvert._13 + this.tmpMat._32 * parentInvert._23 + this.tmpMat._33 * parentInvert._33;
    parentInvert._34 = 0;
    parentInvert._41 = this.tmpMat._41 * parentInvert._11 + this.tmpMat._42 * parentInvert._21 + this.tmpMat._43 * parentInvert._31 + parentInvert._41;
    parentInvert._42 = this.tmpMat._41 * parentInvert._12 + this.tmpMat._42 * parentInvert._22 + this.tmpMat._43 * parentInvert._32 + parentInvert._42;
    parentInvert._43 = this.tmpMat._41 * parentInvert._13 + this.tmpMat._42 * parentInvert._23 + this.tmpMat._43 * parentInvert._33 + parentInvert._43;
    parentInvert._44 = 1;
    // setTransform@3945
    emitter.setTransform(parentInvert);
    // getShader@3478
    var skinShader = this.mesh.material.passes.getShader(h3d.shader.$SkinBase);
    this.bonesMatrixes__ = skinShader.bonesMatrixes__;
    this.constModified = true;
    this.JOINTS_BUFFER_SIZE__ = skinShader.BUFFER_SIZE__;
    // getAbsPos@3919
    // getInverse@4173
    this.absPosInv__ = this.mesh.getAbsPos().getInverse(null);
  }

  function get_JOINTS_BUFFER_SIZE(): Int {
    return this.JOINTS_BUFFER_SIZE__;
  }

  function set_JOINTS_BUFFER_SIZE(_: Int): Int {
    this.constModified = true;
    this.JOINTS_BUFFER_SIZE__ = _v;
    return _v;
  }

  function get_vertexCount(): Int {
    return this.vertexCount__;
  }

  function set_vertexCount(_: Int): Int {
    this.vertexCount__ = _v;
    return _v;
  }

  function get_vbuf(): h3d.Buffer {
    return this.vbuf__;
  }

  function set_vbuf(_: h3d.Buffer): h3d.Buffer {
    this.constModified = true;
    this.vbuf__ = _v;
    return _v;
  }

  function get_absPosInv(): h3d.MatrixImpl {
    return this.absPosInv__;
  }

  function set_absPosInv(_: h3d.MatrixImpl): h3d.MatrixImpl {
    this.absPosInv__ = _v;
    return _v;
  }

  function get_bonesMatrixes(): h3d.Buffer {
    return this.bonesMatrixes__;
  }

  function set_bonesMatrixes(_: h3d.Buffer): h3d.Buffer {
    this.bonesMatrixes__ = _v;
    return _v;
  }

  function updateConstants(_: hxsl.Globals) {
    this.constBits = 0;
    var v = this.JOINTS_BUFFER_SIZE__;
    if (v >> 11 != 0) {
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("JOINTS_BUFFER_SIZE" + " is out of range " + v + ">" + 2047 + ", consider using @const(MAX_VALUE)")
    }
    this.constBits = this.constBits || reg4;
    if (this.vbuf__ == null) {
      // thrown@23
      throw thrown("Partial buffer is not set")
    }
    if (this.vbuf__.format.uid >> hxsl.$Tools.MAX_PARTIAL_MAPPINGS_BITS != 0) {
      // thrown@23
      throw thrown("Buffer format is out of range")
    }
    this.constBits = this.constBits || this.vbuf__.format.uid << 11;
    // updateConstantsFinal@3350
    this.updateConstantsFinal(globals);
  }

  function getParamValue(_: Int): Dynamic {
    switch (index) {
      case 0:
        return this.JOINTS_BUFFER_SIZE__;
        return this.vertexCount__;
        return this.vbuf__;
        return this.absPosInv__;
        return this.bonesMatrixes__;
    }
    return null;
  }

  function getParamFloatValue(_: Int): Float {
    switch (index) {
      case 0:
        return this.JOINTS_BUFFER_SIZE__;
        return this.vertexCount__;
    }
    return 0;
  }

  function writeParam(type: Int, out: other, pos: hl.Bytes, _: Int) {
    switch (index) {
      default:
        // writeParam@32096
        writeParam(this, index, type, out, pos);
      case 0:
        // i32ToFloat@22700
        out[pos << 2] = i32ToFloat(this.JOINTS_BUFFER_SIZE__);
      case 1:
        // i32ToFloat@22700
        out[pos << 2] = i32ToFloat(this.vertexCount__);
      case 2:
        // writeParam@32096
        writeParam(this, index, type, out, pos);
      case 3:
        var m = this.absPosInv__;
        reg6++;
        out[pos << 2] = m._11;
        reg6++;
        out[reg6 << 2] = m._21;
        reg6++;
        out[reg6 << 2] = m._31;
        reg6++;
        out[reg6 << 2] = m._41;
        reg6++;
        out[reg6 << 2] = m._12;
        reg6++;
        out[reg6 << 2] = m._22;
        reg6++;
        out[reg6 << 2] = m._32;
        reg6++;
        out[reg6 << 2] = m._42;
        reg6++;
        out[reg6 << 2] = m._13;
        reg6++;
        out[reg6 << 2] = m._23;
        reg6++;
        out[reg6 << 2] = m._33;
        reg6++;
        out[reg6 << 2] = m._43;
      case 4:
        // writeParam@32096
        writeParam(this, index, type, out, reg6);
    }
  }

  function clone(): hxsl.Shader {
    // createEmptyInstance@16346
    var s = createEmptyInstance(hrt.prefab.fx.gpuemitter.$MeshSpawnShader);
    s.shader = this.shader;
    s.JOINTS_BUFFER_SIZE__ = this.JOINTS_BUFFER_SIZE__;
    s.vertexCount__ = this.vertexCount__;
    s.vbuf__ = this.vbuf__;
    s.absPosInv__ = this.absPosInv__;
    s.bonesMatrixes__ = this.bonesMatrixes__;
    return s;
  }
}

class hrt.prefab.fx.gpuemitter.MeshSpawn extends hrt.prefab.fx.gpuemitter.SpawnShader {
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.fx.gpuemitter.MeshSpawn, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@32168
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.gpuemitter.$MeshSpawn.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 9)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 9)[1] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 9)[2] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 9)[3] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[4] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 9)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.gpuemitter.$MeshSpawn.serializablePropsFields = <none>(alloc_array([missing expr], 9));
    }
    return hrt.prefab.fx.gpuemitter.$MeshSpawn.serializablePropsFields;
  }

  function makeShader(): hxsl.Shader {
    return new hrt.prefab.fx.gpuemitter.MeshSpawnShader@26601();
  }

  function postMakeInstance() {
    var sh = this.shader;
    var mesh = null;
    if (this._children != null) {
    }
    while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
      if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
        var c = null;
      }
      c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
      0++;
      // check@14
      if (hrt.prefab.$Object3D.check(c)) {
        var obj3d = c;
      }
      obj3d = null;
      if (obj3d == null) {
        continue;
      }
      // closure : <none>@32341
      // find@3897
      mesh = obj3d.local3d.find((o: h3d.scene.Object) -> {
        // check@14
        if (h3d.scene.$Skin.check(o)) {
        }
        return null;
      });
      if (mesh != null) {
        break;
      }
    }
    if (mesh == null) {
      var defaultPrim = new h3d.prim.Sphere@4977(null, null, null, null);
      defaultPrim = new h3d.prim.Sphere@4977();
      // addNormals@23884
      defaultPrim.addNormals();
      mesh = new h3d.scene.Mesh@794(defaultPrim, null, null);
    }
    if (mesh.primitive.buffer == null) {
      mesh.primitive.<field6>(h3d.$Engine.CURRENT);
    }
    // attachTo@32315
    sh.attachTo(mesh);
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
    // copyFromDynamic@32171
    this.copyFromDynamic(obj);
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@32172
    this.copyFromOther(obj);
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@32173
    obj = this.copyToDynamic(obj);
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@32174
    this.postCloneInit();
  }
}

static function <none>(o: h3d.scene.Object): h3d.scene.Skin {
  // check@14
  if (h3d.scene.$Skin.check(o)) {
  }
  return null;
}

