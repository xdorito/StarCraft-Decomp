// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.tool.$LaserWeapon extends hl.Class {

  dynamic function __constructor__(unit: <none>, obj: ent.Unit, eid: h3d.scene.Object, _: Int) {
    // __constructor__@23437
    __constructor__(this, kind, unit, obj, eid);
    this.defaultSet = {flashFx: null, impactFx: null, laser: null};
    var laserPrefab = this.template.defaultSet.projectile;
    if (laserPrefab != null) {
      // loadPrefab@13681
      // toFx@22563
      this.defaultSet.laser = new ent.ux.tool.LaserObject@21206(toFx($Game._inst.cache.loadPrefab(laserPrefab, null, null)));
      // set_visible@28469
    }
    var flashPrefab = this.template.defaultSet.eject;
    if (flashPrefab != null) {
      // fromPrefabRes@21634
      new dynobj@10325()["follow"] = this.barrelObj;
      new dynobj@10325()["loop"] = true;
      // playFx@10744
      this.defaultSet.flashFx = this.playFx(fromPrefabRes(flashPrefab), new dynobj@10325(), null);
      if (this.defaultSet.flashFx.visible != false) {
        this.defaultSet.flashFx.changed = true;
      }
      this.defaultSet.flashFx.visible = false;
    }
    this.ineffectiveSet = {flashFx: null, impactFx: null, laser: null};
    laserPrefab = this.template.ineffectiveSet.projectile;
    if (laserPrefab != null) {
      // loadPrefab@13681
      // toFx@22563
      this.ineffectiveSet.laser = new ent.ux.tool.LaserObject@21206(toFx($Game._inst.cache.loadPrefab(laserPrefab, null, null)));
      // set_visible@28469
    }
    flashPrefab = this.template.ineffectiveSet.eject;
    if (flashPrefab != null) {
      // fromPrefabRes@21634
      new dynobj@10325()["follow"] = this.barrelObj;
      new dynobj@10325()["loop"] = true;
      // playFx@10744
      this.ineffectiveSet.flashFx = this.playFx(fromPrefabRes(flashPrefab), new dynobj@10325(), null);
      if (this.ineffectiveSet.flashFx.visible != false) {
        this.ineffectiveSet.flashFx.changed = true;
      }
      this.ineffectiveSet.flashFx.visible = false;
    }
  }
}

class ent.ux.tool.$LaserObject extends hl.Class {
  var LASER_LIGHT_OBJ_NAME: <none>;
  var LASER_PIVOT_NAME: <none>;

  dynamic function __constructor__(_: hrt.prefab.fx.FXAnimation) {
    this.laserFx = fx;
    // getObjectByName@3907
    // check@14
    if (h3d.scene.pbr.$CapsuleLight.check(this.laserFx.getObjectByName(ent.ux.tool.$LaserObject.LASER_LIGHT_OBJ_NAME))) {
    }
    this.laserLight = null;
    // getObjectByName@3907
    this.laserPivot = this.laserFx.getObjectByName(ent.ux.tool.$LaserObject.LASER_PIVOT_NAME);
    // addChild@3909
    $Game._inst.s3d.addChild(fx);
  }
}

class ent.ux.tool.LaserWeapon extends ent.ux.Weapon {
  var defaultSet: other;
  var ineffectiveSet: other;

  static function __constructor__(kind: ent.ux.tool.LaserWeapon, unit: <none>, obj: ent.Unit, eid: h3d.scene.Object, _: Int) {
    // __constructor__@23437
    __constructor__(this, kind, unit, obj, eid);
    this.defaultSet = {flashFx: null, impactFx: null, laser: null};
    var laserPrefab = this.template.defaultSet.projectile;
    if (laserPrefab != null) {
      // loadPrefab@13681
      // toFx@22563
      this.defaultSet.laser = new ent.ux.tool.LaserObject@21206(toFx($Game._inst.cache.loadPrefab(laserPrefab, null, null)));
      // set_visible@28469
    }
    var flashPrefab = this.template.defaultSet.eject;
    if (flashPrefab != null) {
      // fromPrefabRes@21634
      new dynobj@10325()["follow"] = this.barrelObj;
      new dynobj@10325()["loop"] = true;
      // playFx@10744
      this.defaultSet.flashFx = this.playFx(fromPrefabRes(flashPrefab), new dynobj@10325(), null);
      if (this.defaultSet.flashFx.visible != false) {
        this.defaultSet.flashFx.changed = true;
      }
      this.defaultSet.flashFx.visible = false;
    }
    this.ineffectiveSet = {flashFx: null, impactFx: null, laser: null};
    laserPrefab = this.template.ineffectiveSet.projectile;
    if (laserPrefab != null) {
      // loadPrefab@13681
      // toFx@22563
      this.ineffectiveSet.laser = new ent.ux.tool.LaserObject@21206(toFx($Game._inst.cache.loadPrefab(laserPrefab, null, null)));
      // set_visible@28469
    }
    flashPrefab = this.template.ineffectiveSet.eject;
    if (flashPrefab != null) {
      // fromPrefabRes@21634
      new dynobj@10325()["follow"] = this.barrelObj;
      new dynobj@10325()["loop"] = true;
      // playFx@10744
      this.ineffectiveSet.flashFx = this.playFx(fromPrefabRes(flashPrefab), new dynobj@10325(), null);
      if (this.ineffectiveSet.flashFx.visible != false) {
        this.ineffectiveSet.flashFx.changed = true;
      }
      this.ineffectiveSet.flashFx.visible = false;
    }
  }

  function getLaserFxSet(): other {
    return this.defaultSet;
  }

  function getAllLaserFxSet(): hl.types.ArrayObj {
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = this.defaultSet;
    alloc_array([missing expr], 2)[1] = this.ineffectiveSet;
    // <none>@334
    return <none>(alloc_array([missing expr], 2));
  }

  function getBurstTargetPosition(): h3d.VectorImpl {
    // getBurstTargetPosition@23431
    var p = this.getBurstTargetPosition();
    p = new h3d.VectorImpl@664(p.x + $Game._inst.s3d.x, p.y + $Game._inst.s3d.y, p.z + $Game._inst.s3d.z);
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
    if (e != null) {
      // getInvPos@3902
      p.x = p.x * e.obj.getInvPos()._11 + p.y * e.obj.getInvPos()._21 + p.z * e.obj.getInvPos()._31 + e.obj.getInvPos()._41;
      p.y = p.x * e.obj.getInvPos()._12 + p.y * e.obj.getInvPos()._22 + p.z * e.obj.getInvPos()._32 + e.obj.getInvPos()._42;
      p.z = p.x * e.obj.getInvPos()._13 + p.y * e.obj.getInvPos()._23 + p.z * e.obj.getInvPos()._33 + e.obj.getInvPos()._43;
    }
    return p;
  }

  function updateBurst(_: Float) {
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
    if (null == null) {
      return;
    }
    // getAbsPos@3919
    var sceneBarrelPos.x = 0;
    var sceneBarrelPos.y = 0;
    var sceneBarrelPos.z = 0;
    sceneBarrelPos.x = this.barrelObj.getAbsPos()._41;
    sceneBarrelPos.y = this.barrelObj.getAbsPos()._42;
    sceneBarrelPos.z = this.barrelObj.getAbsPos()._43;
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
    // getAbsPos@3919
    var sceneP.x = this.burstPoint.x * null.obj.getAbsPos()._11 + this.burstPoint.y * null.obj.getAbsPos()._21 + this.burstPoint.z * null.obj.getAbsPos()._31 + null.obj.getAbsPos()._41;
    var sceneP.y = this.burstPoint.x * null.obj.getAbsPos()._12 + this.burstPoint.y * null.obj.getAbsPos()._22 + this.burstPoint.z * null.obj.getAbsPos()._32 + null.obj.getAbsPos()._42;
    var sceneP.z = this.burstPoint.x * null.obj.getAbsPos()._13 + this.burstPoint.y * null.obj.getAbsPos()._23 + this.burstPoint.z * null.obj.getAbsPos()._33 + null.obj.getAbsPos()._43;
    // setPositions@28470
    this.getLaserFxSet().laser.setPositions(new h3d.VectorImpl@664(sceneBarrelPos.x - $Game._inst.s3d.x, sceneBarrelPos.y - $Game._inst.s3d.y, sceneBarrelPos.z - $Game._inst.s3d.z), new h3d.VectorImpl@664(sceneP.x - $Game._inst.s3d.x, sceneP.y - $Game._inst.s3d.y, sceneP.z - $Game._inst.s3d.z));
    var impactPrefab = this.template.defaultSet.impact;
    if (this.getLaserFxSet().impactFx == null) {
      if (impactPrefab != null) {
        // fromPrefabRes@21634
        new dynobj@10325()["world"] = true;
        new dynobj@10325()["loop"] = true;
        // playFx@10744
        this.getLaserFxSet().impactFx = this.playFx(fromPrefabRes(impactPrefab), new dynobj@10325(), null);
      }
    }
    if (this.getLaserFxSet().impactFx != null) {
      if (this.getLaserFxSet().impactFx.x != sceneP.x - $Game._inst.s3d.x) {
        this.getLaserFxSet().impactFx.changed = true;
      }
      this.getLaserFxSet().impactFx.x = sceneP.x - $Game._inst.s3d.x;
      if (this.getLaserFxSet().impactFx.y != sceneP.y - $Game._inst.s3d.y) {
        this.getLaserFxSet().impactFx.changed = true;
      }
      this.getLaserFxSet().impactFx.y = sceneP.y - $Game._inst.s3d.y;
      if (this.getLaserFxSet().impactFx.z != sceneP.z - $Game._inst.s3d.z) {
        this.getLaserFxSet().impactFx.changed = true;
      }
      this.getLaserFxSet().impactFx.z = sceneP.z - $Game._inst.s3d.z;
    }
  }

  function onStartFiring() {
    // set_visible@28469
    // restart@5999
    this.getLaserFxSet().flashFx.restart();
    var fx = this.getLaserFxSet().laser.laserFx;
    // getObjectByName@3907
    var o = fx.getObjectByName("LaserElec");
    if (o != null) {
      while (o.children(null, null).length > 0) {
        if (o.children(null, null).length <= 0) {
          var m = null;
        }
        m = o.children(null, null).array[0];
        0++;
        while (m.passes.shaders != m.passes.parentShaders) {
          var s = m.passes.shaders.s;
          // check@14
          if (hxsl.$DynamicShader.check(s)) {
            var dynShader = s;
          }
          dynShader = null;
          if (dynShader != null) {
            // setVariable@21659
            // setVariable@21659
          }
        }
      }
    }
  }

  function onStopFiring() {
    // getAllLaserFxSet@28453
    while (this.getAllLaserFxSet().length > 0) {
      if (this.getAllLaserFxSet().length <= 0) {
        var s = null;
      }
      s = this.getAllLaserFxSet().array[0];
      0++;
      if (s.laser != null) {
        // set_visible@28469
      }
      if (s.flashFx != null) {
        if (s.flashFx.visible != false) {
          s.flashFx.changed = true;
        }
        s.flashFx.visible = false;
      }
      if (s.impactFx != null) {
        // stop@6021
        s.impactFx.stop();
      }
      s.impactFx = null;
    }
  }

  function onBurstStart() {
    // set_visible@28469
    if (this.getLaserFxSet().flashFx != null) {
      // restart@5999
      this.getLaserFxSet().flashFx.restart();
    }
  }

  function onBurstEnd() {
    // getAllLaserFxSet@28453
    while (this.getAllLaserFxSet().length > 0) {
      if (this.getAllLaserFxSet().length <= 0) {
        var s = null;
      }
      s = this.getAllLaserFxSet().array[0];
      0++;
      // set_visible@28469
      if (s.impactFx != null) {
        // stop@6021
        s.impactFx.stop();
      }
      s.impactFx = null;
    }
  }

  function remove() {
    // remove@10751
    this.remove();
    // getAllLaserFxSet@28453
    while (this.getAllLaserFxSet().length > 0) {
      if (this.getAllLaserFxSet().length <= 0) {
        var s = null;
      }
      s = this.getAllLaserFxSet().array[0];
      0++;
      if (s.laser != null) {
        // remove@28471
        s.laser.remove();
      }
      s.laser = null;
      if (s.impactFx != null) {
        // stop@6021
        s.impactFx.stop();
      }
      s.impactFx = null;
    }
  }
}

class ent.ux.tool.LaserObject {
  var laserFx: hrt.prefab.fx.FXAnimation;
  var laserPivot: h3d.scene.Object;
  var laserLight: h3d.scene.pbr.CapsuleLight;
  static var LASER_LIGHT_OBJ_NAME: <none>;
  static var LASER_PIVOT_NAME: <none>;

  static function __constructor__(fx: ent.ux.tool.LaserObject, _: hrt.prefab.fx.FXAnimation) {
    this.laserFx = fx;
    // getObjectByName@3907
    // check@14
    if (h3d.scene.pbr.$CapsuleLight.check(this.laserFx.getObjectByName(ent.ux.tool.$LaserObject.LASER_LIGHT_OBJ_NAME))) {
    }
    this.laserLight = null;
    // getObjectByName@3907
    this.laserPivot = this.laserFx.getObjectByName(ent.ux.tool.$LaserObject.LASER_PIVOT_NAME);
    // addChild@3909
    $Game._inst.s3d.addChild(fx);
  }

  function set_visible(_: Bool): Bool {
    if (this.laserLight != null) {
      if (b) {
        this.laserLight.flags = this.laserLight.flags || 2;
      } else {
        this.laserLight.flags = this.laserLight.flags && 2 ^ -1;
      }
    }
    if (this.laserFx != null) {
      if (b) {
        this.laserFx.flags = this.laserFx.flags || 2;
      } else {
        this.laserFx.flags = this.laserFx.flags && 2 ^ -1;
      }
    }
    return b;
  }

  function setPositions(to: h3d.VectorImpl, _: h3d.VectorImpl) {
    var h.x = from.x + to.x * 0.5;
    var h.y = from.y + to.y * 0.5;
    var h.z = from.z + to.z * 0.5;
    if (this.laserFx.x != h.x) {
      if (true) {
        this.laserFx.flags = this.laserFx.flags || 1;
      } else {
        this.laserFx.flags = this.laserFx.flags && 1 ^ -1;
      }
      if (true) {
        if (this.laserFx.flags && 131072 != 0) {
          this.laserFx.flags = this.laserFx.flags || 262144;
        }
      }
    }
    this.laserFx.x = h.x;
    if (this.laserFx.y != h.y) {
      if (true) {
        this.laserFx.flags = this.laserFx.flags || 1;
      } else {
        this.laserFx.flags = this.laserFx.flags && 1 ^ -1;
      }
      if (true) {
        if (this.laserFx.flags && 131072 != 0) {
          this.laserFx.flags = this.laserFx.flags || 262144;
        }
      }
    }
    this.laserFx.y = h.y;
    if (this.laserFx.z != h.z) {
      if (true) {
        this.laserFx.flags = this.laserFx.flags || 1;
      } else {
        this.laserFx.flags = this.laserFx.flags && 1 ^ -1;
      }
      if (true) {
        if (this.laserFx.flags && 131072 != 0) {
          this.laserFx.flags = this.laserFx.flags || 262144;
        }
      }
    }
    this.laserFx.z = h.z;
    // math_sqrt@15808
    var length = math_sqrt(to.x - from.x * to.x - from.x + to.y - from.y * to.y - from.y + to.z - from.z * to.z - from.z);
    if (this.laserPivot.x != -length / 2) {
      if (true) {
        this.laserPivot.flags = this.laserPivot.flags || 1;
      } else {
        this.laserPivot.flags = this.laserPivot.flags && 1 ^ -1;
      }
      if (true) {
        if (this.laserPivot.flags && 131072 != 0) {
          this.laserPivot.flags = this.laserPivot.flags || 262144;
        }
      }
    }
    this.laserPivot.x = -length / 2;
    if (this.laserPivot.scaleX != length) {
      if (true) {
        this.laserPivot.flags = this.laserPivot.flags || 1;
      } else {
        this.laserPivot.flags = this.laserPivot.flags && 1 ^ -1;
      }
      if (true) {
        if (this.laserPivot.flags && 131072 != 0) {
          this.laserPivot.flags = this.laserPivot.flags || 262144;
        }
      }
    }
    this.laserPivot.scaleX = length;
    // set_length@28476
    this.laserFx.cullingRadius = length / 2;
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(new h3d.VectorImpl@664(to.x - from.x, to.y - from.y, to.z - from.z), null);
    // setRotationQuat@3953
    this.laserFx.setRotationQuat(q);
  }

  function remove() {
    if (this.laserFx != null) {
      if (this.laserFx != null) {
        if (this.laserFx.parent != null) {
          // removeChild@3915
          this.laserFx.parent.removeChild(this.laserFx);
        }
      }
    }
  }
}

