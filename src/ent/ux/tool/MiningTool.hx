// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.tool.$MiningTool extends hl.Class {

  dynamic function __constructor__(unit: <none>, obj: ent.Unit, eid: h3d.scene.Object, _: Int) {
    // __constructor__@28461
    __constructor__(this, kind, unit, obj, eid);
  }
}

class ent.ux.tool.MiningTool extends ent.ux.tool.LaserWeapon {
  var impactOreFx: gfx.FxHandler;
  var impactDustFx: gfx.FxHandler;

  static function __constructor__(kind: ent.ux.tool.MiningTool, unit: <none>, obj: ent.Unit, eid: h3d.scene.Object, _: Int) {
    // __constructor__@28461
    __constructor__(this, kind, unit, obj, eid);
  }

  function onStopFiring() {
    // onStopFiring@28457
    this.onStopFiring();
    if (this.impactDustFx != null) {
      // stop@6021
      this.impactDustFx.stop();
    }
    this.impactDustFx = null;
    if (this.impactOreFx != null) {
      // stop@6021
      this.impactOreFx.stop();
    }
    this.impactOreFx = null;
  }

  function remove() {
    // remove@28460
    this.remove();
    if (this.impactDustFx != null) {
      // stop@6021
      this.impactDustFx.stop();
    }
    this.impactDustFx = null;
    if (this.impactOreFx != null) {
      // stop@6021
      this.impactOreFx.stop();
    }
    this.impactOreFx = null;
  }

  function isActive(): Bool {
    // isActive@10748
    var active = this.isActive();
    if (!active) {
      // getModule@10905
      if (this.unit.modules.getModule("Mine") != null) {
        // allItemsDestroyed@10720
        return this.unit.modules.getModule("Mine").allItemsDestroyed();
      }
      return null;
    }
    return true;
  }

  function isAtRange(): Bool {
    if (this.unit.toolTarget == null) {
      return false;
    }
    if (this.unit.toolTarget.constructorIndex == 3) {
      var planetUid = this.unit.toolTarget.0;
      var resId = this.unit.toolTarget.1;
      if (this.unit != null) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
          // thrown@23
          throw thrown("Can't access targetEntity on server because it could have to return client-only entities")
        }
        if (this.unit.__host == null) {
          var e = null;
        } else {
          if (this.unit.toolTarget == null) {
            e = null;
          } else {
            switch (this.unit.toolTarget.constructorIndex) {
              default:
                e = null;
              case 2:
                // hi64get@14398
                // check@14
                if (ent.$Entity.check(hi64get(this.unit.__host.ctx.refs, this.unit.toolTarget.0))) {
                }
                e = null;
              case 3:
                // hi64get@14398
                // check@14
                if (ent.$Planet.check(hi64get(this.unit.__host.ctx.refs, this.unit.toolTarget.0))) {
                }
                if (null != null) {
                  // getClientResourceById@8050
                }
                e = null;
            }
          }
        }
      } else {
        e = null;
      }
      if (e == null) {
        return false;
      }
      // check@14
      var res = if (ent.$PlanetResource.check(e)) {
        e;
      } else {
        null;
      };
      if (res != null) {
        // getActionRange@8180
      }
      var range = if (null != null) {
        null;
      } else {
        $Const.ShipGatherDistance;
      };
    }
    return false;
    return false;
  }

  function getImpactPos(dir: h3d.VectorImpl, ent: h3d.VectorImpl, _: ent.Entity): h3d.VectorImpl {
    if (ent != null) {
      if (ent.obj != null) {
      }
    }
    if ($Main.PREFS.debugResources) {
      return null;
    }
    var ray = new h3d.col.Ray@1406();
    ray.px = from.x;
    ray.py = from.y;
    ray.pz = from.z;
    ray.lx = dir.x;
    ray.ly = dir.y;
    ray.lz = dir.z;
    // normalize@7425
    ray.normalize();
    // getInvPos@3902
    ray.px = ray.px * ent.obj.getInvPos()._11 + ray.py * ent.obj.getInvPos()._21 + ray.pz * ent.obj.getInvPos()._31 + ent.obj.getInvPos()._41;
    ray.py = ray.px * ent.obj.getInvPos()._12 + ray.py * ent.obj.getInvPos()._22 + ray.pz * ent.obj.getInvPos()._32 + ent.obj.getInvPos()._42;
    ray.pz = ray.px * ent.obj.getInvPos()._13 + ray.py * ent.obj.getInvPos()._23 + ray.pz * ent.obj.getInvPos()._33 + ent.obj.getInvPos()._43;
    ray.lx = ray.lx * ent.obj.getInvPos()._11 + ray.ly * ent.obj.getInvPos()._21 + ray.lz * ent.obj.getInvPos()._31;
    ray.ly = ray.lx * ent.obj.getInvPos()._12 + ray.ly * ent.obj.getInvPos()._22 + ray.lz * ent.obj.getInvPos()._32;
    ray.lz = ray.lx * ent.obj.getInvPos()._13 + ray.ly * ent.obj.getInvPos()._23 + ray.lz * ent.obj.getInvPos()._33;
    // normalize@7425
    ray.normalize();
    var col = ent.<field62>(null);
    // check@14
    var objCol = if (h3d.col.$ObjectCollider.check(col)) {
      col;
    } else {
      null;
    };
    if (objCol != null) {
    }
    // check@14
    var optCol = if (h3d.col.$OptimizedCollider.check(null)) {
      null;
    } else {
      null;
    };
    if (optCol == null) {
      return null;
    }
    var prevCheckInside = optCol.checkInside;
    optCol.checkInside = true;
    // rayIntersection@22605
    var d = optCol.rayIntersection(ray, true);
    optCol.checkInside = prevCheckInside;
    return null;
    var p.x = ray.px + d * ray.lx;
    var p.y = ray.py + d * ray.ly;
    var p.z = ray.pz + d * ray.lz;
    // getAbsPos@3919
    p.x = p.x * ent.obj.getAbsPos()._11 + p.y * ent.obj.getAbsPos()._21 + p.z * ent.obj.getAbsPos()._31 + ent.obj.getAbsPos()._41;
    p.y = p.x * ent.obj.getAbsPos()._12 + p.y * ent.obj.getAbsPos()._22 + p.z * ent.obj.getAbsPos()._32 + ent.obj.getAbsPos()._42;
    p.z = p.x * ent.obj.getAbsPos()._13 + p.y * ent.obj.getAbsPos()._23 + p.z * ent.obj.getAbsPos()._33 + ent.obj.getAbsPos()._43;
    return new h3d.VectorImpl@664(p.x - $Game._inst.s3d.x, p.y - $Game._inst.s3d.y, p.z - $Game._inst.s3d.z);
  }

  function getLaserFxSet(): other {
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
    // check@14
    var res = if (ent.$PlanetResource.check(null)) {
      null;
    } else {
      null;
    };
    if (res != null) {
      // isEmpty@8191
      if (!res.isEmpty()) {
        // clientIsResourceScanned@11361
        if (!$Game._inst.me.progress.clientIsResourceScanned(res)) {
          return this.ineffectiveSet;
        }
      }
    }
    return this.defaultSet;
  }

  function updateGun(_: Float) {
    if (this.unit.toolTarget == null) {
      // onStopFiring@28462
      this.onStopFiring();
      return;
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
    // check@14
    var res = if (ent.$PlanetResource.check(null)) {
      null;
    } else {
      null;
    };
    if (res != null) {
      // isEmpty@8191
      if (!res.isEmpty()) {
        // isType@8195
      }
    }
    var canMine = if (res.isType(2)) {
      true;
    } else {
      false;
    };
    // isAtRange@28465
    var atRange = this.isAtRange();
    if (!canMine) {
    }
    if (atRange) {
      if (this.impactDustFx == null) {
        // fromPrefabRes@21634
        new dynobj@10325()["loop"] = true;
        new dynobj@10325()["world"] = true;
        // playFx@5432
        this.impactDustFx = res.playFx(fromPrefabRes(this.template.ineffectiveSet.impact), new dynobj@10325(), null);
      }
    } else {
      if (this.impactDustFx != null) {
        // stop@6021
        this.impactDustFx.stop();
        this.impactDustFx = null;
      }
    }
    if (canMine) {
    }
    if (atRange) {
      if (this.impactOreFx == null) {
        // fromPrefabRes@21634
        new dynobj@10325()["loop"] = true;
        new dynobj@10325()["world"] = true;
        // playFx@5432
        this.impactOreFx = res.playFx(fromPrefabRes(this.template.defaultSet.impact), new dynobj@10325(), null);
      }
    } else {
      if (this.impactOreFx != null) {
        // stop@6021
        this.impactOreFx.stop();
        this.impactOreFx = null;
      }
    }
    // getLaserFxSet@28467
    var laserSet = this.getLaserFxSet();
    // getAllLaserFxSet@28453
    while (this.getAllLaserFxSet().length > 0) {
      if (this.getAllLaserFxSet().length <= 0) {
        var set = null;
      }
      set = this.getAllLaserFxSet().array[0];
      0++;
      if (set == laserSet) {
        continue;
      }
      if (set.laser != null) {
        // set_visible@28469
      }
      if (set.flashFx != null) {
        if (set.flashFx.visible != false) {
          set.flashFx.changed = true;
        }
        set.flashFx.visible = false;
      }
    }
    if (laserSet.laser != null) {
      // set_visible@28469
    }
    if (laserSet.flashFx != null) {
      if (laserSet.flashFx.visible != atRange) {
        laserSet.flashFx.changed = true;
      }
      laserSet.flashFx.visible = atRange;
    }
    // getAbsPos@3919
    var barrelPos = new h3d.VectorImpl@664(0, 0, 0);
    barrelPos.x = this.barrelObj.getAbsPos()._41;
    barrelPos.y = this.barrelObj.getAbsPos()._42;
    barrelPos.z = this.barrelObj.getAbsPos()._43;
    var tmpDir = new h3d.VectorImpl@664(this.currentDir.x, this.currentDir.y, this.currentDir.z);
    if (this.yawObj != null) {
      // getAbsPos@3919
      tmpDir.x = tmpDir.x * this.yawObj.getAbsPos()._11 + tmpDir.y * this.yawObj.getAbsPos()._21 + tmpDir.z * this.yawObj.getAbsPos()._31;
      tmpDir.y = tmpDir.x * this.yawObj.getAbsPos()._12 + tmpDir.y * this.yawObj.getAbsPos()._22 + tmpDir.z * this.yawObj.getAbsPos()._32;
      tmpDir.z = tmpDir.x * this.yawObj.getAbsPos()._13 + tmpDir.y * this.yawObj.getAbsPos()._23 + tmpDir.z * this.yawObj.getAbsPos()._33;
    }
    // getImpactPos@28466
    if (this.getImpactPos(barrelPos, tmpDir, res) != null) {
      var impactPos = this.getImpactPos(barrelPos, tmpDir, res);
    } else {
      if (this.unit.toolTarget == null) {
        impactPos = null;
      } else {
        switch (this.unit.toolTarget.constructorIndex) {
          default:
            impactPos = null;
          case 0:
            impactPos = new h3d.VectorImpl@664(this.unit.toolTarget.0, this.unit.toolTarget.1, this.unit.toolTarget.2);
          case 2:
            impactPos = if (this.unit.toolTarget.1 != null) {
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
            impactPos = if (this.unit.toolTarget.2 != null) {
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
    }
    if (impactPos != null) {
      if (laserSet.laser != null) {
        // setPositions@28470
        laserSet.laser.setPositions(new h3d.VectorImpl@664(barrelPos.x - $Game._inst.s3d.x, barrelPos.y - $Game._inst.s3d.y, barrelPos.z - $Game._inst.s3d.z), impactPos);
      }
    }
    var up = null;
    if (this.unit.planet != null) {
      if (res != null) {
        // getSubAsteroid@8153
        var ast = res.getSubAsteroid();
        if (ast != null) {
          // getAbsPos@3919
          new h3d.VectorImpl@664(0, 0, 0).x = ast.obj.getAbsPos()._41;
          new h3d.VectorImpl@664(0, 0, 0).y = ast.obj.getAbsPos()._42;
          new h3d.VectorImpl@664(0, 0, 0).z = ast.obj.getAbsPos()._43;
          // getScene@3918
          if (ast.obj.getScene() == null) {
          }
        } else {
          // math_sqrt@15808
        }
        up = new h3d.VectorImpl@664(barrelPos.x - new h3d.VectorImpl@664(reg96.x - ast.obj.getScene().x, reg96.y - ast.obj.getScene().y, reg96.z - ast.obj.getScene().z).x * 1 / math_sqrt(0), barrelPos.y - new h3d.VectorImpl@664(reg96.x - ast.obj.getScene().x, reg96.y - ast.obj.getScene().y, reg96.z - ast.obj.getScene().z).y * 1 / math_sqrt(0), barrelPos.z - new h3d.VectorImpl@664(reg96.x - ast.obj.getScene().x, reg96.y - ast.obj.getScene().y, reg96.z - ast.obj.getScene().z).z * 1 / math_sqrt(0));
      }
      if (up == null) {
      } else {
        // math_sqrt@15808
      }
      up = new h3d.VectorImpl@664(barrelPos.x - this.unit.planet.x * 1 / math_sqrt(0), barrelPos.y - this.unit.planet.y * 1 / math_sqrt(0), barrelPos.z - this.unit.planet.z * 1 / math_sqrt(0));
    }
    if (up != null) {
      var _this.x = this.currentDir.x;
      var _this.y = this.currentDir.y;
      var _this.z = this.currentDir.z;
      if (this.yawObj != null) {
        // getAbsPos@3919
        _this.x = _this.x * this.yawObj.getAbsPos()._11 + _this.y * this.yawObj.getAbsPos()._21 + _this.z * this.yawObj.getAbsPos()._31;
        _this.y = _this.x * this.yawObj.getAbsPos()._12 + _this.y * this.yawObj.getAbsPos()._22 + _this.z * this.yawObj.getAbsPos()._32;
        _this.z = _this.x * this.yawObj.getAbsPos()._13 + _this.y * this.yawObj.getAbsPos()._23 + _this.z * this.yawObj.getAbsPos()._33;
      }
      var front.x = _this.x * -1;
      var front.y = _this.y * -1;
      var front.z = _this.z * -1;
      var cross = new h3d.VectorImpl@664(up.z * front.x - up.x * front.z * up.z - up.x * front.y - up.y * front.x * up.y, up.x * front.y - up.y * front.x * up.x - up.y * front.z - up.z * front.y * up.z, up.y * front.z - up.z * front.y * up.y - up.z * front.x - up.x * front.z * up.x);
      if (this.impactOreFx != null) {
        if (this.impactOreFx.x != impactPos.x) {
          this.impactOreFx.changed = true;
        }
        this.impactOreFx.x = impactPos.x;
        if (this.impactOreFx.y != impactPos.y) {
          this.impactOreFx.changed = true;
        }
        this.impactOreFx.y = impactPos.y;
        if (this.impactOreFx.z != impactPos.z) {
          this.impactOreFx.changed = true;
        }
        this.impactOreFx.z = impactPos.z;
      }
      if (this.impactOreFx != null) {
        // setDirection@6018
        this.impactOreFx.setDirection(cross, up);
      }
      if (this.impactDustFx != null) {
        if (this.impactDustFx.x != impactPos.x) {
          this.impactDustFx.changed = true;
        }
        this.impactDustFx.x = impactPos.x;
        if (this.impactDustFx.y != impactPos.y) {
          this.impactDustFx.changed = true;
        }
        this.impactDustFx.y = impactPos.y;
        if (this.impactDustFx.z != impactPos.z) {
          this.impactDustFx.changed = true;
        }
        this.impactDustFx.z = impactPos.z;
      }
      if (this.impactDustFx != null) {
        // setDirection@6018
        this.impactDustFx.setDirection(cross, up);
      }
    }
  }
}

