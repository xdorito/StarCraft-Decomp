// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.SpaceBase extends ent.SpaceObject {
  var buildings: hxbit.ArrayProxyData;
  var connectors: hxbit.ArrayProxyData;
  var droneSystem: st.base.DroneSystem;
  var customName: <none>;
  var abandonedTime: Float;
  var claimedTechXP: Int;
  var totalTechXP: Int;
  var cumulatedCraftTime: Float;
  var spaceRoutes: st.SpaceRouteHub;
  var exploitableDeposits: hxbit.MapData;
  var sharedData: st.SpaceBaseSharedData;
  var overBuildLimit: Bool;
  var anchorRotation: Float;
  var mainBuilding: ent.b.BaseBuilding;
  var placementGrid: h3d.MatrixImpl;
  var spaceBaseNetworks: st.base.SpaceBaseNetworks;
  var fndObjs: hl.types.ArrayObj;
  var fndsChanged: Bool;
  var fluidTanksModifiedCallbacks: hl.types.ArrayObj;
  var prevBaseBatching: Bool;
  var batcher: h3d.scene.Batcher;
  static var __clid: Int;

  static function __constructor__(planet: ent.SpaceBase, owner: ent.Planet, anchorRotation: st.Corpo, _: Float) {
    this.prevBaseBatching = true;
    // alloc_array@333
    // <none>@334
    this.fluidTanksModifiedCallbacks = <none>(alloc_array([missing expr], 0));
    this.fndsChanged = false;
    this.anchorRotation = $Math.NaN;
    this.overBuildLimit = false;
    var parentState1 = if (owner != null) {
      owner;
    } else {
      planet;
    };
    // set_planet@5511
    // set_anchorRotation@17237
    // __constructor__@5522
    __constructor__(this, parentState1);
    if (parentState1 != null) {
      // alloc_array@333
      // <none>@334
      var existingNames = <none>(alloc_array([missing expr], 0));
      if (parentState1.ownedBases == null) {
      }
      while (parentState1.ownedBases.array.length > 0) {
        reg19++;
        if (parentState1.ownedBases.array.length <= 0) {
          var b = null;
        }
        b = parentState1.ownedBases.array.array[0];
        // get_system@5483
        // get_system@5483
        if (b.get_system() == parentState1.get_system()) {
          // getName@17154
          // push@64
        }
      }
      if (existingNames.length > 0) {
        // __add__@21
        // generateIncrementName@20786
        // set_customName@17210
      }
      // push@64
      if (parentState1.ownedBases.obj != null) {
      }
    }
    if (this.droneSystem == null) {
      // set_droneSystem@17207
    }
    if (this.spaceRoutes == null) {
      // set_spaceRoutes@17225
    }
    // set_sharedData@17231
    // getClass@15771
    if (getClass(this) == ent.$SpaceBase) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function craftTimeToTechXP(craftTime: Float): Int {
    // math_pow@620
    // math_floor@619
    return math_floor(math_pow($Const.TechXPCoefficient * craftTime, $Const.TechXPExponent));
  }

  static function techXPToCraftTime(techXP: Int): Float {
    // math_pow@620
    // math_ceil@621
    if (techXP > math_ceil(math_pow(techXP, 1 / $Const.TechXPExponent) / $Const.TechXPCoefficient)) {
      return techXP;
    }
    return math_ceil(math_pow(techXP, 1 / $Const.TechXPExponent) / $Const.TechXPCoefficient);
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.SpaceBase) {
    if (__this.buildings == null) {
    }
    if (__this.buildings.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.buildings.array.length + 1);
      while (__this.buildings.array.length > 0) {
        if (__this.buildings.array.length <= 0) {
        }
        0++;
        if (__this.buildings.array.array[0] == null) {
        }
        if (__this.buildings.array.array[0]. == null) {
          __this.buildings.array.array[0]. = __this.buildings.array.array[0];
        }
        __ctx.input(__this.buildings.array.array[0]);
      }
    }
    if (__this.connectors == null) {
    }
    if (__this.connectors.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.connectors.array.length + 1);
      while (__this.connectors.array.length > 0) {
        if (__this.connectors.array.length <= 0) {
        }
        0++;
        if (__this.connectors.array.array[0] == null) {
        }
        if (__this.connectors.array.array[0]. == null) {
          __this.connectors.array.array[0]. = __this.connectors.array.array[0];
        }
        __ctx.input(__this.connectors.array.array[0]);
      }
    }
    if (__this.droneSystem == null) {
    } else {
      if (__this.droneSystem. == null) {
        __this.droneSystem. = __this.droneSystem;
      }
    }
    __ctx.input(__this.droneSystem);
    // addString@5139
    __ctx.addString(__this.customName);
    // addFloat@5124
    __ctx.addFloat(__this.abandonedTime);
    // addInt@5121
    __ctx.addInt(__this.claimedTechXP);
    // addInt@5121
    __ctx.addInt(__this.totalTechXP);
    // addFloat@5124
    __ctx.addFloat(__this.cumulatedCraftTime);
    if (__this.spaceRoutes == null) {
    } else {
      if (__this.spaceRoutes. == null) {
        __this.spaceRoutes. = __this.spaceRoutes;
      }
    }
    __ctx.input(__this.spaceRoutes);
    if (__this.exploitableDeposits == null) {
    }
    if (__this.exploitableDeposits.map == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_array@333
      // <none>@334
      // keys@536
      while (__this.exploitableDeposits.map.keys().hasNext()) {
        // push@64
      }
      // addInt@5121
      __ctx.addInt(reg6.length + 1);
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        // addString@5139
        __ctx.addString(<none>(alloc_array([missing expr], 0)).array[0]);
        // get@532
        // addInt@5121
        __ctx.addInt(__this.exploitableDeposits.map.get(<none>(alloc_array([missing expr], 0)).array[0]));
      }
    }
    if (__this.sharedData == null) {
    } else {
      if (__this.sharedData. == null) {
        __this.sharedData. = __this.sharedData;
      }
    }
    __ctx.input(__this.sharedData);
    // addBool@5126
    __ctx.addBool(__this.overBuildLimit);
    // addFloat@5124
    __ctx.addFloat(__this.anchorRotation);
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.SpaceBase) {
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg10++;
        var e0 = __ctx.usedStructs(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_buildings@17121
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg10++;
        e0 = __ctx.usedStructs(ent.b.$Connector, ent.b.$Connector.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_connectors@17204
    // set_droneSystem@17207
    // getString@5142
    // set_customName@17210
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_abandonedTime@17213
    // getInt@5133
    // set_claimedTechXP@17216
    // getInt@5133
    // set_totalTechXP@17219
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_cumulatedCraftTime@17222
    // set_spaceRoutes@17225
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        // getString@5142
        var k0 = __ctx.getString();
        // getInt@5133
        var v0 = __ctx.getInt();
        // set@533
        new haxe.ds.StringMap@137().set(k0, v0);
      }
    }
    if (new haxe.ds.StringMap@137() == null) {
    } else {
      if (new haxe.ds.StringMap@137() == null) {
      } else {
        if (new haxe.ds.StringMap@137(). == null) {
        }
      }
    }
    // set_exploitableDeposits@17228
    // set_sharedData@17231
    reg4++;
    __ctx.inPos = reg4;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_overBuildLimit@17234
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_anchorRotation@17237
  }

  function clearFoundations() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      if (reg1.fndObjs != null) {
        while (reg1.fndObjs.length > 0) {
          if (reg1.fndObjs.length <= 0) {
          }
          0++;
          if (reg1.fndObjs.array[0] != null) {
            // remove@5078
            reg1.fndObjs.array[0].remove();
          }
        }
        // alloc_array@333
        // <none>@334
        this.fndObjs = <none>(alloc_array([missing expr], 0));
      }
    }
  }

  function get_abandoned(): Bool {
    return false;
  }

  function isCurrentServer(): Bool {
    // isCurrentServer@5430
    return this.planet.isCurrentServer();
  }

  function set_buildings(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.buildings != b) {
      // networkSetBit@5031
      this.networkSetBit(7);
      if (b != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        b.bindHost(this, 7);
      }
    }
    this.buildings = b;
    this.fndsChanged = true;
    return this.buildings;
  }

  function get_owner(): st.Corpo {
    // check@14
    if (st.$Corpo.check(this.parentState)) {
    }
    return null;
  }

  function get_mainBuilding(): ent.b.BaseBuilding {
    if (this.mainBuilding == null) {
      if (this.buildings == null) {
      }
      while (this.buildings.array.length > 0) {
        reg6++;
        if (this.buildings.array.length <= 0) {
        }
        // hasTag@5654
        if (this.buildings.array.array[0].hasTag("MainBaseBuilding")) {
          break;
        }
      }
      this.mainBuilding = this.buildings.array.array[0];
    }
    return this.mainBuilding;
  }

  function get_placementGrid(): h3d.MatrixImpl {
    // get_mainBuilding@17123
    if (this.get_mainBuilding() == null) {
      return null;
    }
    if (this.placementGrid == null) {
      // getAnchorRotation@17190
      // toMatrix@4363
      this.placementGrid = this.getAnchorRotation().toMatrix(null);
      this.placementGrid._41 = this.x;
      this.placementGrid._42 = this.y;
      this.placementGrid._43 = this.z;
    }
    return this.placementGrid;
  }

  function get_buildPoints(): Int {
    // getAttribute@17130
    return this.getAttribute("BuildPointsCost");
  }

  function get_decoPoints(): Int {
    // getAttribute@17130
    return this.getAttribute("DecoPointsCost");
  }

  function get_maxDecoPoints(): Int {
    // getAttribute@17130
    return this.getAttribute("MaxDecoPoints");
  }

  function get_maxTechnologyXP(): Int {
    // getAttribute@17130
    return this.getAttribute("MaxTechXP");
  }

  function get_availableTechXP(): Int {
    return this.totalTechXP - this.claimedTechXP;
  }

  function getAttribute(_: <none>): Float {
    var total = 0;
    if (this.buildings == null) {
    }
    while (this.buildings.array.length > 0) {
      reg7++;
      if (this.buildings.array.length <= 0) {
        var b = null;
      }
      b = this.buildings.array.array[0];
      if (b != null) {
        // getAttribute@5722
        total = total + b.getAttribute(k);
      }
    }
    return total;
  }

  function onItemsCrafted(_: Float) {
    // math_pow@620
    // math_floor@619
    var prev = math_floor(math_pow($Const.TechXPCoefficient * this.cumulatedCraftTime, $Const.TechXPExponent));
    // set_cumulatedCraftTime@17222
    // math_pow@620
    // math_floor@619
    var v = math_floor(math_pow($Const.TechXPCoefficient * this.cumulatedCraftTime, $Const.TechXPExponent));
    var diff = v - prev;
    // getAttribute@17130
    if (this.getAttribute("MaxTechXP") > this.totalTechXP + diff) {
      // getAttribute@17130
      if (this.getAttribute("MaxTechXP") > this.totalTechXP + diff) {
      }
      // set_totalTechXP@17219
    }
  }

  function claimTechXp__impl(): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    if (this.abandonedTime <= 0) {
      // hasAccess@17156
    }
    if (!this.hasAccess(p)) {
      return false;
    }
    var xp = this.totalTechXP - this.claimedTechXP;
    if (xp <= 0) {
      return false;
    }
    // set_claimedTechXP@17216
    // giveExp@11333
    p.progress.giveExp("Technology", xp);
    return true;
  }

  function adminSetTechXP__impl(claimed: Int, _: Int): Bool {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // set_totalTechXP@17219
    // set_claimedTechXP@17216
    return true;
  }

  function initObject() {
    // removeObject@17137
    this.removeObject();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    this.obj = new h3d.scene.Object@653(get_value(st.$State.CURRENT_MODE).0.s3d);
    // getName@17154
    this.obj.name = this.getName();
    // syncPosition@5388
    this.syncPosition();
    // alloc_array@333
    // <none>@334
    this.fndObjs = <none>(alloc_array([missing expr], 0));
    // syncFoundations@17172
    this.syncFoundations();
  }

  function postInit(): Bool {
    // postInit@5372
    if (!this.postInit()) {
      return false;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // initSpaceBaseNetworks@17149
      this.initSpaceBaseNetworks();
    }
    return true;
  }

  function patch(_: Function) {
    // math_isnan@622
    if (math_isnan(this.anchorRotation)) {
      // get_mainBuilding@17123
      // set_anchorRotation@17237
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      if (this.abandonedTime == 0) {
        // get_owner@17122
        if (this.get_owner() == null) {
          // get_value@15807
          switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
            case 0:
            case 1:
          }
          // set_abandonedTime@17213
        }
      }
      if (this.spaceRoutes == null) {
        // set_spaceRoutes@17225
      }
      if (this.sharedData == null) {
        // set_sharedData@17231
      }
    }
  }

  function removeObject() {
    // clearFoundations@17118
    this.clearFoundations();
    // removeObject@5390
    this.removeObject();
    this.batcher = null;
    this.spaceBaseNetworks = null;
  }

  function isHudEnabled(): Bool {
    return false;
    // get_owner@17122
    if (this.get_owner() != null) {
      // get_owner@17122
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (this.get_owner() != get_value(st.$State.CURRENT_MODE).0.me.selfCorpo) {
        // get_owner@17122
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        if (this.get_owner() == get_value(st.$State.CURRENT_MODE).0.me.nameRef.corpo) {
        }
      }
    }
    if (false) {
      return true;
    }
    return false;
  }

  function makeHud(): h2d.Object {
    var soh = new ui.comp.hud.SpaceObjectHud@12247(null, [missing expr], [missing expr], null, null);
    if ([missing expr] != null) {
      if ([missing expr].constructorIndex == 1) {
      } else {
        throw [missing expr]
      }
    }
    if (null) {
    }
    return soh;
  }

  function networkAllow(propId: Int, client: Int, _: other): Bool {
    if (op == 1) {
      // hasAccess@17156
      return this.hasAccess(client);
    }
    // networkAllow@5488
    return this.networkAllow(op, propId, client);
  }

  function hasServerRegularUpdate(): Bool {
    return true;
  }

  function serverRegularUpdate(_: Float) {
    // serverRegularUpdate@5089
    this.serverRegularUpdate(dt);
    // update@17369
    this.spaceBaseNetworks.update(dt);
  }

  function update(_: Float) {
    // update@5406
    this.update(dt);
    // syncFoundations@17172
    this.syncFoundations();
  }

  function clientRegularUpdate(_: Float) {
    // get_owner@17122
    if (this.get_owner() != null) {
      // get_owner@17122
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // isMember@6725
    }
    if (false) {
      if (this.spaceBaseNetworks == null) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
        }
        if (get_value(st.$State.CURRENT_MODE).0.me.persona.planet == this.planet) {
        }
      }
      if (false) {
        // initSpaceBaseNetworks@17149
        this.initSpaceBaseNetworks();
      } else {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
        }
        if (get_value(st.$State.CURRENT_MODE).0.me.persona.planet != this.planet) {
          if (this.spaceBaseNetworks != null) {
            // clear@17372
            this.spaceBaseNetworks.clear();
            this.spaceBaseNetworks = null;
          }
        }
      }
    }
    if (this.spaceBaseNetworks != null) {
      // update@17369
      this.spaceBaseNetworks.update(dt);
    }
  }

  function onRemove() {
    // onRemove@5431
    this.onRemove();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // remove@74
      if (this.planet.spaceBases.array.remove(this)) {
        if (this.planet.spaceBases.obj != null) {
        }
      }
      // broadcastSync@5035
      this.planet.broadcastSync();
    }
  }

  function getFoundationObj(lon: Int, _: Int): ent.b.Foundation {
    while (this.fndObjs.length > 0) {
      if (this.fndObjs.length <= 0) {
        var f = null;
      }
      f = this.fndObjs.array[0];
      0++;
      if (f.lat == lat) {
        if (f.lon == lon) {
          return f;
        }
      }
    }
    return null;
  }

  function init() {
    // init@5366
    this.init();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // cleanup@17148
      this.cleanup();
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      this.__host = null;
      // cleanup@17148
      this.cleanup();
      this.__host = this.__host;
    }
  }

  function cleanup() {
    while (true) {
      // remove@74
      if (this.buildings.array.remove(null)) {
        if (this.buildings.obj != null) {
        }
      }
      if (!this.buildings.array.remove(null)) {
        break;
      }
    }
    while (true) {
      // remove@74
      if (this.connectors.array.remove(null)) {
        if (this.connectors.obj != null) {
        }
      }
      if (!this.connectors.array.remove(null)) {
        break;
      }
    }
  }

  function initSpaceBaseNetworks() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      this.planet.<field70>(0);
    }
    this.spaceBaseNetworks = new st.base.SpaceBaseNetworks@3511(this);
    // bake@17371
    this.spaceBaseNetworks.bake();
  }

  function abandon__impl() {
    // getPlayer@5073
    var player = this.getPlayer();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // getService@12765
    // checkAbandonBase@16918
    var error = get_value(st.$State.CURRENT_MODE).0.state.getService(st.service.$Deploy).checkAbandonBase(this, player);
    if (error != null) {
      // notifyError@6920
      player.notifyError(error);
      return;
    }
    // doAbandon@17151
    this.doAbandon();
  }

  function doAbandon() {
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    // set_abandonedTime@17213
    // copy@22559
    if (copy(this.buildings) == null) {
    }
    while (copy(this.buildings).array.length > 0) {
      reg16++;
      if (copy(this.buildings).array.length <= 0) {
        var b = null;
      }
      b = copy(this.buildings).array.array[0];
      b.<field126>();
    }
    // remove@5078
    this.droneSystem.remove();
    // set_droneSystem@17207
    // clear@17372
    this.spaceBaseNetworks.clear();
    // resize@83
    this.fluidTanksModifiedCallbacks.resize(0);
    // get_owner@17122
    if (reg1.get_owner() != null) {
      // get_owner@17122
      // indexOf@75
    }
    if (0 <= reg1.get_owner().ownedBases.array.indexOf(reg1, null)) {
      // get_owner@17122
      // closure : <none>@25980
      // closure : <none>@25981
      // transaction@5082
      reg1.get_owner().transaction(this.<none>, this.<none>);
    } else {
      // set_parentState@5027
    }
    // onBaseAbandoned@17243
    reg1.onBaseAbandoned();
    // broadcastSync@5035
    reg1.broadcastSync();
  }

  function onBaseAbandoned__impl() {
    // executeLocalRPC@5364
    if (!this.executeLocalRPC(4)) {
      return;
    }
    // isInWorld@5363
    if (this.isInWorld()) {
      while (this.fndObjs.length > 0) {
        if (this.fndObjs.length <= 0) {
          var f = null;
        }
        f = this.fndObjs.array[0];
        0++;
        // disableBatch@5739
        f.disableBatch(true);
        // loadCache@11798
        // fromPrefabRes@21634
        new dynobj@10325()["loop"] = true;
        // playFx@5432
      }
      // initHud@5400
      this.initHud(null);
    }
    if (this.spaceBaseNetworks != null) {
      // clear@17372
      this.spaceBaseNetworks.clear();
    }
  }

  function rename__impl(_: <none>): Bool {
    // isValidName@20258
    if (!isValidName(name, null)) {
      return false;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // checkPurity@12689
    var res = get_value(st.$State.CURRENT_MODE).0.checkPurity(name);
    if (!res.isPure) {
      return false;
    }
    // set_customName@17210
    return true;
  }

  function getName(): <none> {
    return $Texts.building_abandoned_base;
    if (this.customName != null) {
      // htmlEscape@16268
      return htmlEscape(this.customName, null);
    }
    return $Texts.huds_space_base_default_name;
  }

  function getEffectiveRadius(): Float {
    // get_mainBuilding@17123
    if (this.get_mainBuilding() == null) {
      return 0;
    }
    // get_mainBuilding@17123
    // getAttribute@5722
    return this.get_mainBuilding().getAttribute("ControlBaseRadius");
  }

  function hasAccess(_: st.Player): Bool {
    // get_owner@17122
    if (this.get_owner() != null) {
      // get_owner@17122
      // isMember@6725
    }
    if (this.get_owner().isMember(p)) {
    }
    return false;
  }

  function isInEffectiveRadius(_: h3d.VectorImpl): Bool {
    // getEffectiveRadius@17155
    // math_pow@620
    return false;
  }

  function getEnergyConsumption(_: ent.b.BaseBuilding): Float {
    // getEnergyConsumption@17379
    return this.spaceBaseNetworks.getEnergyConsumption(b);
  }

  function getEnergyProduction(_: ent.b.BaseBuilding): Float {
    // getEnergyProduction@17380
    return this.spaceBaseNetworks.getEnergyProduction(b);
  }

  function rebakeNetworks__impl() {
    // executeLocalRPC@5364
    if (!this.executeLocalRPC(6)) {
      return;
    }
    if (this.spaceBaseNetworks != null) {
      // bake@17371
      this.spaceBaseNetworks.bake();
    }
  }

  function addConnector(_: ent.b.Connector) {
    // contains@73
    if (!this.connectors.array.contains(c)) {
      // push@64
      if (this.connectors.obj != null) {
      }
    }
    // rebakeNetworks@17245
    this.rebakeNetworks();
  }

  function addBuilding(_: ent.b.BaseBuilding) {
    // contains@73
    if (!this.buildings.array.contains(b)) {
      // push@64
      if (this.buildings.obj != null) {
      }
    }
    // rebakeNetworks@17245
    this.rebakeNetworks();
    // broadcastSync@5035
    this.broadcastSync();
    // checkBuildPoints@17168
    this.checkBuildPoints();
  }

  function removeBuilding(_: ent.b.BaseBuilding) {
    // remove@74
    if (this.buildings.array.remove(b)) {
      if (this.buildings.obj != null) {
      }
    }
    if (0 <= this.buildings.array.length) {
      // rebakeNetworks@17245
      this.rebakeNetworks();
    }
    // broadcastSync@5035
    this.broadcastSync();
    // checkBuildPoints@17168
    this.checkBuildPoints();
  }

  function getBuildings(f: hl.Class, _: Function): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var res = <none>(alloc_array([missing expr], 0));
    if (this.buildings == null) {
    }
    while (this.buildings.array.length > 0) {
      reg11++;
      if (this.buildings.array.length <= 0) {
        var b = null;
      }
      b = this.buildings.array.array[0];
      // check@14
      if (cl.check(b)) {
        var binst = b;
      }
      binst = null;
      if (binst != null) {
        if (f != null) {
        }
        if (f(binst)) {
          // push@64
        }
      }
    }
    return res;
  }

  function onBuildingEnableChanged(_: ent.b.BaseBuilding) {
    // rebakeNetworks@17245
    this.rebakeNetworks();
  }

  function removeConnector(_: ent.b.Connector) {
    // remove@74
    if (this.connectors.array.remove(c)) {
      if (this.connectors.obj != null) {
      }
    }
    // rebakeNetworks@17245
    this.rebakeNetworks();
  }

  function onTransfer(to: st.Corpo, _: st.Corpo) {
    // checkBuildPoints@17168
    this.checkBuildPoints();
  }

  function checkBuildPoints() {
    // getAttribute@17130
    // getMaxBuildPoints@17169
    if (this.getAttribute("BuildPointsCost") > this.getMaxBuildPoints(null)) {
    }
    // set_overBuildLimit@17234
    if (this.overBuildLimit) {
      if (this.buildings == null) {
      }
      while (this.buildings.array.length > 0) {
        reg6++;
        if (this.buildings.array.length <= 0) {
          var b = null;
        }
        b = this.buildings.array.array[0];
        // setEnabled@5730
        b.setEnabled(false);
      }
    }
  }

  function getMaxBuildPoints(_: st.Corpo): Int {
    if (corpo == null) {
      // get_owner@17122
      corpo = this.get_owner();
    }
    // getAttribute@17130
    var points = this.getAttribute("MaxBuildPoints");
    if (corpo != null) {
      // getAttribute@6720
      points = points + corpo.getAttribute("CorpoBaseFootprint");
    }
    return points;
  }

  function isOverBuildLimit(_: st.Corpo): Bool {
    if (corpo == null) {
      return this.overBuildLimit;
    }
    // getAttribute@17130
    // getMaxBuildPoints@17169
    if (this.getAttribute("BuildPointsCost") > this.getMaxBuildPoints(corpo)) {
    }
    return false;
  }

  function getBatcher(): h3d.scene.Batcher {
    if (this.batcher == null) {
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
      this.batcher = new h3d.scene.Batcher@1190(this.obj, get_value(st.$State.CURRENT_MODE).0.s3d.renderer, get_value(st.$State.CURRENT_MODE).0.baseLibrary, null);
    }
    return this.batcher;
  }

  function syncFoundations() {
    if (this.obj != null) {
      // get_mainBuilding@17123
      if (reg1.get_mainBuilding() != null) {
      }
      if (null == null) {
      }
    }
    if (true) {
      // clearFoundations@17118
      reg1.clearFoundations();
      return;
    }
    if (!this.fndsChanged) {
      if (this.prevBaseBatching == $Main.PREFS.baseBatching) {
        return;
      }
    }
    this.prevBaseBatching = $Main.PREFS.baseBatching;
    this.fndsChanged = false;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    get_value(st.$State.CURRENT_MODE).0.physics.dirty = true;
    // clearFoundations@17118
    reg1.clearFoundations();
    var fndMap = new haxe.ds.StringMap@137();
    if (this.buildings == null) {
    }
    while (this.buildings.array.length > 0) {
      reg14++;
      if (this.buildings.array.length <= 0) {
        var b = null;
      }
      b = this.buildings.array.array[0];
      if (b.fnds != null) {
        while (b.fnds.length > 0) {
          if (b.fnds.length <= 0) {
            var f = null;
          }
          f = b.fnds.array[0];
          0++;
          // itos@24
          // __alloc__@16
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          var key = f.lat + "#" + f.lon;
          // get@532
          var e = fndMap.get(key);
          if (e != null) {
            // thrown@23
            throw thrown("Foundations height mismatch")
            continue;
          }
          var fnd = new ent.b.Foundation@3536(reg1, this.planet, f.lat, f.lon, f.dheight);
        }
      }
    }
    if (this.fndObjs.length > 0) {
      // closure capture
      <construct0>().0 = this.fndObjs;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@25982
      var tryAllocateFloor = (fnd: other, floor: ent.b.Foundation, _: hrt.prefab.Object3D) -> {
        var inf = reg2.props;
        while (inf.props.size.width > 0) {
          var i = 0;
          i++;
          while (inf.props.size.height > 0) {
            var j = 0;
            j++;
            // getFoundationObj@17146
            var obj = fnd.1.getFoundationObj(floor.lat + i, floor.lon + j);
            if (obj != null) {
            }
            if (!true) {
              // indexOf@75
            }
            if (fnd.0.indexOf(obj, null) != -1) {
              return false;
            }
          }
        }
        while (inf.props.size.width > 0) {
          i = 0;
          i++;
          while (inf.props.size.height > 0) {
            j = 0;
            j++;
            // getFoundationObj@17146
            obj = fnd.1.getFoundationObj(floor.lat + i, floor.lon + j);
            // push@64
            // locatePrefab@5436
            var f = floor.locatePrefab(reg2);
            f.flags = f.flags && 2 ^ -1;
            f.flags = f.flags || 512;
          }
        }
        // locatePrefab@5436
        f = floor.locatePrefab(reg2);
        f.flags = f.flags || 2;
        f.flags = f.flags && 512 ^ -1;
        return true;
      };
      if (this.fndObjs.length <= 0) {
      }
      if (this.fndObjs.array[0].setup == null) {
      }
      // closure : <none>@25983
      if ((a: hrt.prefab.Object3D, b: hrt.prefab.Object3D) -> {
        var infa = a.props;
        var infb = b.props;
        return infb.props.size.width * infb.props.size.height - infa.props.size.width * infa.props.size.height;
      } == null) {
      } else {
        // closure : <none>@25984
      }
      while (this.fndObjs.length > 0) {
        if (this.fndObjs.length <= 0) {
          f = null;
        }
        f = this.fndObjs.array[0];
        0++;
        fnd = new ent.b.Foundation@3536(null);
        // disableBatch@5739
        fnd.disableBatch(true);
        // loadCache@11798
        // fromPrefabRes@21634
        new dynobj@10325()["loop"] = true;
        // playFx@5432
        // load@5997
        fnd.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Building/Abandoned.fx", hrt.prefab.$Resource)), new dynobj@10325(), null).load();
        while (this.fndObjs.length > 0) {
          if (this.fndObjs.length <= 0) {
            var fl = null;
          }
          fl = this.fndObjs.array[0];
          0++;
          // locatePrefab@5436
          var obj = fnd.locatePrefab(fl);
          obj.flags = obj.flags && 2 ^ -1;
          obj.flags = obj.flags || 512;
        }
      }
      while (this.fndObjs.length > 0) {
        if (this.fndObjs.length <= 0) {
          var p = null;
        }
        p = this.fndObjs.array[0];
        0++;
        while (this.fndObjs.length > 0) {
          if (this.fndObjs.length <= 0) {
            f = null;
          }
          f = this.fndObjs.array[0];
          0++;
        }
      }
    }
  }

  function clientGetExploitedDeposits(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    // getActiveExtractors@17175
    while (this.getActiveExtractors().length > 0) {
      if (this.getActiveExtractors().length <= 0) {
        var e = null;
      }
      e = this.getActiveExtractors().array[0];
      0++;
      // get@1271
      if (get(e.resourceKind) != null) {
      }
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function clientGetExploitedResources(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    // getActiveExtractors@17175
    while (this.getActiveExtractors().length > 0) {
      if (this.getActiveExtractors().length <= 0) {
        var e = null;
      }
      e = this.getActiveExtractors().array[0];
      0++;
      // get_item@23123
      if (e.get_item() != null) {
        // get_item@23123
        // push@64
      }
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function getActiveExtractors(): hl.types.ArrayObj {
    // closure : <none>@25985
    if ((e: ent.b.Extractor) -> {
      if (e.resourceId != -1) {
      }
      return false;
    } == null) {
    } else {
      // closure : <none>@25986
    }
    // getBuildings@17164
    return this.getBuildings(ent.b.$Extractor, (e: ent.b.Extractor) -> {
      if (e.resourceId != -1) {
      }
      return false;
    }.<none>);
  }

  function getExploitedDepositResourceIds(): hl.types.ArrayBytes_Int {
    // alloc_bytes@14396
    // allocI32@53
    // getActiveExtractors@17175
    while (this.getActiveExtractors().length > 0) {
      if (this.getActiveExtractors().length <= 0) {
        var e = null;
      }
      e = this.getActiveExtractors().array[0];
      0++;
      // push@302
    }
    return allocI32(alloc_bytes(0), 0);
  }

  function getLandedShips(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var ships = <none>(alloc_array([missing expr], 0));
    if (this.buildings == null) {
    }
    while (this.buildings.array.length > 0) {
      reg9++;
      if (this.buildings.array.length <= 0) {
        var building = null;
      }
      building = this.buildings.array.array[0];
      // check@14
      if (ent.b.$LandingPad.check(building)) {
        var pad = building;
      }
      pad = null;
      if (pad == null) {
        continue;
      }
      if (pad.landedShip != null) {
        // push@64
      }
    }
    return ships;
  }

  function registerFluidTankModifiedCallback(_: Function) {
    // push@64
  }

  function unregisterFluidTankModifiedCallback(_: Function) {
    // remove@74
  }

  function triggerFluidTanksModified() {
    while (this.fluidTanksModifiedCallbacks.length > 0) {
      if (this.fluidTanksModifiedCallbacks.length <= 0) {
        var cb = null;
      }
      cb = this.fluidTanksModifiedCallbacks.array[0];
      0++;
      cb();
    }
  }

  function consumeFluid(quantity: <none>, _: Int): Bool {
    if (fluid == "FToiL") {
      // doConsumeFTOil@17187
      return this.doConsumeFTOil(quantity);
    }
    // doConsumeFluid@17186
    return this.doConsumeFluid(fluid, quantity);
  }

  function storeFluid(quantity: <none>, _: Int) {
    if (fluid == "FToiL") {
      // doStoreFTOil@17189
      this.doStoreFTOil(quantity);
    } else {
      // doStoreFluid@17188
      this.doStoreFluid(fluid, quantity);
    }
  }

  function getAvailableFluidQuantity(_: <none>): Int {
    var tot = 0;
    if (fluidKind == "FToiL") {
      if (null == null) {
      } else {
        // closure : <none>@23220
      }
      // getBuildings@17164
      var cisterns = this.getBuildings(ent.b.$FTOilCistern, null.<none>);
      while (cisterns.length > 0) {
        if (cisterns.length <= 0) {
          var c = null;
        }
        c = cisterns.array[0];
        0++;
        tot = tot + c.tank.quantity;
      }
    } else {
      // closure : <none>@25987
      if (fluidKind.<none> == null) {
      } else {
        // closure : <none>@20152
      }
      // getBuildings@17164
      cisterns = this.getBuildings(ent.b.$Cistern, fluidKind.<none>.<none>);
      while (cisterns.length > 0) {
        if (cisterns.length <= 0) {
          c = null;
        }
        c = cisterns.array[0];
        0++;
        tot = tot + c.tank.quantity;
      }
    }
    return tot;
  }

  function getRemainingFluidCapacity(_: <none>): Int {
    var tot = 0;
    if (fluidKind == "FToiL") {
      if (null == null) {
      } else {
        // closure : <none>@23220
      }
      // getBuildings@17164
      var cisterns = this.getBuildings(ent.b.$FTOilCistern, null.<none>);
      while (cisterns.length > 0) {
        if (cisterns.length <= 0) {
          var c = null;
        }
        c = cisterns.array[0];
        0++;
        tot = tot + c.tank.capacity - c.tank.quantity;
      }
    } else {
      // closure : <none>@25988
      if (fluidKind.<none> == null) {
      } else {
        // closure : <none>@20152
      }
      // getBuildings@17164
      cisterns = this.getBuildings(ent.b.$Cistern, fluidKind.<none>.<none>);
      while (cisterns.length > 0) {
        if (cisterns.length <= 0) {
          c = null;
        }
        c = cisterns.array[0];
        0++;
        tot = tot + c.tank.capacity - c.tank.quantity;
      }
    }
    return tot;
  }

  function getTotalFluidCapacity(_: <none>): Int {
    var tot = 0;
    if (fluidKind == "FToiL") {
      if (null == null) {
      } else {
        // closure : <none>@23220
      }
      // getBuildings@17164
      var cisterns = this.getBuildings(ent.b.$FTOilCistern, null.<none>);
      while (cisterns.length > 0) {
        if (cisterns.length <= 0) {
          var c = null;
        }
        c = cisterns.array[0];
        0++;
        tot = tot + c.tank.capacity;
      }
    } else {
      // closure : <none>@25989
      if (fluidKind.<none> == null) {
      } else {
        // closure : <none>@20152
      }
      // getBuildings@17164
      cisterns = this.getBuildings(ent.b.$Cistern, fluidKind.<none>.<none>);
      while (cisterns.length > 0) {
        if (cisterns.length <= 0) {
          c = null;
        }
        c = cisterns.array[0];
        0++;
        tot = tot + c.tank.capacity;
      }
    }
    return tot;
  }

  function doConsumeFluid(quantity: <none>, _: Int): Bool {
    if (quantity <= 0) {
      // thrown@23
      throw thrown("assert")
    }
    if (quantity == 0) {
      return true;
    }
    // closure : <none>@25990
    if (fluid.<none> == null) {
    } else {
      // closure : <none>@20152
    }
    // getBuildings@17164
    var cisterns = this.getBuildings(ent.b.$Cistern, fluid.<none>.<none>);
    // closure : <none>@25991
    while (true) {
      while (cisterns.length - 1 > 0) {
        reg15++;
        if (cisterns.length <= 0) {
        }
        if (cisterns.length <= 0 + 1) {
        }
        if (cisterns.length <= 0) {
        }
        if (cisterns.length <= 0 + 1) {
        }
        if (cisterns.length <= 0) {
          // __expand@84
          cisterns.__expand(0);
        }
        cisterns.array[0] = cisterns.array[0 + 1];
        if (cisterns.length <= 0 + 1) {
          // __expand@84
          cisterns.__expand(0 + 1);
        }
        cisterns.array[0 + 1] = cisterns.array[0];
      }
    }
    while (cisterns.length > 0) {
      if (cisterns.length <= 0) {
        var c = null;
      }
      c = cisterns.array[0];
      0++;
      var curQ = c.tank.quantity;
      if (quantity > curQ) {
        // consume@20103
        c.tank.consume(curQ);
        quantity = quantity - curQ;
      }
      // consume@20103
      c.tank.consume(quantity);
      quantity = 0;
      break;
    }
    // triggerFluidTanksModified@17180
    this.triggerFluidTanksModified();
    if (quantity == 0) {
    }
    return false;
  }

  function doConsumeFTOil(_: Int): Bool {
    if (quantity <= 0) {
      // thrown@23
      throw thrown("assert")
    }
    if (quantity == 0) {
      return true;
    }
    if (null == null) {
    } else {
      // closure : <none>@23220
    }
    // getBuildings@17164
    var cisterns = this.getBuildings(ent.b.$FTOilCistern, null.<none>);
    // closure : <none>@25992
    while (true) {
      while (cisterns.length - 1 > 0) {
        reg14++;
        if (cisterns.length <= 0) {
        }
        if (cisterns.length <= 0 + 1) {
        }
        if (cisterns.length <= 0) {
        }
        if (cisterns.length <= 0 + 1) {
        }
        if (cisterns.length <= 0) {
          // __expand@84
          cisterns.__expand(0);
        }
        cisterns.array[0] = cisterns.array[0 + 1];
        if (cisterns.length <= 0 + 1) {
          // __expand@84
          cisterns.__expand(0 + 1);
        }
        cisterns.array[0 + 1] = cisterns.array[0];
      }
    }
    while (cisterns.length > 0) {
      if (cisterns.length <= 0) {
        var c = null;
      }
      c = cisterns.array[0];
      0++;
      var curQ = c.tank.quantity;
      if (quantity > curQ) {
        // consume@20103
        c.tank.consume(curQ);
        quantity = quantity - curQ;
      }
      // consume@20103
      c.tank.consume(quantity);
      quantity = 0;
      return true;
    }
    return false;
  }

  function doStoreFluid(quantity: <none>, _: Int) {
    // closure : <none>@25993
    if (fluid.<none> == null) {
    } else {
      // closure : <none>@20152
    }
    // getBuildings@17164
    var cisterns = this.getBuildings(ent.b.$Cistern, fluid.<none>.<none>);
    // closure : <none>@25994
    while (true) {
      while (cisterns.length - 1 > 0) {
        reg13++;
        if (cisterns.length <= 0) {
        }
        if (cisterns.length <= 0 + 1) {
        }
        if (cisterns.length <= 0) {
        }
        if (cisterns.length <= 0 + 1) {
        }
        if (cisterns.length <= 0) {
          // __expand@84
          cisterns.__expand(0);
        }
        cisterns.array[0] = cisterns.array[0 + 1];
        if (cisterns.length <= 0 + 1) {
          // __expand@84
          cisterns.__expand(0 + 1);
        }
        cisterns.array[0 + 1] = cisterns.array[0];
      }
    }
    while (cisterns.length > 0) {
      if (cisterns.length <= 0) {
        var c = null;
      }
      c = cisterns.array[0];
      0++;
      var curQ = c.tank.capacity - c.tank.quantity;
      if (quantity > curQ) {
        // store@20102
        c.tank.store(fluid, curQ);
        quantity = quantity - curQ;
      }
      // store@20102
      c.tank.store(fluid, quantity);
      quantity = 0;
      break;
    }
    // triggerFluidTanksModified@17180
    this.triggerFluidTanksModified();
  }

  function doStoreFTOil(_: Int) {
    if (null == null) {
    } else {
      // closure : <none>@23220
    }
    // getBuildings@17164
    var cisterns = this.getBuildings(ent.b.$FTOilCistern, null.<none>);
    // closure : <none>@25995
    while (true) {
      while (cisterns.length - 1 > 0) {
        reg12++;
        if (cisterns.length <= 0) {
        }
        if (cisterns.length <= 0 + 1) {
        }
        if (cisterns.length <= 0) {
        }
        if (cisterns.length <= 0 + 1) {
        }
        if (cisterns.length <= 0) {
          // __expand@84
          cisterns.__expand(0);
        }
        cisterns.array[0] = cisterns.array[0 + 1];
        if (cisterns.length <= 0 + 1) {
          // __expand@84
          cisterns.__expand(0 + 1);
        }
        cisterns.array[0 + 1] = cisterns.array[0];
      }
    }
    while (cisterns.length > 0) {
      if (cisterns.length <= 0) {
        var c = null;
      }
      c = cisterns.array[0];
      0++;
      var curQ = c.tank.capacity - c.tank.quantity;
      if (quantity > curQ) {
        // store@20102
        c.tank.store("FToiL", curQ);
        quantity = quantity - curQ;
      }
      // store@20102
      c.tank.store("FToiL", quantity);
      quantity = 0;
      break;
    }
  }

  function getAnchorRotation(): h3d.Quat {
    if (this.planet == null) {
      var qr = new h3d.Quat@656(null, null, null, null);
      qr = new h3d.Quat@656(0, 0, this.anchorRotation);
      return qr;
    }
    // getOrbitalRotation@20782
    return getOrbitalRotation(new h3d.VectorImpl@664(this.x, this.y, this.z), this.planet, this.anchorRotation);
  }

  function get2dCoordinates(_: h3d.VectorImpl): h2d.col.PointImpl {
    if (this.planet == null) {
      return new h2d.col.PointImpl@447(p.y - this.y, -p.x - this.x);
    }
    var pp.x = this.planet.x;
    var pp.y = this.planet.y;
    var pp.z = this.planet.z;
    // getAnchorRotation@17190
    var rot = this.getAnchorRotation();
    // initDirection@4347
    rot.initDirection(new h3d.VectorImpl@664(2 * rot.x * rot.z + rot.y * rot.w, 2 * rot.y * rot.z - rot.x * rot.w, 1 - 2 * rot.x * rot.x + rot.y * rot.y), new h3d.VectorImpl@664(1 - 2 * rot.y * rot.y + rot.z * rot.z, 2 * rot.x * rot.y + rot.z * rot.w, 2 * rot.x * rot.z - rot.y * rot.w));
    rot.x = -rot.x;
    rot.y = -rot.y;
    rot.z = -rot.z;
    // rawDistance@5420
    var r = this.rawDistance(this.planet);
    // math_atan2@16707
    var a = math_atan2(1, r);
    p = new h3d.VectorImpl@664(p.x - pp.x, p.y - pp.y, p.z - pp.z);
    // toMatrix@4363
    p.x = p.x * rot.toMatrix(null)._11 + p.y * rot.toMatrix(null)._21 + p.z * rot.toMatrix(null)._31 + rot.toMatrix(null)._41;
    p.y = p.x * rot.toMatrix(null)._12 + p.y * rot.toMatrix(null)._22 + p.z * rot.toMatrix(null)._32 + rot.toMatrix(null)._42;
    p.z = p.x * rot.toMatrix(null)._13 + p.y * rot.toMatrix(null)._23 + p.z * rot.toMatrix(null)._33 + rot.toMatrix(null)._43;
    if (p.x * p.x + p.y * p.y + p.z * p.z == 0) {
      return new h2d.col.PointImpl@447(0, 0);
    }
    // math_sqrt@15808
    var sph.x = math_sqrt(p.x * p.x + p.y * p.y + p.z * p.z);
    // math_acos@16705
    var sph.y = math_acos(p.z / sph.x);
    // math_atan2@16707
    var sph.z = math_atan2(p.y, p.x);
    return new h2d.col.PointImpl@447(-sph.y - 1.5707963267948966 / a, -sph.z / a);
  }

  function displayRadiusFx(_: <none>): hl.types.ArrayObj {
    // get_mainBuilding@17123
    var b = this.get_mainBuilding();
    if (b == null) {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    }
    var inf = b.inf;
    if (inf.props.building != null) {
    }
    if (null == null) {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    }
    // alloc_array@333
    // <none>@334
    var displayedFxs = <none>(alloc_array([missing expr], 0));
    while (inf.props.building.radiusFx.length > 0) {
      reg15++;
      if (inf.props.building.radiusFx.length <= 0) {
        var radiusFx = null;
      }
      radiusFx = inf.props.building.radiusFx.array[0];
      if (radiusFx.radiusAttribute == id) {
        // getAttribute@17130
        var radius = this.getAttribute(id);
        // load@14468
        // toPrefab@11790
        var fxPrefab = load(radiusFx.path).toPrefab();
        // fromPrefabRes@21634
        new dynobj@10325()["loop"] = true;
        // playFx@5432
        var fx = this.playFx(fromPrefabRes(fxPrefab), new dynobj@10325(), null);
        if (fx.scale != radius * 2 * 1 + radiusFx.borderRatio) {
          fx.changed = true;
        }
        fx.scale = radius * 2 * 1 + radiusFx.borderRatio;
        var rot = b.();
        // setDirection@6018
        fx.setDirection(new h3d.VectorImpl@664(1 - 2 * rot.y * rot.y + rot.z * rot.z, 2 * rot.x * rot.y + rot.z * rot.w, 2 * rot.x * rot.z - rot.y * rot.w), new h3d.VectorImpl@664(2 * rot.x * rot.z + rot.y * rot.w, 2 * rot.y * rot.z - rot.x * rot.w, 1 - 2 * rot.x * rot.x + rot.y * rot.y));
        // push@64
      }
    }
    return displayedFxs;
  }

  function fillExploitableDeposits() {
    // getAttribute@17130
    // getDepositsInRange@8090
    if (this.planet.res.getDepositsInRange(new h3d.VectorImpl@664(this.x, this.y, this.z), this.getAttribute("ControlBaseRadius")) == null) {
    } else {
      if (this.planet.res.getDepositsInRange(new h3d.VectorImpl@664(this.x, this.y, this.z), this.getAttribute("ControlBaseRadius")) == null) {
      } else {
        if (this.planet.res.getDepositsInRange(new h3d.VectorImpl@664(this.x, this.y, this.z), this.getAttribute("ControlBaseRadius")). == null) {
        }
      }
    }
    // set_exploitableDeposits@17228
  }

  function getCLID(): Int {
    return ent.$SpaceBase.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5505
    this.serialize(__ctx);
    // doSerialize@17579
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5506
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
    schema.isFinal = isClassFinal(ent.$SpaceBase.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5507
    this.markReferences(mark, from);
    if (this.buildings != null) {
      if (this.buildings == null) {
      }
      while (this.buildings.array.length > 0) {
        reg5++;
        if (this.buildings.array.length <= 0) {
          var __val = null;
        }
        __val = this.buildings.array.array[0];
        if (__val != null) {
          __val.__bits1(mark, from);
        }
      }
    }
    if (this.connectors != null) {
      if (this.connectors == null) {
      }
      while (this.connectors.array.length > 0) {
        reg5++;
        if (this.connectors.array.length <= 0) {
          __val = null;
        }
        __val = this.connectors.array.array[0];
        if (__val != null) {
          __val.__bits1(mark, from);
        }
      }
    }
    if (this.droneSystem != null) {
      // markReferences@17514
      this.droneSystem.markReferences(mark, from);
    }
    if (this.spaceRoutes != null) {
      // markReferences@17454
      this.spaceRoutes.markReferences(mark, from);
    }
    if (this.sharedData != null) {
      // markReferences@17399
      this.sharedData.markReferences(mark, from);
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5508
    this.clearReferences(mark);
    var __arr = this.buildings;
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
          if (__val.__mark && -2147483648 != 0) {
            if (__arr.array.length <= i) {
              // __expand@84
              __arr.array.__expand(i);
            }
            __arr.array.array[i] = null;
            if (__arr.obj != null) {
            }
          }
          __val.__bits2(mark);
        }
      }
    }
    __arr = this.connectors;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          __val = null;
        }
        __val = __arr.array.array[0];
        i = 0;
        i++;
        if (__val != null) {
          if (__val.__mark && -2147483648 != 0) {
            if (__arr.array.length <= i) {
              // __expand@84
              __arr.array.__expand(i);
            }
            __arr.array.array[i] = null;
            if (__arr.obj != null) {
            }
          }
          // clearReferences@6627
          __val.clearReferences(mark);
        }
      }
    }
    if (this.droneSystem != null) {
      if (this.droneSystem.__mark && -2147483648 != 0) {
        // set_droneSystem@17207
      } else {
        // clearReferences@17515
        this.droneSystem.clearReferences(mark);
      }
    }
    if (this.spaceRoutes != null) {
      if (this.spaceRoutes.__mark && -2147483648 != 0) {
        // set_spaceRoutes@17225
      } else {
        // clearReferences@17455
        this.spaceRoutes.clearReferences(mark);
      }
    }
    if (this.sharedData != null) {
      if (this.sharedData.__mark && -2147483648 != 0) {
        // set_sharedData@17231
      } else {
        // clearReferences@17400
        this.sharedData.clearReferences(mark);
      }
    }
  }

  function unserializeInit() {
    // unserializeInit@5452
    this.unserializeInit();
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_buildings@17121
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_connectors@17204
    if (new haxe.ds.StringMap@137() == null) {
    } else {
      if (new haxe.ds.StringMap@137() == null) {
      } else {
        if (new haxe.ds.StringMap@137(). == null) {
        }
      }
    }
    // set_exploitableDeposits@17228
    // set_overBuildLimit@17234
    // set_anchorRotation@17237
    this.fndsChanged = false;
    // alloc_array@333
    // <none>@334
    this.fluidTanksModifiedCallbacks = <none>(alloc_array([missing expr], 0));
    this.prevBaseBatching = true;
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5509
    this.unserialize(__ctx);
    // doUnserialize@17580
    doUnserialize(__ctx, this);
  }

  function __net_mark_buildings(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.buildings != v) {
      // networkSetBit@5031
      this.networkSetBit(7);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 7);
      }
    }
    return v;
  }

  function get_networkPropBuildings(): Int {
    return 7;
  }

  function __net_mark_connectors(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.connectors != v) {
      // networkSetBit@5031
      this.networkSetBit(8);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 8);
      }
    }
    return v;
  }

  function set_connectors(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.connectors != v) {
      // networkSetBit@5031
      this.networkSetBit(8);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 8);
      }
    }
    this.connectors = v;
    return v;
  }

  function get_networkPropConnectors(): Int {
    return 8;
  }

  function __net_mark_droneSystem(_: st.base.DroneSystem): st.base.DroneSystem {
    if (this.droneSystem != v) {
      // networkSetBit@5031
      this.networkSetBit(9);
    }
    return v;
  }

  function set_droneSystem(_: st.base.DroneSystem): st.base.DroneSystem {
    if (this.droneSystem != v) {
      // networkSetBit@5031
      this.networkSetBit(9);
    }
    this.droneSystem = v;
    return v;
  }

  function get_networkPropDroneSystem(): Int {
    return 9;
  }

  function __net_mark_customName(_: <none>): <none> {
    if (this.customName != v) {
      // networkSetBit@5031
      this.networkSetBit(10);
    }
    return v;
  }

  function set_customName(_: <none>): <none> {
    if (this.customName != v) {
      // networkSetBit@5031
      this.networkSetBit(10);
    }
    this.customName = v;
    return v;
  }

  function get_networkPropCustomName(): Int {
    return 10;
  }

  function __net_mark_abandonedTime(_: Float): Float {
    if (this.abandonedTime != v) {
      // networkSetBit@5031
      this.networkSetBit(11);
    }
    return v;
  }

  function set_abandonedTime(_: Float): Float {
    if (this.abandonedTime != v) {
      // networkSetBit@5031
      this.networkSetBit(11);
    }
    this.abandonedTime = v;
    return v;
  }

  function get_networkPropAbandonedTime(): Int {
    return 11;
  }

  function __net_mark_claimedTechXP(_: Int): Int {
    if (this.claimedTechXP != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    return v;
  }

  function set_claimedTechXP(_: Int): Int {
    if (this.claimedTechXP != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    this.claimedTechXP = v;
    return v;
  }

  function get_networkPropClaimedTechXP(): Int {
    return 12;
  }

  function __net_mark_totalTechXP(_: Int): Int {
    if (this.totalTechXP != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    return v;
  }

  function set_totalTechXP(_: Int): Int {
    if (this.totalTechXP != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    this.totalTechXP = v;
    return v;
  }

  function get_networkPropTotalTechXP(): Int {
    return 13;
  }

  function __net_mark_cumulatedCraftTime(_: Float): Float {
    if (this.cumulatedCraftTime != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    return v;
  }

  function set_cumulatedCraftTime(_: Float): Float {
    if (this.cumulatedCraftTime != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    this.cumulatedCraftTime = v;
    return v;
  }

  function get_networkPropCumulatedCraftTime(): Int {
    return 14;
  }

  function __net_mark_spaceRoutes(_: st.SpaceRouteHub): st.SpaceRouteHub {
    if (this.spaceRoutes != v) {
      // networkSetBit@5031
      this.networkSetBit(15);
    }
    return v;
  }

  function set_spaceRoutes(_: st.SpaceRouteHub): st.SpaceRouteHub {
    if (this.spaceRoutes != v) {
      // networkSetBit@5031
      this.networkSetBit(15);
    }
    this.spaceRoutes = v;
    return v;
  }

  function get_networkPropSpaceRoutes(): Int {
    return 15;
  }

  function __net_mark_exploitableDeposits(_: hxbit.MapData): hxbit.MapData {
    if (this.exploitableDeposits != v) {
      // networkSetBit@5031
      this.networkSetBit(16);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 16);
      }
    }
    return v;
  }

  function set_exploitableDeposits(_: hxbit.MapData): hxbit.MapData {
    if (this.exploitableDeposits != v) {
      // networkSetBit@5031
      this.networkSetBit(16);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 16);
      }
    }
    this.exploitableDeposits = v;
    return v;
  }

  function get_networkPropExploitableDeposits(): Int {
    return 16;
  }

  function __net_mark_sharedData(_: st.SpaceBaseSharedData): st.SpaceBaseSharedData {
    if (this.sharedData != v) {
      // networkSetBit@5031
      this.networkSetBit(17);
    }
    return v;
  }

  function set_sharedData(_: st.SpaceBaseSharedData): st.SpaceBaseSharedData {
    if (this.sharedData != v) {
      // networkSetBit@5031
      this.networkSetBit(17);
    }
    this.sharedData = v;
    return v;
  }

  function get_networkPropSharedData(): Int {
    return 17;
  }

  function __net_mark_overBuildLimit(_: Bool): Bool {
    if (this.overBuildLimit != v) {
      // networkSetBit@5031
      this.networkSetBit(18);
    }
    return v;
  }

  function set_overBuildLimit(_: Bool): Bool {
    if (this.overBuildLimit != v) {
      // networkSetBit@5031
      this.networkSetBit(18);
    }
    this.overBuildLimit = v;
    return v;
  }

  function get_networkPropOverBuildLimit(): Int {
    return 18;
  }

  function __net_mark_anchorRotation(_: Float): Float {
    if (this.anchorRotation != v) {
      // networkSetBit@5031
      this.networkSetBit(19);
    }
    return v;
  }

  function set_anchorRotation(_: Float): Float {
    if (this.anchorRotation != v) {
      // networkSetBit@5031
      this.networkSetBit(19);
    }
    this.anchorRotation = v;
    return v;
  }

  function get_networkPropAnchorRotation(): Int {
    return 19;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@5515
        this.networkSetBitCond(b);
      case 7:
        // networkSetBit@5031
        this.networkSetBit(7);
      case 8:
        // networkSetBit@5031
        this.networkSetBit(8);
      case 9:
        // networkSetBit@5031
        this.networkSetBit(9);
      case 10:
        // networkSetBit@5031
        this.networkSetBit(10);
      case 11:
        // networkSetBit@5031
        this.networkSetBit(11);
      case 12:
        // networkSetBit@5031
        this.networkSetBit(12);
      case 13:
        // networkSetBit@5031
        this.networkSetBit(13);
      case 14:
        // networkSetBit@5031
        this.networkSetBit(14);
      case 15:
        // networkSetBit@5031
        this.networkSetBit(15);
      case 16:
        // networkSetBit@5031
        this.networkSetBit(16);
      case 17:
        // networkSetBit@5031
        this.networkSetBit(17);
      case 18:
        // networkSetBit@5031
        this.networkSetBit(18);
      case 19:
        // networkSetBit@5031
        this.networkSetBit(19);
    }
  }

  function claimTechXp(_: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@17140
      if (!this.networkAllow(1, 1, this.__host.self.ownerObject)) {
        // networkGetName@17252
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
      // closure : <none>@25996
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
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, onResult.<none>.<none>));
      }
      return;
    }
    // claimTechXp__impl@17132
    var _v = this.claimTechXp__impl();
    if (onResult != null) {
      onResult(_v);
    }
  }

  function adminSetTechXP(claimed: Int, onResult: Int, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@17140
      if (!this.networkAllow(1, 2, this.__host.self.ownerObject)) {
        // networkGetName@17252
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
      // closure : <none>@25997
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
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(current);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(claimed);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, onResult.<none>.<none>));
      }
      return;
    }
    // adminSetTechXP__impl@17133
    var _v = this.adminSetTechXP__impl(current, claimed);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function abandon() {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@17140
      if (!this.networkAllow(1, 3, this.__host.self.ownerObject)) {
        // networkGetName@17252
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, null)) {
          continue;
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, null));
      }
      return;
    }
    // abandon__impl@17150
    this.abandon__impl();
  }

  function onBaseAbandoned() {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 4);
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
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, null)) {
            continue;
          }
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, null));
        }
        return;
      }
    }
    // onBaseAbandoned__impl@17152
    this.onBaseAbandoned__impl();
  }

  function rename(onResult: <none>, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@17140
      if (!this.networkAllow(1, 5, this.__host.self.ownerObject)) {
        // networkGetName@17252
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
      // closure : <none>@25998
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
        // addString@5139
        this.__host.clients.array[0].ctx.addString(name);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 5, onResult.<none>.<none>));
      }
      return;
    }
    // rename__impl@17153
    var _v = this.rename__impl(name);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function rebakeNetworks() {
    if (this.__host != null) {
      if (!this.__host.isAuth) {
        // networkAllow@17140
        if (!this.networkAllow(0, 6, this.__host.self.ownerObject)) {
          // networkGetName@17252
          var fieldName = this.networkGetName(6, true);
          // __add__@21
          // __add__@21
          this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
          return;
        }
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
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, null));
      }
      if (!this.__host.isAuth) {
        return;
      }
    }
    // rebakeNetworks__impl@17160
    this.rebakeNetworks__impl();
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5516
    this.networkFlush(ctx);
    if (b1 && 128 != 0) {
      if (this.buildings == null) {
      }
      if (this.buildings.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.buildings.array.length + 1);
        while (this.buildings.array.length > 0) {
          if (this.buildings.array.length <= 0) {
          }
          0++;
          if (this.buildings.array.array[0] == null) {
          }
          if (this.buildings.array.array[0]. == null) {
            this.buildings.array.array[0]. = this.buildings.array.array[0];
          }
          ctx.input(this.buildings.array.array[0]);
        }
      }
    }
    if (b1 && 256 != 0) {
      if (this.connectors == null) {
      }
      if (this.connectors.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.connectors.array.length + 1);
        while (this.connectors.array.length > 0) {
          if (this.connectors.array.length <= 0) {
          }
          0++;
          if (this.connectors.array.array[0] == null) {
          }
          if (this.connectors.array.array[0]. == null) {
            this.connectors.array.array[0]. = this.connectors.array.array[0];
          }
          ctx.input(this.connectors.array.array[0]);
        }
      }
    }
    if (b1 && 512 != 0) {
      if (this.droneSystem == null) {
      } else {
        if (this.droneSystem. == null) {
          this.droneSystem. = this.droneSystem;
        }
      }
      ctx.input(this.droneSystem);
    }
    if (b1 && 1024 != 0) {
      // addString@5139
      ctx.addString(this.customName);
    }
    if (b1 && 2048 != 0) {
      // addFloat@5124
      ctx.addFloat(this.abandonedTime);
    }
    if (b1 && 4096 != 0) {
      // addInt@5121
      ctx.addInt(this.claimedTechXP);
    }
    if (b1 && 8192 != 0) {
      // addInt@5121
      ctx.addInt(this.totalTechXP);
    }
    if (b1 && 16384 != 0) {
      // addFloat@5124
      ctx.addFloat(this.cumulatedCraftTime);
    }
    if (b1 && 32768 != 0) {
      if (this.spaceRoutes == null) {
      } else {
        if (this.spaceRoutes. == null) {
          this.spaceRoutes. = this.spaceRoutes;
        }
      }
      ctx.input(this.spaceRoutes);
    }
    if (b1 && 65536 != 0) {
      if (this.exploitableDeposits == null) {
      }
      if (this.exploitableDeposits.map == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // alloc_array@333
        // <none>@334
        // keys@536
        while (this.exploitableDeposits.map.keys().hasNext()) {
          // push@64
        }
        // addInt@5121
        ctx.addInt(reg10.length + 1);
        while (<none>(alloc_array([missing expr], 0)).length > 0) {
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          }
          0++;
          // addString@5139
          ctx.addString(<none>(alloc_array([missing expr], 0)).array[0]);
          // get@532
          // addInt@5121
          ctx.addInt(this.exploitableDeposits.map.get(<none>(alloc_array([missing expr], 0)).array[0]));
        }
      }
    }
    if (b1 && 131072 != 0) {
      if (this.sharedData == null) {
      } else {
        if (this.sharedData. == null) {
          this.sharedData. = this.sharedData;
        }
      }
      ctx.input(this.sharedData);
    }
    if (b1 && 262144 != 0) {
      // addBool@5126
      ctx.addBool(this.overBuildLimit);
    }
    if (b1 && 524288 != 0) {
      // addFloat@5124
      ctx.addFloat(this.anchorRotation);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5517
    this.networkSync(ctx);
    if (this.__bits1 && 128 != 0) {
      this.__host.isSyncingProperty = 7;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg11++;
          var e0 = ctx.usedStructs(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_buildings@17121
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 256 != 0) {
      this.__host.isSyncingProperty = 8;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg11++;
          e0 = ctx.usedStructs(ent.b.$Connector, ent.b.$Connector.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_connectors@17204
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 512 != 0) {
      this.__host.isSyncingProperty = 9;
      // set_droneSystem@17207
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 1024 != 0) {
      this.__host.isSyncingProperty = 10;
      // getString@5142
      // set_customName@17210
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 2048 != 0) {
      this.__host.isSyncingProperty = 11;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_abandonedTime@17213
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4096 != 0) {
      this.__host.isSyncingProperty = 12;
      // getInt@5133
      // set_claimedTechXP@17216
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8192 != 0) {
      this.__host.isSyncingProperty = 13;
      // getInt@5133
      // set_totalTechXP@17219
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16384 != 0) {
      this.__host.isSyncingProperty = 14;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_cumulatedCraftTime@17222
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 32768 != 0) {
      this.__host.isSyncingProperty = 15;
      // set_spaceRoutes@17225
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 65536 != 0) {
      this.__host.isSyncingProperty = 16;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        while (ctx.getInt() > 0) {
          ctx.getInt()--;
          // getString@5142
          var k0 = ctx.getString();
          // getInt@5133
          var v0 = ctx.getInt();
          // set@533
          new haxe.ds.StringMap@137().set(k0, v0);
        }
      }
      if (new haxe.ds.StringMap@137() == null) {
      } else {
        if (new haxe.ds.StringMap@137() == null) {
        } else {
          if (new haxe.ds.StringMap@137(). == null) {
          }
        }
      }
      // set_exploitableDeposits@17228
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 131072 != 0) {
      this.__host.isSyncingProperty = 17;
      // set_sharedData@17231
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 262144 != 0) {
      this.__host.isSyncingProperty = 18;
      reg4++;
      ctx.inPos = reg4;
      // get@351
      if (ctx.input.get(ctx.inPos) != 0) {
      }
      // set_overBuildLimit@17234
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 524288 != 0) {
      this.__host.isSyncingProperty = 19;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_anchorRotation@17237
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5518
    var mask = this.getVisibilityMask(groups) || 1048448;
    return mask;
  }

  function networkInitProxys() {
    // networkInitProxys@5014
    this.networkInitProxys();
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_buildings@17121
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_connectors@17204
    if (new haxe.ds.StringMap@137() == null) {
    } else {
      if (new haxe.ds.StringMap@137() == null) {
      } else {
        if (new haxe.ds.StringMap@137(). == null) {
        }
      }
    }
    // set_exploitableDeposits@17228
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
            // networkAllow@17140
          }
        }
        if (!this.networkAllow(1, 1, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // claimTechXp__impl@17132
        var result = this.claimTechXp__impl();
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 2:
        var current = null;
        var claimed = null;
        // getInt@5133
        current = __ctx.getInt();
        // getInt@5133
        claimed = __ctx.getInt();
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
            // networkAllow@17140
          }
        }
        if (!this.networkAllow(1, 2, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminSetTechXP__impl@17133
        result = this.adminSetTechXP__impl(current, claimed);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 3:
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
            // networkAllow@17140
          }
        }
        if (!this.networkAllow(1, 3, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // abandon__impl@17150
        this.abandon__impl();
      case 4:
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            return false;
          }
        }
        // onBaseAbandoned__impl@17152
        this.onBaseAbandoned__impl();
      case 5:
        var name = null;
        // getString@5142
        name = __ctx.getString();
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
            // networkAllow@17140
          }
        }
        if (!this.networkAllow(1, 5, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // rename__impl@17153
        result = this.rename__impl(name);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 6:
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
            // networkAllow@17140
            if (!this.networkAllow(0, 6, this.__host.get_rpcClient().ownerObject)) {
              return false;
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
              // endRPC@5264
              this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, null));
            }
          }
        }
        // rebakeNetworks__impl@17160
        this.rebakeNetworks__impl();
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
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
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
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
    if (7 > id) {
      // networkGetName@5519
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "buildings";
        return "connectors";
        return "droneSystem";
        return "customName";
        return "abandonedTime";
        return "claimedTechXP";
        return "totalTechXP";
        return "cumulatedCraftTime";
        return "spaceRoutes";
        return "exploitableDeposits";
        return "sharedData";
        return "overBuildLimit";
        return "anchorRotation";
        return "claimTechXp";
        return "adminSetTechXP";
        return "abandon";
        return "onBaseAbandoned";
        return "rename";
        return "rebakeNetworks";
    }
  }
}

class ent.$SpaceBase extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(owner: ent.Planet, anchorRotation: st.Corpo, _: Float) {
    this.prevBaseBatching = true;
    // alloc_array@333
    // <none>@334
    this.fluidTanksModifiedCallbacks = <none>(alloc_array([missing expr], 0));
    this.fndsChanged = false;
    this.anchorRotation = $Math.NaN;
    this.overBuildLimit = false;
    var parentState1 = if (owner != null) {
      owner;
    } else {
      planet;
    };
    // set_planet@5511
    // set_anchorRotation@17237
    // __constructor__@5522
    __constructor__(this, parentState1);
    if (parentState1 != null) {
      // alloc_array@333
      // <none>@334
      var existingNames = <none>(alloc_array([missing expr], 0));
      if (parentState1.ownedBases == null) {
      }
      while (parentState1.ownedBases.array.length > 0) {
        reg19++;
        if (parentState1.ownedBases.array.length <= 0) {
          var b = null;
        }
        b = parentState1.ownedBases.array.array[0];
        // get_system@5483
        // get_system@5483
        if (b.get_system() == parentState1.get_system()) {
          // getName@17154
          // push@64
        }
      }
      if (existingNames.length > 0) {
        // __add__@21
        // generateIncrementName@20786
        // set_customName@17210
      }
      // push@64
      if (parentState1.ownedBases.obj != null) {
      }
    }
    if (this.droneSystem == null) {
      // set_droneSystem@17207
    }
    if (this.spaceRoutes == null) {
      // set_spaceRoutes@17225
    }
    // set_sharedData@17231
    // getClass@15771
    if (getClass(this) == ent.$SpaceBase) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function craftTimeToTechXP(): Int {
    // math_pow@620
    // math_floor@619
    return math_floor(math_pow($Const.TechXPCoefficient * craftTime, $Const.TechXPExponent));
  }

  dynamic function techXPToCraftTime(): Float {
    // math_pow@620
    // math_ceil@621
    if (techXP > math_ceil(math_pow(techXP, 1 / $Const.TechXPExponent) / $Const.TechXPCoefficient)) {
      return techXP;
    }
    return math_ceil(math_pow(techXP, 1 / $Const.TechXPExponent) / $Const.TechXPCoefficient);
  }

  dynamic function doSerialize(__this: ent.SpaceBase) {
    if (__this.buildings == null) {
    }
    if (__this.buildings.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.buildings.array.length + 1);
      while (__this.buildings.array.length > 0) {
        if (__this.buildings.array.length <= 0) {
        }
        0++;
        if (__this.buildings.array.array[0] == null) {
        }
        if (__this.buildings.array.array[0]. == null) {
          __this.buildings.array.array[0]. = __this.buildings.array.array[0];
        }
        __ctx.input(__this.buildings.array.array[0]);
      }
    }
    if (__this.connectors == null) {
    }
    if (__this.connectors.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.connectors.array.length + 1);
      while (__this.connectors.array.length > 0) {
        if (__this.connectors.array.length <= 0) {
        }
        0++;
        if (__this.connectors.array.array[0] == null) {
        }
        if (__this.connectors.array.array[0]. == null) {
          __this.connectors.array.array[0]. = __this.connectors.array.array[0];
        }
        __ctx.input(__this.connectors.array.array[0]);
      }
    }
    if (__this.droneSystem == null) {
    } else {
      if (__this.droneSystem. == null) {
        __this.droneSystem. = __this.droneSystem;
      }
    }
    __ctx.input(__this.droneSystem);
    // addString@5139
    __ctx.addString(__this.customName);
    // addFloat@5124
    __ctx.addFloat(__this.abandonedTime);
    // addInt@5121
    __ctx.addInt(__this.claimedTechXP);
    // addInt@5121
    __ctx.addInt(__this.totalTechXP);
    // addFloat@5124
    __ctx.addFloat(__this.cumulatedCraftTime);
    if (__this.spaceRoutes == null) {
    } else {
      if (__this.spaceRoutes. == null) {
        __this.spaceRoutes. = __this.spaceRoutes;
      }
    }
    __ctx.input(__this.spaceRoutes);
    if (__this.exploitableDeposits == null) {
    }
    if (__this.exploitableDeposits.map == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_array@333
      // <none>@334
      // keys@536
      while (__this.exploitableDeposits.map.keys().hasNext()) {
        // push@64
      }
      // addInt@5121
      __ctx.addInt(reg6.length + 1);
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        // addString@5139
        __ctx.addString(<none>(alloc_array([missing expr], 0)).array[0]);
        // get@532
        // addInt@5121
        __ctx.addInt(__this.exploitableDeposits.map.get(<none>(alloc_array([missing expr], 0)).array[0]));
      }
    }
    if (__this.sharedData == null) {
    } else {
      if (__this.sharedData. == null) {
        __this.sharedData. = __this.sharedData;
      }
    }
    __ctx.input(__this.sharedData);
    // addBool@5126
    __ctx.addBool(__this.overBuildLimit);
    // addFloat@5124
    __ctx.addFloat(__this.anchorRotation);
  }

  dynamic function doUnserialize(__this: ent.SpaceBase) {
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg10++;
        var e0 = __ctx.usedStructs(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_buildings@17121
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg10++;
        e0 = __ctx.usedStructs(ent.b.$Connector, ent.b.$Connector.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_connectors@17204
    // set_droneSystem@17207
    // getString@5142
    // set_customName@17210
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_abandonedTime@17213
    // getInt@5133
    // set_claimedTechXP@17216
    // getInt@5133
    // set_totalTechXP@17219
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_cumulatedCraftTime@17222
    // set_spaceRoutes@17225
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        // getString@5142
        var k0 = __ctx.getString();
        // getInt@5133
        var v0 = __ctx.getInt();
        // set@533
        new haxe.ds.StringMap@137().set(k0, v0);
      }
    }
    if (new haxe.ds.StringMap@137() == null) {
    } else {
      if (new haxe.ds.StringMap@137() == null) {
      } else {
        if (new haxe.ds.StringMap@137(). == null) {
        }
      }
    }
    // set_exploitableDeposits@17228
    // set_sharedData@17231
    reg4++;
    __ctx.inPos = reg4;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_overBuildLimit@17234
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_anchorRotation@17237
  }
}

static function <none>(_: ent.SpaceBase) {
  // get_owner@17122
  // remove@74
  if (reg0.get_owner().ownedBases.array.remove(reg0)) {
    if (reg0.get_owner().ownedBases.obj != null) {
    }
  }
}

static function <none>(_: ent.SpaceBase) {
  // set_parentState@5027
}

static function <none>(fnd: other, floor: ent.b.Foundation, _: hrt.prefab.Object3D): Bool {
  var inf = reg2.props;
  while (inf.props.size.width > 0) {
    var i = 0;
    i++;
    while (inf.props.size.height > 0) {
      var j = 0;
      j++;
      // getFoundationObj@17146
      var obj = fnd.1.getFoundationObj(floor.lat + i, floor.lon + j);
      if (obj != null) {
      }
      if (!true) {
        // indexOf@75
      }
      if (fnd.0.indexOf(obj, null) != -1) {
        return false;
      }
    }
  }
  while (inf.props.size.width > 0) {
    i = 0;
    i++;
    while (inf.props.size.height > 0) {
      j = 0;
      j++;
      // getFoundationObj@17146
      obj = fnd.1.getFoundationObj(floor.lat + i, floor.lon + j);
      // push@64
      // locatePrefab@5436
      var f = floor.locatePrefab(reg2);
      f.flags = f.flags && 2 ^ -1;
      f.flags = f.flags || 512;
    }
  }
  // locatePrefab@5436
  f = floor.locatePrefab(reg2);
  f.flags = f.flags || 2;
  f.flags = f.flags && 512 ^ -1;
  return true;
}

static function <none>(a: hrt.prefab.Object3D, b: hrt.prefab.Object3D): Int {
  var infa = a.props;
  var infb = b.props;
  return infb.props.size.width * infb.props.size.height - infa.props.size.width * infa.props.size.height;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(e: ent.b.Extractor): Bool {
  if (e.resourceId != -1) {
  }
  return false;
}

static function <none>(_: Function, _: ent.b.BaseBuilding): Bool {
  return reg0(reg1);
}

static function <none>(c: <none>, _: ent.b.Cistern): Bool {
  // fromKind@1425
  if (reg1.tank.content == fromKind(c)) {
  }
  return false;
}

static function <none>(c: <none>, _: ent.b.Cistern): Bool {
  // fromKind@1425
  if (reg1.tank.content != fromKind(c)) {
  }
  if (reg1.tank.content != 0) {
  }
  return true;
}

static function <none>(c: <none>, _: ent.b.Cistern): Bool {
  // fromKind@1425
  if (reg1.tank.content == fromKind(c)) {
  }
  return false;
}

static function <none>(c: <none>, _: ent.b.Cistern): Bool {
  // fromKind@1425
  if (reg1.tank.content == fromKind(c)) {
  }
  return false;
}

static function <none>(c: ent.b.Cistern): Float {
  return c.tank.quantity;
}

static function <none>(c: ent.b.FTOilCistern): Float {
  return c.tank.quantity;
}

static function <none>(c: <none>, _: ent.b.Cistern): Bool {
  if (reg1.tank.content != 0) {
    // fromKind@1425
  }
  if (reg1.tank.content != fromKind(c)) {
  }
  return true;
}

static function <none>(c: ent.b.Cistern): Float {
  return c.tank.capacity - c.tank.quantity;
}

static function <none>(c: ent.b.FTOilCistern): Float {
  return c.tank.capacity - c.tank.quantity;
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

