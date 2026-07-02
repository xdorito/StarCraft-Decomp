// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$Capsule extends hl.Class {
  var __clid: Int;

  dynamic function doSerialize(__this: ent.b.Capsule) {
    if (__this.storage == null) {
    } else {
      if (__this.storage. == null) {
        __this.storage. = __this.storage;
      }
    }
    __ctx.input(__this.storage);
    if (__this.lockedBy == null) {
    } else {
      if (__this.lockedBy. == null) {
        __this.lockedBy. = __this.lockedBy;
      }
    }
    __ctx.input(__this.lockedBy);
    if (__this.droppedFrom == null) {
    } else {
      if (__this.droppedFrom. == null) {
        __this.droppedFrom. = __this.droppedFrom;
      }
    }
    __ctx.input(__this.droppedFrom);
    // addFloat@5124
    __ctx.addFloat(__this.creationTime);
  }

  dynamic function doUnserialize(__this: ent.b.Capsule) {
    // set_storage@19951
    // set_lockedBy@19954
    // set_droppedFrom@19957
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_creationTime@19920
  }

  dynamic function drop(pos: h3d.VectorImpl): ent.b.Capsule {
    // thrown@23
    throw thrown("assert")
  }

  dynamic function __constructor__(_: shiro.db.State) {
    // __constructor__@5522
    __constructor__(this, parentState);
    if (this. == null) {
    }
    // set_storage@19951
    // resetCreationTime@19935
    this.resetCreationTime();
    // getClass@15771
    if (getClass(this) == ent.b.$Capsule) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.b.Capsule extends ent.SpaceObject {
  var storage: st.Storage;
  var lockedBy: st.State;
  var droppedFrom: st.State;
  var creationTime: Float;
  var lastLockTime: Float;
  var : other;
  static var __clid: Int;

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.Capsule) {
    if (__this.storage == null) {
    } else {
      if (__this.storage. == null) {
        __this.storage. = __this.storage;
      }
    }
    __ctx.input(__this.storage);
    if (__this.lockedBy == null) {
    } else {
      if (__this.lockedBy. == null) {
        __this.lockedBy. = __this.lockedBy;
      }
    }
    __ctx.input(__this.lockedBy);
    if (__this.droppedFrom == null) {
    } else {
      if (__this.droppedFrom. == null) {
        __this.droppedFrom. = __this.droppedFrom;
      }
    }
    __ctx.input(__this.droppedFrom);
    // addFloat@5124
    __ctx.addFloat(__this.creationTime);
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.Capsule) {
    // set_storage@19951
    // set_lockedBy@19954
    // set_droppedFrom@19957
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_creationTime@19920
  }

  static function drop(instigator: st.Player, pos: h3d.VectorImpl): ent.b.Capsule {
    // thrown@23
    throw thrown("assert")
  }

  static function __constructor__(parentState: ent.b.Capsule, _: shiro.db.State) {
    // __constructor__@5522
    __constructor__(this, parentState);
    if (this. == null) {
    }
    // set_storage@19951
    // resetCreationTime@19935
    this.resetCreationTime();
    // getClass@15771
    if (getClass(this) == ent.b.$Capsule) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function set_creationTime(_: Float): Float {
    if (this.creationTime != v) {
      if (this.creationTime != v) {
        // networkSetBit@5031
        this.networkSetBit(10);
      }
      this.creationTime = v;
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        // initHud@5400
        this.initHud(null);
      }
    }
    return v;
  }

  function get_endTime(): Float {
    return this.creationTime + $Const.CapsuleLifeTime;
  }

  function get_isLocked(): Bool {
    if (this.lockedBy != null) {
    }
    return false;
  }

  function acquireLock__impl(): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    if (p.currentShip != null) {
    }
    // rawDistance@5420
    if ($Const.MaxCapsuleInteractionDistance <= p.persona.rawDistance(this)) {
      return false;
    }
    if (this.lockedBy != null) {
      if (this.lockedBy != p) {
        return false;
      }
    }
    if (this.lockedBy == null) {
      // set_lockedBy@19954
    }
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    this.lastLockTime = get_value(st.$State.CURRENT_MODE).0.state.time;
    return true;
  }

  function releaseLock__impl() {
    // getPlayer@5073
    var p = this.getPlayer();
    if (this.lockedBy != null) {
      if (this.lockedBy == p) {
        // set_lockedBy@19954
      }
    }
  }

  function exchange__impl(_: hl.types.ArrayObj): Bool {
    // exchange@7166
    this.storage.exchange(exchange, null);
    // isEmpty@7135
    if (this.storage.isEmpty()) {
      // remove@5078
      this.remove();
    }
    return true;
  }

  function getModel(): hxd.res.Resource {
    // loadCache@11798
    return get_loader().loadCache("prefabs/buildings/capsule.prefab", hrt.prefab.$Resource);
  }

  function getMassInfo(_: ent.Unit): other {
    return {innerRay: $Const.ShipBuildingMassInnerRay, ray: $Const.ShipBuildingMassRay, speed: $Const.ShipBuildingSpeedLimit};
  }

  function onRemove() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // get_system@5483
      // remove@74
      if (this.get_system().capsules.array.remove(this)) {
        if (this.get_system().capsules.obj != null) {
        }
      }
    }
    // onRemove@5431
    this.onRemove();
  }

  function initObject() {
    // initObject@5380
    this.initObject();
    if (this.obj != null) {
      this.obj.flags = this.obj.flags && 8192 ^ -1;
    }
  }

  function getInteraction(): other {
    new dynobj@10325()["action"] = "ActOpen";
    return new dynobj@10325();
  }

  function activate() {
    // activate@5370
    this.activate();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (null == null) {
    } else {
      // closure : <none>@28175
    }
    // getWindow@13701
    var currentWindow = get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.b.$CapsuleExchange, null.<none>);
    if (currentWindow != null) {
      if (currentWindow != null) {
        if (currentWindow.parent != null) {
          currentWindow.parent.visible(currentWindow);
        }
      }
    }
  }

  function hasServerRegularUpdate(): Bool {
    return true;
  }

  function allowAccess(_: st.Player): Bool {
    return true;
  }

  function isInAllowedRange(_: st.Player): Bool {
    if (p.currentShip != null) {
    }
    // rawDistance@5420
    return false;
  }

  function resetCreationTime() {
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    // set_creationTime@19920
  }

  function serverRegularUpdate(_: Float) {
    // serverRegularUpdate@5089
    this.serverRegularUpdate(dt);
    var lockDuration = 1;
    if (this.lockedBy != null) {
      // get_value@15807
      switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
        case 0:
        case 1:
      }
    }
    if (false) {
      // set_lockedBy@19954
    }
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    // get_endTime@19921
    if (this.lockedBy == null) {
      // remove@5078
      this.remove();
    }
  }

  function makeHud(): h2d.Object {
    // get@532
    var icon = $Data.icon.byId.get("Capsule");
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // getTile@13707
    var iconTile = get_value(st.$State.CURRENT_MODE).0.ui.getTile(icon.icon);
    var hud = new ui.comp.hud.SpaceObjectHud@12247(iconTile, icon.text, this, null, null);
    var timer = new ui.comp.Timer@12472([missing expr], hud.titleCont);
    hud = new ui.comp.hud.SpaceObjectHud@12247(timer);
    // addClass@3794
    hud.dom.addClass("capsule");
    hud.discoverable = false;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.droppedFrom != get_value(st.$State.CURRENT_MODE).0.me) {
      hud.maxDistance = $Const.CapsuleOtherPlayersDistance;
    }
    return hud;
  }

  function init() {
    // init@5366
    this.init();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // closure : <none>@28176
      this.storage.onItemStored = this.<none>;
      // set_capacity@7161
    }
  }

  function hasStorageAccess(p: st.Storage, kind: st.Player, _: other): Bool {
    // allowAccess@19933
    if (this.allowAccess(p)) {
      if (p.currentShip != null) {
      }
      // rawDistance@5420
    }
    return false;
  }

  function getTitle(): <none> {
    return "Capsule";
  }

  function getAttribute(_: <none>): Float {
    return 0;
  }

  function syncPosition() {
    // syncPosition@5388
    this.syncPosition();
    // getRotation@19943
    // setRotationQuat@3953
    this.obj.setRotationQuat(this.getRotation());
  }

  function getRotation(): h3d.Quat {
    // getOrbitalRotation@20782
    return getOrbitalRotation(new h3d.VectorImpl@664(this.x, this.y, this.z), this.planet, 0);
  }

  function getCLID(): Int {
    return ent.b.$Capsule.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5505
    this.serialize(__ctx);
    // doSerialize@19972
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
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.b.$Capsule.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5507
    this.markReferences(mark, from);
    if (this.storage != null) {
      this.storage.__bits1(mark, from);
    }
    if (this.lockedBy != null) {
      this.lockedBy.__bits1(mark, from);
    }
    if (this.droppedFrom != null) {
      this.droppedFrom.__bits1(mark, from);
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
    if (this.storage != null) {
      if (this.storage.__mark && -2147483648 != 0) {
        // set_storage@19951
      } else {
        this.storage.__bits2(mark);
      }
    }
    if (this.lockedBy != null) {
      if (this.lockedBy.__mark && -2147483648 != 0) {
        // set_lockedBy@19954
      } else {
        this.lockedBy.__bits2(mark);
      }
    }
    if (this.droppedFrom != null) {
      if (this.droppedFrom.__mark && -2147483648 != 0) {
        // set_droppedFrom@19957
      } else {
        this.droppedFrom.__bits2(mark);
      }
    }
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5509
    this.unserialize(__ctx);
    // doUnserialize@19973
    doUnserialize(__ctx, this);
  }

  function __net_mark_storage(_: st.Storage): st.Storage {
    if (this.storage != v) {
      // networkSetBit@5031
      this.networkSetBit(7);
    }
    return v;
  }

  function set_storage(_: st.Storage): st.Storage {
    if (this.storage != v) {
      // networkSetBit@5031
      this.networkSetBit(7);
    }
    this.storage = v;
    return v;
  }

  function get_networkPropStorage(): Int {
    return 7;
  }

  function __net_mark_lockedBy(_: st.State): st.State {
    if (this.lockedBy != v) {
      // networkSetBit@5031
      this.networkSetBit(8);
    }
    return v;
  }

  function set_lockedBy(_: st.State): st.State {
    if (this.lockedBy != v) {
      // networkSetBit@5031
      this.networkSetBit(8);
    }
    this.lockedBy = v;
    return v;
  }

  function get_networkPropLockedBy(): Int {
    return 8;
  }

  function __net_mark_droppedFrom(_: st.State): st.State {
    if (this.droppedFrom != v) {
      // networkSetBit@5031
      this.networkSetBit(9);
    }
    return v;
  }

  function set_droppedFrom(_: st.State): st.State {
    if (this.droppedFrom != v) {
      // networkSetBit@5031
      this.networkSetBit(9);
    }
    this.droppedFrom = v;
    return v;
  }

  function get_networkPropDroppedFrom(): Int {
    return 9;
  }

  function __net_mark_creationTime(_: Float): Float {
    if (this.creationTime != v) {
      // networkSetBit@5031
      this.networkSetBit(10);
    }
    return v;
  }

  function get_networkPropCreationTime(): Int {
    return 10;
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
    }
  }

  function acquireLock(_: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 1, this.__host.self.ownerObject)) {
        // networkGetName@19970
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
      // closure : <none>@28177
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
    // acquireLock__impl@19923
    var _v = this.acquireLock__impl();
    if (onResult != null) {
      onResult(_v);
    }
  }

  function releaseLock() {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 2, this.__host.self.ownerObject)) {
        // networkGetName@19970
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
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, null));
      }
      return;
    }
    // releaseLock__impl@19924
    this.releaseLock__impl();
  }

  function exchange(onResult: hl.types.ArrayObj, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 3, this.__host.self.ownerObject)) {
        // networkGetName@19970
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
      // closure : <none>@28178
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
        if (exchange == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
          break;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(exchange.length + 1);
        while (exchange.length > 0) {
          if (exchange.length <= 0) {
          }
          0++;
          if (exchange.array[0] == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          if (exchange.array[0].from != null) {
          }
          if (exchange.array[0].it != null) {
          }
          if (exchange.array[0].to != null) {
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(0 || 1 || 2 || 4 + 1);
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(exchange.array[0].count);
          if (0 || 1 || 2 || 4 && 1 != 0) {
            if (exchange.array[0].from == null) {
            }
            if (exchange.array[0].from. == null) {
              exchange.array[0].from. = exchange.array[0].from;
            }
            // addKnownRef@5305
            this.__host.clients.array[0].ctx.addKnownRef(exchange.array[0].from);
          }
          if (0 || 1 || 2 || 4 && 2 != 0) {
            if (exchange.array[0].it == null) {
              // addByte@5118
              this.__host.clients.array[0].ctx.addByte(0);
            }
          }
          if (0 || 1 || 2 || 4 && 4 != 0) {
            if (exchange.array[0].to == null) {
            }
            if (exchange.array[0].to. == null) {
              exchange.array[0].to. = exchange.array[0].to;
            }
            // addKnownRef@5305
            this.__host.clients.array[0].ctx.addKnownRef(exchange.array[0].to);
          }
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, onResult.<none>.<none>));
      }
      return;
    }
    // exchange__impl@19925
    var _v = this.exchange__impl(exchange);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5516
    this.networkFlush(ctx);
    if (b1 && 128 != 0) {
      if (this.storage == null) {
      } else {
        if (this.storage. == null) {
          this.storage. = this.storage;
        }
      }
      ctx.input(this.storage);
    }
    if (b1 && 256 != 0) {
      if (this.lockedBy == null) {
      } else {
        if (this.lockedBy. == null) {
          this.lockedBy. = this.lockedBy;
        }
      }
      ctx.input(this.lockedBy);
    }
    if (b1 && 512 != 0) {
      if (this.droppedFrom == null) {
      } else {
        if (this.droppedFrom. == null) {
          this.droppedFrom. = this.droppedFrom;
        }
      }
      ctx.input(this.droppedFrom);
    }
    if (b1 && 1024 != 0) {
      // addFloat@5124
      ctx.addFloat(this.creationTime);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5517
    this.networkSync(ctx);
    if (this.__bits1 && 128 != 0) {
      this.__host.isSyncingProperty = 7;
      // set_storage@19951
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 256 != 0) {
      this.__host.isSyncingProperty = 8;
      // set_lockedBy@19954
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 512 != 0) {
      this.__host.isSyncingProperty = 9;
      // set_droppedFrom@19957
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 1024 != 0) {
      this.__host.isSyncingProperty = 10;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_creationTime@19920
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5518
    var mask = this.getVisibilityMask(groups) || 1920;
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
            // networkAllow@5488
          }
        }
        if (!this.networkAllow(1, 1, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // acquireLock__impl@19923
        var result = this.acquireLock__impl();
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 2:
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
            // networkAllow@5488
          }
        }
        if (!this.networkAllow(1, 2, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // releaseLock__impl@19924
        this.releaseLock__impl();
      case 3:
        var exchange = null;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          exchange = null;
        } else {
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          exchange = <none>(alloc_array([missing expr], 0));
          while (__ctx.getInt() > 0) {
            reg22++;
            // getInt@5133
            if (__ctx.getInt() == 0) {
              var e0 = null;
            }
            __ctx.getInt()--;
            // getInt@5133
            if (__ctx.getInt() && 1 != 0) {
              // getRef@5162
            }
            if (__ctx.getInt() && 2 != 0) {
              reg30++;
              __ctx.inPos = reg30;
              // get@351
              if (__ctx.input.get(__ctx.inPos) == 0) {
              }
              __ctx.inPos--;
              __ctx.inPos = __ctx.inPos;
              // doUnserialize@6700
            }
            if (__ctx.getInt() && 4 != 0) {
              // getRef@5162
            }
            e0 = {count: __ctx.getInt(), from: __ctx.getRef(st.$Storage, st.$Storage.__clid), it: doUnserialize(__ctx), to: __ctx.getRef(st.$Storage, st.$Storage.__clid)};
            if (exchange.length <= 0) {
              // __expand@84
              exchange.__expand(0);
            }
            exchange.array[0] = e0;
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
            // networkAllow@5488
          }
        }
        if (!this.networkAllow(1, 3, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // exchange__impl@19925
        result = this.exchange__impl(exchange);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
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
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = {name: "count", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 4)[1] = {name: "from", opt: false, type: PSerializable("st.Storage")};
    alloc_array([missing expr], 4)[2] = {name: "it", opt: false, type: PStruct("st.ItemBase")};
    alloc_array([missing expr], 4)[3] = {name: "to", opt: false, type: PSerializable("st.Storage")};
    // <none>@334
    alloc_array([missing expr], 1)[0] = PArray(PObj(<none>(alloc_array([missing expr], 4))));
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
        return "storage";
        return "lockedBy";
        return "droppedFrom";
        return "creationTime";
        return "acquireLock";
        return "releaseLock";
        return "exchange";
    }
  }
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(it: ent.b.Capsule, _: st.ItemBase) {
  // resetCreationTime@19935
  it.resetCreationTime();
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

