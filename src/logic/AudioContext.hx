// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.AudioContext extends lib.GameAccess {
  var location: other;
  var planet: ent.Planet;
  var playerDead: Bool;
  var shipEngaged: Bool;
  var shipIsAggroed: Bool;
  var paramMap: haxe.ds.StringMap;
  var currentMood: <none>;
  var underWaterRatio: Float;
  var lockUpdate: Bool;
  var forceLocation: <none>;

  static function __constructor__(_: logic.AudioContext) {
    this.lockUpdate = false;
    this.paramMap = new haxe.ds.StringMap@137();
    // closure : <none>@37214
    // waitUntil@10278
    $Game._inst.globalEvents.waitUntil(this.<none>);
    // closure : getGlobalSoundParam@13158
    shiro.audio.$SoundObject.getGlobalSoundParam = this.getGlobalSoundParam;
  }

  function resolvePlanetParameter(_: <none>): other {
    // startsWith@15800
    if (!startsWith(paramId, "Planet_")) {
      return [unknown enum variant];
    }
    // get@532
    var k = this.paramMap.get(paramId);
    if (k != null) {
      return k;
    }
    k = [unknown enum variant];
    // substr@8
    var id = paramId.substr(7, null);
    // __add__@21
    // resolve@551
    var attr = $Data.attribute.resolve("Planet" + id, true, null);
    if (attr != null) {
      k = Attribute(attr.id);
    } else {
      // resolve@551
      var mat = $Data.planetGen.resolve(id, true, null);
      if (mat != null) {
        k = Gen(mat.id);
      }
    }
    // set@533
    this.paramMap.set(paramId, k);
    return k;
  }

  function getGlobalSoundParam(_: <none>): Dynamic {
    var ship = $Game._inst.me.currentShip;
    if ($Game._inst.me.currentShip != null) {
    }
    var planet = $Game._inst.me.persona.planet;
    if (paramId != null) {
      if (paramId.length == 8) {
        // string_compare@2484
      }
    }
    if (string_compare(paramId.bytes, "Altitude", paramId.length) != 0) {
      if (paramId != null) {
        if (paramId.length == 12) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(paramId.bytes, "Amb_Darkness", paramId.length) != 0) {
      if (paramId != null) {
        if (paramId.length == 20) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(paramId.bytes, "Amb_PlayerOnPlatform", paramId.length) != 0) {
      if (paramId != null) {
        if (paramId.length == 14) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(paramId.bytes, "Camera_Cockpit", paramId.length) != 0) {
      if (paramId != null) {
        if (paramId.length == 10) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(paramId.bytes, "UnderWater", paramId.length) != 0) {
      if (paramId != null) {
        if (paramId.length == 5) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(paramId.bytes, "Where", paramId.length) != 0) {
      // resolvePlanetParameter@13157
      switch (this.resolvePlanetParameter(paramId).constructorIndex) {
        case 0:
        case 1:
          var p = this.resolvePlanetParameter(paramId).0;
          if (planet != null) {
            // hasAttribute@7213
          }
          if (planet.hasAttribute(p)) {
          }
          return false;
          var value = this.resolvePlanetParameter(paramId).0;
          if (planet != null) {
          }
          if (null != null) {
            while (planet.data.choices.length > 0) {
              if (planet.data.choices.length <= 0) {
                var i = null;
              }
              i = planet.data.choices.array[0];
              0++;
              if (i.id == value) {
                return true;
              }
            }
          }
          return false;
      }
    } else {
      if (ship != null) {
        if (planet != null) {
          if (!planet.<field92>()) {
            // rawDistance@5420
            // getSize@7218
            return ship.rawDistance(planet) - planet.getSize();
          }
        }
      }
      // isInDarkness@10099
      return $Game._inst.me.persona.isInDarkness();
      // isOnPlatform@10100
      if ($Game._inst.me.persona.isOnPlatform()) {
        return 1;
      }
      return 0;
      // check@14
      var shipController = if (ui.input.ship.$ShipController.check($Game._inst.ctrl)) {
        $Game._inst.ctrl;
      } else {
        null;
      };
      var inCockpit = if (shipController != null) {
        // isCockpitViewActive@13615
        shipController.cam.isCockpitViewActive();
      } else {
        null;
      };
      if (inCockpit) {
        return 0;
      }
      return 1;
      return this.underWaterRatio;
      if (this.forceLocation != null) {
        return this.forceLocation;
      }
      switch (this.location.constructorIndex) {
        case 0:
          if (planet != null) {
          }
          if (planet.<field92>()) {
            return "Space";
          }
          return "Orbit";
          return "Station";
          return "Planet";
          return "Instance";
      }
    }
    return null;
  }

  function getLocationId(): <none> {
    switch (this.location.constructorIndex) {
      case 0:
        if (this.planet != null) {
        }
        if (null != null) {
        }
        if (null != null) {
          return null;
        }
        if ($Game._inst.me.currentShip != null) {
          if ($Game._inst.me.currentShip.cinematicSystem != null) {
          }
          return $Game._inst.me.currentShip.currentSystem.inf.id;
        }
        return null;
        var s = this.location.0;
        var r = this.location.1;
        return s.soInf.id;
        var planet = this.location.0;
        return planet.inf.id;
        var b = this.location.0;
        // get@809
        if (get(b.instanceType) != null) {
        }
        return null;
    }
    return null;
  }

  function getSoundTheme(): other {
    switch (this.location.constructorIndex) {
      default:
        return null;
        var s = this.location.0;
        var r = this.location.1;
        if (s.soInf.props.floors.length <= r && 63) {
        }
        if (s.soInf.props.floors.array[r && 63] != null) {
          // get_instance@781
        }
        if (null != null) {
        }
        var amb = if (null != null) {
          null.soundTheme;
        } else {
          null;
        };
        if (amb == null) {
          if (r && 63 == 62) {
            amb = 2;
          }
        }
        return amb;
        var b = this.location.0;
        // get@809
        return get(b.instanceType).props.soundTheme;
    }
  }

  function getMusicTheme(): <none> {
    switch (this.location.constructorIndex) {
      default:
        return null;
        var s = this.location.0;
        var r = this.location.1;
        if (s.soInf.props.floors.length <= r && 63) {
        }
        if (s.soInf.props.floors.array[r && 63] != null) {
          // get_instance@781
        }
        if (null != null) {
        }
        if (null != null) {
        }
        if (null != null) {
          return null;
        }
        return "MusicTheme_Default";
        var b = this.location.0;
        // get@809
        if (get(b.instanceType).props.musicTheme != null) {
          return get(b.instanceType).props.musicTheme;
        }
        return "MusicTheme_Default";
    }
  }

  function setMusicMood(_: <none>) {
    if (mood == this.currentMood) {
      return;
    }
    this.currentMood = mood;
    // play@16634
  }

  function isStation(_: other): Bool {
    if (location.constructorIndex == 1) {
    }
    return false;
  }

  function ambientUpdate() {
    // getLocationId@13159
    var locId = this.getLocationId();
    // getSoundTheme@13160
    var theme = this.getSoundTheme();
    var ambient = shiro.audio.$Audio.AMBIENT;
    if (locId != null) {
    }
    // set@533
    new haxe.ds.StringMap@137().set("LocationID", "None");
    if (theme != null) {
      if (_Data.$Instance_props_soundTheme_Impl_.NAMES.length <= theme) {
      }
    }
    if (null != null) {
    }
    // set@533
    new haxe.ds.StringMap@137().set("Room", "None");
    // setParams@8257
    ambient.setParams(new haxe.ds.StringMap@137());
    if ($Game._inst.me.currentShip != null) {
    }
    ambient.entity = $Game._inst.me.persona;
  }

  function musicUpdate() {
    if (this.playerDead) {
      // isStation@13163
    }
    var state = if (!this.isStation(this.location)) {
      "GameOver";
    } else {
      if (!this.shipEngaged) {
      }
      if (this.shipIsAggroed) {
        "Battle";
      } else {
        "Explo";
      };
    };
    var battle = if (this.shipEngaged) {
      "Engaged";
    } else {
      if (this.shipIsAggroed) {
        "Pursuit";
      } else {
        "None";
      };
    };
    // set@533
    new haxe.ds.StringMap@137().set("State", state);
    // set@533
    new haxe.ds.StringMap@137().set("Battle", battle);
    // setParams@8257
    shiro.audio.$Audio.MUSIC.setParams(new haxe.ds.StringMap@137());
    // getMusicTheme@13161
    var theme = this.getMusicTheme();
    if (theme != null) {
      // play@16634
    }
    switch (this.location.constructorIndex) {
      default:
        if (theme != null) {
          // setMusicMood@13162
          this.setMusicMood("MusicMood_Calm");
        }
      case 0:
        this.currentMood = null;
      case 2:
        this.currentMood = null;
    }
  }

  function update(_: Float) {
    if (this.lockUpdate) {
      return;
    }
    var planet = if ($Game._inst.me.currentShip != null) {
      $Game._inst.me.currentShip.planet;
    } else {
      null;
    };
    if ($Game._inst.me.currentShip == null) {
      if ($Game._inst.me.persona.location.constructorIndex == 2) {
        var p = $Game._inst.me.persona.location.0;
        planet = p;
      }
    }
    if ($Game._inst.me.persona.location == this.location) {
    }
    if (planet != this.planet) {
      this.location = $Game._inst.me.persona.location;
      this.planet = planet;
      // ambientUpdate@13164
      this.ambientUpdate();
      // musicUpdate@13165
      this.musicUpdate();
    }
    // isDead@6975
    var playerDead = $Game._inst.me.isDead();
    if ($Game._inst.me.currentShip != null) {
      if ($Game._inst.me.currentShip.combat != null) {
      }
    }
    if (null != null) {
    }
    var shipEngaged = if (null) {
      true;
    } else {
      false;
    };
    if ($Game._inst.me.currentShip != null) {
      // isAggroed@8892
    }
    if (null != null) {
    }
    var shipIsAggroed = if (null) {
      true;
    } else {
      false;
    };
    if (playerDead == this.playerDead) {
      if (shipEngaged == this.shipEngaged) {
      }
    }
    if (shipIsAggroed != this.shipIsAggroed) {
      this.playerDead = playerDead;
      this.shipEngaged = shipEngaged;
      this.shipIsAggroed = shipIsAggroed;
      // musicUpdate@13165
      this.musicUpdate();
    }
    if (planet != null) {
      // isUnderwater@23398
      if (isUnderwater(new h3d.VectorImpl@664($Game._inst.s3d.camera.pos.x - $Game._inst.s3d.x, $Game._inst.s3d.camera.pos.y - $Game._inst.s3d.y, $Game._inst.s3d.camera.pos.z - $Game._inst.s3d.z), planet, null)) {
        this.underWaterRatio = this.underWaterRatio + dt * $Const.LiquidTransitionSpeed;
      } else {
        this.underWaterRatio = this.underWaterRatio - dt * $Const.LiquidTransitionSpeed;
      }
    }
    this.underWaterRatio = this.underWaterRatio;
    this.underWaterRatio = 0;
  }

  function dispose() {
    // closure : getGlobalSoundParam@13158
    if (shiro.audio.$SoundObject.getGlobalSoundParam == this.getGlobalSoundParam) {
      // closure : <none>@37217
      shiro.audio.$SoundObject.getGlobalSoundParam = (_: <none>) -> {
        return null;
      };
    }
  }
}

class logic.$AudioContext extends hl.Class {

  dynamic function __constructor__() {
    this.lockUpdate = false;
    this.paramMap = new haxe.ds.StringMap@137();
    // closure : <none>@37214
    // waitUntil@10278
    $Game._inst.globalEvents.waitUntil(this.<none>);
    // closure : getGlobalSoundParam@13158
    shiro.audio.$SoundObject.getGlobalSoundParam = this.getGlobalSoundParam;
  }
}

class logic.$PlanetAttributeKind extends hl.Enum {
  var None: other;

  dynamic function Attribute(): other {
    return Attribute(reg0);
  }

  dynamic function Gen(): other {
    return Gen(reg0);
  }
}

static function <none>(dt: logic.AudioContext, _: Float): Bool {
  // update@13166
  dt.update(reg1);
  return false;
}

static function <none>(_: <none>): Dynamic {
  return null;
}

