// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.ShipFxManager extends lib.GameAccess {
  var ship: ent.Ship;
  var scanFx: prefab.WorldScan;
  var atmosphericEntryFxs: hl.types.ArrayObj;
  var atmosphericEntrySfx: shiro.audio.SoundObject;
  var atmosphericExitFxs: hl.types.ArrayObj;
  var atmosphericExitSfx: shiro.audio.SoundObject;
  var atmosphericOverSpeedFxs: hl.types.ArrayObj;
  var atmosphericOverSpeedSfx: shiro.audio.SoundObject;
  var camSplashFx: gfx.FxHandler;
  var underwaterFactor: Float;
  var wasUnderwater: Bool;
  var entryHeatLevel: Float;
  var exitHeatLevel: Float;
  var speedLimitCursor: Float;
  var boostProgress: Float;
  var radarTimer: Float;
  var radarDistance: Float;
  var sfxInit: Bool;
  var speedDustObj: h3d.scene.Object;
  var staticDustObj: h3d.scene.Object;
  var groundSpeedFx: gfx.FxHandler;
  var groundStaticFx: gfx.FxHandler;
  var groundStaticSfx: shiro.audio.SoundObject;
  var heatFx: hrt.prefab.fx.FXAnimation;
  var engineSfx: shiro.audio.SoundObject;
  var boostSfx: shiro.audio.SoundObject;
  var initDone: Bool;
  static var updateGroundDustFx__groundDistance_16706: shiro.debug.GenWatchObj;
  static var updateGroundDustFx__heightAlpha_16769: shiro.debug.GenWatchObj;
  static var updateHeatFx__progress_13969: shiro.debug.GenWatchObj;
  static var updateAtmosphereEntry__entryHeatLevel_6569: shiro.debug.GenWatchObj;
  static var updateAtmosphereEntry__hxd_Math_clamp_entryHeatPower_6634: shiro.debug.GenWatchObj;
  static var updateAtmosphereEntry__exitHeatLevel_7685: shiro.debug.GenWatchObj;
  static var updateAtmosphereEntry__exitHeatPower_7748: shiro.debug.GenWatchObj;
  static var updateAtmosphereEntry__distAttenuation_8882: shiro.debug.GenWatchObj;
  static var updateAtmosphereEntry__speedIntensity_8949: shiro.debug.GenWatchObj;
  static var updateAtmosphereEntry__altEntryIntensity_9009: shiro.debug.GenWatchObj;
  static var updateAtmosphereEntry__altExitIntensity_9076: shiro.debug.GenWatchObj;
  static var updateAtmosphereEntry__entryAngleIntensity_9141: shiro.debug.GenWatchObj;
  static var updateAtmosphereEntry__exitAngleIntensity_9212: shiro.debug.GenWatchObj;
  static var ATMOSPHERE_INTENSITY_FX_PARAMETER: <none>;
  static var ATMOSPHERE_CENTERPOWER_FX_PARAMETER: <none>;
  static var GROUND_DUST_INTENSITY_FX_PARAMETER: <none>;

  static function __constructor__(ship: gfx.ShipFxManager, _: ent.Ship) {
    this.initDone = false;
    this.boostProgress = 0;
    this.wasUnderwater = false;
    this.underwaterFactor = 1;
    // alloc_array@333
    // <none>@334
    this.atmosphericOverSpeedFxs = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.atmosphericExitFxs = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.atmosphericEntryFxs = <none>(alloc_array([missing expr], 0));
    this.ship = ship;
  }

  function get_x(): Float {
    return this.ship.x;
  }

  function get_y(): Float {
    return this.ship.y;
  }

  function get_z(): Float {
    return this.ship.z;
  }

  function get_planet(): ent.Planet {
    return this.ship.planet;
  }

  function get_system(): ent.System {
    if (this.ship.cinematicSystem != null) {
      return this.ship.cinematicSystem;
    }
    return this.ship.currentSystem;
  }

  function get_speed(): Float {
    return this.ship.maxSpeed * this.ship.thrust;
  }

  function get_maxSpeed(): Float {
    return this.ship.maxSpeed;
  }

  function get_obj(): h3d.scene.Object {
    return this.ship.obj;
  }

  function update(_: Float) {
    if (this.initDone) {
      // isActive@9374
      if (!this.isActive(true)) {
        // dispose@9380
        this.dispose();
        return;
      }
    } else {
      // init@9375
      if (!this.init()) {
        return;
      }
    }
    // updateRadarFx@9386
    this.updateRadarFx(dt);
    // updateAtmosphereEntry@9382
    this.updateAtmosphereEntry(dt);
    // updateCameraFx@9383
    this.updateCameraFx();
    // updateHeatFx@9387
    this.updateHeatFx();
    // updateGroundDustFx@9388
    this.updateGroundDustFx(dt);
    // updateSfx@9390
    this.updateSfx(dt);
  }

  function isActive(_: other): Bool {
    check = if (check == null) {
      false;
    } else {
      check;
    };
    if (this.initDone) {
    }
    if (check) {
      // isMine@9032
    }
    if (this.ship.isMine()) {
      return true;
    }
    if ($Game._inst.me != null) {
      if ($Game._inst.me.currentShip != null) {
      }
    }
    if (null != null) {
      // rawDistance@5420
    }
    if (null != null) {
    }
    return false;
  }

  function init(): Bool {
    // isActive@9374
    if (!this.isActive(null)) {
      // showShip@9381
      this.showShip(true);
      return false;
    }
    this.ship.obj.flags = this.ship.obj.flags && 4 ^ -1;
    this.ship.obj.flags = this.ship.obj.flags && 128 ^ -1;
    this.initDone = true;
    this.radarTimer = $Const.ResourceRadarFxDuration;
    // initAtmosphereFx@9377
    this.initAtmosphereFx();
    // initGroundDustFx@9378
    this.initGroundDustFx();
    this.sfxInit = true;
    if (this.ship.planet == null) {
    } else {
      // isUnderwater@23398
    }
    this.wasUnderwater = isUnderwater(new h3d.VectorImpl@664(this.ship.x, this.ship.y, this.ship.z), this.ship.planet, null);
    return true;
  }

  function stopSfx() {
    if (this.engineSfx != null) {
      // stop@8227
      this.engineSfx.stop(null);
      this.engineSfx = null;
    }
    if (this.boostSfx != null) {
      // stop@8227
      this.boostSfx.stop(null);
      this.boostSfx = null;
    }
  }

  function initAtmosphereFx() {
    if (this.ship.model.size != null) {
    }
    // loadCache@11798
    // fromPrefabRes@21634
    new dynobj@10325()["offset"] = new h3d.VectorImpl@664(null / 2, 0, 0);
    new dynobj@10325()["loop"] = true;
    // playFx@5432
    var fx = this.ship.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Ambiant/Planet/Atmosphere/AtmosphereEntry.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
    // push@64
    // set@533
    new haxe.ds.StringMap@137().set("Value", 0);
    // playSfx@9034
    this.atmosphericEntrySfx = this.ship.playSfx("Ship_AtmosphericEntry", fx.obj, new haxe.ds.StringMap@137());
    // loadCache@11798
    // fromPrefabRes@21634
    new dynobj@10325()["offset"] = new h3d.VectorImpl@664(null / 2, 0, 0);
    new dynobj@10325()["loop"] = true;
    // playFx@5432
    fx = this.ship.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Ambiant/Planet/Atmosphere/AtmosphereExit.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
    // push@64
    // set@533
    new haxe.ds.StringMap@137().set("Value", 0);
    // playSfx@9034
    this.atmosphericExitSfx = this.ship.playSfx("Ship_AtmosphericExit", fx.obj, new haxe.ds.StringMap@137());
    // loadCache@11798
    // fromPrefabRes@21634
    new dynobj@10325()["offset"] = new h3d.VectorImpl@664(null / 2, 0, 0);
    new dynobj@10325()["loop"] = true;
    // playFx@5432
    fx = this.ship.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Ambiant/Planet/Atmosphere/AtmosphereFast.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
    // push@64
    // set@533
    new haxe.ds.StringMap@137().set("Value", 0);
    // playSfx@9034
    this.atmosphericOverSpeedSfx = this.ship.playSfx("Ship_AtmosphericFast", fx.obj, new haxe.ds.StringMap@137());
  }

  function initGroundDustFx() {
    this.speedDustObj = new h3d.scene.Object@653($Game._inst.s3d);
    this.staticDustObj = new h3d.scene.Object@653($Game._inst.s3d);
    // loadCache@11798
    // fromPrefabRes@21634
    new dynobj@10325()["follow"] = this.speedDustObj;
    new dynobj@10325()["loop"] = true;
    // playFx@5432
    this.groundSpeedFx = this.ship.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Dust/FX_Dust_HoverGound_Speed.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
    // loadCache@11798
    // fromPrefabRes@21634
    new dynobj@10325()["follow"] = this.staticDustObj;
    new dynobj@10325()["loop"] = true;
    // playFx@5432
    this.groundStaticFx = this.ship.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Dust/FX_Dust_HoverGound_Static.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
    // setParameter@6019
    this.groundSpeedFx.setParameter(gfx.$ShipFxManager.GROUND_DUST_INTENSITY_FX_PARAMETER, 0);
    // setParameter@6019
    this.groundStaticFx.setParameter(gfx.$ShipFxManager.GROUND_DUST_INTENSITY_FX_PARAMETER, 0);
    // set@533
    new haxe.ds.StringMap@137().set("Value", 0);
    // playSfx@9034
    this.groundStaticSfx = this.ship.playSfx("Ship_HoverGround", this.staticDustObj, new haxe.ds.StringMap@137());
  }

  function removeGroundDustFx() {
    if (this.groundSpeedFx != null) {
      // remove@6022
      this.groundSpeedFx.remove(null);
    }
    if (this.groundStaticFx != null) {
      // remove@6022
      this.groundStaticFx.remove(null);
    }
    if (this.staticDustObj != null) {
      if (this.staticDustObj != null) {
        if (this.staticDustObj.parent != null) {
          // removeChild@3915
          this.staticDustObj.parent.removeChild(this.staticDustObj);
        }
      }
    }
    if (this.speedDustObj != null) {
      if (this.speedDustObj != null) {
        if (this.speedDustObj.parent != null) {
          // removeChild@3915
          this.speedDustObj.parent.removeChild(this.speedDustObj);
        }
      }
    }
    if (this.groundStaticSfx != null) {
      // stop@8227
      this.groundStaticSfx.stop(null);
    }
  }

  function dispose() {
    if (this.atmosphericEntryFxs != null) {
      while (this.atmosphericEntryFxs.length > 0) {
        reg4--;
        if (this.atmosphericEntryFxs.length <= reg4) {
        }
        // remove@6022
        this.atmosphericEntryFxs.array[reg4].remove(null);
        // remove@74
      }
    }
    if (this.atmosphericExitFxs != null) {
      while (this.atmosphericExitFxs.length > 0) {
        reg4--;
        if (this.atmosphericExitFxs.length <= reg4) {
        }
        // remove@6022
        this.atmosphericExitFxs.array[reg4].remove(null);
        // remove@74
      }
    }
    if (this.atmosphericOverSpeedFxs != null) {
      while (this.atmosphericOverSpeedFxs.length > 0) {
        reg4--;
        if (this.atmosphericOverSpeedFxs.length <= reg4) {
        }
        // remove@6022
        this.atmosphericOverSpeedFxs.array[reg4].remove(null);
        // remove@74
      }
    }
    // removeGroundDustFx@9379
    this.removeGroundDustFx();
    if (this.heatFx != null) {
      if (this.heatFx != null) {
        if (this.heatFx.parent != null) {
          // removeChild@3915
          this.heatFx.parent.removeChild(this.heatFx);
        }
      }
    }
    // stopSfx@9376
    this.stopSfx();
    this.initDone = false;
    // showShip@9381
    this.showShip(false);
  }

  function showShip(_: Bool) {
    if (this.ship.obj != null) {
      if (b) {
        this.ship.obj.flags = this.ship.obj.flags || 4;
      } else {
        this.ship.obj.flags = this.ship.obj.flags && 4 ^ -1;
      }
    }
    if (this.ship.obj != null) {
      if (b) {
        this.ship.obj.flags = this.ship.obj.flags || 128;
      } else {
        this.ship.obj.flags = this.ship.obj.flags && 128 ^ -1;
      }
    }
  }

  function updateAtmosphereEntry(_: Float) {
    if (this.ship.cinematicSystem != null) {
    }
    if (this.ship.currentSystem.planets == null) {
    }
    while (this.ship.currentSystem.planets.array.length > 0) {
      reg16++;
      if (this.ship.currentSystem.planets.array.length <= 0) {
      }
      if (null != null) {
        if (!null(this.ship.currentSystem.planets.array.array[0])) {
          continue;
        }
      }
      // rawDistanceSq@5421
    }
    var planet = this.ship.currentSystem.planets.array.array[0];
    if (planet == null) {
      return;
    }
    // closure : <none>@28944
    var calcAltitudeIntensity = planet.<none>;
    var s = this.ship.maxSpeed * this.ship.thrust;
    var speedIntensity = 0;
    speedIntensity = 1;
    speedIntensity = s - $Const.MinAtmosphereBurnSpeed / this.ship.maxSpeed - $Const.MinAtmosphereBurnSpeed;
    var minAngle = $Const.AtmosphereMinAngle / 90;
    // math_sqrt@15808
    var dotAngle = planet.x - this.ship.x * 1 / math_sqrt(0) * this.ship.rotateX + planet.y - this.ship.y * 1 / math_sqrt(0) * this.ship.rotateY + planet.z - this.ship.z * 1 / math_sqrt(0) * this.ship.rotateZ;
    // rawDistance@5420
    // getSize@7218
    var dist = this.ship.rawDistance(planet) - planet.getSize();
    var altEntryIntensity = calcAltitudeIntensity(dist, $Const.AtmosphereEntryLow, $Const.AtmosphereEntryHigh, $Const.AtmosphereSmooth);
    var entryAngleIntensity = 0;
    entryAngleIntensity = 1;
    entryAngleIntensity = 1 + dotAngle - 1 / 1 - minAngle;
    var entryIntensity = speedIntensity * altEntryIntensity * entryAngleIntensity;
    // math_pow@620
    this.entryHeatLevel = this.entryHeatLevel + 1 - math_pow(1 - $Const.AtmosphereHeatAdjust, dt * hxd.$Timer.wantedFPS) * entryIntensity - this.entryHeatLevel;
    // math_pow@620
    var entryHeatPower = 0;
    entryHeatPower = 1;
    entryHeatPower = 1 - math_pow(this.entryHeatLevel - 1, 4);
    // get_enable@9410
    if (gfx.$ShipFxManager.updateAtmosphereEntry__entryHeatLevel_6569.get_enable()) {
      // set@9406
      gfx.$ShipFxManager.updateAtmosphereEntry__entryHeatLevel_6569.set(this.entryHeatLevel, null);
    }
    // get_enable@9410
    if (gfx.$ShipFxManager.updateAtmosphereEntry__hxd_Math_clamp_entryHeatPower_6634.get_enable()) {
    }
    // set@9406
    gfx.$ShipFxManager.updateAtmosphereEntry__hxd_Math_clamp_entryHeatPower_6634.set(entryHeatPower, null);
    if (this.atmosphericEntryFxs != null) {
      while (this.atmosphericEntryFxs.length > 0) {
        if (this.atmosphericEntryFxs.length <= 0) {
          var fxHandler = null;
        }
        fxHandler = this.atmosphericEntryFxs.array[0];
        0++;
        // setParameter@6019
        fxHandler.setParameter(gfx.$ShipFxManager.ATMOSPHERE_INTENSITY_FX_PARAMETER, this.entryHeatLevel);
        // setParameter@6019
        fxHandler.setParameter(gfx.$ShipFxManager.ATMOSPHERE_CENTERPOWER_FX_PARAMETER, reg68);
        if (fxHandler.alpha != reg68) {
          fxHandler.changed = true;
        }
        fxHandler.alpha = reg68;
      }
    }
    if (this.atmosphericEntrySfx != null) {
      // setParam@8254
      this.atmosphericEntrySfx.setParam("Value", this.entryHeatLevel);
    }
    if (this.ship.lastUser != null) {
    }
    if (null == this.ship) {
    }
    if (null == $Game._inst.me) {
      if (!planet.<field92>()) {
        // constantShake@14188
        $Game._inst.shake.constantShake("AtmosphericEntry", this.entryHeatLevel);
      }
    }
    var altExitIntensity = calcAltitudeIntensity(dist, $Const.AtmosphereExitLow, $Const.AtmosphereExitHigh, $Const.AtmosphereSmooth);
    var exitAngleIntensity = 0;
    exitAngleIntensity = 1;
    exitAngleIntensity = 1 + -dotAngle - 1 / 1 - minAngle;
    var exitIntensity = speedIntensity * altExitIntensity * exitAngleIntensity;
    // math_pow@620
    this.exitHeatLevel = this.exitHeatLevel + 1 - math_pow(1 - $Const.AtmosphereHeatAdjust, dt * hxd.$Timer.wantedFPS) * exitIntensity - this.exitHeatLevel;
    // math_pow@620
    var exitHeatPower = 0;
    exitHeatPower = 1;
    exitHeatPower = 1 - math_pow(this.exitHeatLevel - 1, 4);
    // get_enable@9410
    if (gfx.$ShipFxManager.updateAtmosphereEntry__exitHeatLevel_7685.get_enable()) {
      // set@9406
      gfx.$ShipFxManager.updateAtmosphereEntry__exitHeatLevel_7685.set(this.exitHeatLevel, null);
    }
    // get_enable@9410
    if (gfx.$ShipFxManager.updateAtmosphereEntry__exitHeatPower_7748.get_enable()) {
      // set@9406
      gfx.$ShipFxManager.updateAtmosphereEntry__exitHeatPower_7748.set(exitHeatPower, null);
    }
    if (this.atmosphericExitFxs != null) {
      while (this.atmosphericExitFxs.length > 0) {
        if (this.atmosphericExitFxs.length <= 0) {
          fxHandler = null;
        }
        fxHandler = this.atmosphericExitFxs.array[0];
        0++;
        // setParameter@6019
        fxHandler.setParameter(gfx.$ShipFxManager.ATMOSPHERE_INTENSITY_FX_PARAMETER, this.exitHeatLevel);
        // setParameter@6019
        fxHandler.setParameter(gfx.$ShipFxManager.ATMOSPHERE_CENTERPOWER_FX_PARAMETER, exitHeatPower);
        if (fxHandler.alpha != exitHeatPower) {
          fxHandler.changed = true;
        }
        fxHandler.alpha = exitHeatPower;
      }
    }
    if (this.atmosphericExitSfx != null) {
      // setParam@8254
      this.atmosphericExitSfx.setParam("Value", this.exitHeatLevel);
    }
    var speedMin = $Const.AtmosphereOverSpeedMin;
    var speedMax = $Const.AtmosphereOverSpeedMax;
    var distAttenuation = 1 - dist - $Const.AtmosphereOverSpeedMinAlt / $Const.AtmosphereOverSpeedMaxAlt - $Const.AtmosphereOverSpeedMinAlt;
    speedIntensity = this.ship.maxSpeed * this.ship.thrust - speedMin / speedMax - speedMin * 1 - dotAngle * distAttenuation;
    if (this.atmosphericOverSpeedFxs != null) {
      while (this.atmosphericOverSpeedFxs.length > 0) {
        if (this.atmosphericOverSpeedFxs.length <= 0) {
          var fx = null;
        }
        fx = this.atmosphericOverSpeedFxs.array[0];
        0++;
        if (fx.alpha != speedIntensity) {
          fx.changed = true;
        }
        fx.alpha = speedIntensity;
      }
    }
    if (this.atmosphericOverSpeedSfx != null) {
      // setParam@8254
      this.atmosphericOverSpeedSfx.setParam("Value", speedIntensity);
    }
    if (this.ship.lastUser != null) {
    }
    if (null == this.ship) {
    }
    if (null == $Game._inst.me) {
      if (!planet.<field92>()) {
        // constantShake@14188
        $Game._inst.shake.constantShake("AtmosphericOverSpeed", speedIntensity);
      }
    }
    // get_enable@9410
    if (gfx.$ShipFxManager.updateAtmosphereEntry__distAttenuation_8882.get_enable()) {
      // set@9406
      gfx.$ShipFxManager.updateAtmosphereEntry__distAttenuation_8882.set(distAttenuation, null);
    }
    // get_enable@9410
    if (gfx.$ShipFxManager.updateAtmosphereEntry__speedIntensity_8949.get_enable()) {
      // set@9406
      gfx.$ShipFxManager.updateAtmosphereEntry__speedIntensity_8949.set(reg100, null);
    }
    // get_enable@9410
    if (gfx.$ShipFxManager.updateAtmosphereEntry__altEntryIntensity_9009.get_enable()) {
      // set@9406
      gfx.$ShipFxManager.updateAtmosphereEntry__altEntryIntensity_9009.set(altEntryIntensity, null);
    }
    // get_enable@9410
    if (gfx.$ShipFxManager.updateAtmosphereEntry__altExitIntensity_9076.get_enable()) {
      // set@9406
      gfx.$ShipFxManager.updateAtmosphereEntry__altExitIntensity_9076.set(altExitIntensity, null);
    }
    // get_enable@9410
    if (gfx.$ShipFxManager.updateAtmosphereEntry__entryAngleIntensity_9141.get_enable()) {
      // set@9406
      gfx.$ShipFxManager.updateAtmosphereEntry__entryAngleIntensity_9141.set(entryAngleIntensity, null);
    }
    // get_enable@9410
    if (gfx.$ShipFxManager.updateAtmosphereEntry__exitAngleIntensity_9212.get_enable()) {
      // set@9406
      gfx.$ShipFxManager.updateAtmosphereEntry__exitAngleIntensity_9212.set(exitAngleIntensity, null);
    }
  }

  function updateCameraFx() {
    if (this.ship.planet != null) {
      if (this.ship.planet.planetObj != null) {
        if ($Game._inst.ctrl == $Game._inst.shipCtrl) {
          // underWaterExtinction@7402
          var f = 1 - this.ship.planet.planetObj.underWaterExtinction($Game._inst.shipCtrl.cam.shipCamInfo.position);
          // loadCache@11798
          // fromPrefabRes@21634
          // playFx@5432
          this.camSplashFx = this.ship.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Water/FX_WaterDrops_Camera.fx", hrt.prefab.$Resource)), null, null);
        } else {
          if (this.camSplashFx != null) {
            // remove@6022
            this.camSplashFx.remove(null);
          }
        }
        this.underwaterFactor = f;
      }
    }
  }

  function collectFx(it: ent.PlanetResource, _: st.ItemAmount) {
    var pos.x = pres.x;
    var pos.y = pres.y;
    var pos.z = pres.z;
    var lowG = if (this.ship.planet == null) {
      true;
    } else {
      false;
    };
    var resDir = get_loader();
    var res = if (lowG) {
      // loadCache@11798
      resDir.loadCache("assets/fx/Ambiant/Planet/Mining/MiningCrumble_Small_G0.fx", hrt.prefab.$Resource);
    } else {
      // loadCache@11798
      resDir.loadCache("assets/fx/Ambiant/Planet/Mining/MiningCrumble_Small.fx", hrt.prefab.$Resource);
    };
    // fromPrefabRes@21634
    new dynobj@10325()["world"] = true;
    // playFx@5432
    var crumble = this.ship.playFx(fromPrefabRes(res), new dynobj@10325(), null);
    var crumbleMesh = pres.inf.visuals.crumbleSmall;
    if (crumbleMesh != null) {
      // setEmitterModel@5994
      crumble.setEmitterModel(crumbleMesh, "Rock", true);
    }
    if (crumble.x != pos.x) {
      crumble.changed = true;
    }
    crumble.x = pos.x;
    if (crumble.y != pos.y) {
      crumble.changed = true;
    }
    crumble.y = pos.y;
    if (crumble.z != pos.z) {
      crumble.changed = true;
    }
    crumble.z = pos.z;
    // loadCache@11798
    // fromPrefabRes@21634
    new dynobj@10325()["world"] = true;
    // playFx@5432
    var nugget = this.ship.playFx(fromPrefabRes(resDir.loadCache("assets/fx/Ambiant/Planet/Mining/DefaultNuggets.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
    // getInfo@6670
    var itemMesh = it.it.getInfo().visual.model;
    if (itemMesh != null) {
      // setEmitterModel@5994
      nugget.setEmitterModel(itemMesh, null, null);
    }
    // getInfo@6670
    var grad = it.it.getInfo().visual.gradient;
    if (grad != null) {
      // textureFromCDB@21120
      if (nugget.gradient != textureFromCDB(grad, 64)) {
        nugget.changed = true;
      }
      nugget.gradient = textureFromCDB(grad, 64);
    }
    if (nugget.x != pos.x) {
      nugget.changed = true;
    }
    nugget.x = pos.x;
    if (nugget.y != pos.y) {
      nugget.changed = true;
    }
    nugget.y = pos.y;
    if (nugget.z != pos.z) {
      nugget.changed = true;
    }
    nugget.z = pos.z;
    if (nugget.burstParticleCount != it.count) {
      nugget.changed = true;
    }
    nugget.burstParticleCount = it.count;
    // restart@5999
    nugget.restart();
    if (!lowG) {
    } else {
      // math_sqrt@15808
    }
    var front.x = this.ship.x - pos.x * 1 / math_sqrt(0);
    var front.y = this.ship.y - pos.y * 1 / math_sqrt(0);
    var front.z = this.ship.z - pos.z * 1 / math_sqrt(0);
    // math_sqrt@15808
    var up = new h3d.VectorImpl@664(pos.x - this.ship.planet.x * 1 / math_sqrt(0), pos.y - this.ship.planet.y * 1 / math_sqrt(0), pos.z - this.ship.planet.z * 1 / math_sqrt(0));
    var cross = new h3d.VectorImpl@664(up.z * front.x - up.x * front.z * up.z - up.x * front.y - up.y * front.x * up.y, up.x * front.y - up.y * front.x * up.x - up.y * front.z - up.z * front.y * up.z, up.y * front.z - up.z * front.y * up.y - up.z * front.x - up.x * front.z * up.x);
    // setDirection@6018
    crumble.setDirection(cross, up);
    // setDirection@6018
    nugget.setDirection(cross, up);
    // math_sqrt@15808
    var dir = new h3d.VectorImpl@664(this.ship.x - pos.x * 1 / math_sqrt(0), this.ship.y - pos.y * 1 / math_sqrt(0), this.ship.z - pos.z * 1 / math_sqrt(0));
    // setDirection@6018
    crumble.setDirection(dir, null);
    // setDirection@6018
    nugget.setDirection(dir, null);
    // closure capture
    <construct0>().0 = nugget;
    // closure capture
    <construct0>().1 = this;
    // closure capture
    <construct0>().2 = pos.x;
    // closure capture
    <construct0>().3 = pos.y;
    // closure capture
    <construct0>().4 = pos.z;
    // closure : <none>@28945
    nugget.postParticleUpdate = (p: other, dt: other, _: Float) -> {
      // math_sqrt@15808
      var speed = math_sqrt(p.1.ship.x - p.2 * p.1.ship.x - p.2 + p.1.ship.y - p.3 * p.1.ship.y - p.3 + p.1.ship.z - p.4 * p.1.ship.z - p.4) / $Const.OreMiningAspirationTime;
      // getInvPos@3902
      var inv = p.0.obj.getInvPos();
      var _this.x = p.1.ship.x + $Game._inst.s3d.x;
      var _this.y = p.1.ship.y + $Game._inst.s3d.y;
      var _this.z = p.1.ship.z + $Game._inst.s3d.z;
      _this.x = _this.x * inv._11 + _this.y * inv._21 + _this.z * inv._31 + inv._41;
      _this.y = _this.x * inv._12 + _this.y * inv._22 + _this.z * inv._32 + inv._42;
      _this.z = _this.x * inv._13 + _this.y * inv._23 + _this.z * inv._33 + inv._43;
      _this.x = _this.x;
      _this.y = _this.y;
      _this.z = _this.z;
      _this.x = _this.x - dt.x;
      _this.y = _this.y - dt.y;
      _this.z = _this.z - dt.z;
      // math_sqrt@15808
      _this.x = _this.x * 1 / math_sqrt(0);
      _this.y = _this.y * 1 / math_sqrt(0);
      _this.z = _this.z * 1 / math_sqrt(0);
      dt.x = dt.x + _this.x * reg2 * speed;
      dt.y = dt.y + _this.y * reg2 * speed;
      dt.z = dt.z + _this.z * reg2 * speed;
      _this.x = _this.x - dt.x;
      _this.y = _this.y - dt.y;
      _this.z = _this.z - dt.z;
      // math_sqrt@15808
      _this.x = _this.x * 1 / math_sqrt(0);
      _this.y = _this.y * 1 / math_sqrt(0);
      _this.z = _this.z * 1 / math_sqrt(0);
      var dot = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
      dt.life = dt.lifeTime + 1;
    };
    if (nugget.fx != null) {
      if (nugget.fx.emitters != null) {
        while (nugget.fx.emitters.length > 0) {
          if (nugget.fx.emitters.length <= 0) {
          }
          0++;
          nugget.fx.emitters.array[0].postParticleUpdate = nugget.postParticleUpdate;
        }
      }
    }
  }

  function radarFx(_: other) {
    this.radarTimer = 0;
    if (distance != null) {
      this.radarDistance = distance;
      // check@14
      var renderer = if (gfx.$Renderer.check($Game._inst.s3d.renderer)) {
        $Game._inst.s3d.renderer;
      } else {
        null;
      };
      if (this.scanFx == null) {
        // make@9394
        this.scanFx = new prefab.WorldScan@1202(null, null).make(null);
        // push@64
      }
    }
  }

  function updateRadarFx(_: Float) {
    this.radarTimer = this.radarTimer + dt;
    if (this.ship.obj != null) {
    }
    if (this.scanFx == null) {
      return;
    }
    // getScene@3918
    var scene = this.ship.obj.getScene();
    // check@14
    var renderer = if (gfx.$Renderer.check($Game._inst.s3d.renderer)) {
      $Game._inst.s3d.renderer;
    } else {
      null;
    };
    // remove@74
    this.scanFx = null;
    // getShader@9392
    var shader = this.scanFx.getShader();
    shader.range__ = this.radarTimer / $Const.ResourceRadarFxDuration * this.radarDistance;
    shader.borderRange__ = 10;
    shader.minOpacity__ = 0;
    shader.maxOpacity__ = 0.5;
    shader.diskColor__.x = 0;
    shader.diskColor__.y = 0.6431372549019608;
    shader.diskColor__.z = 0.9411764705882353;
    shader.borderColor__.x = 1;
    shader.borderColor__.y = 1;
    shader.borderColor__.z = 1;
    shader.sourcePos__.x = this.ship.x + scene.x;
    shader.sourcePos__.y = this.ship.y + scene.y;
    shader.sourcePos__.z = this.ship.z + scene.z;
    var min = $Const.ResourceRadarFxDuration - $Const.ResourceRadarFxFadeDuration;
    shader.alpha__ = 1 - this.radarTimer - min / $Const.ResourceRadarFxDuration - min;
  }

  function updateHeatFx() {
    // isMine@9032
    if (!this.ship.isMine()) {
      if (this.heatFx != null) {
        if (this.heatFx != null) {
          if (this.heatFx.parent != null) {
            // removeChild@3915
            this.heatFx.parent.removeChild(this.heatFx);
          }
        }
        this.heatFx = null;
      }
      return;
    }
    // getOverheatProgress@10636
    var overHeat = this.ship.systems.getOverheatProgress();
    // getFreezeProgress@10637
    var overFreeze = this.ship.systems.getFreezeProgress();
    var isHeat = true;
    isHeat = false;
    var heatProgress = overFreeze;
    heatProgress = overHeat;
    var progress = 0;
    progress = if (isHeat) {
      0;
    } else {
      progress = 1;
      heatProgress - $Const.HeatFxTrigger / 1 - $Const.HeatFxTrigger;
    };
    progress = 0;
    progress = 1;
    progress = heatProgress - $Const.FrostFxTrigger / 1 - $Const.FrostFxTrigger;
    // get_enable@9410
    if (gfx.$ShipFxManager.updateHeatFx__progress_13969.get_enable()) {
      // set@9406
      gfx.$ShipFxManager.updateHeatFx__progress_13969.set(progress, null);
    }
    if (progress > 0) {
      if (this.ship == $Game._inst.me.currentShip) {
      }
    }
    if (this.ship.status != [unknown enum variant]) {
      if (this.heatFx != null) {
        if (this.heatFx != null) {
          if (this.heatFx.parent != null) {
            // removeChild@3915
            this.heatFx.parent.removeChild(this.heatFx);
          }
        }
        this.heatFx = null;
        return;
      }
    }
    if (this.ship == $Game._inst.me.currentShip) {
      if (this.heatFx == null) {
        var obj = if (isHeat) {
          // loadCache@11798
          // fromObject3D@14418
          // findFirstLocal3d@4781
          get_loader().loadCache("assets/fx/Feedback/Screen/Feedback_Screen_Flame.fx", hrt.prefab.$Resource).reloadedVersion().<field23>(fromObject3D($Game._inst.s3d)).findFirstLocal3d(null);
        } else {
          // loadCache@11798
          // fromObject3D@14418
          // findFirstLocal3d@4781
          get_loader().loadCache("assets/fx/Feedback/Screen/Feedback_Screen_Frost.fx", hrt.prefab.$Resource).reloadedVersion().<field23>(fromObject3D($Game._inst.s3d)).findFirstLocal3d(null);
        };
        // check@14
        if (hrt.prefab.fx.$FXAnimation.check(obj)) {
        }
        this.heatFx = null;
        // set_autoCull@6386
      }
    }
    if (this.heatFx != null) {
      if (isHeat) {
      }
      // setParameter@6381
      this.heatFx.setParameter("Opacity", progress * $Const.HeatFxMultiplier);
    } else {
      // setParameter@6381
      this.heatFx.setParameter("Opacity", 0 * $Const.FrostFxMultiplier);
    }
  }

  function updateGroundDustFx(_: Float) {
    var staticAlpha = 0;
    var speedAlpha = 0;
    var heightAlpha = 0;
    if (this.ship.lastUser != null) {
    }
    if (null == this.ship) {
    }
    if (null != null) {
    }
    var shipOnAlpha = if (this.ship.hull > 0) {
      1;
    } else {
      0;
    };
    if (this.ship.planet != null) {
      if (!this.ship.planet.<field92>()) {
        if (this.ship.planet.planetObj != null) {
          var shipPos = new h3d.VectorImpl@664(this.ship.x, this.ship.y, this.ship.z);
          // getGroundDistance@28974
          var groundDistance = getGroundDistance(shipPos, this.ship.planet);
        }
        heightAlpha = groundDistance - $Const.ShipMaxHeightDustFX / $Const.ShipMinHeightDustFX - $Const.ShipMaxHeightDustFX;
      }
      staticAlpha = 1;
    }
    speedAlpha = 0;
    // getSnappedTerrainPositionFromPos@22218
    var snappedPos = getSnappedTerrainPositionFromPos(shipPos, this.ship.planet, $Const.ShipDustFXGroundOffset);
    if (this.staticDustObj.x != snappedPos.x) {
      if (true) {
        this.staticDustObj.flags = this.staticDustObj.flags || 1;
      } else {
        this.staticDustObj.flags = this.staticDustObj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.staticDustObj.flags && 131072 != 0) {
          this.staticDustObj.flags = this.staticDustObj.flags || 262144;
        }
      }
    }
    this.staticDustObj.x = snappedPos.x;
    if (this.staticDustObj.y != snappedPos.y) {
      if (true) {
        this.staticDustObj.flags = this.staticDustObj.flags || 1;
      } else {
        this.staticDustObj.flags = this.staticDustObj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.staticDustObj.flags && 131072 != 0) {
          this.staticDustObj.flags = this.staticDustObj.flags || 262144;
        }
      }
    }
    this.staticDustObj.y = snappedPos.y;
    if (this.staticDustObj.z != snappedPos.z) {
      if (true) {
        this.staticDustObj.flags = this.staticDustObj.flags || 1;
      } else {
        this.staticDustObj.flags = this.staticDustObj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.staticDustObj.flags && 131072 != 0) {
          this.staticDustObj.flags = this.staticDustObj.flags || 262144;
        }
      }
    }
    this.staticDustObj.z = snappedPos.z;
    // getNormal@23509
    var staticSoilNormal = getNormal(snappedPos, this.ship.planet);
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(staticSoilNormal, null);
    // setRotationQuat@3953
    this.staticDustObj.setRotationQuat(q);
    var shipRotation = new h3d.Quat@656(null, null, null, null);
    shipRotation = new h3d.Quat@656(new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ), new h3d.VectorImpl@664(this.ship.rotateUpX, this.ship.rotateUpY, this.ship.rotateUpZ));
    if (this.ship.model.size != null) {
    }
    var rotatedBackPos.x = -null / 2;
    var rotatedBackPos.y = 0;
    var rotatedBackPos.z = 0;
    // toMatrix@4363
    rotatedBackPos.x = rotatedBackPos.x * shipRotation.toMatrix(null)._11 + rotatedBackPos.y * shipRotation.toMatrix(null)._21 + rotatedBackPos.z * shipRotation.toMatrix(null)._31 + shipRotation.toMatrix(null)._41;
    rotatedBackPos.y = rotatedBackPos.x * shipRotation.toMatrix(null)._12 + rotatedBackPos.y * shipRotation.toMatrix(null)._22 + rotatedBackPos.z * shipRotation.toMatrix(null)._32 + shipRotation.toMatrix(null)._42;
    rotatedBackPos.z = rotatedBackPos.x * shipRotation.toMatrix(null)._13 + rotatedBackPos.y * shipRotation.toMatrix(null)._23 + rotatedBackPos.z * shipRotation.toMatrix(null)._33 + shipRotation.toMatrix(null)._43;
    var backPos = new h3d.VectorImpl@664(shipPos.x + rotatedBackPos.x, shipPos.y + rotatedBackPos.y, shipPos.z + rotatedBackPos.z);
    // getSnappedTerrainPositionFromPos@22218
    var backSnappedPos = getSnappedTerrainPositionFromPos(backPos, this.ship.planet, $Const.ShipDustFXGroundOffset);
    if (this.speedDustObj.x != backSnappedPos.x) {
      if (true) {
        this.speedDustObj.flags = this.speedDustObj.flags || 1;
      } else {
        this.speedDustObj.flags = this.speedDustObj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.speedDustObj.flags && 131072 != 0) {
          this.speedDustObj.flags = this.speedDustObj.flags || 262144;
        }
      }
    }
    this.speedDustObj.x = backSnappedPos.x;
    if (this.speedDustObj.y != backSnappedPos.y) {
      if (true) {
        this.speedDustObj.flags = this.speedDustObj.flags || 1;
      } else {
        this.speedDustObj.flags = this.speedDustObj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.speedDustObj.flags && 131072 != 0) {
          this.speedDustObj.flags = this.speedDustObj.flags || 262144;
        }
      }
    }
    this.speedDustObj.y = backSnappedPos.y;
    if (this.speedDustObj.z != backSnappedPos.z) {
      if (true) {
        this.speedDustObj.flags = this.speedDustObj.flags || 1;
      } else {
        this.speedDustObj.flags = this.speedDustObj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.speedDustObj.flags && 131072 != 0) {
          this.speedDustObj.flags = this.speedDustObj.flags || 262144;
        }
      }
    }
    this.speedDustObj.z = backSnappedPos.z;
    if (this.ship.tiltX == 0) {
    }
    if (this.ship.tiltY != 0) {
      // multiply@4352
      new h3d.Quat@656(new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ), new h3d.VectorImpl@664(this.ship.rotateUpX, this.ship.rotateUpY, this.ship.rotateUpZ)).multiply(new h3d.Quat@656(new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ), new h3d.VectorImpl@664(this.ship.rotateUpX, this.ship.rotateUpY, this.ship.rotateUpZ)), new h3d.Quat@656(this.ship.tiltX, this.ship.tiltY, 0));
    }
    // setRotationQuat@3953
    this.speedDustObj.setRotationQuat(new h3d.Quat@656(new h3d.VectorImpl@664(this.ship.rotateX, this.ship.rotateY, this.ship.rotateZ), new h3d.VectorImpl@664(this.ship.rotateUpX, this.ship.rotateUpY, this.ship.rotateUpZ)));
    // getNormal@23509
    var speedSoilNormal = getNormal(backSnappedPos, this.ship.planet);
    q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(speedSoilNormal, null);
    // setRotationQuat@3953
    this.speedDustObj.setRotationQuat(q);
    // isEnabled@22117
    if (isEnabled(6)) {
      // For@22501
      // drawST@25849
      drawST(this.ship, Sphere(backSnappedPos, 3, null), For(6));
    }
    // get_enable@9410
    if (gfx.$ShipFxManager.updateGroundDustFx__groundDistance_16706.get_enable()) {
      // set@9406
      gfx.$ShipFxManager.updateGroundDustFx__groundDistance_16706.set(groundDistance, null);
    }
    // get_enable@9410
    if (gfx.$ShipFxManager.updateGroundDustFx__heightAlpha_16769.get_enable()) {
      // set@9406
      gfx.$ShipFxManager.updateGroundDustFx__heightAlpha_16769.set(heightAlpha, null);
    }
    // setParameter@6019
    this.groundSpeedFx.setParameter(gfx.$ShipFxManager.GROUND_DUST_INTENSITY_FX_PARAMETER, heightAlpha * speedAlpha * shipOnAlpha);
    // setParameter@6019
    this.groundStaticFx.setParameter(gfx.$ShipFxManager.GROUND_DUST_INTENSITY_FX_PARAMETER, heightAlpha * staticAlpha * shipOnAlpha);
    // setParam@8254
    this.groundStaticSfx.setParam("Value", heightAlpha * staticAlpha * shipOnAlpha);
    // setDustColor@9389
    this.setDustColor();
  }

  function setDustColor() {
    if (this.ship.planet != null) {
    }
    if (this.ship.planet.<field92>()) {
      return;
    }
    var shipPos = new h3d.VectorImpl@664(this.ship.x, this.ship.y, this.ship.z);
    // getGroundColorAt@7248
    var color = this.ship.planet.getGroundColorAt(shipPos);
    if (this.groundStaticFx.fx != null) {
      while (this.groundStaticFx.fx.emitters.length > 0) {
        if (this.groundStaticFx.fx.emitters.length <= 0) {
          var e = null;
        }
        e = this.groundStaticFx.fx.emitters.array[0];
        0++;
        e.randomColor1 = new h3d.VectorImpl@664(color >> 16 && 255 * 0.00392156862745098, color >> 8 && 255 * 0.00392156862745098, color && 255 * 0.00392156862745098);
        e.randomColor2 = new h3d.VectorImpl@664(color >> 16 && 255 * 0.00392156862745098 * 0.5, color >> 8 && 255 * 0.00392156862745098 * 0.5, color && 255 * 0.00392156862745098 * 0.5);
      }
    }
    if (this.groundSpeedFx.fx != null) {
      while (this.groundSpeedFx.fx.emitters.length > 0) {
        if (this.groundSpeedFx.fx.emitters.length <= 0) {
          e = null;
        }
        e = this.groundSpeedFx.fx.emitters.array[0];
        0++;
        e.randomColor1 = new h3d.VectorImpl@664(color >> 16 && 255 * 0.00392156862745098, color >> 8 && 255 * 0.00392156862745098, color && 255 * 0.00392156862745098);
        e.randomColor2 = new h3d.VectorImpl@664(color >> 16 && 255 * 0.00392156862745098 * 0.5, color >> 8 && 255 * 0.00392156862745098 * 0.5, color && 255 * 0.00392156862745098 * 0.5);
      }
    }
  }

  function updateSfx(_: Float) {
    if (this.sfxInit) {
      this.sfxInit = false;
      dt = 0;
    }
    if (this.ship.lastUser != null) {
    }
    var isInside = if (null == this.ship) {
      true;
    } else {
      false;
    };
    if (this.ship == $Game._inst.me.lastShip) {
      // hasLockedSequence@4967
      if ($Game._inst.hasLockedSequence()) {
        if (!isInside) {
          if (this.engineSfx != null) {
            // setParam@8254
            this.engineSfx.setParam("IsInside", false);
            // release@8228
            this.engineSfx.release();
            this.engineSfx = null;
          }
        } else {
          if (this.engineSfx == null) {
            // playSfx@9034
            this.engineSfx = this.ship.playSfx("Ship_Engine", null, null);
          }
          // set@533
          new haxe.ds.StringMap@137().set("IsInside", true);
          // set@533
          new haxe.ds.StringMap@137().set("Value", this.ship.thrust);
          // set@533
          new haxe.ds.StringMap@137().set("Strafe", 0);
          // set@533
          new haxe.ds.StringMap@137().set("Heat", 0);
          // set@533
          new haxe.ds.StringMap@137().set("CurrentBoost", 0);
          // set@533
          new haxe.ds.StringMap@137().set("GearSpeed", 0);
          // setParams@8257
          this.engineSfx.setParams(new haxe.ds.StringMap@137());
        }
        return;
      }
    }
    if (this.engineSfx == null) {
      if (!isInside) {
        return;
      }
      // set@533
      new haxe.ds.StringMap@137().set("IsInside", true);
      // playSfx@9034
      this.engineSfx = this.ship.playSfx("Ship_Engine", null, new haxe.ds.StringMap@137());
    }
    // math_sqrt@15808
    var strafe = math_sqrt(this.ship.strafeX * this.ship.strafeX + this.ship.strafeY * this.ship.strafeY + this.ship.strafeZ * this.ship.strafeZ);
    if (this.ship.systems != null) {
    }
    var temp = if (null != null) {
      null;
    } else {
      0;
    };
    temp = temp / $Const.CriticalHeatTemperature;
    temp = temp / $Const.CriticalColdTemperature;
    var diffBoost = $Const.ShipBoostGaugeAdjust * -1 * 1 + this.boostProgress * 3;
    this.boostProgress = this.boostProgress + diffBoost;
    var gear = this.ship.speedGear;
    gear = if (this.ship.braking) {
      -2;
    } else {
      gear = 0;
      if (this.ship.speedGear == 0) {
      }
      1;
    };
    // set@533
    new haxe.ds.StringMap@137().set("Value", this.ship.thrust + strafe);
    // set@533
    new haxe.ds.StringMap@137().set("Strafe", strafe);
    // set@533
    new haxe.ds.StringMap@137().set("Heat", temp);
    // set@533
    new haxe.ds.StringMap@137().set("CurrentBoost", this.boostProgress);
    // set@533
    new haxe.ds.StringMap@137().set("GearSpeed", gear);
    // setParams@8257
    this.engineSfx.setParams(new haxe.ds.StringMap@137());
    if (this.boostSfx == null) {
      // playSfx@9034
      this.boostSfx = this.ship.playSfx("Ship_Boost", null, null);
    }
    // set@533
    new haxe.ds.StringMap@137().set("Value", this.boostProgress);
    // set@533
    new haxe.ds.StringMap@137().set("Hold", false);
    // setParams@8257
    this.boostSfx.setParams(new haxe.ds.StringMap@137());
    if (this.boostSfx != null) {
      // set@533
      new haxe.ds.StringMap@137().set("Value", 0);
      // set@533
      new haxe.ds.StringMap@137().set("Hold", false);
      // set@533
      new haxe.ds.StringMap@137().set("Done", true);
      // setParams@8257
      this.boostSfx.setParams(new haxe.ds.StringMap@137());
      // release@8228
      this.boostSfx.release();
      this.boostSfx = null;
    }
    var isUnderwater = if (this.ship.planet == null) {
      false;
    } else {
      // isUnderwater@23398
      isUnderwater(new h3d.VectorImpl@664(this.ship.x, this.ship.y, this.ship.z), this.ship.planet, null);
    };
    if (isUnderwater) {
      if (!this.wasUnderwater) {
      }
      // set@533
      new haxe.ds.StringMap@137().set("Value", this.ship.thrust + strafe);
      // playSfx@9034
    } else {
      if (this.wasUnderwater) {
        if (!isUnderwater) {
        }
        // set@533
        new haxe.ds.StringMap@137().set("Value", this.ship.thrust + strafe);
        // playSfx@9034
      }
    }
    this.wasUnderwater = isUnderwater;
    if (!isInside) {
      // setParam@8254
      this.engineSfx.setParam("IsInside", false);
      // release@8228
      this.engineSfx.release();
      this.engineSfx = null;
    }
  }
}

class gfx.$ShipFxManager extends hl.Class {
  var updateGroundDustFx__groundDistance_16706: shiro.debug.GenWatchObj;
  var updateGroundDustFx__heightAlpha_16769: shiro.debug.GenWatchObj;
  var updateHeatFx__progress_13969: shiro.debug.GenWatchObj;
  var updateAtmosphereEntry__entryHeatLevel_6569: shiro.debug.GenWatchObj;
  var updateAtmosphereEntry__hxd_Math_clamp_entryHeatPower_6634: shiro.debug.GenWatchObj;
  var updateAtmosphereEntry__exitHeatLevel_7685: shiro.debug.GenWatchObj;
  var updateAtmosphereEntry__exitHeatPower_7748: shiro.debug.GenWatchObj;
  var updateAtmosphereEntry__distAttenuation_8882: shiro.debug.GenWatchObj;
  var updateAtmosphereEntry__speedIntensity_8949: shiro.debug.GenWatchObj;
  var updateAtmosphereEntry__altEntryIntensity_9009: shiro.debug.GenWatchObj;
  var updateAtmosphereEntry__altExitIntensity_9076: shiro.debug.GenWatchObj;
  var updateAtmosphereEntry__entryAngleIntensity_9141: shiro.debug.GenWatchObj;
  var updateAtmosphereEntry__exitAngleIntensity_9212: shiro.debug.GenWatchObj;
  var ATMOSPHERE_INTENSITY_FX_PARAMETER: <none>;
  var ATMOSPHERE_CENTERPOWER_FX_PARAMETER: <none>;
  var GROUND_DUST_INTENSITY_FX_PARAMETER: <none>;

  dynamic function __constructor__(_: ent.Ship) {
    this.initDone = false;
    this.boostProgress = 0;
    this.wasUnderwater = false;
    this.underwaterFactor = 1;
    // alloc_array@333
    // <none>@334
    this.atmosphericOverSpeedFxs = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.atmosphericExitFxs = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.atmosphericEntryFxs = <none>(alloc_array([missing expr], 0));
    this.ship = ship;
  }
}

static function <none>(d: ent.Planet, minAlt: Float, maxAlt: Float, altSmooth: Float, _: Float): Float {
  if (reg4 == 0) {
  }
  var intensity = 1;
  intensity = 1 - minAlt - maxAlt / altSmooth - maxAlt / reg4;
  if (maxAlt <= minAlt) {
  }
  if (d.<field92>()) {
    intensity = 0;
  }
  return intensity;
}

static function <none>(p: other, dt: other, _: Float) {
  // math_sqrt@15808
  var speed = math_sqrt(p.1.ship.x - p.2 * p.1.ship.x - p.2 + p.1.ship.y - p.3 * p.1.ship.y - p.3 + p.1.ship.z - p.4 * p.1.ship.z - p.4) / $Const.OreMiningAspirationTime;
  // getInvPos@3902
  var inv = p.0.obj.getInvPos();
  var _this.x = p.1.ship.x + $Game._inst.s3d.x;
  var _this.y = p.1.ship.y + $Game._inst.s3d.y;
  var _this.z = p.1.ship.z + $Game._inst.s3d.z;
  _this.x = _this.x * inv._11 + _this.y * inv._21 + _this.z * inv._31 + inv._41;
  _this.y = _this.x * inv._12 + _this.y * inv._22 + _this.z * inv._32 + inv._42;
  _this.z = _this.x * inv._13 + _this.y * inv._23 + _this.z * inv._33 + inv._43;
  _this.x = _this.x;
  _this.y = _this.y;
  _this.z = _this.z;
  _this.x = _this.x - dt.x;
  _this.y = _this.y - dt.y;
  _this.z = _this.z - dt.z;
  // math_sqrt@15808
  _this.x = _this.x * 1 / math_sqrt(0);
  _this.y = _this.y * 1 / math_sqrt(0);
  _this.z = _this.z * 1 / math_sqrt(0);
  dt.x = dt.x + _this.x * reg2 * speed;
  dt.y = dt.y + _this.y * reg2 * speed;
  dt.z = dt.z + _this.z * reg2 * speed;
  _this.x = _this.x - dt.x;
  _this.y = _this.y - dt.y;
  _this.z = _this.z - dt.z;
  // math_sqrt@15808
  _this.x = _this.x * 1 / math_sqrt(0);
  _this.y = _this.y * 1 / math_sqrt(0);
  _this.z = _this.z * 1 / math_sqrt(0);
  var dot = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
  dt.life = dt.lifeTime + 1;
}

