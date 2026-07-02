// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.$CorpoStorage extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: st.CorpoStorage) {
    // getInt@5133
    // set_level@20841
    // set_owner@20844
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_lastFeeTime@20847
  }

  dynamic function __constructor__(where: st.Corpo, _: ent.b.Station) {
    this.level = 1;
    // set_owner@20844
    // updateCapacity@20820
    this.updateCapacity();
    if (where == null) {
    } else {
      if (where. == null) {
        where. = where;
      }
    }
    // __constructor__@7191
    __constructor__(this, this.capacity, where);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // set_lastFeeTime@20847
    // getClass@15771
    if (getClass(this) == st.$CorpoStorage) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doSerialize(__this: st.CorpoStorage) {
    // addInt@5121
    __ctx.addInt(__this.level);
    if (__this.owner == null) {
    } else {
      if (__this.owner. == null) {
        __this.owner. = __this.owner;
      }
    }
    __ctx.input(__this.owner);
    // addFloat@5124
    __ctx.addFloat(__this.lastFeeTime);
  }
}

class st.CorpoStorage extends st.Storage {
  var level: Int;
  var owner: st.Corpo;
  var lastFeeTime: Float;
  var : other;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.CorpoStorage) {
    // getInt@5133
    // set_level@20841
    // set_owner@20844
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_lastFeeTime@20847
  }

  static function __constructor__(owner: st.CorpoStorage, where: st.Corpo, _: ent.b.Station) {
    this.level = 1;
    // set_owner@20844
    // updateCapacity@20820
    this.updateCapacity();
    if (where == null) {
    } else {
      if (where. == null) {
        where. = where;
      }
    }
    // __constructor__@7191
    __constructor__(this, this.capacity, where);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // set_lastFeeTime@20847
    // getClass@15771
    if (getClass(this) == st.$CorpoStorage) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.CorpoStorage) {
    // addInt@5121
    __ctx.addInt(__this.level);
    if (__this.owner == null) {
    } else {
      if (__this.owner. == null) {
        __this.owner. = __this.owner;
      }
    }
    __ctx.input(__this.owner);
    // addFloat@5124
    __ctx.addFloat(__this.lastFeeTime);
  }

  function patch(_: Function) {
    // patch@5077
    this.patch(afterInit);
    if (this.level > $Const.CorpoStorageCapacity.length) {
      // set_level@20841
    }
  }

  function updateCapacity() {
    var prev = this.capacity;
    if ($Const.CorpoStorageCapacity.length <= this.level - 1) {
    }
    // getAttribute@6720
    // set_capacity@7161
    if (prev != null) {
      // type_enum_eq@16377
      if (!type_enum_eq(prev, this.capacity)) {
        // broadcastSync@5035
        this.broadcastSync();
      }
    }
  }

  function get_where(): ent.b.Station {
    // check@14
    if (ent.b.$Station.check(this.parentState)) {
    }
    return null;
  }

  function get_source(): other {
    if (this. == null) {
      this. = this;
    }
    return this;
  }

  function hasOrder(): Bool {
    var o = new haxe.iterators.ArrayIterator@8845([missing expr]);
    while (o.hasNext()) {
      o = o.next();
      // isOfType@387
      if (isOfType(o.it, st.$ItemOrder)) {
        return true;
      }
    }
    return false;
  }

  function getWeeklyCost(_: other): Float {
    return 0;
  }

  function getFeeWeekCount(): Int {
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    var dt = get_value(st.$State.CURRENT_MODE).0.state.time - this.lastFeeTime;
    return dt / $Const.WEEK;
  }

  function getFeeCharges(): Float {
    // getFeeWeekCount@20825
    // getWeeklyCost@20824
    return this.getFeeWeekCount() * this.getWeeklyCost(null);
  }

  function payFee__impl(_: Function) {
    // getPlayer@5073
    var p = this.getPlayer();
    // getFeeWeekCount@20825
    // getWeeklyCost@20824
    var fee = this.getFeeWeekCount() * this.getWeeklyCost(null);
    __return(false);
    // notify@6924
    notify(p, "GenericMessage", "NotEnoughMoney", new dynobj@10325(), "UI_Buyout_NotEnoughMoney");
    __return(false);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = true;
    // <none>@334
    var ok = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = fee;
    // closure capture
    <construct0>().1 = ok;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@41664
    // closure capture
    <construct0>().0 = __return;
    // closure capture
    <construct0>().1 = ok;
    // closure : <none>@41665
    // transaction@5082
    this.owner.transaction((_: other) -> {
      if (reg0.1.length <= 0) {
        // __expand@84
        reg0.1.__expand(0);
      }
      reg0.1.array[0] = false;
      // spend@6721
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      } else {
        // thrown@23
        throw thrown("Can't access server on client")
      }
      // set_lastFeeTime@20847
    }, (_: other) -> {
      if (reg0.1.length <= 0) {
      }
      reg0.0(reg0.1.array[0]);
    });
  }

  function dropAll__impl(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // set_lastFeeTime@20847
    // clear@7143
    this.clear();
    return true;
  }

  function exchange__impl(__return: hl.types.ArrayObj, _: Function) {
    // getPlayer@5073
    var p = reg3.getPlayer();
    while (exchange.length > 0) {
      if (exchange.length <= 0) {
        var e = null;
      }
      e = exchange.array[0];
      0++;
      // isOfType@387
      if (isOfType(e.it, st.$ItemOrder)) {
        // notify@6924
        notify(p, "GenericMessage", "OperationFailed", null, null);
        __return(false);
        return;
      }
    }
    // getFeeWeekCount@20825
    // getWeeklyCost@20824
    // notify@6924
    notify(p, "Depot", "FeeOwed", null, null);
    __return(false);
    // closure capture
    <construct0>().0 = __return;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41666
    // exchange__impl@7152
    reg3.exchange__impl(exchange, (b: other, _: Bool) -> {
      // broadcastSync@5035
      b.1.broadcastSync();
      b.0(reg1);
    });
  }

  function getAttribute(_: <none>): Float {
    // check@14
    if (ent.b.$Station.check(this.parentState)) {
    }
    // getAttribute@5650
    return null.getAttribute(k);
  }

  function hasStorageAccess(p: st.Storage, accessKind: st.Player, _: other): Bool {
    // isMember@6725
    if (this.owner.isMember(p)) {
      if (p.currentShip != null) {
      }
      // check@14
      if (ent.b.$Station.check(this.parentState)) {
      }
      // rawDistance@5420
      // hasRight@6717
    }
    if (hasRight(this.owner, p, "CorpoCanUseStorage", null, null)) {
    }
    return false;
  }

  function getTitle(): <none> {
    return $Texts.market_store_name;
  }

  function getCLID(): Int {
    return st.$CorpoStorage.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@7154
    this.serialize(__ctx);
    // doSerialize@20858
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@7155
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(st.$CorpoStorage.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@7156
    this.markReferences(mark, from);
    if (this.owner != null) {
      // markReferences@6775
      this.owner.markReferences(mark, from);
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@7157
    this.clearReferences(mark);
    if (this.owner != null) {
      if (this.owner.__mark && -2147483648 != 0) {
        // set_owner@20844
      } else {
        // clearReferences@6776
        this.owner.clearReferences(mark);
      }
    }
  }

  function unserializeInit() {
    // unserializeInit@7158
    this.unserializeInit();
    // set_level@20841
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@7159
    this.unserialize(__ctx);
    // doUnserialize@20859
    doUnserialize(__ctx, this);
  }

  function __net_mark_level(_: Int): Int {
    if (this.level != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    return v;
  }

  function set_level(_: Int): Int {
    if (this.level != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    this.level = v;
    return v;
  }

  function get_networkPropLevel(): Int {
    return 3;
  }

  function __net_mark_owner(_: st.Corpo): st.Corpo {
    if (this.owner != v) {
      // networkSetBit@5031
      this.networkSetBit(4);
    }
    return v;
  }

  function set_owner(_: st.Corpo): st.Corpo {
    if (this.owner != v) {
      // networkSetBit@5031
      this.networkSetBit(4);
    }
    this.owner = v;
    return v;
  }

  function get_networkPropOwner(): Int {
    return 4;
  }

  function __net_mark_lastFeeTime(_: Float): Float {
    if (this.lastFeeTime != v) {
      // networkSetBit@5031
      this.networkSetBit(5);
    }
    return v;
  }

  function set_lastFeeTime(_: Float): Float {
    if (this.lastFeeTime != v) {
      // networkSetBit@5031
      this.networkSetBit(5);
    }
    this.lastFeeTime = v;
    return v;
  }

  function get_networkPropLastFeeTime(): Int {
    return 5;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@7165
        this.networkSetBitCond(b);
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

  function payFee(_: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@7148
      if (!this.networkAllow(1, 2, this.__host.self.ownerObject)) {
        // networkGetName@20857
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
      // closure : <none>@41667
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
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41668
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // payFee__impl@20827
    this.payFee__impl(onResult.array[0]);
  }

  function dropAll(_: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@7148
      if (!this.networkAllow(1, 3, this.__host.self.ownerObject)) {
        // networkGetName@20857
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
      // closure : <none>@41669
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
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, onResult.<none>.<none>));
      }
      return;
    }
    // dropAll__impl@20828
    var _v = this.dropAll__impl();
    if (onResult != null) {
      onResult(_v);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@7167
    this.networkFlush(ctx);
    if (b1 && 8 != 0) {
      // addInt@5121
      ctx.addInt(this.level);
    }
    if (b1 && 16 != 0) {
      if (this.owner == null) {
      } else {
        if (this.owner. == null) {
          this.owner. = this.owner;
        }
      }
      ctx.input(this.owner);
    }
    if (b1 && 32 != 0) {
      // addFloat@5124
      ctx.addFloat(this.lastFeeTime);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@7168
    this.networkSync(ctx);
    if (this.__bits1 && 8 != 0) {
      this.__host.isSyncingProperty = 3;
      // getInt@5133
      // set_level@20841
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16 != 0) {
      this.__host.isSyncingProperty = 4;
      // set_owner@20844
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 32 != 0) {
      this.__host.isSyncingProperty = 5;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_lastFeeTime@20847
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@7169
    var mask = this.getVisibilityMask(groups) || 56;
    return mask;
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (2 > __id) {
      // networkRPC@7170
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    switch (__id) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Unknown RPC identifier " + __id)
        var __v = null;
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
            // networkAllow@7148
          }
        }
        if (!this.networkAllow(1, 2, this.__host.get_rpcClient().ownerObject)) {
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
        // closure : <none>@41670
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
        // payFee__impl@20827
        this.payFee__impl(onResult);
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
            // networkAllow@7148
          }
        }
        if (!this.networkAllow(1, 3, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // dropAll__impl@20828
        var result = this.dropAll__impl();
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@7171
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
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
    if (3 > id) {
      // networkGetName@7172
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "level";
        return "owner";
        return "lastFeeTime";
        return "payFee";
        return "dropAll";
    }
  }
}

static function <none>(_: other) {
  if (reg0.1.length <= 0) {
    // __expand@84
    reg0.1.__expand(0);
  }
  reg0.1.array[0] = false;
  // spend@6721
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
  } else {
    // thrown@23
    throw thrown("Can't access server on client")
  }
  // set_lastFeeTime@20847
}

static function <none>(b: other, _: Bool) {
  // broadcastSync@5035
  b.1.broadcastSync();
  b.0(reg1);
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

