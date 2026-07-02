// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.ship.LightsController extends ent.ux.ship.ShipUx {
  var lightParts: hl.types.ArrayObj;
  var lights: hl.types.ArrayObj;
  var spot: h3d.scene.pbr.SpotLight;
  var spotObj: h3d.scene.Object;
  var enabled: Bool;
  var wantedPower: Float;
  var currentPower: Float;

  static function __constructor__(ship: ent.ux.ship.LightsController, lights: ent.Ship, _: hl.types.ArrayObj) {
    this.enabled = false;
    // copy@78
    this.lightParts = lights.copy();
    // __constructor__@9249
    __constructor__(this, ship);
  }

  function init() {
    // alloc_array@333
    // <none>@334
    this.lights = <none>(alloc_array([missing expr], 0));
    while (this.lightParts.length > 0) {
      if (this.lightParts.length <= 0) {
        var part = null;
      }
      part = this.lightParts.array[0];
      0++;
      // closure : <none>@28521
      // findAll@3898
      var lightObjects = part.obj.findAll((f: h3d.scene.Object) -> {
        // isOfType@387
        if (isOfType(f, h3d.scene.pbr.$Light)) {
          // check@14
          if (h3d.scene.pbr.$Light.check(f)) {
          }
          return null;
        }
        return null;
      }, null);
      while (lightObjects.length > 0) {
        if (lightObjects.length <= 0) {
        }
        0++;
        // push@64
      }
    }
    if (this.lightParts.length != 0) {
      if (this.spotObj == null) {
        // loadCache@11798
        // loadPrefab@13681
        this.spotObj = $Game._inst.cache.loadPrefab(get_loader().loadCache("prefabs/ships/parts/Decoratives_Parts/Spot_Light_Setup.prefab", hrt.prefab.$Resource), null, this.ship.obj);
        // closure : <none>@28522
        // find@3897
        this.spot = this.spotObj.find((f: h3d.scene.Object) -> {
          // isOfType@387
          if (isOfType(f, h3d.scene.pbr.$SpotLight)) {
            // check@14
            if (h3d.scene.pbr.$SpotLight.check(f)) {
            }
            return null;
          }
          return null;
        });
      } else {
        // addChild@3909
        this.ship.obj.addChild(this.spotObj);
      }
      // getBounds@8900
      var b = this.ship.getBounds(null);
      var pos.x = b.xMax;
      var pos.y = b.yMax + b.yMin * 0.5;
      var pos.z = b.zMax + b.zMin * 0.5;
      if (this.spot.x != pos.x) {
        if (true) {
          this.spot.flags = this.spot.flags || 1;
        } else {
          this.spot.flags = this.spot.flags && 1 ^ -1;
        }
        if (true) {
          if (this.spot.flags && 131072 != 0) {
            this.spot.flags = this.spot.flags || 262144;
          }
        }
      }
      this.spot.x = pos.x;
      if (this.spot.y != pos.y) {
        if (true) {
          this.spot.flags = this.spot.flags || 1;
        } else {
          this.spot.flags = this.spot.flags && 1 ^ -1;
        }
        if (true) {
          if (this.spot.flags && 131072 != 0) {
            this.spot.flags = this.spot.flags || 262144;
          }
        }
      }
      this.spot.y = pos.y;
      if (this.spot.z != pos.z) {
        if (true) {
          this.spot.flags = this.spot.flags || 1;
        } else {
          this.spot.flags = this.spot.flags && 1 ^ -1;
        }
        if (true) {
          if (this.spot.flags && 131072 != 0) {
            this.spot.flags = this.spot.flags || 262144;
          }
        }
      }
      this.spot.z = pos.z;
      this.spot.name = "ShipSpotLight";
      // getAttribute@8863
      // set_range@9262
      // getAttribute@8863
      // set_angle@9263
      // push@64
    }
    while (this.lights.length > 0) {
      if (this.lights.length <= 0) {
        var l = null;
      }
      l = this.lights.array[0];
      0++;
      l.power = 0;
    }
    // setEnabled@9252
    this.setEnabled(false);
  }

  function update(_: Float) {
    // update@9248
    this.update(dt);
    if (this.ship != null) {
    }
    if (this.ship.planet != null) {
      if (this.ship.lastUser != null) {
      }
      if (null == this.ship) {
      }
      if (null != null) {
      }
    }
    // setEnabled@9252
    this.setEnabled(false);
    if (this.enabled) {
      // isMine@9032
      if (this.ship.isMine()) {
        if (this.ship.systems.isSpotLightEnabled) {
          // getLightsPower@9253
        }
        this.wantedPower = 0;
      } else {
        var shadow = this.ship.planet.<field94>(new h3d.VectorImpl@664(this.ship.x, this.ship.y, this.ship.z));
        // getLightsPower@9253
        this.wantedPower = 0;
      }
      if (this.currentPower != this.wantedPower) {
        if (this.currentPower != this.wantedPower) {
        }
        if (1 > 0) {
        }
      }
      this.currentPower = this.currentPower + $Const.LightToggleSpeed * dt - $Const.LightToggleSpeed * dt;
      while (this.lights.length > 0) {
        if (this.lights.length <= 0) {
          var l = null;
        }
        l = this.lights.array[0];
        0++;
        l.power = this.currentPower;
      }
    }
  }

  function setEnabled(_: Bool) {
    if (b != this.enabled) {
      this.enabled = b;
      if (b) {
        // getLightsPower@9253
      }
      this.currentPower = 0;
      this.wantedPower = this.currentPower;
      while (this.lights.length > 0) {
        if (this.lights.length <= 0) {
          var l = null;
        }
        l = this.lights.array[0];
        0++;
        l.power = this.currentPower;
      }
    }
  }

  function getLightsPower(): Float {
    var max = $Const.LightMaxPower;
    // isMine@9032
    if (this.ship.isMine()) {
      // getAttribute@8863
      var lightsPower = this.ship.getAttribute("SpotLightPower");
    }
    return lightsPower * this.ship.systems.toolEfficiency;
    return reg7;
  }
}

class ent.ux.ship.$LightsController extends hl.Class {

  dynamic function __constructor__(lights: ent.Ship, _: hl.types.ArrayObj) {
    this.enabled = false;
    // copy@78
    this.lightParts = lights.copy();
    // __constructor__@9249
    __constructor__(this, ship);
  }
}

static function <none>(f: h3d.scene.Object): h3d.scene.pbr.Light {
  // isOfType@387
  if (isOfType(f, h3d.scene.pbr.$Light)) {
    // check@14
    if (h3d.scene.pbr.$Light.check(f)) {
    }
    return null;
  }
  return null;
}

static function <none>(f: h3d.scene.Object): h3d.scene.pbr.SpotLight {
  // isOfType@387
  if (isOfType(f, h3d.scene.pbr.$SpotLight)) {
    // check@14
    if (h3d.scene.pbr.$SpotLight.check(f)) {
    }
    return null;
  }
  return null;
}

