// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.SecurityCamera extends ent.Element {
  var frameCounter: Int;
  var scanFx: hrt.prefab.fx.FXAnimation;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.SecurityCamera) {}

  static function __constructor__(kind: ent.SecurityCamera, parent: <none>, _: ent.Building) {
    this.frameCounter = 0;
    // __constructor__@10548
    __constructor__(this, kind, parent);
    // getClass@15771
    if (getClass(this) == ent.$SecurityCamera) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function getCameraObj(): prefab.SecurityCameraObject {
    // check@14
    if (prefab.$SecurityCameraObject.check(this.obj)) {
    }
    return null;
  }

  function initInteractive() {
    // initInteractive@5395
    this.initInteractive();
    if (this.obj == null) {
      return;
    }
    // getCameraObj@27983
    var camObj = this.getCameraObj();
    // addChild@3909
    camObj.scanPivot.addChild(this.interact);
  }

  function set_status(_: other): other {
    // set_status@9694
    var ret = this.set_status(s);
    if (this.obj == null) {
      return ret;
    }
    // updateFromStatus@27987
    this.updateFromStatus();
    return ret;
  }

  function setObject(prefab: h3d.scene.Object, _: hrt.prefab.Object3D) {
    // setObject@9698
    this.setObject(obj, prefab);
    // updateFromStatus@27987
    this.updateFromStatus();
  }

  function updateFromStatus() {
    // getCameraObj@27983
    var camObj = this.getCameraObj();
    if (this.status != [unknown enum variant]) {
    }
    // set_enabled@28142
    if (!camObj.enabled) {
      if (this.scanFx != null) {
        if (this.scanFx != null) {
          if (this.scanFx.parent != null) {
            // removeChild@3915
            this.scanFx.parent.removeChild(this.scanFx);
          }
        }
        this.scanFx = null;
      }
    }
  }

  function update(_: Float) {
    // update@9709
    this.update(dt);
    var enabled = if (this.status != [unknown enum variant]) {
      true;
    } else {
      false;
    };
    if (enabled) {
      // getCameraObj@27983
      var camObj = this.getCameraObj();
      if (camObj != null) {
        if (this.scanFx == null) {
          // loadCache@11798
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game on server")
          }
          // loadPrefab@13681
          // toFx@22563
          this.scanFx = toFx(get_value(st.$State.CURRENT_MODE).0.cache.loadPrefab(get_loader().loadCache("assets/fx/IntelligenceCenter/Office_Camera_Scan.fx", hrt.prefab.$Resource), null, null));
          // addChild@3909
          camObj.scanTip.addChild(this.scanFx);
        }
        // isPlayerInInteractShape@27990
        var detected = this.isPlayerInInteractShape();
        if (detected != camObj.detected) {
          camObj.detected = detected;
          if (detected) {
            // loadCache@11798
            // fromPrefabRes@21634
            new dynobj@10325()["loop"] = false;
            new dynobj@10325()["follow"] = camObj.gunTip;
            // playFx@5432
          }
        }
      }
    }
    this.frameCounter = this.frameCounter + 1;
  }

  function loadFx(_: hrt.prefab.Resource): hrt.prefab.fx.FXAnimation {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // loadPrefab@13681
    // toFx@22563
    return toFx(get_value(st.$State.CURRENT_MODE).0.cache.loadPrefab(p, null, null));
  }

  function isPlayerInInteractShape(): Bool {
    // getCameraObj@27983
    var camObj = this.getCameraObj();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    var targetPos = new h3d.VectorImpl@664(get_value(st.$State.CURRENT_MODE).0.me.persona.x + get_value(st.$State.CURRENT_MODE).0.s3d.x, get_value(st.$State.CURRENT_MODE).0.me.persona.y + get_value(st.$State.CURRENT_MODE).0.s3d.y, get_value(st.$State.CURRENT_MODE).0.me.persona.z + get_value(st.$State.CURRENT_MODE).0.s3d.z);
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = 1;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    var persona = get_value(st.$State.CURRENT_MODE).0.me.persona;
    if (persona.animState != null) {
      if (persona.animState.length == 6) {
        // string_compare@2484
      }
    }
    if (string_compare(persona.animState.bytes, "Crouch", persona.animState.length) != 0) {
      if (persona.animState != null) {
        if (persona.animState.length == 10) {
          // string_compare@2484
        }
      }
    }
    var crouching = if (string_compare(persona.animState.bytes, "CrouchWalk", persona.animState.length) != 0) {
      false;
    } else {
      true;
    };
    if (crouching) {
      // toPhysicalVector@28007
      var personaSize = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(persona.crouchBody.shape.<field2>().min.x, persona.crouchBody.shape.<field2>().min.y, persona.crouchBody.shape.<field2>().min.z), new shiro.physics.math.Vec3Impl@1637(persona.crouchBody.shape.<field2>().max.x, persona.crouchBody.shape.<field2>().max.y, persona.crouchBody.shape.<field2>().max.z));
      personaSize.min.x = personaSize.min.x * toPhysicalVector(persona.crouchBody.scale, null).x;
      personaSize.min.y = personaSize.min.y * toPhysicalVector(persona.crouchBody.scale, null).y;
      personaSize.min.z = personaSize.min.z * toPhysicalVector(persona.crouchBody.scale, null).z;
      personaSize.max.x = personaSize.max.x * toPhysicalVector(persona.crouchBody.scale, null).x;
      personaSize.max.y = personaSize.max.y * toPhysicalVector(persona.crouchBody.scale, null).y;
      personaSize.max.z = personaSize.max.z * toPhysicalVector(persona.crouchBody.scale, null).z;
    } else {
      // toPhysicalVector@28007
      personaSize = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(persona.standBody.shape.<field2>().min.x, persona.standBody.shape.<field2>().min.y, persona.standBody.shape.<field2>().min.z), new shiro.physics.math.Vec3Impl@1637(persona.standBody.shape.<field2>().max.x, persona.standBody.shape.<field2>().max.y, persona.standBody.shape.<field2>().max.z));
      personaSize.min.x = personaSize.min.x * toPhysicalVector(persona.standBody.scale, null).x;
      personaSize.min.y = personaSize.min.y * toPhysicalVector(persona.standBody.scale, null).y;
      personaSize.min.z = personaSize.min.z * toPhysicalVector(persona.standBody.scale, null).z;
      personaSize.max.x = personaSize.max.x * toPhysicalVector(persona.standBody.scale, null).x;
      personaSize.max.y = personaSize.max.y * toPhysicalVector(persona.standBody.scale, null).y;
      personaSize.max.z = personaSize.max.z * toPhysicalVector(persona.standBody.scale, null).z;
    }
    var sweepCount = 3;
    var targetRelY = personaSize.max.z - personaSize.min.z * 0.2 + this.frameCounter % sweepCount / sweepCount - 1 * 0.6000000000000001;
    targetPos = new h3d.VectorImpl@664(targetPos.x + _this.x * targetRelY, targetPos.y + _this.y * targetRelY, targetPos.z + _this.z * targetRelY);
    // getAbsPos@3919
    var pivotMatrix = camObj.scanPivot.getAbsPos();
    _this.x = 0;
    _this.y = 0;
    _this.z = 0;
    _this.x = pivotMatrix._41;
    _this.y = pivotMatrix._42;
    _this.z = pivotMatrix._43;
    _this.x = targetPos.x - _this.x - _this.x * _this.x * targetPos.x - _this.x + _this.y * targetPos.y - _this.y + _this.z * targetPos.z - _this.z;
    _this.y = targetPos.y - _this.y - _this.y * _this.x * targetPos.x - _this.x + _this.y * targetPos.y - _this.y + _this.z * targetPos.z - _this.z;
    _this.z = targetPos.z - _this.z - _this.z * _this.x * targetPos.x - _this.x + _this.y * targetPos.y - _this.y + _this.z * targetPos.z - _this.z;
    var groundDistanceSq = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var inRange = true;
    inRange = false;
    if (!inRange) {
      return false;
    }
    var worldFront.x = pivotMatrix._11;
    var worldFront.y = pivotMatrix._12;
    var worldFront.z = pivotMatrix._13;
    // math_sqrt@15808
    worldFront.x = worldFront.x * 1 / math_sqrt(0);
    worldFront.y = worldFront.y * 1 / math_sqrt(0);
    worldFront.z = worldFront.z * 1 / math_sqrt(0);
    // math_sqrt@15808
    var worldFrontOnGround.x = worldFront.x - _this.x * _this.x * worldFront.x + _this.y * worldFront.y + _this.z * worldFront.z * 1 / math_sqrt(0);
    var worldFrontOnGround.y = worldFront.y - _this.y * _this.x * worldFront.x + _this.y * worldFront.y + _this.z * worldFront.z * 1 / math_sqrt(0);
    var worldFrontOnGround.z = worldFront.z - _this.z * _this.x * worldFront.x + _this.y * worldFront.y + _this.z * worldFront.z * 1 / math_sqrt(0);
    // math_sqrt@15808
    // math_cos@16700
    var inCone = true;
    inCone = false;
    if (!inCone) {
      return false;
    }
    // getScene@3918
    var scene = camObj.getScene();
    var targetPosSys.x = targetPos.x - scene.x;
    var targetPosSys.y = targetPos.y - scene.y;
    var targetPosSys.z = targetPos.z - scene.z;
    var camPosSys.x = _this.x - scene.x;
    var camPosSys.y = _this.y - scene.y;
    var camPosSys.z = _this.z - scene.z;
    // math_sqrt@15808
    var camToTargetDistance = math_sqrt(targetPos.x - _this.x * targetPos.x - _this.x + targetPos.y - _this.y * targetPos.y - _this.y + targetPos.z - _this.z * targetPos.z - _this.z);
    var hitMe = false;
    var targetToCamRaySys = new h3d.col.Ray@1406();
    targetToCamRaySys.px = targetPosSys.x;
    targetToCamRaySys.py = targetPosSys.y;
    targetToCamRaySys.pz = targetPosSys.z;
    targetToCamRaySys.lx = camPosSys.x - targetPosSys.x;
    targetToCamRaySys.ly = camPosSys.y - targetPosSys.y;
    targetToCamRaySys.lz = camPosSys.z - targetPosSys.z;
    // normalize@7425
    targetToCamRaySys.normalize();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // closure : <none>@28170
    if ((fraction: Float, entity: ent.Entity) -> {
      return false;
    } == null) {
    } else {
      // closure : <none>@28171
    }
    // rayIntersectionEx@5347
    var closestHitFraction = rayIntersectionEx(get_value(st.$State.CURRENT_MODE).0.physics, targetToCamRaySys, camToTargetDistance, null, (fraction: Float, entity: ent.Entity) -> {
      return false;
    }.<none>);
    var d = if (closestHitFraction == -1) {
      -1;
    } else {
      camToTargetDistance - closestHitFraction;
    };
    if (d != -1) {
    }
    hitMe = true;
    return hitMe;
  }

  function getCLID(): Int {
    return ent.$SecurityCamera.__clid;
  }

  function unserializeInit() {
    // unserializeInit@9744
    this.unserializeInit();
    this.frameCounter = 0;
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@9745
    this.unserialize(__ctx);
    // doUnserialize@27998
    doUnserialize(__ctx, this);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@9771
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@9772
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@9773
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@9742
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

static function <none>(fraction: Float, entity: ent.Entity): Bool {
  return false;
}

static function <none>(d: Function, e: Float, o: ent.Entity, _: h3d.scene.Object): Bool {
  return d(e, o);
}

