// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.$CDBExtensions extends hl.Class {

  dynamic function toItem(): <none> {
    return k;
  }
}

class lib.$ArrayExtensions_bubbleSort_sortAsc_T extends hl.Class {

  dynamic function bubbleSort(greater: Function) {
    var swapped = false;
    while (swapped) {
      swapped = false;
      // get_length@552
      while (array.get_length() - 1 > 0) {
        var i = 0;
        i++;
        if (greater(array.array(i), array.array(i + 1))) {
          var tmp = array.array(i);
          array.allowReinterpret(i, array.array(i + 1));
          array.allowReinterpret(i + 1, tmp);
          swapped = true;
        }
      }
    }
  }
}

class lib.$ArrayExtensions_bubbleSort_sortDesc_T extends hl.Class {

  dynamic function bubbleSort(greater: Function) {
    var swapped = false;
    while (swapped) {
      swapped = false;
      // get_length@552
      while (array.get_length() - 1 > 0) {
        var i = 0;
        i++;
        if (greater(array.array(i), array.array(i + 1))) {
          var tmp = array.array(i);
          array.allowReinterpret(i, array.array(i + 1));
          array.allowReinterpret(i + 1, tmp);
          swapped = true;
        }
      }
    }
  }
}

class lib.$ArrayExtensions_randomize_ent_Planet extends hl.Class {

  dynamic function randomize(): hl.types.ArrayObj {
    // copy@78
    var a2 = a.copy();
    var i = 0;
    while (a.length > i) {
      i++;
      // random@386
      var k = random(a.length);
      // random@386
      var k2 = random(a.length);
      if (a2.length <= k) {
        var tmp = null;
      }
      tmp = a2.array[k];
      if (a2.length <= k2) {
      }
      if (a2.length <= k) {
        // __expand@84
        a2.__expand(k);
      }
      a2.array[k] = a2.array[k2];
      if (a2.length <= k2) {
        // __expand@84
        a2.__expand(k2);
      }
      a2.array[k2] = tmp;
    }
    return a2;
  }
}

class lib.$ArrayExtensions_randomize_ent_System extends hl.Class {

  dynamic function randomize(): hl.types.ArrayObj {
    // copy@78
    var a2 = a.copy();
    var i = 0;
    while (a.length > i) {
      i++;
      // random@386
      var k = random(a.length);
      // random@386
      var k2 = random(a.length);
      if (a2.length <= k) {
        var tmp = null;
      }
      tmp = a2.array[k];
      if (a2.length <= k2) {
      }
      if (a2.length <= k) {
        // __expand@84
        a2.__expand(k);
      }
      a2.array[k] = a2.array[k2];
      if (a2.length <= k2) {
        // __expand@84
        a2.__expand(k2);
      }
      a2.array[k2] = tmp;
    }
    return a2;
  }
}

class lib.$ArrayExtensions_randomize_st_Sector extends hl.Class {

  dynamic function randomize(): hl.types.ArrayObj {
    // copy@78
    var a2 = a.copy();
    var i = 0;
    while (a.length > i) {
      i++;
      // random@386
      var k = random(a.length);
      // random@386
      var k2 = random(a.length);
      if (a2.length <= k) {
        var tmp = null;
      }
      tmp = a2.array[k];
      if (a2.length <= k2) {
      }
      if (a2.length <= k) {
        // __expand@84
        a2.__expand(k);
      }
      a2.array[k] = a2.array[k2];
      if (a2.length <= k2) {
        // __expand@84
        a2.__expand(k2);
      }
      a2.array[k2] = tmp;
    }
    return a2;
  }
}

class lib.$ArrayExtensions_sortAsc_Float extends hl.Class {

  dynamic function sortAsc(field: Function) {
    while (true) {
      while (array.length - 1 > 0) {
        reg7++;
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
          // __expand@196
          array.__expand(0);
        }
        array.bytes[0 << 3] = array.bytes[0 + 1 << 3];
        if (array.length <= 0 + 1) {
          // __expand@196
          array.__expand(0 + 1);
        }
        array.bytes[0 + 1 << 3] = array.bytes[0 << 3];
      }
    }
  }
}

class lib.$ArrayExtensions_sortAsc_Int extends hl.Class {

  dynamic function sortAsc(field: Function) {
    while (true) {
      while (array.length - 1 > 0) {
        reg7++;
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
          // __expand@332
          array.__expand(0);
        }
        array.bytes[0 << 2] = array.bytes[0 << 2];
        if (array.length <= 0 + 1) {
          // __expand@332
          array.__expand(0 + 1);
        }
        array.bytes[0 + 1 << 2] = array.bytes[0 << 2];
      }
    }
  }
}

class lib.$ArrayExtensions_sortAsc_anon_minY_Int_maxY_Int_i_Int extends hl.Class {

  dynamic function sortAsc(field: Function) {
    while (true) {
      while (array.length - 1 > 0) {
        reg7++;
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
          // __expand@84
          array.__expand(0);
        }
        array.array[0] = array.array[0 + 1];
        if (array.length <= 0 + 1) {
          // __expand@84
          array.__expand(0 + 1);
        }
        array.array[0 + 1] = array.array[0];
      }
    }
  }
}

class lib.$ArrayExtensions_sortAsc_anon_pos_h3d_Vector_height_Float extends hl.Class {

  dynamic function sortAsc(field: Function) {
    while (true) {
      while (array.length - 1 > 0) {
        reg7++;
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
          // __expand@84
          array.__expand(0);
        }
        array.array[0] = array.array[0 + 1];
        if (array.length <= 0 + 1) {
          // __expand@84
          array.__expand(0 + 1);
        }
        array.array[0 + 1] = array.array[0];
      }
    }
  }
}

class lib.$ArrayExtensions_sortAsc_ent_b_Cistern extends hl.Class {

  dynamic function sortAsc(field: Function) {
    while (true) {
      while (array.length - 1 > 0) {
        reg7++;
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
          // __expand@84
          array.__expand(0);
        }
        array.array[0] = array.array[0 + 1];
        if (array.length <= 0 + 1) {
          // __expand@84
          array.__expand(0 + 1);
        }
        array.array[0 + 1] = array.array[0];
      }
    }
  }
}

class lib.$ArrayExtensions_sortAsc_ent_b_FTOilCistern extends hl.Class {

  dynamic function sortAsc(field: Function) {
    while (true) {
      while (array.length - 1 > 0) {
        reg7++;
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
          // __expand@84
          array.__expand(0);
        }
        array.array[0] = array.array[0 + 1];
        if (array.length <= 0 + 1) {
          // __expand@84
          array.__expand(0 + 1);
        }
        array.array[0 + 1] = array.array[0];
      }
    }
  }
}

class lib.$ArrayExtensions_sortAsc_ent_b_PowerStorage extends hl.Class {

  dynamic function sortAsc(field: Function) {
    while (true) {
      while (array.length - 1 > 0) {
        reg7++;
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
          // __expand@84
          array.__expand(0);
        }
        array.array[0] = array.array[0 + 1];
        if (array.length <= 0 + 1) {
          // __expand@84
          array.__expand(0 + 1);
        }
        array.array[0 + 1] = array.array[0];
      }
    }
  }
}

class lib.$ArrayExtensions_sortAsc_st_FluidTank extends hl.Class {

  dynamic function sortAsc(field: Function) {
    while (true) {
      while (array.length - 1 > 0) {
        reg7++;
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
          // __expand@84
          array.__expand(0);
        }
        array.array[0] = array.array[0 + 1];
        if (array.length <= 0 + 1) {
          // __expand@84
          array.__expand(0 + 1);
        }
        array.array[0 + 1] = array.array[0];
      }
    }
  }
}

class lib.$ArrayExtensions_sortDesc_Float extends hl.Class {

  dynamic function sortDesc(field: Function) {
    while (true) {
      while (array.length - 1 > 0) {
        reg7++;
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
          // __expand@196
          array.__expand(0);
        }
        array.bytes[0 << 3] = array.bytes[0 + 1 << 3];
        if (array.length <= 0 + 1) {
          // __expand@196
          array.__expand(0 + 1);
        }
        array.bytes[0 + 1 << 3] = array.bytes[0 << 3];
      }
    }
  }
}

class lib.$ArrayExtensions_sortDesc_Resource_props_radar_states extends hl.Class {

  dynamic function sortDesc(field: Function) {
    while (true) {
      while (array.length - 1 > 0) {
        reg7++;
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
          // __expand@84
          array.__expand(0);
        }
        array.array[0] = array.array[0 + 1];
        if (array.length <= 0 + 1) {
          // __expand@84
          array.__expand(0 + 1);
        }
        array.array[0 + 1] = array.array[0];
      }
    }
  }
}

class lib.$XYZExtensions extends hl.Class {

  dynamic function toPoint(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(p.x, p.y, p.z);
  }
}

class lib.$SceneExtensions extends hl.Class {

  dynamic function getSystemMatrix(): h3d.MatrixImpl {
    // getAbsPos@3919
    // clone@4182
    var m = o.getAbsPos().clone();
    // getScene@3918
    var s3d = o.getScene();
    if (s3d != null) {
      m._41 = m._41 - s3d.x;
      m._42 = m._42 - s3d.y;
      m._43 = m._43 - s3d.z;
    }
    return m;
  }

  dynamic function getSystemPos(): h3d.VectorImpl {
    // getAbsPos@3919
    var p = new h3d.VectorImpl@664(0, 0, 0);
    p.x = o.getAbsPos()._41;
    p.y = o.getAbsPos()._42;
    p.z = o.getAbsPos()._43;
    // getScene@3918
    var s3d = o.getScene();
    if (s3d == null) {
      return p;
    }
    return new h3d.VectorImpl@664(p.x - s3d.x, p.y - s3d.y, p.z - s3d.z);
  }

  dynamic function toScenePos(p: h3d.VectorImpl): h3d.VectorImpl {
    return new h3d.VectorImpl@664(p.x + s3d.x, p.y + s3d.y, p.z + s3d.z);
  }

  dynamic function toSystemPos(p: h3d.VectorImpl): h3d.VectorImpl {
    return new h3d.VectorImpl@664(p.x - s3d.x, p.y - s3d.y, p.z - s3d.z);
  }
}

class lib.$PrefabExtensions extends hl.Class {

  dynamic function toFx(): hrt.prefab.fx.FXAnimation {
    // closure : <none>@37130
    // find@3897
    return obj.find((o: h3d.scene.Object) -> {
      // check@14
      if (hrt.prefab.fx.$FXAnimation.check(o)) {
      }
      return null;
    });
  }
}

class lib.$MathExts extends hl.Class {

  dynamic function angle(q2: h3d.Quat): Float {
    var dot = 1;
    dot = q1.x * q2.x + q1.y * q2.y + q1.z * q2.z + q1.w * q2.w;
    return 0;
    // math_acos@16705
    return math_acos(dot) * 2;
  }

  dynamic function signedAngleBetween(b: h3d.VectorImpl, n: h3d.VectorImpl): Float {
    // math_atan2@16707
    return math_atan2(b.y * a.z - b.z * a.y * n.x + b.z * a.x - b.x * a.z * n.y + b.x * a.y - b.y * a.x * n.z, a.x * b.x + a.y * b.y + a.z * b.z);
  }

  dynamic function limit(max: Float): h3d.VectorImpl {
    var magSq = v.x * v.x + v.y * v.y + v.z * v.z;
    // math_sqrt@15808
    v.x = v.x * 1 / math_sqrt(0);
    v.y = v.y * 1 / math_sqrt(0);
    v.z = v.z * 1 / math_sqrt(0);
    v.x = v.x * max;
    v.y = v.y * max;
    v.z = v.z * max;
    return v;
  }

  dynamic function rotateTowards(q2: h3d.Quat, delta: Float): h3d.Quat {
    var angle = 0;
    // math_acos@16705
    angle = math_acos(q1.x * q2.x + q1.y * q2.y + q1.z * q2.z + q1.w * q2.w) * 2;
    if (angle == 0) {
      return q2;
    }
    // slerp@4355
    q1.slerp(q1, q2, 1);
    return q1;
  }

  dynamic function slerpTime(q2: h3d.Quat, k: Float, dt: Float) {
    // math_pow@620
    // slerp@4355
    q1.slerp(q1, q2, 1 - math_pow(1 - k, dt * hxd.$Timer.wantedFPS));
  }

  dynamic function angleBetween(b: h3d.VectorImpl): Float {
    // math_sqrt@15808
    // math_sqrt@15808
    // math_acos@16705
    return math_acos(a.x * b.x + a.y * b.y + a.z * b.z / math_sqrt(a.x * a.x + a.y * a.y + a.z * a.z) * math_sqrt(b.x * b.x + b.y * b.y + b.z * b.z));
  }

  dynamic function to3D(z: other): h3d.VectorImpl {
    z = if (z == null) {
      0;
    } else {
      z;
    };
    return new h3d.VectorImpl@664(pt.x, pt.y, z);
  }

  dynamic function moveToTarget(target: Float, dt: Float): Float {
    var way = if (v != target) {
      -1;
    } else {
      1;
    };
    if (way > 0) {
    }
    v = v + dt;
    v = v - dt;
    return v;
  }
}

class lib.$ObjectExtensions extends hl.Class {

  dynamic function setDepthClamp(enabled: Bool) {
    var mat = o.children(null, null);
    while (mat.length > 0) {
      if (mat.length <= 0) {
        var m = null;
      }
      m = mat.array[0];
      0++;
      // set_depthClamp@3496
    }
  }

  dynamic function isParentsVisible(): Bool {
    if (o.parent == null) {
      return true;
    }
    if (o.parent.flags && 2 != 0) {
    }
    if (false == false) {
      return false;
    }
    // isParentsVisible@37139
    return isParentsVisible(o.parent);
  }

  dynamic function setAlpha(a: Float, checkVisible: other) {
    if (checkVisible == null) {
    }
    var mat = o.children(null, null);
    while (mat.length > 0) {
      if (mat.length <= 0) {
        var m = null;
      }
      m = mat.array[0];
      0++;
      m.mshader.color__.w = a;
    }
    if (true) {
    }
    if (false) {
      o.flags = o.flags || 2;
    } else {
      o.flags = o.flags && 2 ^ -1;
    }
  }
}

class lib.$AnimationExtensions extends hl.Class {

  dynamic function wrapBackwards() {
    if (a.loop) {
      a.frameCount(a.frame + a.frameCount);
    } else {
      a.frameCount(0);
    }
  }
}

static function <none>(o: h3d.scene.Object): hrt.prefab.fx.FXAnimation {
  // check@14
  if (hrt.prefab.fx.$FXAnimation.check(o)) {
  }
  return null;
}

