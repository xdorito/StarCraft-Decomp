// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.PersonaSystems extends st.State {
  var persona: ent.Persona;
  var incomingRadioactivity: Float;
  var takingRadioactivityDamage: Bool;
  var takingHeatDamage: Bool;
  var takingColdDamage: Bool;
  var incomingHeat: Float;
  var _empty: Bool;
  var underwaterDamageCooldown: Float;
  static var getMaximumRadioactiveResourceReachDistanceSq_initialized: Bool;
  static var getMaximumRadioactiveResourceReachDistanceSq_cachedValue: Float;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.PersonaSystems) {
    if (!__ctx.forSave) {
      reg6++;
      __ctx.inPos = reg6;
      // get@351
      if (__ctx.input.get(__ctx.inPos) != 0) {
      }
      // set_takingRadioactivityDamage@10439
    }
    if (!__ctx.forSave) {
      reg6++;
      __ctx.inPos = reg6;
      // get@351
      if (__ctx.input.get(__ctx.inPos) != 0) {
      }
      // set_takingHeatDamage@10442
    }
    if (!__ctx.forSave) {
      reg6++;
      __ctx.inPos = reg6;
      // get@351
      if (__ctx.input.get(__ctx.inPos) != 0) {
      }
      // set_takingColdDamage@10445
    }
    if (!__ctx.forSave) {
      // getFloat@358
      __ctx.inPos = __ctx.inPos + 4;
      // set_incomingHeat@10448
    }
    reg6++;
    __ctx.inPos = reg6;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set__empty@10451
  }

  static function getMaximumRadioactiveResourceReachDistanceSq(clearCache: other): Float {
    clearCache = if (clearCache == null) {
      false;
    } else {
      clearCache;
    };
    if (st.$PersonaSystems.getMaximumRadioactiveResourceReachDistanceSq_initialized) {
    }
    if (clearCache) {
      var maxMaxRad = 0;
      while ($Data.resource.all.length > 0) {
        reg10++;
        if ($Data.resource.all.length <= 0) {
          var res = null;
        }
        res = $Data.resource.all.array[0];
        if (res.props.maxRadioactivity != null) {
          var maxRad = res.props.maxRadioactivity;
        }
        maxRad = 0;
        if (maxMaxRad <= maxRad) {
          maxMaxRad = maxRad;
        }
      }
      var attenutation = $Const.RadioactivityAttenuation;
      var zeroDistanceSq = maxMaxRad / attenutation;
      st.$PersonaSystems.getMaximumRadioactiveResourceReachDistanceSq_cachedValue = zeroDistanceSq;
      st.$PersonaSystems.getMaximumRadioactiveResourceReachDistanceSq_initialized = true;
    }
    return st.$PersonaSystems.getMaximumRadioactiveResourceReachDistanceSq_cachedValue;
  }

  static function __constructor__(persona: st.PersonaSystems, _: ent.Persona) {
    this.incomingRadioactivity = -1;
    // __constructor__@5334
    __constructor__(this, persona);
    this.persona = persona;
    // getClass@15771
    if (getClass(this) == st.$PersonaSystems) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.PersonaSystems) {
    if (!__ctx.forSave) {
      // addBool@5126
      __ctx.addBool(__this.takingRadioactivityDamage);
    }
    if (!__ctx.forSave) {
      // addBool@5126
      __ctx.addBool(__this.takingHeatDamage);
    }
    if (!__ctx.forSave) {
      // addBool@5126
      __ctx.addBool(__this.takingColdDamage);
    }
    if (!__ctx.forSave) {
      // addFloat@5124
      __ctx.addFloat(__this.incomingHeat);
    }
    // addBool@5126
    __ctx.addBool(__this._empty);
  }

  function initData() {
    this.persona = this.parentState;
  }

  function onCdbReload() {
    // getMaximumRadioactiveResourceReachDistanceSq@10463
  }

  function networkAllow(propId: Int, client: Int, _: other): Bool {
    // networkAllow@10052
    return this.persona.networkAllow(op, propId, client);
  }

  function clientRegularUpdate(_: Float) {
    // clientUpdateRadioactivity@10422
    this.clientUpdateRadioactivity();
    // clientUpdateUnderwater@10430
    this.clientUpdateUnderwater(dt);
  }

  function hasServerRegularUpdate(): Bool {
    return true;
  }

  function serverRegularUpdate(_: Float) {
    // serverUpdateRadioactivity@10424
    this.serverUpdateRadioactivity(dt);
    // serverUpdateTemperature@10427
    this.serverUpdateTemperature(dt);
  }

  function absorbHazardWithEquipment(incomingHazard: <none>, hazardToItemDamage: Float, dt: Float, _: Float): Float {
    // closure : <none>@41693
    if (protectKind.<none> == null) {
    } else {
      // closure : <none>@41694
    }
    // filter@21152
    var protectiveEquipments = filter(this.persona.equipmentPreset, protectKind.<none>.<none>);
    // alloc_bytes@14396
    // allocF64@57
    var weights = allocF64(alloc_bytes(0), 0);
    var totalHazardProtection = 0;
    while (protectiveEquipments.length > 0) {
      if (protectiveEquipments.length <= 0) {
        var e = null;
      }
      e = protectiveEquipments.array[0];
      0++;
      // getAttribute@10521
      var protection = e.getAttribute(protectKind, null, null);
      totalHazardProtection = totalHazardProtection + protection;
      // push@166
    }
    while (weights.length > 0) {
      if (weights.length <= 0) {
        var w = 0;
      }
      w = weights.bytes[0 << 3];
      var i = 0;
      i++;
      if (reg27.length <= i) {
        // __expand@196
        reg27.__expand(i);
      }
      reg27.bytes[i << 3] = w / totalHazardProtection;
    }
    var absorbedHazard = totalHazardProtection;
    absorbedHazard = incomingHazard;
    var damageToDistribute = absorbedHazard * hazardToItemDamage * dt;
    while (protectiveEquipments.length > 0) {
      if (protectiveEquipments.length <= 0) {
        e = null;
      }
      e = protectiveEquipments.array[0];
      i = 0;
      i++;
      if (reg27.length <= i) {
      }
      // damage@10514
      // isDestroyed@10513
      if (e.isDestroyed()) {
        // remove@74
        if (this.persona.equipmentPreset.array.remove(e)) {
          if (e != null) {
            // unbindHost@10498
            e.unbindHost();
          }
          if (this.persona.equipmentPreset.obj != null) {
          }
        }
      }
    }
    var filteredHazard = absorbedHazard - absorbedHazard;
    return filteredHazard;
  }

  function getFirstProtectionToBeDepleted(_: <none>): st.ItemInstance {
    // closure : <none>@41695
    if (protectKind.<none> == null) {
    } else {
      // closure : <none>@41694
    }
    // filter@21152
    var protectiveEquipments = filter(this.persona.equipmentPreset, protectKind.<none>.<none>);
    if (protectiveEquipments.length == 0) {
      return null;
    }
    var i = null;
    while (protectiveEquipments.length > 0) {
      if (protectiveEquipments.length <= 0) {
      }
      0++;
      if (null != null) {
        if (!null(protectiveEquipments.array[0])) {
          continue;
        }
      }
      // getAttribute@10521
      // getRemainingDurability@10501
    }
    return protectiveEquipments.array[0];
  }

  function getIncomingRadioactivity(): Float {
    return this.incomingRadioactivity;
  }

  function computeRadioactivity(): Float {
    var timeBefore = sys_time();
    var totalRad = 0;
    var planetRad = 0;
    var itemsRad = 0;
    var resRad = 0;
    var resEvaluatedCount = -1;
    var resRadCountInRange = 0;
    // getMaximumRadioactiveResourceReachDistanceSq@10463
    var fetchDistanceSq = getMaximumRadioactiveResourceReachDistanceSq(null);
    var player = this.persona.player;
    var planet = if (player.currentShip != null) {
      player.currentShip.planet;
    } else {
      // getCurrentPlanet@10092
      player.persona.getCurrentPlanet();
    };
    if (planet != null) {
      var radAttenuationConstant = $Const.RadioactivityAttenuation;
      if (player.currentShip != null) {
      }
      var _this.x = this.persona.x;
      var _this.y = this.persona.y;
      var _this.z = this.persona.z;
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        // thrown@23
        throw thrown("Calling client-only API on server")
      }
      if (planet.res.clientResources != null) {
      }
      if (planet.res.resources == null) {
        // alloc_array@333
        // <none>@334
      }
      resEvaluatedCount = planet.res.clientResources.length;
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        // thrown@23
        throw thrown("Calling client-only API on server")
      }
      if (planet.res.clientResources != null) {
      }
      if (planet.res.resources == null) {
        // alloc_array@333
        // <none>@334
      }
      while (planet.res.clientResources.length > 0) {
        if (planet.res.clientResources.length <= 0) {
          var resource = null;
        }
        resource = planet.res.clientResources.array[0];
        0++;
        var ds = resource.x - _this.x * resource.x - _this.x + resource.y - _this.y * resource.y - _this.y + resource.z - _this.z * resource.z - _this.z;
        if (resource.inf.props.maxRadioactivity != null) {
          var maxRad = resource.inf.props.maxRadioactivity;
        }
        maxRad = 0;
        var rad = 0;
        rad = maxRad - radAttenuationConstant * ds;
        resRad = resRad + rad;
        resEvaluatedCount++;
      }
      totalRad = totalRad + resRad;
      // getRadioactivityBackground@7237
      planetRad = planet.getRadioactivityBackground();
      totalRad = totalRad + planetRad;
    }
    var itc = new haxe.iterators.ArrayIterator@8845(planet.res.clientResources);
    while (itc.hasNext()) {
      itc = itc.next();
      var singleItemRad = itc.it.<field9>("Radioactivity", null, null);
      rad = itc.count * singleItemRad;
      itemsRad = itemsRad + rad;
    }
    totalRad = totalRad + itemsRad;
    var timeSpent = sys_time() - timeBefore;
    return totalRad;
  }

  function clientUpdateRadioactivity() {
    // computeRadioactivity@10421
    var localRad = this.computeRadioactivity();
    if (localRad == this.incomingRadioactivity) {
      return;
    }
    this.incomingRadioactivity = localRad;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.persona == this.persona) {
      // rpcSetIncomingRadioactivity@10454
      this.rpcSetIncomingRadioactivity(localRad);
    }
  }

  function rpcSetIncomingRadioactivity__impl(_: Float) {
    this.incomingRadioactivity = rad;
  }

  function serverUpdateRadioactivity(_: Float) {
    var takingDamage = false;
    // canTakeRadioactivityDamage@10425
    if (this.canTakeRadioactivityDamage()) {
      // absorbHazardWithEquipment@10418
      var filteredRad = absorbHazardWithEquipment(this, "RadioactivityProtection", this.incomingRadioactivity, $Const.RadioactivityToDurability, dt);
    }
    var damage = filteredRad * $Const.RadioactivityToHealth * dt;
    // takeDamages@10022
    this.persona.takeDamages(damage);
    takingDamage = false;
    // set_takingRadioactivityDamage@10439
  }

  function canTakeRadioactivityDamage(): Bool {
    // isInStation@10081
    return !this.persona.isInStation(null);
  }

  function getRadDepletionRate(_: st.ItemInstance): Float {
    // getAttribute@10521
    var protection = eq.getAttribute("RadioactivityProtection", 0, null);
    // getRemainingDurability@10501
    return protection / eq.getRemainingDurability();
  }

  function serverUpdateTemperature(_: Float) {
    var p = if (this.persona.location.constructorIndex == 2) {
      this.persona.location.0;
    } else {
      null;
    };
    if (planet == null) {
      // set_takingColdDamage@10445
      // set_takingHeatDamage@10442
      return;
    }
    // getOrbitCoordinates@5495
    var coord = planet.getOrbitCoordinates(this.persona);
    // getTemperature@7232
    var temp = planet.getTemperature(coord.lat, coord.lon, coord.alt) + this.incomingHeat;
    var baseColdProtection = $Const.PersonaBaseColdProtection;
    var baseHeatProtection = $Const.PersonaBaseHeatProtection;
    var coldDamage = false;
    var heatDamage = false;
    // absorbHazardWithEquipment@10418
    var filteredCold = absorbHazardWithEquipment(this, "ColdProtection", baseColdProtection - temp, $Const.HeatToDurability, dt);
    // takeDamages@10022
    this.persona.takeDamages(filteredCold * $Const.PersonaTemperatureToDamage * dt);
    coldDamage = true;
    // absorbHazardWithEquipment@10418
    var filteredHeat = absorbHazardWithEquipment(this, "HeatProtection", temp - baseHeatProtection, $Const.HeatToDurability, dt);
    // takeDamages@10022
    this.persona.takeDamages(filteredHeat * $Const.PersonaTemperatureToDamage * dt);
    heatDamage = true;
    // set_takingColdDamage@10445
    // set_takingHeatDamage@10442
  }

  function setIncomingHeat__impl(_: Float) {
    // set_incomingHeat@10448
  }

  function isUnderwater(): Bool {
    var personaHeight = 1.75;
    if (this.persona.location.constructorIndex == 2) {
      var p = this.persona.location.0;
      // isUnderwater@23398
      return isUnderwater(new h3d.VectorImpl@664(this.persona.x, this.persona.y, this.persona.z), p, -personaHeight);
    }
    return false;
  }

  function clientUpdateUnderwater(_: Float) {
    // isUnderwater@10429
    if (this.isUnderwater()) {
      this.underwaterDamageCooldown = this.underwaterDamageCooldown - dt;
      this.underwaterDamageCooldown = $Const.PersonaUnderwaterDamageCooldown;
      // takeDamages@10022
      this.persona.takeDamages($Const.PersonaUnderwaterDamage);
    } else {
      this.underwaterDamageCooldown = $Const.PersonaUnderwaterDamageCooldown;
    }
  }

  function getCLID(): Int {
    return st.$PersonaSystems.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@10464
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5040
    var schema = this.getSerializeSchema(true);
    if (!true) {
      // push@64
      // push@64
    }
    if (!true) {
      // push@64
      // push@64
    }
    if (!true) {
      // push@64
      // push@64
    }
    if (!true) {
      // push@64
      // push@64
    }
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(st.$PersonaSystems.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5042
    this.clearReferences(mark);
  }

  function unserializeInit() {
    // unserializeInit@4996
    this.unserializeInit();
    this.incomingRadioactivity = -1;
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@10465
    doUnserialize(__ctx, this);
  }

  function __net_mark_takingRadioactivityDamage(_: Bool): Bool {
    if (this.takingRadioactivityDamage != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    return v;
  }

  function set_takingRadioactivityDamage(_: Bool): Bool {
    if (this.takingRadioactivityDamage != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    this.takingRadioactivityDamage = v;
    return v;
  }

  function get_networkPropTakingRadioactivityDamage(): Int {
    return 1;
  }

  function __net_mark_takingHeatDamage(_: Bool): Bool {
    if (this.takingHeatDamage != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    return v;
  }

  function set_takingHeatDamage(_: Bool): Bool {
    if (this.takingHeatDamage != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    this.takingHeatDamage = v;
    return v;
  }

  function get_networkPropTakingHeatDamage(): Int {
    return 2;
  }

  function __net_mark_takingColdDamage(_: Bool): Bool {
    if (this.takingColdDamage != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    return v;
  }

  function set_takingColdDamage(_: Bool): Bool {
    if (this.takingColdDamage != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    this.takingColdDamage = v;
    return v;
  }

  function get_networkPropTakingColdDamage(): Int {
    return 3;
  }

  function __net_mark_incomingHeat(_: Float): Float {
    if (this.incomingHeat != v) {
      // networkSetBit@5031
      this.networkSetBit(4);
    }
    return v;
  }

  function set_incomingHeat(_: Float): Float {
    if (this.incomingHeat != v) {
      // networkSetBit@5031
      this.networkSetBit(4);
    }
    this.incomingHeat = v;
    return v;
  }

  function get_networkPropIncomingHeat(): Int {
    return 4;
  }

  function __net_mark__empty(_: Bool): Bool {
    if (this._empty != v) {
      // networkSetBit@5031
      this.networkSetBit(5);
    }
    return v;
  }

  function set__empty(_: Bool): Bool {
    if (this._empty != v) {
      // networkSetBit@5031
      this.networkSetBit(5);
    }
    this._empty = v;
    return v;
  }

  function get_networkProp_empty(): Int {
    return 5;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@5046
        this.networkSetBitCond(b);
      case 1:
        // networkSetBit@5031
        this.networkSetBit(1);
      case 2:
        // networkSetBit@5031
        this.networkSetBit(2);
      case 3:
        // networkSetBit@5031
        this.networkSetBit(3);
      case 4:
        // networkSetBit@5031
        this.networkSetBit(4);
      case 5:
        // networkSetBit@5031
        this.networkSetBit(5);
    }
  }

  function rpcSetIncomingRadioactivity(_: Float) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@10414
      if (!this.networkAllow(1, 1, this.__host.self.ownerObject)) {
        // networkGetName@10462
        var fieldName = this.networkGetName(1, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 1);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(rad);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null));
      }
      return;
    }
    // rpcSetIncomingRadioactivity__impl@10423
    this.rpcSetIncomingRadioactivity__impl(rad);
  }

  function setIncomingHeat(_: Float) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@10414
      if (!this.networkAllow(1, 2, this.__host.self.ownerObject)) {
        // networkGetName@10462
        var fieldName = this.networkGetName(2, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 2);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, null)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(heat);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, null));
      }
      return;
    }
    // setIncomingHeat__impl@10428
    this.setIncomingHeat__impl(heat);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
    if (b1 && 2 != 0) {
      // addBool@5126
      ctx.addBool(this.takingRadioactivityDamage);
    }
    if (b1 && 4 != 0) {
      // addBool@5126
      ctx.addBool(this.takingHeatDamage);
    }
    if (b1 && 8 != 0) {
      // addBool@5126
      ctx.addBool(this.takingColdDamage);
    }
    if (b1 && 16 != 0) {
      // addFloat@5124
      ctx.addFloat(this.incomingHeat);
    }
    if (b1 && 32 != 0) {
      // addBool@5126
      ctx.addBool(this._empty);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      reg4++;
      ctx.inPos = reg4;
      // get@351
      if (ctx.input.get(ctx.inPos) != 0) {
      }
      // set_takingRadioactivityDamage@10439
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4 != 0) {
      this.__host.isSyncingProperty = 2;
      reg4++;
      ctx.inPos = reg4;
      // get@351
      if (ctx.input.get(ctx.inPos) != 0) {
      }
      // set_takingHeatDamage@10442
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8 != 0) {
      this.__host.isSyncingProperty = 3;
      reg4++;
      ctx.inPos = reg4;
      // get@351
      if (ctx.input.get(ctx.inPos) != 0) {
      }
      // set_takingColdDamage@10445
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16 != 0) {
      this.__host.isSyncingProperty = 4;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_incomingHeat@10448
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 32 != 0) {
      this.__host.isSyncingProperty = 5;
      reg4++;
      ctx.inPos = reg4;
      // get@351
      if (ctx.input.get(ctx.inPos) != 0) {
      }
      // set__empty@10451
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 62;
    return mask;
  }

  function getNoSaveMask(): other {
    var mask = 0 << 32 || 30 && haxe._Int64.$Int64_Impl_.MASK;
    // getNoSaveMask@5050
    mask = mask || this.getNoSaveMask();
    return mask;
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (1 > __id) {
      // networkRPC@5103
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    switch (__id) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Unknown RPC identifier " + __id)
        var rad = null;
        // getFloat@358
        rad = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@10414
          }
        }
        if (!this.networkAllow(1, 1, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // rpcSetIncomingRadioactivity__impl@10423
        this.rpcSetIncomingRadioactivity__impl(rad);
      case 2:
        var heat = null;
        // getFloat@358
        heat = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@10414
          }
        }
        if (!this.networkAllow(1, 2, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // setIncomingHeat__impl@10428
        this.setIncomingHeat__impl(heat);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    return schema;
  }

  function networkGetName(isRPC: Int, _: other): <none> {
    isRPC = if (isRPC == null) {
      false;
    } else {
      isRPC;
    };
    if (isRPC) {
    }
    if (1 > id) {
      // networkGetName@5105
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "takingRadioactivityDamage";
        return "takingHeatDamage";
        return "takingColdDamage";
        return "incomingHeat";
        return "_empty";
        return "rpcSetIncomingRadioactivity";
        return "setIncomingHeat";
    }
  }
}

static function <none>(e: <none>, _: st.ItemInstance): Bool {
  // hasAttribute@6679
  return reg1.hasAttribute(e);
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(e: <none>, _: st.ItemInstance): Bool {
  // hasAttribute@6679
  return reg1.hasAttribute(e);
}

