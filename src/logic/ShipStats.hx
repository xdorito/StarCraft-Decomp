// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.ShipStats {
  var data: st.dat.Ship;
  var weight: Float;
  var frame: Float;
  var hull: Float;
  var integrity: Float;
  var sysSupport: Float;
  var sysReq: Float;
  var sysMalus: Float;
  var force: Float;
  var thrust: Float;
  var accelFactor: Float;
  var speedFactor: Float;
  var boostSpeedFactor: Float;
  var maxSpaceSpeed: Float;
  var maxSpaceBoostSpeed: Float;
  var maxOrbitSpeed: Float;
  var maxOrbitBoostSpeed: Float;
  var maxLiquidSpeed: Float;
  var maxLiquidBoostSpeed: Float;
  var maxCombatSpeed: Float;
  var maxCombatBoostSpeed: Float;
  var thrustBonusUpwards: Float;
  var maneuvrability: Float;
  var accelerationTime: Float;
  var currentDecoPoints: Int;
  var maxDecoPoints: Int;
  var ftoilStorage: Int;
  var efficiency: Float;
  var heatCapacity: Float;
  var heatInterface: Float;
  var heatDissipation: Float;
  var heatGeneration: Float;
  var powerStorage: Float;
  var batteryChargeSpeed: Float;
  var batteryEfficiency: Float;
  var batteryHalfLife: Float;
  var batteryWaste: Float;
  var pressureResistance: Float;

  static function __constructor__(data: logic.ShipStats, _: st.dat.Ship) {
    this.maneuvrability = 1;
    // setData@10812
    this.setData(data);
  }

  function setData(_: st.dat.Ship) {
    this.data = data;
    // calcStats@10816
    this.calcStats();
  }

  function getPointsValue(): Int {
    var ptf = $Const.ShipPointsHullCoeff * this.hull + $Const.ShipPointsSupportCoeff * this.sysSupport;
    // math_floor@619
    return math_floor($Const.ShipPointsCoeff * ptf);
  }

  function getAttribute(_: <none>): Float {
    if (a != null) {
      if (a.length == 16) {
        // string_compare@2484
      }
    }
    if (string_compare(a.bytes, "AccelerationTime", a.length) != 0) {
      if (a != null) {
        if (a.length == 18) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(a.bytes, "BatteryChargeSpeed", a.length) != 0) {
      if (a != null) {
        if (a.length == 17) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(a.bytes, "BatteryEfficiency", a.length) != 0) {
      if (a != null) {
        if (a.length == 14) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(a.bytes, "BatteryWastage", a.length) != 0) {
      if (a != null) {
        if (a.length == 14) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(a.bytes, "DecoPointsCost", a.length) != 0) {
      if (a != null) {
        if (a.length == 17) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(a.bytes, "HeatInterfaceShip", a.length) != 0) {
      if (a != null) {
        if (a.length == 4) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(a.bytes, "Hull", a.length) != 0) {
      if (a != null) {
        if (a.length == 9) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(a.bytes, "Integrity", a.length) != 0) {
      if (a != null) {
        if (a.length == 14) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(a.bytes, "Maneuvrability", a.length) != 0) {
      if (a != null) {
        if (a.length == 13) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(a.bytes, "MaxBoostSpeed", a.length) != 0) {
      if (a != null) {
        if (a.length == 13) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(a.bytes, "MaxDecoPoints", a.length) != 0) {
      if (a != null) {
        if (a.length == 8) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(a.bytes, "MaxSpeed", a.length) != 0) {
      if (a != null) {
        if (a.length == 16) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(a.bytes, "SystemEfficiency", a.length) != 0) {
      if (a != null) {
        if (a.length == 17) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(a.bytes, "SystemRequirement", a.length) != 0) {
      if (a != null) {
        if (a.length == 13) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(a.bytes, "SystemSupport", a.length) != 0) {
      // getAttribute@10774
      return this.data.getAttribute(a);
      return this.accelerationTime;
      return this.batteryChargeSpeed;
      return this.batteryEfficiency;
      return this.batteryWaste;
      return this.currentDecoPoints;
      return this.heatInterface;
      return this.hull;
      return this.integrity;
      return this.maneuvrability;
      return this.maxSpaceBoostSpeed;
      return this.maxDecoPoints;
      return this.maxSpaceSpeed;
      return this.efficiency;
      return this.sysReq;
    }
    return this.sysSupport;
  }

  function getAttributes(sorted: <none>, _: other): hl.types.ArrayBytes_Float {
    sorted = if (sorted == null) {
      false;
    } else {
      sorted;
    };
    // getAttributes@10781
    return this.data.getAttributes(a, sorted);
  }

  function calcStats() {
    // getAttribute@10774
    this.weight = this.data.getAttribute("ShipWeight");
    // getAttribute@10774
    this.frame = this.data.getAttribute("Frame");
    // getAttribute@10774
    this.hull = this.data.getAttribute("Hull");
    if (this.frame == 0) {
    }
    this.integrity = 2 - $Const.ShipStatIntegrityFactor * this.weight * this.weight / this.frame;
    // math_floor@619
    this.hull = math_floor(this.hull * this.integrity);
    var normalization = $Const.ShipStatSysSupportNormalization;
    // getAttribute@10774
    // math_pow@620
    this.sysSupport = normalization * math_pow(this.data.getAttribute("SystemSupport") / normalization, $Const.ShipStatSysSupportScale);
    // getAttribute@10774
    this.sysReq = this.data.getAttribute("SystemRequirement");
    // getAttribute@10774
    this.sysMalus = this.data.getAttribute("SystemMalusForShipPoints");
    // getAttribute@10774
    this.force = this.data.getAttribute("EngineForce");
    this.thrust = 0;
    var sumThrust = 0;
    // getAttributes@10781
    while (this.data.getAttributes("EngineThrust", true).length > 0) {
      if (this.data.getAttributes("EngineThrust", true).length <= 0) {
        var t = 0;
      }
      t = this.data.getAttributes("EngineThrust", true).bytes[0 << 3];
      var i = 0;
      i++;
      // math_pow@620
      var et = t * math_pow($Const.ShipStatMultiThrustScale, i);
      this.thrust = this.thrust + et;
      sumThrust = sumThrust + t;
    }
    this.thrustBonusUpwards = 0;
    // getItemsOfType@10777
    while (this.data.getItemsOfType("ShipEngine").length > 0) {
      if (this.data.getItemsOfType("ShipEngine").length <= 0) {
        var thruster = null;
      }
      thruster = this.data.getItemsOfType("ShipEngine").array[0];
      0++;
      var b = thruster.<field9>("EngineThrustBonusUpwards", null, null);
      if (b == 0) {
        continue;
      }
      t = thruster.<field9>("EngineThrust", null, null);
      this.thrustBonusUpwards = this.thrustBonusUpwards + t / sumThrust * b;
    }
    var accelFactorScale = if (this.weight == 0) {
      0;
    } else {
      // math_pow@620
      math_pow(this.thrust / this.weight, $Const.ShipStatAccelFactorPower);
    };
    this.accelFactor = $Const.ShipStatAccelFactorMult * accelFactorScale;
    var speedFactorScale = $Const.ShipStatSpeedFactorThrustScale * this.thrust + $Const.ShipStatSpeedFactorForceScale * this.force - this.weight;
    speedFactorScale = 0;
    if (this.weight == 0) {
    }
    this.speedFactor = $Const.ShipStatSpeedFactorScale * speedFactorScale / this.weight;
    var boostThrust = 0;
    // getAttributes@10781
    while (this.data.getAttributes("BoostThrust", true).length > 0) {
      if (this.data.getAttributes("BoostThrust", true).length <= 0) {
        t = 0;
      }
      t = this.data.getAttributes("BoostThrust", true).bytes[0 << 3];
      i = 0;
      i++;
      // math_pow@620
      et = t * math_pow($Const.ShipStatMultiBoostThrustScale, i);
      boostThrust = boostThrust + et;
    }
    var boostSpeedFactorScale = $Const.ShipStatBoostSpeedFactorThrustScale * boostThrust;
    if (this.weight == 0) {
    }
    this.boostSpeedFactor = $Const.ShipStatBoostSpeedFactorScale * boostSpeedFactorScale / this.weight;
    if (this.sysSupport == 0) {
    }
    this.efficiency = 2 - this.sysReq / this.sysSupport;
    this.speedFactor = this.speedFactor * this.efficiency;
    var spaceSF = $Const.ShipStatSpaceSpeedFactor;
    // math_pow@620
    this.maxSpaceSpeed = $Const.ShipStatDefaultSpaceSpeed * 1 + spaceSF * math_pow(this.speedFactor, $Const.ShipStatSpaceSpeedPower) / 1 + spaceSF;
    // math_pow@620
    this.maxSpaceBoostSpeed = this.maxSpaceSpeed + $Const.ShipStatDefaultSpaceBoostSpeed * math_pow(this.boostSpeedFactor, $Const.ShipStatSpaceBoostSpeedPower);
    var orbitSF = $Const.ShipStatOrbitSpeedFactor;
    // math_pow@620
    this.maxOrbitSpeed = $Const.ShipStatDefaultOrbitSpeed * 1 + orbitSF * math_pow(this.speedFactor, $Const.ShipStatOrbitSpeedPower) / 1 + orbitSF;
    // math_pow@620
    this.maxOrbitBoostSpeed = this.maxOrbitSpeed + $Const.ShipStatDefaultOrbitBoostSpeed * math_pow(this.boostSpeedFactor, $Const.ShipStatOrbitBoostSpeedPower);
    var liquidSF = $Const.ShipStatLiquidSpeedFactor;
    // math_pow@620
    this.maxLiquidSpeed = $Const.ShipStatDefaultLiquidSpeed * 1 + liquidSF * math_pow(this.speedFactor, $Const.ShipStatLiquidSpeedPower) / 1 + liquidSF;
    // math_pow@620
    this.maxLiquidBoostSpeed = this.maxLiquidSpeed + $Const.ShipStatDefaultLiquidBoostSpeed * math_pow(this.boostSpeedFactor, $Const.ShipStatLiquidBoostSpeedPower);
    var combatSF = $Const.ShipStatCombatSpeedFactor;
    // math_pow@620
    this.maxCombatSpeed = $Const.ShipStatDefaultCombatSpeed * 1 + combatSF * math_pow(this.speedFactor, $Const.ShipStatCombatSpeedPower) / 1 + combatSF;
    // math_pow@620
    this.maxCombatBoostSpeed = this.maxCombatSpeed + $Const.ShipStatDefaultCombatBoostSpeed * math_pow(this.boostSpeedFactor, $Const.ShipStatCombatBoostSpeedPower);
    // getAttribute@10774
    this.ftoilStorage = this.data.getAttribute("FTOilStorage");
    // getAttribute@10774
    this.heatCapacity = this.data.getAttribute("HeatCapacity");
    // getAttribute@10774
    // math_pow@620
    this.heatInterface = $Const.ShipStatHeatInterfaceScale * math_pow(this.data.getAttribute("HeatInterfaceParts"), $Const.ShipStatHeatInterfacePower);
    // getAttribute@10774
    this.heatDissipation = this.data.getAttribute("HeatDissipation");
    // getAttribute@10774
    this.heatGeneration = this.data.getAttribute("HeatGeneration");
    // getAttribute@10774
    this.powerStorage = this.data.getAttribute("PowerStorage");
    this.batteryChargeSpeed = 0;
    this.batteryEfficiency = 0;
    this.batteryWaste = 0;
    // getAttributes@10781
    if (this.data.getAttributes("BatteryChargeSpeed", false).length <= 0) {
    }
    while (this.data.getAttributes("BatteryChargeSpeed", false).length > 1) {
      reg15++;
      if (this.data.getAttributes("BatteryChargeSpeed", false).length <= 1) {
      }
    }
    var maxCS = this.data.getAttributes("BatteryChargeSpeed", false).bytes[1 << 3];
    var efficiencyFactor = 0;
    // getItemsWithTag@10778
    while (this.data.getItemsWithTag("Battery").length > 0) {
      if (this.data.getItemsWithTag("Battery").length <= 0) {
        var battery = null;
      }
      battery = this.data.getItemsWithTag("Battery").array[0];
      0++;
      var cs = battery.<field9>("BatteryChargeSpeed", null, null);
      var pow = battery.<field9>("PowerStorage", null, null);
      // math_pow@620
      var singleCS = cs * math_pow(cs / maxCS, 1 - pow / this.powerStorage);
      this.batteryChargeSpeed = this.batteryChargeSpeed + singleCS;
      this.batteryEfficiency = this.batteryEfficiency + battery.<field9>("BatteryEfficiency", null, null) * cs * pow;
      efficiencyFactor = efficiencyFactor + cs * pow;
      this.batteryWaste = this.batteryWaste + battery.<field9>("BatteryWastage", null, null) * pow;
    }
    if (efficiencyFactor != 0) {
      this.batteryEfficiency = this.batteryEfficiency / efficiencyFactor;
    }
    if (this.batteryEfficiency != 0) {
      // math_log@624
      this.batteryHalfLife = math_log(2) * this.batteryChargeSpeed / this.batteryEfficiency;
    }
    if (this.powerStorage != 0) {
      this.batteryWaste = this.batteryWaste / this.powerStorage;
    }
    this.pressureResistance = $Const.PressureShipResistance;
    // getAttribute@10774
    var sum = this.data.getAttribute("SteeringStrength");
    // math_pow@620
    this.maneuvrability = $Const.ShipManeuvrabilityScale * sum / math_pow(this.weight, $Const.ShipManeuvrabilityWeightPower);
    // computeIntegral@22933
    var integral = computeIntegral($Const.ShipAccelCurve, null, null, null);
    var strength = $Const.ShipAcceleration * this.accelFactor;
    this.accelerationTime = 1 / integral * strength;
    // getAttribute@10774
    // math_ceil@621
    this.currentDecoPoints = math_ceil(this.data.getAttribute("DecoPointsCost"));
    // getAttribute@10774
    // math_ceil@621
    this.maxDecoPoints = math_ceil(this.data.getAttribute("ShipDecoSupport") * $Const.ShipDecoSupportCoeff);
  }

  function appendErrors(_: hl.types.ArrayObj) {
    // alloc_array@333
    // <none>@334
    var skills = <none>(alloc_array([missing expr], 0));
    // getAvailableSkills@10782
    while (this.data.getAvailableSkills().length > 0) {
      if (this.data.getAvailableSkills().length <= 0) {
        var s = null;
      }
      s = this.data.getAvailableSkills().array[0];
      0++;
      // get@532
      // push@64
    }
    // closure capture
    <construct0>().0 = skills;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@37254
    var hasSkillAttribute = (attr: other, _: <none>) -> {
      var found = false;
      while (attr.0.length > 0) {
        if (attr.0.length <= 0) {
          var s = null;
        }
        s = attr.0.array[0];
        0++;
        // getAttribute@20617
        found = true;
        break;
        // getParts@10769
        while (attr.1.data.getParts().length > 0) {
          if (attr.1.data.getParts().length <= 0) {
            var p = null;
          }
          p = attr.1.data.getParts().array[0];
          0++;
          found = true;
          break;
        }
        if (found) {
          break;
        }
      }
      return found;
    };
    // push@64
    // push@64
    // push@64
    // push@64
    if (this.powerStorage == 0) {
      // push@64
    }
    // getAttribute@10774
    if (this.data.getAttribute("PowerProduction") == 0) {
      if (!hasSkillAttribute("PowerProduction")) {
        // push@64
      }
    }
  }
}

class logic.$ShipStats extends hl.Class {

  dynamic function __constructor__(_: st.dat.Ship) {
    this.maneuvrability = 1;
    // setData@10812
    this.setData(data);
  }
}

static function <none>(attr: other, _: <none>): Bool {
  var found = false;
  while (attr.0.length > 0) {
    if (attr.0.length <= 0) {
      var s = null;
    }
    s = attr.0.array[0];
    0++;
    // getAttribute@20617
    found = true;
    break;
    // getParts@10769
    while (attr.1.data.getParts().length > 0) {
      if (attr.1.data.getParts().length <= 0) {
        var p = null;
      }
      p = attr.1.data.getParts().array[0];
      0++;
      found = true;
      break;
    }
    if (found) {
      break;
    }
  }
  return found;
}

