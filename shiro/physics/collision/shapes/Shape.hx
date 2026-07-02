// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.shapes.Shape {
  var shapeType: Int;

  static function transformed(shape: shiro.physics.collision.shapes.Shape, position: other, rotation: other, scale: other): shiro.physics.collision.shapes.Shape {
    if (0.000001 <= scale.x) {
      if (0.000001 <= scale.y) {
      }
    }
    // string@388
    // __add__@21
    // thrown@23
    throw thrown("Invalid scale " + string(scale))
    if (1 - scale.x * 1 - scale.x + 1 - scale.y * 1 - scale.y + 1 - scale.z * 1 - scale.z > 0.00000001) {
      shape = new shiro.physics.collision.shapes.ScaledShape@36148(shape, scale);
    }
    if (position.x == 0) {
      if (position.y == 0) {
      }
    }
    if (position.z == 0) {
      if (rotation.x == 0) {
        if (rotation.y == 0) {
        }
      }
      if (rotation.z == 0) {
      }
    }
    if (false) {
      return shape;
    }
    var compound = new shiro.physics.collision.shapes.CompoundShape@36073();
    // addSubShape@41357
    compound.addSubShape(shape, new shiro.physics.math.Vec3Impl@1637(position.x, position.y, position.z), new shiro.physics.math.Vec3Impl@1637(rotation.x, rotation.y, rotation.z));
    return compound;
  }

  static function fromHeaps(col: h3d.col.Collider): shiro.physics.collision.shapes.Shape {
    if (col == null) {
      return new shiro.physics.collision.shapes.EmptyShape@36156();
    }
    // check@14
    var obj = if (h3d.col.$ObjectCollider.check(col)) {
      col;
    } else {
      null;
    };
    if (obj != null) {
      // fromHeaps@10313
      col = fromHeaps(obj.collider);
      var mat = obj.obj.defaultTransform;
      if (mat != null) {
        // isIdentity@4148
        if (!mat.isIdentity()) {
          // getEulerAngles@4187
          // math_sqrt@15808
          // math_sqrt@15808
          // math_sqrt@15808
        }
      }
    }
    if (0.000001 <= new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).x) {
      if (0.000001 <= new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).y) {
      }
    }
    // string@388
    // __add__@21
    // thrown@23
    throw thrown("Invalid scale " + string(new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1)))
    if (1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).x * 1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).x + 1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).y * 1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).y + 1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).z * 1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).z > 0.00000001) {
    }
    if (mat._41 == 0) {
      if (mat._42 == 0) {
      }
    }
    if (mat._43 == 0) {
      if (mat.getEulerAngles().x == 0) {
        if (mat.getEulerAngles().y == 0) {
        }
      }
      if (mat.getEulerAngles().z == 0) {
      }
    }
    col = if (false) {
      new shiro.physics.collision.shapes.ScaledShape@36148(reg11, new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1));
    } else {
      // addSubShape@41357
      new shiro.physics.collision.shapes.CompoundShape@36073().addSubShape(col, new shiro.physics.math.Vec3Impl@1637(mat._41, mat._42, mat._43), new shiro.physics.math.Vec3Impl@1637(mat.getEulerAngles().x, mat.getEulerAngles().y, mat.getEulerAngles().z));
      new shiro.physics.collision.shapes.CompoundShape@36073();
    };
    return col;
    // check@14
    var opt = if (h3d.col.$OptimizedCollider.check(col)) {
      col;
    } else {
      null;
    };
    if (opt != null) {
      // fromHeaps@10313
      return fromHeaps(opt.b);
    }
    // check@14
    var trans = if (h3d.col.$TransformCollider.check(col)) {
      col;
    } else {
      null;
    };
    if (trans != null) {
      mat = trans.mat;
      // fromHeaps@10313
      var s = fromHeaps(trans.collider);
      // getEulerAngles@4187
      // math_sqrt@15808
      // math_sqrt@15808
      // math_sqrt@15808
    }
    if (0.000001 <= new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).x) {
      if (0.000001 <= new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).y) {
      }
    }
    // string@388
    // __add__@21
    // thrown@23
    throw thrown("Invalid scale " + string(new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1)))
    if (1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).x * 1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).x + 1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).y * 1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).y + 1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).z * 1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).z > 0.00000001) {
    }
    if (mat._41 == 0) {
      if (mat._42 == 0) {
      }
    }
    if (mat._43 == 0) {
      if (mat.getEulerAngles().x == 0) {
        if (mat.getEulerAngles().y == 0) {
        }
      }
      if (mat.getEulerAngles().z == 0) {
      }
    }
    if (false) {
      return new shiro.physics.collision.shapes.ScaledShape@36148(reg11, new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1));
    }
    // addSubShape@41357
    new shiro.physics.collision.shapes.CompoundShape@36073().addSubShape(new shiro.physics.collision.shapes.ScaledShape@36148(reg11, new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1)), new shiro.physics.math.Vec3Impl@1637(mat._41, mat._42, mat._43), new shiro.physics.math.Vec3Impl@1637(mat.getEulerAngles().x, mat.getEulerAngles().y, mat.getEulerAngles().z));
    return new shiro.physics.collision.shapes.CompoundShape@36073();
    var position = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    var rotation = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    // check@14
    var group = if (h3d.col.$GroupCollider.check(col)) {
      col;
    } else {
      null;
    };
    if (group != null) {
      var compound = new shiro.physics.collision.shapes.CompoundShape@36073();
      while (group.colliders.length > 0) {
        if (group.colliders.length <= 0) {
          var c = null;
        }
        c = group.colliders.array[0];
        0++;
        // fromHeaps@10313
        s = fromHeaps(c);
        // check@14
        if (shiro.physics.collision.shapes.$CompoundShape.check(s)) {
          var sc = s;
        }
        sc = null;
        if (sc != null) {
          while (sc.subShapes.length > 0) {
            if (sc.subShapes.length <= 0) {
              var ss = null;
            }
            ss = sc.subShapes.array[0];
            0++;
            // addSubShape@41357
            compound.addSubShape(ss.shape, ss.position, new shiro.physics.math.Vec3Impl@1637(2 * ss.rotation.value.y * ss.rotation.value.y + ss.rotation.value.z * ss.rotation.value.z, ss.rotation.value.y * ss.rotation.value.y + ss.rotation.value.z * ss.rotation.value.z, ss.rotation.value.z * ss.rotation.value.z));
          }
        }
        // addSubShape@41357
        compound.addSubShape(s, null, null);
      }
      return compound;
    }
    // fromHeapsSimple@10314
    var shape = fromHeapsSimple(col, position, rotation);
    if (shape != null) {
    }
    if (0.000001 <= new shiro.physics.math.Vec3Impl@1637(1, 1, 1).x) {
      if (0.000001 <= new shiro.physics.math.Vec3Impl@1637(1, 1, 1).y) {
      }
    }
    // string@388
    // __add__@21
    // thrown@23
    throw thrown("Invalid scale " + string(new shiro.physics.math.Vec3Impl@1637(1, 1, 1)))
    if (1 - new shiro.physics.math.Vec3Impl@1637(1, 1, 1).x * 1 - new shiro.physics.math.Vec3Impl@1637(1, 1, 1).x + 1 - new shiro.physics.math.Vec3Impl@1637(1, 1, 1).y * 1 - new shiro.physics.math.Vec3Impl@1637(1, 1, 1).y + 1 - new shiro.physics.math.Vec3Impl@1637(1, 1, 1).z * 1 - new shiro.physics.math.Vec3Impl@1637(1, 1, 1).z > 0.00000001) {
    }
    if (position.x == 0) {
      if (position.y == 0) {
      }
    }
    if (position.z == 0) {
      if (rotation.x == 0) {
        if (rotation.y == 0) {
        }
      }
      if (rotation.z == 0) {
      }
    }
    if (false) {
      return new shiro.physics.collision.shapes.ScaledShape@36148(reg11, new shiro.physics.math.Vec3Impl@1637(1, 1, 1));
    }
    // addSubShape@41357
    new shiro.physics.collision.shapes.CompoundShape@36073().addSubShape(new shiro.physics.collision.shapes.ScaledShape@36148(reg11, new shiro.physics.math.Vec3Impl@1637(1, 1, 1)), new shiro.physics.math.Vec3Impl@1637(position.x, position.y, position.z), new shiro.physics.math.Vec3Impl@1637(rotation.x, rotation.y, rotation.z));
    return new shiro.physics.collision.shapes.CompoundShape@36073();
    // string@388
    // __add__@21
    // thrown@23
    throw thrown("Don't know how to convert shape " + string(col))
  }

  static function fromHeapsSimple(col: h3d.col.Collider, position: other, rotation: other): shiro.physics.collision.shapes.Shape {
    // check@14
    var sphere = if (h3d.col.$Sphere.check(col)) {
      col;
    } else {
      null;
    };
    if (sphere != null) {
      // fromHeaps@41397
      return fromHeaps(sphere, position, rotation);
    }
    // check@14
    var box = if (h3d.col.$OrientedBounds.check(col)) {
      col;
    } else {
      null;
    };
    if (box != null) {
      // fromHeaps@23407
      return fromHeaps(box, position, rotation);
    }
    // check@14
    var capsule = if (h3d.col.$Capsule.check(col)) {
      col;
    } else {
      null;
    };
    if (capsule != null) {
      // fromHeaps@28081
      return fromHeaps(capsule, position, rotation);
    }
    // check@14
    var cylinder = if (h3d.col.$Cylinder.check(col)) {
      col;
    } else {
      null;
    };
    if (cylinder != null) {
      // fromHeaps@41420
      return fromHeaps(cylinder, position, rotation);
    }
    // check@14
    var poly = if (h3d.col.$PolygonBuffer.check(col)) {
      col;
    } else {
      null;
    };
    if (poly != null) {
      position.x = 0;
      position.y = 0;
      position.z = 0;
      rotation.x = 0;
      rotation.y = 0;
      rotation.z = 0;
      if (poly.isConvex) {
        // fromHeaps@37227
        return fromHeaps(poly);
      }
      // fromHeaps@12113
      return fromHeaps(poly);
    }
    // check@14
    var skin = if (h3d.col.$SkinCollider.check(col)) {
      col;
    } else {
      null;
    };
    if (skin != null) {
      // applyTransform@29818
      skin.applyTransform();
      poly = skin.transform;
      position.x = 0;
      position.y = 0;
      position.z = 0;
      rotation.x = 0;
      rotation.y = 0;
      rotation.z = 0;
      // fromHeaps@12113
      return fromHeaps(poly);
    }
    return null;
  }

  function getType(): Int {
    return this.shapeType;
  }

  function isConvex(): Bool {
    // isConvex@41339
    return isConvex(this.shapeType);
  }

  function toString(): <none> {
    throw null
  }

  function mustBeStatic(): Bool {
    return false;
  }

  function getLocalBounds(): other {
    throw null
  }

  function getLocalBoundsToBuffer(_: other) {
    throw null
  }

  function getSurfaceNormal(_: other): other {
    throw null
  }

  function raycast(scale: other, transform: other, infos: other, _: other): Bool {
    throw null
  }

  function isScaleValid(_: other): Bool {
    throw null
  }

  function makeScaleValid(_: other) {
    throw null
  }

  function __string(): hl.Bytes {
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class shiro.physics.collision.shapes.$Shape extends hl.Class {

  dynamic function transformed(position: other, rotation: other, scale: other): shiro.physics.collision.shapes.Shape {
    if (0.000001 <= scale.x) {
      if (0.000001 <= scale.y) {
      }
    }
    // string@388
    // __add__@21
    // thrown@23
    throw thrown("Invalid scale " + string(scale))
    if (1 - scale.x * 1 - scale.x + 1 - scale.y * 1 - scale.y + 1 - scale.z * 1 - scale.z > 0.00000001) {
      shape = new shiro.physics.collision.shapes.ScaledShape@36148(shape, scale);
    }
    if (position.x == 0) {
      if (position.y == 0) {
      }
    }
    if (position.z == 0) {
      if (rotation.x == 0) {
        if (rotation.y == 0) {
        }
      }
      if (rotation.z == 0) {
      }
    }
    if (false) {
      return shape;
    }
    var compound = new shiro.physics.collision.shapes.CompoundShape@36073();
    // addSubShape@41357
    compound.addSubShape(shape, new shiro.physics.math.Vec3Impl@1637(position.x, position.y, position.z), new shiro.physics.math.Vec3Impl@1637(rotation.x, rotation.y, rotation.z));
    return compound;
  }

  dynamic function fromHeaps(): shiro.physics.collision.shapes.Shape {
    if (col == null) {
      return new shiro.physics.collision.shapes.EmptyShape@36156();
    }
    // check@14
    var obj = if (h3d.col.$ObjectCollider.check(col)) {
      col;
    } else {
      null;
    };
    if (obj != null) {
      // fromHeaps@10313
      col = fromHeaps(obj.collider);
      var mat = obj.obj.defaultTransform;
      if (mat != null) {
        // isIdentity@4148
        if (!mat.isIdentity()) {
          // getEulerAngles@4187
          // math_sqrt@15808
          // math_sqrt@15808
          // math_sqrt@15808
        }
      }
    }
    if (0.000001 <= new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).x) {
      if (0.000001 <= new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).y) {
      }
    }
    // string@388
    // __add__@21
    // thrown@23
    throw thrown("Invalid scale " + string(new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1)))
    if (1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).x * 1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).x + 1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).y * 1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).y + 1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).z * 1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).z > 0.00000001) {
    }
    if (mat._41 == 0) {
      if (mat._42 == 0) {
      }
    }
    if (mat._43 == 0) {
      if (mat.getEulerAngles().x == 0) {
        if (mat.getEulerAngles().y == 0) {
        }
      }
      if (mat.getEulerAngles().z == 0) {
      }
    }
    col = if (false) {
      new shiro.physics.collision.shapes.ScaledShape@36148(reg11, new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1));
    } else {
      // addSubShape@41357
      new shiro.physics.collision.shapes.CompoundShape@36073().addSubShape(col, new shiro.physics.math.Vec3Impl@1637(mat._41, mat._42, mat._43), new shiro.physics.math.Vec3Impl@1637(mat.getEulerAngles().x, mat.getEulerAngles().y, mat.getEulerAngles().z));
      new shiro.physics.collision.shapes.CompoundShape@36073();
    };
    return col;
    // check@14
    var opt = if (h3d.col.$OptimizedCollider.check(col)) {
      col;
    } else {
      null;
    };
    if (opt != null) {
      // fromHeaps@10313
      return fromHeaps(opt.b);
    }
    // check@14
    var trans = if (h3d.col.$TransformCollider.check(col)) {
      col;
    } else {
      null;
    };
    if (trans != null) {
      mat = trans.mat;
      // fromHeaps@10313
      var s = fromHeaps(trans.collider);
      // getEulerAngles@4187
      // math_sqrt@15808
      // math_sqrt@15808
      // math_sqrt@15808
    }
    if (0.000001 <= new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).x) {
      if (0.000001 <= new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).y) {
      }
    }
    // string@388
    // __add__@21
    // thrown@23
    throw thrown("Invalid scale " + string(new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1)))
    if (1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).x * 1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).x + 1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).y * 1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).y + 1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).z * 1 - new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1).z > 0.00000001) {
    }
    if (mat._41 == 0) {
      if (mat._42 == 0) {
      }
    }
    if (mat._43 == 0) {
      if (mat.getEulerAngles().x == 0) {
        if (mat.getEulerAngles().y == 0) {
        }
      }
      if (mat.getEulerAngles().z == 0) {
      }
    }
    if (false) {
      return new shiro.physics.collision.shapes.ScaledShape@36148(reg11, new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1));
    }
    // addSubShape@41357
    new shiro.physics.collision.shapes.CompoundShape@36073().addSubShape(new shiro.physics.collision.shapes.ScaledShape@36148(reg11, new shiro.physics.math.Vec3Impl@1637(math_sqrt(mat._11 * mat._11 + mat._12 * mat._12 + mat._13 * mat._13) * -1, math_sqrt(mat._21 * mat._21 + mat._22 * mat._22 + mat._23 * mat._23) * -1, math_sqrt(mat._31 * mat._31 + mat._32 * mat._32 + mat._33 * mat._33) * -1)), new shiro.physics.math.Vec3Impl@1637(mat._41, mat._42, mat._43), new shiro.physics.math.Vec3Impl@1637(mat.getEulerAngles().x, mat.getEulerAngles().y, mat.getEulerAngles().z));
    return new shiro.physics.collision.shapes.CompoundShape@36073();
    var position = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    var rotation = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    // check@14
    var group = if (h3d.col.$GroupCollider.check(col)) {
      col;
    } else {
      null;
    };
    if (group != null) {
      var compound = new shiro.physics.collision.shapes.CompoundShape@36073();
      while (group.colliders.length > 0) {
        if (group.colliders.length <= 0) {
          var c = null;
        }
        c = group.colliders.array[0];
        0++;
        // fromHeaps@10313
        s = fromHeaps(c);
        // check@14
        if (shiro.physics.collision.shapes.$CompoundShape.check(s)) {
          var sc = s;
        }
        sc = null;
        if (sc != null) {
          while (sc.subShapes.length > 0) {
            if (sc.subShapes.length <= 0) {
              var ss = null;
            }
            ss = sc.subShapes.array[0];
            0++;
            // addSubShape@41357
            compound.addSubShape(ss.shape, ss.position, new shiro.physics.math.Vec3Impl@1637(2 * ss.rotation.value.y * ss.rotation.value.y + ss.rotation.value.z * ss.rotation.value.z, ss.rotation.value.y * ss.rotation.value.y + ss.rotation.value.z * ss.rotation.value.z, ss.rotation.value.z * ss.rotation.value.z));
          }
        }
        // addSubShape@41357
        compound.addSubShape(s, null, null);
      }
      return compound;
    }
    // fromHeapsSimple@10314
    var shape = fromHeapsSimple(col, position, rotation);
    if (shape != null) {
    }
    if (0.000001 <= new shiro.physics.math.Vec3Impl@1637(1, 1, 1).x) {
      if (0.000001 <= new shiro.physics.math.Vec3Impl@1637(1, 1, 1).y) {
      }
    }
    // string@388
    // __add__@21
    // thrown@23
    throw thrown("Invalid scale " + string(new shiro.physics.math.Vec3Impl@1637(1, 1, 1)))
    if (1 - new shiro.physics.math.Vec3Impl@1637(1, 1, 1).x * 1 - new shiro.physics.math.Vec3Impl@1637(1, 1, 1).x + 1 - new shiro.physics.math.Vec3Impl@1637(1, 1, 1).y * 1 - new shiro.physics.math.Vec3Impl@1637(1, 1, 1).y + 1 - new shiro.physics.math.Vec3Impl@1637(1, 1, 1).z * 1 - new shiro.physics.math.Vec3Impl@1637(1, 1, 1).z > 0.00000001) {
    }
    if (position.x == 0) {
      if (position.y == 0) {
      }
    }
    if (position.z == 0) {
      if (rotation.x == 0) {
        if (rotation.y == 0) {
        }
      }
      if (rotation.z == 0) {
      }
    }
    if (false) {
      return new shiro.physics.collision.shapes.ScaledShape@36148(reg11, new shiro.physics.math.Vec3Impl@1637(1, 1, 1));
    }
    // addSubShape@41357
    new shiro.physics.collision.shapes.CompoundShape@36073().addSubShape(new shiro.physics.collision.shapes.ScaledShape@36148(reg11, new shiro.physics.math.Vec3Impl@1637(1, 1, 1)), new shiro.physics.math.Vec3Impl@1637(position.x, position.y, position.z), new shiro.physics.math.Vec3Impl@1637(rotation.x, rotation.y, rotation.z));
    return new shiro.physics.collision.shapes.CompoundShape@36073();
    // string@388
    // __add__@21
    // thrown@23
    throw thrown("Don't know how to convert shape " + string(col))
  }

  dynamic function fromHeapsSimple(position: other, rotation: other): shiro.physics.collision.shapes.Shape {
    // check@14
    var sphere = if (h3d.col.$Sphere.check(col)) {
      col;
    } else {
      null;
    };
    if (sphere != null) {
      // fromHeaps@41397
      return fromHeaps(sphere, position, rotation);
    }
    // check@14
    var box = if (h3d.col.$OrientedBounds.check(col)) {
      col;
    } else {
      null;
    };
    if (box != null) {
      // fromHeaps@23407
      return fromHeaps(box, position, rotation);
    }
    // check@14
    var capsule = if (h3d.col.$Capsule.check(col)) {
      col;
    } else {
      null;
    };
    if (capsule != null) {
      // fromHeaps@28081
      return fromHeaps(capsule, position, rotation);
    }
    // check@14
    var cylinder = if (h3d.col.$Cylinder.check(col)) {
      col;
    } else {
      null;
    };
    if (cylinder != null) {
      // fromHeaps@41420
      return fromHeaps(cylinder, position, rotation);
    }
    // check@14
    var poly = if (h3d.col.$PolygonBuffer.check(col)) {
      col;
    } else {
      null;
    };
    if (poly != null) {
      position.x = 0;
      position.y = 0;
      position.z = 0;
      rotation.x = 0;
      rotation.y = 0;
      rotation.z = 0;
      if (poly.isConvex) {
        // fromHeaps@37227
        return fromHeaps(poly);
      }
      // fromHeaps@12113
      return fromHeaps(poly);
    }
    // check@14
    var skin = if (h3d.col.$SkinCollider.check(col)) {
      col;
    } else {
      null;
    };
    if (skin != null) {
      // applyTransform@29818
      skin.applyTransform();
      poly = skin.transform;
      position.x = 0;
      position.y = 0;
      position.z = 0;
      rotation.x = 0;
      rotation.y = 0;
      rotation.z = 0;
      // fromHeaps@12113
      return fromHeaps(poly);
    }
    return null;
  }
}

class shiro.physics.collision.shapes._Shape.$ShapeType_Impl_ extends hl.Class {
  var Sphere: Int;
  var Box: Int;
  var Capsule: Int;
  var Cylinder: Int;
  var ConvexHull: Int;
  var Triangle: Int;
  var Mesh: Int;
  var Compound: Int;
  var Scaled: Int;
  var Empty: Int;
  var ShapeCount: Int;

  dynamic function isConvex(): Bool {
    if (6 > this) {
    }
    return false;
  }

  dynamic function toString(): <none> {
    switch (this) {
      default:
        return "Unknown";
        return "Sphere";
        return "Box";
        return "Capsule";
        return "Cylinder";
        return "ConvexHull";
        return "Triangle";
        return "Mesh";
        return "Compound";
        return "Scaled";
        return "Empty";
    }
  }
}

