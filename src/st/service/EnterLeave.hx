// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.service.EnterLeave extends st.GameService {
  var publicInstances: haxe.ds.StringMap;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.service.EnterLeave) {}

  static function __constructor__(_: st.service.EnterLeave) {
    this.publicInstances = new haxe.ds.StringMap@137();
    // __constructor__@12875
    __constructor__(this);
    // getClass@15771
    if (getClass(this) == st.service.$EnterLeave) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function getDock(station: ent.b.Station, player: st.Player): Int {
    if (station.hangars.map == null) {
    } else {
      if (station.hangars.map. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(station.hangars.map).hasNext()) {
      var roomId = new haxe.iterators.MapKeyValueIterator@12961(station.hangars.map).next().key;
      var slots = new haxe.iterators.MapKeyValueIterator@12961(station.hangars.map).next().value;
      if (slots == null) {
      }
      while (slots.array.length > 0) {
        reg15++;
        if (slots.array.length <= 0) {
          var ship = null;
        }
        ship = slots.array.array[0];
        if (ship != null) {
          // allowAccess@9059
          if (ship.allowAccess(player)) {
            return roomId;
          }
        }
      }
    }
    if (station.hangars.map == null) {
    } else {
      if (station.hangars.map. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(station.hangars.map).hasNext()) {
      roomId = new haxe.iterators.MapKeyValueIterator@12961(station.hangars.map).next().key;
      var h = new haxe.iterators.MapKeyValueIterator@12961(station.hangars.map).next().value;
      if (station.dockConfig == null) {
        // initDockConfig@9494
        station.initDockConfig();
      }
      if (station.dockConfig.length > roomId >> 8 && 255) {
        return roomId;
      }
    }
    // getDockIndex@9483
    // _hx_new@17116
    return _hx_new(station.getDockIndex(null), null, null, null);
  }

  function enterInstance(kind: other, opt: <none>, _: other) {
    var inst = null;
    // isPublicInstance@10554
    if (isPublicInstance(kind)) {
      // get@532
      inst = this.publicInstances.get(kind);
      if (inst == null) {
        inst = new ent.b.InstanceBuilding@1130(origin, kind);
        // set@533
        this.publicInstances.set(kind, inst);
      }
    } else {
      inst = new ent.b.InstanceBuilding@1130(origin, kind);
    }
    // enter@9632
    inst.enter(opt);
  }

  function teleportPersonaToStation(_: ent.b.Station) {
    // getPlayer@5073
    var player = this.getPlayer();
    // getDock@17011
    var roomId = getDock(station, player);
    // teleportTo@9521
    station.teleportTo(roomId, null, null);
    // onSystemChange@6917
    player.onSystemChange(null);
  }

  function getTravelCost(baseCost: ent.Entity, costPerDistanceNP: Float, costPerJump: Float, _: Float): Float {
    // getPlayer@5073
    var from = if (this.getPlayer().currentShip != null) {
      this.getPlayer().currentShip;
    } else {
      // getPlayer@5073
      this.getPlayer().persona;
    };
    // rawDistance@5420
    var distNP = from.rawDistance(to) * $Const.DISTANCE_TO_NANOPARSEC;
    if (from.cinematicSystem != null) {
    }
    // findPathWithLinearDistanceCost@11733
    var path = findPathWithLinearDistanceCost(from.currentSystem, to.<field45>(), null);
    var val = baseCost + costPerDistanceNP * distNP + costPerJump * path.length - 1;
    // math_round@16697
    return math_round(val * 100) / 100;
  }

  function getTowingCost(_: ent.Building): Float {
    // getPlayer@5073
    // hasCompletedMission@11403
    if (!this.getPlayer().progress.hasCompletedMission("FirstCraft")) {
      return 0;
    }
    // getTravelCost@16991
    return getTravelCost(this, to, $Const.TowingBaseCost, $Const.TowingPerDistanceCost, $Const.TowingPerJumpCost);
  }

  function respawn__impl(__return: ent.SpaceObject, _: Function) {
    // getPlayer@5073
    var p = reg3.getPlayer();
    // isDead@6975
    if (!p.isDead()) {
      __return(false);
      return;
    }
    // getRespawnLocations@16995
    var locations = reg3.getRespawnLocations(p);
    var location = null;
    while (locations.length > 0) {
      if (locations.length <= 0) {
      }
      0++;
      if (locations.array[0].target == requestedTarget) {
        location = locations.array[0];
        break;
      }
    }
    if (location == null) {
      __return(false);
      return;
    }
    if (!location.allowOverweight) {
      // isOverweight@6930
      if (p.isOverweight()) {
        // notify@6924
        notify(p, "Travel", "Overweight", null, null);
        __return(false);
        return;
      }
    }
    var cost = location.cost;
    // closure capture
    <construct0>().0 = __return;
    // closure capture
    <construct0>().1 = p;
    // closure capture
    <construct0>().2 = location;
    // closure capture
    <construct0>().3 = cost;
    // closure capture
    <construct0>().4 = this;
    // closure : <none>@41924
    // transaction@5082
    p.selfCorpo.transaction((_: other) -> {
      var spend = reg0.3;
      spend = reg0.1.selfCorpo.__credits / 100 + reg0.1.selfCorpo.__credits % 100 / 100;
      var damages = 0;
      if (reg0.1.currentShip == null) {
        if (reg0.1.persona.location == [unknown enum variant]) {
          // check@14
          var ship = if (ent.$Ship.check(reg0.2.target)) {
            reg0.2.target;
          } else {
            null;
          };
          if (ship != null) {
            // set_currentShip@7014
          }
        }
      }
      if (reg0.1.currentShip != null) {
        // set_planet@5511
        // set_towingPendingCost@9171
        // getService@12867
        // playerDock@16898
        playerDock(reg0.4.getService(st.service.$ShipPersona), reg0.1, reg0.2.target, null, null);
      } else {
        // check@14
        ship = if (ent.$Ship.check(reg0.2.target)) {
          reg0.2.target;
        } else {
          null;
        };
        if (ship != null) {
          switch (reg0.1.persona.location.constructorIndex) {
            case 1:
              if (ship.status.constructorIndex == 1) {
                var acc = ship.status.1;
                var r = reg0.1.persona.location.1;
                var st = reg0.1.persona.location.0;
                if (r != acc.room) {
                  // setLocation@10087
                  reg0.1.persona.setLocation(InStation(st, acc.room));
                }
              }
            case 2:
              var planet = reg0.1.persona.location.0;
              if (reg0.1.persona.cinematicSystem != null) {
              }
              if (ship.cinematicSystem != null) {
              }
              if (reg0.1.persona.currentSystem != ship.currentSystem) {
                // getService@12867
                // doEnterShip@16901
                reg0.4.getService(st.service.$ShipPersona).doEnterShip(reg0.1, ship);
              } else {
                if (ship.status.constructorIndex == 1) {
                  st = ship.status.0;
                  acc = ship.status.1;
                  // setLocation@10087
                  reg0.1.persona.setLocation(InStation(st, acc.room));
                } else {
                  // getOrbitSize@7220
                  var d = planet.getOrbitSize([unknown enum variant]) * 1.1;
                  var planetCenter.x = planet.x;
                  var planetCenter.y = planet.y;
                  var planetCenter.z = planet.z;
                  var landPos.x = ship.x;
                  var landPos.y = ship.y;
                  var landPos.z = ship.z;
                  // math_sqrt@15808
                  var pos.x = planetCenter.x + landPos.x - planetCenter.x * 1 / math_sqrt(0) * d;
                  var pos.y = planetCenter.y + landPos.y - planetCenter.y * 1 / math_sqrt(0) * d;
                  var pos.z = planetCenter.z + landPos.z - planetCenter.z * 1 / math_sqrt(0) * d;
                  // _setPosOrient@8809
                  ship._setPosOrient(ship.locationId, {qw: 1, qx: 0, qy: 0, qz: 0, x: pos.x, y: pos.y, z: pos.z});
                }
              }
          }
          var respawnHealthRatio = $Const.PersonaDeathRespawnHealthPercent / 100;
          // getMaxHealth@10050
          damages = reg0.1.persona.getMaxHealth() * 1 - respawnHealthRatio;
          // rpcTriggerActivateShip@10180
          reg0.1.persona.rpcTriggerActivateShip(ship);
        } else {
          if (reg0.1.persona.location.constructorIndex == 3) {
            var b = reg0.1.persona.location.0;
            if (b == reg0.2.target) {
              // get_instance@9585
              if (b.get_instance().props.flags && 1 << 4 != 0) {
                // leaveInstance@9633
                b.leaveInstance(null, null);
                // get@809
                if (get(b.instanceType) != null) {
                }
                // enterInstance@16989
                reg0.4.enterInstance(b.origin, null, null);
              } else {
                // moveToEntrance@9602
                b.moveToEntrance(reg0.1.persona, null);
                respawnHealthRatio = $Const.InstanceDeathRespawnHealthPercent / 100;
                // getMaxHealth@10050
                damages = reg0.1.persona.getMaxHealth() * 1 - respawnHealthRatio;
              }
            } else {
              // check@14
              var station = if (ent.b.$Station.check(reg0.2.target)) {
                reg0.2.target;
              } else {
                null;
              };
              if (station != null) {
                // teleportPersonaToStation@16990
                reg0.4.teleportPersonaToStation(station);
              } else {
                reg0.0(false);
                return;
              }
            }
          } else {
            // check@14
            station = if (ent.b.$Station.check(reg0.2.target)) {
              reg0.2.target;
            } else {
              null;
            };
            if (station != null) {
              // teleportPersonaToStation@16990
              reg0.4.teleportPersonaToStation(station);
            } else {
              reg0.0(false);
              return;
            }
          }
        }
      }
      // isOfType@387
      if (!isOfType(reg0.2.target, ent.b.$Station)) {
        if (reg0.1.currentShip != null) {
        }
        if (reg0.1.persona.cinematicSystem != null) {
        }
        if (reg0.1.persona.currentSystem != reg0.2.target.<field45>()) {
        }
      }
      if (true) {
        // applyTowingCargoLoss@16994
        reg0.4.applyTowingCargoLoss(reg0.1);
      }
      // set_damages@10019
      // spend@6721
      reg0.0(true);
    }, null);
  }

  function applyTowingCargoLoss(_: st.Player) {
    var lossProbability = $Const.DeathTowingCargoLossProbability;
    var storage = player.storage;
    // getContent@7134
    var rows = storage.getContent();
    var lostContent = _hx_new();
    var row = new haxe.iterators.ArrayIterator@8845(rows);
    while (row.hasNext()) {
      row = row.next();
      // isDroppable@6656
      if (!row.it.isDroppable()) {
        continue;
      }
      // inverseBinomial@22930
      var lostCount = inverseBinomial(row.count, lossProbability, random());
      if (lostCount > 0) {
        // add@20254
        add(lostContent, row.it, lostCount);
      }
    }
    row = new haxe.iterators.ArrayIterator@8845(lostContent);
    while (row.hasNext()) {
      row = row.next();
      // consume@7145
      storage.consume(row.it, row.count);
    }
    // isEmpty@21686
    if (!isEmpty(lostContent)) {
      // rpcNotifyCargoLoss@7112
      player.rpcNotifyCargoLoss(lostContent);
    }
  }

  function getRespawnLocations(_: st.Player): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var locations = <none>(alloc_array([missing expr], 0));
    switch (player.persona.location.constructorIndex) {
      case 1:
        var st = player.persona.location.0;
        // push@64
        if (player.nameRef.corpo != null) {
          if (player.nameRef.corpo.ownedShips == null) {
          }
        }
        if (player.selfCorpo.ownedShips == null) {
        }
        if (null != null) {
        } else {
          // alloc_array@333
          // <none>@334
        }
        // concat@60
        var ships = player.selfCorpo.ownedShips.array.concat(<none>(alloc_array([missing expr], 0)));
        while (ships.length > 0) {
          if (ships.length <= 0) {
            var s = null;
          }
          s = ships.array[0];
          0++;
          // allowAccess@9059
          if (s.allowAccess(player)) {
            if (s.lastUser != null) {
            }
            if (null == s) {
            }
            if (null == null) {
            }
          }
          if (false) {
            if (s.status.constructorIndex == 1) {
              var sta = s.status.0;
              if (sta == st) {
                // push@64
              }
            }
          }
        }
        return locations;
        var b = player.persona.location.0;
        // get@809
        var inf = get(b.instanceType);
        if (inf.type == 1) {
          // push@64
          return locations;
        }
    }
    var ship = player.currentShip;
    if (ship != null) {
      // getKnownStations@11314
      while (player.progress.getKnownStations().length > 0) {
        if (player.progress.getKnownStations().length <= 0) {
          st = null;
        }
        st = player.progress.getKnownStations().array[0];
        0++;
        // getTowingCost@16992
        // push@64
      }
      return locations;
    }
    ship = player.lastShip;
    if (ship != null) {
      // allowAccess@9059
      if (ship.allowAccess(player)) {
      }
    }
    if (ship.lastUser == player) {
      if (player.currentShip != null) {
      }
      if (ship.cinematicSystem != null) {
      }
      if (player.persona.cinematicSystem != null) {
      }
      if (ship.currentSystem == player.persona.currentSystem) {
      }
    }
    if (false) {
      // isValid@9050
    }
    if (ship.isValid()) {
      // push@64
    } else {
      if (player.selfCorpo.ownedShips == null) {
      }
      while (player.selfCorpo.ownedShips.array.length > 0) {
        reg24++;
        if (player.selfCorpo.ownedShips.array.length <= 0) {
          s = null;
        }
        s = player.selfCorpo.ownedShips.array.array[0];
        // isValid@9050
        if (s.isValid()) {
          // push@64
        }
      }
      if (locations.length == 0) {
        // getKnownStations@11314
        while (player.progress.getKnownStations().length > 0) {
          if (player.progress.getKnownStations().length <= 0) {
            st = null;
          }
          st = player.progress.getKnownStations().array[0];
          0++;
          // push@64
        }
      }
    }
    return locations;
  }

  function getBusTravelCost(player: ent.Entity, _: st.Player): Float {
    // getCapacities@11289
    var inventorySize = player.storage.getCapacities().current;
    var franchise = $Const.PersonaBusInventoryFranchise;
    var inventoryCost = $Const.PersonaBusInventoryCost;
    // getTravelCost@16991
    // ceilPrice@512
    return ceilPrice($Const.PersonaBusBaseCost + getTravelCost(this, to, 0, $Const.PersonaBusPerDistanceCost, $Const.PersonaBusPerJumpCost) * 1 + inventorySize - franchise * inventoryCost);
  }

  function getBusLocations(_: st.Player): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var locations = <none>(alloc_array([missing expr], 0));
    switch (player.persona.location.constructorIndex) {
      default:
        var currentLocation = null;
      case 1:
        var st = player.persona.location.0;
        currentLocation = st;
      case 2:
        var p = player.persona.location.0;
        currentLocation = p;
    }
    if (currentLocation == null) {
      return locations;
    }
    // getKnownStations@11314
    while (player.progress.getKnownStations().length > 0) {
      if (player.progress.getKnownStations().length <= 0) {
        st = null;
      }
      st = player.progress.getKnownStations().array[0];
      0++;
      // getBusTravelCost@16996
      // push@64
    }
    // getBases@6909
    while (player.getBases(null).length > 0) {
      if (player.getBases(null).length <= 0) {
        var base = null;
      }
      base = player.getBases(null).array[0];
      0++;
      // get_mainBuilding@17123
      // rawDistanceSq@5421
      var ds = base.get_mainBuilding().rawDistanceSq(player.persona);
      var minDistanceToBase = 1000;
      var minDistanceToBaseSq = minDistanceToBase * minDistanceToBase;
      // get_mainBuilding@17123
      // getBusTravelCost@16996
      // push@64
    }
    return locations;
  }

  function travelWithBus__impl(__return: ent.SpaceObject, _: Function) {
    // getPlayer@5073
    var player = reg3.getPlayer();
    // isDead@6975
    if (player.isDead()) {
      __return(false);
      return;
    }
    // getBusLocations@16997
    var locations = reg3.getBusLocations(player);
    var location = null;
    while (locations.length > 0) {
      if (locations.length <= 0) {
      }
      0++;
      if (locations.array[0].target == requestedTarget) {
        location = locations.array[0];
        break;
      }
    }
    if (location == null) {
      __return(false);
      return;
    }
    var cost = location.cost;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var paid = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = player;
    // closure capture
    <construct0>().1 = cost;
    // closure capture
    <construct0>().2 = paid;
    // closure : <none>@41925
    // closure capture
    <construct0>().0 = __return;
    // closure capture
    <construct0>().1 = player;
    // closure capture
    <construct0>().2 = location;
    // closure capture
    <construct0>().3 = paid;
    // closure capture
    <construct0>().4 = this;
    // closure : <none>@41926
    // transaction@5082
    player.selfCorpo.transaction((_: other) -> {
      // spend@6721
      if (reg0.2.length <= 0) {
        // __expand@84
        reg0.2.__expand(0);
      }
      reg0.2.array[0] = reg0.0.selfCorpo.spend(reg0.1, [unknown enum variant]);
    }, (_: other) -> {
      if (reg0.3.length <= 0) {
      }
      if (!reg0.3.array[0]) {
        reg0.0(false);
        return;
      }
      // check@14
      var station = if (ent.b.$Station.check(reg0.2.target)) {
        reg0.2.target;
      } else {
        null;
      };
      if (station != null) {
        // teleportPersonaToStation@16990
        reg0.4.teleportPersonaToStation(station);
        reg0.0(true);
        return;
      }
      // check@14
      var spaceBase = if (ent.$SpaceBase.check(reg0.2.target)) {
        reg0.2.target;
      } else {
        null;
      };
      if (spaceBase != null) {
        var persona = reg0.1.persona;
        // get_system@5483
        // set_currentSystem@8729
        // setLocation@10087
        persona.setLocation(PlanetWalk(spaceBase.planet));
        // get_mainBuilding@17123
        // getSystemPositionOrient@5628
        var po = spaceBase.get_mainBuilding().getSystemPositionOrient(2, null);
        // _setPosOrient@8809
        persona._setPosOrient(persona.locationId, po);
        // onSystemChange@6917
        reg0.1.onSystemChange(null);
        reg0.0(true);
        return;
      }
      reg0.0(false);
    });
  }

  function getCLID(): Int {
    return st.service.$EnterLeave.__clid;
  }

  function unserializeInit() {
    // unserializeInit@4996
    this.unserializeInit();
    this.publicInstances = new haxe.ds.StringMap@137();
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@17012
    doUnserialize(__ctx, this);
  }

  function respawn(onResult: ent.SpaceObject, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 1, this.__host.self.ownerObject)) {
        // networkGetName@17010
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
      // closure : <none>@41927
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, onResult.<none>.<none>)) {
          continue;
        }
        if (requestedTarget == null) {
        }
        if (requestedTarget. == null) {
          requestedTarget. = requestedTarget;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(requestedTarget);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41928
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // respawn__impl@16993
    this.respawn__impl(requestedTarget, onResult.array[0]);
  }

  function travelWithBus(onResult: ent.SpaceObject, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 2, this.__host.self.ownerObject)) {
        // networkGetName@17010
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
      // closure : <none>@41929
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, onResult.<none>.<none>)) {
          continue;
        }
        if (requestedTarget == null) {
        }
        if (requestedTarget. == null) {
          requestedTarget. = requestedTarget;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(requestedTarget);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41930
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // travelWithBus__impl@16998
    this.travelWithBus__impl(requestedTarget, onResult.array[0]);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@12871
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@12872
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@12873
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@12874
    this.markReferences(mark, from);
    if (from == null) {
    }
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
        var requestedTarget = null;
        var __v = null;
        // getRef@5162
        requestedTarget = __ctx.getRef(ent.$SpaceObject, ent.$SpaceObject.__clid);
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
            // networkAllow@12868
          }
        }
        if (!this.networkAllow(1, 1, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // beginAsyncRPCResult@5296
        var __res = __clientResult.beginAsyncRPCResult(null);
        // closure capture
        <construct0>().0 = __ctx;
        // closure capture
        <construct0>().1 = __clientResult;
        // closure capture
        <construct0>().2 = __res;
        // closure : <none>@41931
        var onResult = (v: other, _: Bool) -> {
          // beginAsyncRPCResult@5296
          if (v.1.beginAsyncRPCResult(v.2) == null) {
            return;
          }
          // addBool@5126
          v.0.addBool(reg1);
          // endAsyncRPCResult@5297
          v.1.endAsyncRPCResult();
        };
        // respawn__impl@16993
        this.respawn__impl(requestedTarget, onResult);
      case 2:
        requestedTarget = null;
        __v = null;
        // getRef@5162
        requestedTarget = __ctx.getRef(ent.$SpaceObject, ent.$SpaceObject.__clid);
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
            // networkAllow@12868
          }
        }
        if (!this.networkAllow(1, 2, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // beginAsyncRPCResult@5296
        __res = __clientResult.beginAsyncRPCResult(null);
        // closure capture
        <construct0>().0 = __ctx;
        // closure capture
        <construct0>().1 = __clientResult;
        // closure capture
        <construct0>().2 = __res;
        // closure : <none>@41932
        onResult = (v: other, _: Bool) -> {
          // beginAsyncRPCResult@5296
          if (v.1.beginAsyncRPCResult(v.2) == null) {
            return;
          }
          // addBool@5126
          v.0.addBool(reg1);
          // endAsyncRPCResult@5297
          v.1.endAsyncRPCResult();
        };
        // travelWithBus__impl@16998
        this.travelWithBus__impl(requestedTarget, onResult);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PSerializable("ent.SpaceObject");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PSerializable("ent.SpaceObject");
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
        return "respawn";
        return "travelWithBus";
    }
  }
}

static function <none>(_: other) {
  var spend = reg0.3;
  spend = reg0.1.selfCorpo.__credits / 100 + reg0.1.selfCorpo.__credits % 100 / 100;
  var damages = 0;
  if (reg0.1.currentShip == null) {
    if (reg0.1.persona.location == [unknown enum variant]) {
      // check@14
      var ship = if (ent.$Ship.check(reg0.2.target)) {
        reg0.2.target;
      } else {
        null;
      };
      if (ship != null) {
        // set_currentShip@7014
      }
    }
  }
  if (reg0.1.currentShip != null) {
    // set_planet@5511
    // set_towingPendingCost@9171
    // getService@12867
    // playerDock@16898
    playerDock(reg0.4.getService(st.service.$ShipPersona), reg0.1, reg0.2.target, null, null);
  } else {
    // check@14
    ship = if (ent.$Ship.check(reg0.2.target)) {
      reg0.2.target;
    } else {
      null;
    };
    if (ship != null) {
      switch (reg0.1.persona.location.constructorIndex) {
        case 1:
          if (ship.status.constructorIndex == 1) {
            var acc = ship.status.1;
            var r = reg0.1.persona.location.1;
            var st = reg0.1.persona.location.0;
            if (r != acc.room) {
              // setLocation@10087
              reg0.1.persona.setLocation(InStation(st, acc.room));
            }
          }
        case 2:
          var planet = reg0.1.persona.location.0;
          if (reg0.1.persona.cinematicSystem != null) {
          }
          if (ship.cinematicSystem != null) {
          }
          if (reg0.1.persona.currentSystem != ship.currentSystem) {
            // getService@12867
            // doEnterShip@16901
            reg0.4.getService(st.service.$ShipPersona).doEnterShip(reg0.1, ship);
          } else {
            if (ship.status.constructorIndex == 1) {
              st = ship.status.0;
              acc = ship.status.1;
              // setLocation@10087
              reg0.1.persona.setLocation(InStation(st, acc.room));
            } else {
              // getOrbitSize@7220
              var d = planet.getOrbitSize([unknown enum variant]) * 1.1;
              var planetCenter.x = planet.x;
              var planetCenter.y = planet.y;
              var planetCenter.z = planet.z;
              var landPos.x = ship.x;
              var landPos.y = ship.y;
              var landPos.z = ship.z;
              // math_sqrt@15808
              var pos.x = planetCenter.x + landPos.x - planetCenter.x * 1 / math_sqrt(0) * d;
              var pos.y = planetCenter.y + landPos.y - planetCenter.y * 1 / math_sqrt(0) * d;
              var pos.z = planetCenter.z + landPos.z - planetCenter.z * 1 / math_sqrt(0) * d;
              // _setPosOrient@8809
              ship._setPosOrient(ship.locationId, {qw: 1, qx: 0, qy: 0, qz: 0, x: pos.x, y: pos.y, z: pos.z});
            }
          }
      }
      var respawnHealthRatio = $Const.PersonaDeathRespawnHealthPercent / 100;
      // getMaxHealth@10050
      damages = reg0.1.persona.getMaxHealth() * 1 - respawnHealthRatio;
      // rpcTriggerActivateShip@10180
      reg0.1.persona.rpcTriggerActivateShip(ship);
    } else {
      if (reg0.1.persona.location.constructorIndex == 3) {
        var b = reg0.1.persona.location.0;
        if (b == reg0.2.target) {
          // get_instance@9585
          if (b.get_instance().props.flags && 1 << 4 != 0) {
            // leaveInstance@9633
            b.leaveInstance(null, null);
            // get@809
            if (get(b.instanceType) != null) {
            }
            // enterInstance@16989
            reg0.4.enterInstance(b.origin, null, null);
          } else {
            // moveToEntrance@9602
            b.moveToEntrance(reg0.1.persona, null);
            respawnHealthRatio = $Const.InstanceDeathRespawnHealthPercent / 100;
            // getMaxHealth@10050
            damages = reg0.1.persona.getMaxHealth() * 1 - respawnHealthRatio;
          }
        } else {
          // check@14
          var station = if (ent.b.$Station.check(reg0.2.target)) {
            reg0.2.target;
          } else {
            null;
          };
          if (station != null) {
            // teleportPersonaToStation@16990
            reg0.4.teleportPersonaToStation(station);
          } else {
            reg0.0(false);
            return;
          }
        }
      } else {
        // check@14
        station = if (ent.b.$Station.check(reg0.2.target)) {
          reg0.2.target;
        } else {
          null;
        };
        if (station != null) {
          // teleportPersonaToStation@16990
          reg0.4.teleportPersonaToStation(station);
        } else {
          reg0.0(false);
          return;
        }
      }
    }
  }
  // isOfType@387
  if (!isOfType(reg0.2.target, ent.b.$Station)) {
    if (reg0.1.currentShip != null) {
    }
    if (reg0.1.persona.cinematicSystem != null) {
    }
    if (reg0.1.persona.currentSystem != reg0.2.target.<field45>()) {
    }
  }
  if (true) {
    // applyTowingCargoLoss@16994
    reg0.4.applyTowingCargoLoss(reg0.1);
  }
  // set_damages@10019
  // spend@6721
  reg0.0(true);
}

static function <none>(_: other) {
  // spend@6721
  if (reg0.2.length <= 0) {
    // __expand@84
    reg0.2.__expand(0);
  }
  reg0.2.array[0] = reg0.0.selfCorpo.spend(reg0.1, [unknown enum variant]);
}

static function <none>(_: other) {
  if (reg0.3.length <= 0) {
  }
  if (!reg0.3.array[0]) {
    reg0.0(false);
    return;
  }
  // check@14
  var station = if (ent.b.$Station.check(reg0.2.target)) {
    reg0.2.target;
  } else {
    null;
  };
  if (station != null) {
    // teleportPersonaToStation@16990
    reg0.4.teleportPersonaToStation(station);
    reg0.0(true);
    return;
  }
  // check@14
  var spaceBase = if (ent.$SpaceBase.check(reg0.2.target)) {
    reg0.2.target;
  } else {
    null;
  };
  if (spaceBase != null) {
    var persona = reg0.1.persona;
    // get_system@5483
    // set_currentSystem@8729
    // setLocation@10087
    persona.setLocation(PlanetWalk(spaceBase.planet));
    // get_mainBuilding@17123
    // getSystemPositionOrient@5628
    var po = spaceBase.get_mainBuilding().getSystemPositionOrient(2, null);
    // _setPosOrient@8809
    persona._setPosOrient(persona.locationId, po);
    // onSystemChange@6917
    reg0.1.onSystemChange(null);
    reg0.0(true);
    return;
  }
  reg0.0(false);
}

static function <none>(__ctx: hl.types.ArrayObj, _: hxbit.NetworkSerializer): Bool {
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
  if (__ctx.length <= 0) {
  }
  if (__ctx.array[0] != null) {
    if (__ctx.length <= 0) {
    }
    __ctx.array[0](_v);
  }
  return true;
}

static function <none>(__ctx: hl.types.ArrayObj, _: hxbit.NetworkSerializer): Bool {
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
  if (__ctx.length <= 0) {
  }
  if (__ctx.array[0] != null) {
    if (__ctx.length <= 0) {
    }
    __ctx.array[0](_v);
  }
  return true;
}

