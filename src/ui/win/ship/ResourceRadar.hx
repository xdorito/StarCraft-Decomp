// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.$RadarBlip extends hl.Class {
  var ref: domkit.CompRadarBlip;

  dynamic function __constructor__(res: ui.win.ship.ResourceRadar, parent: ent.PlanetResource, _: h2d.Object) {
    this.radar = radar;
    this.res = res;
    // __constructor__@8666
    __constructor__(this, parent);
    this.icon = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("radar-blip", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("radar-blip", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "icon";
    new dynobj@10325()["id"] = "icon";
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.icon = tmp.obj;
    this.lifetime = -$Const.ResourceRadarFxDuration;
  }
}

class ui.win.ship.$RadarArrow extends hl.Class {
  var ref: domkit.CompRadarArrow;

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.arrowPivot = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("radar-arrow", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("radar-arrow", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "arrowPivot";
    new dynobj@10325()["id"] = "arrowPivot";
    // createNew@3842
    tmp = createNew("object", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.arrowPivot = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "arrowImg"});
  }
}

class ui.win.ship.$RadarIcon extends hl.Class {
  var ref: domkit.CompRadarIcon;

  dynamic function __constructor__(_: h2d.Object) {
    this.blinkIntensity = 1;
    // __constructor__@8666
    __constructor__(this, parent);
    this.iconPivot = null;
    this.icon = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("radar-icon", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("radar-icon", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "iconPivot";
    new dynobj@10325()["id"] = "iconPivot";
    // createNew@3842
    var tmp1 = createNew("object", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.iconPivot = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("beacon-icon", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icon"});
    this.icon = tmp2.obj;
  }
}

class ui.win.ship.$RadarBeaconKind extends hl.Enum {

  dynamic function Instance(): other {
    return Instance(reg0);
  }

  dynamic function Resource(): other {
    return Resource(reg0);
  }

  dynamic function POI(): other {
    return POI(reg0);
  }

  dynamic function Base(): other {
    return Base(reg0);
  }
}

class ui.win.ship.$BeaconData extends hl.Class {

  dynamic function __constructor__(_: other) {
    this.kind = kind;
    // refreshDiscovered@25133
    this.refreshDiscovered();
  }
}

class ui.win.ship.$RadarCursor extends hl.Class {
  var followOffset: Float;
  var popoutScaleSpeed: Float;
  var ref: domkit.CompRadarCursor;

  dynamic function __constructor__(data: ui.win.ship.ResourceRadar, withFade: ui.win.ship.BeaconData, pingFloor: Bool, parent: h3d.VectorImpl, _: h2d.Object) {
    this.followOffsetZ = 30;
    this.followPos = new h3d.VectorImpl@664(0, 0, 0);
    this.popoutScale = 0;
    this.selectAlpha = 1;
    this.proximityAlpha = 1;
    this.maskingAlpha = 1;
    this.distAlpha = 1;
    this.mainAlpha = 1;
    this.angleAlpha = 1;
    this.discoveredPrevUpdate = false;
    this.radar = radar;
    // __constructor__@8666
    __constructor__(this, parent);
    this.cursorIcon = null;
    this.cursorLabel = null;
    this.distanceLabel = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("radar-cursor", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("radar-cursor", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "cursorIcon";
    new dynobj@10325()["id"] = "cursorIcon";
    // createNew@3842
    var tmp1 = createNew("radar-icon", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.cursorIcon = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "cursorLabel";
    new dynobj@10325()["id"] = "cursorLabel";
    // createNew@3842
    var tmp2 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.cursorLabel = tmp2.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "distanceLabel";
    new dynobj@10325()["id"] = "distanceLabel";
    // createNew@3842
    var tmp3 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.distanceLabel = tmp3.obj;
    // set@25067
    this.set(data, withFade, pingFloor);
    if (data.discovered) {
      // reveal@25093
      this.reveal();
    }
  }
}

class ui.win.ship.$ResourceRadar extends hl.Class {
  var ref: domkit.CompResourceRadar;

  dynamic function getMaxAltitude(): Float {
    if (p.<field92>()) {
      return 1000000000;
    }
    var altitudeJamMin = $Const.ResourceRadarAltitudeFar;
    var altitudeJamFadeDistance = $Const.ResourceRadarAltitudeFarFadeDistance;
    return altitudeJamMin + altitudeJamFadeDistance;
  }

  dynamic function __constructor__(s: ent.Ship, _: ui.SkillInfo) {
    this.itemToDetect = null;
    this.firstInit = true;
    this.maskingAlpha = 1;
    this.activationAlpha = 0;
    // alloc_array@333
    // <none>@334
    this.activeBlips = <none>(alloc_array([missing expr], 0));
    this.ship = ship;
    this.planet = ship.planet;
    this.skill = s;
    // __constructor__@10257
    __constructor__(this);
  }
}

// <failed to decompile class ui.win.ship.ResourceRadar>

class ui.win.ship.RadarArrow extends ui.comp.Element {
  var arrowPivot: h2d.Object;
  static var ref: domkit.CompRadarArrow;

  static function __constructor__(parent: ui.win.ship.RadarArrow, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.arrowPivot = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("radar-arrow", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("radar-arrow", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "arrowPivot";
    new dynobj@10325()["id"] = "arrowPivot";
    // createNew@3842
    tmp = createNew("object", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.arrowPivot = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "arrowImg"});
  }

  function get_arrowRotation(): Float {
    return this.arrowPivot.rotation;
  }

  function set_arrowRotation(_: Float): Float {
    this.arrowPivot.posChanged = true;
    this.arrowPivot.rotation = v;
    return this.arrowPivot.rotation;
  }
}

class ui.win.ship.RadarBlip extends ui.comp.Element {
  var relPos: h3d.VectorImpl;
  var res: ent.PlanetResource;
  var lifetime: Float;
  var radar: ui.win.ship.ResourceRadar;
  var icon: h2d.Bitmap;
  static var ref: domkit.CompRadarBlip;

  static function __constructor__(radar: ui.win.ship.RadarBlip, res: ui.win.ship.ResourceRadar, parent: ent.PlanetResource, _: h2d.Object) {
    this.radar = radar;
    this.res = res;
    // __constructor__@8666
    __constructor__(this, parent);
    this.icon = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("radar-blip", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("radar-blip", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "icon";
    new dynobj@10325()["id"] = "icon";
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.icon = tmp.obj;
    this.lifetime = -$Const.ResourceRadarFxDuration;
  }

  function canRemove(): Bool {
    return false;
  }

  function update(_: Float) {
    this.lifetime = this.lifetime + dt;
    var angleAlpha = 0;
    // pingHoldPong@22917
    var mainAlpha = pingHoldPong(this.lifetime, $Const.ResourceRadarBlipFadeInSpeed, $Const.ResourceRadarBlipDuration, $Const.ResourceRadarBlipFadeOutSpeed);
    if (this.relPos == null) {
      this.relPos = new h3d.VectorImpl@664(this.res.x - this.radar.ship.x, this.res.y - this.radar.ship.y, this.res.z - this.radar.ship.z);
    }
    // getScreenX@25050
    // getIconPos@25045
    var uiPos = this.radar.getIconPos(this.radar.getScreenX(new h3d.VectorImpl@664(this.radar.ship.x + this.relPos.x, this.radar.ship.y + this.relPos.y, this.radar.ship.z + this.relPos.z)));
    this.posChanged = true;
    this.x = uiPos.x;
    this.posChanged = true;
    this.y = uiPos.y;
    // getK@25052
    var k = this.radar.getK(new h3d.VectorImpl@664(this.relPos.x + this.radar.ship.x, this.relPos.y + this.radar.ship.y, this.relPos.z + this.radar.ship.z));
    // get_game@8357
    var width = this.get_game().s2d.width;
    // get_game@8357
    var height = this.get_game().s2d.height;
    // set_visible@3102
    // math_sin@16701
    angleAlpha = math_sin(k * 3.141592653589793);
    this.alpha = mainAlpha * angleAlpha;
  }
}

class ui.win.ship.RadarCursor extends ui.comp.Element {
  var discoveredPrevUpdate: Bool;
  var arrow: ui.win.ship.RadarArrow;
  var following: Bool;
  var followLerp: Float;
  var angleAlpha: Float;
  var mainAlpha: Float;
  var distAlpha: Float;
  var maskingAlpha: Float;
  var proximityAlpha: Float;
  var selectAlpha: Float;
  var isFadingOut: Bool;
  var beacons: hl.types.ArrayObj;
  var popoutScale: Float;
  var followPos: h3d.VectorImpl;
  var followOffsetZ: Float;
  var shader: gfx.ZAlphaShader;
  var radar: ui.win.ship.ResourceRadar;
  var cursorIcon: ui.win.ship.RadarIcon;
  var cursorLabel: ui.comp.FmtText;
  var distanceLabel: ui.comp.FmtText;
  static var followOffset: Float;
  static var popoutScaleSpeed: Float;
  static var ref: domkit.CompRadarCursor;

  static function __constructor__(radar: ui.win.ship.RadarCursor, data: ui.win.ship.ResourceRadar, withFade: ui.win.ship.BeaconData, pingFloor: Bool, parent: h3d.VectorImpl, _: h2d.Object) {
    this.followOffsetZ = 30;
    this.followPos = new h3d.VectorImpl@664(0, 0, 0);
    this.popoutScale = 0;
    this.selectAlpha = 1;
    this.proximityAlpha = 1;
    this.maskingAlpha = 1;
    this.distAlpha = 1;
    this.mainAlpha = 1;
    this.angleAlpha = 1;
    this.discoveredPrevUpdate = false;
    this.radar = radar;
    // __constructor__@8666
    __constructor__(this, parent);
    this.cursorIcon = null;
    this.cursorLabel = null;
    this.distanceLabel = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("radar-cursor", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("radar-cursor", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "cursorIcon";
    new dynobj@10325()["id"] = "cursorIcon";
    // createNew@3842
    var tmp1 = createNew("radar-icon", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.cursorIcon = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "cursorLabel";
    new dynobj@10325()["id"] = "cursorLabel";
    // createNew@3842
    var tmp2 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.cursorLabel = tmp2.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "distanceLabel";
    new dynobj@10325()["id"] = "distanceLabel";
    // createNew@3842
    var tmp3 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.distanceLabel = tmp3.obj;
    // set@25067
    this.set(data, withFade, pingFloor);
    if (data.discovered) {
      // reveal@25093
      this.reveal();
    }
  }

  function set(withFade: ui.win.ship.BeaconData, pingFloor: Bool, _: h3d.VectorImpl) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = data;
    // <none>@334
    this.beacons = <none>(alloc_array([missing expr], 1));
    // updateLabel@25084
    this.updateLabel();
    // updateIconTile@25091
    this.updateIconTile();
    if (withFade) {
      // cancelFadeOut@25087
      this.cancelFadeOut(pingFloor);
    } else {
      this.isFadingOut = false;
      this.mainAlpha = 1;
    }
  }

  function isSameForMerging(_: ui.win.ship.BeaconData): Bool {
    if (this.beacons.length <= 0) {
    }
    // isSameForMerging@25135
    return this.beacons.array[0].isSameForMerging(other);
  }

  function hasBeacon(_: ui.win.ship.BeaconData): Bool {
    // contains@73
    return this.beacons.contains(res);
  }

  function get_data(): ui.win.ship.BeaconData {
    if (this.beacons.length <= 0) {
    }
    return this.beacons.array[0];
  }

  function get_position(): h3d.VectorImpl {
    if (this.beacons.length <= 0) {
    }
    // getSystemPosition@25130
    return this.beacons.array[0].getSystemPosition();
  }

  function get_scenePosition(): h3d.VectorImpl {
    // get_game@8357
    if (this.beacons.length <= 0) {
    }
    // getKnownPosition@25131
    return new h3d.VectorImpl@664(this.beacons.array[0].getKnownPosition().x + this.get_game().s3d.x, this.beacons.array[0].getKnownPosition().y + this.get_game().s3d.y, this.beacons.array[0].getKnownPosition().z + this.get_game().s3d.z);
  }

  function get_planet(): ent.Planet {
    if (this.beacons.length <= 0) {
    }
    // getPlanet@25122
    return this.beacons.array[0].getPlanet();
  }

  function get_isAsteroid(): Bool {
    if (this.beacons.length <= 0) {
    }
    // getPlanet@25122
    // isOfType@387
    return isOfType(this.beacons.array[0].getPlanet(), ent.$Asteroid);
  }

  function get_discovered(): Bool {
    if (this.beacons.length <= 0) {
    }
    return this.beacons.array[0].discovered;
  }

  function get_isGroup(): Bool {
    if (this.beacons.length > 1) {
    }
    return false;
  }

  function distance(_: h3d.VectorImpl): Float {
    if (this.beacons.length <= 0) {
    }
    // getPlanet@25122
    // isOfType@387
    if (isOfType(this.beacons.array[0].getPlanet(), ent.$Asteroid)) {
      if (this.beacons.length <= 0) {
      }
      // getSystemPosition@25130
      // math_sqrt@15808
      return math_sqrt(this.beacons.array[0].getSystemPosition().x - up.x * this.beacons.array[0].getSystemPosition().x - up.x + this.beacons.array[0].getSystemPosition().y - up.y * this.beacons.array[0].getSystemPosition().y - up.y + this.beacons.array[0].getSystemPosition().z - up.z * this.beacons.array[0].getSystemPosition().z - up.z);
    }
    if (this.beacons.length <= 0) {
    }
    // getSystemPosition@25130
    if (this.beacons.length <= 0) {
    }
    // getPlanet@25122
    // math_sqrt@15808
    var resFloor.x = this.beacons.array[0].getSystemPosition().x - this.beacons.array[0].getPlanet().x * 1 / math_sqrt(0);
    var resFloor.y = this.beacons.array[0].getSystemPosition().y - this.beacons.array[0].getPlanet().y * 1 / math_sqrt(0);
    var resFloor.z = this.beacons.array[0].getSystemPosition().z - this.beacons.array[0].getPlanet().z * 1 / math_sqrt(0);
    // math_sqrt@15808
    if (this.beacons.length <= 0) {
    }
    // getPlanet@25122
    // getSize@7218
    return math_sqrt(up.x - resFloor.x * up.x - resFloor.x + up.y - resFloor.y * up.y - resFloor.y + up.z - resFloor.z * up.z - resFloor.z) * this.beacons.array[0].getPlanet().getSize();
  }

  function getSplitCandidate(): ui.win.ship.BeaconData {
    if (this.beacons.length <= 1) {
      return null;
    }
    var farthest = null;
    var farthestDist = 0;
    while (this.beacons.length > 0) {
      if (this.beacons.length <= 0) {
        var beacon = null;
      }
      beacon = this.beacons.array[0];
      0++;
      return beacon;
      if (this.beacons.length <= 0) {
      }
      // isSameForMerging@25135
      if (!this.beacons.array[0].isSameForMerging(beacon)) {
        return beacon;
      }
      // getK@25080
      var k = this.getK(beacon);
      var dist = -k - beacon.k;
      dist = k - beacon.k;
      farthestDist = dist;
      farthest = beacon;
    }
    return farthest;
    return null;
  }

  function canMerge(_: ui.win.ship.RadarCursor): Bool {
    if (this == other) {
      return false;
    }
    if (this.beacons.length <= 0) {
    }
    if (this.beacons.array[0].kind.constructorIndex != 0) {
      return false;
    }
    if (!this.following) {
    }
    if (other.following) {
      return false;
    }
    if (this.beacons.length <= 0) {
    }
    if (other.beacons.length <= 0) {
    }
    // isSameForMerging@25135
    if (!this.beacons.array[0].isSameForMerging(other.beacons.array[0])) {
      return false;
    }
    // getK@25080
    var k1 = this.getK(null);
    // getK@25080
    var k2 = other.getK(null);
    var dist = -k1 - k2;
    dist = k1 - k2;
    return false;
  }

  function getK(_: ui.win.ship.BeaconData): Float {
    var k = 0;
    var total = 0;
    while (this.beacons.length > 0) {
      if (this.beacons.length <= 0) {
        var beacon = null;
      }
      beacon = this.beacons.array[0];
      0++;
      if (ignore != null) {
      }
      if (beacon != ignore) {
        k = k + beacon.k;
        total++;
      }
    }
    return k / total;
  }

  function getScreenX(_: ui.win.ship.BeaconData): Float {
    var x = 0;
    var total = 0;
    while (this.beacons.length > 0) {
      if (this.beacons.length <= 0) {
        var beacon = null;
      }
      beacon = this.beacons.array[0];
      0++;
      if (ignore != null) {
      }
      if (beacon != ignore) {
        x = x + beacon.screenX;
        total++;
      }
    }
    return x / total;
  }

  function merge(_: ui.win.ship.RadarCursor) {
    var changed = false;
    while (other.beacons.length > 0) {
      if (other.beacons.length <= 0) {
        var beacon = null;
      }
      beacon = other.beacons.array[0];
      0++;
      // hasBeacon@25069
      if (this.hasBeacon(beacon)) {
        continue;
      }
      // push@64
      changed = true;
    }
    if (changed) {
      while (this.beacons.length > 0) {
        if (this.beacons.length <= 0) {
          beacon = null;
        }
        beacon = this.beacons.array[0];
        0++;
        if (this.beacons.length <= 0) {
        }
        // isSameForMerging@25135
        if (!this.beacons.array[0].isSameForMerging(beacon)) {
          break;
        }
      }
      // updateLabel@25084
      this.updateLabel();
      if (this.beacons.length > 1) {
      }
      // toggleClass@3797
      this.dom.toggleClass("group", false);
    }
  }

  function removeBeacon(_: ui.win.ship.BeaconData) {
    if (this.beacons.length <= 1) {
      return;
    }
    var prevData = if (this.beacons.length <= 0) {
      null;
    } else {
      this.beacons.array[0];
    };
    // remove@74
    // updateLabel@25084
    this.updateLabel();
    if (beaconToRemove == prevData) {
      // updateIconTile@25091
      this.updateIconTile();
    }
    if (this.beacons.length > 1) {
    }
    // toggleClass@3797
    this.dom.toggleClass("group", false);
  }

  function updateLabel() {
    if (this.beacons.length <= 1) {
      if (this.beacons.length <= 0) {
      }
      if (this.beacons.array[0].discovered) {
      }
    }
    if (!this.following) {
    }
    // set_visible@3102
    var text = if (this.beacons.length > 1) {
      // string@388
      string(this.beacons.length);
    } else {
      if (this.beacons.length <= 0) {
      }
      // getName@25134
      this.beacons.array[0].getName();
    };
    // set_text@8414
  }

  function updateMiningTierStyle() {
    var ck = null;
    if (this.beacons.length <= 0) {
    }
    if (this.beacons.array[0].kind.constructorIndex == 0) {
      var res = this.beacons.array[0].kind.0;
      // get_game@8357
      if (this.get_game().me.currentShip != null) {
        if (this.beacons.length <= 1) {
          // isType@8195
          if (res.isType(2)) {
            // get_game@8357
            // clientIsResourceScanned@11361
            if (this.get_game().me.progress.clientIsResourceScanned(res)) {
              // get_game@8357
              // getMiningTier@8864
              var tier = this.get_game().me.currentShip.getMiningTier();
              // getTierStatus@8203
              var status = res.getTierStatus(tier);
              // enumConstructor@16378
              // toLowerCase@1
              ck = enumConstructor(status).toLowerCase();
            }
          }
        }
      }
    }
    // setClassKind@3806
    this.dom.setClassKind("mining-tier-style", ck);
  }

  function getDistFromPing(_: h3d.VectorImpl): Float {
    if (this.beacons.length <= 0) {
    }
    // getPlanet@25122
    // isOfType@387
    if (isOfType(this.beacons.array[0].getPlanet(), ent.$Asteroid)) {
      if (this.beacons.length <= 0) {
      }
      // getSystemPosition@25130
      // math_sqrt@15808
      return math_sqrt(this.beacons.array[0].getSystemPosition().x - pingFloor.x * this.beacons.array[0].getSystemPosition().x - pingFloor.x + this.beacons.array[0].getSystemPosition().y - pingFloor.y * this.beacons.array[0].getSystemPosition().y - pingFloor.y + this.beacons.array[0].getSystemPosition().z - pingFloor.z * this.beacons.array[0].getSystemPosition().z - pingFloor.z);
    }
    if (this.beacons.length <= 0) {
    }
    // getSystemPosition@25130
    if (this.beacons.length <= 0) {
    }
    // getPlanet@25122
    // math_sqrt@15808
    var resFloor.x = this.beacons.array[0].getSystemPosition().x - this.beacons.array[0].getPlanet().x * 1 / math_sqrt(0);
    var resFloor.y = this.beacons.array[0].getSystemPosition().y - this.beacons.array[0].getPlanet().y * 1 / math_sqrt(0);
    var resFloor.z = this.beacons.array[0].getSystemPosition().z - this.beacons.array[0].getPlanet().z * 1 / math_sqrt(0);
    // math_sqrt@15808
    if (this.beacons.length <= 0) {
    }
    // getPlanet@25122
    // getSize@7218
    return math_sqrt(pingFloor.x - resFloor.x * pingFloor.x - resFloor.x + pingFloor.y - resFloor.y * pingFloor.y - resFloor.y + pingFloor.z - resFloor.z * pingFloor.z - resFloor.z) * this.beacons.array[0].getPlanet().getSize();
  }

  function cancelFadeOut(_: h3d.VectorImpl) {
    this.isFadingOut = false;
    this.mainAlpha = -$Const.ResourceRadarIconActivationDelay / $Const.ResourceRadarIconFadeInSpeed;
    if (pingFloor != null) {
      // getDistFromPing@25086
    }
    this.mainAlpha = this.mainAlpha - $Const.ResourceRadarFxDuration * this.getDistFromPing(pingFloor) / this.radar.activeDistance;
  }

  function fadeOut() {
    this.isFadingOut = true;
  }

  function refresh() {
    // updateLabel@25084
    this.updateLabel();
    // updateIconTile@25091
    this.updateIconTile();
  }

  function onRemove() {
    // onRemove@3108
    this.onRemove();
    // alloc_array@333
    // <none>@334
    this.beacons = <none>(alloc_array([missing expr], 0));
  }

  function updateIconTile() {
    if (this.beacons.length <= 0) {
    }
    // toBeaconIconKind@25121
    if (this.beacons.length <= 0) {
    }
    // set@25100
    this.cursorIcon.set(this.beacons.array[0].toBeaconIconKind(), this.beacons.array[0].discovered);
    // updateShader@25092
    this.updateShader();
  }

  function updateShader() {
    if (this.shader == null) {
      if (this.beacons.length <= 0) {
      }
      if ([missing expr]) {
      }
      this.shader = new gfx.ZAlphaShader@17972(0.6, true);
    } else {
      // removeShaderRec@8665
      this.removeShaderRec(this.shader);
    }
    // addShaderRec@8664
    this.addShaderRec(this.shader);
  }

  function reveal() {
    if (this.beacons.length > 1) {
      return;
    }
    if (this.beacons.length != 0) {
      if (this.beacons.length <= 0) {
      }
      if (this.beacons.array[0].kind.constructorIndex == 0) {
        var res = this.beacons.array[0].kind.0;
        // canReveal@8184
        if (res.canReveal()) {
          // get_game@8357
          // revealResource@11522
          this.get_game().me.progress.revealResource(res.planet, res.index);
        }
      }
    }
    // updateIconTile@25091
    this.updateIconTile();
    // updateLabel@25084
    this.updateLabel();
    // popout@25094
    this.popout();
  }

  function popout() {
    this.popoutScale = 2;
  }

  function updateVisibility(_: Float) {
    if (this.following) {
      if (this.beacons.length <= 0) {
      }
      // getSystemPosition@25130
      if (this.beacons.length <= 0) {
      }
      // getPlanet@25122
    } else {
      // math_sqrt@15808
    }
    var dir.x = this.beacons.array[0].getSystemPosition().x - this.beacons.array[0].getPlanet().x * 1 / math_sqrt(0);
    var dir.y = this.beacons.array[0].getSystemPosition().y - this.beacons.array[0].getPlanet().y * 1 / math_sqrt(0);
    var dir.z = this.beacons.array[0].getSystemPosition().z - this.beacons.array[0].getPlanet().z * 1 / math_sqrt(0);
    // get_scenePosition@25072
    var p = this.get_scenePosition();
    p.x = p.x + dir.x * ui.win.ship.$RadarCursor.followOffset;
    p.y = p.y + dir.y * ui.win.ship.$RadarCursor.followOffset;
    p.z = p.z + dir.z * ui.win.ship.$RadarCursor.followOffset;
    // get_game@8357
    // hasPoint@4207
    // set_visible@3102
    // set_visible@3102
    // get_game@8357
    var width = this.get_game().s2d.width;
    // get_game@8357
    var height = this.get_game().s2d.height;
    // set_visible@3102
    // set_visible@3102
  }

  function updateFollow() {
    // get_game@8357
    var scene = this.get_game().s3d;
    if (scene == null) {
      return;
    }
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = 0;
    if (this.beacons.length <= 0) {
    }
    // getPlanet@25122
    // isOfType@387
    if (isOfType(this.beacons.array[0].getPlanet(), ent.$Asteroid)) {
      if (this.beacons.length <= 0) {
      }
      // getResource@25125
    }
    _this.z = if (this.beacons.array[0].getResource() != null) {
      if (this.beacons.length <= 0) {
      }
      // getResource@25125
      var res = this.beacons.array[0].getResource();
      if (res.obj != null) {
        // getRotationQuat@3952
        _this.x = 2 * res.obj.getRotationQuat().x * res.obj.getRotationQuat().z + res.obj.getRotationQuat().y * res.obj.getRotationQuat().w;
        _this.y = 2 * res.obj.getRotationQuat().y * res.obj.getRotationQuat().z - res.obj.getRotationQuat().x * res.obj.getRotationQuat().w;
        1 - 2 * res.obj.getRotationQuat().x * res.obj.getRotationQuat().x + res.obj.getRotationQuat().y * res.obj.getRotationQuat().y;
      } else {
        // getSubAsteroid@8153
        var sa = res.getSubAsteroid();
        if (sa != null) {
          // getAbsPos@3919
          new h3d.VectorImpl@664(0, 0, 0).x = sa.obj.getAbsPos()._41;
          new h3d.VectorImpl@664(0, 0, 0).y = sa.obj.getAbsPos()._42;
          new h3d.VectorImpl@664(0, 0, 0).z = sa.obj.getAbsPos()._43;
          // getScene@3918
          if (sa.obj.getScene() == null) {
          }
        } else {
          // math_sqrt@15808
        }
        _this.x = new h3d.VectorImpl@664(reg34.x - sa.obj.getScene().x, reg34.y - sa.obj.getScene().y, reg34.z - sa.obj.getScene().z).x - res.x * 1 / math_sqrt(0);
        _this.y = new h3d.VectorImpl@664(reg34.x - sa.obj.getScene().x, reg34.y - sa.obj.getScene().y, reg34.z - sa.obj.getScene().z).y - res.y * 1 / math_sqrt(0);
        new h3d.VectorImpl@664(reg34.x - sa.obj.getScene().x, reg34.y - sa.obj.getScene().y, reg34.z - sa.obj.getScene().z).z - res.z * 1 / math_sqrt(0);
      };
    } else {
      var _this._11 = scene.camera.mcam._11;
      var _this._12 = scene.camera.mcam._12;
      var _this._13 = scene.camera.mcam._13;
      var _this._14 = scene.camera.mcam._14;
      var _this._21 = scene.camera.mcam._21;
      var _this._22 = scene.camera.mcam._22;
      var _this._23 = scene.camera.mcam._23;
      var _this._24 = scene.camera.mcam._24;
      var _this._31 = scene.camera.mcam._31;
      var _this._32 = scene.camera.mcam._32;
      var _this._33 = scene.camera.mcam._33;
      var _this._34 = scene.camera.mcam._34;
      var _this._41 = scene.camera.mcam._41;
      var _this._42 = scene.camera.mcam._42;
      var _this._43 = scene.camera.mcam._43;
      var _this._44 = scene.camera.mcam._44;
      _this._12 = _this._21;
      _this._21 = _this._12;
      _this._13 = _this._31;
      _this._31 = _this._13;
      _this._41 = _this._14;
      _this._23 = _this._32;
      _this._32 = _this._23;
      _this._42 = _this._24;
      _this._43 = _this._34;
      _this.x = 0;
      _this.y = 1;
      _this.z = 0;
      _this.x = _this.x * _this._11 + _this.y * _this._21 + _this.z * _this._31;
      _this.y = _this.x * _this._12 + _this.y * _this._22 + _this.z * _this._32;
      _this.x * _this._13 + _this.y * _this._23 + _this.z * _this._33;
    };
    // get_scenePosition@25072
    var pos.x = this.get_scenePosition().x + _this.x * this.followOffsetZ;
    var pos.y = this.get_scenePosition().y + _this.y * this.followOffsetZ;
    var pos.z = this.get_scenePosition().z + _this.z * this.followOffsetZ;
    // getScene@3101
    var s2d = this.getScene();
    var width = if (s2d == null) {
      h3d.$Engine.CURRENT.width;
    } else {
      s2d.width;
    };
    var height = if (s2d == null) {
      h3d.$Engine.CURRENT.height;
    } else {
      s2d.height;
    };
    // project@4135
    if (this.shader != null) {
      this.shader.zValue__ = this.followPos.z;
    }
    if (this.shader != null) {
      // get_game@8357
      this.shader.constModified = true;
      this.shader.reverseDepth__ = this.get_game().s3d.renderer.ctx.useReverseDepth;
    }
  }

  function getProxyDist(): Float {
    if (this.beacons.length <= 0) {
    }
    switch (this.beacons.array[0].kind.constructorIndex) {
      default:
        var proxyDist = $Const.ResourceRadarProximityDistance;
        if (this.beacons.length <= 0) {
        }
        // hasResourceFlag@25124
        var showAtDistance = this.beacons.array[0].hasResourceFlag(2);
        if (showAtDistance) {
          proxyDist = proxyDist * $Const.ResourceRadarImportantDistFactor;
        }
        return proxyDist;
        var r = this.beacons.array[0].kind.0;
        if (r.inf.props.flags && 1 << 4 != 0) {
          // get@532
          var states = $Data.resource.byId.get("RadarConfig").props.radar.states;
          if (states.length <= states.length - 1) {
          }
          return states.array[states.length - 1].distance;
        }
        proxyDist = $Const.ResourceRadarProximityDistance;
        if (this.beacons.length <= 0) {
        }
        // hasResourceFlag@25124
        showAtDistance = this.beacons.array[0].hasResourceFlag(2);
        if (showAtDistance) {
          proxyDist = proxyDist * $Const.ResourceRadarImportantDistFactor;
        }
        return proxyDist;
        return 0;
    }
  }

  function update(_: Float) {
    if (this.beacons.length <= 0) {
    }
    if (this.beacons.array[0] == null) {
      return;
    }
    // getK@25080
    var k = this.getK(null);
    // getProxyDist@25097
    var proxyDist = this.getProxyDist();
    if (!this.radar.kill) {
      var prevFollowing = this.following;
      if (this.beacons.length <= 0) {
      }
    }
    this.following = false;
    if (prevFollowing != this.following) {
      if (this.following) {
        // blink@25101
        this.cursorIcon.blink();
      }
      // updateLabel@25084
      this.updateLabel();
    }
    if (this.beacons.length <= 0) {
    }
    switch (this.beacons.array[0].kind.constructorIndex) {
      case 0:
        var res = this.beacons.array[0].kind.0;
        if (this.beacons.length <= 0) {
        }
        if (this.beacons.length <= 0) {
        }
        if (!this.beacons.array[0].discovered) {
          // get_game@8357
          // displayResource@12247
          this.get_game().discovery.displayResource(res);
          if (this.beacons.length <= 0) {
          }
          // refreshDiscovered@25133
          this.beacons.array[0].refreshDiscovered();
          // reveal@25093
          this.reveal();
        }
      case 1:
        var poi = this.beacons.array[0].kind.0;
        if (this.beacons.length <= 0) {
        }
        if (this.beacons.array[0].discovered) {
          if (!this.discoveredPrevUpdate) {
            // reveal@25093
            this.reveal();
          }
        }
    }
    if (this.beacons.length <= 0) {
    }
    this.discoveredPrevUpdate = this.beacons.array[0].discovered;
    if (!this.following) {
      this.maskingAlpha = this.radar.maskingAlpha;
    }
    if (this.following) {
      if (this.beacons.length <= 0) {
      }
      // hasResourceFlag@25124
    }
    var isAtRange = if (this.beacons.array[0].hasResourceFlag(0)) {
      true;
    } else {
      false;
    };
    if (this.beacons.length <= 0) {
    }
    if (this.beacons.array[0].kind.constructorIndex == 3) {
      var b = this.beacons.array[0].kind.0;
      isAtRange = if (!isAtRange) {
        if (b.hud != null) {
        }
        null;
      } else {
        true;
      };
    }
    var speed = if (isAtRange) {
      dt * ui.comp.$Hud.FADE_OUT_SPEED;
    } else {
      dt * ui.comp.$Hud.FADE_IN_SPEED;
    };
    if (isAtRange) {
    }
    if (this.proximityAlpha != 1) {
    }
    if (1 > 0) {
    }
    this.proximityAlpha = this.proximityAlpha + speed - speed;
    if (this.beacons.length <= 0) {
    }
    // isTargeted@25123
    if (this.beacons.array[0].isTargeted()) {
    }
    if (this.selectAlpha != 1) {
    }
    if (1 > 0) {
    }
    this.selectAlpha = this.selectAlpha + speed - speed;
    if (this.isFadingOut) {
    }
    this.mainAlpha = this.mainAlpha - dt / $Const.ResourceRadarIconFadeOutSpeed;
    this.mainAlpha = this.mainAlpha + dt / $Const.ResourceRadarIconFadeInSpeed;
    if (this.following) {
    }
    this.followLerp = this.followLerp + -reg33 / $Const.ResourceRadarIconStickSpeed;
    if (this.beacons.length > 1) {
    }
    this.cursorLabel.alpha = this.followLerp;
    // math_sin@16701
    var angleAlpha = math_sin(k * 3.141592653589793);
    var realLerp = angleAlpha;
    realLerp = this.followLerp;
    this.alpha = realLerp * this.mainAlpha * this.maskingAlpha * this.proximityAlpha * this.selectAlpha;
    this.alpha = this.alpha * this.distAlpha * realLerp + this.followLerp * 1 - this.distAlpha * realLerp;
    if (this.arrow.visible) {
      this.arrow.alpha = this.alpha;
    }
    if (this.beacons.length <= 0) {
    }
    if (this.beacons.array[0].kind.constructorIndex == 0) {
      this.alpha = this.alpha * 0.7;
    }
    this.popoutScale = this.popoutScale - reg33 / ui.win.ship.$RadarCursor.popoutScaleSpeed;
    var distScale = 1;
    var scaleMin = $Const.ResourceRadarMinScale * this.radar.activeDistance;
    var scaleMax = $Const.ResourceRadarMaxScale * this.radar.activeDistance;
    if (this.beacons.length <= 0) {
    }
    var minDist = this.beacons.array[0].shipDist;
    if (this.beacons.length > 1) {
      while (this.beacons.length > 0) {
        if (this.beacons.length <= 0) {
          var d = null;
        }
        d = this.beacons.array[0];
        0++;
        minDist = d.shipDist;
      }
    }
    distScale = 0.5 + 0.5 * 1 - minDist - scaleMin / scaleMax - scaleMin;
    if (this.beacons.length <= 0) {
    }
    // hasResourceFlag@25124
    var showAtDistance = this.beacons.array[0].hasResourceFlag(2);
    if (showAtDistance) {
      distScale = 1;
      // set_visible@3102
      if (this.distanceLabel.visible) {
        if (this.beacons.length <= 0) {
        }
        // hasResourceFlag@25124
        var useProximityRadar = this.beacons.array[0].hasResourceFlag(4);
        if (useProximityRadar) {
        }
        // fmtDistance@514
        // __add__@21
        // set_text@8414
      }
    } else {
      // set_visible@3102
    }
    // setIconScale@25099
    this.cursorIcon.setIconScale(distScale);
    if (this.beacons.length <= 0) {
    }
    // getPlanet@25122
    // isOfType@387
    if (isOfType(this.beacons.array[0].getPlanet(), ent.$Asteroid)) {
      this.followLerp = 1;
    }
    if (this.followLerp != 0) {
      // updateFollow@25096
      this.updateFollow();
    }
    // getScreenX@25081
    // getIconPos@25045
    var uiPos = this.radar.getIconPos(this.getScreenX(null));
    var px = uiPos.x + this.followLerp * this.followPos.x - uiPos.x;
    var py = uiPos.y + this.followLerp * this.followPos.y - uiPos.y;
    this.posChanged = true;
    this.x = px;
    // getProperties@8284
    this.posChanged = true;
    this.y = py - this.getProperties(this.cursorLabel).offsetY + this.cursorLabel.font.lineHeight / 2 * this.followLerp;
    if (this.beacons.length <= 0) {
    }
    var toDiscover = if (this.beacons.array[0].kind.constructorIndex == 1) {
      poi = this.beacons.array[0].kind.0;
      // get_game@8357
      // isPOIDiscovered@11326
      !this.get_game().me.progress.isPOIDiscovered(poi.planet, poi.index);
    } else {
      false;
    };
    // toggleClass@3797
    this.dom.toggleClass("todiscover", toDiscover);
    // updateVisibility@25095
    this.updateVisibility(k);
    if (this.visible) {
      // updateMiningTierStyle@25085
      this.updateMiningTierStyle();
    }
  }
}

class ui.win.ship.RadarIcon extends ui.comp.Element {
  var blinkIntensity: Float;
  var iconPivot: h2d.Object;
  var icon: ui.comp.BeaconIcon;
  static var ref: domkit.CompRadarIcon;

  static function __constructor__(parent: ui.win.ship.RadarIcon, _: h2d.Object) {
    this.blinkIntensity = 1;
    // __constructor__@8666
    __constructor__(this, parent);
    this.iconPivot = null;
    this.icon = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("radar-icon", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("radar-icon", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "iconPivot";
    new dynobj@10325()["id"] = "iconPivot";
    // createNew@3842
    var tmp1 = createNew("object", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.iconPivot = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("beacon-icon", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icon"});
    this.icon = tmp2.obj;
  }

  function setIconScale(_: Float) {
    this.iconPivot.posChanged = true;
    this.iconPivot.scaleX = v;
    this.iconPivot.posChanged = true;
    this.iconPivot.scaleY = v;
  }

  function set(discovered: other, _: Bool) {
    // set_discovered@8704
    // set_kind@8701
    // set_large@8703
  }

  function blink() {
    this.blinkIntensity = 3;
    if (this.filter == null) {
      // set_filter@3095
    }
  }

  function sync(_: h2d.RenderContext) {
    this.blinkIntensity = this.blinkIntensity - ctx.elapsedTime * 5;
    this.blinkIntensity = 1;
    // set_filter@3095
    // check@14
    var tone = if (h2d.filter.$ToneMapping.check(this.filter)) {
      this.filter;
    } else {
      null;
    };
    if (tone != null) {
      // set_gamma@26159
    }
    // sync@8661
    this.sync(ctx);
  }
}

// <failed to decompile class ui.win.ship.BeaconData>

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.RadarArrow {
  return new ui.win.ship.RadarArrow@17957(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.RadarBlip {
  return new ui.win.ship.RadarBlip@17964(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.RadarCursor {
  return new ui.win.ship.RadarCursor@17971(args.array(0), args.array(1), args.array(2), args.array(3), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.RadarIcon {
  return new ui.win.ship.RadarIcon@17973(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(sb: h3d.VectorImpl, _: ent.SpaceBase): Bool {
  if (reg1.abandonedTime <= 0) {
    // isInEffectiveRadius@17157
  }
  if (reg1.isInEffectiveRadius(sb)) {
  }
  return false;
}

static function <none>(sb: h3d.VectorImpl, _: ent.SpaceBase): Bool {
  if (reg1.abandonedTime <= 0) {
    // isInEffectiveRadius@17157
  }
  if (reg1.isInEffectiveRadius(sb)) {
  }
  return false;
}

static function <none>(c1: ui.win.ship.ResourceRadar, c2: ui.win.ship.RadarCursor, _: ui.win.ship.RadarCursor) {
  // merge@25082
  c2.merge(reg2);
  // removeCursor@25038
  c1.removeCursor(reg2);
}

static function <none>(c1: ui.win.ship.ResourceRadar, beacon: ui.win.ship.RadarCursor, _: ui.win.ship.BeaconData) {
  // removeBeacon@25083
  beacon.removeBeacon(reg2);
  // addCursor@25037
  c1.addCursor(reg2, null);
}

