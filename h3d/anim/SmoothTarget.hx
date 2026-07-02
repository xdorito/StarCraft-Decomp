// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.anim.SmoothTarget extends h3d.anim.Animation {
  var target: h3d.anim.Animation;
  var blend: Float;
  var duration: Float;
  var ignoreTranslate: Bool;
  var easing: Float;
  var q1: h3d.Quat;
  var qout: h3d.Quat;
  static var tmpMat: h3d.MatrixImpl;

  static function __constructor__(target: h3d.anim.SmoothTarget, duration: h3d.anim.Animation, _: other) {
    duration = if (duration == null) {
      0.5;
    } else {
      duration;
    };
    this.qout = new h3d.Quat@656(null, null, null, null);
    this.q1 = new h3d.Quat@656(null, null, null, null);
    this.easing = 0;
    this.ignoreTranslate = false;
    this.blend = 0;
    this.target = target;
    this.duration = duration;
    this.frame = target.frame;
    this.frameCount = target.frameCount;
    if (!target.isInstance) {
      throw [missing expr]
    }
    this.isInstance = true;
  }

  function initObjects() {
    // alloc_array@333
    // <none>@334
    this.objects = <none>(alloc_array([missing expr], 0));
    // getObjects@4378
    while (this.target.getObjects().length > 0) {
      if (this.target.getObjects().length <= 0) {
        var o = null;
      }
      o = this.target.getObjects().array[0];
      0++;
      var mat = null;
      var s = new h3d.anim._SmoothTarget.SmoothObject@22349(o.objectName);
      s.targetObject = o.targetObject;
      s.targetSkin = o.targetSkin;
      s.targetJoint = o.targetJoint;
      // push@64
      if (o.targetSkin != null) {
        if (o.targetSkin.jointsData.length <= o.targetJoint) {
        }
        mat = o.targetSkin.jointsData.array[o.targetJoint].currentRelPos;
        if (mat != null) {
          if (o.targetSkin.prevEnableRetargeting) {
            if (o.targetSkin.skinData.allJoints.length <= o.targetJoint) {
              var j = null;
            }
            j = o.targetSkin.skinData.allJoints.array[o.targetJoint];
            if (j != null) {
              if (j.retargetAnim) {
                // load@4183
                h3d.anim.$SmoothTarget.tmpMat.load(mat);
                mat = h3d.anim.$SmoothTarget.tmpMat;
                mat._41 = j.defMat._41;
                mat._42 = j.defMat._42;
                mat._43 = j.defMat._43;
              }
            }
          }
        }
      }
      if (o.targetObject != null) {
        mat = o.targetObject.defaultTransform;
      }
      if (mat == null) {
        continue;
      }
      s.tx = mat._41;
      s.ty = mat._42;
      s.tz = mat._43;
      var sc.x = 0;
      var sc.y = 0;
      var sc.z = 0;
      // math_sqrt@15808
      sc.x = math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13);
      // math_sqrt@15808
      sc.y = math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23);
      // math_sqrt@15808
      sc.z = math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33);
      sc.x = sc.x * -1;
      sc.y = sc.y * -1;
      sc.z = sc.z * -1;
      s.sx = sc.x;
      s.sy = sc.y;
      s.sz = sc.z;
      s.tmpMatrix = new h3d.MatrixImpl@649();
    }
  }

  function update(_: Float): Float {
    // isPlaying@4387
    if (!this.isPlaying()) {
      return 0;
    }
    var rt = this.target.sourceEvents(dt);
    var st = dt - rt;
    if (this.duration == 0) {
    }
    this.blend = this.blend + st * this.speed / this.duration;
    this.frame = this.target.frame;
    this.blend = 1;
    if (this.onAnimEnd != null) {
      this.onAnimEnd();
    }
    return rt;
  }

  function setFrame(_: Float) {
    this.target.frameCount(f);
    this.frame = this.target.frame;
  }

  function getEvents(): hl.types.ArrayObj {
    return this.target.resourcePath();
  }

  function getSmoothObjects(): hl.types.ArrayObj {
    return this.objects;
  }

  function sync(_: other) {
    decompose = if (decompose == null) {
      false;
    } else {
      decompose;
    };
    if (decompose) {
      // thrown@23
      throw thrown("assert")
    }
    // getSmoothObjects@10387
    var objects = this.getSmoothObjects();
    this.target.pause(true);
    // math_pow@620
    // math_pow@620
    var blend = math_pow(this.blend, 1 + this.easing) / math_pow(this.blend, 1 + this.easing) + math_pow(1 - this.blend, this.easing + 1);
    while (objects.length > 0) {
      if (objects.length <= 0) {
        var o = null;
      }
      o = objects.array[0];
      0++;
      if (o.targetSkin != null) {
        if (o.targetSkin.jointsData.length <= o.targetJoint) {
        }
        var m = o.targetSkin.jointsData.array[o.targetJoint].currentRelPos;
      }
      if (o.targetObject != null) {
        m = o.targetObject.defaultTransform;
      }
      m = null;
      if (m == null) {
        continue;
      }
      var mout = o.tmpMatrix;
      if (mout == null) {
        this.q1.x = m._12;
        this.q1.y = m._13;
        this.q1.z = m._21;
        this.q1.w = m._23;
        var sx = m._11;
        var sy = m._22;
        var sz = m._33;
        var tx = m._41;
        var ty = m._42;
        var tz = m._43;
        var m14 = m._14;
        var m24 = m._24;
        var m34 = m._34;
        // toMatrix@4363
        m._11 = m._11 * sx;
        m._12 = m._12 * sx;
        m._13 = m._13 * sx;
        m._21 = m._21 * sy;
        m._22 = m._22 * sy;
        m._23 = m._23 * sy;
        m._31 = m._31 * sz;
        m._32 = m._32 * sz;
        m._33 = m._33 * sz;
        m._14 = m14;
        m._24 = m24;
        m._34 = m34;
        m._41 = tx;
        m._42 = ty;
        m._43 = tz;
      }
      this.q1.x = m._12;
      this.q1.y = m._13;
      this.q1.z = m._21;
      this.q1.w = m._23;
      this.qout.x = o.q.x * 1 - reg13 + this.q1.x * -reg13;
      this.qout.y = o.q.y * 1 - reg13 + this.q1.y * -reg13;
      this.qout.z = o.q.z * 1 - reg13 + this.q1.z * -reg13;
      this.qout.w = o.q.w * 1 - reg13 + this.q1.w * -reg13;
      // normalize@4350
      this.qout.normalize();
      // toMatrix@4363
      sx = o.sx + reg13 * m._11 - o.sx;
      sy = o.sy + reg13 * m._22 - o.sy;
      sz = o.sz + reg13 * m._33 - o.sz;
      mout._11 = mout._11 * sx;
      mout._12 = mout._12 * sx;
      mout._13 = mout._13 * sx;
      mout._21 = mout._21 * sy;
      mout._22 = mout._22 * sy;
      mout._23 = mout._23 * sy;
      mout._31 = mout._31 * sz;
      mout._32 = mout._32 * sz;
      mout._33 = mout._33 * sz;
      if (this.ignoreTranslate) {
        mout._41 = m._41;
        mout._42 = m._42;
        mout._43 = m._43;
      }
      mout._41 = o.tx + reg13 * m._41 - o.tx;
      mout._42 = o.ty + reg13 * m._42 - o.ty;
      mout._43 = o.tz + reg13 * m._43 - o.tz;
      if (o.targetSkin != null) {
        if (o.targetSkin.jointsData.length <= o.targetJoint) {
        }
        o.targetSkin.jointsData.array[o.targetJoint].currentRelPos = mout;
        o.targetSkin.jointsUpdated = true;
      }
      o.targetObject.defaultTransform = mout;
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
  }

  function initAndBind(_: h3d.scene.Object) {
    // initAndBind@4390
    this.initAndBind(obj);
    this.target.events(obj);
    // getSmoothObjects@10387
    var old = this.getSmoothObjects();
    // initObjects@10383
    this.initObjects();
    var index = 0;
    // getSmoothObjects@10387
    while (this.getSmoothObjects().length > 0) {
      if (this.getSmoothObjects().length <= 0) {
        var o = null;
      }
      o = this.getSmoothObjects().array[0];
      0++;
      // set@533
      new haxe.ds.StringMap@137().set(o.objectName, o);
    }
    var objects = new haxe.ds.StringMap@137();
    while (old.length > 0) {
      var i = 0;
      i++;
      if (old.length <= i) {
        o = null;
      }
      o = old.array[i];
      // get@532
      var n = objects.get(o.objectName);
      if (n == null) {
        continue;
      }
      n.tmpMatrix = new h3d.MatrixImpl@649();
    }
  }
}

class h3d.anim.$SmoothTarget extends hl.Class {
  var tmpMat: h3d.MatrixImpl;

  dynamic function __constructor__(duration: h3d.anim.Animation, _: other) {
    duration = if (duration == null) {
      0.5;
    } else {
      duration;
    };
    this.qout = new h3d.Quat@656(null, null, null, null);
    this.q1 = new h3d.Quat@656(null, null, null, null);
    this.easing = 0;
    this.ignoreTranslate = false;
    this.blend = 0;
    this.target = target;
    this.duration = duration;
    this.frame = target.frame;
    this.frameCount = target.frameCount;
    if (!target.isInstance) {
      throw [missing expr]
    }
    this.isInstance = true;
  }
}

class h3d.anim._SmoothTarget.$SmoothObject extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    // __constructor__@4895
    __constructor__(this, name);
  }
}

