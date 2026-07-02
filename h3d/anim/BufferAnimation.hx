// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.anim.$BufferAnimation extends hl.Class {

  dynamic function __constructor__(frame: <none>, sampling: Int, _: Float) {
    // __constructor__@4897
    __constructor__(this, name, frame, sampling);
    this.syncFrame = -1;
  }
}

class h3d.anim.$BufferObject extends hl.Class {

  dynamic function __constructor__(dataOffset: <none>, _: Int) {
    // __constructor__@4895
    __constructor__(this, objectName);
    this.dataOffset = dataOffset;
  }
}

class h3d.anim.BufferAnimation extends h3d.anim.Animation {
  var syncFrame: Float;
  var data: hl.Bytes;
  var stride: Int;

  static function __constructor__(name: h3d.anim.BufferAnimation, frame: <none>, sampling: Int, _: Float) {
    // __constructor__@4897
    __constructor__(this, name, frame, sampling);
    this.syncFrame = -1;
  }

  function setData(stride: hl.Bytes, _: Int) {
    this.data = data;
    this.stride = stride;
  }

  function addObject(offset: <none>, _: Int): h3d.anim.BufferObject {
    var f = new h3d.anim.BufferObject@17026(objName, offset);
    // push@64
    return f;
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
      a = new h3d.anim.BufferAnimation@17017(this.name, this.frameCount, this.sampling);
    }
    // clone@4380
    // check@14
    var la = if (h3d.anim.$BufferAnimation.check(a)) {
      a;
    } else {
      null;
    };
    // setData@25564
    la.setData(this.data, this.stride);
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
      if (a.layout && 32 != 0) {
        a.propCurrentValue = this.data[a.dataOffset << 2];
      }
      if (a.layout && 16 != 0) {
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
      if (a.layout && 1 == 0) {
        if (a.layout && 2 == 0) {
        }
      }
      if (a.layout && 4 != 0) {
        a.matrix = new h3d.MatrixImpl@649();
        // identity@4147
        a.matrix.identity();
        if (a.layout && 1 == 0) {
          if (a.targetSkin != null) {
            // getSkinData@4429
            if (a.targetSkin.getSkinData().allJoints.length <= a.targetJoint) {
            }
            var m2 = a.targetSkin.getSkinData().allJoints.array[a.targetJoint].defMat;
            a.matrix._14 = m2._41;
            a.matrix._24 = m2._42;
            a.matrix._34 = m2._43;
          }
        }
      }
    }
    // closure : sortByFrameCountDesc@25571
    if (this.sortByFrameCountDesc == null) {
    } else {
      // closure : <none>@29675
    }
    // sort@68
    frames.sort(this.sortByFrameCountDesc.<none>);
  }

  function sortByFrameCountDesc(o2: h3d.anim.BufferObject, _: h3d.anim.BufferObject): Int {
    if (o2.layout && 64 != 0) {
    }
    if (o1.layout && 64 != 0) {
    }
    return 1 - 1;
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
    // endFrame@25569
    if (this.frame == reg3.endFrame()) {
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
      var layout = o.layout;
      var offset1 = this.stride * frame1 + o.dataOffset;
      var offset2 = this.stride * frame2 + o.dataOffset;
      if (layout && 64 != 0) {
        if (this.isSync) {
          break;
        }
        frame2 = 0;
        offset2 = o.dataOffset;
        offset1 = offset2;
      }
      var m = o.matrix;
      if (m != null) {
        if (o.targetSkin != null) {
          var skinData = o.targetSkin.skinData;
        }
        skinData = null;
        if (skinData != null) {
          if (skinData.allJoints.length <= o.targetJoint) {
          }
        }
        if (skinData.allJoints.array[o.targetJoint].index()) {
          if (layout && 1 != 0) {
            reg28++;
            reg29++;
            m._41 = this.data[offset1 << 2] * k1 + this.data[offset2 << 2] * k2;
            reg37++;
            reg41++;
            m._42 = this.data[reg28 << 2] * k1 + this.data[reg29 << 2] * k2;
            reg44++;
            reg46++;
            m._43 = this.data[reg37 << 2] * k1 + this.data[reg41 << 2] * k2;
          }
          m._41 = m._14;
          m._42 = m._24;
          m._43 = m._34;
          if (layout && 2 != 0) {
            reg28++;
            var q1x = this.data[reg44 << 2];
            reg29++;
            var q1y = this.data[reg28 << 2];
            reg37++;
            var q1z = this.data[reg29 << 2];
            // math_sqrt@15808
            var q1w = math_sqrt(1 - q1x * q1x + q1y * q1y + q1z * q1z);
            reg41++;
            var q2x = this.data[reg46 << 2];
            reg44++;
            var q2y = this.data[reg41 << 2];
            reg46++;
            var q2z = this.data[reg44 << 2];
            // math_sqrt@15808
            var q2w = math_sqrt(1 - q2x * q2x + q2y * q2y + q2z * q2z);
            var dot = q1x * q2x + q1y * q2y + q1z * q2z + q1w * q2w;
            var q2 = -k2;
            q2 = k2;
            var qx = q1x * k1 + q2x * q2;
            var qy = q1y * k1 + q2y * q2;
            var qz = q1z * k1 + q2z * q2;
            var qw = q1w * k1 + q2w * q2;
            // math_sqrt@15808
            var ql = 1 / math_sqrt(qx * qx + qy * qy + qz * qz + qw * qw);
            qx = qx * ql;
            qy = qy * ql;
            qz = qz * ql;
            qw = qw * ql;
            if (decompose) {
              m._12 = qx;
              m._13 = qy;
              m._21 = qz;
              m._23 = qw;
              if (layout && 4 != 0) {
                reg49++;
                reg51++;
                m._11 = this.data[reg37 << 2] * k1 + this.data[reg46 << 2] * q2;
                reg67++;
                reg69++;
                m._22 = this.data[reg49 << 2] * k1 + this.data[reg51 << 2] * q2;
                reg72++;
                reg74++;
                m._33 = this.data[reg67 << 2] * k1 + this.data[reg69 << 2] * q2;
              }
              m._11 = 1;
              m._22 = 1;
              m._33 = 1;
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
            m._11 = 1 - 2 * yy + zz;
            m._12 = 2 * xy + zw;
            m._13 = 2 * xz - yw;
            m._21 = 2 * xy - zw;
            m._22 = 1 - 2 * xx + zz;
            m._23 = 2 * yz + xw;
            m._31 = 2 * xz + yw;
            m._32 = 2 * yz - xw;
            m._33 = 1 - 2 * xx + yy;
            if (layout && 4 != 0) {
              reg49++;
              reg51++;
              var sx = this.data[reg72 << 2] * k1 + this.data[reg74 << 2] * q2;
              reg67++;
              reg69++;
              var sy = this.data[reg49 << 2] * k1 + this.data[reg51 << 2] * q2;
              reg72++;
              reg74++;
              var sz = this.data[reg67 << 2] * k1 + this.data[reg69 << 2] * q2;
              m._11 = m._11 * sx;
              m._12 = m._12 * sx;
              m._13 = m._13 * sx;
              m._21 = m._21 * sy;
              m._22 = m._22 * sy;
              m._23 = m._23 * sy;
              m._31 = m._31 * sz;
              m._32 = m._32 * sz;
              m._33 = m._33 * sz;
            }
          }
          m._12 = 0;
          m._13 = 0;
          m._21 = 0;
          if (decompose) {
          }
          m._23 = 0;
          if (layout && 4 != 0) {
            reg28++;
            reg29++;
            m._11 = this.data[reg72 << 2] * k1 + this.data[reg74 << 2] * q2;
            reg37++;
            reg41++;
            m._22 = this.data[reg28 << 2] * k1 + this.data[reg29 << 2] * q2;
            reg44++;
            reg46++;
            m._33 = this.data[reg37 << 2] * k1 + this.data[reg41 << 2] * q2;
          }
          m._11 = 1;
          m._22 = 1;
          m._33 = 1;
        }
        if (o.targetSkin != null) {
          if (o.targetSkin.jointsData.length <= o.targetJoint) {
          }
          o.targetSkin.jointsData.array[o.targetJoint].currentRelPos = m;
          o.targetSkin.jointsUpdated = true;
        }
        o.targetObject.defaultTransform = m;
        if (true) {
          o.targetObject.flags = o.targetObject.flags || 1;
        }
        o.targetObject.flags = o.targetObject.flags && 1 ^ -1;
        if (true) {
          if (o.targetObject.flags && 131072 != 0) {
            o.targetObject.flags = o.targetObject.flags || 262144;
          }
        }
      }
      if (layout && 8 != 0) {
        // toMesh@3922
        var mat = o.targetObject.toMesh().material;
        // getShader@3478
        var s = mat.passes.getShader(h3d.shader.$UVDelta);
        if (s == null) {
          s = mat.passes.getShader(h3d.shader.$UVDelta);
        }
        reg28++;
        reg29++;
        reg37++;
        reg41++;
      }
      if (layout && 16 != 0) {
        mat = o.targetObject.toMesh().material;
        if (mat.blendMode == [unknown enum variant]) {
        }
        reg28++;
        reg29++;
      }
      if (layout && 32 != 0) {
        reg28++;
        reg29++;
      }
    }
    if (!decompose) {
      this.isSync = true;
    }
  }
}

class h3d.anim.BufferObject extends h3d.anim.AnimatedObject {
  var layout: Int;
  var dataOffset: Int;
  var propCurrentValue: Float;
  var propName: <none>;
  var matrix: h3d.MatrixImpl;

  static function __constructor__(objectName: h3d.anim.BufferObject, dataOffset: <none>, _: Int) {
    // __constructor__@4895
    __constructor__(this, objectName);
    this.dataOffset = dataOffset;
  }

  function getStride(): Int {
    var stride = 0;
    if (this.layout && 1 != 0) {
      stride = stride + 3;
    }
    if (this.layout && 2 != 0) {
      stride = stride + 3;
    }
    if (this.layout && 4 != 0) {
      stride = stride + 3;
    }
    if (this.layout && 8 != 0) {
      stride = stride + 2;
    }
    if (this.layout && 16 != 0) {
      stride++;
    }
    if (this.layout && 32 != 0) {
      stride++;
    }
    return stride;
  }

  function clone(): h3d.anim.AnimatedObject {
    var o = new h3d.anim.BufferObject@17026(this.objectName, this.dataOffset);
    o.layout = this.layout;
    o.propName = this.propName;
    return o;
  }
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

