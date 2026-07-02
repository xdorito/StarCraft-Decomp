// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.anim.$SmoothedObject extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    // __constructor__@4895
    __constructor__(this, name);
    this.outMatrix = I();
  }
}

class h3d.anim.$SmoothTransition extends hl.Class {
  var MZERO: h3d.MatrixImpl;

  dynamic function __constructor__(target: h3d.anim.Animation, duration: h3d.anim.Animation, _: Float) {
    // __constructor__@29679
    __constructor__(this, "smooth", current, target);
    this.blendFactor = 0;
    this.duration = duration;
    if (this.anim1.isInstance) {
    }
    if (!this.anim2.isInstance) {
      // thrown@23
      throw thrown("Both animations must be instances")
    }
    this.isInstance = true;
    // initObjects@29709
    this.initObjects();
  }
}

class h3d.anim.SmoothTransition extends h3d.anim.Transition {
  var blendFactor: Float;
  var duration: Float;
  static var MZERO: h3d.MatrixImpl;

  static function __constructor__(current: h3d.anim.SmoothTransition, target: h3d.anim.Animation, duration: h3d.anim.Animation, _: Float) {
    // __constructor__@29679
    __constructor__(this, "smooth", current, target);
    this.blendFactor = 0;
    this.duration = duration;
    if (this.anim1.isInstance) {
    }
    if (!this.anim2.isInstance) {
      // thrown@23
      throw thrown("Both animations must be instances")
    }
    this.isInstance = true;
    // initObjects@29709
    this.initObjects();
  }

  function initObjects() {
    var allObjects = new haxe.ds.StringMap@137();
    var mzero = h3d.anim.$SmoothTransition.MZERO;
    while (this.anim1.objects.length > 0) {
      if (this.anim1.objects.length <= 0) {
        var o = null;
      }
      o = this.anim1.objects.array[0];
      0++;
      var so = new h3d.anim.SmoothedObject@22359(o.objectName);
      so.targetJoint = o.targetJoint;
      so.targetSkin = o.targetSkin;
      so.targetObject = o.targetObject;
      // set@533
      allObjects.set(o.objectName, so);
      // push@64
      so.isAnim1 = true;
    }
    while (this.anim2.objects.length > 0) {
      if (this.anim2.objects.length <= 0) {
        o = null;
      }
      o = this.anim2.objects.array[0];
      0++;
      // get@532
      so = allObjects.get(o.objectName);
      if (so == null) {
        so = new h3d.anim.SmoothedObject@22359(o.objectName);
        so.targetJoint = o.targetJoint;
        so.targetSkin = o.targetSkin;
        so.targetObject = o.targetObject;
        // set@533
        allObjects.set(o.objectName, so);
        // push@64
      }
      so.isAnim2 = true;
    }
    while (this.objects.length > 0) {
      if (this.objects.length <= 0) {
        o = null;
      }
      o = this.objects.array[0];
      0++;
      so = o;
      if (so.isAnim1) {
        if (so.isAnim2) {
          continue;
        }
      }
      if (so.targetSkin != null) {
        if (so.targetSkin.skinData.allJoints.length <= so.targetJoint) {
          var j = null;
        }
        j = so.targetSkin.skinData.allJoints.array[so.targetJoint];
        var q = new h3d.Quat@656(null, null, null, null);
        q = new h3d.Quat@656(j.defMat);
        // normalize@4350
        q.normalize();
        // clone@4182
        so.def = j.defMat.clone();
        so.def._11 = 1;
        so.def._22 = 1;
        so.def._33 = 1;
        so.def._12 = q.x;
        so.def._13 = q.y;
        so.def._21 = q.z;
        so.def._23 = q.w;
      }
      so.def = mzero;
      if (!so.isAnim1) {
        so.tmpMatrix = so.def;
      }
    }
  }

  function bind(_: h3d.scene.Object) {
    // bind@29684
    this.bind(base);
    // alloc_array@333
    // <none>@334
    this.objects = <none>(alloc_array([missing expr], 0));
    // initObjects@29709
    this.initObjects();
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
    var objects = this.objects;
    this.anim1.pause(true);
    while (objects.length > 0) {
      if (objects.length <= 0) {
        var o = null;
      }
      o = objects.array[0];
      0++;
      if (!o.isAnim1) {
        continue;
      }
      if (o.targetSkin != null) {
        if (o.targetSkin.jointsData.length <= o.targetJoint) {
        }
      }
      o.tmpMatrix = o.targetObject.defaultTransform;
    }
    this.anim2.pause(true);
    var a = 1 - this.blendFactor;
    var b = this.blendFactor;
    var q1.x = 0;
    var q1.y = 0;
    var q1.z = 0;
    var q1.w = 1;
    var q2.x = 0;
    var q2.y = 0;
    var q2.z = 0;
    var q2.w = 1;
    var qout = new h3d.Quat@656(null, null, null, null);
    while (objects.length > 0) {
      if (objects.length <= 0) {
        o = null;
      }
      o = objects.array[0];
      0++;
      var m1 = o.tmpMatrix;
      if (!o.isAnim2) {
        var m2 = o.def;
      }
      if (o.targetSkin != null) {
        if (o.targetSkin.jointsData.length <= o.targetJoint) {
        }
        m2 = o.targetSkin.jointsData.array[o.targetJoint].currentRelPos;
      }
      m2 = o.targetObject.defaultTransform;
      var m = o.outMatrix;
      q1.x = m1._12;
      q1.y = m1._13;
      q1.z = m1._21;
      q1.w = m1._23;
      q2.x = m2._12;
      q2.y = m2._13;
      q2.z = m2._21;
      q2.w = m2._23;
      qout = new h3d.Quat@656();
      // toMatrix@4363
      var sx = m1._11 * a + m2._11 * reg39;
      var sy = m1._22 * a + m2._22 * reg39;
      var sz = m1._33 * a + m2._33 * reg39;
      m._11 = m._11 * sx;
      m._12 = m._12 * sx;
      m._13 = m._13 * sx;
      m._21 = m._21 * sy;
      m._22 = m._22 * sy;
      m._23 = m._23 * sy;
      m._31 = m._31 * sz;
      m._32 = m._32 * sz;
      m._33 = m._33 * sz;
      m._41 = m1._41 * a + m2._41 * reg39;
      m._42 = m1._42 * a + m2._42 * reg39;
      m._43 = m1._43 * a + m2._43 * reg39;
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
  }

  function update(_: Float): Float {
    // update@29685
    var rt = this.update(dt);
    var st = dt - rt;
    this.blendFactor = this.blendFactor + st * this.speed / this.duration;
    this.blendFactor = 1;
    if (this.onAnimEnd != null) {
      this.onAnimEnd();
    }
    return rt;
  }
}

