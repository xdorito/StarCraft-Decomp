// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.base.$Network extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.producers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.sinks = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.powerStorages = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.connectors = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.allBuildings = <none>(alloc_array([missing expr], 0));
  }
}

class st.base.SpaceBaseNetworks {
  var networks: hl.types.ArrayObj;
  var spaceBase: ent.SpaceBase;

  static function __constructor__(spaceBase: st.base.SpaceBaseNetworks, _: ent.SpaceBase) {
    this.spaceBase = spaceBase;
    // alloc_array@333
    // <none>@334
    this.networks = <none>(alloc_array([missing expr], 0));
  }

  function update(_: Float) {
    while (this.networks.length > 0) {
      if (this.networks.length <= 0) {
        var n = null;
      }
      n = this.networks.array[0];
      0++;
      // updateNetwork@17370
      this.updateNetwork(n, dt);
    }
  }

  function updateNetwork(dt: st.base.Network, _: Float) {
    // calculateTotalDemand@17373
    this.calculateTotalDemand(network);
    // calculateTotalOffer@17375
    this.calculateTotalOffer(network);
    // calculateCurrentProduction@17374
    this.calculateCurrentProduction(network);
    var remainingProduction = network.currentProduction * dt;
    var remainingProductionAbs = -remainingProduction;
    remainingProductionAbs = remainingProduction;
    var isStore = true;
    isStore = false;
    var remainingPowerStorages = network.powerStorages.length;
    var consummedPower = 0;
    while (network.powerStorages.length > 0) {
      if (network.powerStorages.length <= 0) {
        var p = null;
      }
      p = network.powerStorages.array[0];
      0++;
      p.chargeMode = [unknown enum variant];
      var shared = remainingProductionAbs / remainingPowerStorages;
      if (isStore) {
        // storePower@6583
        remainingProductionAbs = remainingProductionAbs - p.storePower(shared);
      }
      // consumePower@6584
      var consumed = p.consumePower(shared);
      remainingProductionAbs = remainingProductionAbs - consumed;
      consummedPower = consummedPower + consumed;
      remainingPowerStorages--;
    }
    var consummedPowerAsOffer = if (dt == 0) {
      0;
    } else {
      consummedPower / dt;
    };
    var actualOffer = network.totalOffer + consummedPowerAsOffer;
    if (network.totalDemand != 0) {
    }
    network.powerRatio = 1;
    // eval@17872
    // math_round@16697
    network.powerEfficiency = 1;
  }

  function bake() {
    // resize@83
    this.networks.resize(0);
    // closure : <none>@41883
    if ((b: ent.b.BaseBuilding) -> {
      // getAttribute@5722
      if (b.getAttribute("EnergyOffer") <= 0) {
        // getAttribute@5722
      }
      if (b.getAttribute("EnergyStockCapacity") <= 0) {
      }
      return true;
    } == null) {
    } else {
      // closure : <none>@41884
    }
    // filter@22421
    var sources = filter(this.spaceBase.buildings, (b: ent.b.BaseBuilding) -> {
      // getAttribute@5722
      if (b.getAttribute("EnergyOffer") <= 0) {
        // getAttribute@5722
      }
      if (b.getAttribute("EnergyStockCapacity") <= 0) {
      }
      return true;
    }.<none>);
    while (sources.length > 0) {
      if (sources.length <= 0) {
        var g = null;
      }
      g = sources.array[0];
      0++;
      // isInAnyNetwork@17376
      if (this.isInAnyNetwork(g)) {
        continue;
      }
      var network = new st.base.Network@1187();
      network.id = this.networks.length;
      // push@64
      // isOfType@387
      if (isOfType(g, ent.b.$PowerStorage)) {
        // check@14
        if (ent.b.$PowerStorage.check(g)) {
        }
        // push@64
      }
      if (g.<field115>()) {
        // push@64
      }
      if (g.<field116>()) {
        // push@64
      }
      // push@64
      // bakeNetwork@17378
      this.bakeNetwork(g, network);
    }
    while (this.networks.length > 0) {
      if (this.networks.length <= 0) {
        var n = null;
      }
      n = this.networks.array[0];
      0++;
      // updateNetwork@17370
      this.updateNetwork(n, 0);
    }
    if (this.spaceBase.buildings == null) {
    }
    while (this.spaceBase.buildings.array.length > 0) {
      reg9++;
      if (this.spaceBase.buildings.array.length <= 0) {
        var b = null;
      }
      b = this.spaceBase.buildings.array.array[0];
      // getNetwork@17377
      b.network = this.getNetwork(b);
      // countConnectors@5772
      b.countConnectors();
    }
  }

  function clear() {
    if (this.spaceBase.buildings != null) {
      if (this.spaceBase.buildings == null) {
      }
      while (this.spaceBase.buildings.array.length > 0) {
        reg7++;
        if (this.spaceBase.buildings.array.length <= 0) {
          var b = null;
        }
        b = this.spaceBase.buildings.array.array[0];
      }
    }
    // resize@83
    this.networks.resize(0);
  }

  function calculateTotalDemand(_: st.base.Network) {
    var demandSum = 0;
    while (network.sinks.length > 0) {
      if (network.sinks.length <= 0) {
      }
      0++;
      if (network.sinks.array[0].<field117>()) {
      }
    }
    network.totalDemand = demandSum + 0;
  }

  function calculateCurrentProduction(_: st.base.Network) {
    network.currentProduction = network.totalOffer - network.totalDemand;
  }

  function calculateTotalOffer(_: st.base.Network) {
    var offerSum = 0;
    while (network.allBuildings.length > 0) {
      if (network.allBuildings.length <= 0) {
        var b = null;
      }
      b = network.allBuildings.array[0];
      0++;
      offerSum = offerSum + b.<field114>();
    }
    network.totalOffer = offerSum;
  }

  function isInAnyNetwork(_: ent.b.BaseBuilding): Bool {
    while (this.networks.length > 0) {
      if (this.networks.length <= 0) {
        var n = null;
      }
      n = this.networks.array[0];
      0++;
      // contains@73
      if (n.allBuildings.contains(building)) {
        return true;
      }
    }
    return false;
  }

  function getNetwork(_: ent.b.BaseBuilding): st.base.Network {
    while (this.networks.length > 0) {
      if (this.networks.length <= 0) {
        var n = null;
      }
      n = this.networks.array[0];
      0++;
      // contains@73
      if (n.allBuildings.contains(building)) {
        return n;
      }
    }
    return null;
  }

  function bakeNetwork(network: ent.b.BaseBuilding, _: st.base.Network) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = building;
    // <none>@334
    var queue = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    // <none>@334
    var baseLinks = <none>(alloc_array([missing expr], 0));
    while (queue.length != 0) {
      // shift@66
      var current = queue.shift();
      if (!current.<field120>()) {
        continue;
      }
      // resize@83
      baseLinks.resize(0);
      if (this.spaceBase.connectors == null) {
      }
      while (this.spaceBase.connectors.array.length > 0) {
        reg13++;
        if (this.spaceBase.connectors.array.length <= 0) {
          var c = null;
        }
        c = this.spaceBase.connectors.array.array[0];
        // isConnecting@6607
        if (c.isConnecting(current)) {
          // getOtherEnd@6608
          // push@64
        }
      }
      while (baseLinks.length > 0) {
        if (baseLinks.length <= 0) {
          var link = null;
        }
        link = baseLinks.array[0];
        0++;
        // contains@73
        if (network.allBuildings.contains(link.building)) {
          // indexOf@75
          if (0 > network.connectors.indexOf(link.connector, null)) {
            // push@64
          }
        }
        // getAttribute@5722
        // check@14
        if (ent.b.$PowerStorage.check(link.building)) {
        }
        // indexOf@75
        if (0 > network.powerStorages.indexOf(null, null)) {
          // push@64
        }
        // isInAnyNetwork@17376
        if (this.isInAnyNetwork(link.building)) {
          continue;
        }
        // push@64
        // push@64
      }
    }
    // alloc_array@333
    // <none>@334
    while (network.allBuildings.length > 0) {
      if (network.allBuildings.length <= 0) {
      }
      0++;
      if (network.allBuildings.array[0].<field115>()) {
        // push@64
      }
    }
    network.sinks = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    while (network.allBuildings.length > 0) {
      if (network.allBuildings.length <= 0) {
      }
      0++;
      if (network.allBuildings.array[0].<field116>()) {
        // push@64
      }
    }
    network.producers = <none>(alloc_array([missing expr], 0));
    // closure : <none>@41885
    while (true) {
      while (network.powerStorages.length - 1 > 0) {
        reg38++;
        if (network.powerStorages.length <= 0) {
        }
        if (network.powerStorages.length <= 0 + 1) {
        }
        if (network.powerStorages.length <= 0) {
        }
        if (network.powerStorages.length <= 0 + 1) {
        }
        if (network.powerStorages.length <= 0) {
          // __expand@84
          network.powerStorages.__expand(0);
        }
        network.powerStorages.array[0] = network.powerStorages.array[0 + 1];
        if (network.powerStorages.length <= 0 + 1) {
          // __expand@84
          network.powerStorages.__expand(0 + 1);
        }
        network.powerStorages.array[0 + 1] = network.powerStorages.array[0];
      }
    }
  }

  function getEnergyConsumption(_: ent.b.BaseBuilding): Float {
    if (b != null) {
      // getNetwork@17377
      if (this.getNetwork(b) != null) {
      }
      if (null != null) {
        return null;
      }
      return 0;
    }
    while (this.networks.length > 0) {
      if (this.networks.length <= 0) {
      }
      0++;
    }
    return 0 + this.networks.array[0].totalDemand;
  }

  function getEnergyProduction(_: ent.b.BaseBuilding): Float {
    if (b != null) {
      // getNetwork@17377
      if (this.getNetwork(b) != null) {
      }
      if (null != null) {
        return null;
      }
      return 0;
    }
    while (this.networks.length > 0) {
      if (this.networks.length <= 0) {
      }
      0++;
    }
    return 0 + this.networks.array[0].totalOffer;
  }
}

class st.base.$SpaceBaseNetworks extends hl.Class {

  dynamic function __constructor__(_: ent.SpaceBase) {
    this.spaceBase = spaceBase;
    // alloc_array@333
    // <none>@334
    this.networks = <none>(alloc_array([missing expr], 0));
  }
}

static function <none>(b: ent.b.BaseBuilding): Bool {
  // getAttribute@5722
  if (b.getAttribute("EnergyOffer") <= 0) {
    // getAttribute@5722
  }
  if (b.getAttribute("EnergyStockCapacity") <= 0) {
  }
  return true;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(p: ent.b.PowerStorage): Float {
  // getStorablePower@6581
  return p.getStorablePower();
}

