// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.fbx.$TmpObject extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.childs = <none>(alloc_array([missing expr], 0));
  }
}

class hxd.fmt.fbx.$DefaultMatrixes extends hl.Class {

  dynamic function __constructor__() {}

  dynamic function rightHandToLeft() {
    m._12 = -m._12;
    m._13 = -m._13;
    m._21 = -m._21;
    m._31 = -m._31;
    m._41 = -m._41;
  }
}

class hxd.fmt.fbx._BaseLibrary.$AnimCurve extends hl.Class {

  dynamic function __constructor__(object: hxd.fmt.fbx.DefaultMatrixes, _: <none>) {
    this.def = def;
    this.object = object;
  }
}

class hxd.fmt.fbx.$BaseLibrary extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    this.legacySkinImport = false;
    this.legacyScaleAxisConversion = false;
    this.highPrecision = false;
    this.normalizeScaleOrient = true;
    this.allowVertexColor = true;
    this.maxBonesPerSkin = 256;
    this.fourBonesByVertex = false;
    this.version = 0;
    this.fileName = fileName;
    // alloc_array@333
    // <none>@334
    // alloc_array@333
    // <none>@334
    this.root = {childs: <none>(alloc_array([missing expr], 0)), name: "Root", props: <none>(alloc_array([missing expr], 0))};
    this.keepJoints = new haxe.ds.StringMap@137();
    this.skipObjects = new haxe.ds.StringMap@137();
    // reset@36425
    this.reset();
  }
}

class hxd.fmt.fbx.DefaultMatrixes {
  var trans: h3d.VectorImpl;
  var scale: h3d.VectorImpl;
  var rotate: h3d.VectorImpl;
  var preRot: h3d.VectorImpl;
  var wasRemoved: other;
  var transPos: h3d.MatrixImpl;

  static function __constructor__(_: hxd.fmt.fbx.DefaultMatrixes) {}

  static function rightHandToLeft(m: h3d.MatrixImpl) {
    m._12 = -m._12;
    m._13 = -m._13;
    m._21 = -m._21;
    m._31 = -m._31;
    m._41 = -m._41;
  }

  function fromMatrix(_: h3d.MatrixImpl) {
    new h3d.VectorImpl@664(0, 0, 0).x = m._41;
    new h3d.VectorImpl@664(0, 0, 0).y = m._42;
    new h3d.VectorImpl@664(0, 0, 0).z = m._43;
    this.trans = new h3d.VectorImpl@664(0, 0, 0);
    // math_sqrt@15808
    new h3d.VectorImpl@664(0, 0, 0).x = math_sqrt(m._11 * m._11 + m._12 * m._12 + m._13 * m._13);
    // math_sqrt@15808
    new h3d.VectorImpl@664(0, 0, 0).y = math_sqrt(m._21 * m._21 + m._22 * m._22 + m._23 * m._23);
    // math_sqrt@15808
    new h3d.VectorImpl@664(0, 0, 0).z = math_sqrt(m._31 * m._31 + m._32 * m._32 + m._33 * m._33);
    new h3d.VectorImpl@664(0, 0, 0).x = new h3d.VectorImpl@664(0, 0, 0).x * -1;
    new h3d.VectorImpl@664(0, 0, 0).y = new h3d.VectorImpl@664(0, 0, 0).y * -1;
    new h3d.VectorImpl@664(0, 0, 0).z = new h3d.VectorImpl@664(0, 0, 0).z * -1;
    this.scale = new h3d.VectorImpl@664(0, 0, 0);
    // getEulerAngles@4187
    this.rotate = m.getEulerAngles();
  }

  function toMatrix(_: Bool): h3d.MatrixImpl {
    var m = new h3d.MatrixImpl@649();
    // identity@4147
    m.identity();
    if (this.scale != null) {
      // scale@4158
      m.scale(this.scale.x, this.scale.y, this.scale.z);
    }
    if (this.rotate != null) {
      // rotate@4159
      m.rotate(this.rotate.x, this.rotate.y, this.rotate.z);
    }
    if (this.preRot != null) {
      // rotate@4159
      m.rotate(this.preRot.x, this.preRot.y, this.preRot.z);
    }
    if (this.trans != null) {
      // translate@4157
      m.translate(this.trans.x, this.trans.y, this.trans.z);
    }
    if (leftHand) {
      m._12 = -m._12;
      m._13 = -m._13;
      m._21 = -m._21;
      m._31 = -m._31;
      m._41 = -m._41;
    }
    return m;
  }

  function toQuaternion(_: Bool): h3d.Quat {
    var m = new h3d.MatrixImpl@649();
    // identity@4147
    m.identity();
    if (this.rotate != null) {
      // rotate@4159
      m.rotate(this.rotate.x, this.rotate.y, this.rotate.z);
    }
    if (this.preRot != null) {
      // rotate@4159
      m.rotate(this.preRot.x, this.preRot.y, this.preRot.z);
    }
    if (leftHand) {
      m._12 = -m._12;
      m._13 = -m._13;
      m._21 = -m._21;
      m._31 = -m._31;
      m._41 = -m._41;
    }
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(m);
    return q;
  }
}

// <failed to decompile class hxd.fmt.fbx.BaseLibrary>

static function <none>(name: hl.types.ArrayObj, _: <none>): other {
  while (name.length > 0) {
    if (name.length <= 0) {
      var m = null;
    }
    m = name.array[0];
    0++;
    // getName@36472
    if (getName(m) == reg1) {
      return m;
    }
  }
  // __add__@21
  // thrown@23
  throw thrown("Model not found " + reg1)
}

static function <none>(c: other): <none> {
  if (c.roll != null) {
    return "roll";
  }
  if (c.fov != null) {
    return "fov";
  }
  if (c.uv != null) {
    return "uv";
  }
  return "position";
}

static function <none>(c1: Function, c2: hxd.fmt.fbx._BaseLibrary.AnimCurve, _: hxd.fmt.fbx._BaseLibrary.AnimCurve): Int {
  // dyn_compare@16406
  var r = dyn_compare(c2.object, reg2.object);
  if (r != 0) {
    return r;
  }
  // dyn_compare@16406
  return dyn_compare(c1(c2), c1(reg2));
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(m1: other, m2: other): Int {
  // getName@36472
  // getName@36472
  // dyn_compare@16406
  return dyn_compare(getName(m1), getName(m2));
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(j: other, _: h3d.anim.Joint) {
  while (reg1.subs.length > 0) {
    if (reg1.subs.length <= 0) {
      j = null;
    }
    j = reg1.subs.array[0];
    0++;
    if (j.1.length <= 0) {
    }
    j.1.array[0](j);
  }
  // push@64
}

