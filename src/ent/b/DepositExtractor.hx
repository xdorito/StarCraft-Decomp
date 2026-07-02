// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$DepositExtractor extends hl.Class {
  var __clid: Int;

  dynamic function doSerialize(__this: ent.b.DepositExtractor) {
    if (__this.storage == null) {
    } else {
      if (__this.storage. == null) {
        __this.storage. = __this.storage;
      }
    }
    __ctx.input(__this.storage);
  }

  dynamic function doUnserialize(__this: ent.b.DepositExtractor) {
    // set_storage@23169
  }

  dynamic function __constructor__(kind: ent.SpaceBase, _: <none>) {
    // __constructor__@23154
    __constructor__(this, base, kind);
    if (this. == null) {
    }
    // set_storage@23169
    // getClass@15771
    if (getClass(this) == ent.b.$DepositExtractor) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.b.DepositExtractor extends ent.b.Extractor {
  var storage: st.Storage;
  static var __clid: Int;

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.DepositExtractor) {
    if (__this.storage == null) {
    } else {
      if (__this.storage. == null) {
        __this.storage. = __this.storage;
      }
    }
    __ctx.input(__this.storage);
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.DepositExtractor) {
    // set_storage@23169
  }

  static function __constructor__(base: ent.b.DepositExtractor, kind: ent.SpaceBase, _: <none>) {
    // __constructor__@23154
    __constructor__(this, base, kind);
    if (this. == null) {
    }
    // set_storage@23169
    // getClass@15771
    if (getClass(this) == ent.b.$DepositExtractor) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function init() {
    // init@5716
    this.init();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      if (this.storage == null) {
        if (this == null) {
        } else {
          if (this. == null) {
          }
        }
        // set_storage@23169
      }
      // closure : syncServerRegularUpdate@5087
      this.storage.onModified = this.syncServerRegularUpdate;
    }
  }

  function getStorageConfig(): hl.types.ArrayObj {
    var out = if (this.resourceId != -1) {
      // alloc_array@333
      // get_item@23123
      // getKind@6667
      alloc_array([missing expr], 1)[0] = this.get_item().getKind();
      // <none>@334
      Kind(<none>(alloc_array([missing expr], 1)));
    } else {
      [unknown enum variant];
    };
    // alloc_array@333
    // getName@5656
    new dynobj@10325()["name"] = this.getName();
    new dynobj@10325()["s"] = this.storage;
    new dynobj@10325()["allowInput"] = out;
    new dynobj@10325()["allowOutput"] = out;
    new dynobj@10325()["droneOutput"] = out;
    alloc_array([missing expr], 1)[0] = new dynobj@10325();
    // <none>@334
    return <none>(alloc_array([missing expr], 1));
  }

  function getStorageAccess(): other {
    if (this.storage == null) {
    } else {
      if (this.storage. == null) {
        this.storage. = this.storage;
      }
    }
    return this.storage;
  }

  function getDroneRouteState(isRouteFrom: st.ItemBase, _: Bool): other {
    if (this.storage == null) {
      return [unknown enum variant];
    }
    if (!isRouteFrom) {
      return [unknown enum variant];
    }
    // get_item@23123
    if (!routeItem.inf(this.get_item())) {
      return [unknown enum variant];
    }
    // consumableCount@7141
    var count = this.storage.consumableCount(routeItem);
    if (count == 0) {
      return [unknown enum variant];
    }
    return [unknown enum variant];
  }

  function produce() {
    // get_item@23123
    // store@7144
    this.storage.store(this.get_item(), 1);
  }

  function canWork(): Bool {
    // canWork@23133
    if (!this.canWork()) {
      return false;
    }
    // get_item@23123
    var storableAmount = this.storage.<field48>(this.get_item());
    if (storableAmount > 0) {
    }
    return false;
  }

  function takeAll__impl() {
    // getPlayer@5073
    var p = this.getPlayer();
    if (p.storage == null) {
    } else {
      if (p.storage. == null) {
        p.storage. = p.storage;
      }
    }
    // getContent@7134
    // storeAll@22109
    // clear@7143
    this.storage.clear();
  }

  function getCLID(): Int {
    return ent.b.$DepositExtractor.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@23135
    this.serialize(__ctx);
    // doSerialize@23179
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@23136
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.b.$DepositExtractor.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@23137
    this.markReferences(mark, from);
    if (this.storage != null) {
      this.storage.__bits1(mark, from);
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@23138
    this.clearReferences(mark);
    if (this.storage != null) {
      if (this.storage.__mark && -2147483648 != 0) {
        // set_storage@23169
      } else {
        this.storage.__bits2(mark);
      }
    }
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@23140
    this.unserialize(__ctx);
    // doUnserialize@23180
    doUnserialize(__ctx, this);
  }

  function __net_mark_storage(_: st.Storage): st.Storage {
    if (this.storage != v) {
      // networkSetBit@5031
      this.networkSetBit(17);
    }
    return v;
  }

  function set_storage(_: st.Storage): st.Storage {
    if (this.storage != v) {
      // networkSetBit@5031
      this.networkSetBit(17);
    }
    this.storage = v;
    return v;
  }

  function get_networkPropStorage(): Int {
    return 17;
  }

  function networkSetBitCond(_: Int) {
    if (b == 17) {
      // networkSetBit@5031
      this.networkSetBit(17);
    } else {
      // networkSetBitCond@23147
      this.networkSetBitCond(b);
    }
  }

  function takeAll() {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 6, this.__host.self.ownerObject)) {
        // networkGetName@23178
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
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, null));
      }
      return;
    }
    // takeAll__impl@23161
    this.takeAll__impl();
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@23148
    this.networkFlush(ctx);
    if (b1 && 131072 != 0) {
      if (this.storage == null) {
      } else {
        if (this.storage. == null) {
          this.storage. = this.storage;
        }
      }
      ctx.input(this.storage);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@23149
    this.networkSync(ctx);
    if (this.__bits1 && 131072 != 0) {
      this.__host.isSyncingProperty = 17;
      // set_storage@23169
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@23150
    var mask = this.getVisibilityMask(groups) || 131072;
    return mask;
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (6 > __id) {
      // networkRPC@5795
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    if (__id == 6) {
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
      if (!this.networkAllow(1, 6, this.__host.get_rpcClient().ownerObject)) {
        return false;
      }
      // takeAll__impl@23161
      this.takeAll__impl();
    } else {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Unknown RPC identifier " + __id)
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5796
    var schema = this.getRPCSchema();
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
    if (17 > id) {
      // networkGetName@23151
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "storage";
        return "takeAll";
    }
  }
}

