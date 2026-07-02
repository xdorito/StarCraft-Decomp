// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.$CollisionType extends hl.Enum {
  var All: other;

  dynamic function InSpace(_: h3d.VectorImpl): other {
    return InSpace(reg0, reg1);
  }

  dynamic function OnPlanet(_: h3d.VectorImpl): other {
    return OnPlanet(reg0, reg1);
  }

  dynamic function Ship(): other {
    return Ship(reg0);
  }

  dynamic function Persona(): other {
    return Persona(reg0);
  }
}

class logic.$CollisionManager extends hl.Class {
  var EPSILON: Float;

  dynamic function getMeshes(out: hl.types.ArrayObj): hl.types.ArrayObj {
    if (out == null) {
      // alloc_array@333
      // <none>@334
      out = <none>(alloc_array([missing expr], 0));
    }
    // isFX@12244
    if (isFX(obj)) {
      return out;
    }
    // check@14
    var m = if (h3d.scene.$Mesh.check(obj)) {
      obj;
    } else {
      null;
    };
    if (m != null) {
      // push@64
    }
    while (obj.children.length > 0) {
      reg14++;
      if (obj.children.length <= 0) {
        var c = null;
      }
      c = obj.children.array[0];
      // getMeshes@12243
    }
    return out;
  }

  dynamic function meshToShapes(opts: other): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var shapes = <none>(alloc_array([missing expr], 0));
    // isOfType@387
    if (isOfType(mesh.primitive, h3d.prim.$HMDModel)) {
      // check@14
      var prim = if (h3d.prim.$HMDModel.check(mesh.primitive)) {
        mesh.primitive;
      } else {
        null;
      };
      if (prim.colliderData == null) {
        if (opts != null) {
        }
        if (!null) {
          return null;
        }
      }
      // getCollider@4701
      var hcol = prim.getCollider();
      var forceLegacy = false;
      if ($Main.PREFS.collisionHmdProps) {
        var assetName = prim.lib.resource.entry.name;
        if (assetName == "cylinderCollider.fbx") {
        }
        forceLegacy = false;
      }
      if (prim.colliderData != null) {
        if ($Main.PREFS.collisionHmdProps) {
        }
      }
      if (!forceLegacy) {
        // fromHeaps@10313
        var shape = fromHeaps(hcol);
        // push@64
      } else {
        // check@14
        var collider = if (h3d.col.$OptimizedCollider.check(hcol)) {
          hcol;
        } else {
          null;
        };
        if (collider != null) {
          // check@14
          var col = if (h3d.col.$PolygonBuffer.check(collider.b)) {
            collider.b;
          } else {
            null;
          };
          if (col != null) {
            // fromHeaps@37227
            shape = fromHeaps(col);
            // push@64
          } else {
            collider = collider.b;
            while (collider.colliders.length > 0) {
              if (collider.colliders.length <= 0) {
                col = null;
              }
              col = collider.colliders.array[0];
              0++;
              // check@14
              if (h3d.col.$PolygonBuffer.check(col)) {
                col = col;
              }
              col = null;
              if (col != null) {
                // fromHeaps@37227
                shape = fromHeaps(col);
                // push@64
              }
            }
          }
        }
      }
    } else {
      if (opts != null) {
      }
      if (null) {
        // isOfType@387
      }
      if (isOfType(mesh.primitive, h3d.prim.$Cube)) {
        // check@14
        var cube = if (h3d.prim.$Cube.check(mesh.primitive)) {
          mesh.primitive;
        } else {
          null;
        };
        var halfExtent = new shiro.physics.math.Vec3Impl@1637(cube.sizeX * 0.5, cube.sizeY * 0.5, cube.sizeZ * 0.5);
        shape = new shiro.physics.collision.shapes.BoxShape@4879(halfExtent);
        // push@64
      } else {
        if (opts != null) {
        }
        if (null) {
          // isOfType@387
          if (isOfType(mesh.primitive, h3d.prim.$Polygon)) {
            // check@14
            var poly = if (h3d.prim.$Polygon.check(mesh.primitive)) {
              mesh.primitive;
            } else {
              null;
            };
            // alloc_bytes@14396
            // allocF32@56
            var points = allocF32(alloc_bytes(0), 0);
            while (poly.points.length > 0) {
              if (poly.points.length <= 0) {
                var p = null;
              }
              p = poly.points.array[0];
              0++;
              // push@200
              // push@200
              // push@200
            }
            if (poly.idx != null) {
              // alloc_bytes@14396
              // allocI32@53
              var idx = allocI32(alloc_bytes(0), 0);
              while (poly.idx.length > 0) {
                reg35++;
                if (poly.idx.length <= 0) {
                }
                var i = 0;
                // push@302
              }
              shape = new shiro.physics.collision.shapes.ConvexHullShape@7067(points, idx);
              // push@64
            }
          }
        }
      }
    }
    return shapes;
  }

  dynamic function __constructor__() {
    if (this.onCollision == null) {
      // closure : onCollision@5336
      this.onCollision = this.onCollision;
    }
    this.lockReason = null;
    this.checkBoxDynamic = null;
    this.interceptions = null;
    // alloc_array@333
    // <none>@334
    this.dynamics = <none>(alloc_array([missing expr], 0));
    this.origin = new h3d.VectorImpl@664(0, 0, 0);
    this.type = [unknown enum variant];
    this.active = true;
    this.dirty = true;
  }

  dynamic function isFX(): Bool {
    // isOfType@387
    if (!isOfType(obj, hrt.prefab.fx.$FX)) {
      // isOfType@387
    }
    if (!isOfType(obj, hrt.prefab.fx.$FXAnimation)) {
    }
    return true;
  }
}

class logic.CollisionManager {
  var active: Bool;
  var bodyCount: Int;
  var dirty: Bool;
  var type: other;
  var physicalWorld: shiro.physics.collision.PhysicsWorld;
  var worldId: Int;
  var origin: h3d.VectorImpl;
  var planet: ent.Planet;
  var dynamics: hl.types.ArrayObj;
  var interceptions: hl.types.ArrayObj;
  var checkBoxDynamic: other;
  var lastOrbit: ent.Planet;
  var lastModeProps: Bool;
  var lastModeHmdProps: Bool;
  var lockReason: <none>;
  static var EPSILON: Float;

  dynamic function onCollision(_: other) {}

  static function getMeshes(obj: h3d.scene.Object, out: hl.types.ArrayObj): hl.types.ArrayObj {
    if (out == null) {
      // alloc_array@333
      // <none>@334
      out = <none>(alloc_array([missing expr], 0));
    }
    // isFX@12244
    if (isFX(obj)) {
      return out;
    }
    // check@14
    var m = if (h3d.scene.$Mesh.check(obj)) {
      obj;
    } else {
      null;
    };
    if (m != null) {
      // push@64
    }
    while (obj.children.length > 0) {
      reg14++;
      if (obj.children.length <= 0) {
        var c = null;
      }
      c = obj.children.array[0];
      // getMeshes@12243
    }
    return out;
  }

  static function meshToShapes(mesh: h3d.scene.Mesh, opts: other): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var shapes = <none>(alloc_array([missing expr], 0));
    // isOfType@387
    if (isOfType(mesh.primitive, h3d.prim.$HMDModel)) {
      // check@14
      var prim = if (h3d.prim.$HMDModel.check(mesh.primitive)) {
        mesh.primitive;
      } else {
        null;
      };
      if (prim.colliderData == null) {
        if (opts != null) {
        }
        if (!null) {
          return null;
        }
      }
      // getCollider@4701
      var hcol = prim.getCollider();
      var forceLegacy = false;
      if ($Main.PREFS.collisionHmdProps) {
        var assetName = prim.lib.resource.entry.name;
        if (assetName == "cylinderCollider.fbx") {
        }
        forceLegacy = false;
      }
      if (prim.colliderData != null) {
        if ($Main.PREFS.collisionHmdProps) {
        }
      }
      if (!forceLegacy) {
        // fromHeaps@10313
        var shape = fromHeaps(hcol);
        // push@64
      } else {
        // check@14
        var collider = if (h3d.col.$OptimizedCollider.check(hcol)) {
          hcol;
        } else {
          null;
        };
        if (collider != null) {
          // check@14
          var col = if (h3d.col.$PolygonBuffer.check(collider.b)) {
            collider.b;
          } else {
            null;
          };
          if (col != null) {
            // fromHeaps@37227
            shape = fromHeaps(col);
            // push@64
          } else {
            collider = collider.b;
            while (collider.colliders.length > 0) {
              if (collider.colliders.length <= 0) {
                col = null;
              }
              col = collider.colliders.array[0];
              0++;
              // check@14
              if (h3d.col.$PolygonBuffer.check(col)) {
                col = col;
              }
              col = null;
              if (col != null) {
                // fromHeaps@37227
                shape = fromHeaps(col);
                // push@64
              }
            }
          }
        }
      }
    } else {
      if (opts != null) {
      }
      if (null) {
        // isOfType@387
      }
      if (isOfType(mesh.primitive, h3d.prim.$Cube)) {
        // check@14
        var cube = if (h3d.prim.$Cube.check(mesh.primitive)) {
          mesh.primitive;
        } else {
          null;
        };
        var halfExtent = new shiro.physics.math.Vec3Impl@1637(cube.sizeX * 0.5, cube.sizeY * 0.5, cube.sizeZ * 0.5);
        shape = new shiro.physics.collision.shapes.BoxShape@4879(halfExtent);
        // push@64
      } else {
        if (opts != null) {
        }
        if (null) {
          // isOfType@387
          if (isOfType(mesh.primitive, h3d.prim.$Polygon)) {
            // check@14
            var poly = if (h3d.prim.$Polygon.check(mesh.primitive)) {
              mesh.primitive;
            } else {
              null;
            };
            // alloc_bytes@14396
            // allocF32@56
            var points = allocF32(alloc_bytes(0), 0);
            while (poly.points.length > 0) {
              if (poly.points.length <= 0) {
                var p = null;
              }
              p = poly.points.array[0];
              0++;
              // push@200
              // push@200
              // push@200
            }
            if (poly.idx != null) {
              // alloc_bytes@14396
              // allocI32@53
              var idx = allocI32(alloc_bytes(0), 0);
              while (poly.idx.length > 0) {
                reg35++;
                if (poly.idx.length <= 0) {
                }
                var i = 0;
                // push@302
              }
              shape = new shiro.physics.collision.shapes.ConvexHullShape@7067(points, idx);
              // push@64
            }
          }
        }
      }
    }
    return shapes;
  }

  static function __constructor__(_: logic.CollisionManager) {
    if (this.onCollision == null) {
      // closure : onCollision@5336
      this.onCollision = this.onCollision;
    }
    this.lockReason = null;
    this.checkBoxDynamic = null;
    this.interceptions = null;
    // alloc_array@333
    // <none>@334
    this.dynamics = <none>(alloc_array([missing expr], 0));
    this.origin = new h3d.VectorImpl@664(0, 0, 0);
    this.type = [unknown enum variant];
    this.active = true;
    this.dirty = true;
  }

  static function isFX(obj: h3d.scene.Object): Bool {
    // isOfType@387
    if (!isOfType(obj, hrt.prefab.fx.$FX)) {
      // isOfType@387
    }
    if (!isOfType(obj, hrt.prefab.fx.$FXAnimation)) {
    }
    return true;
  }

  function withLock(f: <none>, _: Function) {
    var prev = this.lockReason;
    this.lockReason = reason;
    f();
    this.lockReason = prev;
  }

  function setType(_: other) {
    this.dirty = true;
    this.type = t;
  }

  function createDynamic(scale: shiro.physics.collision.shapes.Shape, group: h3d.VectorImpl, _: other): other {
    if (scale != null) {
    }
    if (group != null) {
    }
    return {bid: -1, group: 2, lastPos: new h3d.VectorImpl@664(0, 0, 0), lastRotation: new h3d.Quat@656(null, null, null, null), localOffset: new h3d.VectorImpl@664(0, 0, 0), scale: new h3d.VectorImpl@664(1, 1, 1), shape: shape, wid: -1};
  }

  function loadDynamic(pos: other, rotation: h3d.VectorImpl, mask: h3d.Quat, _: other) {
    if (dyn.wid == this.worldId) {
      return;
    }
    dyn.wid = this.worldId;
    var body = new shiro.physics.collision.Body@31834(dyn.shape);
    body.motionType = [unknown enum variant];
    body.collisionGroup = dyn.group;
    if (mask != null) {
    }
    body.collisionMask = 2 || 0 ^ -1;
    // toPhysicalVector@28007
    body.position = toPhysicalVector(pos, this.origin);
    // toPhysicalQuat@37206
    body.rotation = toPhysicalQuat(rotation);
    // toPhysicalVector@28007
    body.scale.x = toPhysicalVector(dyn.scale, null).x;
    body.scale.y = toPhysicalVector(dyn.scale, null).y;
    body.scale.z = toPhysicalVector(dyn.scale, null).z;
    // string@388
    // __add__@21
    // __add__@21
    // __add__@21
    // addBody@11887
    dyn.bid = this.physicalWorld.addBody(body);
  }

  function unloadDynamic(_: other) {
    if (dyn.wid != this.worldId) {
      return;
    }
    // get@12233
    // removeBody@12067
    this.physicalWorld.tree.removeBody(this.physicalWorld.bodies.get(dyn.bid).nodeID);
    this.physicalWorld.bodies.get(dyn.bid).userData = null;
    this.physicalWorld.bodies.get(dyn.bid).shape = null;
    // remove@12232
    this.physicalWorld.bodies.remove(dyn.bid);
    dyn.bid = -1;
    dyn.wid = -1;
  }

  function disposeDynamic(_: other) {
    if (dyn.wid == this.worldId) {
      // get@12233
      // removeBody@12067
      this.physicalWorld.tree.removeBody(this.physicalWorld.bodies.get(dyn.bid).nodeID);
      this.physicalWorld.bodies.get(dyn.bid).userData = null;
      this.physicalWorld.bodies.get(dyn.bid).shape = null;
      // remove@12232
      this.physicalWorld.bodies.remove(dyn.bid);
    }
    // remove@74
  }

  function planetShapecast(transform: shiro.physics.collision.shapes.Shape, direction: h3d.MatrixImpl, maxFraction: h3d.VectorImpl, _: Float): other {
    if (this.planet.planetObj == null) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Uninitialized planet");
      if (null != null) {
      }
      if (null != null) {
      }
      // toString@14286
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 102;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace(toString(callStack()));
      shiro.online.$Log.maxErrorCount = 10;
      if (null == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), "Uninitialized planet", false, new dynobj@10325(), null, null);
      return null;
    }
    var aabb = shape.<field2>();
    // alloc_array@333
    alloc_array([missing expr], 8)[0] = new h3d.VectorImpl@664(aabb.min.x, aabb.min.y, aabb.min.z);
    alloc_array([missing expr], 8)[1] = new h3d.VectorImpl@664(aabb.max.x, aabb.min.y, aabb.min.z);
    alloc_array([missing expr], 8)[2] = new h3d.VectorImpl@664(aabb.min.x, aabb.max.y, aabb.min.z);
    alloc_array([missing expr], 8)[3] = new h3d.VectorImpl@664(aabb.max.x, aabb.max.y, aabb.min.z);
    alloc_array([missing expr], 8)[4] = new h3d.VectorImpl@664(aabb.min.x, aabb.min.y, aabb.max.z);
    alloc_array([missing expr], 8)[5] = new h3d.VectorImpl@664(aabb.max.x, aabb.min.y, aabb.max.z);
    alloc_array([missing expr], 8)[6] = new h3d.VectorImpl@664(aabb.min.x, aabb.max.y, aabb.max.z);
    alloc_array([missing expr], 8)[7] = new h3d.VectorImpl@664(aabb.max.x, aabb.max.y, aabb.max.z);
    // <none>@334
    var points = <none>(alloc_array([missing expr], 8));
    var _this.x = this.planet.x;
    var _this.y = this.planet.y;
    var _this.z = this.planet.z;
    var contact = null;
    new h3d.col.Ray@1406().px = 0;
    new h3d.col.Ray@1406().py = 0;
    new h3d.col.Ray@1406().pz = 0;
    new h3d.col.Ray@1406().lx = direction.x;
    new h3d.col.Ray@1406().ly = direction.y;
    new h3d.col.Ray@1406().lz = direction.z;
    // normalize@7425
    new h3d.col.Ray@1406().normalize();
    var sray = new h3d.col.Ray@1406();
    while (points.length > 0) {
      if (points.length <= 0) {
        var p = null;
      }
      p = points.array[0];
      0++;
      p = new h3d.VectorImpl@664(p.x * transform._11 + p.y * transform._21 + p.z * transform._31 + transform._41, p.x * transform._12 + p.y * transform._22 + p.z * transform._32 + transform._42, p.x * transform._13 + p.y * transform._23 + p.z * transform._33 + transform._43);
      var dest.x = p.x + direction.x * maxFraction;
      var dest.y = p.y + direction.y * maxFraction;
      var dest.z = p.z + direction.z * maxFraction;
      // math_sqrt@15808
      var alt = math_sqrt(p.x - _this.x * p.x - _this.x + p.y - _this.y * p.y - _this.y + p.z - _this.z * p.z - _this.z);
      var sp = new h3d.VectorImpl@664(p.x + $Game._inst.s3d.x, p.y + $Game._inst.s3d.y, p.z + $Game._inst.s3d.z);
      sray.px = sp.x;
      sray.py = sp.y;
      sray.pz = sp.z;
      var sdest.x = sray.px + maxFraction * sray.lx;
      var sdest.y = sray.py + maxFraction * sray.ly;
      var sdest.z = sray.pz + maxFraction * sray.lz;
      // getZ@7379
      var z = this.planet.planetObj.getZ(sp);
      var precision = 0.001;
      var d = 0;
      // rayIntersection@7395
      d = rayIntersection(this.planet.planetObj, sray, maxFraction, 10, precision);
      if (d == -1) {
        continue;
      }
      var scol = new h3d.VectorImpl@664(sray.px + d * sray.lx, sray.py + d * sray.ly, sray.pz + d * sray.lz);
      // getZ@7379
      var zcol = this.planet.planetObj.getZ(scol);
      // getOrbitCoordinatesFromPos@5497
      var spos = this.planet.getOrbitCoordinatesFromPos(new h3d.VectorImpl@664(scol.x - $Game._inst.s3d.x, scol.y - $Game._inst.s3d.y, scol.z - $Game._inst.s3d.z));
      // math_atan2@16707
      // getSmoothNormal@7380
      var normal = getSmoothNormal(this.planet.planetObj, spos.lat, spos.lon, math_atan2(10, z), null);
      // math_sqrt@15808
      var penetration = zcol - math_sqrt(_this.x - scol.x - $Game._inst.s3d.x * _this.x - scol.x - $Game._inst.s3d.x + _this.y - scol.y - $Game._inst.s3d.y * _this.y - scol.y - $Game._inst.s3d.y + _this.z - scol.z - $Game._inst.s3d.z * _this.z - scol.z - $Game._inst.s3d.z);
      penetration = 0;
      if (contact != null) {
        if (contact.fraction <= d) {
        }
      }
      if (d == contact.fraction) {
        new dynobj@10325()["id"] = -1;
        new dynobj@10325()["obj"] = this.planet.obj;
        new dynobj@10325()["ent"] = this.planet;
        new dynobj@10325()["isPlanet"] = true;
        contact = {body: new dynobj@10325(), fraction: d, normal: normal, penetration: penetration, position: new h3d.VectorImpl@664(sray.px + d * sray.lx + normal.x * penetration - $Game._inst.s3d.x, sray.py + d * sray.ly + normal.y * penetration - $Game._inst.s3d.y, sray.pz + d * sray.lz + normal.z * penetration - $Game._inst.s3d.z)};
      }
    }
    return contact;
  }

  function bestDynamicCast(transform: other, direction: h3d.MatrixImpl, maxFraction: h3d.VectorImpl, flags: other, filter: other, _: Function): other {
    maxFraction = if (maxFraction == null) {
      0;
    } else {
      maxFraction;
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var bestHit = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = filter;
    // closure capture
    <construct0>().1 = bestHit;
    // closure : <none>@37229
    // dynamicCast@5344
    dynamicCast(this, dyn, transform, direction, maxFraction, flags, (hit: other, _: other) -> {
      if (reg1.body.isLadder) {
        return true;
      }
      if (hit.0 != null) {
        if (!hit.0(reg1)) {
          return true;
        }
      }
      if (hit.1.length <= 0) {
      }
      if (hit.1.array[0] == null) {
        if (hit.1.length <= 0) {
          // __expand@84
          hit.1.__expand(0);
        }
        hit.1.array[0] = reg1;
      } else {
        if (hit.1.length <= 0) {
        }
        if (hit.1.length <= 0) {
          // __expand@84
          hit.1.__expand(0);
        }
        hit.1.array[0] = reg1;
        if (hit.1.length <= 0) {
        }
        if (reg1.fraction == hit.1.array[0].fraction) {
          if (hit.1.length <= 0) {
          }
          if (hit.1.length <= 0) {
            // __expand@84
            hit.1.__expand(0);
          }
          hit.1.array[0] = reg1;
        }
      }
      return true;
    });
    if (bestHit.length <= 0) {
    }
    return bestHit.array[0];
  }

  function dynamicCast(transform: other, direction: h3d.MatrixImpl, maxFraction: h3d.VectorImpl, flags: other, onContact: other, _: Function) {
    maxFraction = if (maxFraction == null) {
      0;
    } else {
      maxFraction;
    };
    // syncNavmeshs@5356
    reg8.syncNavmeshs();
    var _this.x = dyn.localOffset.x;
    var _this.y = dyn.localOffset.y;
    var _this.z = dyn.localOffset.z;
    _this.x = _this.x * transform._11 + _this.y * transform._21 + _this.z * transform._31;
    _this.y = _this.x * transform._12 + _this.y * transform._22 + _this.z * transform._32;
    _this.z = _this.x * transform._13 + _this.y * transform._23 + _this.z * transform._33;
    transform._41 = transform._41 + _this.x;
    transform._42 = transform._42 + _this.y;
    transform._43 = transform._43 + _this.z;
    new h3d.VectorImpl@664(0, 0, 0).x = transform._41;
    new h3d.VectorImpl@664(0, 0, 0).y = transform._42;
    new h3d.VectorImpl@664(0, 0, 0).z = transform._43;
    dyn.lastPos = new h3d.VectorImpl@664(0, 0, 0);
    var shapecast = new shiro.physics.collision.ShapeCast@2013();
    shapecast.shape = dyn.shape;
    // toPhysicalMatrix@37203
    shapecast.transform._11 = toPhysicalMatrix(transform, this.origin)._11;
    shapecast.transform._12 = toPhysicalMatrix(transform, this.origin)._12;
    shapecast.transform._13 = toPhysicalMatrix(transform, this.origin)._13;
    shapecast.transform._14 = toPhysicalMatrix(transform, this.origin)._14;
    shapecast.transform._21 = toPhysicalMatrix(transform, this.origin)._21;
    shapecast.transform._22 = toPhysicalMatrix(transform, this.origin)._22;
    shapecast.transform._23 = toPhysicalMatrix(transform, this.origin)._23;
    shapecast.transform._24 = toPhysicalMatrix(transform, this.origin)._24;
    shapecast.transform._31 = toPhysicalMatrix(transform, this.origin)._31;
    shapecast.transform._32 = toPhysicalMatrix(transform, this.origin)._32;
    shapecast.transform._33 = toPhysicalMatrix(transform, this.origin)._33;
    shapecast.transform._34 = toPhysicalMatrix(transform, this.origin)._34;
    shapecast.transform._41 = toPhysicalMatrix(transform, this.origin)._41;
    shapecast.transform._42 = toPhysicalMatrix(transform, this.origin)._42;
    shapecast.transform._43 = toPhysicalMatrix(transform, this.origin)._43;
    shapecast.transform._44 = toPhysicalMatrix(transform, this.origin)._44;
    // toPhysicalVector@28007
    shapecast.direction.x = toPhysicalVector(direction, null).x;
    shapecast.direction.y = toPhysicalVector(direction, null).y;
    shapecast.direction.z = toPhysicalVector(direction, null).z;
    // toPhysicalVector@28007
    shapecast.scale.x = toPhysicalVector(dyn.scale, null).x;
    shapecast.scale.y = toPhysicalVector(dyn.scale, null).y;
    shapecast.scale.z = toPhysicalVector(dyn.scale, null).z;
    var out = new h3d.VectorImpl@664(0, 0, 0);
    if ([unknown enum variant] == null) {
    }
    if (this.physicalWorld.shapeCastVisitor == null) {
      this.physicalWorld.shapeCastVisitor = new shiro.physics.collision._PhysicsWorld.ShapeCastVisitor@2031();
      this.physicalWorld.shapeCastCollector = new shiro.physics.collision.ShapeCastCollector@2016();
    }
    // init@11955
    this.physicalWorld.shapeCastCollector.init(maxFraction, [unknown enum variant]);
    // init@12208
    init(this.physicalWorld.shapeCastVisitor, shapecast, this.physicalWorld, this.physicalWorld.shapeCastCollector, -1);
    // walkTree_shiro_physics_collision__PhysicsWorld_ShapeCastVisitor@12056
    this.physicalWorld.tree.walkTree_shiro_physics_collision__PhysicsWorld_ShapeCastVisitor(this.physicalWorld.shapeCastVisitor);
    // atomic_load32@31213
    while (atomic_load32(this.physicalWorld.shapeCastCollector.results._length) > 0) {
      reg53++;
      if (0 <= 0) {
        // atomic_load32@31213
        if (atomic_load32(this.physicalWorld.shapeCastCollector.results._length) > 0) {
        }
      }
      if (this.physicalWorld.shapeCastCollector.ids.length <= 0) {
      }
      // get@12233
      if (this.physicalWorld.bodies.get(this.physicalWorld.shapeCastCollector.ids.bytes[0 << 2]).userData != null) {
        // math_sqrt@15808
        // toHeapsVector@37205
        new h3d.VectorImpl@664(0, 0, 0).x = reg80;
        new h3d.VectorImpl@664(0, 0, 0).y = reg82;
        new h3d.VectorImpl@664(0, 0, 0).z = reg84;
        out = new h3d.VectorImpl@664(0, 0, 0);
      }
    }
    if (this.planet != null) {
      if (flags && 1 == 0) {
        // planetShapecast@5342
        var contact = planetShapecast(reg8, dyn.shape, transform, direction, maxFraction);
        if (contact != null) {
          out = new h3d.VectorImpl@664(out.x + contact.normal.x * contact.penetration, out.y + contact.normal.y * contact.penetration, out.z + contact.normal.z * contact.penetration);
        }
      }
    }
    out = new h3d.VectorImpl@664(out.x + transform._41, out.y + transform._42, out.z + transform._43);
    out = new h3d.VectorImpl@664(out.x - _this.x, out.y - _this.y, out.z - _this.z);
    dyn.lastPos.x = out.x;
    dyn.lastPos.y = out.y;
    dyn.lastPos.z = out.z;
  }

  function bumpOut(transform: other, bounceFactor: h3d.MatrixImpl, tries: other, _: other): h3d.VectorImpl {
    bounceFactor = if (bounceFactor == null) {
      1;
    } else {
      bounceFactor;
    };
    tries = if (tries == null) {
      10;
    } else {
      tries;
    };
    if (tries <= 0) {
      return null;
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = new h3d.VectorImpl@664(0, 0, 0);
    // <none>@334
    var out = <none>(alloc_array([missing expr], 1));
    var _this.x = transform._31;
    var _this.y = transform._32;
    var _this.z = transform._33;
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(0);
    _this.y = _this.y * 1 / math_sqrt(0);
    _this.z = _this.z * 1 / math_sqrt(0);
    // math_sqrt@15808
    new h3d.VectorImpl@664(transform._11, transform._12, transform._13).x = new h3d.VectorImpl@664(transform._11, transform._12, transform._13).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(transform._11, transform._12, transform._13).y = new h3d.VectorImpl@664(transform._11, transform._12, transform._13).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(transform._11, transform._12, transform._13).z = new h3d.VectorImpl@664(transform._11, transform._12, transform._13).z * 1 / math_sqrt(0);
    // from@19646
    // closure capture
    <construct0>().0 = bounceFactor;
    // closure capture
    <construct0>().1 = out;
    // closure : <none>@37234
    // dynamicCast@5344
    dynamicCast(this, dyn, transform, new h3d.VectorImpl@664(transform._11, transform._12, transform._13), null, from([unknown enum variant]), (contact: other, _: other) -> {
      if (contact.1.length <= 0) {
      }
      if (contact.1.length <= 0) {
      }
      new h3d.VectorImpl@664(0, 0, 0).x = reg27;
      if (contact.1.length <= 0) {
      }
      if (contact.1.length <= 0) {
      }
      new h3d.VectorImpl@664(0, 0, 0).y = reg30;
      if (contact.1.length <= 0) {
      }
      if (contact.1.length <= 0) {
      }
      new h3d.VectorImpl@664(0, 0, 0).z = reg32;
      if (contact.1.length <= 0) {
        // __expand@84
        contact.1.__expand(0);
      }
      contact.1.array[0] = new h3d.VectorImpl@664(0, 0, 0);
      return true;
    });
    if (out.length <= 0) {
    }
    // math_sqrt@15808
    if (math_sqrt(out.array[0].x * out.array[0].x + out.array[0].y * out.array[0].y + out.array[0].z * out.array[0].z) == 0) {
      new h3d.VectorImpl@664(0, 0, 0).x = transform._41;
      new h3d.VectorImpl@664(0, 0, 0).y = transform._42;
      new h3d.VectorImpl@664(0, 0, 0).z = transform._43;
      return new h3d.VectorImpl@664(0, 0, 0);
    }
    if (out.length <= 0) {
    }
    if (out.length <= 0) {
    }
    // math_sqrt@15808
    // math_sqrt@15808
    // math_acos@16705
    if (out.length <= 0) {
    }
    if (out.length <= 0) {
    }
    if (out.length <= 0) {
    }
    if (out.length <= 0) {
    }
    if (out.length <= 0) {
    }
    if (out.length <= 0) {
    }
    if (out.length <= 0) {
      // __expand@84
      out.__expand(0);
    }
    out.array[0] = new h3d.VectorImpl@664(out.array[0].x - _this.x * out.array[0].x - 0 * _this.x + out.array[0].y - 0 * _this.y + out.array[0].z - 0 * _this.z, out.array[0].y - _this.y * out.array[0].x - 0 * _this.x + out.array[0].y - 0 * _this.y + out.array[0].z - 0 * _this.z, out.array[0].z - _this.z * out.array[0].x - 0 * _this.x + out.array[0].y - 0 * _this.y + out.array[0].z - 0 * _this.z);
    if (out.length <= 0) {
    }
    // math_sqrt@15808
    out.array[0].x = out.array[0].x * 1 / math_sqrt(0);
    out.array[0].y = out.array[0].y * 1 / math_sqrt(0);
    out.array[0].z = out.array[0].z * 1 / math_sqrt(0);
    if (out.length <= 0) {
    }
    if (out.length <= 0) {
    }
    if (out.length <= 0) {
    }
    transform._41 = transform._41 + out.array[0].x;
    transform._42 = transform._42 + out.array[0].y;
    transform._43 = transform._43 + out.array[0].z;
    // bumpOut@5345
    return bumpOut(this, dyn, transform, bounceFactor * 2, tries - 1);
  }

  function rayIntersection(maxDist: h3d.col.Ray, flags: Float, filter: other, _: Function): Float {
    if (filter == null) {
    } else {
      // closure : <none>@37235
    }
    // rayIntersectionEx@5347
    return rayIntersectionEx(this, ray, maxDist, flags, filter.<none>);
  }

  function rayIntersectionEx(maxDist: h3d.col.Ray, flags: Float, filter: other, _: Function): Float {
    // syncNavmeshs@5356
    reg5.syncNavmeshs();
    if (flags != null) {
    }
    flags = 0;
    // toPhysicalRay@37201
    var r = toPhysicalRay(ray, this.origin);
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = maxDist;
    0++;
    // allocF64@57
    var d = allocF64(alloc_bytes(8), 1);
    // math_sqrt@15808
    var raySize = math_sqrt(r.direction.x * r.direction.x + r.direction.y * r.direction.y + r.direction.z * r.direction.z);
    var maxFraction = maxDist / raySize;
    maxFraction = 0;
    var any = if (flags && 4 != 0) {
      true;
    } else {
      false;
    };
    var mask = if (flags && 2 != 0) {
      0;
    } else {
      4;
    };
    if (this.physicalWorld.rayCastVisitor == null) {
      this.physicalWorld.rayCastVisitor = new shiro.physics.collision._PhysicsWorld.RayCastVisitor@2032();
      this.physicalWorld.rayCastCollector = new shiro.physics.collision.RayCastCollector@2021();
    }
    // init@11901
    this.physicalWorld.rayCastCollector.init(maxFraction, [unknown enum variant]);
    // init@11928
    init(this.physicalWorld.rayCastVisitor, r, this.physicalWorld, this.physicalWorld.rayCastCollector, mask ^ -1);
    // walkTree_shiro_physics_collision__PhysicsWorld_RayCastVisitor@12057
    this.physicalWorld.tree.walkTree_shiro_physics_collision__PhysicsWorld_RayCastVisitor(this.physicalWorld.rayCastVisitor);
    // atomic_load32@31213
    while (atomic_load32(this.physicalWorld.rayCastCollector.results._length) > 0) {
      reg30++;
      if (0 <= 0) {
        // atomic_load32@31213
        if (atomic_load32(this.physicalWorld.rayCastCollector.results._length) > 0) {
        }
      }
      // closure capture
      <construct0>().0 = filter;
      // closure capture
      <construct0>().1 = d;
      // closure capture
      <construct0>().2 = raySize;
      // closure capture
      <construct0>().3 = any;
      // closure capture
      <construct0>().4 = this;
      // closure : <none>@37236
      if (this.physicalWorld.rayCastCollector.ids.length <= 0) {
      }
    }
    if (flags && 1 == 0) {
      if (this.planet != null) {
        if (this.planet.planetObj != null) {
          var sray = new h3d.col.Ray@1406();
          sray.px = ray.px;
          sray.py = ray.py;
          sray.pz = ray.pz;
          sray.lx = ray.lx;
          sray.ly = ray.ly;
          sray.lz = ray.lz;
          var sp.x = ray.px + $Game._inst.s3d.x;
          var sp.y = ray.py + $Game._inst.s3d.y;
          var sp.z = ray.pz + $Game._inst.s3d.z;
          sray.px = sp.x;
          sray.py = sp.y;
          sray.pz = sp.z;
          // rayIntersection@7395
          var fraction = rayIntersection(this.planet.planetObj, sray, maxDist, null, null);
          if (fraction != -1) {
            if (any) {
              if (filter != null) {
              }
              if (filter(fraction, this.planet, this.planet.planetObj)) {
                if (d.length <= 0) {
                  // __expand@196
                  d.__expand(0);
                }
                d.bytes[0 << 3] = fraction;
              }
            } else {
              if (d.length <= 0) {
              }
              if (filter != null) {
              }
              if (filter(fraction, this.planet, this.planet.planetObj)) {
                if (d.length <= 0) {
                  // __expand@196
                  d.__expand(0);
                }
                d.bytes[0 << 3] = fraction;
              }
            }
          }
        }
      }
    }
    if (d.length <= 0) {
    }
    if (d.bytes[0 << 3] == maxDist) {
      return -1;
    }
    if (d.length <= 0) {
    }
    return d.bytes[0 << 3];
  }

  function interceptBodies(to: Function, _: Function) {
    if (this.interceptions != null) {
      // thrown@23
      throw thrown("Can't interseptBodies recursively")
    }
    // alloc_array@333
    // <none>@334
    this.interceptions = <none>(alloc_array([missing expr], 0));
    intercept();
    to(this.interceptions);
    this.interceptions = null;
  }

  function appendBody(_: shiro.physics.collision.Body): Int {
    if (this.interceptions == null) {
      // addBody@11887
      return this.physicalWorld.addBody(body);
    }
    // push@64
    return -1;
  }

  function appendShape(obj: shiro.physics.collision.shapes.Shape, from: h3d.scene.Object, m: ent.Entity, opts: h3d.MatrixImpl, _: other): other {
    if (shape == null) {
      return null;
    }
    var body = new shiro.physics.collision.Body@31834(shape);
    if (opts != null) {
    }
    new dynobj@10325()["id"] = -1;
    new dynobj@10325()["obj"] = obj;
    new dynobj@10325()["ent"] = from;
    if (null != null) {
    }
    if (null) {
    }
    new dynobj@10325()["isLadder"] = false;
    var bodyData = new dynobj@10325();
    body.userData = bodyData;
    if (opts != null) {
    }
    if (null) {
      body.userData["isLadder"] = true;
    }
    body.motionType = [unknown enum variant];
    body.collisionGroup = 1;
    if (opts != null) {
    }
    if (null) {
      body.collisionGroup = 4;
    }
    if (opts != null) {
    }
    if (null) {
      body.collisionGroup = 3;
    }
    new h3d.VectorImpl@664(0, 0, 0).x = m._41;
    new h3d.VectorImpl@664(0, 0, 0).y = m._42;
    new h3d.VectorImpl@664(0, 0, 0).z = m._43;
    // toPhysicalVector@28007
    body.position = toPhysicalVector(new h3d.VectorImpl@664(0, 0, 0), this.origin);
    // getEulerAngles@4187
    var eu = m.getEulerAngles();
    // math_sin@16701
    // math_cos@16700
    // math_sin@16701
    // math_cos@16700
    // math_sin@16701
    // math_cos@16700
    body.rotation.value.x = math_sin(eu.x * 0.5) * math_cos(eu.y * 0.5) * math_cos(eu.z * 0.5) - math_cos(eu.x * 0.5) * math_sin(eu.y * 0.5) * math_sin(eu.z * 0.5);
    body.rotation.value.y = math_cos(eu.x * 0.5) * math_sin(eu.y * 0.5) * math_cos(eu.z * 0.5) + math_sin(eu.x * 0.5) * math_cos(eu.y * 0.5) * math_sin(eu.z * 0.5);
    body.rotation.value.z = math_cos(eu.x * 0.5) * math_cos(eu.y * 0.5) * math_sin(eu.z * 0.5) - math_sin(eu.x * 0.5) * math_sin(eu.y * 0.5) * math_cos(eu.z * 0.5);
    body.rotation.value.w = math_cos(eu.x * 0.5) * math_cos(eu.y * 0.5) * math_cos(eu.z * 0.5) + math_sin(eu.x * 0.5) * math_sin(eu.y * 0.5) * math_sin(eu.z * 0.5);
    body.transformChanged = true;
    var scale.x = 0;
    var scale.y = 0;
    var scale.z = 0;
    // math_sqrt@15808
    scale.x = math_sqrt(m._11 * m._11 + m._12 * m._12 + m._13 * m._13);
    // math_sqrt@15808
    scale.y = math_sqrt(m._21 * m._21 + m._22 * m._22 + m._23 * m._23);
    // math_sqrt@15808
    scale.z = math_sqrt(m._31 * m._31 + m._32 * m._32 + m._33 * m._33);
    scale.x = scale.x * -1;
    scale.y = scale.y * -1;
    scale.z = scale.z * -1;
    body.scale.x = scale.x;
    body.scale.y = scale.y;
    body.scale.z = scale.z;
    // string@388
    // __add__@21
    // __add__@21
    // __add__@21
    this.bodyCount++;
    this.bodyCount = this.bodyCount;
    // appendBody@5349
    var bid = this.appendBody(body);
    bodyData.id = bid;
    return bid;
  }

  function depenetrate(dynamicBody: h3d.MatrixImpl, numIterations: other, slopeThreshold: Int, _: Float): other {
    var out = new h3d.VectorImpl@664(0, 0, 0);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var ladderBody = <none>(alloc_array([missing expr], 1));
    // math_sqrt@15808
    new h3d.VectorImpl@664(transform._31, transform._32, transform._33).x = new h3d.VectorImpl@664(transform._31, transform._32, transform._33).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(transform._31, transform._32, transform._33).y = new h3d.VectorImpl@664(transform._31, transform._32, transform._33).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(transform._31, transform._32, transform._33).z = new h3d.VectorImpl@664(transform._31, transform._32, transform._33).z * 1 / math_sqrt(0);
    var up = new h3d.VectorImpl@664(transform._31, transform._32, transform._33);
    // alloc_array@333
    // <none>@334
    var contacts = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = 0;
    0++;
    // allocF64@57
    var maxPen = allocF64(alloc_bytes(8), 1);
    var maxContactsPerIt = 0;
    // clone@4182
    var trans = transform.clone();
    var iteration = 0;
    while (numIterations > iteration) {
      iteration++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = new h3d.VectorImpl@664(0, 0, 0);
      // <none>@334
      var depen = <none>(alloc_array([missing expr], 1));
      // alloc_array@333
      // <none>@334
      var itContacts = <none>(alloc_array([missing expr], 0));
      // math_sqrt@15808
      new h3d.VectorImpl@664(trans._11, trans._12, trans._13).x = new h3d.VectorImpl@664(trans._11, trans._12, trans._13).x * 1 / math_sqrt(0);
      new h3d.VectorImpl@664(trans._11, trans._12, trans._13).y = new h3d.VectorImpl@664(trans._11, trans._12, trans._13).y * 1 / math_sqrt(0);
      new h3d.VectorImpl@664(trans._11, trans._12, trans._13).z = new h3d.VectorImpl@664(trans._11, trans._12, trans._13).z * 1 / math_sqrt(0);
      // from@19646
      // closure capture
      <construct0>().0 = slopeThreshold;
      // closure capture
      <construct0>().1 = ladderBody;
      // closure capture
      <construct0>().2 = up;
      // closure capture
      <construct0>().3 = maxPen;
      // closure capture
      <construct0>().4 = depen;
      // closure capture
      <construct0>().5 = itContacts;
      // closure : <none>@37237
      // dynamicCast@5344
      dynamicCast(this, dynamicBody, trans, new h3d.VectorImpl@664(trans._11, trans._12, trans._13), 0, from([unknown enum variant]), (hit: other, _: other) -> {
        if (reg1.body.isLadder) {
          if (hit.1.length <= 0) {
            // __expand@84
            hit.1.__expand(0);
          }
          hit.1.array[0] = reg1.body;
        } else {
          // math_sqrt@15808
          // math_sqrt@15808
          // math_acos@16705
          var a = math_acos(reg1.normal.x * hit.2.x + reg1.normal.y * hit.2.y + reg1.normal.z * hit.2.z / math_sqrt(reg1.normal.x * reg1.normal.x + reg1.normal.y * reg1.normal.y + reg1.normal.z * reg1.normal.z) * math_sqrt(hit.2.x * hit.2.x + hit.2.y * hit.2.y + hit.2.z * hit.2.z));
          var dir = hit.2;
          dir = reg1.normal;
          var pen = reg1.penetration;
          if (hit.3.length <= 0) {
          }
          if (hit.3.length <= 0) {
          }
          if (hit.3.length <= 0) {
            // __expand@196
            hit.3.__expand(0);
          }
          hit.3.bytes[0 << 3] = hit.3.bytes[0 << 3];
          if (hit.4.length <= 0) {
          }
          if (hit.4.length <= 0) {
          }
          if (hit.4.length <= 0) {
          }
          if (hit.4.length <= 0) {
            // __expand@84
            hit.4.__expand(0);
          }
          hit.4.array[0] = new h3d.VectorImpl@664(hit.4.array[0].x + dir.x * reg20, hit.4.array[0].y + dir.y * reg20, hit.4.array[0].z + dir.z * reg20);
          // push@64
        }
        return true;
      });
      if (itContacts.length > 0) {
        if (depen.length <= 0) {
        }
        depen.array[0].x = depen.array[0].x * 1 / itContacts.length;
        if (depen.length <= 0) {
        }
        depen.array[0].y = depen.array[0].y * 1 / itContacts.length;
        if (depen.length <= 0) {
        }
        depen.array[0].z = depen.array[0].z * 1 / itContacts.length;
      }
      while (itContacts.length > 0) {
        if (itContacts.length <= 0) {
        }
        0++;
        // push@64
      }
      if (depen.length <= 0) {
      }
      if (depen.length <= 0) {
      }
      if (depen.length <= 0) {
      }
      trans._41 = trans._41 + depen.array[0].x;
      trans._42 = trans._42 + depen.array[0].y;
      trans._43 = trans._43 + depen.array[0].z;
      if (depen.length <= 0) {
      }
      if (depen.length <= 0) {
      }
      if (depen.length <= 0) {
      }
      out = new h3d.VectorImpl@664(out.x + depen.array[0].x, out.y + depen.array[0].y, out.z + depen.array[0].z);
      if (reg51.length > maxContactsPerIt) {
        maxContactsPerIt = reg51.length;
      }
      if (reg51.length == 0) {
        break;
      }
    }
    var stuckPen = 0.25;
    var stuckDepen = 0.1;
    if (maxPen.length <= 0) {
    }
    if (false) {
      if (maxPen.length <= 0) {
      }
      // ftos@618
      // __alloc__@16
      // __add__@21
      // __add__@21
      // math_sqrt@15808
      // ftos@618
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      new dynobj@10325()["fileName"] = "src/logic/CollisionManager.hx";
      new dynobj@10325()["lineNumber"] = 621;
      new dynobj@10325()["className"] = "logic.CollisionManager";
      new dynobj@10325()["methodName"] = "depenetrate";
      trace("WARNING: unstuck trigger p " + __alloc__(ftos(maxPen.bytes[0 << 3], 0), 0) + " o " + __alloc__(ftos(math_sqrt(out.x * out.x + out.y * out.y + out.z * out.z), 0), 0) + " c " + maxContactsPerIt);
      out = up;
    }
    if (ladderBody.length <= 0) {
    }
    return {contacts: contacts, ladderBody: ladderBody.array[0], out: out};
  }

  function solvePhysicsFPS(dynamicBody: h3d.MatrixImpl, target: other, deltaTime: h3d.VectorImpl, _: Float): other {
    var startTo.x = target.x;
    var startTo.y = target.y;
    var startTo.z = target.z;
    var startPos.x = 0;
    var startPos.y = 0;
    var startPos.z = 0;
    startPos.x = startFrom._41;
    startPos.y = startFrom._42;
    startPos.z = startFrom._43;
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(startFrom);
    // clone@4182
    var transform = startFrom.clone();
    transform._41 = startTo.x;
    transform._42 = startTo.y;
    transform._43 = startTo.z;
    var _this.x = 2 * q.x * q.z + q.y * q.w;
    var _this.y = 2 * q.y * q.z - q.x * q.w;
    var _this.z = 1 - 2 * q.x * q.x + q.y * q.y;
    var out.x = 0;
    var out.y = 0;
    var out.z = 0;
    var normal = new h3d.VectorImpl@664(0, 0, 0);
    // alloc_array@333
    // <none>@334
    var contacts = <none>(alloc_array([missing expr], 0));
    var slopeThreshold = $Const.PersonaSlopeThreshold * 3.141592653589793 / 180;
    // depenetrate@5351
    var depenRes = depenetrate(this, transform, dynamicBody, 4, slopeThreshold);
    contacts = depenRes.contacts;
    var ladderBody = depenRes.ladderBody;
    var dest = new h3d.VectorImpl@664(transform._41 + depenRes.out.x, transform._42 + depenRes.out.y, transform._43 + depenRes.out.z);
    transform._41 = dest.x;
    transform._42 = dest.y;
    transform._43 = dest.z;
    var onFloor = false;
    var bestFloorHit = null;
    while (contacts.length > 0) {
      if (contacts.length <= 0) {
        var c = null;
      }
      c = contacts.array[0];
      0++;
      // math_sqrt@15808
      // math_sqrt@15808
      // math_acos@16705
      var a = math_acos(c.normal.x * _this.x + c.normal.y * _this.y + c.normal.z * _this.z / math_sqrt(c.normal.x * c.normal.x + c.normal.y * c.normal.y + c.normal.z * c.normal.z) * math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z));
      bestFloorHit = c;
      normal = bestFloorHit.normal;
      onFloor = true;
    }
    _this.x = startTo.x - startFrom._41;
    _this.y = startTo.y - startFrom._42;
    _this.z = startTo.z - startFrom._43;
    _this.x = dest.x - startFrom._41;
    _this.y = dest.y - startFrom._42;
    _this.z = dest.z - startFrom._43;
    var front.x = 1 - 2 * q.y * q.y + q.z * q.z;
    var front.y = 2 * q.x * q.y + q.z * q.w;
    var front.z = 2 * q.x * q.z - q.y * q.w;
    var right.x = 2 * q.x * q.y - q.z * q.w;
    var right.y = 1 - 2 * q.x * q.x + q.z * q.z;
    var right.z = 2 * q.y * q.z + q.x * q.w;
    _this.x = _this.x * front.x + _this.y * front.y + _this.z * front.z;
    _this.y = _this.x * right.x + _this.y * right.y + _this.z * right.z;
    _this.x = _this.x * front.x + _this.y * front.y + _this.z * front.z;
    _this.y = _this.x * right.x + _this.y * right.y + _this.z * right.z;
    // math_sqrt@15808
    var inputMotion2DLen = math_sqrt(_this.x * _this.x + _this.y * _this.y);
    // math_sqrt@15808
    var depenMotion2DLen = math_sqrt(_this.x * _this.x + _this.y * _this.y);
    var stepUpSpeedThreshold = 0.00001;
    stepUpSpeedThreshold = 0.5 * deltaTime;
    if (onFloor) {
      var maxStepHeight = $Const.PersonaMaxStepHeight;
      // clone@4182
      var m2 = startFrom.clone();
      m2._41 = startTo.x + _this.x * maxStepHeight;
      m2._42 = startTo.y + _this.y * maxStepHeight;
      m2._43 = startTo.z + _this.z * maxStepHeight;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var bestHit = <none>(alloc_array([missing expr], 1));
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = false;
      // <none>@334
      var penetrated = <none>(alloc_array([missing expr], 1));
      var down = new h3d.VectorImpl@664(_this.x * -1, _this.y * -1, _this.z * -1);
      // from@19646
      // closure capture
      <construct0>().0 = bestHit;
      // closure capture
      <construct0>().1 = penetrated;
      // closure : <none>@37238
      // dynamicCast@5344
      dynamicCast(this, dynamicBody, m2, down, maxStepHeight, from([unknown enum variant]), (hit: other, _: other) -> {
        if (reg1.body.isLadder) {
          return true;
        }
        if (reg1.penetration <= logic.$CollisionManager.EPSILON) {
        }
        if (hit.1.length <= 0) {
          // __expand@84
          hit.1.__expand(0);
        }
        hit.1.array[0] = true;
        return false;
        if (hit.0.length <= 0) {
        }
        if (hit.0.array[0] != null) {
          if (hit.0.length <= 0) {
          }
        }
        if (hit.0.length <= 0) {
          // __expand@84
          hit.0.__expand(0);
        }
        hit.0.array[0] = reg1;
        return true;
      });
      if (bestHit.length <= 0) {
      }
      if (bestHit.array[0] != null) {
        if (penetrated.length <= 0) {
        }
        if (!penetrated.array[0]) {
          if (bestHit.length <= 0) {
          }
        }
      }
      if (false) {
        if (bestHit.length <= 0) {
        }
        var steppedPos = new h3d.VectorImpl@664(m2._41 + down.x * bestHit.array[0].fraction, m2._42 + down.y * bestHit.array[0].fraction, m2._43 + down.z * bestHit.array[0].fraction);
        dest = steppedPos;
        if (bestHit.length <= 0) {
        }
        bestFloorHit = bestHit.array[0];
        if (bestHit.length <= 0) {
        }
        normal = bestHit.array[0].normal;
      }
    }
    var flags = 0;
    if (onFloor) {
      flags = flags || 1;
    }
    return {dest: dest, flags: flags, floorContact: bestFloorHit, ladderBody: ladderBody, normal: normal};
  }

  function objectToDynamic(opts: h3d.scene.Object, _: other): other {
    // getMeshes@12243
    while (getMeshes(obj, null).length > 0) {
      if (getMeshes(obj, null).length <= 0) {
        var m = null;
      }
      m = getMeshes(obj, null).array[0];
      0++;
      if (m.flags && 2 != 0) {
        if (m.flags && 1024 == 0) {
          // meshToShapes@12242
          var shapes = meshToShapes(m, opts);
          if (shapes != null) {
            if (shapes.length > 0) {
              if (shapes.length <= 0) {
              }
              // createDynamic@5338
              return this.createDynamic(shapes.array[0], new h3d.VectorImpl@664(obj.scaleX, obj.scaleY, obj.scaleZ), null);
            }
          }
        }
      }
    }
    // getBounds@3903
    var bounds = obj.getBounds(null, obj);
    var halfExtent = new shiro.physics.math.Vec3Impl@1637(bounds.xMax - bounds.xMin * 0.5, bounds.yMax - bounds.yMin * 0.5, bounds.zMax - bounds.zMin * 0.5);
    var shape = new shiro.physics.collision.shapes.BoxShape@4879(halfExtent);
    // createDynamic@5338
    var body = this.createDynamic(shape, null, null);
    body.localOffset = new h3d.VectorImpl@664(bounds.xMin + bounds.xMax * 0.5, bounds.yMin + bounds.yMax * 0.5, bounds.zMin + bounds.zMax * 0.5);
    return body;
  }

  function appendMesh(obj: h3d.scene.Mesh, from: h3d.scene.Object, m: ent.Entity, opts: h3d.MatrixImpl, _: other) {
    if (mesh.flags && 2 == 0) {
      if (opts != null) {
      }
    }
    if (null) {
    }
    if (mesh.flags && 1024 != 0) {
      return;
    }
    // meshToShapes@12242
    var shapes = meshToShapes(mesh, opts);
    if (shapes != null) {
      while (shapes.length > 0) {
        if (shapes.length <= 0) {
          var s = null;
        }
        s = shapes.array[0];
        0++;
        // appendShape@5350
      }
    }
  }

  function appendObject(from: h3d.scene.Object, opts: ent.Entity, _: other) {
    // isParentsVisible@37139
    if (!isParentsVisible(obj)) {
      return;
    }
    // isFX@12244
    if (isFX(obj)) {
      return;
    }
    // check@14
    var mesh = if (h3d.scene.$Mesh.check(obj)) {
      obj;
    } else {
      null;
    };
    if (mesh != null) {
      // getAbsPos@3919
      // clone@4182
      // getScene@3918
      if (mesh.getScene() != null) {
        mesh.getAbsPos().clone()._41 = mesh.getAbsPos().clone()._41 - mesh.getScene().x;
        mesh.getAbsPos().clone()._42 = mesh.getAbsPos().clone()._42 - mesh.getScene().y;
        mesh.getAbsPos().clone()._43 = mesh.getAbsPos().clone()._43 - mesh.getScene().z;
      }
      // appendMesh@5354
      appendMesh(this, mesh, obj, from, mesh.getAbsPos().clone(), opts);
    }
    if (opts != null) {
    }
    if (null) {
      while (obj.children.length > 0) {
        reg18++;
        if (obj.children.length <= 0) {
          var c = null;
        }
        c = obj.children.array[0];
        // appendObject@5355
        this.appendObject(c, from, opts);
      }
    }
  }

  function syncNavmeshs() {
    if (this.lockReason != null) {
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Cannot sync physics: " + this.lockReason);
      if (null != null) {
      }
      if (null != null) {
      }
      // toString@14286
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 102;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace(toString(callStack()));
      shiro.online.$Log.maxErrorCount = 10;
      if (null == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), "Cannot sync physics: " + this.lockReason, false, new dynobj@10325(), null, null);
    }
    if (this.type.constructorIndex == 2) {
      var s = this.type.0;
      if (s.planet != this.lastOrbit) {
        this.dirty = true;
      }
    }
    if (this.lastModeHmdProps != $Main.PREFS.collisionHmdProps) {
      this.dirty = true;
    }
    if (this.lastModeProps != $Main.PREFS.collisionModeProps) {
      this.dirty = true;
    }
    this.lastModeHmdProps = $Main.PREFS.collisionHmdProps;
    this.lastModeProps = $Main.PREFS.collisionModeProps;
    if (!this.dirty) {
      return;
    }
    this.dirty = false;
    this.worldId++;
    this.worldId = this.worldId;
    this.physicalWorld = new shiro.physics.collision.PhysicsWorld@1988(1000, null);
    this.bodyCount = 0;
    this.planet = null;
    switch (this.type.constructorIndex) {
      case 0:
        new dynobj@10325()["fileName"] = "src/logic/CollisionManager.hx";
        new dynobj@10325()["lineNumber"] = 865;
        new dynobj@10325()["className"] = "logic.CollisionManager";
        new dynobj@10325()["methodName"] = "syncNavmeshs";
        trace("Warning : sync all navmeshs is slow, should be used only for debug purpose");
        if ($Game._inst.me.currentShip != null) {
        }
        if ($Game._inst.me.persona.cinematicSystem != null) {
        }
        if ($Game._inst.me.persona.currentSystem.planets == null) {
        }
        while ($Game._inst.me.persona.currentSystem.planets.array.length > 0) {
          reg20++;
          if ($Game._inst.me.persona.currentSystem.planets.array.length <= 0) {
            var p = null;
          }
          p = $Game._inst.me.persona.currentSystem.planets.array.array[0];
          // appendPhysics@5438
          p.appendPhysics(this);
        }
        if ($Game._inst.me.currentShip != null) {
        }
        if ($Game._inst.me.persona.cinematicSystem != null) {
        }
        if ($Game._inst.me.persona.currentSystem.buildings == null) {
        }
        while ($Game._inst.me.persona.currentSystem.buildings.array.length > 0) {
          reg20++;
          if ($Game._inst.me.persona.currentSystem.buildings.array.length <= 0) {
            var b = null;
          }
          b = $Game._inst.me.persona.currentSystem.buildings.array.array[0];
          // appendPhysics@5438
          b.appendPhysics(this);
        }
      case 1:
        p = this.type.0;
        switch (p.location.constructorIndex) {
          case 1:
            var st = p.location.0;
            this.origin = new h3d.VectorImpl@664(st.x, st.y, st.z);
            // appendPhysics@5438
            st.appendPhysics(this);
          case 2:
            p = p.location.0;
            this.origin = new h3d.VectorImpl@664(p.x, p.y, p.z);
            // appendPhysics@5438
            p.appendPhysics(this);
          case 3:
            b = p.location.0;
            this.origin = new h3d.VectorImpl@664(b.x, b.y, b.z);
            // appendPhysics@5438
            b.appendPhysics(this);
        }
      case 2:
        s = this.type.0;
        this.lastOrbit = s.planet;
        if (s.planet != null) {
          this.origin = new h3d.VectorImpl@664(s.planet.x, s.planet.y, s.planet.z);
          // appendPhysics@5438
          s.planet.appendPhysics(this);
        } else {
          if (s.cinematicSystem != null) {
          }
          if (s.currentSystem.buildings == null) {
          }
          while (s.currentSystem.buildings.array.length > 0) {
            reg20++;
            if (s.currentSystem.buildings.array.length <= 0) {
              b = null;
            }
            b = s.currentSystem.buildings.array.array[0];
            // appendPhysics@5438
            b.appendPhysics(this);
          }
        }
      case 3:
        p = this.type.0;
        var pos = this.type.1;
        this.origin = new h3d.VectorImpl@664(p.x, p.y, p.z);
        // appendPhysics@5438
        p.appendPhysics(this);
    }
  }

  function initMonitor() {}
}

static function <none>(hit: other, _: other): Bool {
  if (reg1.body.isLadder) {
    return true;
  }
  if (hit.0 != null) {
    if (!hit.0(reg1)) {
      return true;
    }
  }
  if (hit.1.length <= 0) {
  }
  if (hit.1.array[0] == null) {
    if (hit.1.length <= 0) {
      // __expand@84
      hit.1.__expand(0);
    }
    hit.1.array[0] = reg1;
  } else {
    if (hit.1.length <= 0) {
    }
    if (hit.1.length <= 0) {
      // __expand@84
      hit.1.__expand(0);
    }
    hit.1.array[0] = reg1;
    if (hit.1.length <= 0) {
    }
    if (reg1.fraction == hit.1.array[0].fraction) {
      if (hit.1.length <= 0) {
      }
      if (hit.1.length <= 0) {
        // __expand@84
        hit.1.__expand(0);
      }
      hit.1.array[0] = reg1;
    }
  }
  return true;
}

static function <none>(contact: other, _: other): Bool {
  if (contact.1.length <= 0) {
  }
  if (contact.1.length <= 0) {
  }
  new h3d.VectorImpl@664(0, 0, 0).x = reg27;
  if (contact.1.length <= 0) {
  }
  if (contact.1.length <= 0) {
  }
  new h3d.VectorImpl@664(0, 0, 0).y = reg30;
  if (contact.1.length <= 0) {
  }
  if (contact.1.length <= 0) {
  }
  new h3d.VectorImpl@664(0, 0, 0).z = reg32;
  if (contact.1.length <= 0) {
    // __expand@84
    contact.1.__expand(0);
  }
  contact.1.array[0] = new h3d.VectorImpl@664(0, 0, 0);
  return true;
}

static function <none>(d: Function, e: Float, o: ent.Entity, _: h3d.scene.Object): Bool {
  return d(e, o);
}

static function <none>(hit: other, id: other, _: Int): Bool {
  var d1 = id.fraction * hit.2;
  // get@12233
  var body = hit.4.physicalWorld.bodies.get(reg2);
  var bodyData = body.userData;
  if (hit.3) {
    if (hit.0 != null) {
      if (bodyData != null) {
      }
      if (bodyData != null) {
      }
    }
    if (hit.0(d1, null, null)) {
      if (hit.1.length <= 0) {
        // __expand@196
        hit.1.__expand(0);
      }
      hit.1.bytes[0 << 3] = d1;
      return false;
    }
  } else {
    if (hit.1.length <= 0) {
    }
    if (hit.0 != null) {
      if (bodyData != null) {
      }
      if (bodyData != null) {
      }
    }
    if (hit.0(d1, null, null)) {
      if (hit.1.length <= 0) {
        // __expand@196
        hit.1.__expand(0);
      }
      hit.1.bytes[0 << 3] = d1;
    }
  }
  return true;
}

static function <none>(hit: other, _: other): Bool {
  if (reg1.body.isLadder) {
    if (hit.1.length <= 0) {
      // __expand@84
      hit.1.__expand(0);
    }
    hit.1.array[0] = reg1.body;
  } else {
    // math_sqrt@15808
    // math_sqrt@15808
    // math_acos@16705
    var a = math_acos(reg1.normal.x * hit.2.x + reg1.normal.y * hit.2.y + reg1.normal.z * hit.2.z / math_sqrt(reg1.normal.x * reg1.normal.x + reg1.normal.y * reg1.normal.y + reg1.normal.z * reg1.normal.z) * math_sqrt(hit.2.x * hit.2.x + hit.2.y * hit.2.y + hit.2.z * hit.2.z));
    var dir = hit.2;
    dir = reg1.normal;
    var pen = reg1.penetration;
    if (hit.3.length <= 0) {
    }
    if (hit.3.length <= 0) {
    }
    if (hit.3.length <= 0) {
      // __expand@196
      hit.3.__expand(0);
    }
    hit.3.bytes[0 << 3] = hit.3.bytes[0 << 3];
    if (hit.4.length <= 0) {
    }
    if (hit.4.length <= 0) {
    }
    if (hit.4.length <= 0) {
    }
    if (hit.4.length <= 0) {
      // __expand@84
      hit.4.__expand(0);
    }
    hit.4.array[0] = new h3d.VectorImpl@664(hit.4.array[0].x + dir.x * reg20, hit.4.array[0].y + dir.y * reg20, hit.4.array[0].z + dir.z * reg20);
    // push@64
  }
  return true;
}

static function <none>(hit: other, _: other): Bool {
  if (reg1.body.isLadder) {
    return true;
  }
  if (reg1.penetration <= logic.$CollisionManager.EPSILON) {
  }
  if (hit.1.length <= 0) {
    // __expand@84
    hit.1.__expand(0);
  }
  hit.1.array[0] = true;
  return false;
  if (hit.0.length <= 0) {
  }
  if (hit.0.array[0] != null) {
    if (hit.0.length <= 0) {
    }
  }
  if (hit.0.length <= 0) {
    // __expand@84
    hit.0.__expand(0);
  }
  hit.0.array[0] = reg1;
  return true;
}

