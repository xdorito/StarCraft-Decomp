// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.service.$ShipManager extends hl.Class {
  var __clid: Int;

  dynamic function getDiff(fromEquipmentStates: haxe.ds.IntMap, to: st.dat.Ship, toEquipmentStates: haxe.ds.IntMap, added: hl.types.ArrayObj, removed: hl.types.ArrayObj) {
    // getItemCounts@10771
    var fromItems = from.getItemCounts(fromEquipmentStates, true);
    // getItemCounts@10771
    var toItems = to.getItemCounts(toEquipmentStates, true);
    // getDiff@21692
    getDiff(fromItems, toItems, added, removed);
  }

  dynamic function __constructor__() {
    // __constructor__@12875
    __constructor__(this);
    // getClass@15771
    if (getClass(this) == st.service.$ShipManager) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class st.service.ShipManager extends st.GameService {
  static var __clid: Int;

  static function getDiff(from: st.dat.Ship, fromEquipmentStates: haxe.ds.IntMap, to: st.dat.Ship, toEquipmentStates: haxe.ds.IntMap, added: hl.types.ArrayObj, removed: hl.types.ArrayObj) {
    // getItemCounts@10771
    var fromItems = from.getItemCounts(fromEquipmentStates, true);
    // getItemCounts@10771
    var toItems = to.getItemCounts(toEquipmentStates, true);
    // getDiff@21692
    getDiff(fromItems, toItems, added, removed);
  }

  static function __constructor__(_: st.service.ShipManager) {
    // __constructor__@12875
    __constructor__(this);
    // getClass@15771
    if (getClass(this) == st.service.$ShipManager) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function hasItemsCreateNewShip(data: st.Player, equipmentStates: st.dat.Ship, _: haxe.ds.IntMap): Bool {
    // storageBypass@20237
    if (storageBypass(p)) {
      return true;
    }
    // getStorageAccess@6928
    var playerStorage = p.getStorageAccess();
    // getItemCounts@10771
    var items = data.getItemCounts(equipmentStates, true);
    // containsAll@28021
    return containsAll(playerStorage, items);
  }

  function createNewShip__impl(equipmentStates: <none>, explorationSkills: haxe.ds.IntMap, combatSkills: hl.types.ArrayObj, assignPad: hl.types.ArrayObj, forceShipStore: ent.b.LandingPad, __return: other, _: Function) {
    if (forceShipStore == null) {
    }
    // getPlayer@5073
    var p = this.getPlayer();
    try {
      // decode@17822
      // run@23384
      // shipUnserialize@10807
      var data = shipUnserialize(run(decode(strdata, null), null));
    }
    // notify@6924
    notify(p, "GenericMessage", "OperationFailed", null, null);
    __return(null);
    // hasItemsCreateNewShip@17014
    if (!this.hasItemsCreateNewShip(p, data, equipmentStates)) {
      __return(null);
      return;
    }
    if (assignPad != null) {
      if (assignPad.landedShip != null) {
        __return(null);
        return;
      }
    }
    if (data.name != null) {
      // isValidName@20258
      if (!isValidName(data.name, null)) {
        // notify@6924
        notify(p, "Ship", "InvalidName", null, null);
        __return(null);
        return;
      }
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      } else {
        // thrown@23
        throw thrown("Can't access server on client")
      }
      // checkPurity@12689
      if (!get_value(st.$State.CURRENT_MODE).0.checkPurity(data.name).isPure) {
        // notify@6924
        notify(p, "Ship", "InvalidName", null, null);
        __return(null);
        return;
      }
    }
    if (explorationSkills == null) {
    }
    if (combatSkills != null) {
      // getAvailableSkills@10782
      var availableSkills = data.getAvailableSkills();
      // removeUnavailableSkills@20189
      removeUnavailableSkills(explorationSkills, availableSkills);
      // removeUnavailableSkills@20189
      removeUnavailableSkills(combatSkills, availableSkills);
    }
    // closure capture
    <construct0>().0 = assignPad;
    // closure capture
    <construct0>().1 = false;
    // closure capture
    <construct0>().2 = p;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@41941
    var setPos = (ship: other, _: ent.Ship) -> {
      switch (ship.2.persona.location.constructorIndex) {
        default:
          // notify@6924
          notify(ship.2, "GenericMessage", "OutOfRange", null, null);
          return false;
          var b = ship.2.persona.location.0;
          var h = ship.2.persona.location.1;
          var access = null;
          // isValid@9050
          if (reg1.isValid()) {
          }
          if (ship.1) {
            // _hx_new@17116
            access = {room: _hx_new(63, null, null, null), slot: 0};
          } else {
            // requestAccess@9477
            access = b.requestAccess(reg1, null);
            if (access == null) {
              // notify@6924
              notify(ship.2, "RequestDock", "NoAvailableSlots", null, null);
              return false;
            }
          }
          // getService@12867
          // doDock@16899
          ship.3.getService(st.service.$ShipPersona).doDock(reg1, b, access);
        case 2:
          var planet = ship.2.persona.location.0;
          if (ship.0 != null) {
            // set_planet@5511
            // getService@12867
            // doLandPad@16895
            ship.3.getService(st.service.$ShipPersona).doLandPad(reg1, ship.0);
          } else {
            // notify@6924
            notify(ship.2, "GenericMessage", "OutOfRange", null, null);
            return false;
          }
      }
      return true;
    };
    var corpo = p.selfCorpo;
    // closure capture
    <construct0>().0 = equipmentStates;
    // closure capture
    <construct0>().1 = explorationSkills;
    // closure capture
    <construct0>().2 = combatSkills;
    // closure capture
    <construct0>().3 = false;
    // closure capture
    <construct0>().4 = __return;
    // closure capture
    <construct0>().5 = p;
    // closure capture
    <construct0>().6 = data;
    // closure capture
    <construct0>().7 = setPos;
    // closure capture
    <construct0>().8 = corpo;
    // closure : <none>@41942
    // transaction@5082
    corpo.transaction((_: other) -> {
      // canAddShip@6719
      if (!reg0.8.canAddShip()) {
        if (reg0.8.singlePlayer != null) {
        }
        // notify@6924
        notify(reg0.5, "StationEditShip", "MaximumShipsReachedCorpo", null, null);
        reg0.4(null);
        return;
      }
      // getStorageAccess@6928
      var playerStorage = reg0.5.getStorageAccess();
      // getItemCounts@10771
      var requiredItems = reg0.6.getItemCounts(reg0.0, true);
      // storageBypass@20237
      if (storageBypass(reg0.5)) {
        requiredItems = _hx_new();
      }
      // containsAll@28021
      if (!containsAll(playerStorage, requiredItems)) {
        reg0.4(null);
        return;
      }
      if (reg0.5.currentShip != null) {
      }
      if (reg0.5.persona.cinematicSystem != null) {
      }
      // closure : <none>@41943
      if (containsAll(playerStorage, requiredItems)) {
        reg0.4(null);
        return;
      }
      // consumeAll@23667
      if (!consumeAll(playerStorage, requiredItems)) {
        // thrown@23
        throw thrown("assert")
      }
      // event@6967
      reg0.5.event(ShipCreated(new ent.Ship@1056()));
      if (reg0.0 == null) {
      } else {
        if (reg0.0 == null) {
        } else {
          if (reg0.0. == null) {
          }
        }
        // iterator@9445
        while (new hxbit.MapData@937(reg0.0).iterator().hasNext()) {
          if (new hxbit.MapData@937(reg0.0) == null) {
          }
          if (new hxbit.MapData@937(reg0.0). == null) {
            new hxbit.MapData@937(reg0.0). = new hxbit.MapData@937(reg0.0);
          }
          // bindHost@10497
          new hxbit.MapData@937(reg0.0).iterator().next().bindHost(new hxbit.MapData@937(reg0.0), 0);
        }
      }
      // set_equipmentStates@8952
      if (reg0.1 != null) {
        if (reg0.1 == null) {
        } else {
          while (reg0.1.length > 0) {
            if (reg0.1.length <= 0) {
            }
            0++;
            if (reg0.1.array[0] != null) {
              if (new hxbit.ArrayProxyData@935(reg0.1) == null) {
              }
              if (new hxbit.ArrayProxyData@935(reg0.1). == null) {
                new hxbit.ArrayProxyData@935(reg0.1). = new hxbit.ArrayProxyData@935(reg0.1);
              }
              // bindHost@6884
              reg0.1.array[0].bindHost(new hxbit.ArrayProxyData@935(reg0.1), 0);
            }
          }
        }
        // set_explorationSkills@8946
      }
      if (reg0.2 != null) {
        if (reg0.2 == null) {
        } else {
          while (reg0.2.length > 0) {
            if (reg0.2.length <= 0) {
            }
            0++;
            if (reg0.2.array[0] != null) {
              if (new hxbit.ArrayProxyData@935(reg0.2) == null) {
              }
              if (new hxbit.ArrayProxyData@935(reg0.2). == null) {
                new hxbit.ArrayProxyData@935(reg0.2). = new hxbit.ArrayProxyData@935(reg0.2);
              }
              // bindHost@6884
              reg0.2.array[0].bindHost(new hxbit.ArrayProxyData@935(reg0.2), 0);
            }
          }
        }
        // set_combatSkills@8949
      }
      // onModelChanged@8964
      new ent.Ship@1056().onModelChanged();
      // isValid@10806
      var valid = isValid(reg0.6);
      if (valid) {
      }
      if (!reg0.3) {
      }
      // set_validModel@9133
      reg0.4(new ent.Ship@1056());
    }, null);
  }

  function adminLoadShipData__impl(strdata: ent.Ship, _: <none>): Bool {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // getPlayer@5073
    var p = this.getPlayer();
    // allowAccess@9059
    if (!ship.allowAccess(p)) {
      return false;
    }
    try {
      // decode@17822
      // run@23384
      // shipUnserialize@10807
      var data = shipUnserialize(run(decode(strdata, null), null));
    }
    return false;
    // setUnitData@8839
    ship.setUnitData(Blueprint(data), null);
    // event@6967
    p.event(ShipModified(ship, new dynobj@10325()));
    return true;
  }

  function hasItemsLoadShipData(p: ent.Ship, inputData: st.Player, inputEquipmentStates: st.dat.Ship, _: haxe.ds.IntMap): Bool {
    // storageBypass@20237
    if (storageBypass(p)) {
      return true;
    }
    // alloc_array@333
    // <none>@334
    var added = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var removed = <none>(alloc_array([missing expr], 0));
    if (ship.equipmentStates == null) {
    }
    // getDiff@17032
    getDiff(ship.model, ship.equipmentStates.map, inputData, inputEquipmentStates, added, removed);
    // getStorageAccess@6928
    var playerStorage = p.getStorageAccess();
    // containsAll@28021
    return containsAll(playerStorage, added);
  }

  function loadShipData__impl(strdata: ent.Ship, newEquipmentStates: <none>, newExplorationSkills: haxe.ds.IntMap, newCombatSkills: hl.types.ArrayObj, hullDamage: hl.types.ArrayObj, forceShipStore: other, _: other): Bool {
    if (hullDamage == null) {
    }
    if (forceShipStore == null) {
    }
    // getPlayer@5073
    var p = this.getPlayer();
    // allowAccess@9059
    if (!ship.allowAccess(p)) {
      return false;
    }
    try {
      // decode@17822
      // run@23384
      // shipUnserialize@10807
      var newShipData = shipUnserialize(run(decode(strdata, null), null));
    }
    return false;
    // hasItemsLoadShipData@17017
    if (!hasItemsLoadShipData(this, ship, p, newShipData, newEquipmentStates)) {
      return false;
    }
    if (newShipData.name != null) {
      if (ship.model != null) {
      }
      if (newShipData.name != null) {
      }
    }
    if (false) {
      // isValidName@20258
      if (!isValidName(newShipData.name, null)) {
        // notify@6924
        notify(p, "Ship", "InvalidName", null, null);
        return false;
      }
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      } else {
        // thrown@23
        throw thrown("Can't access server on client")
      }
      // checkPurity@12689
      if (!get_value(st.$State.CURRENT_MODE).0.checkPurity(newShipData.name).isPure) {
        // notify@6924
        notify(p, "Ship", "InvalidName", null, null);
        return false;
      }
    }
    // closure capture
    <construct0>().0 = ship;
    // closure capture
    <construct0>().1 = newEquipmentStates;
    // closure capture
    <construct0>().2 = newExplorationSkills;
    // closure capture
    <construct0>().3 = newCombatSkills;
    // closure capture
    <construct0>().4 = 0;
    // closure capture
    <construct0>().5 = false;
    // closure capture
    <construct0>().6 = p;
    // closure capture
    <construct0>().7 = newShipData;
    // closure capture
    <construct0>().8 = this;
    // closure : <none>@41944
    var onUpdateShip = (_: other) -> {
      // getAvailableSkills@10782
      var availableSkills = reg0.7.getAvailableSkills();
      // removeUnavailableSkills@20189
      removeUnavailableSkills(reg0.2, availableSkills);
      // removeUnavailableSkills@20189
      removeUnavailableSkills(reg0.3, availableSkills);
      var model = reg0.0.model;
      // isValid@9050
      var wasValid = reg0.0.isValid();
      // isValid@10806
      var valid = isValid(reg0.7);
      if (valid) {
      }
      if (!reg0.5) {
      }
      // set_validModel@9133
      switch (reg0.6.persona.location.constructorIndex) {
        default:
          // thrown@23
          throw thrown("Invalid persona location")
          var b = reg0.6.persona.location.0;
          var h = reg0.6.persona.location.1;
          if (wasValid) {
            if (valid) {
            }
          }
          if (reg0.5) {
            // getService@12867
            // _hx_new@17116
            // doDock@16899
            reg0.8.getService(st.service.$ShipPersona).doDock(reg0.0, b, {room: _hx_new(63, null, null, null), slot: 0});
          } else {
            if (reg0.7.size.y == model.size.y) {
            }
            if (valid) {
              if (!wasValid) {
                // requestAccess@9477
                var access = b.requestAccess(reg0.0, null);
                // getService@12867
                // doDock@16899
                reg0.8.getService(st.service.$ShipPersona).doDock(reg0.0, b, access);
              }
            }
          }
        case 2:
          if (reg0.0.status.constructorIndex == 2) {
            var pad = reg0.0.status.1;
            if (pad != null) {
              // getService@12867
              // doLandPad@16895
              reg0.8.getService(st.service.$ShipPersona).doLandPad(reg0.0, pad);
            } else {
              // thrown@23
              throw thrown("Invalid persona location")
            }
          } else {
            // thrown@23
            throw thrown("Invalid persona location")
          }
      }
      // storageBypass@20237
      if (!storageBypass(reg0.6)) {
        // alloc_array@333
        // <none>@334
        var added = <none>(alloc_array([missing expr], 0));
        // alloc_array@333
        // <none>@334
        var removed = <none>(alloc_array([missing expr], 0));
        if (reg0.0.equipmentStates == null) {
        }
        // getDiff@17032
        getDiff(model, reg0.0.equipmentStates.map, reg0.7, reg0.1, added, removed);
        // getStorageAccess@6928
        var playerStorage = reg0.6.getStorageAccess();
        // consumeAll@23667
        // storeAll@22109
      }
      // setUnitData@8839
      reg0.0.setUnitData(Blueprint(reg0.7), reg0.1);
      if (reg0.2 == null) {
      } else {
        while (reg0.2.length > 0) {
          if (reg0.2.length <= 0) {
          }
          0++;
          if (reg0.2.array[0] != null) {
            if (new hxbit.ArrayProxyData@935(reg0.2) == null) {
            }
            if (new hxbit.ArrayProxyData@935(reg0.2). == null) {
              new hxbit.ArrayProxyData@935(reg0.2). = new hxbit.ArrayProxyData@935(reg0.2);
            }
            // bindHost@6884
            reg0.2.array[0].bindHost(new hxbit.ArrayProxyData@935(reg0.2), 0);
          }
        }
      }
      // set_explorationSkills@8946
      if (reg0.3 == null) {
      } else {
        while (reg0.3.length > 0) {
          if (reg0.3.length <= 0) {
          }
          0++;
          if (reg0.3.array[0] != null) {
            if (new hxbit.ArrayProxyData@935(reg0.3) == null) {
            }
            if (new hxbit.ArrayProxyData@935(reg0.3). == null) {
              new hxbit.ArrayProxyData@935(reg0.3). = new hxbit.ArrayProxyData@935(reg0.3);
            }
            // bindHost@6884
            reg0.3.array[0].bindHost(new hxbit.ArrayProxyData@935(reg0.3), 0);
          }
        }
      }
      // set_combatSkills@8949
      // set_hull@8937
      if (valid) {
        var props = new dynobj@10325();
        props.hasChangedColor = false;
        var prev = new haxe.ds.IntMap@344();
        if (model.pieces == null) {
        }
        while (model.pieces.array.length > 0) {
          reg25++;
          if (model.pieces.array.length <= 0) {
            var p = null;
          }
          p = model.pieces.array.array[0];
          // set@2579
          prev.set(p.id, p);
        }
        if (reg0.0.model.pieces == null) {
        }
        while (reg0.0.model.pieces.array.length > 0) {
          reg25++;
          if (reg0.0.model.pieces.array.length <= 0) {
            var p2 = null;
          }
          p2 = reg0.0.model.pieces.array.array[0];
          // get@2580
          var p1 = prev.get(p2.id);
          if (p1 == null) {
            continue;
          }
          if (p1.primaryColor != p2.primaryColor) {
            if (p2.primaryColor != 0) {
              props.hasChangedColor = true;
              break;
            }
          }
        }
        if (reg0.0.model.decals.array.length > model.decals.array.length) {
        }
        props.hasAddedDecal = false;
        // event@6967
        reg0.6.event(ShipModified(reg0.0, props));
      }
      return true;
    };
    return onUpdateShip();
  }

  function dismantleShip__impl(__return: ent.Ship, _: Function) {
    // getPlayer@5073
    var p = this.getPlayer();
    // allowAccess@9059
    if (!ship.allowAccess(p)) {
      __return(false);
      return;
    }
    // get_owner@8835
    var corpo = ship.get_owner();
    // closure capture
    <construct0>().0 = ship;
    // closure capture
    <construct0>().1 = __return;
    // closure capture
    <construct0>().2 = p;
    // closure : <none>@41945
    // transaction@5082
    corpo.transaction((_: other) -> {
      var fallback = null;
      if (reg0.2.selfCorpo.ownedShips == null) {
      }
      while (reg0.2.selfCorpo.ownedShips.array.length > 0) {
        reg9++;
        if (reg0.2.selfCorpo.ownedShips.array.length <= 0) {
          var s = null;
        }
        s = reg0.2.selfCorpo.ownedShips.array.array[0];
        if (s != reg0.0) {
          fallback = s;
          break;
        }
      }
      if (fallback == null) {
        reg0.1(false);
        return;
      }
      if (reg0.2.lastShip == reg0.0) {
        // set_lastShip@7049
      }
      // remove@5078
      reg0.0.remove();
      // storageBypass@20237
      if (!storageBypass(reg0.2)) {
        var equipmentStates = if (reg0.0.equipmentStates == null) {
          null;
        } else {
          reg0.0.equipmentStates.map;
        };
        // getItemCounts@10771
        var items = reg0.0.model.getItemCounts(equipmentStates, true);
        // getStorageAccess@6928
        var playerStorage = reg0.2.getStorageAccess();
        // storeAll@22109
      }
      // event@6967
      reg0.2.event(ShipRemoved(reg0.0));
      reg0.1(true);
    }, null);
  }

  function getCLID(): Int {
    return st.service.$ShipManager.__clid;
  }

  function createNewShip(equipmentStates: <none>, explorationSkills: haxe.ds.IntMap, combatSkills: hl.types.ArrayObj, assignPad: hl.types.ArrayObj, forceShipStore: ent.b.LandingPad, onResult: other, _: Function) {
    if (forceShipStore == null) {
    }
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
        // networkGetName@17031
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
      // closure : <none>@41946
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
        // addString@5139
        this.__host.clients.array[0].ctx.addString(strdata);
        if (equipmentStates == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
          break;
        }
        // alloc_bytes@14396
        // allocI32@53
        // keys@2583
        while (equipmentStates.keys().hasNext()) {
          // push@302
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(reg39.length + 1);
        while (allocI32(alloc_bytes(0), 0).length > 0) {
          if (allocI32(alloc_bytes(0), 0).length <= 0) {
          }
          0++;
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(allocI32(alloc_bytes(0), 0).bytes[0 << 2]);
          // get@2580
          if (equipmentStates.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]) == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          // serialize@10735
          equipmentStates.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]).serialize(this.__host.clients.array[0].ctx);
        }
        if (explorationSkills == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
          break;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(explorationSkills.length + 1);
        while (explorationSkills.length > 0) {
          if (explorationSkills.length <= 0) {
          }
          0++;
          if (explorationSkills.array[0] == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          // serialize@10220
          explorationSkills.array[0].serialize(this.__host.clients.array[0].ctx);
        }
        if (combatSkills == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
          break;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(combatSkills.length + 1);
        while (combatSkills.length > 0) {
          if (combatSkills.length <= 0) {
          }
          0++;
          if (combatSkills.array[0] == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          // serialize@10220
          combatSkills.array[0].serialize(this.__host.clients.array[0].ctx);
        }
        if (assignPad == null) {
        }
        if (assignPad. == null) {
          assignPad. = assignPad;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(assignPad);
        if (false == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addByte@5118
        this.__host.clients.array[0].ctx.addByte(1);
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(false);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41947
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: ent.Ship) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // createNewShip__impl@17015
    createNewShip__impl(this, strdata, equipmentStates, explorationSkills, combatSkills, assignPad, false, onResult.array[0]);
  }

  function adminLoadShipData(strdata: ent.Ship, onResult: <none>, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 2, this.__host.self.ownerObject)) {
        // networkGetName@17031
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
      // closure : <none>@41948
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
        if (ship == null) {
        }
        if (ship. == null) {
          ship. = ship;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(ship);
        // addString@5139
        this.__host.clients.array[0].ctx.addString(strdata);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, onResult.<none>.<none>));
      }
      return;
    }
    // adminLoadShipData__impl@17016
    var _v = this.adminLoadShipData__impl(ship, strdata);
    if (onResult != null) {
    }
  }

  function loadShipData(strdata: ent.Ship, newEquipmentStates: <none>, newExplorationSkills: haxe.ds.IntMap, newCombatSkills: hl.types.ArrayObj, hullDamage: hl.types.ArrayObj, forceShipStore: other, onResult: other, _: Function) {
    if (hullDamage == null) {
    }
    if (forceShipStore == null) {
    }
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 3, this.__host.self.ownerObject)) {
        // networkGetName@17031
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
      // closure : <none>@41949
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
        if (ship == null) {
        }
        if (ship. == null) {
          ship. = ship;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(ship);
        // addString@5139
        this.__host.clients.array[0].ctx.addString(strdata);
        if (newEquipmentStates == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
          break;
        }
        // alloc_bytes@14396
        // allocI32@53
        // keys@2583
        while (newEquipmentStates.keys().hasNext()) {
          // push@302
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(reg37.length + 1);
        while (allocI32(alloc_bytes(0), 0).length > 0) {
          if (allocI32(alloc_bytes(0), 0).length <= 0) {
          }
          0++;
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(allocI32(alloc_bytes(0), 0).bytes[0 << 2]);
          // get@2580
          if (newEquipmentStates.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]) == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          // serialize@10735
          newEquipmentStates.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]).serialize(this.__host.clients.array[0].ctx);
        }
        if (newExplorationSkills == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
          break;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(newExplorationSkills.length + 1);
        while (newExplorationSkills.length > 0) {
          if (newExplorationSkills.length <= 0) {
          }
          0++;
          if (newExplorationSkills.array[0] == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          // serialize@10220
          newExplorationSkills.array[0].serialize(this.__host.clients.array[0].ctx);
        }
        if (newCombatSkills == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
          break;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(newCombatSkills.length + 1);
        while (newCombatSkills.length > 0) {
          if (newCombatSkills.length <= 0) {
          }
          0++;
          if (newCombatSkills.array[0] == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          // serialize@10220
          newCombatSkills.array[0].serialize(this.__host.clients.array[0].ctx);
        }
        if (0 == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addByte@5118
        this.__host.clients.array[0].ctx.addByte(1);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(0);
        if (false == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addByte@5118
        this.__host.clients.array[0].ctx.addByte(1);
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(false);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, onResult.<none>.<none>));
      }
      return;
    }
    // loadShipData__impl@17018
    var _v = loadShipData__impl(this, ship, strdata, newEquipmentStates, newExplorationSkills, newCombatSkills, 0, false);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function dismantleShip(onResult: ent.Ship, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 4, this.__host.self.ownerObject)) {
        // networkGetName@17031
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
      // closure : <none>@41950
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
        if (ship == null) {
        }
        if (ship. == null) {
          ship. = ship;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(ship);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41951
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // dismantleShip__impl@17019
    this.dismantleShip__impl(ship, onResult.array[0]);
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
        var strdata = null;
        var equipmentStates = null;
        var explorationSkills = null;
        var combatSkills = null;
        var assignPad = null;
        var forceShipStore = null;
        var __v = null;
        // getString@5142
        strdata = __ctx.getString();
        // getInt@5133
        if (__ctx.getInt() == 0) {
        } else {
          while (__ctx.getInt() > 0) {
            __ctx.getInt()--;
            // getInt@5133
            var k0 = __ctx.getInt();
            reg24++;
            __ctx.inPos = reg24;
            // get@351
            if (__ctx.input.get(__ctx.inPos) == 0) {
              var v0 = null;
            }
            __ctx.inPos--;
            __ctx.inPos = __ctx.inPos;
            // doUnserialize@6700
            v0 = doUnserialize(__ctx);
            // set@2579
            new haxe.ds.IntMap@344().set(k0, v0);
          }
        }
        equipmentStates = new haxe.ds.IntMap@344();
        // getInt@5133
        if (__ctx.getInt() == 0) {
        } else {
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          while (__ctx.getInt() > 0) {
            reg22++;
            reg31++;
            __ctx.inPos = reg31;
            // get@351
            if (__ctx.input.get(__ctx.inPos) == 0) {
              var e0 = null;
            }
            __ctx.inPos--;
            __ctx.inPos = __ctx.inPos;
            // doUnserialize@10226
            e0 = doUnserialize(__ctx);
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
              // __expand@84
              <none>(alloc_array([missing expr], 0)).__expand(0);
            }
            <none>(alloc_array([missing expr], 0)).array[0] = e0;
          }
        }
        explorationSkills = <none>(alloc_array([missing expr], 0));
        // getInt@5133
        if (__ctx.getInt() == 0) {
          combatSkills = null;
        } else {
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          combatSkills = <none>(alloc_array([missing expr], 0));
          while (__ctx.getInt() > 0) {
            reg22++;
            reg31++;
            __ctx.inPos = reg31;
            // get@351
            if (__ctx.input.get(__ctx.inPos) == 0) {
              e0 = null;
            }
            __ctx.inPos--;
            __ctx.inPos = __ctx.inPos;
            // doUnserialize@10226
            e0 = doUnserialize(__ctx);
            if (combatSkills.length <= 0) {
              // __expand@84
              combatSkills.__expand(0);
            }
            combatSkills.array[0] = e0;
          }
        }
        // getRef@5162
        assignPad = __ctx.getRef(ent.b.$LandingPad, ent.b.$LandingPad.__clid);
        reg6++;
        __ctx.inPos = reg6;
        // get@351
        forceShipStore = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          reg6++;
          __ctx.inPos = reg6;
          // get@351
          if (__ctx.input.get(__ctx.inPos) != 0) {
          }
          false;
        };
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
        // closure : <none>@41952
        var onResult = (v: other, _: ent.Ship) -> {
          // beginAsyncRPCResult@5296
          if (v.1.beginAsyncRPCResult(v.2) == null) {
            return;
          }
          if (reg1 == null) {
          } else {
            if (reg1. == null) {
              reg1. = reg1;
            }
          }
          // addKnownRef@5305
          v.0.addKnownRef(reg1);
          // endAsyncRPCResult@5297
          v.1.endAsyncRPCResult();
        };
        // createNewShip__impl@17015
        createNewShip__impl(this, strdata, equipmentStates, explorationSkills, combatSkills, assignPad, forceShipStore, onResult);
      case 2:
        var ship = null;
        strdata = null;
        // getRef@5162
        ship = __ctx.getRef(ent.$Ship, ent.$Ship.__clid);
        // getString@5142
        strdata = __ctx.getString();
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
        // adminLoadShipData__impl@17016
        var result = this.adminLoadShipData__impl(ship, strdata);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 3:
        ship = null;
        strdata = null;
        var newEquipmentStates = null;
        var newExplorationSkills = null;
        var newCombatSkills = null;
        var hullDamage = null;
        forceShipStore = null;
        // getRef@5162
        ship = __ctx.getRef(ent.$Ship, ent.$Ship.__clid);
        // getString@5142
        strdata = __ctx.getString();
        // getInt@5133
        if (__ctx.getInt() == 0) {
        } else {
          while (__ctx.getInt() > 0) {
            __ctx.getInt()--;
            // getInt@5133
            k0 = __ctx.getInt();
            reg24++;
            __ctx.inPos = reg24;
            // get@351
            if (__ctx.input.get(__ctx.inPos) == 0) {
              v0 = null;
            }
            __ctx.inPos--;
            __ctx.inPos = __ctx.inPos;
            // doUnserialize@6700
            v0 = doUnserialize(__ctx);
            // set@2579
            new haxe.ds.IntMap@344().set(k0, v0);
          }
        }
        newEquipmentStates = new haxe.ds.IntMap@344();
        // getInt@5133
        if (__ctx.getInt() == 0) {
        } else {
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          while (__ctx.getInt() > 0) {
            reg22++;
            reg31++;
            __ctx.inPos = reg31;
            // get@351
            if (__ctx.input.get(__ctx.inPos) == 0) {
              e0 = null;
            }
            __ctx.inPos--;
            __ctx.inPos = __ctx.inPos;
            // doUnserialize@10226
            e0 = doUnserialize(__ctx);
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
              // __expand@84
              <none>(alloc_array([missing expr], 0)).__expand(0);
            }
            <none>(alloc_array([missing expr], 0)).array[0] = e0;
          }
        }
        newExplorationSkills = <none>(alloc_array([missing expr], 0));
        // getInt@5133
        if (__ctx.getInt() == 0) {
          newCombatSkills = null;
        } else {
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          newCombatSkills = <none>(alloc_array([missing expr], 0));
          while (__ctx.getInt() > 0) {
            reg22++;
            reg31++;
            __ctx.inPos = reg31;
            // get@351
            if (__ctx.input.get(__ctx.inPos) == 0) {
              e0 = null;
            }
            __ctx.inPos--;
            __ctx.inPos = __ctx.inPos;
            // doUnserialize@10226
            e0 = doUnserialize(__ctx);
            if (newCombatSkills.length <= 0) {
              // __expand@84
              newCombatSkills.__expand(0);
            }
            newCombatSkills.array[0] = e0;
          }
        }
        reg6++;
        __ctx.inPos = reg6;
        // get@351
        hullDamage = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          // getFloat@358
          __ctx.inPos = __ctx.inPos + 4;
          __ctx.input.getFloat(__ctx.inPos);
        };
        reg6++;
        __ctx.inPos = reg6;
        // get@351
        forceShipStore = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          reg6++;
          __ctx.inPos = reg6;
          // get@351
          if (__ctx.input.get(__ctx.inPos) != 0) {
          }
          false;
        };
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
        if (!this.networkAllow(1, 3, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // loadShipData__impl@17018
        result = loadShipData__impl(this, ship, strdata, newEquipmentStates, newExplorationSkills, newCombatSkills, hullDamage, forceShipStore);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 4:
        ship = null;
        __v = null;
        // getRef@5162
        ship = __ctx.getRef(ent.$Ship, ent.$Ship.__clid);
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
        if (!this.networkAllow(1, 4, this.__host.get_rpcClient().ownerObject)) {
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
        // closure : <none>@41953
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
        // dismantleShip__impl@17019
        this.dismantleShip__impl(ship, onResult);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 6)[0] = [unknown enum variant];
    alloc_array([missing expr], 6)[1] = PMap([unknown enum variant], PStruct("st.dat.EquippedShipItem"));
    alloc_array([missing expr], 6)[2] = PArray(PStruct("st.dat.Skill"));
    alloc_array([missing expr], 6)[3] = PArray(PStruct("st.dat.Skill"));
    alloc_array([missing expr], 6)[4] = PSerializable("ent.b.LandingPad");
    alloc_array([missing expr], 6)[5] = PNull([unknown enum variant]);
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = PSerializable("ent.Ship");
    alloc_array([missing expr], 2)[1] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = PSerializable("ent.Ship");
    alloc_array([missing expr], 7)[1] = [unknown enum variant];
    alloc_array([missing expr], 7)[2] = PMap([unknown enum variant], PStruct("st.dat.EquippedShipItem"));
    alloc_array([missing expr], 7)[3] = PArray(PStruct("st.dat.Skill"));
    alloc_array([missing expr], 7)[4] = PArray(PStruct("st.dat.Skill"));
    alloc_array([missing expr], 7)[5] = PNull([unknown enum variant]);
    alloc_array([missing expr], 7)[6] = PNull([unknown enum variant]);
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PSerializable("ent.Ship");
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
        return "createNewShip";
        return "adminLoadShipData";
        return "loadShipData";
        return "dismantleShip";
    }
  }
}

static function <none>(ship: other, _: ent.Ship): Bool {
  switch (ship.2.persona.location.constructorIndex) {
    default:
      // notify@6924
      notify(ship.2, "GenericMessage", "OutOfRange", null, null);
      return false;
      var b = ship.2.persona.location.0;
      var h = ship.2.persona.location.1;
      var access = null;
      // isValid@9050
      if (reg1.isValid()) {
      }
      if (ship.1) {
        // _hx_new@17116
        access = {room: _hx_new(63, null, null, null), slot: 0};
      } else {
        // requestAccess@9477
        access = b.requestAccess(reg1, null);
        if (access == null) {
          // notify@6924
          notify(ship.2, "RequestDock", "NoAvailableSlots", null, null);
          return false;
        }
      }
      // getService@12867
      // doDock@16899
      ship.3.getService(st.service.$ShipPersona).doDock(reg1, b, access);
    case 2:
      var planet = ship.2.persona.location.0;
      if (ship.0 != null) {
        // set_planet@5511
        // getService@12867
        // doLandPad@16895
        ship.3.getService(st.service.$ShipPersona).doLandPad(reg1, ship.0);
      } else {
        // notify@6924
        notify(ship.2, "GenericMessage", "OutOfRange", null, null);
        return false;
      }
  }
  return true;
}

static function <none>(ship: other, _: ent.Ship) {
  if (!ship.7(reg1)) {
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "The ship could not be spawned !");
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
    logError("spacecraft", getVersion(), "The ship could not be spawned !", false, new dynobj@10325(), null, null);
    // remove@5078
    reg1.remove();
  }
}

static function <none>(_: other) {
  // canAddShip@6719
  if (!reg0.8.canAddShip()) {
    if (reg0.8.singlePlayer != null) {
    }
    // notify@6924
    notify(reg0.5, "StationEditShip", "MaximumShipsReachedCorpo", null, null);
    reg0.4(null);
    return;
  }
  // getStorageAccess@6928
  var playerStorage = reg0.5.getStorageAccess();
  // getItemCounts@10771
  var requiredItems = reg0.6.getItemCounts(reg0.0, true);
  // storageBypass@20237
  if (storageBypass(reg0.5)) {
    requiredItems = _hx_new();
  }
  // containsAll@28021
  if (!containsAll(playerStorage, requiredItems)) {
    reg0.4(null);
    return;
  }
  if (reg0.5.currentShip != null) {
  }
  if (reg0.5.persona.cinematicSystem != null) {
  }
  // closure : <none>@41943
  if (containsAll(playerStorage, requiredItems)) {
    reg0.4(null);
    return;
  }
  // consumeAll@23667
  if (!consumeAll(playerStorage, requiredItems)) {
    // thrown@23
    throw thrown("assert")
  }
  // event@6967
  reg0.5.event(ShipCreated(new ent.Ship@1056()));
  if (reg0.0 == null) {
  } else {
    if (reg0.0 == null) {
    } else {
      if (reg0.0. == null) {
      }
    }
    // iterator@9445
    while (new hxbit.MapData@937(reg0.0).iterator().hasNext()) {
      if (new hxbit.MapData@937(reg0.0) == null) {
      }
      if (new hxbit.MapData@937(reg0.0). == null) {
        new hxbit.MapData@937(reg0.0). = new hxbit.MapData@937(reg0.0);
      }
      // bindHost@10497
      new hxbit.MapData@937(reg0.0).iterator().next().bindHost(new hxbit.MapData@937(reg0.0), 0);
    }
  }
  // set_equipmentStates@8952
  if (reg0.1 != null) {
    if (reg0.1 == null) {
    } else {
      while (reg0.1.length > 0) {
        if (reg0.1.length <= 0) {
        }
        0++;
        if (reg0.1.array[0] != null) {
          if (new hxbit.ArrayProxyData@935(reg0.1) == null) {
          }
          if (new hxbit.ArrayProxyData@935(reg0.1). == null) {
            new hxbit.ArrayProxyData@935(reg0.1). = new hxbit.ArrayProxyData@935(reg0.1);
          }
          // bindHost@6884
          reg0.1.array[0].bindHost(new hxbit.ArrayProxyData@935(reg0.1), 0);
        }
      }
    }
    // set_explorationSkills@8946
  }
  if (reg0.2 != null) {
    if (reg0.2 == null) {
    } else {
      while (reg0.2.length > 0) {
        if (reg0.2.length <= 0) {
        }
        0++;
        if (reg0.2.array[0] != null) {
          if (new hxbit.ArrayProxyData@935(reg0.2) == null) {
          }
          if (new hxbit.ArrayProxyData@935(reg0.2). == null) {
            new hxbit.ArrayProxyData@935(reg0.2). = new hxbit.ArrayProxyData@935(reg0.2);
          }
          // bindHost@6884
          reg0.2.array[0].bindHost(new hxbit.ArrayProxyData@935(reg0.2), 0);
        }
      }
    }
    // set_combatSkills@8949
  }
  // onModelChanged@8964
  new ent.Ship@1056().onModelChanged();
  // isValid@10806
  var valid = isValid(reg0.6);
  if (valid) {
  }
  if (!reg0.3) {
  }
  // set_validModel@9133
  reg0.4(new ent.Ship@1056());
}

static function <none>(_: other): Bool {
  // getAvailableSkills@10782
  var availableSkills = reg0.7.getAvailableSkills();
  // removeUnavailableSkills@20189
  removeUnavailableSkills(reg0.2, availableSkills);
  // removeUnavailableSkills@20189
  removeUnavailableSkills(reg0.3, availableSkills);
  var model = reg0.0.model;
  // isValid@9050
  var wasValid = reg0.0.isValid();
  // isValid@10806
  var valid = isValid(reg0.7);
  if (valid) {
  }
  if (!reg0.5) {
  }
  // set_validModel@9133
  switch (reg0.6.persona.location.constructorIndex) {
    default:
      // thrown@23
      throw thrown("Invalid persona location")
      var b = reg0.6.persona.location.0;
      var h = reg0.6.persona.location.1;
      if (wasValid) {
        if (valid) {
        }
      }
      if (reg0.5) {
        // getService@12867
        // _hx_new@17116
        // doDock@16899
        reg0.8.getService(st.service.$ShipPersona).doDock(reg0.0, b, {room: _hx_new(63, null, null, null), slot: 0});
      } else {
        if (reg0.7.size.y == model.size.y) {
        }
        if (valid) {
          if (!wasValid) {
            // requestAccess@9477
            var access = b.requestAccess(reg0.0, null);
            // getService@12867
            // doDock@16899
            reg0.8.getService(st.service.$ShipPersona).doDock(reg0.0, b, access);
          }
        }
      }
    case 2:
      if (reg0.0.status.constructorIndex == 2) {
        var pad = reg0.0.status.1;
        if (pad != null) {
          // getService@12867
          // doLandPad@16895
          reg0.8.getService(st.service.$ShipPersona).doLandPad(reg0.0, pad);
        } else {
          // thrown@23
          throw thrown("Invalid persona location")
        }
      } else {
        // thrown@23
        throw thrown("Invalid persona location")
      }
  }
  // storageBypass@20237
  if (!storageBypass(reg0.6)) {
    // alloc_array@333
    // <none>@334
    var added = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var removed = <none>(alloc_array([missing expr], 0));
    if (reg0.0.equipmentStates == null) {
    }
    // getDiff@17032
    getDiff(model, reg0.0.equipmentStates.map, reg0.7, reg0.1, added, removed);
    // getStorageAccess@6928
    var playerStorage = reg0.6.getStorageAccess();
    // consumeAll@23667
    // storeAll@22109
  }
  // setUnitData@8839
  reg0.0.setUnitData(Blueprint(reg0.7), reg0.1);
  if (reg0.2 == null) {
  } else {
    while (reg0.2.length > 0) {
      if (reg0.2.length <= 0) {
      }
      0++;
      if (reg0.2.array[0] != null) {
        if (new hxbit.ArrayProxyData@935(reg0.2) == null) {
        }
        if (new hxbit.ArrayProxyData@935(reg0.2). == null) {
          new hxbit.ArrayProxyData@935(reg0.2). = new hxbit.ArrayProxyData@935(reg0.2);
        }
        // bindHost@6884
        reg0.2.array[0].bindHost(new hxbit.ArrayProxyData@935(reg0.2), 0);
      }
    }
  }
  // set_explorationSkills@8946
  if (reg0.3 == null) {
  } else {
    while (reg0.3.length > 0) {
      if (reg0.3.length <= 0) {
      }
      0++;
      if (reg0.3.array[0] != null) {
        if (new hxbit.ArrayProxyData@935(reg0.3) == null) {
        }
        if (new hxbit.ArrayProxyData@935(reg0.3). == null) {
          new hxbit.ArrayProxyData@935(reg0.3). = new hxbit.ArrayProxyData@935(reg0.3);
        }
        // bindHost@6884
        reg0.3.array[0].bindHost(new hxbit.ArrayProxyData@935(reg0.3), 0);
      }
    }
  }
  // set_combatSkills@8949
  // set_hull@8937
  if (valid) {
    var props = new dynobj@10325();
    props.hasChangedColor = false;
    var prev = new haxe.ds.IntMap@344();
    if (model.pieces == null) {
    }
    while (model.pieces.array.length > 0) {
      reg25++;
      if (model.pieces.array.length <= 0) {
        var p = null;
      }
      p = model.pieces.array.array[0];
      // set@2579
      prev.set(p.id, p);
    }
    if (reg0.0.model.pieces == null) {
    }
    while (reg0.0.model.pieces.array.length > 0) {
      reg25++;
      if (reg0.0.model.pieces.array.length <= 0) {
        var p2 = null;
      }
      p2 = reg0.0.model.pieces.array.array[0];
      // get@2580
      var p1 = prev.get(p2.id);
      if (p1 == null) {
        continue;
      }
      if (p1.primaryColor != p2.primaryColor) {
        if (p2.primaryColor != 0) {
          props.hasChangedColor = true;
          break;
        }
      }
    }
    if (reg0.0.model.decals.array.length > model.decals.array.length) {
    }
    props.hasAddedDecal = false;
    // event@6967
    reg0.6.event(ShipModified(reg0.0, props));
  }
  return true;
}

static function <none>(_: other) {
  var fallback = null;
  if (reg0.2.selfCorpo.ownedShips == null) {
  }
  while (reg0.2.selfCorpo.ownedShips.array.length > 0) {
    reg9++;
    if (reg0.2.selfCorpo.ownedShips.array.length <= 0) {
      var s = null;
    }
    s = reg0.2.selfCorpo.ownedShips.array.array[0];
    if (s != reg0.0) {
      fallback = s;
      break;
    }
  }
  if (fallback == null) {
    reg0.1(false);
    return;
  }
  if (reg0.2.lastShip == reg0.0) {
    // set_lastShip@7049
  }
  // remove@5078
  reg0.0.remove();
  // storageBypass@20237
  if (!storageBypass(reg0.2)) {
    var equipmentStates = if (reg0.0.equipmentStates == null) {
      null;
    } else {
      reg0.0.equipmentStates.map;
    };
    // getItemCounts@10771
    var items = reg0.0.model.getItemCounts(equipmentStates, true);
    // getStorageAccess@6928
    var playerStorage = reg0.2.getStorageAccess();
    // storeAll@22109
  }
  // event@6967
  reg0.2.event(ShipRemoved(reg0.0));
  reg0.1(true);
}

static function <none>(__ctx: hl.types.ArrayObj, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  // getRef@5162
  _v = reg1.getRef(ent.$Ship, ent.$Ship.__clid);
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

