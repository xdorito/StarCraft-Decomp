// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.ShipSystems extends st.State {
  var ship: ent.Ship;
  var SYNC_DELAY: Float;
  var lastSync: Float;
  var ftoil: Int;
  var ftoilAdjust: Float;
  var tanks: hxbit.ArrayProxyData;
  var power: Float;
  var powerContributorGroups: hl.types.ArrayObj;
  var heaterPowerGroup: other;
  var radiatorPowerGroup: other;
  var batteryState: other;
  var grossPowerDiff: Float;
  var powerProd: Float;
  var powerConso: Float;
  var powerGained: Float;
  var powerWaste: Float;
  var powerLost: Float;
  var boostConsumption: Float;
  var toolEfficiency: Float;
  var isInLight: Bool;
  var shadowFactor: Float;
  var isSpotLightEnabled: Bool;
  var externalTemperature: Float;
  var heat: Float;
  var heatState: other;
  var heatContributorGroups: hl.types.ArrayObj;
  var engineHeatDissipators: hl.types.ArrayObj;
  var skillHeatFailures: haxe.ds.StringMap;
  var overheatCooldown: Float;
  var coldFactor: Float;
  var heatAlert: ui.win.WarningElement;
  var planetHazardKind: <none>;
  var hazard: Float;
  var crushing: Float;
  var overpressure: Float;
  var lastPressureHitTime: Float;
  var lastUnderwaterTime: other;
  var activeSkills: hl.types.ArrayObj;
  var clientLastSentActiveSkills: hl.types.ArrayObj;
  var prevSum: Float;
  static var updatePressure_regen: Float;
  static var updatePressure__pressure_30147: shiro.debug.GenWatchObj;
  static var updatePressure__overpressure_30206: shiro.debug.GenWatchObj;
  static var updatePressure__crushing_30273: shiro.debug.GenWatchObj;
  static var updateHeat__naturalHeatChange_26304: shiro.debug.GenWatchObj;
  static var updateHeat__rawActiveHeat_26377: shiro.debug.GenWatchObj;
  static var updateHeat__byproductHeatProd_26442: shiro.debug.GenWatchObj;
  static var updateHeat__heatNoCM_26515: shiro.debug.GenWatchObj;
  static var updateHeat__externalTemperature_26570: shiro.debug.GenWatchObj;
  static var updateLights__underwaterFactor_10100: shiro.debug.GenWatchObj;
  static var updateLights__isInLight_10377: shiro.debug.GenWatchObj;
  static var updateLights__shadowFactor_10435: shiro.debug.GenWatchObj;
  static var updateLights___if_ship_planet_isAsteroid_var_light_ship_planet_getSunLight_coord_lat_coord_lon_coord_alt_light_else_Math_NaN_10500: shiro.debug.GenWatchObj;
  static var updateLights__coord_lat_10730: shiro.debug.GenWatchObj;
  static var updateLights__coord_lon_10783: shiro.debug.GenWatchObj;
  static var updateLights__coord_alt_10836: shiro.debug.GenWatchObj;
  static var __clid: Int;

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.ShipSystems) {
    // addInt@5121
    __ctx.addInt(__this.ftoil);
    // addFloat@5124
    __ctx.addFloat(__this.ftoilAdjust);
    if (__this.tanks == null) {
    }
    if (__this.tanks.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.tanks.array.length + 1);
      while (__this.tanks.array.length > 0) {
        if (__this.tanks.array.length <= 0) {
        }
        0++;
        if (__this.tanks.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // serialize@20109
        __this.tanks.array.array[0].serialize(__ctx);
      }
    }
    // addFloat@5124
    __ctx.addFloat(__this.power);
    // addFloat@5124
    __ctx.addFloat(__this.heat);
    // set@533
    __ctx.usedEnums.set("st.HeatState", true);
    // doSerialize@36205
    doSerialize(__ctx, __this.heatState);
    // addFloat@5124
    __ctx.addFloat(__this.crushing);
  }

  static function __constructor__(ship: st.ShipSystems, _: ent.Ship) {
    // alloc_array@333
    // <none>@334
    this.clientLastSentActiveSkills = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.activeSkills = <none>(alloc_array([missing expr], 0));
    this.coldFactor = 0;
    this.heatState = [unknown enum variant];
    this.toolEfficiency = 1;
    this.boostConsumption = 0;
    this.powerLost = 0;
    this.powerWaste = 0;
    this.powerGained = 0;
    this.powerConso = 0;
    this.powerProd = 0;
    this.grossPowerDiff = 0;
    this.batteryState = [unknown enum variant];
    this.ftoilAdjust = 1;
    this.lastSync = 0;
    this.SYNC_DELAY = 1;
    // __constructor__@5334
    __constructor__(this, ship);
    this.ship = ship;
    // getClass@15771
    if (getClass(this) == st.$ShipSystems) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.ShipSystems) {
    // getInt@5133
    // set_ftoil@10656
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_ftoilAdjust@10659
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg13++;
        reg15++;
        __ctx.inPos = reg15;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          var e0 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@20116
        e0 = doUnserialize(__ctx);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_tanks@10662
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_power@10605
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_heat@10603
    // doUnserialize@36206
    var __e = doUnserialize(__ctx);
    // set_heatState@10669
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_crushing@10672
  }

  function get_powerRatio(): Float {
    if (this.ship.stats.powerStorage == 0) {
      return 0;
    }
    return this.power / this.ship.stats.powerStorage;
  }

  function get_temperature(): Float {
    return $Const.HeatToTemperatureRatio * this.heat / this.ship.stats.heatCapacity;
  }

  function set_heat(_: Float): Float {
    // sanitizeNaN@22932
    if (this.heat != sanitizeNaN(h, null)) {
    }
    this.heat = sanitizeNaN(h, null);
    return this.heat;
  }

  function initData() {
    this.ship = this.parentState;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // refreshStats@10608
      this.refreshStats();
    }
  }

  function set_power(_: Float): Float {
    // math_isnan@622
    if (math_isnan(p)) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "About to set NaN power, using 0 instead");
      if (null != null) {
      }
      if (null != null) {
      }
      // toString@14286
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 102;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace(toString(callStack()));
      shiro.online.$Log.maxErrorCount = 10;
      if (null == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), "About to set NaN power, using 0 instead", false, new dynobj@10325(), null, null);
      p = 0;
    }
    if (this.power != p) {
    }
    this.power = p;
    return p;
  }

  function networkAllow(propId: Int, client: Int, _: other): Bool {
    // networkAllow@9023
    return this.ship.networkAllow(op, propId, client);
  }

  function onModelChanged() {
    // refreshStats@10608
    this.refreshStats();
  }

  function refreshStats() {
    // getAttribute@8863
    this.boostConsumption = this.ship.getAttribute("BoostConsumption");
    this.skillHeatFailures = new haxe.ds.StringMap@137();
    // refreshContributors@10609
    this.refreshContributors();
  }

  function refreshContributors() {
    // alloc_array@333
    // <none>@334
    this.powerContributorGroups = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.heatContributorGroups = <none>(alloc_array([missing expr], 0));
    // closure : <none>@41809
    var addPowerContributors = this.<none>;
    // closure : <none>@41810
    var createPowerContributor = addPowerContributors.<none>;
    // closure : <none>@41811
    var createHeatContributor = this.<none>;
    while (this.ship.modules._modules.length > 0) {
      if (this.ship.modules._modules.length <= 0) {
        var m = null;
      }
      m = this.ship.modules._modules.array[0];
      0++;
      createPowerContributor(m);
      createHeatContributor(m);
    }
    // getItemsOfType@10777
    var thrusters = this.ship.model.getItemsOfType("ShipEngine");
    // get@532
    addPowerContributors(thrusters, $Data.attribute.byId.get("EngineConsumption"), ItemTag("Engine"));
    // get@532
    addPowerContributors(thrusters, $Data.attribute.byId.get("BoostConsumption"), ItemTag("Booster"));
    // alloc_array@333
    // <none>@334
    while (thrusters.length > 0) {
      if (thrusters.length <= 0) {
        var t = null;
      }
      t = thrusters.array[0];
      0++;
      // push@64
    }
    this.engineHeatDissipators = <none>(alloc_array([missing expr], 0));
    while (this.powerContributorGroups.length > 0) {
      if (this.powerContributorGroups.length <= 0) {
        var g = null;
      }
      g = this.powerContributorGroups.array[0];
      0++;
      if (g.source.constructorIndex == 1) {
        t = g.source.0;
        if (t == "Heater") {
          this.heaterPowerGroup = g;
        }
        if (t == "Radiator") {
          this.radiatorPowerGroup = g;
        }
      }
    }
    // closure : <none>@41812
    if ((a: other, b: other) -> {
      return -1;
      return 1;
      if (b.total <= 0) {
      }
      switch (a.source.constructorIndex) {
        case 0:
          var m1 = a.source.0;
          switch (b.source.constructorIndex) {
            case 0:
              var m2 = b.source.0;
              // dyn_compare@16406
              return dyn_compare(m1.kind, m2.kind);
              return -1;
          }
        case 1:
          var t1 = a.source.0;
          switch (b.source.constructorIndex) {
            case 0:
              return 1;
              var t2 = b.source.0;
              // dyn_compare@16406
              return dyn_compare(t1, t2);
          }
      }
      return 0;
    } == null) {
    } else {
      // closure : <none>@41813
    }
    // sort@68
    this.powerContributorGroups.sort((a: other, b: other) -> {
      return -1;
      return 1;
      if (b.total <= 0) {
      }
      switch (a.source.constructorIndex) {
        case 0:
          var m1 = a.source.0;
          switch (b.source.constructorIndex) {
            case 0:
              var m2 = b.source.0;
              // dyn_compare@16406
              return dyn_compare(m1.kind, m2.kind);
              return -1;
          }
        case 1:
          var t1 = a.source.0;
          switch (b.source.constructorIndex) {
            case 0:
              return 1;
              var t2 = b.source.0;
              // dyn_compare@16406
              return dyn_compare(t1, t2);
          }
      }
      return 0;
    }.<none>);
  }

  function flushState__impl(heat: Float, heatState: Float, crushing: other, _: Float) {
    // set_power@10605
    // set_heat@10603
    // set_heatState@10669
    // set_crushing@10672
    // setDataModified@5032
    this.setDataModified();
  }

  function update(_: Float) {
    // updateLights@10614
    this.updateLights(dt);
    if (this.ship.lastUser != null) {
    }
    if (null == this.ship) {
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (null == get_value(st.$State.CURRENT_MODE).0.me) {
      // updateContributors@10630
      this.updateContributors();
      // updatePower@10628
      this.updatePower(dt);
      // updateHeat@10633
      this.updateHeat(dt);
      // updateHazard@10638
      this.updateHazard(dt);
      // updatePressure@10641
      this.updatePressure(dt);
      // clientUpdateEquipmentDurability@10643
      this.clientUpdateEquipmentDurability();
      if (!this.isInLight) {
        if (this.ship.stats.powerStorage == 0) {
        }
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        // warnSkill@13740
      }
      this.lastSync = this.lastSync + dt;
      this.lastSync = 0;
      var sum = this.power + this.heat * 1000 + this.heatState.constructorIndex * 1000000 + this.crushing * 1000000000;
      if (sum != this.prevSum) {
        this.prevSum = sum;
        // flushState@10675
        flushState(this, 100000, 0, this.heatState, 0);
      }
    }
  }

  function hasServerUpdate(): Bool {
    return true;
  }

  function serverUpdate(_: Float) {
    // serverUpdate@5088
    this.serverUpdate(dt);
    // serverUpdateEquipmentDurability@10646
    this.serverUpdateEquipmentDurability(dt);
  }

  function updateLights(_: Float) {
    if (this.ship.planet != null) {
      this.shadowFactor = this.ship.planet.<field94>(new h3d.VectorImpl@664(this.ship.x, this.ship.y, this.ship.z));
      if (this.ship.planet.planetObj != null) {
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
        // underWaterExtinction@7402
        var underwaterFactor = 1 - this.ship.planet.planetObj.underWaterExtinction(new h3d.VectorImpl@664(this.ship.x + get_value(st.$State.CURRENT_MODE).0.s3d.x, this.ship.y + get_value(st.$State.CURRENT_MODE).0.s3d.y, this.ship.z + get_value(st.$State.CURRENT_MODE).0.s3d.z));
        this.shadowFactor = this.shadowFactor * underwaterFactor;
        // get_enable@9410
        if (st.$ShipSystems.updateLights__underwaterFactor_10100.get_enable()) {
          // set@9406
          st.$ShipSystems.updateLights__underwaterFactor_10100.set(underwaterFactor, null);
        }
      }
    }
    this.shadowFactor = this.shadowFactor / $Const.ShadowFactorMax;
    this.isInLight = false;
    // getOrbitCoordinates@5495
    var coord = this.ship.planet.getOrbitCoordinates(this.ship);
    // get_enable@9410
    if (st.$ShipSystems.updateLights__isInLight_10377.get_enable()) {
      // set@9406
      st.$ShipSystems.updateLights__isInLight_10377.set(this.isInLight, null);
    }
    // get_enable@9410
    if (st.$ShipSystems.updateLights__shadowFactor_10435.get_enable()) {
      // set@9406
      st.$ShipSystems.updateLights__shadowFactor_10435.set(this.shadowFactor, null);
    }
    // get_enable@9410
    if (st.$ShipSystems.updateLights___if_ship_planet_isAsteroid_var_light_ship_planet_getSunLight_coord_lat_coord_lon_coord_alt_light_else_Math_NaN_10500.get_enable()) {
      if (!this.ship.planet.<field92>()) {
        var light = this.ship.planet.<field93>(coord.lat, coord.lon, coord.alt);
      }
      // set@9406
      st.$ShipSystems.updateLights___if_ship_planet_isAsteroid_var_light_ship_planet_getSunLight_coord_lat_coord_lon_coord_alt_light_else_Math_NaN_10500.set($Math.NaN, null);
    }
    // get_enable@9410
    if (st.$ShipSystems.updateLights__coord_lat_10730.get_enable()) {
      // set@9406
      st.$ShipSystems.updateLights__coord_lat_10730.set(coord.lat, null);
    }
    // get_enable@9410
    if (st.$ShipSystems.updateLights__coord_lon_10783.get_enable()) {
      // set@9406
      st.$ShipSystems.updateLights__coord_lon_10783.set(coord.lon, null);
    }
    // get_enable@9410
    if (st.$ShipSystems.updateLights__coord_alt_10836.get_enable()) {
      // set@9406
      st.$ShipSystems.updateLights__coord_alt_10836.set(coord.alt, null);
    }
    this.isInLight = true;
    // isOuterSpace@9112
    if (this.ship.isOuterSpace(null)) {
      this.shadowFactor = 1;
    } else {
      this.shadowFactor = 0;
    }
    this.isSpotLightEnabled = !this.isInLight;
  }

  function chargeFTL(_: Int) {
    if (this.ship.lastUser != null) {
    }
    if (null == this.ship) {
    }
    if (null != null) {
      // hasCheat@6951
    }
    if (null) {
      return;
    }
    if (0 > this.ftoil + amount) {
    } else {
      if (this.ftoil + amount > this.ship.stats.ftoilStorage) {
      }
    }
    // set_ftoil@10656
  }

  function consumeFTL(_: Int): Bool {
    if (this.ship.lastUser != null) {
    }
    if (null == this.ship) {
    }
    if (null != null) {
      // hasCheat@6951
    }
    if (null) {
      return true;
    }
    if (amount > this.ftoil) {
      return false;
    }
    if (0 > this.ftoil - amount) {
    }
    // set_ftoil@10656
    return true;
  }

  function fillFTL() {
    // set_ftoil@10656
  }

  function refreshTanks() {
    if (this.tanks == null) {
      // alloc_array@333
      // <none>@334
      if (<none>(alloc_array([missing expr], 0)) == null) {
      } else {
        while (<none>(alloc_array([missing expr], 0)).length > 0) {
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          }
          0++;
          if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
            if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
            }
            if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
              new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
            }
            // bindHost@6884
            <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set_tanks@10662
    }
    // alloc_bytes@14396
    // allocI32@53
    var toAdd = allocI32(alloc_bytes(0), 0);
    // copy@21194
    var toVisit = copy(this.tanks);
    // getItemsWithAttribute@10780
    var items = this.ship.model.getItemsWithAttribute("FluidStorage");
    while (items.length > 0) {
      if (items.length <= 0) {
        var i = null;
      }
      i = items.array[0];
      0++;
      var found = null;
      var val = i.<field9>("FluidStorage", null, null);
      if (toVisit == null) {
      }
      while (toVisit.array.length > 0) {
        reg27++;
        if (toVisit.array.length <= 0) {
          var t = null;
        }
        t = toVisit.array.array[0];
        if (t.capacity == val) {
          found = t;
          break;
        }
      }
      if (found == null) {
        // push@302
      }
      // remove@74
      if (toVisit.array.remove(found)) {
        if (found != null) {
          // unbindHost@6885
          found.unbindHost();
        }
        if (toVisit.obj != null) {
        }
      }
    }
    if (toVisit == null) {
    }
    while (toVisit.array.length > 0) {
      reg11++;
      if (toVisit.array.length <= 0) {
        t = null;
      }
      t = toVisit.array.array[0];
      // remove@74
      if (this.tanks.array.remove(t)) {
        if (t != null) {
          // unbindHost@6885
          t.unbindHost();
        }
        if (this.tanks.obj != null) {
        }
      }
    }
    while (toAdd.length > 0) {
      if (toAdd.length <= 0) {
        var cap = 0;
      }
      cap = toAdd.bytes[0 << 2];
      0++;
      if (new st.FluidTank@4097(cap, null, null) != null) {
        if (this.tanks == null) {
        }
        if (this.tanks. == null) {
          this.tanks. = this.tanks;
        }
        // bindHost@6884
        new st.FluidTank@4097(cap, null, null).bindHost(this.tanks, 0);
      }
      // push@64
      if (this.tanks.obj != null) {
      }
    }
  }

  function findTankToFill(_: <none>): st.FluidTank {
    if (this.tanks == null) {
      return null;
    }
    if (this.tanks == null) {
    }
    while (this.tanks.array.length > 0) {
      reg8++;
      if (this.tanks.array.length <= 0) {
        var t = null;
      }
      t = this.tanks.array.array[0];
      // fromKind@1425
      if (t.content == fromKind(fluid)) {
        if (t.capacity > t.quantity) {
          return t;
        }
      }
      if (t.content == 0) {
        return t;
      }
    }
    return null;
  }

  function consumableFluidCount(_: <none>): Int {
    if (this.tanks == null) {
      return 0;
    }
    var count = 0;
    if (this.tanks == null) {
    }
    while (this.tanks.array.length > 0) {
      reg8++;
      if (this.tanks.array.length <= 0) {
        var t = null;
      }
      t = this.tanks.array.array[0];
      if (t.content != 0) {
        // fromKind@1425
        if (t.content == fromKind(fluid)) {
          count = count + t.quantity;
        }
      }
    }
    return count;
  }

  function consumeFluid__impl(amount: <none>, _: other) {
    amount = if (amount == null) {
      1;
    } else {
      amount;
    };
    if (amount <= 0) {
      return;
    }
    // alloc_array@333
    // <none>@334
    var tankCandidates = <none>(alloc_array([missing expr], 0));
    if (this.tanks == null) {
    }
    while (this.tanks.array.length > 0) {
      reg6++;
      if (this.tanks.array.length <= 0) {
        var t = null;
      }
      t = this.tanks.array.array[0];
      if (t.content != 0) {
        // fromKind@1425
      }
      if (t.content != fromKind(fluid)) {
        continue;
      }
      // push@64
    }
    // closure : <none>@41814
    while (true) {
      while (tankCandidates.length - 1 > 0) {
        reg15++;
        if (tankCandidates.length <= 0) {
        }
        if (tankCandidates.length <= 0 + 1) {
        }
        if (tankCandidates.length <= 0) {
        }
        if (tankCandidates.length <= 0 + 1) {
        }
        if (tankCandidates.length <= 0) {
          // __expand@84
          tankCandidates.__expand(0);
        }
        tankCandidates.array[0] = tankCandidates.array[0 + 1];
        if (tankCandidates.length <= 0 + 1) {
          // __expand@84
          tankCandidates.__expand(0 + 1);
        }
        tankCandidates.array[0 + 1] = tankCandidates.array[0];
      }
    }
    while (tankCandidates.length > 0) {
      if (tankCandidates.length <= 0) {
        t = null;
      }
      t = tankCandidates.array[0];
      0++;
      var curQ = t.quantity;
      if (amount > curQ) {
        // consume@20103
        t.consume(curQ);
        amount = amount - curQ;
      }
      // consume@20103
      t.consume(amount);
      amount = 0;
      break;
    }
  }

  function clearTank__impl(_: Int): Bool {
    if (this.tanks == null) {
      return false;
    }
    var t = if (this.tanks.array.length <= idx) {
      null;
    } else {
      this.tanks.array.array[idx];
    };
    if (t == null) {
      return false;
    }
    // clear@20104
    t.clear();
    return true;
  }

  function transferFluid__impl(toIdx: Int, target: Int, _: ent.Ship): Bool {
    if (this.tanks == null) {
      return false;
    }
    if (target == null) {
      target = this.ship;
    }
    var from = if (this.tanks.array.length <= fromIdx) {
      null;
    } else {
      this.tanks.array.array[fromIdx];
    };
    var to = if (target.systems.tanks.array.length <= toIdx) {
      null;
    } else {
      target.systems.tanks.array.array[toIdx];
    };
    if (from != null) {
      if (to != null) {
      }
    }
    if (from.content == 0) {
      return false;
    }
    // get@1423
    if (get(from.content) != null) {
    }
    // transfer@20115
    return transfer(null, from.quantity, from, to);
  }

  function adminFillFluidTank__impl(fluid: Int, _: <none>): Bool {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    if (this.tanks == null) {
      return false;
    }
    var t = if (this.tanks.array.length <= idx) {
      null;
    } else {
      this.tanks.array.array[idx];
    };
    if (t == null) {
      return false;
    }
    // store@20102
    t.store(fluid, t.capacity);
    return true;
  }

  function hasBattery(): Bool {
    return false;
  }

  function fillPower() {
    // set_power@10605
  }

  function adminOffsetPower(_: Float) {
    // set_power@10605
  }

  function updatePower(_: Float) {
    // set_power@10605
    this.toolEfficiency = 1;
    if (this.ship.lastUser != null) {
    }
    if (null == this.ship) {
    }
    if (null != null) {
      // hasCheat@6951
    }
    if (null) {
      return;
    }
    this.grossPowerDiff = 0;
    this.powerConso = 0;
    this.powerProd = 0;
    this.powerLost = 0;
    this.powerGained = 0;
    // math_exp@16702
    this.powerWaste = this.ship.stats.batteryWaste * this.power * math_exp(this.coldFactor);
    while (this.powerContributorGroups.length > 0) {
      if (this.powerContributorGroups.length <= 0) {
        var g = null;
      }
      g = this.powerContributorGroups.array[0];
      0++;
      this.grossPowerDiff = this.grossPowerDiff + g.total;
      this.powerProd = this.powerProd + g.total;
      this.powerConso = this.powerConso + g.total;
    }
    this.batteryState = [unknown enum variant];
    // math_pow@620
    this.powerGained = this.ship.stats.batteryChargeSpeed * 1 - math_pow(2, -this.grossPowerDiff / this.ship.stats.batteryHalfLife);
    // set_power@10605
    // set_power@10605
    this.batteryState = [unknown enum variant];
    this.batteryState = [unknown enum variant];
    this.powerLost = -this.grossPowerDiff;
    // set_power@10605
    if (this.power > 0) {
      // hasBattery@10625
    }
    if (!this.hasBattery()) {
      // set_power@10605
      this.batteryState = [unknown enum variant];
    }
    this.toolEfficiency = this.powerProd / -this.powerConso;
    if (this.batteryState == [unknown enum variant]) {
      if (this.ship.combat != null) {
        // interruptCharges@10978
        this.ship.combat.interruptCharges();
      }
    }
  }

  function updatePowerContributorGroup(scale: other, _: Float) {
    var tot = 0;
    while (g.contributors.length > 0) {
      if (g.contributors.length <= 0) {
        var p = null;
      }
      p = g.contributors.array[0];
      var idx = 0;
      idx++;
      if (p.item == null) {
        var it = null;
      }
      // getCache@17608
      it = getCache(p.item);
      var s = scale;
      s = s * 1 - it.<field9>("EngineConsumptionReductionInDark", null, null);
      if (g.source.constructorIndex == 0) {
        var m = g.source.0;
      }
      var module = null;
      if (module != null) {
        // checkIndex@10715
        module.checkIndex(idx);
        if (module.user == null) {
        }
        if (module.itemEquipmentIds.length <= idx) {
        }
        if (module.user.isItemSkillEnabled(module.itemEquipmentIds.bytes[idx << 2], module.kind)) {
        }
        s = s * 0;
      }
      p.curValue = p.baseValue * s;
      tot = tot + p.curValue;
    }
    g.total = tot;
  }

  function updateContributors() {
    while (this.powerContributorGroups.length > 0) {
      if (this.powerContributorGroups.length <= 0) {
        var g = null;
      }
      g = this.powerContributorGroups.array[0];
      0++;
      switch (g.source.constructorIndex) {
        case 0:
          var m = g.source.0;
          if (m.kind == "FuelGenerator") {
            // get_value@15807
            if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
            }
            // thrown@23
            throw thrown("Can't access game on server")
            // isSkillInProgress@13877
            var usingSkill = get_value(st.$State.CURRENT_MODE).0.ui.skillBar.isSkillInProgress(m.kind);
          }
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          }
          // thrown@23
          throw thrown("Can't access game on server")
          // isSkillActive@13878
          usingSkill = get_value(st.$State.CURRENT_MODE).0.ui.skillBar.isSkillActive(m.kind);
          if (usingSkill) {
            if (m.inf.props.flags && 1 << 12 == 0) {
              // get_value@15807
              if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
              }
              // thrown@23
              throw thrown("Can't access game on server")
              // cancelSkill@13880
              get_value(st.$State.CURRENT_MODE).0.ui.skillBar.cancelSkill(m.kind, null);
              // get_value@15807
              if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
              }
              // thrown@23
              throw thrown("Can't access game on server")
              // warnSkill@13740
            }
          }
          if (m.kind == "Shield") {
            if (g.attribute != null) {
              if (g.attribute.length == 10) {
                // string_compare@2484
              }
            }
            if (string_compare(g.attribute.bytes, "PowerUsage", g.attribute.length) != 0) {
              if (g.attribute != null) {
                if (g.attribute.length == 21) {
                  // string_compare@2484
                }
              }
            }
            if (string_compare(g.attribute.bytes, "RegenPowerConsumption", g.attribute.length) != 0) {
              if (this.ship.shield.active) {
                if (!this.ship.shield.disrupted) {
                }
              }
              // updatePowerContributorGroup@10629
              reg1.updatePowerContributorGroup(g, 0);
            }
            if (this.ship.shield.active) {
              if (!this.ship.shield.isRegenerating) {
              }
              if (this.ship.shield.disrupted) {
              }
            }
            // updatePowerContributorGroup@10629
            reg1.updatePowerContributorGroup(g, 0);
          }
          if (this.ship.shield.disrupted) {
          }
          // updatePowerContributorGroup@10629
          reg1.updatePowerContributorGroup(g, 0);
        case 1:
          var t = g.source.0;
          if (t != null) {
            if (t.length == 7) {
              // string_compare@2484
            }
          }
          if (string_compare(t.bytes, "Booster", t.length) != 0) {
            if (t != null) {
              if (t.length == 6) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(t.bytes, "Engine", t.length) != 0) {
            if (t != null) {
              if (t.length == 5) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(t.bytes, "Light", t.length) != 0) {
            if (t != null) {
              if (t.length == 14) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(t.bytes, "ShipSolarPanel", t.length) != 0) {
            // updatePowerContributorGroup@10629
            reg1.updatePowerContributorGroup(g, 0);
            // updatePowerContributorGroup@10629
            reg1.updatePowerContributorGroup(g, this.ship.thrust);
            if (this.isSpotLightEnabled) {
            }
            // updatePowerContributorGroup@10629
            reg1.updatePowerContributorGroup(g, 0);
          }
          // updatePowerContributorGroup@10629
          reg1.updatePowerContributorGroup(g, 1 - this.shadowFactor);
      }
    }
    while (this.heatContributorGroups.length > 0) {
      if (this.heatContributorGroups.length <= 0) {
        g = null;
      }
      g = this.heatContributorGroups.array[0];
      0++;
      switch (g.source.constructorIndex) {
        case 0:
          m = g.source.0;
          if (m.kind == "FuelGenerator") {
            // get_value@15807
            if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
            }
            // thrown@23
            throw thrown("Can't access game on server")
            // isSkillInProgress@13877
          }
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          }
          // thrown@23
          throw thrown("Can't access game on server")
          // isSkillActive@13878
          if (!get_value(st.$State.CURRENT_MODE).0.ui.skillBar.isSkillActive(m.kind)) {
            if (this.ship.combat != null) {
              // isSkillInSustain@10926
            }
          }
          if (true) {
          }
          g.curValue = 0;
        case 1:
          t = g.source.0;
          if (t == "Engine") {
            g.curValue = g.baseValue * this.ship.thrust;
          }
          if (t == "Booster") {
            g.curValue = 0;
          }
      }
    }
  }

  function getSystemTemperature(): Float {
    if (this.ship.cinematicSystem != null) {
    }
    var baseTemperature = this.ship.currentSystem.temperature;
    var _this.x = this.ship.x;
    var _this.y = this.ship.y;
    var _this.z = this.ship.z;
    var distanceToStarSq = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var starHeatMaxDistance = $Const.StarHeatMaxDistance;
    return baseTemperature;
    var starHeatMinDistance = $Const.StarHeatMinDistance;
    var starTemperature = $Const.StarTemperature;
    // math_sqrt@15808
    var distanceToStar = math_sqrt(distanceToStarSq);
    var alpha = 0;
    alpha = 1;
    alpha = distanceToStar - starHeatMinDistance / starHeatMaxDistance - starHeatMinDistance;
    // math_sqrt@15808
    var extTemp = starTemperature + math_sqrt(alpha) * baseTemperature - starTemperature;
    return extTemp;
  }

  function getOuterSpaceTemperature(_: Float): Float {
    if (this.ship.sequence != null) {
      return 0;
    }
    var outerSpaceTempGradientDistance = $Const.OuterSpaceTemperatureGradientDistance;
    var outerSpaceTemperature = $Const.OuterSpaceTemperature;
    return outerSpaceDistance / outerSpaceTempGradientDistance * outerSpaceTemperature;
  }

  function updateHeat(_: Float) {
    this.externalTemperature = 0;
    // isDocked@9048
    if (!this.ship.isDocked(null)) {
    }
    if (this.ship.hull > 0) {
      if (this.ship.lastUser != null) {
      }
      if (null == this.ship) {
      }
      if (null != null) {
        // hasCheat@6951
      }
    }
    if (true) {
      // set_heat@10603
      // set_heatState@10669
      this.coldFactor = 0;
      if (this.heaterPowerGroup != null) {
        // updatePowerContributorGroup@10629
        reg2.updatePowerContributorGroup(this.heaterPowerGroup, 0);
      }
      if (this.radiatorPowerGroup != null) {
        // updatePowerContributorGroup@10629
        reg2.updatePowerContributorGroup(this.radiatorPowerGroup, 0);
      }
      this.overheatCooldown = 0;
      // clear@541
      this.skillHeatFailures.clear();
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (this.ship == get_value(st.$State.CURRENT_MODE).0.me.currentShip) {
        if (this.heatAlert != null) {
          // stop@10694
          this.heatAlert.stop();
        }
        this.heatAlert = null;
      }
      return;
    }
    // getSystemTemperature@10631
    var starTemp = reg2.getSystemTemperature();
    // getOuterSpaceDistance@9111
    var outerSpaceDistance = this.ship.getOuterSpaceDistance();
    var heatToTemp = $Const.HeatToTemperatureRatio;
    var naturalHeatChange = 0;
    if (this.ship.planet != null) {
    }
    if (this.ship.planet.<field92>()) {
      if (this.ship.combat == null) {
        if (starTemp <= 0) {
        }
      }
    }
    var extTemp = 0;
    if (this.ship.planet != null) {
    }
    extTemp = if (!this.ship.planet.<field92>()) {
      // getOrbitCoordinates@5495
      var coord = this.ship.planet.getOrbitCoordinates(this.ship);
      // getTemperature@7232
      this.ship.planet.getTemperature(coord.lat, coord.lon, coord.alt);
    } else {
      // getOuterSpaceTemperature@10632
      extTemp = reg2.getOuterSpaceTemperature(outerSpaceDistance);
      starTemp;
    };
    this.externalTemperature = extTemp;
    var targetHeat = this.ship.stats.heatCapacity * extTemp / heatToTemp;
    var k = $Const.NaturalHeatPlanetAdjustScale * heatToTemp * this.ship.stats.heatInterface / this.ship.stats.heatCapacity;
    // math_pow@620
    naturalHeatChange = this.heat + 1 - math_pow(1 - k, dt * hxd.$Timer.wantedFPS) * targetHeat - this.heat - this.heat;
    k = $Const.NaturalHeatSpaceAdjustScale * heatToTemp * this.ship.stats.heatInterface / this.ship.stats.heatCapacity;
    // math_pow@620
    naturalHeatChange = this.heat + 1 - math_pow(1 - k, dt * hxd.$Timer.wantedFPS) * 0 - this.heat - this.heat;
    var noNaturalDissip = false;
    var rawActiveHeat = 0;
    while (this.heatContributorGroups.length > 0) {
      if (this.heatContributorGroups.length <= 0) {
        var g = null;
      }
      g = this.heatContributorGroups.array[0];
      0++;
      rawActiveHeat = rawActiveHeat + g.curValue;
      if (!noNaturalDissip) {
        if (g.noNaturalDissip) {
        }
        if (g.curValue <= 0) {
        }
      }
      noNaturalDissip = true;
    }
    var byproductHeatProd = 0;
    var heatDiff = 0;
    if (this.ship.planet != null) {
    }
    heatDiff = if (!this.ship.planet.<field92>()) {
      // getOrbitCoordinates@5495
      coord = this.ship.planet.getOrbitCoordinates(this.ship);
      // hasAttribute@7213
      if (!this.ship.planet.hasAttribute("PlanetCold1")) {
        // hasAttribute@7213
        if (!this.ship.planet.hasAttribute("PlanetCold2")) {
          // hasAttribute@7213
        }
      }
      if (this.ship.planet.hasAttribute("PlanetCold3")) {
        byproductHeatProd = $Const.ByproductHeatProdColdPlanetScale * rawActiveHeat * this.ship.stats.efficiency * dt;
        naturalHeatChange + byproductHeatProd;
      } else {
        byproductHeatProd = $Const.ByproductHeatDiffHotPlanetScale * rawActiveHeat / this.ship.stats.efficiency * dt;
        if (noNaturalDissip) {
        }
        heatDiff = naturalHeatChange + byproductHeatProd;
        naturalHeatChange + reg40;
      };
    } else {
      byproductHeatProd = rawActiveHeat / this.ship.stats.efficiency * dt;
      naturalHeatChange + byproductHeatProd;
    };
    var heatNoCM = this.heat + heatDiff;
    var heatCM = 0;
    scale = if (this.heaterPowerGroup != null) {
      var heatGen = this.ship.stats.heatGeneration * dt;
      var scale = 0;
      heatCM = heatGen;
      1;
    } else {
      heatCM = -heatNoCM;
      -heatNoCM / heatCM;
    };
    // updatePowerContributorGroup@10629
    reg2.updatePowerContributorGroup(this.heaterPowerGroup, scale);
    var cooling = if (this.engineHeatDissipators != null) {
      var totDissip = 0;
      while (this.engineHeatDissipators.length > 0) {
        if (this.engineHeatDissipators.length <= 0) {
          var e = null;
        }
        e = this.engineHeatDissipators.array[0];
        0++;
        var dissip = e.<field9>("EngineHeatDissipation", null, null);
        var ratio = e.<field9>("BoostThrust", null, null) / e.<field9>("EngineThrust", null, null);
        dissip = dissip * ratio;
        totDissip = totDissip + dissip;
      }
      totDissip = totDissip * this.ship.thrust * dt;
      totDissip;
    } else {
      heatNoCM;
    };
    heatCM = heatCM - cooling;
    heatNoCM = cooling - cooling;
    scale = if (this.radiatorPowerGroup != null) {
      dissip = this.ship.stats.heatDissipation * dt;
      scale = 0;
      heatCM = -dissip;
      1;
    } else {
      heatCM = -heatNoCM;
      heatNoCM / this.ship.stats.heatDissipation;
    };
    // updatePowerContributorGroup@10629
    reg2.updatePowerContributorGroup(this.radiatorPowerGroup, scale);
    // set_heat@10603
    // set_heatState@10669
    this.coldFactor = 0;
    while (this.powerContributorGroups.length > 0) {
      if (this.powerContributorGroups.length <= 0) {
        g = null;
      }
      g = this.powerContributorGroups.array[0];
      0++;
      if (g.source.constructorIndex == 0) {
        var m = g.source.0;
        while (m.tools.length > 0) {
          if (m.tools.length <= 0) {
            var t = null;
          }
          t = m.tools.array[0];
          0++;
          t.showHeatFxs = false;
        }
      }
    }
    var temp = $Const.HeatToTemperatureRatio * this.heat / this.ship.stats.heatCapacity;
    // set_heatState@10669
    this.overheatCooldown = $Const.OverheatCooldown;
    while (this.powerContributorGroups.length > 0) {
      if (this.powerContributorGroups.length <= 0) {
        g = null;
      }
      g = this.powerContributorGroups.array[0];
      0++;
      if (g.source.constructorIndex == 0) {
        m = g.source.0;
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        }
        // thrown@23
        throw thrown("Can't access game on server")
        // isUsingSkill@13206
        if (get_value(st.$State.CURRENT_MODE).0.ctrl.isUsingSkill(m.kind, null)) {
          while (reg60.tools.length > -1 + 1) {
            reg67++;
            if (m.tools.length <= -1 + 1) {
            }
            if (reg60.user.isItemSkillEnabled(m.tools.array[-1 + 1].eid, m.kind)) {
              break;
            }
          }
          while (-1 + 1 != -1) {
            while (m.tools.length > reg67 + 1) {
              reg72++;
              if (m.tools.length <= reg67 + 1) {
              }
              if (m.user.isItemSkillEnabled(m.tools.array[reg67 + 1].eid, m.kind)) {
                break;
              }
            }
            if (m.tools.length <= -1 + 1) {
              t = null;
            }
            t = m.tools.array[-1 + 1];
            t.showHeatFxs = true;
          }
          var accidentality = $Const.OverheatSkillAccidentalityScale * temp / $Const.OverheatTemperature - 1 * -g.total / this.ship.stats.heatCapacity / this.ship.stats.efficiency;
          // math_exp@16702
          var proba = 1 - math_exp(-accidentality * dt);
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          }
          // thrown@23
          throw thrown("Can't access game on server")
          get_value(st.$State.CURRENT_MODE).0.ctrl.debugBox(null);
          // set@533
          this.skillHeatFailures.set(reg60.kind, true);
          var min = $Const.OverheatSkillAccidentalityHullDamageMin;
          var max = $Const.OverheatSkillAccidentalityHullDamageMax;
          var dmg = min + random() * max - min * this.ship.stats.hull;
          // takeDamage@8958
          takeDamage(this.ship, dmg, [unknown enum variant], null, null);
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          }
          // thrown@23
          throw thrown("Can't access game on server")
          // shakeImpulse@14187
          get_value(st.$State.CURRENT_MODE).0.shake.shakeImpulse("SkillAccidentality", null);
          while (reg60.tools.length > -1 + 1) {
            reg67++;
            if (reg60.tools.length <= -1 + 1) {
            }
            if (reg60.user.isItemSkillEnabled(reg60.tools.array[-1 + 1].eid, reg60.kind)) {
              break;
            }
          }
          while (-1 + 1 != -1) {
            while (reg60.tools.length > reg67 + 1) {
              reg72++;
              if (reg60.tools.length <= reg67 + 1) {
              }
              if (reg60.user.isItemSkillEnabled(reg60.tools.array[reg67 + 1].eid, reg60.kind)) {
                break;
              }
            }
            if (reg60.tools.length <= -1 + 1) {
              t = null;
            }
            t = reg60.tools.array[-1 + 1];
            // loadCache@11798
            // fromPrefabRes@21634
            // playFx@10744
          }
        }
      }
    }
    // set_heatState@10669
    // set_heatState@10669
    this.coldFactor = $Const.ToolColdFactorScale * temp / $Const.ColdTemperature - 1;
    // math_exp@16702
    reg2.toolEfficiency = reg2.toolEfficiency * math_exp(-this.coldFactor);
    // set_heatState@10669
    // set_heatState@10669
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.ship == get_value(st.$State.CURRENT_MODE).0.me.currentShip) {
      switch (this.heatState.constructorIndex) {
        case 1:
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game on server")
          }
          // closure : <none>@41815
          // warnSkill@13740
          this.heatAlert = warnSkill(get_value(st.$State.CURRENT_MODE).0.ui, "Ship", "Overheat", null, null, this.<none>);
        case 2:
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game on server")
          }
          // closure : <none>@41816
          // warnSkill@13740
          this.heatAlert = warnSkill(get_value(st.$State.CURRENT_MODE).0.ui, "Ship", "CriticalHeat", null, null, this.<none>);
        case 0:
          if (this.heatAlert != null) {
            // stop@10694
            this.heatAlert.stop();
          }
          this.heatAlert = null;
        case 4:
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game on server")
          }
          // closure : <none>@41817
          // warnSkill@13740
          this.heatAlert = warnSkill(get_value(st.$State.CURRENT_MODE).0.ui, "Ship", "Freeze", null, null, this.<none>);
        case 5:
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game on server")
          }
          // closure : <none>@41818
          // warnSkill@13740
          this.heatAlert = warnSkill(get_value(st.$State.CURRENT_MODE).0.ui, "Ship", "CriticalCold", null, null, this.<none>);
      }
    } else {
      if (this.heatAlert != null) {
        // stop@10694
        this.heatAlert.stop();
      }
      this.heatAlert = null;
    }
    reg2.overheatCooldown = reg2.overheatCooldown - dt;
    this.overheatCooldown = 0;
    // clear@541
    this.skillHeatFailures.clear();
    // get_enable@9410
    if (st.$ShipSystems.updateHeat__naturalHeatChange_26304.get_enable()) {
      // set@9406
      st.$ShipSystems.updateHeat__naturalHeatChange_26304.set(naturalHeatChange, null);
    }
    // get_enable@9410
    if (st.$ShipSystems.updateHeat__rawActiveHeat_26377.get_enable()) {
      // set@9406
      st.$ShipSystems.updateHeat__rawActiveHeat_26377.set(rawActiveHeat, null);
    }
    // get_enable@9410
    if (st.$ShipSystems.updateHeat__byproductHeatProd_26442.get_enable()) {
      // set@9406
      st.$ShipSystems.updateHeat__byproductHeatProd_26442.set(byproductHeatProd, null);
    }
    // get_enable@9410
    if (st.$ShipSystems.updateHeat__heatNoCM_26515.get_enable()) {
      // set@9406
      st.$ShipSystems.updateHeat__heatNoCM_26515.set(heatNoCM, null);
    }
    // get_enable@9410
    if (st.$ShipSystems.updateHeat__externalTemperature_26570.get_enable()) {
      // set@9406
      st.$ShipSystems.updateHeat__externalTemperature_26570.set(this.externalTemperature, null);
    }
  }

  function hasSkillOverheatFailure(_: <none>): Bool {
    // get@532
    if (this.skillHeatFailures.get(kind) != null) {
    }
    if (this.skillHeatFailures.get(kind) == true) {
    }
    return false;
  }

  function hasSkillFreezeFailure(): Bool {
    if (this.heatState != [unknown enum variant]) {
    }
    if (this.heatState != [unknown enum variant]) {
    }
    return true;
  }

  function getOverheatProgress(): Float {
    var overheatTemp = $Const.CriticalHeatTemperature;
    var threshold = overheatTemp * $Const.OverheatProgressWidgetVisible;
    return 0;
    return 1;
    return $Const.HeatToTemperatureRatio * this.heat / this.ship.stats.heatCapacity - threshold / overheatTemp - threshold;
  }

  function getFreezeProgress(): Float {
    var freezeTemp = $Const.CriticalColdTemperature;
    var threshold = freezeTemp * $Const.FreezeProgressWidgetVisible;
    return 0;
    return 1;
    return $Const.HeatToTemperatureRatio * this.heat / this.ship.stats.heatCapacity - threshold / freezeTemp - threshold;
  }

  function updateHazard(_: Float) {
    if (this.planetHazardKind == null) {
    }
    if (this.ship.planet != null) {
      // hasAttribute@7213
      if (this.ship.planet.hasAttribute("PlanetCorrosive")) {
        this.planetHazardKind = "PlanetCorrosive";
      } else {
        // hasAttribute@7213
        if (this.ship.planet.hasAttribute("PlanetElectromagnetic")) {
          this.planetHazardKind = "PlanetElectromagnetic";
        } else {
          this.planetHazardKind = "PlanetNothing";
        }
      }
    } else {
      if (this.planetHazardKind != null) {
        if (this.ship.planet == null) {
          this.planetHazardKind = null;
        }
      }
    }
    var increaseRate = 0.2;
    var decreaseRate = 0.2;
    if (this.planetHazardKind != null) {
    }
    if (this.planetHazardKind != "PlanetNothing") {
      this.hazard = this.hazard + dt * increaseRate;
      this.hazard = 1;
    } else {
      if (this.planetHazardKind != null) {
      }
      if (this.planetHazardKind == "PlanetNothing") {
        this.hazard = this.hazard - dt * decreaseRate;
        this.hazard = 0;
      }
    }
  }

  function getHazardProgress(): Float {
    return this.hazard;
  }

  function getPlanetHazardKind(): <none> {
    return this.planetHazardKind;
  }

  function updatePressure(_: Float) {
    if (this.ship.lastUser != null) {
    }
    if (null == this.ship) {
    }
    if (null != null) {
      // hasCheat@6951
    }
    if (null) {
      return;
    }
    if (this.ship.planet != null) {
      if (!this.ship.planet.<field92>()) {
        // hasWater@7234
      }
    }
    if (!this.ship.planet.hasWater()) {
      this.overpressure = 0;
      // set_crushing@10672
      this.lastPressureHitTime = 0;
      return;
    }
    // getAltitude@5502
    var alt = this.ship.getAltitude();
    // getPressure@7233
    var pressure = this.ship.planet.getPressure(alt);
    this.overpressure = pressure - this.ship.stats.pressureResistance / $Const.BaseOverpressure;
    // set_crushing@10672
    this.lastUnderwaterTime = null;
    // isUnderwater@23398
    if (false) {
      if (this.lastUnderwaterTime == null) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        this.lastUnderwaterTime = get_value(st.$State.CURRENT_MODE).0.state.time;
      }
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      var time = get_value(st.$State.CURRENT_MODE).0.state.time - this.lastUnderwaterTime;
      // math_pow@620
      // math_pow@620
      // set_crushing@10672
      // set_crushing@10672
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (false) {
      // math_sqrt@15808
      var sqrtOverpressure = math_sqrt(this.overpressure);
      // math_exp@16702
      var hitProba = 1 - math_exp(-sqrtOverpressure * dt / $Const.AverageTimeBetweenPressureHit);
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      this.lastPressureHitTime = get_value(st.$State.CURRENT_MODE).0.state.time + $Const.MinTimeBetweenPressureHit;
      // takeDamage@8958
      takeDamage(this.ship, this.crushing * this.ship.stats.hull * $Const.DamagePerPressureHit, [unknown enum variant], null, null);
      // set_crushing@10672
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // shakeImpulse@14187
      get_value(st.$State.CURRENT_MODE).0.shake.shakeImpulse("PressureHit", null);
      // playSfx@9034
    }
    // takeDamage@8958
    takeDamage(this.ship, this.ship.stats.hull, [unknown enum variant], null, null);
    // get_enable@9410
    if (st.$ShipSystems.updatePressure__pressure_30147.get_enable()) {
      // set@9406
      st.$ShipSystems.updatePressure__pressure_30147.set(pressure, null);
    }
    // get_enable@9410
    if (st.$ShipSystems.updatePressure__overpressure_30206.get_enable()) {
      // set@9406
      st.$ShipSystems.updatePressure__overpressure_30206.set(this.overpressure, null);
    }
    // get_enable@9410
    if (st.$ShipSystems.updatePressure__crushing_30273.get_enable()) {
      // set@9406
      st.$ShipSystems.updatePressure__crushing_30273.set(this.crushing, null);
    }
  }

  function adminSetCrushing(_: Float) {
    // set_crushing@10672
  }

  function clientUpdateEquipmentDurability() {
    // resize@83
    this.activeSkills.resize(0);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    var skillBar = get_value(st.$State.CURRENT_MODE).0.ui.skillBar;
    if (this.ship.explorationSkills == null) {
    }
    while (this.ship.explorationSkills.array.length > 0) {
      reg8++;
      if (this.ship.explorationSkills.array.length <= 0) {
        var s = null;
      }
      s = this.ship.explorationSkills.array.array[0];
      if (s == null) {
        continue;
      }
      // isSkillActive@13878
      if (skillBar.isSkillActive(s.kind)) {
        // indexOf@75
        if (0 > this.activeSkills.indexOf(s.kind, null)) {
          // push@64
        }
      }
    }
    if (this.ship.combatSkills == null) {
    }
    while (this.ship.combatSkills.array.length > 0) {
      reg8++;
      if (this.ship.combatSkills.array.length <= 0) {
        s = null;
      }
      s = this.ship.combatSkills.array.array[0];
      if (s == null) {
        continue;
      }
      // isSkillActive@13878
      if (skillBar.isSkillActive(s.kind)) {
        // indexOf@75
        if (0 > this.activeSkills.indexOf(s.kind, null)) {
          // push@64
        }
      }
    }
    var changed = false;
    if (this.activeSkills.length != this.clientLastSentActiveSkills.length) {
      changed = true;
    } else {
      while (this.activeSkills.length > 0) {
        if (this.activeSkills.length <= 0) {
          s = null;
        }
        s = this.activeSkills.array[0];
        var i = 0;
        i++;
        if (this.clientLastSentActiveSkills.length <= i) {
        }
        if (s != this.clientLastSentActiveSkills.array[i]) {
          changed = true;
          break;
        }
      }
    }
    if (changed) {
      // rpcSetActiveSkills@10680
      this.rpcSetActiveSkills(this.activeSkills);
      // copy@78
      this.clientLastSentActiveSkills = this.activeSkills.copy();
    }
  }

  function rpcSetActiveSkills__impl(_: hl.types.ArrayObj) {
    this.activeSkills = inputActiveSkills;
  }

  function rpcConsumeInstantSkillDurability__impl(_: <none>) {
    // consumeSkillDurability@10647
    this.consumeSkillDurability(skillKind, "SkillDurabilityCostInstant", 1);
  }

  function serverUpdateEquipmentDurability(_: Float) {
    while (this.activeSkills.length > 0) {
      if (this.activeSkills.length <= 0) {
        var skillKind = null;
      }
      skillKind = this.activeSkills.array[0];
      0++;
      // consumeSkillDurability@10647
      this.consumeSkillDurability(skillKind, "SkillDurabilityCostPerSecond", dt);
    }
  }

  function consumeSkillDurability(attribute: <none>, factor: <none>, _: Float) {
    // getModule@10905
    var module = this.ship.modules.getModule(skillKind);
    if (module == null) {
      return;
    }
    // getAttribute@20617
    var cost = getAttribute(module.inf, attribute, null);
    while (module.items.length > 0) {
      var i = 0;
      i++;
      // checkIndex@10715
      module.checkIndex(i);
      if (module.itemEquipmentIds.length <= i) {
      }
      var e = module.user.getEquippedItemState(module.itemEquipmentIds.bytes[i << 2]);
      // isSkillEnabled@10730
      if (!e.isSkillEnabled(module.kind, this.ship.lastUser)) {
        continue;
      }
      // damage@10514
    }
  }

  function getCLID(): Int {
    return st.$ShipSystems.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@10761
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5040
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(st.$ShipSystems.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (this.tanks != null) {
      if (this.tanks == null) {
      }
      while (this.tanks.array.length > 0) {
        reg5++;
        if (this.tanks.array.length <= 0) {
          var __val = null;
        }
        __val = this.tanks.array.array[0];
        if (__val != null) {
          // markReferences@20111
          __val.markReferences(mark, from);
        }
      }
    }
    if (this.heatState != null) {
      // doMarkReferences@36208
      doMarkReferences(this.heatState, mark, from);
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5042
    this.clearReferences(mark);
    var __arr = this.tanks;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          var __val = null;
        }
        __val = __arr.array.array[0];
        var i = 0;
        i++;
        if (__val != null) {
          // clearReferences@20112
          __val.clearReferences(mark);
        }
      }
    }
    // doClearReferences@36209
    var _e = doClearReferences(this.heatState, mark);
    if (_e != this.heatState) {
      // set_heatState@10669
    }
  }

  function unserializeInit() {
    // unserializeInit@4996
    this.unserializeInit();
    this.SYNC_DELAY = 1;
    this.lastSync = 0;
    // set_ftoilAdjust@10659
    this.batteryState = [unknown enum variant];
    this.grossPowerDiff = 0;
    this.powerProd = 0;
    this.powerConso = 0;
    this.powerGained = 0;
    this.powerWaste = 0;
    this.powerLost = 0;
    this.boostConsumption = 0;
    this.toolEfficiency = 1;
    // set_heatState@10669
    this.coldFactor = 0;
    // alloc_array@333
    // <none>@334
    this.activeSkills = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.clientLastSentActiveSkills = <none>(alloc_array([missing expr], 0));
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@10762
    doUnserialize(__ctx, this);
  }

  function __net_mark_ftoil(_: Int): Int {
    if (this.ftoil != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    return v;
  }

  function set_ftoil(_: Int): Int {
    if (this.ftoil != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    this.ftoil = v;
    return v;
  }

  function get_networkPropFtoil(): Int {
    return 1;
  }

  function __net_mark_ftoilAdjust(_: Float): Float {
    if (this.ftoilAdjust != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    return v;
  }

  function set_ftoilAdjust(_: Float): Float {
    if (this.ftoilAdjust != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    this.ftoilAdjust = v;
    return v;
  }

  function get_networkPropFtoilAdjust(): Int {
    return 2;
  }

  function __net_mark_tanks(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.tanks != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 3;
      }
    }
    return v;
  }

  function set_tanks(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.tanks != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 3;
      }
    }
    this.tanks = v;
    return v;
  }

  function get_networkPropTanks(): Int {
    return 3;
  }

  function __net_mark_power(_: Float): Float {
    if (this.power != v) {
    }
    return v;
  }

  function get_networkPropPower(): Int {
    return 4;
  }

  function __net_mark_heat(_: Float): Float {
    if (this.heat != v) {
    }
    return v;
  }

  function get_networkPropHeat(): Int {
    return 5;
  }

  function __net_mark_heatState(_: other): other {
    // type_enum_eq@16377
    return v;
  }

  function set_heatState(_: other): other {
    // type_enum_eq@16377
    this.heatState = v;
    return v;
  }

  function get_networkPropHeatState(): Int {
    return 6;
  }

  function __net_mark_crushing(_: Float): Float {
    if (this.crushing != v) {
    }
    return v;
  }

  function set_crushing(_: Float): Float {
    if (this.crushing != v) {
    }
    this.crushing = v;
    return v;
  }

  function get_networkPropCrushing(): Int {
    return 7;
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
      case 5:
      case 6:
      case 7:
    }
  }

  function flushState(heat: Float, heatState: Float, crushing: other, _: Float) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@10606
      if (!this.networkAllow(1, 1, this.__host.self.ownerObject)) {
        // networkGetName@10687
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
        this.__host.clients.array[0].ctx.addFloat(power);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(heat);
        // set@533
        this.__host.clients.array[0].ctx.usedEnums.set("st.HeatState", true);
        // doSerialize@36205
        doSerialize(this.__host.clients.array[0].ctx, heatState);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(crushing);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null));
      }
      return;
    }
    // flushState__impl@10610
    flushState__impl(this, power, heat, heatState, crushing);
  }

  function consumeFluid(amount: <none>, _: other) {
    amount = if (amount == null) {
      1;
    } else {
      amount;
    };
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@10606
      if (!this.networkAllow(1, 2, this.__host.self.ownerObject)) {
        // networkGetName@10687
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
        // addString@5139
        this.__host.clients.array[0].ctx.addString(fluid);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(amount);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, null));
      }
      return;
    }
    // consumeFluid__impl@10621
    this.consumeFluid__impl(fluid, amount);
  }

  function clearTank(onResult: Int, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@10606
      if (!this.networkAllow(1, 3, this.__host.self.ownerObject)) {
        // networkGetName@10687
        var fieldName = this.networkGetName(3, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 3);
      // closure : <none>@41819
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, onResult.<none>.<none>)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(idx);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, onResult.<none>.<none>));
      }
      return;
    }
    // clearTank__impl@10622
    var _v = this.clearTank__impl(idx);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function transferFluid(toIdx: Int, target: Int, onResult: ent.Ship, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@10606
      if (!this.networkAllow(1, 4, this.__host.self.ownerObject)) {
        // networkGetName@10687
        var fieldName = this.networkGetName(4, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 4);
      // closure : <none>@41820
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, onResult.<none>.<none>)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(fromIdx);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(toIdx);
        if (target == null) {
        }
        if (target. == null) {
          target. = target;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(target);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, onResult.<none>.<none>));
      }
      return;
    }
    // transferFluid__impl@10623
    var _v = this.transferFluid__impl(fromIdx, toIdx, target);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function adminFillFluidTank(fluid: Int, onResult: <none>, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@10606
      if (!this.networkAllow(1, 5, this.__host.self.ownerObject)) {
        // networkGetName@10687
        var fieldName = this.networkGetName(5, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 5);
      // closure : <none>@41821
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 5, onResult.<none>.<none>)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(idx);
        // addString@5139
        this.__host.clients.array[0].ctx.addString(fluid);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 5, onResult.<none>.<none>));
      }
      return;
    }
    // adminFillFluidTank__impl@10624
    var _v = this.adminFillFluidTank__impl(idx, fluid);
    if (onResult != null) {
    }
  }

  function rpcSetActiveSkills(_: hl.types.ArrayObj) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@10606
      if (!this.networkAllow(1, 6, this.__host.self.ownerObject)) {
        // networkGetName@10687
        var fieldName = this.networkGetName(6, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 6);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, null)) {
          continue;
        }
        if (inputActiveSkills == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
          break;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(inputActiveSkills.length + 1);
        while (inputActiveSkills.length > 0) {
          if (inputActiveSkills.length <= 0) {
          }
          0++;
          // addString@5139
          this.__host.clients.array[0].ctx.addString(inputActiveSkills.array[0]);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, null));
      }
      return;
    }
    // rpcSetActiveSkills__impl@10644
    this.rpcSetActiveSkills__impl(inputActiveSkills);
  }

  function rpcConsumeInstantSkillDurability(_: <none>) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@10606
      if (!this.networkAllow(1, 7, this.__host.self.ownerObject)) {
        // networkGetName@10687
        var fieldName = this.networkGetName(7, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 7);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, null)) {
          continue;
        }
        // addString@5139
        this.__host.clients.array[0].ctx.addString(skillKind);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, null));
      }
      return;
    }
    // rpcConsumeInstantSkillDurability__impl@10645
    this.rpcConsumeInstantSkillDurability__impl(skillKind);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
    if (b1 && 2 != 0) {
      // addInt@5121
      ctx.addInt(this.ftoil);
    }
    if (b1 && 4 != 0) {
      // addFloat@5124
      ctx.addFloat(this.ftoilAdjust);
    }
    if (b1 && 8 != 0) {
      if (this.tanks == null) {
      }
      if (this.tanks.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.tanks.array.length + 1);
        while (this.tanks.array.length > 0) {
          if (this.tanks.array.length <= 0) {
          }
          0++;
          if (this.tanks.array.array[0] == null) {
            // addByte@5118
            ctx.addByte(0);
          }
          // serialize@20109
          this.tanks.array.array[0].serialize(ctx);
        }
      }
    }
    if (b1 && 16 != 0) {
      // addFloat@5124
      ctx.addFloat(this.power);
    }
    if (b1 && 32 != 0) {
      // addFloat@5124
      ctx.addFloat(this.heat);
    }
    if (b1 && 64 != 0) {
      // set@533
      ctx.usedEnums.set("st.HeatState", true);
      // doSerialize@36205
      doSerialize(ctx, this.heatState);
    }
    if (b1 && 128 != 0) {
      // addFloat@5124
      ctx.addFloat(this.crushing);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      // getInt@5133
      // set_ftoil@10656
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4 != 0) {
      this.__host.isSyncingProperty = 2;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_ftoilAdjust@10659
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8 != 0) {
      this.__host.isSyncingProperty = 3;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg14++;
          reg16++;
          ctx.inPos = reg16;
          // get@351
          if (ctx.input.get(ctx.inPos) == 0) {
            var e0 = null;
          }
          ctx.inPos--;
          ctx.inPos = ctx.inPos;
          // doUnserialize@20116
          e0 = doUnserialize(ctx);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      } else {
        while (<none>(alloc_array([missing expr], 0)).length > 0) {
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          }
          0++;
          if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
            if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
            }
            if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
              new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
            }
            // bindHost@6884
            <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set_tanks@10662
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16 != 0) {
      this.__host.isSyncingProperty = 4;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_power@10605
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 32 != 0) {
      this.__host.isSyncingProperty = 5;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_heat@10603
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 64 != 0) {
      this.__host.isSyncingProperty = 6;
      // doUnserialize@36206
      var __e = doUnserialize(ctx);
      // set_heatState@10669
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 128 != 0) {
      this.__host.isSyncingProperty = 7;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_crushing@10672
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 254;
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
        var power = null;
        var heat = null;
        var heatState = null;
        var crushing = null;
        // getFloat@358
        power = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        heat = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // doUnserialize@36206
        var __e = doUnserialize(__ctx);
        // getFloat@358
        crushing = __ctx.input.getFloat(__ctx.inPos);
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
            // networkAllow@10606
          }
        }
        if (!this.networkAllow(1, 1, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // flushState__impl@10610
        flushState__impl(this, power, heat, __e, crushing);
      case 2:
        var fluid = null;
        var amount = null;
        // getString@5142
        var v0 = __ctx.getString();
        // getInt@5133
        amount = __ctx.getInt();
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
            // networkAllow@10606
          }
        }
        if (!this.networkAllow(1, 2, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // consumeFluid__impl@10621
        this.consumeFluid__impl(v0, amount);
      case 3:
        var idx = null;
        // getInt@5133
        idx = __ctx.getInt();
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
            // networkAllow@10606
          }
        }
        if (!this.networkAllow(1, 3, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // clearTank__impl@10622
        var result = this.clearTank__impl(idx);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 4:
        var fromIdx = null;
        var toIdx = null;
        var target = null;
        // getInt@5133
        fromIdx = __ctx.getInt();
        // getInt@5133
        toIdx = __ctx.getInt();
        // getRef@5162
        target = __ctx.getRef(ent.$Ship, ent.$Ship.__clid);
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
            // networkAllow@10606
          }
        }
        if (!this.networkAllow(1, 4, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // transferFluid__impl@10623
        result = this.transferFluid__impl(fromIdx, toIdx, target);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 5:
        idx = null;
        fluid = null;
        // getInt@5133
        idx = __ctx.getInt();
        // getString@5142
        v0 = __ctx.getString();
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
            // networkAllow@10606
          }
        }
        if (!this.networkAllow(1, 5, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminFillFluidTank__impl@10624
        result = this.adminFillFluidTank__impl(idx, v0);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 6:
        var inputActiveSkills = null;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          inputActiveSkills = null;
        } else {
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          inputActiveSkills = <none>(alloc_array([missing expr], 0));
          while (__ctx.getInt() > 0) {
            reg31++;
            // getString@5142
            var e0 = __ctx.getString();
            if (inputActiveSkills.length <= 0) {
              // __expand@84
              inputActiveSkills.__expand(0);
            }
            inputActiveSkills.array[0] = e0;
          }
        }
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
            // networkAllow@10606
          }
        }
        if (!this.networkAllow(1, 6, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // rpcSetActiveSkills__impl@10644
        this.rpcSetActiveSkills__impl(inputActiveSkills);
      case 7:
        var skillKind = null;
        // getString@5142
        v0 = __ctx.getString();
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
            // networkAllow@10606
          }
        }
        if (!this.networkAllow(1, 7, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // rpcConsumeInstantSkillDurability__impl@10645
        this.rpcConsumeInstantSkillDurability__impl(v0);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = [unknown enum variant];
    alloc_array([missing expr], 4)[1] = [unknown enum variant];
    alloc_array([missing expr], 4)[2] = PEnum("st.HeatState");
    alloc_array([missing expr], 4)[3] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    alloc_array([missing expr], 2)[1] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = PSerializable("ent.Ship");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    alloc_array([missing expr], 2)[1] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PArray([unknown enum variant]);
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
        return "ftoil";
        return "ftoilAdjust";
        return "tanks";
        return "power";
        return "heat";
        return "heatState";
        return "crushing";
        return "flushState";
        return "consumeFluid";
        return "clearTank";
        return "transferFluid";
        return "adminFillFluidTank";
        return "rpcSetActiveSkills";
        return "rpcConsumeInstantSkillDurability";
    }
  }
}

class st.$ContributorSource extends hl.Enum {

  dynamic function ItemTag(): other {
    return ItemTag(reg0);
  }

  dynamic function Module(): other {
    return Module(reg0);
  }
}

class st.$ShipSystems extends hl.Class {
  var updatePressure_regen: Float;
  var updatePressure__pressure_30147: shiro.debug.GenWatchObj;
  var updatePressure__overpressure_30206: shiro.debug.GenWatchObj;
  var updatePressure__crushing_30273: shiro.debug.GenWatchObj;
  var updateHeat__naturalHeatChange_26304: shiro.debug.GenWatchObj;
  var updateHeat__rawActiveHeat_26377: shiro.debug.GenWatchObj;
  var updateHeat__byproductHeatProd_26442: shiro.debug.GenWatchObj;
  var updateHeat__heatNoCM_26515: shiro.debug.GenWatchObj;
  var updateHeat__externalTemperature_26570: shiro.debug.GenWatchObj;
  var updateLights__underwaterFactor_10100: shiro.debug.GenWatchObj;
  var updateLights__isInLight_10377: shiro.debug.GenWatchObj;
  var updateLights__shadowFactor_10435: shiro.debug.GenWatchObj;
  var updateLights___if_ship_planet_isAsteroid_var_light_ship_planet_getSunLight_coord_lat_coord_lon_coord_alt_light_else_Math_NaN_10500: shiro.debug.GenWatchObj;
  var updateLights__coord_lat_10730: shiro.debug.GenWatchObj;
  var updateLights__coord_lon_10783: shiro.debug.GenWatchObj;
  var updateLights__coord_alt_10836: shiro.debug.GenWatchObj;
  var __clid: Int;

  dynamic function doSerialize(__this: st.ShipSystems) {
    // addInt@5121
    __ctx.addInt(__this.ftoil);
    // addFloat@5124
    __ctx.addFloat(__this.ftoilAdjust);
    if (__this.tanks == null) {
    }
    if (__this.tanks.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.tanks.array.length + 1);
      while (__this.tanks.array.length > 0) {
        if (__this.tanks.array.length <= 0) {
        }
        0++;
        if (__this.tanks.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // serialize@20109
        __this.tanks.array.array[0].serialize(__ctx);
      }
    }
    // addFloat@5124
    __ctx.addFloat(__this.power);
    // addFloat@5124
    __ctx.addFloat(__this.heat);
    // set@533
    __ctx.usedEnums.set("st.HeatState", true);
    // doSerialize@36205
    doSerialize(__ctx, __this.heatState);
    // addFloat@5124
    __ctx.addFloat(__this.crushing);
  }

  dynamic function __constructor__(_: ent.Ship) {
    // alloc_array@333
    // <none>@334
    this.clientLastSentActiveSkills = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.activeSkills = <none>(alloc_array([missing expr], 0));
    this.coldFactor = 0;
    this.heatState = [unknown enum variant];
    this.toolEfficiency = 1;
    this.boostConsumption = 0;
    this.powerLost = 0;
    this.powerWaste = 0;
    this.powerGained = 0;
    this.powerConso = 0;
    this.powerProd = 0;
    this.grossPowerDiff = 0;
    this.batteryState = [unknown enum variant];
    this.ftoilAdjust = 1;
    this.lastSync = 0;
    this.SYNC_DELAY = 1;
    // __constructor__@5334
    __constructor__(this, ship);
    this.ship = ship;
    // getClass@15771
    if (getClass(this) == st.$ShipSystems) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doUnserialize(__this: st.ShipSystems) {
    // getInt@5133
    // set_ftoil@10656
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_ftoilAdjust@10659
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg13++;
        reg15++;
        __ctx.inPos = reg15;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          var e0 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@20116
        e0 = doUnserialize(__ctx);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_tanks@10662
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_power@10605
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_heat@10603
    // doUnserialize@36206
    var __e = doUnserialize(__ctx);
    // set_heatState@10669
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_crushing@10672
  }
}

static function <none>(items: st.ShipSystems, attr: hl.types.ArrayObj, src: other, _: other) {
  // alloc_array@333
  // <none>@334
  var contribs = <none>(alloc_array([missing expr], 0));
  var tot = 0;
  while (attr.length > 0) {
    if (attr.length <= 0) {
      var i = null;
    }
    i = attr.array[0];
    0++;
    switch (reg3.constructorIndex) {
      case 0:
        var m = reg3.0;
        var val = i.<field8>(src.id, m.kind, null, null);
      case 1:
        val = i.<field9>(src.id, null, null);
    }
    if (val == 0) {
      continue;
    }
    if (src.id != "PowerProduction") {
      val = -val;
    }
    // getKind@6667
    // push@64
    tot = tot + val;
  }
  if (contribs.length > 0) {
    // push@64
  }
}

static function <none>(m: Function, _: logic.Module) {
  if (reg1.kind == "Empty") {
    // alloc_array@333
    // <none>@334
    var groups = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    while (reg1.itemEquipmentIds.length > 0) {
      if (reg1.itemEquipmentIds.length <= 0) {
      }
      reg15++;
      // toItem@10728
      // push@64
    }
    while (<none>(alloc_array([missing expr], 0)).length > 0) {
      if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        var item = null;
      }
      item = <none>(alloc_array([missing expr], 0)).array[0];
      0++;
      if (item.<field11>(null) == null) {
      }
      if (item.<field11>(null). == null) {
      }
      while (new haxe.iterators.MapKeyValueIterator@12961(item.<field11>(null)).hasNext()) {
        var attrId = new haxe.iterators.MapKeyValueIterator@12961(item.<field11>(null)).next().key;
        var attrV = new haxe.iterators.MapKeyValueIterator@12961(item.<field11>(null)).next().value;
        // get@532
        var attr = $Data.attribute.byId.get(attrId);
        if (attr.props.flags && 1 << 13 == 0) {
          continue;
        }
        var g = null;
        while (groups.length > 0) {
          if (groups.length <= 0) {
          }
          0++;
          if (groups.array[0].attr == attrId) {
            // getInfo@6670
            if (groups.array[0].tag == item.getInfo().props.tag) {
              g = groups.array[0];
              break;
            }
          }
        }
        if (g != null) {
          // push@64
        }
        // getInfo@6670
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = item;
        // <none>@334
        // push@64
      }
    }
    while (reg23.length > 0) {
      if (reg23.length <= 0) {
        g = null;
      }
      g = reg23.array[0];
      0++;
      // get@532
      m(g.items, $Data.attribute.byId.get(g.attr), ItemTag(g.tag));
    }
  } else {
    groups = new haxe.ds.ObjectMap@347();
    // alloc_array@333
    // <none>@334
    while (reg1.itemEquipmentIds.length > 0) {
      if (reg1.itemEquipmentIds.length <= 0) {
      }
      reg15++;
      // toItem@10728
      // push@64
    }
    while (<none>(alloc_array([missing expr], 0)).length > 0) {
      if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        item = null;
      }
      item = <none>(alloc_array([missing expr], 0)).array[0];
      0++;
      // alloc_array@333
      // <none>@334
      var attributes = <none>(alloc_array([missing expr], 0));
      // getInfo@6670
      while (item.getInfo().props.skills.length > 0) {
        reg14++;
        if (item.getInfo().props.skills.length <= 0) {
          var s = null;
        }
        s = item.getInfo().props.skills.array[0];
        if (s.skill == reg1.kind) {
          while (s.attributes.length > 0) {
            reg15++;
            if (s.attributes.length <= 0) {
              var a = null;
            }
            a = s.attributes.array[0];
            // get_attr@1516
            // indexOf@75
            if (0 > attributes.indexOf(get_attr(a), null)) {
              // push@64
            }
          }
        }
      }
      while (attributes.length > 0) {
        if (attributes.length <= 0) {
          a = null;
        }
        a = attributes.array[0];
        0++;
        if (a.props.flags && 1 << 13 == 0) {
          continue;
        }
        // exists@2569
        if (groups.exists(a)) {
          // get@2568
          // push@64
        }
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = item;
        // <none>@334
        // set@2567
        groups.set(a, <none>(alloc_array([missing expr], 1)));
      }
    }
    if (groups == null) {
    } else {
      if (groups. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(groups).hasNext()) {
      attr = new haxe.iterators.MapKeyValueIterator@12961(groups).next().key;
      var items = new haxe.iterators.MapKeyValueIterator@12961(groups).next().value;
      m(items, attr, Module(reg1));
    }
  }
}

static function <none>(m: st.ShipSystems, _: logic.Module) {
  if (reg1.kind == "Empty") {
    var found = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    while (reg1.itemEquipmentIds.length > 0) {
      if (reg1.itemEquipmentIds.length <= 0) {
      }
      reg14++;
      // toItem@10728
      // push@64
    }
    while (<none>(alloc_array([missing expr], 0)).length > 0) {
      if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        var item = null;
      }
      item = <none>(alloc_array([missing expr], 0)).array[0];
      0++;
      var val = item.<field9>("ActiveHeatGeneration", null, null);
      if (val == 0) {
        continue;
      }
      // getInfo@6670
      var tagId = item.getInfo().props.tag;
      // get@532
      var prevVal = found.get(tagId);
      if (prevVal != null) {
      }
      // set@533
      found.set(tagId, 0 + val);
    }
    if (found == null) {
    } else {
      if (found. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(found).hasNext()) {
      var t = new haxe.iterators.MapKeyValueIterator@12961(found).next().key;
      val = new haxe.iterators.MapKeyValueIterator@12961(found).next().value;
      new dynobj@10325()["source"] = ItemTag(t);
      new dynobj@10325()["baseValue"] = val;
      new dynobj@10325()["curValue"] = 0;
      // push@64
    }
    // getAttribute@8863
    var engineHeat = m.ship.getAttribute("EngineHeatGeneration");
    new dynobj@10325()["source"] = ItemTag("Engine");
    new dynobj@10325()["baseValue"] = engineHeat;
    new dynobj@10325()["curValue"] = 0;
    // push@64
    // getAttribute@8863
    var boostHeat = m.ship.getAttribute("BoosterHeatGeneration");
    new dynobj@10325()["source"] = ItemTag("Booster");
    new dynobj@10325()["baseValue"] = boostHeat;
    new dynobj@10325()["curValue"] = 0;
    // push@64
  } else {
    // getAttribute@10723
    val = reg1.getAttribute("ActiveHeatGeneration");
    if (val == 0) {
      return;
    }
    // getAttribute@10723
    // push@64
  }
}

static function <none>(a: other, b: other): Int {
  return -1;
  return 1;
  if (b.total <= 0) {
  }
  switch (a.source.constructorIndex) {
    case 0:
      var m1 = a.source.0;
      switch (b.source.constructorIndex) {
        case 0:
          var m2 = b.source.0;
          // dyn_compare@16406
          return dyn_compare(m1.kind, m2.kind);
          return -1;
      }
    case 1:
      var t1 = a.source.0;
      switch (b.source.constructorIndex) {
        case 0:
          return 1;
          var t2 = b.source.0;
          // dyn_compare@16406
          return dyn_compare(t1, t2);
      }
  }
  return 0;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(t: st.FluidTank): Float {
  return t.quantity;
}

static function <none>(_: st.ShipSystems): Bool {
  if (reg0.heatState == [unknown enum variant]) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (reg0.ship != get_value(st.$State.CURRENT_MODE).0.me.currentShip) {
    }
    return false;
  }
  return true;
}

static function <none>(_: st.ShipSystems): Bool {
  if (reg0.heatState == [unknown enum variant]) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (reg0.ship != get_value(st.$State.CURRENT_MODE).0.me.currentShip) {
    }
    return false;
  }
  return true;
}

static function <none>(_: st.ShipSystems): Bool {
  if (reg0.heatState == [unknown enum variant]) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (reg0.ship != get_value(st.$State.CURRENT_MODE).0.me.currentShip) {
    }
    return false;
  }
  return true;
}

static function <none>(_: st.ShipSystems): Bool {
  if (reg0.heatState == [unknown enum variant]) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (reg0.ship != get_value(st.$State.CURRENT_MODE).0.me.currentShip) {
    }
    return false;
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg7++;
  reg1.inPos = reg7;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
  }
  return true;
}

