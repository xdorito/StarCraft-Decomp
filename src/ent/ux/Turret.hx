// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.$Turret extends hl.Class {
  var PITCH_OBJ_NAME: <none>;
  var YAW_OBJ_NAME: <none>;
  var BARREL_OBJ_NAME: <none>;
  var FLARE_OBJ_NAME: <none>;
  var FORWARD: h3d.VectorImpl;

  dynamic function __constructor__(unit: <none>, obj: ent.Unit, eid: h3d.scene.Object, _: Int) {
    // __constructor__@10756
    __constructor__(this, kind, unit, obj, eid);
    this.yawObj = obj.cullingCollider(ent.ux.$Turret.YAW_OBJ_NAME);
    this.pitchObj = obj.cullingCollider(ent.ux.$Turret.PITCH_OBJ_NAME);
    this.barrelObj = obj.cullingCollider(ent.ux.$Turret.BARREL_OBJ_NAME);
    this.flareObj = obj.cullingCollider(ent.ux.$Turret.FLARE_OBJ_NAME);
    if (this.flareObj != null) {
      this.flareObj.flags = this.flareObj.flags && 2 ^ -1;
    }
    if (this.pitchObj != null) {
      // applyAnimationTransform@3893
      this.pitchObj.applyAnimationTransform(true);
    }
    if (this.pitchObj != null) {
    }
    if (this.barrelObj != null) {
    }
    if (this.pitchObj != null) {
    }
    if (this.barrelObj != null) {
    }
    if (this.pitchObj != null) {
    }
    if (this.barrelObj != null) {
    }
    this.pitchOffset = new h3d.VectorImpl@664(null + null, null + null, null + null);
  }
}

class ent.ux.Turret extends ent.ux.ExternalTool {
  var pitchObj: h3d.scene.Object;
  var yawObj: h3d.scene.Object;
  var barrelObj: h3d.scene.Object;
  var flareObj: h3d.scene.Object;
  var pitchOffset: h3d.VectorImpl;
  var currentDir: h3d.VectorImpl;
  static var PITCH_OBJ_NAME: <none>;
  static var YAW_OBJ_NAME: <none>;
  static var BARREL_OBJ_NAME: <none>;
  static var FLARE_OBJ_NAME: <none>;
  static var FORWARD: h3d.VectorImpl;

  static function __constructor__(kind: ent.ux.Turret, unit: <none>, obj: ent.Unit, eid: h3d.scene.Object, _: Int) {
    // __constructor__@10756
    __constructor__(this, kind, unit, obj, eid);
    this.yawObj = obj.cullingCollider(ent.ux.$Turret.YAW_OBJ_NAME);
    this.pitchObj = obj.cullingCollider(ent.ux.$Turret.PITCH_OBJ_NAME);
    this.barrelObj = obj.cullingCollider(ent.ux.$Turret.BARREL_OBJ_NAME);
    this.flareObj = obj.cullingCollider(ent.ux.$Turret.FLARE_OBJ_NAME);
    if (this.flareObj != null) {
      this.flareObj.flags = this.flareObj.flags && 2 ^ -1;
    }
    if (this.pitchObj != null) {
      // applyAnimationTransform@3893
      this.pitchObj.applyAnimationTransform(true);
    }
    if (this.pitchObj != null) {
    }
    if (this.barrelObj != null) {
    }
    if (this.pitchObj != null) {
    }
    if (this.barrelObj != null) {
    }
    if (this.pitchObj != null) {
    }
    if (this.barrelObj != null) {
    }
    this.pitchOffset = new h3d.VectorImpl@664(null + null, null + null, null + null);
  }

  function get_target(): other {
    return this.unit.toolTarget;
  }

  function get_targetEntity(): ent.Entity {
    if (this.unit != null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        // thrown@23
        throw thrown("Can't access targetEntity on server because it could have to return client-only entities")
      }
      if (this.unit.__host == null) {
        return null;
      }
      if (this.unit.toolTarget == null) {
        return null;
      }
      switch (this.unit.toolTarget.constructorIndex) {
        default:
          return null;
          // hi64get@14398
          // check@14
          if (ent.$Entity.check(hi64get(this.unit.__host.ctx.refs, this.unit.toolTarget.0))) {
          }
          return null;
          // hi64get@14398
          // check@14
          if (ent.$Planet.check(hi64get(this.unit.__host.ctx.refs, this.unit.toolTarget.0))) {
          }
          if (null != null) {
            // getClientResourceById@8050
            return null.res.getClientResourceById(this.unit.toolTarget.1);
          }
          return null;
      }
    }
    return null;
  }

  function get_targetPoint(): h3d.VectorImpl {
    if (this.unit.toolTarget == null) {
      return null;
    }
    switch (this.unit.toolTarget.constructorIndex) {
      default:
        return null;
        var x = this.unit.toolTarget.0;
        var y = this.unit.toolTarget.1;
        var z = this.unit.toolTarget.2;
        return new h3d.VectorImpl@664(x, y, z);
        var e = this.unit.toolTarget.0;
        x = this.unit.toolTarget.1;
        y = this.unit.toolTarget.2;
        z = this.unit.toolTarget.3;
        if (x != null) {
          return new h3d.VectorImpl@664(x, y, z);
        }
        if (this.unit != null) {
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
            // thrown@23
            throw thrown("Can't access targetEntity on server because it could have to return client-only entities")
          }
          if (this.unit.__host == null) {
          } else {
            if (this.unit.toolTarget == null) {
            } else {
              switch (this.unit.toolTarget.constructorIndex) {
                case 2:
                  // hi64get@14398
                  // check@14
                  if (ent.$Entity.check(hi64get(this.unit.__host.ctx.refs, this.unit.toolTarget.0))) {
                  }
                case 3:
                  // hi64get@14398
                  // check@14
                  if (ent.$Planet.check(hi64get(this.unit.__host.ctx.refs, this.unit.toolTarget.0))) {
                  }
                  if (null != null) {
                    // getClientResourceById@8050
                  }
              }
            }
          }
        }
        if (null != null) {
          return new h3d.VectorImpl@664(null.x, null.y, null.z);
        }
        return null;
        var planet = this.unit.toolTarget.0;
        var resId = this.unit.toolTarget.1;
        x = this.unit.toolTarget.2;
        y = this.unit.toolTarget.3;
        z = this.unit.toolTarget.4;
        if (x != null) {
          return new h3d.VectorImpl@664(x, y, z);
        }
        if (this.unit != null) {
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
            // thrown@23
            throw thrown("Can't access targetEntity on server because it could have to return client-only entities")
          }
          if (this.unit.__host == null) {
          } else {
            if (this.unit.toolTarget == null) {
            } else {
              switch (this.unit.toolTarget.constructorIndex) {
                case 2:
                  // hi64get@14398
                  // check@14
                  if (ent.$Entity.check(hi64get(this.unit.__host.ctx.refs, this.unit.toolTarget.0))) {
                  }
                case 3:
                  // hi64get@14398
                  // check@14
                  if (ent.$Planet.check(hi64get(this.unit.__host.ctx.refs, this.unit.toolTarget.0))) {
                  }
                  if (null != null) {
                    // getClientResourceById@8050
                  }
              }
            }
          }
        }
        if (null != null) {
          return new h3d.VectorImpl@664(null.x, null.y, null.z);
        }
        return null;
    }
  }

  function get_targetDirection(): h3d.VectorImpl {
    if (this.unit.toolTarget == null) {
      return null;
    }
    if (this.unit.toolTarget.constructorIndex == 1) {
      var x = this.unit.toolTarget.0;
      var y = this.unit.toolTarget.1;
      var z = this.unit.toolTarget.2;
      return new h3d.VectorImpl@664(x, y, z);
    }
    return null;
  }

  function resetRotation() {
    if (this.pitchObj != null) {
      // setRotation@3948
      this.pitchObj.setRotation(0, 0, 0);
    }
    if (this.yawObj != null) {
      // setRotation@3948
      this.yawObj.setRotation(0, 0, 0);
    }
  }

  function getTargetDir(localOffset: h3d.scene.Object, sceneRelative: h3d.VectorImpl, _: other): h3d.VectorImpl {
    if (sceneRelative == null) {
    }
    if (relativeTo == null) {
      relativeTo = this.obj;
    }
    if (this.unit == null) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "no unit");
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
      logError("spacecraft", getVersion(), "no unit", false, new dynobj@10325(), null, null);
      return ent.ux.$Turret.FORWARD;
    }
    if (this.unit.toolTarget == null) {
      var tp = null;
    } else {
      switch (this.unit.toolTarget.constructorIndex) {
        default:
          tp = null;
        case 0:
          tp = new h3d.VectorImpl@664(this.unit.toolTarget.0, this.unit.toolTarget.1, this.unit.toolTarget.2);
        case 2:
          tp = if (this.unit.toolTarget.1 != null) {
            new h3d.VectorImpl@664(this.unit.toolTarget.1, this.unit.toolTarget.2, this.unit.toolTarget.3);
          } else {
            if (this.unit != null) {
              // get_value@15807
              if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
                // thrown@23
                throw thrown("Can't access targetEntity on server because it could have to return client-only entities")
              }
              if (this.unit.__host == null) {
              } else {
                if (this.unit.toolTarget == null) {
                } else {
                  switch (this.unit.toolTarget.constructorIndex) {
                    case 2:
                      // hi64get@14398
                      // check@14
                      if (ent.$Entity.check(hi64get(this.unit.__host.ctx.refs, this.unit.toolTarget.0))) {
                      }
                    case 3:
                      // hi64get@14398
                      // check@14
                      if (ent.$Planet.check(hi64get(this.unit.__host.ctx.refs, this.unit.toolTarget.0))) {
                      }
                      if (null != null) {
                        // getClientResourceById@8050
                      }
                  }
                }
              }
            }
            if (null != null) {
            }
            null;
          };
        case 3:
          tp = if (this.unit.toolTarget.2 != null) {
            new h3d.VectorImpl@664(this.unit.toolTarget.2, this.unit.toolTarget.3, this.unit.toolTarget.4);
          } else {
            if (this.unit != null) {
              // get_value@15807
              if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
                // thrown@23
                throw thrown("Can't access targetEntity on server because it could have to return client-only entities")
              }
              if (this.unit.__host == null) {
              } else {
                if (this.unit.toolTarget == null) {
                } else {
                  switch (this.unit.toolTarget.constructorIndex) {
                    case 2:
                      // hi64get@14398
                      // check@14
                      if (ent.$Entity.check(hi64get(this.unit.__host.ctx.refs, this.unit.toolTarget.0))) {
                      }
                    case 3:
                      // hi64get@14398
                      // check@14
                      if (ent.$Planet.check(hi64get(this.unit.__host.ctx.refs, this.unit.toolTarget.0))) {
                      }
                      if (null != null) {
                        // getClientResourceById@8050
                      }
                  }
                }
              }
            }
            if (null != null) {
            }
            null;
          };
      }
    }
    var td = if (this.unit.toolTarget == null) {
      null;
    } else {
      if (this.unit.toolTarget.constructorIndex == 1) {
        new h3d.VectorImpl@664(this.unit.toolTarget.0, this.unit.toolTarget.1, this.unit.toolTarget.2);
      } else {
        null;
      };
    };
    if (tp == null) {
      if (td == null) {
        return ent.ux.$Turret.FORWARD;
      }
    }
    var pt = new h3d.VectorImpl@664(0, 0, 0);
    if (td != null) {
      pt.x = td.x;
      pt.y = td.y;
      pt.z = td.z;
      var invMat = new h3d.MatrixImpl@649();
      // getAbsPos@3919
      // load@4183
      invMat.load(relativeTo.getAbsPos());
      // initInverse@4176
      invMat.initInverse(invMat);
      pt.x = pt.x * invMat._11 + pt.y * invMat._21 + pt.z * invMat._31;
      pt.y = pt.x * invMat._12 + pt.y * invMat._22 + pt.z * invMat._32;
      pt.z = pt.x * invMat._13 + pt.y * invMat._23 + pt.z * invMat._33;
      return pt;
    }
    pt = new h3d.VectorImpl@664(0, 0, 0);
    pt.x = tp.x;
    pt.y = tp.y;
    pt.z = tp.z;
    invMat = new h3d.MatrixImpl@649();
    // getAbsPos@3919
    // load@4183
    invMat.load(relativeTo.getAbsPos());
    if (false) {
      // getScene@3918
      var scene = relativeTo.getScene();
      if (scene != null) {
        invMat._41 = invMat._41 - scene.x;
        invMat._42 = invMat._42 - scene.y;
        invMat._43 = invMat._43 - scene.z;
      }
    }
    // initInverse@4176
    invMat.initInverse(invMat);
    pt.x = pt.x * invMat._11 + pt.y * invMat._21 + pt.z * invMat._31 + invMat._41;
    pt.y = pt.x * invMat._12 + pt.y * invMat._22 + pt.z * invMat._32 + invMat._42;
    pt.z = pt.x * invMat._13 + pt.y * invMat._23 + pt.z * invMat._33 + invMat._43;
    if (localOffset != null) {
      pt = new h3d.VectorImpl@664(pt.x - localOffset.x, pt.y - localOffset.y, pt.z - localOffset.z);
    }
    // math_sqrt@15808
    return new h3d.VectorImpl@664(pt.x * 1 / math_sqrt(0), pt.y * 1 / math_sqrt(0), pt.z * 1 / math_sqrt(0));
  }

  function rotateToward(targetDir: h2d.col.PointImpl, speed: h2d.col.PointImpl, _: Float): h2d.col.PointImpl {
    if (curDir.x == targetDir.x) {
      if (curDir.y == targetDir.y) {
        return curDir;
      }
    }
    var dot = targetDir.x * curDir.y - targetDir.y * curDir.x;
    var _this.x = 0;
    var _this.y = 0;
    _this.x = curDir.x;
    _this.y = curDir.y;
    // math_cos@16700
    // math_sin@16701
    _this.y = _this.x * math_sin(speed * -1) + _this.y * math_cos(speed * -1);
    _this.x = _this.x * math_cos(speed * -1) - _this.y * math_sin(speed * -1);
    var newDot = targetDir.x * _this.y - targetDir.y * _this.x;
    if (-1 != -1) {
      return targetDir;
    }
    // math_sqrt@15808
    return new h2d.col.PointImpl@447(_this.x * 1 / math_sqrt(0), _this.y * 1 / math_sqrt(0));
  }

  function rotateBase(_: Float) {
    var qDir = new h3d.Quat@656(null, null, null, null);
    qDir = new h3d.Quat@656(null, null);
    // toEuler@4353
    var targetRZ = qDir.toEuler().z;
    var targetDZ = new h2d.col.PointImpl@447([missing expr], [missing expr]);
    var curRZ = if (this.yawObj != null) {
      // getRotationQuat@3952
      // toEuler@4353
      this.yawObj.getRotationQuat().toEuler().z;
    } else {
      null;
    };
    var curDZ = new h2d.col.PointImpl@447(curRZ, curRZ);
    // rotateToward@23415
    var newDZ = this.rotateToward(curDZ, targetDZ, this.getRotationSpeed() * dt);
    if (this.yawObj != null) {
      // math_atan2@16707
      // setRotation@3948
      this.yawObj.setRotation(0, 0, math_atan2(newDZ.y, newDZ.x));
    }
  }

  function rotateGun(_: Float): h3d.VectorImpl {
    var qDir = new h3d.Quat@656(null, null, null, null);
    qDir = new h3d.Quat@656(this.pitchOffset, null);
    // toEuler@4353
    var targetRY = -qDir.toEuler().y;
    var targetDY = new h2d.col.PointImpl@447([missing expr], [missing expr]);
    var curRY = if (this.pitchObj != null) {
      // getRotationQuat@3952
      // toEuler@4353
      this.pitchObj.getRotationQuat().toEuler().y;
    } else {
      null;
    };
    var curDY = new h2d.col.PointImpl@447(curRY, curRY);
    // rotateToward@23415
    var newDY = this.rotateToward(curDY, targetDY, this.getRotationSpeed() * dt);
    if (this.pitchObj != null) {
      // math_atan2@16707
      // setRotation@3948
      this.pitchObj.setRotation(0, math_atan2(newDY.y, newDY.x), 0);
    }
    return this.pitchOffset;
  }

  function update(_: Float) {
    // update@10750
    this.update(dt);
    if (this.flareObj != null) {
      if (this.isActive()) {
        this.flareObj.flags = this.flareObj.flags || 2;
      } else {
        this.flareObj.flags = this.flareObj.flags && 2 ^ -1;
      }
    }
    // rotateBase@23416
    this.rotateBase(dt);
    // rotateGun@23417
    this.currentDir = this.rotateGun(dt);
  }

  function getRotationSpeed(): Float {
    return $Const.TurretRotationSpeed;
  }
}

