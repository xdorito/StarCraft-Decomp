// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.NearbyResourceRadarWidget extends ui.comp.Element {
  var UPDATE_RESOURCE_DELAY: Float;
  var nextUpdateTargetTime: Float;
  var isSameAsLastTarget: Bool;
  var isDetectingLastTarget: Bool;
  var currentResourceTarget: ent.PlanetResource;
  var prevLength: Int;
  var currentStates: hl.types.ArrayObj;
  var time: Float;
  var resIcon: ui.comp.ResourceIcon;
  var sfx: shiro.audio.SoundObject;
  var bitmaps: hl.types.ArrayObj;
  static var ref: domkit.CompNearbyResourceRadarWidget;

  static function __constructor__(parent: ui.win.ship.NearbyResourceRadarWidget, _: h2d.Object) {
    this.isDetectingLastTarget = false;
    this.isSameAsLastTarget = false;
    this.UPDATE_RESOURCE_DELAY = 1;
    // __constructor__@8666
    __constructor__(this, parent);
    // alloc_array@333
    // <none>@334
    this.bitmaps = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("nearby-resource-radar-widget", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("nearby-resource-radar-widget", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "bitmaps"});
    // push@64
    // getIcon@13706
    var __attrib = ui.$BaseUI.current.getIcon("NearbyRadar_1");
    // set_src@18779
    set_src(tmp1.obj, __attrib);
    // initStyle@3802
    tmp1.initStyle("src", __attrib);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "bitmaps"});
    // push@64
    // getIcon@13706
    var __attrib1 = ui.$BaseUI.current.getIcon("NearbyRadar_2");
    // set_src@18779
    set_src(tmp2.obj, __attrib1);
    // initStyle@3802
    tmp2.initStyle("src", __attrib1);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "bitmaps"});
    // push@64
    // getIcon@13706
    var __attrib2 = ui.$BaseUI.current.getIcon("NearbyRadar_3");
    // set_src@18779
    set_src(tmp3.obj, __attrib2);
    // initStyle@3802
    tmp3.initStyle("src", __attrib2);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "bitmaps"});
    // push@64
    // getIcon@13706
    var __attrib3 = ui.$BaseUI.current.getIcon("NearbyRadar_4");
    // set_src@18779
    set_src(tmp4.obj, __attrib3);
    // initStyle@3802
    tmp4.initStyle("src", __attrib3);
    // alloc_array@333
    // <none>@334
    this.currentStates = <none>(alloc_array([missing expr], 0));
    while (this.bitmaps.length > 0) {
      if (this.bitmaps.length <= 0) {
        var b = null;
      }
      b = this.bitmaps.array[0];
      0++;
      // set_visible@3102
    }
  }

  function update(_: Float) {
    this.prevLength = this.currentStates.length;
    this.time = this.time + dt;
    var freq = $Const.NearbyRadarFrequency;
    var force = false;
    while (this.bitmaps.length > 0) {
      if (this.bitmaps.length <= 0) {
        var b = null;
      }
      b = this.bitmaps.array[0];
      var i = 0;
      i++;
      // math_sin@16701
      // math_pow@620
      b.alpha = math_pow(math_sin(this.time + $Const.NearbyRadarTimeOffset * i * freq) + 1 * 0.5, 1 / $Const.NearbyRadarAmplitude);
    }
    // hasActiveResourceRadar@13838
    if (!this.hasActiveResourceRadar()) {
    }
    if (this.isDetectingLastTarget) {
      // get_game@8357
      var planet = if (this.get_game().me.currentShip != null) {
        this.get_game().me.currentShip.planet;
      } else {
        // getCurrentPlanet@10092
        this.get_game().me.persona.getCurrentPlanet();
      };
      var prev = this.currentResourceTarget;
      if (planet != null) {
        // get_game@8357
        var currentTime = this.get_game().state.time;
        // get_game@8357
        if (this.get_game().me.currentShip != null) {
        }
        // getResourceTarget@13839
        var nextChoosenTarget = this.getResourceTarget(planet, this.get_game().me.persona);
        if (this.currentResourceTarget == nextChoosenTarget) {
        }
        this.isSameAsLastTarget = false;
        this.currentResourceTarget = nextChoosenTarget;
        this.nextUpdateTargetTime = currentTime + this.UPDATE_RESOURCE_DELAY;
        if (this.currentResourceTarget != null) {
          // getRessourceDist@13836
          var dist = this.getRessourceDist();
          // getRadarStates@13837
          this.currentStates = this.getRadarStates(dist);
          if (this.currentStates.length > 0) {
          }
          if (this.isSameAsLastTarget) {
          }
          this.isDetectingLastTarget = false;
        } else {
          // alloc_array@333
          // <none>@334
          this.currentStates = <none>(alloc_array([missing expr], 0));
          this.isDetectingLastTarget = false;
        }
      } else {
        // alloc_array@333
        // <none>@334
        this.currentStates = <none>(alloc_array([missing expr], 0));
      }
      if (this.currentResourceTarget != prev) {
        if (this.resIcon != null) {
          if (this.resIcon != null) {
            if (this.resIcon.parent != null) {
              this.resIcon.parent.visible(this.resIcon);
            }
          }
          this.resIcon = null;
        }
        if (this.currentResourceTarget != null) {
          this.resIcon = new ui.comp.ResourceIcon@2268(this.currentResourceTarget.<field86>(), null, this);
        }
        force = true;
      }
    } else {
      // alloc_array@333
      // <none>@334
      this.currentStates = <none>(alloc_array([missing expr], 0));
    }
    if (this.prevLength == this.currentStates.length) {
    }
    if (force) {
      // updateRadar@13834
      this.updateRadar();
      // updateSfx@13833
      this.updateSfx();
    }
  }

  function updateSfx() {
    if (this.currentStates.length > 0) {
      if (this.sfx == null) {
        // get_game@8357
        // playSfx@13683
        this.sfx = this.get_game().ui.playSfx("UI_Radar_Proximity", null);
      }
      // setParam@8254
      this.sfx.setParam("Value", this.currentStates.length);
    } else {
      if (this.sfx != null) {
        // stop@8227
        this.sfx.stop(null);
        this.sfx = null;
      }
    }
  }

  function updateRadar() {
    while (this.bitmaps.length > 0) {
      if (this.bitmaps.length <= 0) {
        var b = null;
      }
      b = this.bitmaps.array[0];
      0++;
      // set_visible@3102
    }
    // closure : <none>@25031
    while (true) {
      while (this.currentStates.length - 1 > 0) {
        reg5++;
        if (this.currentStates.length <= 0) {
        }
        if (this.currentStates.length <= 0 + 1) {
        }
        if (this.currentStates.length <= 0) {
        }
        if (this.currentStates.length <= 0 + 1) {
        }
        if (this.currentStates.length <= 0) {
          // __expand@84
          this.currentStates.__expand(0);
        }
        this.currentStates.array[0] = this.currentStates.array[0 + 1];
        if (this.currentStates.length <= 0 + 1) {
          // __expand@84
          this.currentStates.__expand(0 + 1);
        }
        this.currentStates.array[0 + 1] = this.currentStates.array[0];
      }
    }
    while (this.currentStates.length > 0) {
      if (this.currentStates.length <= 0) {
        var st = null;
      }
      st = this.currentStates.array[0];
      0++;
      if (this.bitmaps.length <= st.iconVisible - 1) {
      }
      // set_visible@3102
      if (this.bitmaps.length <= st.iconVisible - 1) {
      }
      if (this.bitmaps.length <= st.iconVisible - 1) {
      }
    }
    if (this.resIcon != null) {
      if (this.bitmaps.length <= 0) {
      }
    }
  }

  function isVisible(): Bool {
    if (this.bitmaps.length <= 0) {
    }
    return this.bitmaps.array[0].visible;
  }

  function getRessourceDist(): Float {
    var target = this.currentResourceTarget;
    var planet = target.planet;
    // get_game@8357
    var from = if (this.get_game().me.currentShip != null) {
      this.get_game().me.currentShip;
    } else {
      this.get_game().me.persona;
    };
    // math_sqrt@15808
    var _this.x = from.x - planet.x * 1 / math_sqrt(0);
    var _this.y = from.y - planet.y * 1 / math_sqrt(0);
    var _this.z = from.z - planet.z * 1 / math_sqrt(0);
    // get_system@5358
    // get_system@5483
    if (target.get_system() != planet.get_system()) {
      // get_system@5358
      // get_system@5483
      // get_system@5358
      // get_system@5483
      // get_system@5358
      // get_system@5483
    }
    // math_sqrt@15808
    _this.x = target.get_system().x - planet.get_system().x - planet.x * 1 / math_sqrt(0);
    _this.y = target.get_system().y - planet.get_system().y - planet.y * 1 / math_sqrt(0);
    _this.z = target.get_system().z - planet.get_system().z - planet.z * 1 / math_sqrt(0);
    // math_sqrt@15808
    // math_sqrt@15808
    // math_acos@16705
    var angle = math_acos(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z) * math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z));
    // rawDistance@5420
    var height = planet.rawDistance(target);
    // get_system@5358
    if (from.cinematicSystem != null) {
    }
    if (target.get_system() != from.currentSystem) {
      if (from.cinematicSystem != null) {
      }
      // get_system@5358
      if (from.cinematicSystem != null) {
      }
      // get_system@5358
      if (from.cinematicSystem != null) {
      }
      // get_system@5358
    }
    // math_sqrt@15808
    _this.x = target.get_system().x - from.currentSystem.x - from.x * 1 / math_sqrt(0);
    _this.y = target.get_system().y - from.currentSystem.y - from.y * 1 / math_sqrt(0);
    _this.z = target.get_system().z - from.currentSystem.z - from.z * 1 / math_sqrt(0);
    // get_game@8357
    var camera.x = 0;
    var camera.y = 0;
    var camera.z = 0;
    if (this.get_game().s3d.camera.directions == null) {
      this.get_game().s3d.camera.directions = new h3d.MatrixImpl@649();
    }
    if (this.get_game().s3d.camera.initFlag && 8 == 0) {
      // calcDirections@4116
      this.get_game().s3d.camera.calcDirections();
    }
    camera.x = this.get_game().s3d.camera.directions._11;
    camera.y = this.get_game().s3d.camera.directions._12;
    camera.z = this.get_game().s3d.camera.directions._13;
    return angle * height - $Const.NearbyRadarLookFrontDistance * _this.x * camera.x + _this.y * camera.y + _this.z * camera.z - 0.5;
  }

  function getRadarStates(_: Int): hl.types.ArrayObj {
    // get@532
    var allStates = $Data.resource.byId.get("RadarConfig").props.radar.states;
    // alloc_array@333
    // <none>@334
    while (allStates.length > 0) {
      if (allStates.length <= 0) {
      }
      0++;
      // push@64
    }
    var states = <none>(alloc_array([missing expr], 0));
    if (states.length == 0) {
      // get_game@8357
      if (null == null) {
      } else {
        // closure : <none>@25149
      }
      // getWindow@13701
      if (this.get_game().ui.getWindow(ui.win.ship.$ResourceRadar, null.<none>) != null) {
        // isFollowing@25055
      }
    }
    if (false) {
      // alloc_array@333
      if (reg16.length <= reg16.length - 1) {
      }
      alloc_array([missing expr], 1)[0] = reg16.array[reg16.length - 1];
      // <none>@334
      states = <none>(alloc_array([missing expr], 1));
    }
    return states;
  }

  function hasActiveResourceRadar(): Bool {
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
      // get_game@8357
      if (null == null) {
      } else {
        // closure : <none>@25149
      }
      // getWindow@13701
    }
    if (this.get_game().ui.getWindow(ui.win.ship.$ResourceRadar, null.<none>) != null) {
    }
    return false;
  }

  function getResourceTarget(radarSource: ent.Planet, _: ent.Entity): ent.PlanetResource {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // thrown@23
      throw thrown("Calling client-only API on server")
    }
    // alloc_array@333
    // <none>@334
    if (planet.res.clientResources != null) {
    }
    if (planet.res.resources == null) {
      // alloc_array@333
      // <none>@334
    }
    while (planet.res.clientResources.length > 0) {
      if (planet.res.clientResources.length <= 0) {
      }
      0++;
      if (planet.res.clientResources.array[0].planet.res.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= planet.res.clientResources.array[0].index) {
      }
      if (planet.res.clientResources.array[0].planet.res.resources.count <= planet.res.clientResources.array[0].index) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + planet.res.clientResources.array[0].index + "; count: " + planet.res.clientResources.array[0].planet.res.resources.count)
      }
      if (planet.res.clientResources.array[0].planet.res.resources.staticChunks.array.length <= reg24 >> 7) {
      }
      if (0 <= reg24 && 127) {
      }
      if (128 <= reg24 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      if (planet.res.clientResources.array[0].planet.res.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg24) {
      }
      if (planet.res.clientResources.array[0].planet.res.resources.count <= reg24) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg24 + "; count: " + planet.res.clientResources.array[0].planet.res.resources.count)
      }
      if (planet.res.clientResources.array[0].planet.res.resources.dynamicChunks.array.length <= reg25 >> 7) {
      }
      if (0 <= reg25 && 127) {
      }
      if (128 <= reg25 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      if (planet.res.clientResources.array[0].planet.res.resourceInfs.length <= planet.res.clientResources.array[0].planet.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].guidIndex) {
      }
      // hasFlagInf@23592
      if (hasFlagInf(planet.res.clientResources.array[0].planet.res.resourceInfs.array[planet.res.clientResources.array[0].planet.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].guidIndex], 4)) {
        // isEmpty@8191
        if (!planet.res.clientResources.array[0].isEmpty()) {
          // push@64
        }
      }
    }
    while (<none>(alloc_array([missing expr], 0)).length > 0) {
      if (<none>(alloc_array([missing expr], 0)).length <= 0) {
      }
      0++;
      if (null != null) {
        if (!null(<none>(alloc_array([missing expr], 0)).array[0])) {
          continue;
        }
      }
      // rawDistanceSq@5421
    }
    return <none>(alloc_array([missing expr], 0)).array[0];
  }
}

class ui.win.ship.$NearbyResourceRadarWidget extends hl.Class {
  var ref: domkit.CompNearbyResourceRadarWidget;

  dynamic function __constructor__(_: h2d.Object) {
    this.isDetectingLastTarget = false;
    this.isSameAsLastTarget = false;
    this.UPDATE_RESOURCE_DELAY = 1;
    // __constructor__@8666
    __constructor__(this, parent);
    // alloc_array@333
    // <none>@334
    this.bitmaps = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("nearby-resource-radar-widget", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("nearby-resource-radar-widget", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "bitmaps"});
    // push@64
    // getIcon@13706
    var __attrib = ui.$BaseUI.current.getIcon("NearbyRadar_1");
    // set_src@18779
    set_src(tmp1.obj, __attrib);
    // initStyle@3802
    tmp1.initStyle("src", __attrib);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "bitmaps"});
    // push@64
    // getIcon@13706
    var __attrib1 = ui.$BaseUI.current.getIcon("NearbyRadar_2");
    // set_src@18779
    set_src(tmp2.obj, __attrib1);
    // initStyle@3802
    tmp2.initStyle("src", __attrib1);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "bitmaps"});
    // push@64
    // getIcon@13706
    var __attrib2 = ui.$BaseUI.current.getIcon("NearbyRadar_3");
    // set_src@18779
    set_src(tmp3.obj, __attrib2);
    // initStyle@3802
    tmp3.initStyle("src", __attrib2);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "bitmaps"});
    // push@64
    // getIcon@13706
    var __attrib3 = ui.$BaseUI.current.getIcon("NearbyRadar_4");
    // set_src@18779
    set_src(tmp4.obj, __attrib3);
    // initStyle@3802
    tmp4.initStyle("src", __attrib3);
    // alloc_array@333
    // <none>@334
    this.currentStates = <none>(alloc_array([missing expr], 0));
    while (this.bitmaps.length > 0) {
      if (this.bitmaps.length <= 0) {
        var b = null;
      }
      b = this.bitmaps.array[0];
      0++;
      // set_visible@3102
    }
  }
}

static function <none>(e: other): Float {
  return e.distance;
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.NearbyResourceRadarWidget {
  return new ui.win.ship.NearbyResourceRadarWidget@2267(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

