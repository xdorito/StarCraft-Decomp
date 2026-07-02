// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.$SpaceObject extends hl.Class {
  var __clid: Int;

  dynamic function doSerialize(__this: ent.SpaceObject) {
    if (__this.planet == null) {
    } else {
      if (__this.planet. == null) {
        __this.planet. = __this.planet;
      }
    }
    __ctx.input(__this.planet);
    // addString@5139
    __ctx.addString(__this.soKind);
  }

  dynamic function __constructor__(_: shiro.db.State) {
    // __constructor__@11783
    __constructor__(this, parentState);
    // getClass@15771
    if (getClass(this) == ent.$SpaceObject) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doUnserialize(__this: ent.SpaceObject) {
    // set_planet@5511
    // getString@5142
    var v0 = __ctx.getString();
    // set_soKind@5482
  }
}

class ent.SpaceObject extends ent.Entity {
  var planet: ent.Planet;
  var soKind: <none>;
  var soInf: other;
  static var __clid: Int;

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.SpaceObject) {
    if (__this.planet == null) {
    } else {
      if (__this.planet. == null) {
        __this.planet. = __this.planet;
      }
    }
    __ctx.input(__this.planet);
    // addString@5139
    __ctx.addString(__this.soKind);
  }

  static function __constructor__(parentState: ent.SpaceObject, _: shiro.db.State) {
    // __constructor__@11783
    __constructor__(this, parentState);
    // getClass@15771
    if (getClass(this) == ent.$SpaceObject) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.SpaceObject) {
    // set_planet@5511
    // getString@5142
    var v0 = __ctx.getString();
    // set_soKind@5482
  }

  function set_soKind(_: <none>): <none> {
    if (this.soKind != r) {
      // networkSetBit@5031
      this.networkSetBit(6);
    }
    this.soKind = r;
    if (r != null) {
    }
    // get@532
    this.soInf = $Data.spaceObject.byId.get("Empty");
    return reg4;
  }

  function get_system(): ent.System {
    if (this.planet != null) {
      // get_system@5483
      this._system = this.planet.get_system();
    }
    // get_system@5358
    return this.get_system();
  }

  function getName(): <none> {
    // getClass@15771
    // getClassName@15770
    // split@7
    // pop@63
    // toLowerCase@1
    // __add__@21
    return "unknown-" + getClassName(getClass(this)).split(".").pop().toLowerCase();
  }

  function debugGetName(): <none> {
    try {
      return this.getName();
    }
    if (true) {
      return "<getName_failed>";
    }
    throw [missing expr]
  }

  function toString(): <none> {
    // toString@5093
    // __add__@21
    // __add__@21
    // __add__@21
    return this.toString() + "(" + this.debugGetName() + ")";
  }

  function getMassInfo(_: ent.Unit): other {
    return null;
  }

  function networkAllow(propId: Int, client: Int, _: other): Bool {
    if (op != 1) {
    }
    if (op == 0) {
      return this.allowAccess(client);
    }
    // networkAllow@5006
    return this.networkAllow(op, propId, client);
  }

  function playerVisibility(from: other, _: st.Player): Bool {
    if (group == [unknown enum variant]) {
      return this.allowAccess(from);
    }
    // playerVisibility@5071
    return this.playerVisibility(group, from);
  }

  function allowAccess(_: st.Player): Bool {
    return false;
  }

  function getNearCapsules(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var capsules = <none>(alloc_array([missing expr], 0));
    if (this.get_system().capsules == null) {
    }
    while (this.get_system().capsules.array.length > 0) {
      reg10++;
      if (this.get_system().capsules.array.length <= 0) {
        var c = null;
      }
      c = this.get_system().capsules.array.array[0];
      // push@64
    }
    return capsules;
  }

  function setOrbit(lat: ent.Planet, lon: other, alt: other, _: other) {
    lat = if (lat == null) {
      0;
    } else {
      lat;
    };
    lon = if (lon == null) {
      0;
    } else {
      lon;
    };
    alt = if (alt == null) {
      -1;
    } else {
      alt;
    };
    if (planet == null) {
      return;
    }
    // getSize@7218
    alt = planet.getSize();
    // math_sin@16701
    // math_cos@16700
    // math_sin@16701
    // math_sin@16701
    // math_cos@16700
  }

  function orbitToPosition(lon: Float, distance: Float, _: Float): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x + distance * [missing expr] * [missing expr], this.y + distance * [missing expr] * [missing expr], this.z + distance * [missing expr]);
  }

  function coordToPosition(_: other): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x + coords.alt * [missing expr] * [missing expr], this.y + coords.alt * [missing expr] * [missing expr], this.z + coords.alt * [missing expr]);
  }

  function getOrbitCoordinates(_: ent.Entity): other {
    // rawDistance@5420
    var depth = obj.rawDistance(this);
    return {alt: 0, lat: 0, lon: 0};
    // math_acos@16705
    // math_atan2@16707
    return {alt: depth, lat: math_acos(obj.z - this.z / depth), lon: math_atan2(obj.y - this.y, obj.x - this.x)};
  }

  function toCoordinates(depth: h3d.VectorImpl, _: Float): other {
    return {alt: 0, lat: 0, lon: 0};
    // math_acos@16705
    // math_atan2@16707
    return {alt: depth, lat: math_acos(pos.z - this.z / depth), lon: math_atan2(pos.y - this.y, pos.x - this.x)};
  }

  function getOrbitCoordinatesFromPos(_: h3d.VectorImpl): other {
    // math_sqrt@15808
    var depth = math_sqrt(pos.x - this.x * pos.x - this.x + pos.y - this.y * pos.y - this.y + pos.z - this.z * pos.z - this.z);
    return {alt: 0, lat: 0, lon: 0};
    // math_acos@16705
    // math_atan2@16707
    return {alt: depth, lat: math_acos(pos.z - this.z / depth), lon: math_atan2(pos.y - this.y, pos.x - this.x)};
  }

  function getOrbitOrientation(up: ent.MovingObject, _: h3d.VectorImpl): h3d.VectorImpl {
    if (up == null) {
      if (obj.cinematicSystem != null) {
      }
      if (obj.currentSystem != this.get_system()) {
        if (obj.cinematicSystem != null) {
        }
        if (obj.cinematicSystem != null) {
        }
        if (obj.cinematicSystem != null) {
        }
      }
    } else {
      // math_sqrt@15808
    }
    var pos = new h3d.VectorImpl@664(obj.currentSystem.x - this.get_system().x - this.x * 1 / math_sqrt(0), obj.currentSystem.y - this.get_system().y - this.y * 1 / math_sqrt(0), obj.currentSystem.z - this.get_system().z - this.z * 1 / math_sqrt(0));
    pos = up;
    var _this.x = obj.rotateX;
    var _this.y = obj.rotateY;
    var _this.z = obj.rotateZ;
    _this.x = _this.x + pos.x * 10;
    _this.y = _this.y + pos.y * 10;
    _this.z = _this.z + pos.z * 10;
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(0);
    _this.y = _this.y * 1 / math_sqrt(0);
    _this.z = _this.z * 1 / math_sqrt(0);
    var k = 0.001;
    while (true) {
      if (pos.x * _this.x + pos.y * _this.y + pos.z * _this.z <= 0.9999999999) {
        break;
      }
      // srand@20919
      _this.x = _this.x + obj.rotateUpX * k + srand(k);
      // srand@20919
      _this.y = _this.y + obj.rotateUpY * reg16 + srand(reg16);
      // srand@20919
      _this.x = _this.x + obj.rotateUpZ * reg23 + srand(reg23);
      // math_sqrt@15808
      _this.x = _this.x * 1 / math_sqrt(0);
      _this.y = _this.y * 1 / math_sqrt(0);
      _this.z = _this.z * 1 / math_sqrt(0);
      k = reg27 * 1.1;
    }
    // math_sqrt@15808
    _this.x = pos.y * _this.z - pos.z * _this.y * 1 / math_sqrt(0);
    _this.y = pos.z * _this.x - pos.x * _this.z * 1 / math_sqrt(0);
    _this.z = pos.x * _this.y - pos.y * _this.x * 1 / math_sqrt(0);
    // math_sqrt@15808
    var newDir = new h3d.VectorImpl@664(_this.y * pos.z - _this.z * pos.y * 1 / math_sqrt(0), _this.z * pos.x - _this.x * pos.z * 1 / math_sqrt(0), _this.x * pos.y - _this.y * pos.x * 1 / math_sqrt(0));
    return newDir;
  }

  function getLocalUp(): h3d.VectorImpl {
    if (this.planet != null) {
      if (!this.planet.<field92>()) {
      } else {
        // math_sqrt@15808
      }
      return new h3d.VectorImpl@664(this.x - this.planet.x * 1 / math_sqrt(0), this.y - this.planet.y * 1 / math_sqrt(0), this.z - this.planet.z * 1 / math_sqrt(0));
    }
    return new h3d.VectorImpl@664(0, 0, 1);
  }

  function isOrbiting(): Bool {
    if (this.planet != null) {
    }
    if (!this.planet.<field92>()) {
    }
    return false;
  }

  function isLowOrbit(): Bool {
    if (this.planet != null) {
      // rawDistance@5420
      // getOrbitSize@7220
    }
    return false;
  }

  function getAltitude(): other {
    if (this.planet == null) {
      return null;
    }
    var waterLevel = 0;
    // hasWater@7234
    if (this.planet.hasWater()) {
      if (this.planet.planetObj != null) {
      }
      if (null != null) {
        // getLevel@7811
      }
      if (null != null) {
      }
      waterLevel = 0;
    }
    // rawDistance@5420
    // getSize@7218
    return this.rawDistance(this.planet) - this.planet.getSize() - waterLevel;
  }

  function getHighOrbitRatio(): Float {
    if (this.planet != null) {
    }
    if (this.planet.<field92>()) {
      return 1;
    }
    // getOrbitSize@7220
    var low = this.planet.getOrbitSize([unknown enum variant]);
    // getOrbitSize@7220
    var high = this.planet.getOrbitSize([unknown enum variant]);
    // rawDistance@5420
    var altitude = this.rawDistance(this.planet);
    return 0;
    return 1;
    return altitude - low / high - low;
  }

  function getCLID(): Int {
    return ent.$SpaceObject.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5448
    this.serialize(__ctx);
    // doSerialize@5520
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5449
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.$SpaceObject.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5450
    this.markReferences(mark, from);
    if (this.planet != null) {
      this.planet.__bits1(mark, from);
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5451
    this.clearReferences(mark);
    if (this.planet != null) {
      if (this.planet.__mark && -2147483648 != 0) {
        // set_planet@5511
      } else {
        this.planet.__bits2(mark);
      }
    }
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5453
    this.unserialize(__ctx);
    // doUnserialize@5521
    doUnserialize(__ctx, this);
  }

  function __net_mark_planet(_: ent.Planet): ent.Planet {
    if (this.planet != v) {
      // networkSetBit@5031
      this.networkSetBit(5);
    }
    return v;
  }

  function set_planet(_: ent.Planet): ent.Planet {
    if (this.planet != v) {
      // networkSetBit@5031
      this.networkSetBit(5);
    }
    this.planet = v;
    return v;
  }

  function get_networkPropPlanet(): Int {
    return 5;
  }

  function __net_mark_soKind(_: <none>): <none> {
    if (this.soKind != v) {
      // networkSetBit@5031
      this.networkSetBit(6);
    }
    return v;
  }

  function get_networkPropSoKind(): Int {
    return 6;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@5462
        this.networkSetBitCond(b);
      case 5:
        // networkSetBit@5031
        this.networkSetBit(5);
      case 6:
        // networkSetBit@5031
        this.networkSetBit(6);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5463
    this.networkFlush(ctx);
    if (b1 && 32 != 0) {
      if (this.planet == null) {
      } else {
        if (this.planet. == null) {
          this.planet. = this.planet;
        }
      }
      ctx.input(this.planet);
    }
    if (b1 && 64 != 0) {
      // addString@5139
      ctx.addString(this.soKind);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5464
    this.networkSync(ctx);
    if (this.__bits1 && 32 != 0) {
      this.__host.isSyncingProperty = 5;
      // set_planet@5511
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 64 != 0) {
      this.__host.isSyncingProperty = 6;
      // getString@5142
      var v0 = ctx.getString();
      // set_soKind@5482
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5465
    var mask = this.getVisibilityMask(groups) || 96;
    return mask;
  }

  function networkGetName(isRPC: Int, _: other): <none> {
    isRPC = if (isRPC == null) {
      false;
    } else {
      isRPC;
    };
    if (isRPC) {
    }
    if (5 > id) {
      // networkGetName@5467
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "planet";
        return "soKind";
    }
  }
}

