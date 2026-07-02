// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.$Object extends hl.Class {
  var ROT2RAD: Float;
  var NO_VELOCITY: Int;
  var VELOCITY: Int;
  var tmpMat: h3d.MatrixImpl;

  dynamic function __constructor__(_: h3d.scene.Object) {
    this.prevAbsPosFrame = -1;
    this.flags = 32768;
    this.absPos = new h3d.MatrixImpl@649();
    // identity@4147
    this.absPos.identity();
    if (this.x != 0) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.x = 0;
    if (this.y != 0) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.y = 0;
    if (this.z != 0) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.z = 0;
    if (this.scaleX != 1) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.scaleX = 1;
    if (this.scaleY != 1) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.scaleY = 1;
    if (this.scaleZ != 1) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.scaleZ = 1;
    this.qRot = new h3d.Quat@656(null, null, null, null);
    if (this.follow != null) {
    }
    if (false) {
    }
    if (false) {
      if (this.flags && 131072 != 0) {
      }
    }
    this.children = [missing expr];
    if (parent != null) {
    }
  }
}

class h3d.scene.Object {
  var flags: Int;
  var lastFrame: Int;
  var currentAnimation: h3d.anim.Animation;
  var children: hl.types.ArrayObj;
  var parent: h3d.scene.Object;
  var cullingCollider: h3d.col.Collider;
  var x: Float;
  var y: Float;
  var z: Float;
  var scaleX: Float;
  var scaleY: Float;
  var scaleZ: Float;
  var absPos: h3d.MatrixImpl;
  var prevAbsPos: h3d.MatrixImpl;
  var prevAbsPosFrame: Int;
  var invPos: h3d.MatrixImpl;
  var qRot: h3d.Quat;
  var follow: h3d.scene.Object;
  var defaultTransform: h3d.MatrixImpl;
  var name: <none>;
  static var ROT2RAD: Float;
  static var NO_VELOCITY: Int;
  static var VELOCITY: Int;
  static var tmpMat: h3d.MatrixImpl;

  static function __constructor__(parent: h3d.scene.Object, _: h3d.scene.Object) {
    this.prevAbsPosFrame = -1;
    this.flags = 32768;
    this.absPos = new h3d.MatrixImpl@649();
    // identity@4147
    this.absPos.identity();
    if (this.x != 0) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.x = 0;
    if (this.y != 0) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.y = 0;
    if (this.z != 0) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.z = 0;
    if (this.scaleX != 1) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.scaleX = 1;
    if (this.scaleY != 1) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.scaleY = 1;
    if (this.scaleZ != 1) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.scaleZ = 1;
    this.qRot = new h3d.Quat@656(null, null, null, null);
    if (this.follow != null) {
    }
    if (false) {
    }
    if (false) {
      if (this.flags && 131072 != 0) {
      }
    }
    this.children = [missing expr];
    if (parent != null) {
    }
  }

  function set_cullingCollider(_: h3d.col.Collider): h3d.col.Collider {
    this.cullingCollider = c;
    this.flags = this.flags && 4096 ^ -1;
    return c;
  }

  function get_visible(): Bool {
    if (this.flags && 2 != 0) {
    }
    return false;
  }

  function get_allocated(): Bool {
    if (this.flags && 32 != 0) {
    }
    return false;
  }

  function get_posChanged(): Bool {
    if (this.flags && 1 != 0) {
    }
    return false;
  }

  function get_culled(): Bool {
    if (this.flags && 4 != 0) {
    }
    return false;
  }

  function get_followPositionOnly(): Bool {
    if (this.flags && 8 != 0) {
    }
    return false;
  }

  function get_lightCameraCenter(): Bool {
    if (this.flags && 16 != 0) {
    }
    return false;
  }

  function get_alwaysSyncAnimation(): Bool {
    if (this.flags && 64 != 0) {
    }
    return false;
  }

  function get_inheritCulled(): Bool {
    if (this.flags && 128 != 0) {
    }
    return false;
  }

  function get_ignoreBounds(): Bool {
    if (this.flags && 512 != 0) {
    }
    return false;
  }

  function get_forceBounds(): Bool {
    if (this.flags && 524288 != 0) {
    }
    return false;
  }

  function get_ignoreCollide(): Bool {
    if (this.flags && 1024 != 0) {
    }
    return false;
  }

  function get_modelRoot(): Bool {
    if (this.flags && 256 != 0) {
    }
    return false;
  }

  function get_ignoreParentTransform(): Bool {
    if (this.flags && 2048 != 0) {
    }
    return false;
  }

  function get_cullingColliderInherited(): Bool {
    if (this.flags && 4096 != 0) {
    }
    return false;
  }

  function get_fixedPosition(): Bool {
    if (this.flags && 8192 != 0) {
    }
    return false;
  }

  function get_alwaysSync(): Bool {
    if (this.flags && 32768 != 0) {
    }
    return false;
  }

  function get_drawn(): Bool {
    if (this.flags && 65536 != 0) {
    }
    return false;
  }

  function set_posChanged(_: Bool): Bool {
    if (!b) {
    }
    var c = if (this.follow == null) {
      false;
    } else {
      true;
    };
    if (c) {
      this.flags = this.flags || 1;
    } else {
      this.flags = this.flags && 1 ^ -1;
    }
    if (c) {
      if (this.flags && 131072 != 0) {
        this.flags = this.flags || 262144;
      }
    }
    return c;
  }

  function set_culled(_: Bool): Bool {
    if (b) {
      this.flags = this.flags || 4;
    } else {
      this.flags = this.flags && 4 ^ -1;
    }
    return b;
  }

  function set_visible(_: Bool): Bool {
    if (b) {
      this.flags = this.flags || 2;
    } else {
      this.flags = this.flags && 2 ^ -1;
    }
    return b;
  }

  function set_allocated(_: Bool): Bool {
    if (b) {
      this.flags = this.flags || 32;
    } else {
      this.flags = this.flags && 32 ^ -1;
    }
    return b;
  }

  function set_followPositionOnly(_: Bool): Bool {
    if (b) {
      this.flags = this.flags || 8;
    } else {
      this.flags = this.flags && 8 ^ -1;
    }
    return b;
  }

  function set_lightCameraCenter(_: Bool): Bool {
    if (b) {
      this.flags = this.flags || 16;
    } else {
      this.flags = this.flags && 16 ^ -1;
    }
    return b;
  }

  function set_alwaysSyncAnimation(_: Bool): Bool {
    if (b) {
      this.flags = this.flags || 64;
    } else {
      this.flags = this.flags && 64 ^ -1;
    }
    return b;
  }

  function set_ignoreBounds(_: Bool): Bool {
    if (b) {
      this.flags = this.flags || 512;
    } else {
      this.flags = this.flags && 512 ^ -1;
    }
    return b;
  }

  function set_forceBounds(_: Bool): Bool {
    if (b) {
      this.flags = this.flags || 524288;
    } else {
      this.flags = this.flags && 524288 ^ -1;
    }
    return b;
  }

  function set_inheritCulled(_: Bool): Bool {
    if (b) {
      this.flags = this.flags || 128;
    } else {
      this.flags = this.flags && 128 ^ -1;
    }
    return b;
  }

  function set_ignoreCollide(_: Bool): Bool {
    if (b) {
      this.flags = this.flags || 1024;
    } else {
      this.flags = this.flags && 1024 ^ -1;
    }
    return b;
  }

  function set_modelRoot(_: Bool): Bool {
    if (b) {
      this.flags = this.flags || 256;
    } else {
      this.flags = this.flags && 256 ^ -1;
    }
    return b;
  }

  function set_ignoreParentTransform(_: Bool): Bool {
    if (this.flags && 2048 != 0) {
    }
    if (b != false) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    if (b) {
      this.flags = this.flags || 2048;
    } else {
      this.flags = this.flags && 2048 ^ -1;
    }
    return b;
  }

  function set_cullingColliderInherited(_: Bool): Bool {
    if (b) {
      this.flags = this.flags || 4096;
    } else {
      this.flags = this.flags && 4096 ^ -1;
    }
    return b;
  }

  function set_fixedPosition(_: Bool): Bool {
    if (b) {
      this.flags = this.flags || 8192;
    } else {
      this.flags = this.flags && 8192 ^ -1;
    }
    return b;
  }

  function set_alwaysSync(_: Bool): Bool {
    if (b) {
      this.flags = this.flags || 32768;
    } else {
      this.flags = this.flags && 32768 ^ -1;
    }
    return b;
  }

  function set_drawn(_: Bool): Bool {
    if (b) {
      this.flags = this.flags || 65536;
    } else {
      this.flags = this.flags && 65536 ^ -1;
    }
    return b;
  }

  function playAnimation(_: h3d.anim.Animation): h3d.anim.Animation {
    this.currentAnimation = a.speed(this);
    return a.speed(this);
  }

  function switchToAnimation(_: h3d.anim.Animation): h3d.anim.Animation {
    this.currentAnimation = a;
    return a;
  }

  function stopAnimation(_: other) {
    if (recursive == null) {
    }
    this.currentAnimation = null;
    if (false) {
      while (this.children.length > 0) {
        if (this.children.length <= 0) {
          var c = null;
        }
        c = this.children.array[0];
        0++;
        // stopAnimation@3892
        c.stopAnimation(true);
      }
    }
  }

  function applyAnimationTransform(_: other) {
    recursive = if (recursive == null) {
      true;
    } else {
      recursive;
    };
    if (this.defaultTransform != null) {
      var s.x = 0;
      var s.y = 0;
      var s.z = 0;
      // math_sqrt@15808
      s.x = math_sqrt(this.defaultTransform._11 * this.defaultTransform._11 + this.defaultTransform._12 * this.defaultTransform._12 + this.defaultTransform._13 * this.defaultTransform._13);
      // math_sqrt@15808
      s.y = math_sqrt(this.defaultTransform._21 * this.defaultTransform._21 + this.defaultTransform._22 * this.defaultTransform._22 + this.defaultTransform._23 * this.defaultTransform._23);
      // math_sqrt@15808
      s.z = math_sqrt(this.defaultTransform._31 * this.defaultTransform._31 + this.defaultTransform._32 * this.defaultTransform._32 + this.defaultTransform._33 * this.defaultTransform._33);
      s.x = s.x * -1;
      s.y = s.y * -1;
      s.z = s.z * -1;
      if (this.scaleX != s.x) {
        if (true) {
          this.flags = this.flags || 1;
        } else {
          this.flags = this.flags && 1 ^ -1;
        }
        if (true) {
          if (this.flags && 131072 != 0) {
            this.flags = this.flags || 262144;
          }
        }
      }
      this.scaleX = s.x;
      if (this.scaleY != s.y) {
        if (true) {
          this.flags = this.flags || 1;
        } else {
          this.flags = this.flags && 1 ^ -1;
        }
        if (true) {
          if (this.flags && 131072 != 0) {
            this.flags = this.flags || 262144;
          }
        }
      }
      this.scaleY = s.y;
      if (this.scaleZ != s.z) {
        if (true) {
          this.flags = this.flags || 1;
        } else {
          this.flags = this.flags && 1 ^ -1;
        }
        if (true) {
          if (this.flags && 131072 != 0) {
            this.flags = this.flags || 262144;
          }
        }
      }
      this.scaleZ = s.z;
      // initRotateMatrix@4349
      this.qRot.initRotateMatrix(this.defaultTransform);
      if (this.x != this.defaultTransform._41) {
        if (true) {
          this.flags = this.flags || 1;
        } else {
          this.flags = this.flags && 1 ^ -1;
        }
        if (true) {
          if (this.flags && 131072 != 0) {
            this.flags = this.flags || 262144;
          }
        }
      }
      this.x = this.defaultTransform._41;
      if (this.y != this.defaultTransform._42) {
        if (true) {
          this.flags = this.flags || 1;
        } else {
          this.flags = this.flags && 1 ^ -1;
        }
        if (true) {
          if (this.flags && 131072 != 0) {
            this.flags = this.flags || 262144;
          }
        }
      }
      this.y = this.defaultTransform._42;
      if (this.z != this.defaultTransform._43) {
        if (true) {
          this.flags = this.flags || 1;
        } else {
          this.flags = this.flags && 1 ^ -1;
        }
        if (true) {
          if (this.flags && 131072 != 0) {
            this.flags = this.flags || 262144;
          }
        }
      }
      this.z = this.defaultTransform._43;
      this.defaultTransform = null;
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    if (recursive) {
      while (this.children.length > 0) {
        if (this.children.length <= 0) {
          var c = null;
        }
        c = this.children.array[0];
        0++;
        // applyAnimationTransform@3893
        c.applyAnimationTransform(null);
      }
    }
  }

  function getObjectsCount(): Int {
    var k = 0;
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var c = null;
      }
      c = this.children.array[0];
      0++;
      // getObjectsCount@3894
      k = k + c.getObjectsCount() + 1;
    }
    return k;
  }

  function getMaterialByName(_: <none>): h3d.mat.Material {
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var o = null;
      }
      o = this.children.array[0];
      0++;
      var m = o.currentAnimation(name);
      if (m != null) {
        return m;
      }
    }
    return null;
  }

  function contains(_: h3d.scene.Object): Bool {
    while (o != null) {
      o = o.parent;
      if (o == this) {
        return true;
      }
    }
    return false;
  }

  function find(_: Function): Dynamic {
    var v = f(this);
    if (v != null) {
      return v;
    }
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var o = null;
      }
      o = this.children.array[0];
      0++;
      // find@3897
      v = o.find(f);
      if (v != null) {
        return v;
      }
    }
    return null;
  }

  function findAll(arr: Function, _: hl.types.ArrayDyn): hl.types.ArrayDyn {
    if (arr == null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      arr = alloc(<none>(alloc_array([missing expr], 0)), true);
    }
    var v = f(this);
    if (v != null) {
      // push@559
    }
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var o = null;
      }
      o = this.children.array[0];
      0++;
      // findAll@3898
    }
    return arr;
  }

  function getMaterials(recursive: hl.types.ArrayObj, _: other): hl.types.ArrayObj {
    recursive = if (recursive == null) {
      true;
    } else {
      recursive;
    };
    if (a == null) {
      // alloc_array@333
      // <none>@334
      a = <none>(alloc_array([missing expr], 0));
    }
    if (recursive) {
      while (this.children.length > 0) {
        if (this.children.length <= 0) {
          var o = null;
        }
        o = this.children.array[0];
        0++;
      }
    }
    return a;
  }

  function localToGlobal(_: h3d.VectorImpl): h3d.VectorImpl {
    this.syncPos();
    if (pt == null) {
      pt = new h3d.VectorImpl@664(0, 0, 0);
    }
    pt.x = pt.x * this.absPos._11 + pt.y * this.absPos._21 + pt.z * this.absPos._31 + this.absPos._41;
    pt.y = pt.x * this.absPos._12 + pt.y * this.absPos._22 + pt.z * this.absPos._32 + this.absPos._42;
    pt.z = pt.x * this.absPos._13 + pt.y * this.absPos._23 + pt.z * this.absPos._33 + this.absPos._43;
    return pt;
  }

  function globalToLocal(_: h3d.VectorImpl): h3d.VectorImpl {
    // getInvPos@3902
    pt.x = pt.x * this.getInvPos()._11 + pt.y * this.getInvPos()._21 + pt.z * this.getInvPos()._31 + this.getInvPos()._41;
    pt.y = pt.x * this.getInvPos()._12 + pt.y * this.getInvPos()._22 + pt.z * this.getInvPos()._32 + this.getInvPos()._42;
    pt.z = pt.x * this.getInvPos()._13 + pt.y * this.getInvPos()._23 + pt.z * this.getInvPos()._33 + this.getInvPos()._43;
    return pt;
  }

  function getInvPos(): h3d.MatrixImpl {
    this.syncPos();
    if (this.invPos == null) {
      this.invPos = new h3d.MatrixImpl@649();
      this.invPos._44 = 0;
    }
    if (this.invPos._44 == 0) {
      // inverse3x4@4175
      this.invPos.inverse3x4(this.absPos);
    }
    return this.invPos;
  }

  function getBounds(relativeTo: h3d.col.Bounds, _: h3d.scene.Object): h3d.col.Bounds {
    if (b == null) {
      b = new h3d.col.Bounds@672();
    }
    if (this.parent != null) {
      if (this.parent != relativeTo) {
        this.parent.follow();
      }
    }
    if (relativeTo == null) {
    } else {
      // getInvPos@3902
    }
    this.addBoundsRec(b, relativeTo.getInvPos());
    return b;
  }

  function addBoundsRec(relativeTo: h3d.col.Bounds, _: h3d.MatrixImpl) {
    if (this.flags && 1 != 0) {
      while (this.children.length > 0) {
        if (this.children.length <= 0) {
          var c = null;
        }
        c = this.children.array[0];
        0++;
        if (true) {
          c.flags = c.flags || 1;
        }
        c.flags = c.flags && 1 ^ -1;
        if (true) {
          if (c.flags && 131072 != 0) {
            c.flags = c.flags || 262144;
          }
        }
      }
      if (this.follow != null) {
      }
      if (false) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (false) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
      this.calcAbsPos();
    }
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        c = null;
      }
      c = this.children.array[0];
      0++;
      if (c.flags && 2 == 0) {
      }
      if (c.flags && 524288 != 0) {
        c.parent(b, relativeTo);
      }
    }
  }

  function getMeshes(_: hl.types.ArrayObj): hl.types.ArrayObj {
    if (out == null) {
      // alloc_array@333
      // <none>@334
      out = <none>(alloc_array([missing expr], 0));
    }
    // check@14
    var m = if (h3d.scene.$Mesh.check(this)) {
      this;
    } else {
      null;
    };
    if (m != null) {
      // push@64
    }
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var c = null;
      }
      c = this.children.array[0];
      0++;
      // getMeshes@3905
    }
    return out;
  }

  function getMeshByName(_: <none>): h3d.scene.Mesh {
    // check@14
    if (h3d.scene.$Mesh.check(this.getObjectByName(name))) {
    }
    return null;
  }

  function getObjectByName(_: <none>): h3d.scene.Object {
    if (this.name == name) {
      return this;
    }
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var c = null;
      }
      c = this.children.array[0];
      0++;
      var o = c.cullingCollider(name);
      if (o != null) {
        return o;
      }
    }
    return null;
  }

  function clone(_: h3d.scene.Object): h3d.scene.Object {
    if (o == null) {
      o = new h3d.scene.Object@653(null);
    }
    if (o.x != this.x) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.x = this.x;
    if (o.y != this.y) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.y = this.y;
    if (o.z != this.z) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.z = this.z;
    if (o.scaleX != this.scaleX) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.scaleX = this.scaleX;
    if (o.scaleY != this.scaleY) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.scaleY = this.scaleY;
    if (o.scaleZ != this.scaleZ) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.scaleZ = this.scaleZ;
    o.qRot.x = this.qRot.x;
    o.qRot.y = this.qRot.y;
    o.qRot.z = this.qRot.z;
    o.qRot.w = this.qRot.w;
    o.name = this.name;
    // set_follow@3927
    if (this.flags && 8 != 0) {
    }
    if (false) {
      o.flags = o.flags || 8;
    } else {
      o.flags = o.flags && 8 ^ -1;
    }
    if (this.flags && 2 != 0) {
    }
    if (false) {
      o.flags = o.flags || 2;
    } else {
      o.flags = o.flags && 2 ^ -1;
    }
    if (this.defaultTransform != null) {
      // clone@4182
      o.defaultTransform = this.defaultTransform.clone();
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var c = null;
      }
      c = this.children.array[0];
      0++;
      c = c.x(null);
      c.parent = o;
      // push@64
    }
    return o;
  }

  function addChild(_: h3d.scene.Object) {
    // addChildAt@3910
    this.addChildAt(o, this.children.length);
  }

  function addChildAt(pos: h3d.scene.Object, _: Int) {
    if (0 > pos) {
      pos = 0;
    }
    if (pos > this.children.length) {
      pos = this.children.length;
    }
    var p = this;
    while (p != null) {
      if (p == o) {
        // thrown@23
        throw thrown("Recursive addChild")
      }
      p = p.parent;
    }
    if (o.parent != null) {
      var old = if (o.flags && 32 != 0) {
        true;
      } else {
        false;
      };
      o.flags = o.flags && 32 ^ -1;
      // removeChild@3915
      o.parent.removeChild(o);
      if (old) {
        o.flags = o.flags || 32;
      } else {
        o.flags = o.flags && 32 ^ -1;
      }
    }
    // insert@72
    this.children.insert(pos, o);
    if (this.flags && 32 == 0) {
      if (o.flags && 32 != 0) {
        o.scaleY();
      }
    }
    o.parent = p;
    if (true) {
      o.flags = o.flags || 1;
    } else {
      o.flags = o.flags && 1 ^ -1;
    }
    if (true) {
      if (o.flags && 131072 != 0) {
        o.flags = o.flags || 262144;
      }
    }
    if (this.flags && 32 != 0) {
      if (o.flags && 32 == 0) {
        o.scaleX();
      } else {
        o.z();
      }
    }
  }

  function iterVisibleMeshes(_: Function) {
    if (this.flags && 2 != 0) {
    }
    if (this.flags && 4 != 0) {
      if (this.flags && 128 != 0) {
        return;
      }
    }
    if (this.flags && 4 == 0) {
      // check@14
      var m = if (h3d.scene.$Mesh.check(this)) {
        this;
      } else {
        null;
      };
      if (m != null) {
        callb(m);
      }
    }
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var o = null;
      }
      o = this.children.array[0];
      0++;
      o.y(callb);
    }
  }

  function onParentChanged() {
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var c = null;
      }
      c = this.children.array[0];
      0++;
      c.z();
    }
  }

  function onAdd() {
    this.flags = this.flags || 32;
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var c = null;
      }
      c = this.children.array[0];
      0++;
      c.scaleX();
    }
  }

  function onRemove() {
    this.flags = this.flags && 32 ^ -1;
    var i = this.children.length - 1;
    while (0 <= i) {
      reg3--;
      if (this.children.length <= i) {
      }
      this.children.array[i].scaleY();
    }
  }

  function removeChild(_: h3d.scene.Object) {
    // remove@74
    if (this.children.remove(o)) {
      if (o.flags && 32 != 0) {
        o.scaleY();
      }
      o.parent = null;
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
  }

  function removeChildren() {
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
      }
      // removeChild@3915
      this.removeChild(this.children.array[0]);
    }
  }

  function remove() {
    if (this.parent != null) {
      // removeChild@3915
      this.parent.removeChild(this);
    }
  }

  function getScene(): h3d.scene.Scene {
    var p = this;
    while (p.parent != null) {
      p = p.parent;
    }
    // check@14
    if (h3d.scene.$Scene.check(p)) {
    }
    return null;
  }

  function getAbsPos(): h3d.MatrixImpl {
    this.syncPos();
    return this.absPos;
  }

  function getRelPos(_: h3d.scene.Object): h3d.MatrixImpl {
    if (obj == null) {
      // getAbsPos@3919
      return this.getAbsPos();
    }
    this.syncPos();
    var m = new h3d.MatrixImpl@649();
    // getInvPos@3902
    // multiply@4170
    m.multiply(this.absPos, obj.getInvPos());
    return m;
  }

  function isMesh(): Bool {
    // check@14
    if (h3d.scene.$Mesh.check(this)) {
    }
    if (null != null) {
    }
    return false;
  }

  function toMesh(): h3d.scene.Mesh {
    // check@14
    var m = if (h3d.scene.$Mesh.check(this)) {
      this;
    } else {
      null;
    };
    if (m != null) {
      return m;
    }
    // string@388
    // __add__@21
    // thrown@23
    throw thrown(string(this) + " is not a Mesh")
  }

  function getCollider(): h3d.col.Collider {
    if (this.flags && 1024 != 0) {
      return null;
    }
    // alloc_array@333
    // <none>@334
    var colliders = <none>(alloc_array([missing expr], 0));
    var col = this.getGlobalCollider();
    if (col != null) {
      // push@64
    }
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var obj = null;
      }
      obj = this.children.array[0];
      0++;
      // getCollider@3923
      var c = obj.getCollider();
      if (c == null) {
        continue;
      }
      // check@14
      if (h3d.col.$GroupCollider.check(c)) {
        var cgrp = c;
      }
      cgrp = null;
      if (cgrp != null) {
        while (cgrp.colliders.length > 0) {
          if (cgrp.colliders.length <= 0) {
            c = null;
          }
          c = cgrp.colliders.array[0];
          0++;
          // push@64
        }
      }
      // push@64
    }
    if (colliders.length == 0) {
      return null;
    }
    if (colliders.length == 1) {
      if (colliders.length <= 0) {
      }
      return colliders.array[0];
    }
    return new h3d.col.GroupCollider@15213(colliders);
  }

  function getGlobalCollider(): h3d.col.Collider {
    if (this.flags && 1024 != 0) {
      return null;
    }
    var col = this.getLocalCollider();
    if (col == null) {
      return null;
    }
    return new h3d.col.ObjectCollider@13142(this, col);
  }

  function getLocalCollider(): h3d.col.Collider {
    return null;
  }

  function draw(_: h3d.scene.RenderContext) {}

  function set_follow(_: h3d.scene.Object): h3d.scene.Object {
    if (this.follow != v) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.follow = v;
    return v;
  }

  function computeVelocity(): Bool {
    if (this.prevAbsPosFrame != -1) {
    }
    return false;
  }

  function calcPrevAbsPos() {
    // computeVelocity@3928
    if (!this.computeVelocity()) {
      this.prevAbsPos = null;
    } else {
      if (hxd.$Timer.frameCount > this.prevAbsPosFrame) {
        this.prevAbsPosFrame = hxd.$Timer.frameCount;
        if (this.prevAbsPos == null) {
          // clone@4182
          this.prevAbsPos = this.absPos.clone();
        } else {
          // load@4183
          this.prevAbsPos.load(this.absPos);
        }
      }
    }
  }

  function calcAbsPos() {
    // calcPrevAbsPos@3929
    this.calcPrevAbsPos();
    // toMatrix@4363
    this.absPos._11 = this.absPos._11 * this.scaleX;
    this.absPos._12 = this.absPos._12 * this.scaleX;
    this.absPos._13 = this.absPos._13 * this.scaleX;
    this.absPos._21 = this.absPos._21 * this.scaleY;
    this.absPos._22 = this.absPos._22 * this.scaleY;
    this.absPos._23 = this.absPos._23 * this.scaleY;
    this.absPos._31 = this.absPos._31 * this.scaleZ;
    this.absPos._32 = this.absPos._32 * this.scaleZ;
    this.absPos._33 = this.absPos._33 * this.scaleZ;
    this.absPos._41 = this.x;
    this.absPos._42 = this.y;
    this.absPos._43 = this.z;
    if (this.follow != null) {
      this.follow.follow();
      if (this.flags && 8 != 0) {
        this.absPos._11 = this.absPos._11 * this.parent.absPos._11 + this.absPos._12 * this.parent.absPos._21 + this.absPos._13 * this.parent.absPos._31;
        this.absPos._12 = this.absPos._11 * this.parent.absPos._12 + this.absPos._12 * this.parent.absPos._22 + this.absPos._13 * this.parent.absPos._32;
        this.absPos._13 = this.absPos._11 * this.parent.absPos._13 + this.absPos._12 * this.parent.absPos._23 + this.absPos._13 * this.parent.absPos._33;
        this.absPos._14 = 0;
        this.absPos._21 = this.absPos._21 * this.parent.absPos._11 + this.absPos._22 * this.parent.absPos._21 + this.absPos._23 * this.parent.absPos._31;
        this.absPos._22 = this.absPos._21 * this.parent.absPos._12 + this.absPos._22 * this.parent.absPos._22 + this.absPos._23 * this.parent.absPos._32;
        this.absPos._23 = this.absPos._21 * this.parent.absPos._13 + this.absPos._22 * this.parent.absPos._23 + this.absPos._23 * this.parent.absPos._33;
        this.absPos._24 = 0;
        this.absPos._31 = this.absPos._31 * this.parent.absPos._11 + this.absPos._32 * this.parent.absPos._21 + this.absPos._33 * this.parent.absPos._31;
        this.absPos._32 = this.absPos._31 * this.parent.absPos._12 + this.absPos._32 * this.parent.absPos._22 + this.absPos._33 * this.parent.absPos._32;
        this.absPos._33 = this.absPos._31 * this.parent.absPos._13 + this.absPos._32 * this.parent.absPos._23 + this.absPos._33 * this.parent.absPos._33;
        this.absPos._34 = 0;
        this.absPos._41 = this.absPos._41 * this.parent.absPos._11 + this.absPos._42 * this.parent.absPos._21 + this.absPos._43 * this.parent.absPos._31 + this.parent.absPos._41;
        this.absPos._42 = this.absPos._41 * this.parent.absPos._12 + this.absPos._42 * this.parent.absPos._22 + this.absPos._43 * this.parent.absPos._32 + this.parent.absPos._42;
        this.absPos._43 = this.absPos._41 * this.parent.absPos._13 + this.absPos._42 * this.parent.absPos._23 + this.absPos._43 * this.parent.absPos._33 + this.parent.absPos._43;
        this.absPos._44 = 1;
        this.absPos._41 = this.x + this.follow.absPos._41;
        this.absPos._42 = this.y + this.follow.absPos._42;
        this.absPos._43 = this.z + this.follow.absPos._43;
      } else {
        // multiply3x4@4168
        this.absPos.multiply3x4(this.absPos, this.follow.absPos);
      }
    } else {
      if (this.parent != null) {
        if (this.flags && 2048 == 0) {
          this.absPos._11 = this.absPos._11 * this.parent.absPos._11 + this.absPos._12 * this.parent.absPos._21 + this.absPos._13 * this.parent.absPos._31;
          this.absPos._12 = this.absPos._11 * this.parent.absPos._12 + this.absPos._12 * this.parent.absPos._22 + this.absPos._13 * this.parent.absPos._32;
          this.absPos._13 = this.absPos._11 * this.parent.absPos._13 + this.absPos._12 * this.parent.absPos._23 + this.absPos._13 * this.parent.absPos._33;
          this.absPos._14 = 0;
          this.absPos._21 = this.absPos._21 * this.parent.absPos._11 + this.absPos._22 * this.parent.absPos._21 + this.absPos._23 * this.parent.absPos._31;
          this.absPos._22 = this.absPos._21 * this.parent.absPos._12 + this.absPos._22 * this.parent.absPos._22 + this.absPos._23 * this.parent.absPos._32;
          this.absPos._23 = this.absPos._21 * this.parent.absPos._13 + this.absPos._22 * this.parent.absPos._23 + this.absPos._23 * this.parent.absPos._33;
          this.absPos._24 = 0;
          this.absPos._31 = this.absPos._31 * this.parent.absPos._11 + this.absPos._32 * this.parent.absPos._21 + this.absPos._33 * this.parent.absPos._31;
          this.absPos._32 = this.absPos._31 * this.parent.absPos._12 + this.absPos._32 * this.parent.absPos._22 + this.absPos._33 * this.parent.absPos._32;
          this.absPos._33 = this.absPos._31 * this.parent.absPos._13 + this.absPos._32 * this.parent.absPos._23 + this.absPos._33 * this.parent.absPos._33;
          this.absPos._34 = 0;
          this.absPos._41 = this.absPos._41 * this.parent.absPos._11 + this.absPos._42 * this.parent.absPos._21 + this.absPos._43 * this.parent.absPos._31 + this.parent.absPos._41;
          this.absPos._42 = this.absPos._41 * this.parent.absPos._12 + this.absPos._42 * this.parent.absPos._22 + this.absPos._43 * this.parent.absPos._32 + this.parent.absPos._42;
          this.absPos._43 = this.absPos._41 * this.parent.absPos._13 + this.absPos._42 * this.parent.absPos._23 + this.absPos._43 * this.parent.absPos._33 + this.parent.absPos._43;
          this.absPos._44 = 1;
        }
      }
    }
    if (this.defaultTransform != null) {
      this.absPos._11 = this.defaultTransform._11 * this.absPos._11 + this.defaultTransform._12 * this.absPos._21 + this.defaultTransform._13 * this.absPos._31;
      this.absPos._12 = this.defaultTransform._11 * this.absPos._12 + this.defaultTransform._12 * this.absPos._22 + this.defaultTransform._13 * this.absPos._32;
      this.absPos._13 = this.defaultTransform._11 * this.absPos._13 + this.defaultTransform._12 * this.absPos._23 + this.defaultTransform._13 * this.absPos._33;
      this.absPos._14 = 0;
      this.absPos._21 = this.defaultTransform._21 * this.absPos._11 + this.defaultTransform._22 * this.absPos._21 + this.defaultTransform._23 * this.absPos._31;
      this.absPos._22 = this.defaultTransform._21 * this.absPos._12 + this.defaultTransform._22 * this.absPos._22 + this.defaultTransform._23 * this.absPos._32;
      this.absPos._23 = this.defaultTransform._21 * this.absPos._13 + this.defaultTransform._22 * this.absPos._23 + this.defaultTransform._23 * this.absPos._33;
      this.absPos._24 = 0;
      this.absPos._31 = this.defaultTransform._31 * this.absPos._11 + this.defaultTransform._32 * this.absPos._21 + this.defaultTransform._33 * this.absPos._31;
      this.absPos._32 = this.defaultTransform._31 * this.absPos._12 + this.defaultTransform._32 * this.absPos._22 + this.defaultTransform._33 * this.absPos._32;
      this.absPos._33 = this.defaultTransform._31 * this.absPos._13 + this.defaultTransform._32 * this.absPos._23 + this.defaultTransform._33 * this.absPos._33;
      this.absPos._34 = 0;
      this.absPos._41 = this.defaultTransform._41 * this.absPos._11 + this.defaultTransform._42 * this.absPos._21 + this.defaultTransform._43 * this.absPos._31 + this.absPos._41;
      this.absPos._42 = this.defaultTransform._41 * this.absPos._12 + this.defaultTransform._42 * this.absPos._22 + this.defaultTransform._43 * this.absPos._32 + this.absPos._42;
      this.absPos._43 = this.defaultTransform._41 * this.absPos._13 + this.defaultTransform._42 * this.absPos._23 + this.defaultTransform._43 * this.absPos._33 + this.absPos._43;
      this.absPos._44 = 1;
    }
    if (this.invPos != null) {
      this.invPos._44 = 0;
    }
  }

  function sync(_: h3d.scene.RenderContext) {}

  function syncRec(_: h3d.scene.RenderContext) {
    if (this.currentAnimation != null) {
      var old = this.parent;
      var dt = ctx.elapsedTime;
      while (this.currentAnimation != null) {
        dt = this.currentAnimation.sourceEvents(dt);
      }
      if (this.currentAnimation != null) {
        if (ctx.visibleFlag) {
          if (this.flags && 2 != 0) {
          }
        }
        if (this.flags && 4 != 0) {
        }
        if (this.flags && 64 != 0) {
          this.currentAnimation.pause(null);
        }
      }
      if (this.parent == null) {
        if (old != null) {
          return;
        }
      }
    }
    if (this.flags && 32768 == 0) {
      if (this.flags && 4 == 0) {
        if (this.flags && 2 != 0) {
        }
      }
      if (!ctx.visibleFlag) {
        return;
      }
    }
    old = ctx.visibleFlag;
    if (this.flags && 2 != 0) {
    }
    if (this.flags && 4 != 0) {
      if (this.flags && 128 != 0) {
        ctx.visibleFlag = false;
      }
    }
    if (ctx.cullingCollider != null) {
      if (this.cullingCollider != null) {
      }
    }
    if (this.flags && 4096 != 0) {
      // set_cullingCollider@3855
      this.flags = this.flags || 4096;
    } else {
      if (this.flags && 4096 != 0) {
        // set_cullingCollider@3855
      }
    }
    var prevCollider = ctx.cullingCollider;
    if (this.flags && 128 != 0) {
      ctx.cullingCollider = this.cullingCollider;
    }
    var changed = if (this.flags && 1 != 0) {
      true;
    } else {
      false;
    };
    if (changed) {
      this.calcAbsPos();
    }
    if (this.flags && 8192 != 0) {
      if (this.flags && 16384 != 0) {
        if (!changed) {
          if (!ctx.wasContextLost) {
            ctx.visibleFlag = old;
            ctx.cullingCollider = prevCollider;
            return;
          }
        }
      }
      this.flags = this.flags || 16384;
    }
    this.flags = this.flags && 262144 ^ -1;
    this.flags = this.flags || 131072;
    this.sync(ctx);
    this.flags = this.flags && 131072 ^ -1;
    if (!changed) {
    }
    if (this.flags && 262144 == 0) {
    }
    changed = true;
    if (this.flags && 262144 != 0) {
      this.calcAbsPos();
    }
    if (this.follow != null) {
    }
    if (false) {
      this.flags = this.flags || 1;
    } else {
      this.flags = this.flags && 1 ^ -1;
    }
    if (false) {
      if (this.flags && 131072 != 0) {
        this.flags = this.flags || 262144;
      }
    }
    this.lastFrame = ctx.frame;
    var p = 0;
    var len = this.children.length;
    while (len > p) {
      if (this.children.length <= p) {
        var c = null;
      }
      c = this.children.array[p];
      if (c == null) {
        break;
      }
      if (c.lastFrame != ctx.frame) {
        if (changed) {
          if (true) {
            c.flags = c.flags || 1;
          }
          c.flags = c.flags && 1 ^ -1;
          if (true) {
            if (c.flags && 131072 != 0) {
              c.flags = c.flags || 262144;
            }
          }
        }
        if (this.children.length <= p + 1) {
        }
        c.qRot(ctx);
      }
      if (this.children.length <= p) {
      }
      if (this.children.array[p] != c) {
        p = 0;
        len = this.children.length;
      }
      p++;
    }
    ctx.visibleFlag = old;
    ctx.cullingCollider = prevCollider;
  }

  function syncPos() {
    if (this.parent != null) {
      this.parent.follow();
    }
    if (this.flags && 1 != 0) {
      if (this.follow != null) {
      }
      if (false) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (false) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
      this.calcAbsPos();
      while (this.children.length > 0) {
        if (this.children.length <= 0) {
          var c = null;
        }
        c = this.children.array[0];
        0++;
        if (true) {
          c.flags = c.flags || 1;
        }
        c.flags = c.flags && 1 ^ -1;
        if (true) {
          if (c.flags && 131072 != 0) {
            c.flags = c.flags || 262144;
          }
        }
      }
    }
  }

  function emit(_: h3d.scene.RenderContext) {}

  function emitRec(_: h3d.scene.RenderContext) {
    if (this.flags && 2 != 0) {
    }
    if (this.flags && 4 != 0) {
      if (this.flags && 128 != 0) {
        if (!ctx.computingStatic) {
          return;
        }
      }
    }
    if (this.flags && 1 != 0) {
      if (this.currentAnimation != null) {
        this.currentAnimation.pause(null);
      }
      if (this.follow != null) {
      }
      if (false) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (false) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
      this.calcAbsPos();
      while (this.children.length > 0) {
        if (this.children.length <= 0) {
          var c = null;
        }
        c = this.children.array[0];
        0++;
        if (true) {
          c.flags = c.flags || 1;
        }
        c.flags = c.flags && 1 ^ -1;
        if (true) {
          if (c.flags && 131072 != 0) {
            c.flags = c.flags || 262144;
          }
        }
      }
    }
    var prevForcedScreenRatio = ctx.forcedScreenRatio;
    if (this.flags && 65536 != 0) {
      if (ctx.computeVelocity) {
        if (this.flags && 8192 == 0) {
        }
      }
    }
    if (this.flags && 4 != 0) {
      this.prevAbsPosFrame = -1;
    } else {
      // computeVelocity@3928
      if (!this.computeVelocity()) {
        this.prevAbsPosFrame = 0;
      }
    }
    // calcPrevAbsPos@3929
    this.calcPrevAbsPos();
    if (this.flags && 4 != 0) {
    }
    if (ctx.computingStatic) {
      this.emit(ctx);
      this.flags = this.flags && 65536 ^ -1;
    }
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        c = null;
      }
      c = this.children.array[0];
      0++;
      // emitRec@3935
      c.emitRec(ctx);
    }
    ctx.forcedScreenRatio = prevForcedScreenRatio;
  }

  function set_x(_: Float): Float {
    if (this.x != v) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.x = v;
    return v;
  }

  function set_y(_: Float): Float {
    if (this.y != v) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.y = v;
    return v;
  }

  function set_z(_: Float): Float {
    if (this.z != v) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.z = v;
    return v;
  }

  function set_scaleX(_: Float): Float {
    if (this.scaleX != v) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.scaleX = v;
    return v;
  }

  function set_scaleY(_: Float): Float {
    if (this.scaleY != v) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.scaleY = v;
    return v;
  }

  function set_scaleZ(_: Float): Float {
    if (this.scaleZ != v) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.scaleZ = v;
    return v;
  }

  function set_defaultTransform(_: h3d.MatrixImpl): h3d.MatrixImpl {
    this.defaultTransform = v;
    if (true) {
      this.flags = this.flags || 1;
    } else {
      this.flags = this.flags && 1 ^ -1;
    }
    if (true) {
      if (this.flags && 131072 != 0) {
        this.flags = this.flags || 262144;
      }
    }
    return v;
  }

  function getPosition(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x, this.y, this.z);
  }

  function setPosition(y: Float, z: Float, _: Float) {
    if (this.x != x) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.x = x;
    if (this.y != y) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.y = y;
    if (this.z != z) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.z = z;
  }

  function setTransform(_: h3d.MatrixImpl) {
    var s.x = 0;
    var s.y = 0;
    var s.z = 0;
    // math_sqrt@15808
    s.x = math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13);
    // math_sqrt@15808
    s.y = math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23);
    // math_sqrt@15808
    s.z = math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33);
    s.x = s.x * -1;
    s.y = s.y * -1;
    s.z = s.z * -1;
    if (this.x != mat._41) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.x = mat._41;
    if (this.y != mat._42) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.y = mat._42;
    if (this.z != mat._43) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.z = mat._43;
    if (this.scaleX != s.x) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.scaleX = s.x;
    if (this.scaleY != s.y) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.scaleY = s.y;
    if (this.scaleZ != s.z) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.scaleZ = s.z;
    // load@4183
    h3d.scene.$Object.tmpMat.load(mat);
    // prependScale@4167
    h3d.scene.$Object.tmpMat.prependScale(1 / s.x, 1 / s.y, 1 / s.z);
    // initRotateMatrix@4349
    this.qRot.initRotateMatrix(h3d.scene.$Object.tmpMat);
    if (true) {
      this.flags = this.flags || 1;
    } else {
      this.flags = this.flags && 1 ^ -1;
    }
    if (true) {
      if (this.flags && 131072 != 0) {
        this.flags = this.flags || 262144;
      }
    }
  }

  function getTransform(_: h3d.MatrixImpl): h3d.MatrixImpl {
    if (mat == null) {
      mat = new h3d.MatrixImpl@649();
    }
    // initScale@4154
    mat.initScale(this.scaleX, this.scaleY, this.scaleZ);
    // toMatrix@4363
    // multiply3x4@4168
    mat.multiply3x4(mat, h3d.scene.$Object.tmpMat);
    mat._41 = this.x;
    mat._42 = this.y;
    mat._43 = this.z;
    return mat;
  }

  function rotate(ry: Float, rz: Float, qTmp: Float, _: h3d.Quat) {
    if (qTmp == null) {
      qTmp = new h3d.Quat@656(null, null, null, null);
    }
    if (true) {
      this.flags = this.flags || 1;
    } else {
      this.flags = this.flags && 1 ^ -1;
    }
    if (true) {
      if (this.flags && 131072 != 0) {
        this.flags = this.flags || 262144;
      }
    }
  }

  function setRotation(ry: Float, rz: Float, _: Float) {
    // initRotation@4351
    this.qRot.initRotation(rx, ry, rz);
    if (true) {
      this.flags = this.flags || 1;
    } else {
      this.flags = this.flags && 1 ^ -1;
    }
    if (true) {
      if (this.flags && 131072 != 0) {
        this.flags = this.flags || 262144;
      }
    }
  }

  function setRotationAxis(ay: Float, az: Float, angle: Float, _: Float) {
    // initRotateAxis@4348
    initRotateAxis(this.qRot, ax, ay, az, angle);
    if (true) {
      this.flags = this.flags || 1;
    } else {
      this.flags = this.flags && 1 ^ -1;
    }
    if (true) {
      if (this.flags && 131072 != 0) {
        this.flags = this.flags || 262144;
      }
    }
  }

  function setDirection(up: h3d.VectorImpl, _: h3d.VectorImpl) {
    // initDirection@4347
    this.qRot.initDirection(v, up);
    if (true) {
      this.flags = this.flags || 1;
    } else {
      this.flags = this.flags && 1 ^ -1;
    }
    if (true) {
      if (this.flags && 131072 != 0) {
        this.flags = this.flags || 262144;
      }
    }
  }

  function getLocalDirection(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(1 - 2 * this.qRot.y * this.qRot.y + this.qRot.z * this.qRot.z, 2 * this.qRot.x * this.qRot.y + this.qRot.z * this.qRot.w, 2 * this.qRot.x * this.qRot.z - this.qRot.y * this.qRot.w);
  }

  function getRotationQuat(): h3d.Quat {
    return this.qRot;
  }

  function setRotationQuat(_: h3d.Quat) {
    this.qRot = q;
    if (true) {
      this.flags = this.flags || 1;
    } else {
      this.flags = this.flags && 1 ^ -1;
    }
    if (true) {
      if (this.flags && 131072 != 0) {
        this.flags = this.flags || 262144;
      }
    }
  }

  function scale(_: Float) {
    if (this.scaleX != this.scaleX * v) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.scaleX = this.scaleX * v;
    if (this.scaleY != this.scaleY * v) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.scaleY = this.scaleY * v;
    if (this.scaleZ != this.scaleZ * v) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.scaleZ = this.scaleZ * v;
    if (true) {
      this.flags = this.flags || 1;
    } else {
      this.flags = this.flags && 1 ^ -1;
    }
    if (true) {
      if (this.flags && 131072 != 0) {
        this.flags = this.flags || 262144;
      }
    }
  }

  function setScale(_: Float) {
    if (this.scaleX != v) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.scaleX = v;
    if (this.scaleY != v) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.scaleY = v;
    if (this.scaleZ != v) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.scaleZ = v;
    if (true) {
      this.flags = this.flags || 1;
    } else {
      this.flags = this.flags && 1 ^ -1;
    }
    if (true) {
      if (this.flags && 131072 != 0) {
        this.flags = this.flags || 262144;
      }
    }
  }

  function toString(): <none> {
    // getClass@15771
    // getClassName@15770
    // split@7
    // pop@63
    if (this.name == null) {
    } else {
      // __add__@21
      // __add__@21
    }
    // __add__@21
    return getClassName(getClass(this)).split(".").pop() + "(" + this.name + ")";
  }

  function getChildAt(_: Int): h3d.scene.Object {
    if (this.children.length <= n) {
    }
    return this.children.array[n];
  }

  function getChildIndex(_: h3d.scene.Object): Int {
    while (this.children.length > 0) {
      var i = 0;
      i++;
      if (this.children.length <= i) {
      }
      if (this.children.array[i] == o) {
        return i;
      }
    }
    return -1;
  }

  function get_numChildren(): Int {
    return this.children.length;
  }

  function iterator(): hxd.impl.ArrayIterator_h3d_scene_Object {
    return new hxd.impl.ArrayIterator_h3d_scene_Object@15691(this.children);
  }

  function __string(): hl.Bytes {
    // toString@3956
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class h3d.scene._Object.$ObjectFlags_Impl_ extends hl.Class {
  var FPosChanged: Int;
  var FVisible: Int;
  var FCulled: Int;
  var FFollowPositionOnly: Int;
  var FLightCameraCenter: Int;
  var FAllocated: Int;
  var FAlwaysSyncAnimation: Int;
  var FInheritCulled: Int;
  var FModelRoot: Int;
  var FIgnoreBounds: Int;
  var FIgnoreCollide: Int;
  var FIgnoreParentTransform: Int;
  var FCullingColliderInherited: Int;
  var FFixedPosition: Int;
  var FFixedPositionSynced: Int;
  var FAlwaysSync: Int;
  var FDrawn: Int;
  var FInSync: Int;
  var FPosChangedInSync: Int;
  var FForceBounds: Int;

  dynamic function _hx_new(): Int {
    return value;
  }

  dynamic function has(f: Int): Bool {
    if (this && f != 0) {
    }
    return false;
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function toString(): <none> {
    var s = "";
    if (this && 1 != 0) {
      // __add__@21
      s = s + " | PosChanged";
    }
    if (this && 2 != 0) {
      // __add__@21
      s = s + " | Visible";
    }
    if (this && 4 != 0) {
      // __add__@21
      s = s + " | Culled";
    }
    if (this && 8 != 0) {
      // __add__@21
      s = s + " | FollowPositionOnly";
    }
    if (this && 16 != 0) {
      // __add__@21
      s = s + " | LightCameraCenter";
    }
    if (this && 32 != 0) {
      // __add__@21
      s = s + " | Allocated";
    }
    if (this && 64 != 0) {
      // __add__@21
      s = s + " | AlwaysSyncAnimation";
    }
    if (this && 128 != 0) {
      // __add__@21
      s = s + " | InheritCulled";
    }
    if (this && 256 != 0) {
      // __add__@21
      s = s + " | ModelRoot";
    }
    if (this && 512 != 0) {
      // __add__@21
      s = s + " | IgnoreBounds";
    }
    if (this && 1024 != 0) {
      // __add__@21
      s = s + " | IgnoreCollide";
    }
    if (this && 2048 != 0) {
      // __add__@21
      s = s + " | IgnoreParentTransform";
    }
    if (this && 4096 != 0) {
      // __add__@21
      s = s + " | CullingColliderInherited";
    }
    if (this && 8192 != 0) {
      // __add__@21
      s = s + " | FixedPosition";
    }
    if (this && 16384 != 0) {
      // __add__@21
      s = s + " | FixedPositionSynced";
    }
    if (this && 32768 != 0) {
      // __add__@21
      s = s + " | AlwaysSync";
    }
    if (this && 65536 != 0) {
      // __add__@21
      s = s + " | Drawn";
    }
    if (this && 131072 != 0) {
      // __add__@21
      s = s + " | InSync";
    }
    if (this && 262144 != 0) {
      // __add__@21
      s = s + " | PosChangedInSync";
    }
    if (this && 524288 != 0) {
      // __add__@21
      s = s + " | FForceBounds";
    }
    if (s.length > 0) {
      // substr@8
      s = s.substr(3, null);
    }
    return s;
  }

  dynamic function set(f: Int, b: Bool): Bool {
    if (b) {
    }
    return b;
  }
}

