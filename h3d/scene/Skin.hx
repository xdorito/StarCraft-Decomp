// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.$JointData extends hl.Class {

  dynamic function __constructor__() {
    this.originMat = null;
    this.targetMat = null;
    this.currentAbsPos = I();
  }
}

class h3d.scene.$Skin extends hl.Class {
  var updateShader_fbuf: hl.types.ArrayBytes_hl_F32;
  var FIXED_DT: Float;
  var MIN_SHADER_BONES: Int;
  var TMP_MAT: h3d.MatrixImpl;

  dynamic function __constructor__(mat: h3d.anim.Skin, parent: hl.types.ArrayObj, _: h3d.scene.Object) {
    this.prevEnableRetargeting = true;
    this.enableRetargeting = true;
    this.jointsFrame = -1;
    this.buffersDirty = true;
    this.forceJointsUpdateOnFrame = -1;
    this.accumulator = h3d.scene.$Skin.FIXED_DT;
    this.MAX_SHADER_BONES = 256;
    // __constructor__@4420
    __constructor__(this, null, mat, parent);
    if (s != null) {
      this.setSkinData(s, null);
    }
  }
}

class h3d.scene.Skin extends h3d.scene.MultiMaterial {
  var MAX_SHADER_BONES: Int;
  var accumulator: Float;
  var skinData: h3d.anim.Skin;
  var jointsData: hl.types.ArrayObj;
  var currentPalette: hl.types.ArrayObj;
  var jointsBuffer: h3d.Buffer;
  var prevJointsBuffer: h3d.Buffer;
  var splitPalette: hl.types.ArrayObj;
  var splitBuffers: hl.types.ArrayObj;
  var prevSplitBuffers: hl.types.ArrayObj;
  var forceJointsUpdateOnFrame: Int;
  var buffersDirty: Bool;
  var jointsFrame: Int;
  var jointsUpdated: Bool;
  var skinShader: h3d.shader.SkinBase;
  var jointsGraphics: h3d.scene.Graphics;
  var showJoints: Bool;
  var enableRetargeting: Bool;
  var prevEnableRetargeting: Bool;
  static var updateShader_fbuf: hl.types.ArrayBytes_hl_F32;
  static var FIXED_DT: Float;
  static var MIN_SHADER_BONES: Int;
  static var TMP_MAT: h3d.MatrixImpl;

  static function __constructor__(s: h3d.scene.Skin, mat: h3d.anim.Skin, parent: hl.types.ArrayObj, _: h3d.scene.Object) {
    this.prevEnableRetargeting = true;
    this.enableRetargeting = true;
    this.jointsFrame = -1;
    this.buffersDirty = true;
    this.forceJointsUpdateOnFrame = -1;
    this.accumulator = h3d.scene.$Skin.FIXED_DT;
    this.MAX_SHADER_BONES = 256;
    // __constructor__@4420
    __constructor__(this, null, mat, parent);
    if (s != null) {
      this.setSkinData(s, null);
    }
  }

  function clone(_: h3d.scene.Object): h3d.scene.Object {
    var s = if (o == null) {
      new h3d.scene.Skin@4223(null, this.materials, null);
    } else {
      o;
    };
    // clone@4415
    s.material(this.skinData, null);
    return s;
  }

  function onRemove() {
    // onRemove@4404
    this.onRemove();
    // disposeBuffers@4433
    this.disposeBuffers();
  }

  function addBoundsRec(relativeTo: h3d.col.Bounds, _: h3d.MatrixImpl) {
    var old = this.primitive;
    // set_primitive@4405
    // addBoundsRec@4395
    this.addBoundsRec(b, relativeTo);
    // set_primitive@4405
    if (this.flags && 512 != 0) {
      return;
    }
    this.syncJoints();
    if (this.skinData.vertexWeights == null) {
      // loadSkin@4696
      this.primitive.loadSkin(this.skinData);
    }
    // getAbsPos@3919
    var absScale.x = 0;
    var absScale.y = 0;
    var absScale.z = 0;
    // math_sqrt@15808
    absScale.x = math_sqrt(this.getAbsPos()._11 * this.getAbsPos()._11 + this.getAbsPos()._12 * this.getAbsPos()._12 + this.getAbsPos()._13 * this.getAbsPos()._13);
    // math_sqrt@15808
    absScale.y = math_sqrt(this.getAbsPos()._21 * this.getAbsPos()._21 + this.getAbsPos()._22 * this.getAbsPos()._22 + this.getAbsPos()._23 * this.getAbsPos()._23);
    // math_sqrt@15808
    absScale.z = math_sqrt(this.getAbsPos()._31 * this.getAbsPos()._31 + this.getAbsPos()._32 * this.getAbsPos()._32 + this.getAbsPos()._33 * this.getAbsPos()._33);
    absScale.x = absScale.x * -1;
    absScale.y = absScale.y * -1;
    absScale.z = absScale.z * -1;
    // max@394
    // max@394
    var scale = max(max(absScale.x, absScale.y), absScale.z);
    while (this.skinData.allJoints.length > 0) {
      if (this.skinData.allJoints.length <= 0) {
        var j = null;
      }
      j = this.skinData.allJoints.array[0];
      0++;
      continue;
      if (this.currentPalette.length <= j.bindIndex) {
        var m = null;
      }
      m = this.currentPalette.array[j.bindIndex];
      var pt.x = j.offsets.xMin;
      var pt.y = j.offsets.yMin;
      var pt.z = j.offsets.zMin;
      if (m != null) {
        pt.x = pt.x * m._11 + pt.y * m._21 + pt.z * m._31 + m._41;
        pt.y = pt.x * m._12 + pt.y * m._22 + pt.z * m._32 + m._42;
        pt.z = pt.x * m._13 + pt.y * m._23 + pt.z * m._33 + m._43;
        if (relativeTo != null) {
          pt.x = pt.x * relativeTo._11 + pt.y * relativeTo._21 + pt.z * relativeTo._31 + relativeTo._41;
          pt.y = pt.x * relativeTo._12 + pt.y * relativeTo._22 + pt.z * relativeTo._32 + relativeTo._42;
          pt.z = pt.x * relativeTo._13 + pt.y * relativeTo._23 + pt.z * relativeTo._33 + relativeTo._43;
        }
        b.xMin = pt.x - j.offsetRay * scale;
        b.xMax = pt.x + j.offsetRay * scale;
        b.yMin = pt.y - j.offsetRay * scale;
        b.yMax = pt.y + j.offsetRay * scale;
        b.zMin = pt.z - j.offsetRay * scale;
        b.zMax = pt.z + j.offsetRay * scale;
        pt.x = j.offsets.xMax;
        pt.y = j.offsets.yMax;
        pt.z = j.offsets.zMax;
        pt.x = pt.x * m._11 + pt.y * m._21 + pt.z * m._31 + m._41;
        pt.y = pt.x * m._12 + pt.y * m._22 + pt.z * m._32 + m._42;
        pt.z = pt.x * m._13 + pt.y * m._23 + pt.z * m._33 + m._43;
        if (relativeTo != null) {
          pt.x = pt.x * relativeTo._11 + pt.y * relativeTo._21 + pt.z * relativeTo._31 + relativeTo._41;
          pt.y = pt.x * relativeTo._12 + pt.y * relativeTo._22 + pt.z * relativeTo._32 + relativeTo._42;
          pt.z = pt.x * relativeTo._13 + pt.y * relativeTo._23 + pt.z * relativeTo._33 + relativeTo._43;
        }
        b.xMin = pt.x - j.offsetRay * scale;
        b.xMax = pt.x + j.offsetRay * scale;
        b.yMin = pt.y - j.offsetRay * scale;
        b.yMax = pt.y + j.offsetRay * scale;
        b.zMin = pt.z - j.offsetRay * scale;
        b.zMax = pt.z + j.offsetRay * scale;
      }
    }
  }

  function getCurrentSkeletonBounds(): h3d.col.Bounds {
    this.syncJoints();
    var b = new h3d.col.Bounds@672();
    while (this.skinData.allJoints.length > 0) {
      if (this.skinData.allJoints.length <= 0) {
        var j = null;
      }
      j = this.skinData.allJoints.array[0];
      0++;
      if (0 > j.bindIndex) {
        continue;
      }
      if (this.jointsData.length <= j.index) {
      }
      var r = this.jointsData.array[j.index].currentAbsPos;
      b.xMin = r._41;
      b.xMax = r._41;
      b.yMin = r._42;
      b.yMax = r._42;
      b.zMin = r._43;
      b.zMax = r._43;
    }
    return b;
  }

  function getObjectByName(_: <none>): h3d.scene.Object {
    if (this.skinData != null) {
      if (this.skinData.name == name) {
        return this;
      }
    }
    // getObjectByName@3907
    var o = this.getObjectByName(name);
    if (o != null) {
      return o;
    }
    if (this.skinData != null) {
      // get@532
      var j = this.skinData.namedJoints.get(name);
      if (j != null) {
        return new h3d.scene.Joint@22243(this, j);
      }
    }
    return null;
  }

  function getLocalCollider(): h3d.col.Collider {
    return this.primitive.refCount();
  }

  function getGlobalCollider(): h3d.col.Collider {
    // getLocalCollider@4426
    var col = this.getLocalCollider();
    // isOfType@387
    if (isOfType(col, h3d.col.$OptimizedCollider)) {
      col = col;
      // check@14
      var primCol = if (h3d.col.$PolygonBuffer.check(col.b)) {
        col.b;
      } else {
        null;
      };
      if (primCol != null) {
        if (primCol.source != null) {
          // loadSkin@4696
          this.primitive.loadSkin(this.skinData);
          return new h3d.col.SkinCollider@22523(this, primCol);
        }
      }
      // getAbsPos@3919
      var rootTrans = this.getAbsPos();
      return new h3d.col.TransformCollider@20552(rootTrans, col);
    }
    return col;
  }

  function calcAbsPos() {
    // calcAbsPos@3930
    this.calcAbsPos();
    this.jointsUpdated = true;
  }

  function getSkinData(): h3d.anim.Skin {
    return this.skinData;
  }

  function getJointRelPosition(additive: <none>, _: other): h3d.MatrixImpl {
    additive = if (additive == null) {
      false;
    } else {
      additive;
    };
    // get@532
    var j = this.skinData.namedJoints.get(name);
    if (j == null) {
      return null;
    }
    if (additive) {
      if (this.jointsData.length <= j.index) {
      }
      return this.jointsData.array[j.index].additivePose;
    }
    if (this.jointsData.length <= j.index) {
    }
    if (this.jointsData.array[j.index].currentRelPos != null) {
      return this.jointsData.array[j.index].currentRelPos;
    }
    return j.defMat;
  }

  function setJointRelPosition(pos: <none>, additive: h3d.MatrixImpl, _: other) {
    additive = if (additive == null) {
      false;
    } else {
      additive;
    };
    // get@532
    var j = this.skinData.namedJoints.get(name);
    if (j == null) {
      return;
    }
    if (additive) {
      if (this.jointsData.length <= j.index) {
      }
      this.jointsData.array[j.index].additivePose = pos;
    } else {
      if (this.jointsData.length <= j.index) {
      }
      this.jointsData.array[j.index].currentRelPos = pos;
    }
    this.jointsUpdated = true;
  }

  function setSkinData(shaderInit: h3d.anim.Skin, _: other) {
    shaderInit = if (shaderInit == null) {
      true;
    } else {
      shaderInit;
    };
    this.skinData = s;
    this.jointsUpdated = true;
    // set_primitive@4405
    if (shaderInit) {
      var hasNormalMap = false;
      while (this.materials.length > 0) {
        if (this.materials.length <= 0) {
          var m = null;
        }
        m = this.materials.array[0];
        0++;
        if (m != null) {
          // get_normalMap@4579
          if (m.get_normalMap() != null) {
            hasNormalMap = true;
            break;
          }
        }
      }
      if (hasNormalMap) {
      }
      this.skinShader = new h3d.shader.Skin@23548();
      this.skinShader.constModified = true;
      if (this.skinData.bonesPerVertex == 4) {
      }
      this.skinShader.fourBonesByVertex__ = false;
      var maxBones = 0;
      if (this.skinData.splitJoints != null) {
        while (this.skinData.splitJoints.length > 0) {
          if (this.skinData.splitJoints.length <= 0) {
            s = null;
          }
          s = this.skinData.splitJoints.array[0];
          0++;
          if (s.joints.length > maxBones) {
            maxBones = s.joints.length;
          }
        }
      } else {
        maxBones = this.skinData.boundJoints.length;
      }
      maxBones--;
      maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 || maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 >> 4 || maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 || maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 >> 4 >> 8 || maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 || maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 >> 4 || maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 || maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 >> 4 >> 8 >> 16++;
      maxBones = if (maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 || maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 >> 4 || maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 || maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 >> 4 >> 8 || maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 || maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 >> 4 || maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 || maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 >> 4 >> 8 >> 16 > h3d.scene.$Skin.MIN_SHADER_BONES) {
        maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 || maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 >> 4 || maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 || maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 >> 4 >> 8 || maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 || maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 >> 4 || maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 || maxBones || maxBones >> 1 || maxBones || maxBones >> 1 >> 2 >> 4 >> 8 >> 16;
      } else {
        h3d.scene.$Skin.MIN_SHADER_BONES;
      };
      if (maxBones > this.MAX_SHADER_BONES) {
        // thrown@23
        throw thrown("too many bones")
      }
      this.skinShader.constModified = true;
      this.skinShader.BUFFER_SIZE__ = maxBones * 3;
      while (this.materials.length > 0) {
        if (this.materials.length <= 0) {
          m = null;
        }
        m = this.materials.array[0];
        0++;
        if (m != null) {
          // removeShaders@3477
          m.passes.removeShaders(h3d.shader.$SkinBase);
          // get_normalMap@4579
          if (m.get_normalMap() != null) {
            // getShaderIndex@3475
            // addShaderAtIndex@3474
          }
          // addShader@3472
          if (this.skinData.splitJoints != null) {
            // getPasses@4558
            while (m.getPasses().length > 0) {
              if (m.getPasses().length <= 0) {
                var p = null;
              }
              p = m.getPasses().array[0];
              0++;
              // set_dynamicParameters@3490
            }
          }
        }
      }
    }
    // disposeBuffers@4433
    this.disposeBuffers();
    // alloc_array@333
    // <none>@334
    this.jointsData = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.currentPalette = <none>(alloc_array([missing expr], 0));
    // makeJointsData@4435
    this.makeJointsData();
    var i = 0;
    while (this.skinData.boundJoints.length > i) {
      i++;
      // push@64
    }
    if (this.skinData.splitJoints != null) {
      // alloc_array@333
      // <none>@334
      this.splitPalette = <none>(alloc_array([missing expr], 0));
      while (this.skinData.splitJoints.length > 0) {
        if (this.skinData.splitJoints.length <= 0) {
          var a = null;
        }
        a = this.skinData.splitJoints.array[0];
        0++;
        // alloc_array@333
        // <none>@334
        while (a.joints.length > 0) {
          if (a.joints.length <= 0) {
            var j = null;
          }
          j = a.joints.array[0];
          0++;
          if (this.currentPalette.length <= j.bindIndex) {
          }
          // push@64
        }
        // push@64
      }
    } else {
      this.splitPalette = null;
    }
  }

  function disposeBuffers() {
    var alloc = get();
    if (this.jointsBuffer != null) {
      alloc.<field1>(this.jointsBuffer);
      this.jointsBuffer = null;
    }
    if (this.prevJointsBuffer != null) {
      alloc.<field1>(this.prevJointsBuffer);
      this.prevJointsBuffer = null;
    }
    if (this.splitBuffers != null) {
      while (this.splitBuffers.length > 0) {
        if (this.splitBuffers.length <= 0) {
          var b = null;
        }
        b = this.splitBuffers.array[0];
        0++;
        alloc.<field1>(b);
      }
      this.splitBuffers = null;
    }
    if (this.prevSplitBuffers != null) {
      while (this.prevSplitBuffers.length > 0) {
        if (this.prevSplitBuffers.length <= 0) {
          b = null;
        }
        b = this.prevSplitBuffers.array[0];
        0++;
        alloc.<field1>(b);
      }
      this.prevSplitBuffers = null;
    }
  }

  function updateShader() {
    // computeVelocity@3928
    var hasVelocity = this.computeVelocity();
    if (this.buffersDirty) {
      if (this.skinData.splitJoints != null) {
        if (this.splitBuffers == null) {
          // alloc_array@333
          // <none>@334
          while (this.skinData.splitJoints.length > 0) {
            if (this.skinData.splitJoints.length <= 0) {
              var a = null;
            }
            a = this.skinData.splitJoints.array[0];
            0++;
            // push@64
          }
          this.splitBuffers = <none>(alloc_array([missing expr], 0));
        }
        if (hasVelocity) {
          if (this.prevSplitBuffers == null) {
            // alloc_array@333
            // <none>@334
            while (this.skinData.splitJoints.length > 0) {
              if (this.skinData.splitJoints.length <= 0) {
                a = null;
              }
              a = this.skinData.splitJoints.array[0];
              0++;
              // push@64
            }
            this.prevSplitBuffers = <none>(alloc_array([missing expr], 0));
          }
          var tmp = this.prevSplitBuffers;
          this.prevSplitBuffers = this.splitBuffers;
          this.splitBuffers = tmp;
        }
      } else {
        if (this.jointsBuffer == null) {
          this.jointsBuffer = get().<field0>(this.skinData.boundJoints.length, get_MAT3x4_DATA(), 2);
        }
        if (hasVelocity) {
          if (this.prevJointsBuffer == null) {
            this.prevJointsBuffer = get().<field0>(this.skinData.boundJoints.length, get_MAT3x4_DATA(), 2);
          }
          tmp = this.prevJointsBuffer;
          this.prevJointsBuffer = this.jointsBuffer;
          this.jointsBuffer = tmp;
        }
      }
      if (h3d.scene.$Skin.updateShader_fbuf == null) {
        // allocFloats@4510
        h3d.scene.$Skin.updateShader_fbuf = get().allocFloats(this.MAX_SHADER_BONES * get_MAT3x4_DATA().stride * 4);
      }
      if (this.splitPalette != null) {
        while (this.splitPalette.length > 0) {
          var si = 0;
          si++;
          if (this.splitPalette.length <= si) {
          }
          if (this.splitBuffers.length <= si) {
          }
          while (null.array[si].length > 0) {
            if (null.array[si].length <= 0) {
            }
            0++;
            reg31++;
            if (h3d.scene.$Skin.updateShader_fbuf.length <= 0) {
              // __expand@230
              h3d.scene.$Skin.updateShader_fbuf.__expand(0);
            }
            h3d.scene.$Skin.updateShader_fbuf.bytes[0 << 2] = null.array[si].array[0]._11;
            reg31++;
            if (h3d.scene.$Skin.updateShader_fbuf.length <= reg31) {
              // __expand@230
              h3d.scene.$Skin.updateShader_fbuf.__expand(reg31);
            }
            h3d.scene.$Skin.updateShader_fbuf.bytes[reg31 << 2] = null.array[si].array[0]._21;
            reg31++;
            if (h3d.scene.$Skin.updateShader_fbuf.length <= reg31) {
              // __expand@230
              h3d.scene.$Skin.updateShader_fbuf.__expand(reg31);
            }
            h3d.scene.$Skin.updateShader_fbuf.bytes[reg31 << 2] = null.array[si].array[0]._31;
            reg31++;
            if (h3d.scene.$Skin.updateShader_fbuf.length <= reg31) {
              // __expand@230
              h3d.scene.$Skin.updateShader_fbuf.__expand(reg31);
            }
            h3d.scene.$Skin.updateShader_fbuf.bytes[reg31 << 2] = null.array[si].array[0]._41;
            reg31++;
            if (h3d.scene.$Skin.updateShader_fbuf.length <= reg31) {
              // __expand@230
              h3d.scene.$Skin.updateShader_fbuf.__expand(reg31);
            }
            h3d.scene.$Skin.updateShader_fbuf.bytes[reg31 << 2] = null.array[si].array[0]._12;
            reg31++;
            if (h3d.scene.$Skin.updateShader_fbuf.length <= reg31) {
              // __expand@230
              h3d.scene.$Skin.updateShader_fbuf.__expand(reg31);
            }
            h3d.scene.$Skin.updateShader_fbuf.bytes[reg31 << 2] = null.array[si].array[0]._22;
            reg31++;
            if (h3d.scene.$Skin.updateShader_fbuf.length <= reg31) {
              // __expand@230
              h3d.scene.$Skin.updateShader_fbuf.__expand(reg31);
            }
            h3d.scene.$Skin.updateShader_fbuf.bytes[reg31 << 2] = null.array[si].array[0]._32;
            reg31++;
            if (h3d.scene.$Skin.updateShader_fbuf.length <= reg31) {
              // __expand@230
              h3d.scene.$Skin.updateShader_fbuf.__expand(reg31);
            }
            h3d.scene.$Skin.updateShader_fbuf.bytes[reg31 << 2] = null.array[si].array[0]._42;
            reg31++;
            if (h3d.scene.$Skin.updateShader_fbuf.length <= reg31) {
              // __expand@230
              h3d.scene.$Skin.updateShader_fbuf.__expand(reg31);
            }
            h3d.scene.$Skin.updateShader_fbuf.bytes[reg31 << 2] = null.array[si].array[0]._13;
            reg31++;
            if (h3d.scene.$Skin.updateShader_fbuf.length <= reg31) {
              // __expand@230
              h3d.scene.$Skin.updateShader_fbuf.__expand(reg31);
            }
            h3d.scene.$Skin.updateShader_fbuf.bytes[reg31 << 2] = null.array[si].array[0]._23;
            reg31++;
            if (h3d.scene.$Skin.updateShader_fbuf.length <= reg31) {
              // __expand@230
              h3d.scene.$Skin.updateShader_fbuf.__expand(reg31);
            }
            h3d.scene.$Skin.updateShader_fbuf.bytes[reg31 << 2] = null.array[si].array[0]._33;
            reg31++;
            if (h3d.scene.$Skin.updateShader_fbuf.length <= reg31) {
              // __expand@230
              h3d.scene.$Skin.updateShader_fbuf.__expand(reg31);
            }
            h3d.scene.$Skin.updateShader_fbuf.bytes[reg31 << 2] = null.array[si].array[0]._43;
          }
          // uploadFloats@2692
          uploadFloats(this.splitBuffers.array[si], h3d.scene.$Skin.updateShader_fbuf, 0, null.array[si].length, null);
        }
      } else {
        while (this.currentPalette.length > 0) {
          if (this.currentPalette.length <= 0) {
          }
          0++;
          reg27++;
          if (h3d.scene.$Skin.updateShader_fbuf.length <= 0) {
            // __expand@230
            h3d.scene.$Skin.updateShader_fbuf.__expand(0);
          }
          h3d.scene.$Skin.updateShader_fbuf.bytes[0 << 2] = this.currentPalette.array[0]._11;
          reg27++;
          if (h3d.scene.$Skin.updateShader_fbuf.length <= reg27) {
            // __expand@230
            h3d.scene.$Skin.updateShader_fbuf.__expand(reg27);
          }
          h3d.scene.$Skin.updateShader_fbuf.bytes[reg27 << 2] = this.currentPalette.array[0]._21;
          reg27++;
          if (h3d.scene.$Skin.updateShader_fbuf.length <= reg27) {
            // __expand@230
            h3d.scene.$Skin.updateShader_fbuf.__expand(reg27);
          }
          h3d.scene.$Skin.updateShader_fbuf.bytes[reg27 << 2] = this.currentPalette.array[0]._31;
          reg27++;
          if (h3d.scene.$Skin.updateShader_fbuf.length <= reg27) {
            // __expand@230
            h3d.scene.$Skin.updateShader_fbuf.__expand(reg27);
          }
          h3d.scene.$Skin.updateShader_fbuf.bytes[reg27 << 2] = this.currentPalette.array[0]._41;
          reg27++;
          if (h3d.scene.$Skin.updateShader_fbuf.length <= reg27) {
            // __expand@230
            h3d.scene.$Skin.updateShader_fbuf.__expand(reg27);
          }
          h3d.scene.$Skin.updateShader_fbuf.bytes[reg27 << 2] = this.currentPalette.array[0]._12;
          reg27++;
          if (h3d.scene.$Skin.updateShader_fbuf.length <= reg27) {
            // __expand@230
            h3d.scene.$Skin.updateShader_fbuf.__expand(reg27);
          }
          h3d.scene.$Skin.updateShader_fbuf.bytes[reg27 << 2] = this.currentPalette.array[0]._22;
          reg27++;
          if (h3d.scene.$Skin.updateShader_fbuf.length <= reg27) {
            // __expand@230
            h3d.scene.$Skin.updateShader_fbuf.__expand(reg27);
          }
          h3d.scene.$Skin.updateShader_fbuf.bytes[reg27 << 2] = this.currentPalette.array[0]._32;
          reg27++;
          if (h3d.scene.$Skin.updateShader_fbuf.length <= reg27) {
            // __expand@230
            h3d.scene.$Skin.updateShader_fbuf.__expand(reg27);
          }
          h3d.scene.$Skin.updateShader_fbuf.bytes[reg27 << 2] = this.currentPalette.array[0]._42;
          reg27++;
          if (h3d.scene.$Skin.updateShader_fbuf.length <= reg27) {
            // __expand@230
            h3d.scene.$Skin.updateShader_fbuf.__expand(reg27);
          }
          h3d.scene.$Skin.updateShader_fbuf.bytes[reg27 << 2] = this.currentPalette.array[0]._13;
          reg27++;
          if (h3d.scene.$Skin.updateShader_fbuf.length <= reg27) {
            // __expand@230
            h3d.scene.$Skin.updateShader_fbuf.__expand(reg27);
          }
          h3d.scene.$Skin.updateShader_fbuf.bytes[reg27 << 2] = this.currentPalette.array[0]._23;
          reg27++;
          if (h3d.scene.$Skin.updateShader_fbuf.length <= reg27) {
            // __expand@230
            h3d.scene.$Skin.updateShader_fbuf.__expand(reg27);
          }
          h3d.scene.$Skin.updateShader_fbuf.bytes[reg27 << 2] = this.currentPalette.array[0]._33;
          reg27++;
          if (h3d.scene.$Skin.updateShader_fbuf.length <= reg27) {
            // __expand@230
            h3d.scene.$Skin.updateShader_fbuf.__expand(reg27);
          }
          h3d.scene.$Skin.updateShader_fbuf.bytes[reg27 << 2] = this.currentPalette.array[0]._43;
        }
        // uploadFloats@2692
        uploadFloats(this.jointsBuffer, h3d.scene.$Skin.updateShader_fbuf, 0, this.currentPalette.length, null);
      }
    }
    if (this.splitPalette == null) {
      this.skinShader.bonesMatrixes__ = this.jointsBuffer;
      if (hasVelocity) {
        if (this.buffersDirty) {
        }
        this.skinShader.prevBonesMatrixes__ = this.jointsBuffer;
      }
    }
    this.skinShader.constModified = true;
    this.skinShader.calcPrevPos__ = hasVelocity;
    this.buffersDirty = false;
  }

  function makeJointsData() {
    while (this.skinData.allJoints.length > 0) {
      if (this.skinData.allJoints.length <= 0) {
        var j = null;
      }
      j = this.skinData.allJoints.array[0];
      0++;
      if (this.jointsData.length <= j.index) {
        // __expand@84
        this.jointsData.__expand(j.index);
      }
      this.jointsData.array[j.index] = j.name();
    }
  }

  function sync(_: h3d.scene.RenderContext) {
    if (!ctx.visibleFlag) {
      if (this.flags && 64 == 0) {
        return;
      }
    }
    this.syncJoints();
  }

  function syncJoints() {
    if (!this.jointsUpdated) {
      if (0 <= this.forceJointsUpdateOnFrame) {
      }
      if (hxd.$Timer.frameCount <= this.forceJointsUpdateOnFrame) {
        return;
      }
    }
    var syncDyn = false;
    this.accumulator = this.accumulator + hxd.$Timer.dt;
    syncDyn = true;
    this.accumulator = this.accumulator - h3d.scene.$Skin.FIXED_DT;
    while (this.skinData.allJoints.length > 0) {
      if (this.skinData.allJoints.length <= 0) {
        var j = null;
      }
      j = this.skinData.allJoints.array[0];
      0++;
      if (this.jointsData.length <= j.index) {
      }
      this.jointsData.array[j.index].currentRelPos(this, j, syncDyn);
    }
    this.jointsUpdated = false;
    this.buffersDirty = true;
    this.jointsFrame = hxd.$Timer.frameCount;
    this.prevEnableRetargeting = this.enableRetargeting;
  }

  function emit(_: h3d.scene.RenderContext) {
    // calcScreenRatio@4399
    this.calcScreenRatio(ctx);
    this.syncJoints();
    // updateShader@4434
    this.updateShader();
    if (this.splitPalette == null) {
      // emit@4416
      this.emit(ctx);
    } else {
      while (this.splitPalette.length > 0) {
        var i = 0;
        i++;
        if (this.skinData.splitJoints.length <= i) {
        }
        if (this.materials.length <= this.skinData.splitJoints.array[i].material) {
          var m = null;
        }
        m = this.materials.array[this.skinData.splitJoints.array[i].material];
        if (m != null) {
          while (m.passes != null) {
            if (!m.passes.culled) {
              // emitPass@4033
              ctx.emitPass(m.passes, this).index = i;
            }
          }
        }
      }
    }
    if (this.showJoints) {
      var topParent = this;
      while (topParent.parent != null) {
        topParent = topParent.parent;
      }
      if (this.jointsGraphics == null) {
        this.jointsGraphics = new h3d.scene.Graphics@2284(topParent);
        // depth@3468
        this.jointsGraphics.material.passes.depth(false, [unknown enum variant], null);
        // setPassName@3465
        this.jointsGraphics.material.passes.setPassName("alpha");
      }
      // set_follow@3927
      var g = this.jointsGraphics;
      // clear@4446
      g.clear();
      while (this.skinData.allJoints.length > 0) {
        if (this.skinData.allJoints.length <= 0) {
          var j = null;
        }
        j = this.skinData.allJoints.array[0];
        0++;
        if (this.jointsData.length <= j.index) {
        }
        m = this.jointsData.array[j.index].currentAbsPos;
        if (j.parent == null) {
          var mp = this.absPos;
        }
        if (this.jointsData.length <= j.parent.index) {
        }
        mp = this.jointsData.array[j.parent.index].currentAbsPos;
        if (j.parent == null) {
        }
        // lineStyle@4447
        g.lineStyle(1, -256, null);
        // moveTo@4451
        g.moveTo(mp._41, mp._42, mp._43);
        // lineTo@4453
        g.lineTo(m._41, m._42, m._43);
      }
    } else {
      if (this.jointsGraphics != null) {
        if (this.jointsGraphics != null) {
          if (this.jointsGraphics.parent != null) {
            // removeChild@3915
            this.jointsGraphics.parent.removeChild(this.jointsGraphics);
          }
        }
        this.jointsGraphics = null;
      }
    }
  }

  function draw(_: h3d.scene.RenderContext) {
    if (this.splitPalette == null) {
      // draw@4419
      this.draw(ctx);
    } else {
      var i = ctx.drawPass.index;
      if (this.splitBuffers.length <= i) {
      }
      this.skinShader.bonesMatrixes__ = this.splitBuffers.array[i];
      if (this.skinShader.calcPrevPos__) {
        if (this.prevSplitBuffers.length <= i) {
        }
        this.skinShader.prevBonesMatrixes__ = this.prevSplitBuffers.array[i];
      }
      // getLodIndex@4406
      this.primitive.<field7>(i, this.getLodIndex());
      // uploadParams@4043
      ctx.uploadParams();
      this.primitive.<field10>(ctx.engine);
    }
  }
}

class h3d.scene.$SubSkin extends hl.Class {

  dynamic function __constructor__(subSkin: h3d.scene.Skin, parent: h3d.scene.Skin, _: h3d.scene.Object) {
    this.selfPlayAnim = false;
    this.bindMap = null;
    this.baseSkin = baseSkin;
    // __constructor__@4894
    __constructor__(this, null, subSkin.materials, parent);
    this.skinShader = subSkin.skinShader;
    // setSkinData@25348
    this.setSkinData(subSkin.skinData, false);
  }
}

class h3d.scene.$Joint extends hl.Class {

  dynamic function __constructor__(j: h3d.scene.Skin, _: h3d.anim.Joint) {
    // __constructor__@3962
    __constructor__(this, null);
    this.name = j.name;
    this.skin = skin;
    this.parent = skin;
    this.index = j.index;
  }
}

class h3d.scene.$DynamicJointData extends hl.Class {
  var newWorldPos: h3d.VectorImpl;
  var expectedPos: h3d.VectorImpl;
  var tmpVec: h3d.VectorImpl;
  var tmpVec2: h3d.VectorImpl;
  var tmpQ: h3d.Quat;
  var tmpQ2: h3d.Quat;

  dynamic function __constructor__() {
    this.f = -1;
    // __constructor__@4539
    __constructor__(this);
    this.speed = new h3d.VectorImpl@664(0, 0, 0);
  }
}

class h3d.scene.SubSkin extends h3d.scene.Skin {
  var baseSkin: h3d.scene.Skin;
  var bindMap: hl.types.ArrayBytes_Int;
  var selfPlayAnim: Bool;

  static function __constructor__(baseSkin: h3d.scene.SubSkin, subSkin: h3d.scene.Skin, parent: h3d.scene.Skin, _: h3d.scene.Object) {
    this.selfPlayAnim = false;
    this.bindMap = null;
    this.baseSkin = baseSkin;
    // __constructor__@4894
    __constructor__(this, null, subSkin.materials, parent);
    this.skinShader = subSkin.skinShader;
    // setSkinData@25348
    this.setSkinData(subSkin.skinData, false);
  }

  function initBinds() {
    // alloc_bytes@14396
    // allocI32@53
    this.bindMap = allocI32(alloc_bytes(0), 0);
    while (this.skinData.allJoints.length > 0) {
      if (this.skinData.allJoints.length <= 0) {
        var b = null;
      }
      b = this.skinData.allJoints.array[0];
      0++;
      // get@532
      var b2 = this.baseSkin.skinData.namedJoints.get(b.name);
      if (b2 != null) {
        // bindJoint@25351
        this.bindJoint(b2, b);
      }
    }
  }

  function setSkinData(shaderInit: h3d.anim.Skin, _: other) {
    shaderInit = if (shaderInit == null) {
      true;
    } else {
      shaderInit;
    };
    // setSkinData@4432
    this.setSkinData(s, shaderInit);
    // initBinds@25347
    this.initBinds();
  }

  function packIndices(to: Int, _: Int): Int {
    return from << 16 || to;
  }

  function unpackIndices(_: Int): other {
    return {from: i >> 16, to: i && 65535};
  }

  function bindJoint(to: h3d.anim.Joint, _: h3d.anim.Joint) {
    // contains@73
    if (!this.baseSkin.skinData.allJoints.contains(from)) {
      // thrown@23
      throw thrown("assert")
    }
    // contains@73
    if (!this.skinData.allJoints.contains(to)) {
      // thrown@23
      throw thrown("assert")
    }
    // push@302
  }

  function getBound(_: h3d.anim.Joint): h3d.anim.Joint {
    while (this.bindMap.length > 0) {
      if (this.bindMap.length <= 0) {
        var b = 0;
      }
      b = this.bindMap.bytes[0 << 2];
      0++;
      var bind.to = b && 65535;
      var bind.from = b >> 16;
      if (toJoint.index == bind.to) {
        // getSkinData@4429
        if (this.baseSkin.getSkinData().allJoints.length <= bind.from) {
        }
        return this.baseSkin.getSkinData().allJoints.array[bind.from];
      }
    }
    return null;
  }

  function playAnimation(_: h3d.anim.Animation): h3d.anim.Animation {
    this.selfPlayAnim = true;
    // playAnimation@3890
    var inst = this.playAnimation(a);
    this.selfPlayAnim = false;
    return inst;
  }

  function getObjectByName(_: <none>): h3d.scene.Object {
    if (!this.selfPlayAnim) {
      return null;
    }
    // getObjectByName@4425
    return this.getObjectByName(name);
  }

  function syncJoints() {
    this.baseSkin.inheritLod();
    if (this.baseSkin.jointsFrame != hxd.$Timer.frameCount) {
      return;
    }
    this.jointsUpdated = true;
    if (this.bindMap != null) {
      while (this.bindMap.length > 0) {
        if (this.bindMap.length <= 0) {
          var b = 0;
        }
        b = this.bindMap.bytes[0 << 2];
        0++;
        var bind.to = b && 65535;
        var bind.from = b >> 16;
        if (this.jointsData.length <= bind.to) {
          var toJoint = null;
        }
        toJoint = this.jointsData.array[bind.to];
        if (this.baseSkin.jointsData.length <= bind.from) {
          var fromJoint = null;
        }
        fromJoint = this.baseSkin.jointsData.array[bind.from];
        if (toJoint != null) {
          if (fromJoint != null) {
            toJoint.currentRelPos = fromJoint.currentRelPos;
          }
        }
      }
    }
    // syncJoints@4437
    this.syncJoints();
  }
}

class h3d.scene.Joint extends h3d.scene.Object {
  var skin: h3d.scene.Skin;
  var index: Int;

  static function __constructor__(skin: h3d.scene.Joint, j: h3d.scene.Skin, _: h3d.anim.Joint) {
    // __constructor__@3962
    __constructor__(this, null);
    this.name = j.name;
    this.skin = skin;
    this.parent = skin;
    this.index = j.index;
  }

  function getObjectByName(_: <none>): h3d.scene.Object {
    // getSkinData@4429
    var sk = this.skin.getSkinData();
    // get@532
    var j = sk.namedJoints.get(name);
    if (j == null) {
      return null;
    }
    var cur = if (sk.allJoints.length <= this.index) {
      null;
    } else {
      sk.allJoints.array[this.index];
    };
    if (cur.index != this.index) {
      // thrown@23
      throw thrown("assert")
    }
    var jp = j.parent;
    while (jp != null) {
      if (jp == cur) {
        var jo = new h3d.scene.Joint@22243(this.skin, j);
        jo.parent = this;
        return jo;
      }
      jp = jp.parent;
    }
    return null;
  }

  function syncPos() {
    // getAbsPos@3919
    this.skin.inheritLod();
    if (this.skin.jointsData.length <= this.index) {
    }
    // load@4183
    this.absPos.load(this.skin.jointsData.array[this.index].currentAbsPos);
  }
}

class h3d.scene.JointData {
  var currentRelPos: h3d.MatrixImpl;
  var currentAbsPos: h3d.MatrixImpl;
  var additivePose: h3d.MatrixImpl;
  var targetMat: h3d.MatrixImpl;
  var originMat: h3d.MatrixImpl;

  static function __constructor__(_: h3d.scene.JointData) {
    this.originMat = null;
    this.targetMat = null;
    this.currentAbsPos = I();
  }

  function sync(j: h3d.scene.Skin, syncDyn: h3d.anim.Joint, _: Bool) {
    if (j.follow != null) {
      return;
    }
    var m = this.currentAbsPos;
    var r = this.currentRelPos;
    var bid = j.bindIndex;
    if (r == null) {
      r = j.defMat;
    } else {
      if (j.retargetAnim) {
        if (skin.enableRetargeting) {
          // load@4183
          h3d.scene.$Skin.TMP_MAT.load(r);
          r = h3d.scene.$Skin.TMP_MAT;
          r._41 = j.defMat._41;
          r._42 = j.defMat._42;
          r._43 = j.defMat._43;
        }
      }
    }
    if (j.parent == null) {
      m._11 = r._11 * skin.absPos._11 + r._12 * skin.absPos._21 + r._13 * skin.absPos._31;
      m._12 = r._11 * skin.absPos._12 + r._12 * skin.absPos._22 + r._13 * skin.absPos._32;
      m._13 = r._11 * skin.absPos._13 + r._12 * skin.absPos._23 + r._13 * skin.absPos._33;
      m._14 = 0;
      m._21 = r._21 * skin.absPos._11 + r._22 * skin.absPos._21 + r._23 * skin.absPos._31;
      m._22 = r._21 * skin.absPos._12 + r._22 * skin.absPos._22 + r._23 * skin.absPos._32;
      m._23 = r._21 * skin.absPos._13 + r._22 * skin.absPos._23 + r._23 * skin.absPos._33;
      m._24 = 0;
      m._31 = r._31 * skin.absPos._11 + r._32 * skin.absPos._21 + r._33 * skin.absPos._31;
      m._32 = r._31 * skin.absPos._12 + r._32 * skin.absPos._22 + r._33 * skin.absPos._32;
      m._33 = r._31 * skin.absPos._13 + r._32 * skin.absPos._23 + r._33 * skin.absPos._33;
      m._34 = 0;
      m._41 = r._41 * skin.absPos._11 + r._42 * skin.absPos._21 + r._43 * skin.absPos._31 + skin.absPos._41;
      m._42 = r._41 * skin.absPos._12 + r._42 * skin.absPos._22 + r._43 * skin.absPos._32 + skin.absPos._42;
      m._43 = r._41 * skin.absPos._13 + r._42 * skin.absPos._23 + r._43 * skin.absPos._33 + skin.absPos._43;
      m._44 = 1;
    } else {
      if (skin.jointsData.length <= j.parent.index) {
      }
      m._11 = r._11 * skin.jointsData.array[j.parent.index].currentAbsPos._11 + r._12 * skin.jointsData.array[j.parent.index].currentAbsPos._21 + r._13 * skin.jointsData.array[j.parent.index].currentAbsPos._31;
      m._12 = r._11 * skin.jointsData.array[j.parent.index].currentAbsPos._12 + r._12 * skin.jointsData.array[j.parent.index].currentAbsPos._22 + r._13 * skin.jointsData.array[j.parent.index].currentAbsPos._32;
      m._13 = r._11 * skin.jointsData.array[j.parent.index].currentAbsPos._13 + r._12 * skin.jointsData.array[j.parent.index].currentAbsPos._23 + r._13 * skin.jointsData.array[j.parent.index].currentAbsPos._33;
      m._14 = 0;
      m._21 = r._21 * skin.jointsData.array[j.parent.index].currentAbsPos._11 + r._22 * skin.jointsData.array[j.parent.index].currentAbsPos._21 + r._23 * skin.jointsData.array[j.parent.index].currentAbsPos._31;
      m._22 = r._21 * skin.jointsData.array[j.parent.index].currentAbsPos._12 + r._22 * skin.jointsData.array[j.parent.index].currentAbsPos._22 + r._23 * skin.jointsData.array[j.parent.index].currentAbsPos._32;
      m._23 = r._21 * skin.jointsData.array[j.parent.index].currentAbsPos._13 + r._22 * skin.jointsData.array[j.parent.index].currentAbsPos._23 + r._23 * skin.jointsData.array[j.parent.index].currentAbsPos._33;
      m._24 = 0;
      m._31 = r._31 * skin.jointsData.array[j.parent.index].currentAbsPos._11 + r._32 * skin.jointsData.array[j.parent.index].currentAbsPos._21 + r._33 * skin.jointsData.array[j.parent.index].currentAbsPos._31;
      m._32 = r._31 * skin.jointsData.array[j.parent.index].currentAbsPos._12 + r._32 * skin.jointsData.array[j.parent.index].currentAbsPos._22 + r._33 * skin.jointsData.array[j.parent.index].currentAbsPos._32;
      m._33 = r._31 * skin.jointsData.array[j.parent.index].currentAbsPos._13 + r._32 * skin.jointsData.array[j.parent.index].currentAbsPos._23 + r._33 * skin.jointsData.array[j.parent.index].currentAbsPos._33;
      m._34 = 0;
      m._41 = r._41 * skin.jointsData.array[j.parent.index].currentAbsPos._11 + r._42 * skin.jointsData.array[j.parent.index].currentAbsPos._21 + r._43 * skin.jointsData.array[j.parent.index].currentAbsPos._31 + skin.jointsData.array[j.parent.index].currentAbsPos._41;
      m._42 = r._41 * skin.jointsData.array[j.parent.index].currentAbsPos._12 + r._42 * skin.jointsData.array[j.parent.index].currentAbsPos._22 + r._43 * skin.jointsData.array[j.parent.index].currentAbsPos._32 + skin.jointsData.array[j.parent.index].currentAbsPos._42;
      m._43 = r._41 * skin.jointsData.array[j.parent.index].currentAbsPos._13 + r._42 * skin.jointsData.array[j.parent.index].currentAbsPos._23 + r._43 * skin.jointsData.array[j.parent.index].currentAbsPos._33 + skin.jointsData.array[j.parent.index].currentAbsPos._43;
      m._44 = 1;
    }
    if (this.additivePose != null) {
      m._11 = this.additivePose._11 * m._11 + this.additivePose._12 * m._21 + this.additivePose._13 * m._31;
      m._12 = this.additivePose._11 * m._12 + this.additivePose._12 * m._22 + this.additivePose._13 * m._32;
      m._13 = this.additivePose._11 * m._13 + this.additivePose._12 * m._23 + this.additivePose._13 * m._33;
      m._14 = 0;
      m._21 = this.additivePose._21 * m._11 + this.additivePose._22 * m._21 + this.additivePose._23 * m._31;
      m._22 = this.additivePose._21 * m._12 + this.additivePose._22 * m._22 + this.additivePose._23 * m._32;
      m._23 = this.additivePose._21 * m._13 + this.additivePose._22 * m._23 + this.additivePose._23 * m._33;
      m._24 = 0;
      m._31 = this.additivePose._31 * m._11 + this.additivePose._32 * m._21 + this.additivePose._33 * m._31;
      m._32 = this.additivePose._31 * m._12 + this.additivePose._32 * m._22 + this.additivePose._33 * m._32;
      m._33 = this.additivePose._31 * m._13 + this.additivePose._32 * m._23 + this.additivePose._33 * m._33;
      m._34 = 0;
      m._41 = this.additivePose._41 * m._11 + this.additivePose._42 * m._21 + this.additivePose._43 * m._31 + m._41;
      m._42 = this.additivePose._41 * m._12 + this.additivePose._42 * m._22 + this.additivePose._43 * m._32 + m._42;
      m._43 = this.additivePose._41 * m._13 + this.additivePose._42 * m._23 + this.additivePose._43 * m._33 + m._43;
      m._44 = 1;
    }
    if (0 <= bid) {
      if (skin.currentPalette.length <= bid) {
      }
      skin.currentPalette.array[bid]._11 = j.transPos._11 * m._11 + j.transPos._12 * m._21 + j.transPos._13 * m._31;
      skin.currentPalette.array[bid]._12 = j.transPos._11 * m._12 + j.transPos._12 * m._22 + j.transPos._13 * m._32;
      skin.currentPalette.array[bid]._13 = j.transPos._11 * m._13 + j.transPos._12 * m._23 + j.transPos._13 * m._33;
      skin.currentPalette.array[bid]._14 = 0;
      skin.currentPalette.array[bid]._21 = j.transPos._21 * m._11 + j.transPos._22 * m._21 + j.transPos._23 * m._31;
      skin.currentPalette.array[bid]._22 = j.transPos._21 * m._12 + j.transPos._22 * m._22 + j.transPos._23 * m._32;
      skin.currentPalette.array[bid]._23 = j.transPos._21 * m._13 + j.transPos._22 * m._23 + j.transPos._23 * m._33;
      skin.currentPalette.array[bid]._24 = 0;
      skin.currentPalette.array[bid]._31 = j.transPos._31 * m._11 + j.transPos._32 * m._21 + j.transPos._33 * m._31;
      skin.currentPalette.array[bid]._32 = j.transPos._31 * m._12 + j.transPos._32 * m._22 + j.transPos._33 * m._32;
      skin.currentPalette.array[bid]._33 = j.transPos._31 * m._13 + j.transPos._32 * m._23 + j.transPos._33 * m._33;
      skin.currentPalette.array[bid]._34 = 0;
      skin.currentPalette.array[bid]._41 = j.transPos._41 * m._11 + j.transPos._42 * m._21 + j.transPos._43 * m._31 + m._41;
      skin.currentPalette.array[bid]._42 = j.transPos._41 * m._12 + j.transPos._42 * m._22 + j.transPos._43 * m._32 + m._42;
      skin.currentPalette.array[bid]._43 = j.transPos._41 * m._13 + j.transPos._42 * m._23 + j.transPos._43 * m._33 + m._43;
      skin.currentPalette.array[bid]._44 = 1;
    }
    if (this.targetMat == null) {
      // clone@4182
      this.targetMat = m.clone();
    }
    if (this.originMat == null) {
      // clone@4182
      this.originMat = m.clone();
    }
    // isOfType@387
    if (!isOfType(this, h3d.scene.$DynamicJointData)) {
      // load@4183
      this.targetMat.load(m);
      // load@4183
      this.originMat.load(m);
    }
  }
}

class h3d.scene.DynamicJointData extends h3d.scene.JointData {
  var absPos: h3d.MatrixImpl;
  var relPos: h3d.MatrixImpl;
  var speed: h3d.VectorImpl;
  var f: Int;
  var initialState: h3d.scene.DynamicJointData;
  static var newWorldPos: h3d.VectorImpl;
  static var expectedPos: h3d.VectorImpl;
  static var tmpVec: h3d.VectorImpl;
  static var tmpVec2: h3d.VectorImpl;
  static var tmpQ: h3d.Quat;
  static var tmpQ2: h3d.Quat;

  static function __constructor__(_: h3d.scene.DynamicJointData) {
    this.f = -1;
    // __constructor__@4539
    __constructor__(this);
    this.speed = new h3d.VectorImpl@664(0, 0, 0);
  }

  function load(_: h3d.scene.DynamicJointData) {
    if (data.currentRelPos != null) {
      if (this.currentRelPos == null) {
        this.currentRelPos = new h3d.MatrixImpl@649();
      }
      // load@4183
      this.currentRelPos.load(data.currentRelPos);
    }
    if (data.currentAbsPos != null) {
      if (this.currentAbsPos == null) {
        this.currentAbsPos = new h3d.MatrixImpl@649();
      }
      // load@4183
      this.currentAbsPos.load(data.currentAbsPos);
    }
    if (data.additivePose != null) {
      if (this.additivePose == null) {
        this.additivePose = new h3d.MatrixImpl@649();
      }
      // load@4183
      this.additivePose.load(data.additivePose);
    }
    if (data.absPos != null) {
      if (this.absPos == null) {
        this.absPos = new h3d.MatrixImpl@649();
      }
      // load@4183
      this.absPos.load(data.absPos);
    }
    this.speed.x = data.speed.x;
    this.speed.y = data.speed.y;
    this.speed.z = data.speed.z;
  }

  function sync(j: h3d.scene.Skin, syncDyn: h3d.anim.Joint, _: Bool) {
    // sync@4538
    this.sync(skin, j, syncDyn);
    if (this.f != hxd.$Timer.frameCount) {
      this.f = hxd.$Timer.frameCount;
      if (this.initialState == null) {
        this.initialState = new h3d.scene.DynamicJointData@22322();
      }
      // load@29695
      this.initialState.load(this);
    } else {
      // load@29695
      this.load(this.initialState);
    }
    if (skin.jointsData.length <= j.index) {
    }
    // check@14
    var jData = if (h3d.scene.$DynamicJointData.check(skin.jointsData.array[j.index])) {
      skin.jointsData.array[j.index];
    } else {
      null;
    };
    if (skin.jointsData.length <= j.parent.index) {
    }
    // check@14
    var jParentData = if (h3d.scene.$JointData.check(skin.jointsData.array[j.parent.index])) {
      skin.jointsData.array[j.parent.index];
    } else {
      null;
    };
    if (syncDyn) {
      // load@4183
      jData.originMat.load(jData.targetMat);
      // computeDyn@29697
      this.computeDyn(skin, j);
      // computeRotationDyn@29698
      this.computeRotationDyn(skin, j.parent);
    }
    if (jData.originMat != null) {
    }
    if (jData.targetMat == null) {
      return;
    }
    var alpha = 0;
    alpha = 1;
    alpha = skin.accumulator / h3d.scene.$Skin.FIXED_DT;
    // lerpMatrixTerms@29699
    if (0 <= j.bindIndex) {
      if (skin.currentPalette.length <= j.bindIndex) {
      }
      skin.currentPalette.array[j.bindIndex]._11 = j.transPos._11 * h3d.scene.$Skin.TMP_MAT._11 + j.transPos._12 * h3d.scene.$Skin.TMP_MAT._21 + j.transPos._13 * h3d.scene.$Skin.TMP_MAT._31;
      skin.currentPalette.array[j.bindIndex]._12 = j.transPos._11 * h3d.scene.$Skin.TMP_MAT._12 + j.transPos._12 * h3d.scene.$Skin.TMP_MAT._22 + j.transPos._13 * h3d.scene.$Skin.TMP_MAT._32;
      skin.currentPalette.array[j.bindIndex]._13 = j.transPos._11 * h3d.scene.$Skin.TMP_MAT._13 + j.transPos._12 * h3d.scene.$Skin.TMP_MAT._23 + j.transPos._13 * h3d.scene.$Skin.TMP_MAT._33;
      skin.currentPalette.array[j.bindIndex]._14 = 0;
      skin.currentPalette.array[j.bindIndex]._21 = j.transPos._21 * h3d.scene.$Skin.TMP_MAT._11 + j.transPos._22 * h3d.scene.$Skin.TMP_MAT._21 + j.transPos._23 * h3d.scene.$Skin.TMP_MAT._31;
      skin.currentPalette.array[j.bindIndex]._22 = j.transPos._21 * h3d.scene.$Skin.TMP_MAT._12 + j.transPos._22 * h3d.scene.$Skin.TMP_MAT._22 + j.transPos._23 * h3d.scene.$Skin.TMP_MAT._32;
      skin.currentPalette.array[j.bindIndex]._23 = j.transPos._21 * h3d.scene.$Skin.TMP_MAT._13 + j.transPos._22 * h3d.scene.$Skin.TMP_MAT._23 + j.transPos._23 * h3d.scene.$Skin.TMP_MAT._33;
      skin.currentPalette.array[j.bindIndex]._24 = 0;
      skin.currentPalette.array[j.bindIndex]._31 = j.transPos._31 * h3d.scene.$Skin.TMP_MAT._11 + j.transPos._32 * h3d.scene.$Skin.TMP_MAT._21 + j.transPos._33 * h3d.scene.$Skin.TMP_MAT._31;
      skin.currentPalette.array[j.bindIndex]._32 = j.transPos._31 * h3d.scene.$Skin.TMP_MAT._12 + j.transPos._32 * h3d.scene.$Skin.TMP_MAT._22 + j.transPos._33 * h3d.scene.$Skin.TMP_MAT._32;
      skin.currentPalette.array[j.bindIndex]._33 = j.transPos._31 * h3d.scene.$Skin.TMP_MAT._13 + j.transPos._32 * h3d.scene.$Skin.TMP_MAT._23 + j.transPos._33 * h3d.scene.$Skin.TMP_MAT._33;
      skin.currentPalette.array[j.bindIndex]._34 = 0;
      skin.currentPalette.array[j.bindIndex]._41 = j.transPos._41 * h3d.scene.$Skin.TMP_MAT._11 + j.transPos._42 * h3d.scene.$Skin.TMP_MAT._21 + j.transPos._43 * h3d.scene.$Skin.TMP_MAT._31 + h3d.scene.$Skin.TMP_MAT._41;
      skin.currentPalette.array[j.bindIndex]._42 = j.transPos._41 * h3d.scene.$Skin.TMP_MAT._12 + j.transPos._42 * h3d.scene.$Skin.TMP_MAT._22 + j.transPos._43 * h3d.scene.$Skin.TMP_MAT._32 + h3d.scene.$Skin.TMP_MAT._42;
      skin.currentPalette.array[j.bindIndex]._43 = j.transPos._41 * h3d.scene.$Skin.TMP_MAT._13 + j.transPos._42 * h3d.scene.$Skin.TMP_MAT._23 + j.transPos._43 * h3d.scene.$Skin.TMP_MAT._33 + h3d.scene.$Skin.TMP_MAT._43;
      skin.currentPalette.array[j.bindIndex]._44 = 1;
    }
    if (jParentData.originMat != null) {
      if (jParentData.targetMat != null) {
        if (0 <= j.parent.bindIndex) {
          // lerpMatrixTerms@29699
          if (skin.currentPalette.length <= j.parent.bindIndex) {
          }
          skin.currentPalette.array[j.parent.bindIndex]._11 = j.parent.transPos._11 * h3d.scene.$Skin.TMP_MAT._11 + j.parent.transPos._12 * h3d.scene.$Skin.TMP_MAT._21 + j.parent.transPos._13 * h3d.scene.$Skin.TMP_MAT._31;
          skin.currentPalette.array[j.parent.bindIndex]._12 = j.parent.transPos._11 * h3d.scene.$Skin.TMP_MAT._12 + j.parent.transPos._12 * h3d.scene.$Skin.TMP_MAT._22 + j.parent.transPos._13 * h3d.scene.$Skin.TMP_MAT._32;
          skin.currentPalette.array[j.parent.bindIndex]._13 = j.parent.transPos._11 * h3d.scene.$Skin.TMP_MAT._13 + j.parent.transPos._12 * h3d.scene.$Skin.TMP_MAT._23 + j.parent.transPos._13 * h3d.scene.$Skin.TMP_MAT._33;
          skin.currentPalette.array[j.parent.bindIndex]._14 = 0;
          skin.currentPalette.array[j.parent.bindIndex]._21 = j.parent.transPos._21 * h3d.scene.$Skin.TMP_MAT._11 + j.parent.transPos._22 * h3d.scene.$Skin.TMP_MAT._21 + j.parent.transPos._23 * h3d.scene.$Skin.TMP_MAT._31;
          skin.currentPalette.array[j.parent.bindIndex]._22 = j.parent.transPos._21 * h3d.scene.$Skin.TMP_MAT._12 + j.parent.transPos._22 * h3d.scene.$Skin.TMP_MAT._22 + j.parent.transPos._23 * h3d.scene.$Skin.TMP_MAT._32;
          skin.currentPalette.array[j.parent.bindIndex]._23 = j.parent.transPos._21 * h3d.scene.$Skin.TMP_MAT._13 + j.parent.transPos._22 * h3d.scene.$Skin.TMP_MAT._23 + j.parent.transPos._23 * h3d.scene.$Skin.TMP_MAT._33;
          skin.currentPalette.array[j.parent.bindIndex]._24 = 0;
          skin.currentPalette.array[j.parent.bindIndex]._31 = j.parent.transPos._31 * h3d.scene.$Skin.TMP_MAT._11 + j.parent.transPos._32 * h3d.scene.$Skin.TMP_MAT._21 + j.parent.transPos._33 * h3d.scene.$Skin.TMP_MAT._31;
          skin.currentPalette.array[j.parent.bindIndex]._32 = j.parent.transPos._31 * h3d.scene.$Skin.TMP_MAT._12 + j.parent.transPos._32 * h3d.scene.$Skin.TMP_MAT._22 + j.parent.transPos._33 * h3d.scene.$Skin.TMP_MAT._32;
          skin.currentPalette.array[j.parent.bindIndex]._33 = j.parent.transPos._31 * h3d.scene.$Skin.TMP_MAT._13 + j.parent.transPos._32 * h3d.scene.$Skin.TMP_MAT._23 + j.parent.transPos._33 * h3d.scene.$Skin.TMP_MAT._33;
          skin.currentPalette.array[j.parent.bindIndex]._34 = 0;
          skin.currentPalette.array[j.parent.bindIndex]._41 = j.parent.transPos._41 * h3d.scene.$Skin.TMP_MAT._11 + j.parent.transPos._42 * h3d.scene.$Skin.TMP_MAT._21 + j.parent.transPos._43 * h3d.scene.$Skin.TMP_MAT._31 + h3d.scene.$Skin.TMP_MAT._41;
          skin.currentPalette.array[j.parent.bindIndex]._42 = j.parent.transPos._41 * h3d.scene.$Skin.TMP_MAT._12 + j.parent.transPos._42 * h3d.scene.$Skin.TMP_MAT._22 + j.parent.transPos._43 * h3d.scene.$Skin.TMP_MAT._32 + h3d.scene.$Skin.TMP_MAT._42;
          skin.currentPalette.array[j.parent.bindIndex]._43 = j.parent.transPos._41 * h3d.scene.$Skin.TMP_MAT._13 + j.parent.transPos._42 * h3d.scene.$Skin.TMP_MAT._23 + j.parent.transPos._43 * h3d.scene.$Skin.TMP_MAT._33 + h3d.scene.$Skin.TMP_MAT._43;
          skin.currentPalette.array[j.parent.bindIndex]._44 = 1;
        }
      }
    }
    // math_sqrt@15808
    if (math_sqrt(jData.speed.x * jData.speed.x + jData.speed.y * jData.speed.y + jData.speed.z * jData.speed.z) != 0) {
      skin.forceJointsUpdateOnFrame = hxd.$Timer.frameCount + 1;
    }
  }

  function computeDyn(j: h3d.scene.Skin, _: h3d.anim.Joint) {
    j = j;
    if (skin.jointsData.length <= j.index) {
    }
    // check@14
    var jData = if (h3d.scene.$DynamicJointData.check(skin.jointsData.array[j.index])) {
      skin.jointsData.array[j.index];
    } else {
      null;
    };
    var absPos = if (jData.absPos == null) {
      jData.currentAbsPos;
    } else {
      jData.absPos;
    };
    var relPos = j.defMat;
    h3d.scene.$DynamicJointData.newWorldPos.x = absPos._41;
    h3d.scene.$DynamicJointData.newWorldPos.y = absPos._42;
    h3d.scene.$DynamicJointData.newWorldPos.z = absPos._43;
    h3d.scene.$DynamicJointData.expectedPos.x = absPos._41;
    h3d.scene.$DynamicJointData.expectedPos.y = absPos._42;
    h3d.scene.$DynamicJointData.expectedPos.z = absPos._43;
    var globalForce = j.globalForce;
    this.speed.x = this.speed.x + globalForce.x * 1 - j.resistance;
    this.speed.y = this.speed.y + globalForce.y * 1 - j.resistance;
    this.speed.z = this.speed.z + globalForce.z * 1 - j.resistance;
    jData.speed.x = jData.speed.x * 1 - j.damping;
    jData.speed.y = jData.speed.y * 1 - j.damping;
    jData.speed.z = jData.speed.z * 1 - j.damping;
    h3d.scene.$DynamicJointData.newWorldPos.x = h3d.scene.$DynamicJointData.newWorldPos.x + jData.speed.x * h3d.scene.$Skin.FIXED_DT;
    h3d.scene.$DynamicJointData.newWorldPos.y = h3d.scene.$DynamicJointData.newWorldPos.y + jData.speed.y * h3d.scene.$Skin.FIXED_DT;
    h3d.scene.$DynamicJointData.newWorldPos.z = h3d.scene.$DynamicJointData.newWorldPos.z + jData.speed.z * h3d.scene.$Skin.FIXED_DT;
    jData.speed.x = 0;
    jData.speed.y = 0;
    jData.speed.z = 0;
    if (skin.jointsData.length <= j.parent.index) {
    }
    // multiply@4170
    h3d.scene.$Skin.TMP_MAT.multiply(relPos, skin.jointsData.array[j.parent.index].currentAbsPos);
    h3d.scene.$DynamicJointData.expectedPos.x = h3d.scene.$Skin.TMP_MAT._41;
    h3d.scene.$DynamicJointData.expectedPos.y = h3d.scene.$Skin.TMP_MAT._42;
    h3d.scene.$DynamicJointData.expectedPos.z = h3d.scene.$Skin.TMP_MAT._43;
    h3d.scene.$DynamicJointData.newWorldPos.x = h3d.scene.$DynamicJointData.newWorldPos.x + j.stiffness * h3d.scene.$DynamicJointData.expectedPos.x - h3d.scene.$DynamicJointData.newWorldPos.x;
    h3d.scene.$DynamicJointData.newWorldPos.y = h3d.scene.$DynamicJointData.newWorldPos.y + j.stiffness * h3d.scene.$DynamicJointData.expectedPos.y - h3d.scene.$DynamicJointData.newWorldPos.y;
    h3d.scene.$DynamicJointData.newWorldPos.z = h3d.scene.$DynamicJointData.newWorldPos.z + j.stiffness * h3d.scene.$DynamicJointData.expectedPos.z - h3d.scene.$DynamicJointData.newWorldPos.z;
    if (skin.jointsData.length <= j.parent.index) {
    }
    // math_sqrt@15808
    var dirToParent.x = h3d.scene.$DynamicJointData.newWorldPos.x - skin.jointsData.array[j.parent.index].currentAbsPos._41 * 1 / math_sqrt(0);
    var dirToParent.y = h3d.scene.$DynamicJointData.newWorldPos.y - skin.jointsData.array[j.parent.index].currentAbsPos._42 * 1 / math_sqrt(0);
    var dirToParent.z = h3d.scene.$DynamicJointData.newWorldPos.z - skin.jointsData.array[j.parent.index].currentAbsPos._43 * 1 / math_sqrt(0);
    // math_sqrt@15808
    var lengthToParent = math_sqrt(relPos._41 * relPos._41 + relPos._42 * relPos._42 + relPos._43 * relPos._43);
    if (skin.jointsData.length <= j.parent.index) {
    }
    var scale.x = 0;
    var scale.y = 0;
    var scale.z = 0;
    // math_sqrt@15808
    scale.x = math_sqrt(skin.jointsData.array[j.parent.index].currentAbsPos._11 * skin.jointsData.array[j.parent.index].currentAbsPos._11 + skin.jointsData.array[j.parent.index].currentAbsPos._12 * skin.jointsData.array[j.parent.index].currentAbsPos._12 + skin.jointsData.array[j.parent.index].currentAbsPos._13 * skin.jointsData.array[j.parent.index].currentAbsPos._13);
    // math_sqrt@15808
    scale.y = math_sqrt(skin.jointsData.array[j.parent.index].currentAbsPos._21 * skin.jointsData.array[j.parent.index].currentAbsPos._21 + skin.jointsData.array[j.parent.index].currentAbsPos._22 * skin.jointsData.array[j.parent.index].currentAbsPos._22 + skin.jointsData.array[j.parent.index].currentAbsPos._23 * skin.jointsData.array[j.parent.index].currentAbsPos._23);
    // math_sqrt@15808
    scale.z = math_sqrt(skin.jointsData.array[j.parent.index].currentAbsPos._31 * skin.jointsData.array[j.parent.index].currentAbsPos._31 + skin.jointsData.array[j.parent.index].currentAbsPos._32 * skin.jointsData.array[j.parent.index].currentAbsPos._32 + skin.jointsData.array[j.parent.index].currentAbsPos._33 * skin.jointsData.array[j.parent.index].currentAbsPos._33);
    scale.x = scale.x * -1;
    scale.y = scale.y * -1;
    scale.z = scale.z * -1;
    if (skin.jointsData.length <= j.parent.index) {
    }
    h3d.scene.$DynamicJointData.expectedPos.x = skin.jointsData.array[j.parent.index].currentAbsPos._41 + dirToParent.x * lengthToParent * scale.x;
    h3d.scene.$DynamicJointData.expectedPos.y = skin.jointsData.array[j.parent.index].currentAbsPos._42 + dirToParent.y * lengthToParent * scale.x;
    h3d.scene.$DynamicJointData.expectedPos.z = skin.jointsData.array[j.parent.index].currentAbsPos._43 + dirToParent.z * lengthToParent * scale.x;
    h3d.scene.$DynamicJointData.newWorldPos.x = h3d.scene.$DynamicJointData.expectedPos.x + j.slackness * h3d.scene.$DynamicJointData.newWorldPos.x - h3d.scene.$DynamicJointData.expectedPos.x;
    h3d.scene.$DynamicJointData.newWorldPos.y = h3d.scene.$DynamicJointData.expectedPos.y + j.slackness * h3d.scene.$DynamicJointData.newWorldPos.y - h3d.scene.$DynamicJointData.expectedPos.y;
    h3d.scene.$DynamicJointData.newWorldPos.z = h3d.scene.$DynamicJointData.expectedPos.z + j.slackness * h3d.scene.$DynamicJointData.newWorldPos.z - h3d.scene.$DynamicJointData.expectedPos.z;
    if (skin.jointsData.length <= j.parent.index) {
    }
    // getInverse@4173
    h3d.scene.$DynamicJointData.tmpVec.x = h3d.scene.$DynamicJointData.newWorldPos.x;
    h3d.scene.$DynamicJointData.tmpVec.y = h3d.scene.$DynamicJointData.newWorldPos.y;
    h3d.scene.$DynamicJointData.tmpVec.z = h3d.scene.$DynamicJointData.newWorldPos.z;
    h3d.scene.$DynamicJointData.tmpVec.x = h3d.scene.$DynamicJointData.tmpVec.x * h3d.scene.$Skin.TMP_MAT._11 + h3d.scene.$DynamicJointData.tmpVec.y * h3d.scene.$Skin.TMP_MAT._21 + h3d.scene.$DynamicJointData.tmpVec.z * h3d.scene.$Skin.TMP_MAT._31 + h3d.scene.$Skin.TMP_MAT._41;
    h3d.scene.$DynamicJointData.tmpVec.y = h3d.scene.$DynamicJointData.tmpVec.x * h3d.scene.$Skin.TMP_MAT._12 + h3d.scene.$DynamicJointData.tmpVec.y * h3d.scene.$Skin.TMP_MAT._22 + h3d.scene.$DynamicJointData.tmpVec.z * h3d.scene.$Skin.TMP_MAT._32 + h3d.scene.$Skin.TMP_MAT._42;
    h3d.scene.$DynamicJointData.tmpVec.z = h3d.scene.$DynamicJointData.tmpVec.x * h3d.scene.$Skin.TMP_MAT._13 + h3d.scene.$DynamicJointData.tmpVec.y * h3d.scene.$Skin.TMP_MAT._23 + h3d.scene.$DynamicJointData.tmpVec.z * h3d.scene.$Skin.TMP_MAT._33 + h3d.scene.$Skin.TMP_MAT._43;
    h3d.scene.$DynamicJointData.tmpVec2.x = jData.currentAbsPos._41;
    h3d.scene.$DynamicJointData.tmpVec2.y = jData.currentAbsPos._42;
    h3d.scene.$DynamicJointData.tmpVec2.z = jData.currentAbsPos._43;
    h3d.scene.$DynamicJointData.tmpVec2.x = h3d.scene.$DynamicJointData.tmpVec2.x * h3d.scene.$Skin.TMP_MAT._11 + h3d.scene.$DynamicJointData.tmpVec2.y * h3d.scene.$Skin.TMP_MAT._21 + h3d.scene.$DynamicJointData.tmpVec2.z * h3d.scene.$Skin.TMP_MAT._31 + h3d.scene.$Skin.TMP_MAT._41;
    h3d.scene.$DynamicJointData.tmpVec2.y = h3d.scene.$DynamicJointData.tmpVec2.x * h3d.scene.$Skin.TMP_MAT._12 + h3d.scene.$DynamicJointData.tmpVec2.y * h3d.scene.$Skin.TMP_MAT._22 + h3d.scene.$DynamicJointData.tmpVec2.z * h3d.scene.$Skin.TMP_MAT._32 + h3d.scene.$Skin.TMP_MAT._42;
    h3d.scene.$DynamicJointData.tmpVec2.z = h3d.scene.$DynamicJointData.tmpVec2.x * h3d.scene.$Skin.TMP_MAT._13 + h3d.scene.$DynamicJointData.tmpVec2.y * h3d.scene.$Skin.TMP_MAT._23 + h3d.scene.$DynamicJointData.tmpVec2.z * h3d.scene.$Skin.TMP_MAT._33 + h3d.scene.$Skin.TMP_MAT._43;
    h3d.scene.$DynamicJointData.tmpVec.x = h3d.scene.$DynamicJointData.tmpVec2.x;
    h3d.scene.$DynamicJointData.tmpVec.y = h3d.scene.$DynamicJointData.tmpVec2.y;
    h3d.scene.$DynamicJointData.tmpVec.z = h3d.scene.$DynamicJointData.tmpVec2.z;
    if (skin.jointsData.length <= j.parent.index) {
    }
    h3d.scene.$DynamicJointData.tmpVec.x = h3d.scene.$DynamicJointData.tmpVec.x * skin.jointsData.array[j.parent.index].currentAbsPos._11 + h3d.scene.$DynamicJointData.tmpVec.y * skin.jointsData.array[j.parent.index].currentAbsPos._21 + h3d.scene.$DynamicJointData.tmpVec.z * skin.jointsData.array[j.parent.index].currentAbsPos._31 + skin.jointsData.array[j.parent.index].currentAbsPos._41;
    h3d.scene.$DynamicJointData.tmpVec.y = h3d.scene.$DynamicJointData.tmpVec.x * skin.jointsData.array[j.parent.index].currentAbsPos._12 + h3d.scene.$DynamicJointData.tmpVec.y * skin.jointsData.array[j.parent.index].currentAbsPos._22 + h3d.scene.$DynamicJointData.tmpVec.z * skin.jointsData.array[j.parent.index].currentAbsPos._32 + skin.jointsData.array[j.parent.index].currentAbsPos._42;
    h3d.scene.$DynamicJointData.tmpVec.z = h3d.scene.$DynamicJointData.tmpVec.x * skin.jointsData.array[j.parent.index].currentAbsPos._13 + h3d.scene.$DynamicJointData.tmpVec.y * skin.jointsData.array[j.parent.index].currentAbsPos._23 + h3d.scene.$DynamicJointData.tmpVec.z * skin.jointsData.array[j.parent.index].currentAbsPos._33 + skin.jointsData.array[j.parent.index].currentAbsPos._43;
    h3d.scene.$DynamicJointData.newWorldPos.x = h3d.scene.$DynamicJointData.tmpVec.x;
    h3d.scene.$DynamicJointData.newWorldPos.y = h3d.scene.$DynamicJointData.tmpVec.y;
    h3d.scene.$DynamicJointData.newWorldPos.z = h3d.scene.$DynamicJointData.tmpVec.z;
    jData.speed.x = jData.speed.x + h3d.scene.$DynamicJointData.newWorldPos.x - absPos._41 * 1 / h3d.scene.$Skin.FIXED_DT * 0.5;
    jData.speed.y = jData.speed.y + h3d.scene.$DynamicJointData.newWorldPos.y - absPos._42 * 1 / h3d.scene.$Skin.FIXED_DT * 0.5;
    jData.speed.z = jData.speed.z + h3d.scene.$DynamicJointData.newWorldPos.z - absPos._43 * 1 / h3d.scene.$Skin.FIXED_DT * 0.5;
    jData.currentAbsPos._41 = h3d.scene.$DynamicJointData.newWorldPos.x;
    jData.currentAbsPos._42 = h3d.scene.$DynamicJointData.newWorldPos.y;
    jData.currentAbsPos._43 = h3d.scene.$DynamicJointData.newWorldPos.z;
    if (jData.absPos == null) {
      jData.absPos = new h3d.MatrixImpl@649();
    }
    // load@4183
    jData.absPos.load(jData.currentAbsPos);
    if (jData.relPos == null) {
      jData.relPos = new h3d.MatrixImpl@649();
    }
    if (skin.jointsData.length <= j.parent.index) {
    }
    // getInverse@4173
    // multiply@4170
    jData.relPos.multiply(jData.absPos, h3d.scene.$Skin.TMP_MAT);
    // load@4183
    jData.targetMat.load(jData.currentAbsPos);
  }

  function computeRotationDyn(j: h3d.scene.Skin, _: h3d.anim.Joint) {
    if (j.follow != null) {
      return;
    }
    var jData = if (skin.jointsData.length <= j.index) {
      null;
    } else {
      skin.jointsData.array[j.index];
    };
    if (skin.jointsData.length <= j.index) {
    }
    // check@14
    var jDynData = if (h3d.scene.$DynamicJointData.check(skin.jointsData.array[j.index])) {
      skin.jointsData.array[j.index];
    } else {
      null;
    };
    // check@14
    var dynJoint = if (h3d.anim.$DynamicJoint.check(j)) {
      j;
    } else {
      null;
    };
    if (j.subs.length == 1) {
      if (j.subs.length <= 0) {
      }
      // check@14
      var child = if (h3d.anim.$DynamicJoint.check(j.subs.array[0])) {
        j.subs.array[0];
      } else {
        null;
      };
      if (child == null) {
        return;
      }
      if (skin.jointsData.length <= child.index) {
      }
      // check@14
      var childData = if (h3d.scene.$DynamicJointData.check(skin.jointsData.array[child.index])) {
        skin.jointsData.array[child.index];
      } else {
        null;
      };
    } else {
      // math_sqrt@15808
    }
    h3d.scene.$DynamicJointData.tmpVec.x = child.defMat._41 * 1 / math_sqrt(0);
    h3d.scene.$DynamicJointData.tmpVec.y = child.defMat._42 * 1 / math_sqrt(0);
    h3d.scene.$DynamicJointData.tmpVec.z = child.defMat._43 * 1 / math_sqrt(0);
    // math_sqrt@15808
    h3d.scene.$DynamicJointData.tmpVec2.x = childData.relPos._41 * 1 / math_sqrt(0);
    h3d.scene.$DynamicJointData.tmpVec2.y = childData.relPos._42 * 1 / math_sqrt(0);
    h3d.scene.$DynamicJointData.tmpVec2.z = childData.relPos._43 * 1 / math_sqrt(0);
    // initMoveTo@4345
    h3d.scene.$DynamicJointData.tmpQ.initMoveTo(h3d.scene.$DynamicJointData.tmpVec, h3d.scene.$DynamicJointData.tmpVec2);
    // toMatrix@4363
    // multiply@4170
    jData.currentAbsPos.multiply(h3d.scene.$Skin.TMP_MAT, jData.currentAbsPos);
    // load@4183
    jData.targetMat.load(jData.currentAbsPos);
  }

  function lerpMatrixTerms(b: h3d.MatrixImpl, t: h3d.MatrixImpl, out: Float, _: h3d.MatrixImpl): h3d.MatrixImpl {
    out._11 = a._11 + t * b._11 - a._11;
    out._12 = a._12 + t * b._12 - a._12;
    out._13 = a._13 + t * b._13 - a._13;
    out._14 = a._14 + t * b._14 - a._14;
    out._21 = a._21 + t * b._21 - a._21;
    out._22 = a._22 + t * b._22 - a._22;
    out._23 = a._23 + t * b._23 - a._23;
    out._24 = a._24 + t * b._24 - a._24;
    out._31 = a._31 + t * b._31 - a._31;
    out._32 = a._32 + t * b._32 - a._32;
    out._33 = a._33 + t * b._33 - a._33;
    out._34 = a._34 + t * b._34 - a._34;
    out._41 = a._41 + t * b._41 - a._41;
    out._42 = a._42 + t * b._42 - a._42;
    out._43 = a._43 + t * b._43 - a._43;
    out._44 = a._44 + t * b._44 - a._44;
    return out;
  }
}

