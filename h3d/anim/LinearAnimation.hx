// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.anim.$LinearAnimation extends hl.Class {

  dynamic function __constructor__(frame: <none>, sampling: Int, _: Float) {
    // __constructor__@4897
    __constructor__(this, name, frame, sampling);
    this.syncFrame = -1;
  }
}

class h3d.anim.$LinearFrame extends hl.Class {

  dynamic function __constructor__() {}
}

class h3d.anim.$LinearObject extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    this.hasPosition = true;
    // __constructor__@4895
    __constructor__(this, name);
  }
}

class h3d.anim.LinearAnimation extends h3d.anim.Animation {
  var syncFrame: Float;

  static function __constructor__(name: h3d.anim.LinearAnimation, frame: <none>, sampling: Int, _: Float) {
    // __constructor__@4897
    __constructor__(this, name, frame, sampling);
    this.syncFrame = -1;
  }

  function addCurve(frames: <none>, hasPos: hl.types.ArrayObj, hasRot: Bool, hasScale: Bool, _: Bool) {
    var f = new h3d.anim.LinearObject@22284(objName);
    f.frames = frames;
    f.hasPosition = hasPos;
    f.hasRotation = hasRot;
    f.hasScale = hasScale;
    // push@64
  }

  function addAlphaCurve(alphas: <none>, _: hl.types.ArrayBytes_Float) {
    var f = new h3d.anim.LinearObject@22284(objName);
    f.alphas = alphas;
    // push@64
  }

  function addUVCurve(uvs: <none>, _: hl.types.ArrayBytes_Float) {
    var f = new h3d.anim.LinearObject@22284(objName);
    f.uvs = uvs;
    // push@64
  }

  function addPropCurve(propName: <none>, values: <none>, _: hl.types.ArrayBytes_Float) {
    var f = new h3d.anim.LinearObject@22284(objName);
    f.propName = propName;
    f.propValues = values;
    // push@64
  }

  function getPropValue(propName: <none>, _: <none>): other {
    while (this.objects.length > 0) {
      if (this.objects.length <= 0) {
        var o = null;
      }
      o = this.objects.array[0];
      0++;
      if (o.objectName == objName) {
        if (o.propName == propName) {
          return o.propCurrentValue;
        }
      }
    }
    return null;
  }

  function getFrames(): hl.types.ArrayObj {
    return this.objects;
  }

  function clone(_: h3d.anim.Animation): h3d.anim.Animation {
    if (a == null) {
      a = new h3d.anim.LinearAnimation@17016(this.name, this.frameCount, this.sampling);
    }
    // clone@4380
    return a;
  }

  function endFrame(): Int {
    if (this.loop) {
      return this.frameCount;
    }
    return this.frameCount - 1;
  }

  function initInstance() {
    // initInstance@4381
    this.initInstance();
    var frames = this.objects;
    while (frames.length > 0) {
      if (frames.length <= 0) {
        var a = null;
      }
      a = frames.array[0];
      0++;
      if (a.propValues != null) {
        if (a.propValues.length <= 0) {
        }
        a.propCurrentValue = a.propValues.bytes[0 << 3];
        continue;
      }
      if (a.alphas != null) {
        if (a.targetObject != null) {
          // check@14
          if (h3d.scene.$Mesh.check(a.targetObject)) {
          }
        }
        if (null == null) {
          // __add__@21
          // thrown@23
          throw thrown(a.objectName + " should be a mesh (for alpha animation)")
        }
      }
      if (a.uvs == null) {
      }
      if (a.alphas != null) {
        continue;
      }
      a.matrix = new h3d.MatrixImpl@649();
      // identity@4147
      a.matrix.identity();
    }
    // closure : sortByFrameCountDesc@25560
    if (this.sortByFrameCountDesc == null) {
    } else {
      // closure : <none>@29678
    }
    // sort@68
    frames.sort(this.sortByFrameCountDesc.<none>);
  }

  function sortByFrameCountDesc(o2: h3d.anim.LinearObject, _: h3d.anim.LinearObject): Int {
    if (o2.frames == null) {
    }
    if (o1.frames == null) {
    }
    return o2.frames.length - o1.frames.length;
  }

  function uvLerp(v2: Float, k: Float, _: Float): Float {
    v1 = v1 % 1;
    v2 = v2 % 1;
    return v1 + 1 - 1 * 1 - k + v2 * k;
  }

  function sync(_: other) {
    decompose = if (decompose == null) {
      false;
    } else {
      decompose;
    };
    if (this.frame == this.syncFrame) {
      if (!decompose) {
        return;
      }
    }
    // endFrame@25558
    if (this.frame == this.endFrame()) {
      this.frame--;
    }
    var frame1 = this.frame;
    var frame2 = frame1 + 1 % this.frameCount;
    var k2 = this.frame - frame1;
    var k1 = 1 - k2;
    if (0 > frame1) {
      frame2 = 0;
      frame1 = frame2;
    } else {
      frame2 = this.frameCount - 1;
      frame1 = frame2;
      if (!this.loop) {
        if (frame2 == 0) {
          frame2 = this.frameCount - 1;
        }
      }
    }
    this.syncFrame = this.frame;
    if (decompose) {
      this.isSync = false;
    }
    while (this.objects.length > 0) {
      if (this.objects.length <= 0) {
        var o = null;
      }
      o = this.objects.array[0];
      0++;
      if (o.targetObject == null) {
        if (o.targetSkin == null) {
          continue;
        }
      }
      if (o.alphas != null) {
        // toMesh@3922
        var mat = o.targetObject.toMesh().material;
        if (mat.blendMode == [unknown enum variant]) {
        }
        if (o.alphas.length <= frame1) {
        }
        if (o.alphas.length <= frame2) {
        }
        mat.mshader.color__.w = o.alphas.bytes[frame1 << 3] * k1 + o.alphas.bytes[frame2 << 3] * k2;
        continue;
      }
      if (o.uvs != null) {
        // toMesh@3922
        mat = o.targetObject.toMesh().material;
        // getShader@3478
        var s = mat.passes.getShader(h3d.shader.$UVDelta);
        if (s == null) {
          s = mat.passes.getShader(h3d.shader.$UVDelta);
        }
        if (o.uvs.length <= frame1 << 1) {
        }
        if (o.uvs.length <= frame2 << 1) {
        }
        if (o.uvs.length <= frame1 << 1 || 1) {
        }
        if (o.uvs.length <= frame2 << 1 || 1) {
        }
        continue;
      }
      if (o.propValues != null) {
        if (o.propValues.length <= frame1) {
        }
        if (o.propValues.length <= frame2) {
        }
        continue;
      }
      frame1 = frame1;
      frame2 = frame2;
      if (o.frames.length == 1) {
        if (this.isSync) {
          break;
        }
        frame2 = 0;
        frame1 = frame2;
      }
      if (o.frames.length <= frame1) {
        var f1 = null;
      }
      f1 = o.frames.array[frame1];
      if (o.frames.length <= frame2) {
        var f2 = null;
      }
      f2 = o.frames.array[frame2];
      var m = o.matrix;
      if (o.hasRotation) {
        var dot = f1.qx * f2.qx + f1.qy * f2.qy + f1.qz * f2.qz + f1.qw * f2.qw;
        var q2 = -k2;
        q2 = k2;
        var qx = f1.qx * k1 + f2.qx * q2;
        var qy = f1.qy * k1 + f2.qy * q2;
        var qz = f1.qz * k1 + f2.qz * q2;
        var qw = f1.qw * k1 + f2.qw * q2;
        var ql = 1 / qx * qx + qy * qy + qz * qz + qw * qw;
        qx = qx * ql;
        qy = qy * ql;
        qz = qz * ql;
        qw = qw * ql;
        if (decompose) {
          if (o.hasScale) {
          }
        }
        var xx = qx * qx;
        var xy = qx * qy;
        var xz = qx * qz;
        var xw = qx * qw;
        var yy = qy * qy;
        var yz = qy * qz;
        var yw = qy * qw;
        var zz = qz * qz;
        var zw = qz * qw;
        if (o.hasScale) {
          var sx = f1.sx * k1 + f2.sx * q2;
          var sy = f1.sy * k1 + f2.sy * q2;
          var sz = f1.sz * k1 + f2.sz * q2;
        }
      }
      if (decompose) {
      }
      if (o.hasScale) {
      }
      if (o.targetSkin != null) {
        if (o.targetSkin.jointsData.length <= o.targetJoint) {
        }
      }
      if (true) {
      }
      if (true) {
        if (o.targetObject.flags && 131072 != 0) {
        }
      }
    }
    if (!decompose) {
      this.isSync = true;
    }
  }
}

class h3d.anim.LinearFrame {
  var tx: Float;
  var ty: Float;
  var tz: Float;
  var qx: Float;
  var qy: Float;
  var qz: Float;
  var qw: Float;
  var sx: Float;
  var sy: Float;
  var sz: Float;

  static function __constructor__(_: h3d.anim.LinearFrame) {}

  function toMatrix(): h3d.MatrixImpl {
    var m = new h3d.MatrixImpl@649();
    // prependScale@4167
    m.prependScale(this.sx, this.sy, this.sz);
    // translate@4157
    m.translate(this.tx, this.ty, this.tz);
    return m;
  }
}

class h3d.anim.LinearObject extends h3d.anim.AnimatedObject {
  var hasPosition: Bool;
  var hasRotation: Bool;
  var hasScale: Bool;
  var frames: hl.types.ArrayObj;
  var alphas: hl.types.ArrayBytes_Float;
  var uvs: hl.types.ArrayBytes_Float;
  var propName: <none>;
  var propValues: hl.types.ArrayBytes_Float;
  var matrix: h3d.MatrixImpl;
  var propCurrentValue: Float;

  static function __constructor__(name: h3d.anim.LinearObject, _: <none>) {
    this.hasPosition = true;
    // __constructor__@4895
    __constructor__(this, name);
  }

  function clone(): h3d.anim.AnimatedObject {
    var o = new h3d.anim.LinearObject@22284(this.objectName);
    o.hasPosition = this.hasPosition;
    o.hasRotation = this.hasRotation;
    o.hasScale = this.hasScale;
    o.frames = this.frames;
    o.alphas = this.alphas;
    o.uvs = this.uvs;
    o.propName = this.propName;
    o.propValues = this.propValues;
    return o;
  }
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

