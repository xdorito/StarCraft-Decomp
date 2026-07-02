// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.Storage extends st.State {
  var capacity: other;
  var content: hl.types.ArrayObj;
  var contentStorage: Float;
  var contentCount: Int;
  var : other;
  static var INFINITE_CAPACITY: Float;
  static var __clid: Int;

  dynamic function onModified() {}

  dynamic function onItemStored(_: st.ItemBase) {}

  static function __constructor__(capacity: st.Storage, parent: other, _: other) {
    if (this.onModified == null) {
      // closure : onModified@7137
      this.onModified = this.onModified;
    }
    if (this.onItemStored == null) {
      // closure : onItemStored@7138
      this.onItemStored = this.onItemStored;
    }
    this.content = _hx_new();
    // check@14
    var st = if (st.$State.check(parent)) {
      parent;
    } else {
      null;
    };
    if (st != null) {
      if (st.databaseFlags && 1 == 0) {
      }
      if (false) {
        this.databaseFlags = this.databaseFlags && -2;
      } else {
        this.databaseFlags = this.databaseFlags || 1;
      }
    }
    // __constructor__@5334
    __constructor__(this, parent);
    // set_capacity@7161
    // getClass@15771
    if (getClass(this) == st.$Storage) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.Storage) {
    // doUnserialize@27589
    var __e = doUnserialize(__ctx);
    // set_capacity@7161
    // getInt@5133
    if (__ctx.getInt() == 0) {
      var v0 = null;
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      v0 = <none>(alloc_array([missing expr], 0));
      while (__ctx.getInt() > 0) {
        reg13++;
        reg16++;
        __ctx.inPos = reg16;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          var e1 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@7183
        e1 = doUnserialize(__ctx);
        if (v0.length <= 0) {
          // __expand@84
          v0.__expand(0);
        }
        v0.array[0] = e1;
      }
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.Storage) {
    // set@533
    __ctx.usedEnums.set("st.Capacity", true);
    // doSerialize@27588
    doSerialize(__ctx, __this.capacity);
    if (__this.content == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.content.length + 1);
      while (__this.content.length > 0) {
        if (__this.content.length <= 0) {
        }
        0++;
        if (__this.content.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // serialize@7176
        __this.content.array[0].serialize(__ctx);
      }
    }
  }

  function get_source(): other {
    return this.parentState;
  }

  function isRemoved(): other {
    // check@14
    if (ent.$Entity.check(this.parentState)) {
    }
    if (null != null) {
      // isRemoved@5414
      return null.isRemoved();
    }
    return null;
  }

  function get_capacityValue(): Float {
    switch (this.capacity.constructorIndex) {
      case 0:
        var c = this.capacity.0;
        return c;
        var const = this.capacity.0;
        // resolve@501
        return resolve(const);
        var attr = this.capacity.0;
        return this.get_source().getAttribute(attr);
        return st.$Storage.INFINITE_CAPACITY;
    }
    return 0;
  }

  function getContent(): hl.types.ArrayObj {
    return this.content;
  }

  function isEmpty(): Bool {
    if (this.contentCount == 0) {
    }
    return false;
  }

  function getCapacities(): other {
    // get_capacityValue@7133
    return {count: this.contentCount, current: this.contentStorage, max: this.get_capacityValue()};
  }

  function set_content(_: hl.types.ArrayObj): hl.types.ArrayObj {
    if (this.content != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    this.content = v;
    this.contentStorage = 0;
    this.contentCount = 0;
    var c = new haxe.iterators.ArrayIterator@8845(this.content);
    while (c.hasNext()) {
      c = c.next();
      // get_storage@6660
      this.contentStorage = this.contentStorage + c.it.get_storage() * c.count;
      this.contentCount = this.contentCount + c.count;
    }
    return v;
  }

  function storableCount(_: st.ItemBase): Int {
    if (this.capacity.constructorIndex == 3) {
      return st.$Storage.INFINITE_CAPACITY;
    }
    // get_capacityValue@7133
    // get_storage@6660
    return this.get_capacityValue() - this.contentStorage / i.get_storage();
  }

  function consumableCount(_: st.ItemBase): Int {
    // getCount@21682
    return getCount(this.content, i);
  }

  function storableWeight(): Float {
    if (this.capacity.constructorIndex == 3) {
      return st.$Storage.INFINITE_CAPACITY;
    }
    // get_capacityValue@7133
    return this.get_capacityValue() - this.contentStorage;
  }

  function clear() {
    this.contentStorage = 0;
    // alloc_array@333
    // <none>@334
    // networkSetBit@5031
    this.networkSetBit(2);
    this.onModified();
  }

  function store(count: st.ItemBase, _: other) {
    count = if (count == null) {
      1;
    } else {
      count;
    };
    if (0 > count) {
      // thrown@23
      throw thrown("assert")
    }
    if (count == 0) {
      return;
    }
    if (this.capacity.constructorIndex != 3) {
      // get_storage@6660
      // get_capacityValue@7133
      // thrown@23
      throw thrown("Storage is full")
    }
    // add@20254
    add(this.content, i, count);
    // get_storage@6660
    this.contentStorage = this.contentStorage + i.get_storage() * reg5;
    this.contentCount = this.contentCount + reg5;
    // networkSetBit@5031
    this.networkSetBit(2);
    this.onModified();
    this.onItemStored(i);
  }

  function consume(count: st.ItemBase, _: other) {
    count = if (count == null) {
      1;
    } else {
      count;
    };
    // tryConsume@7146
    if (!this.tryConsume(i, count)) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Failed to consume !!!");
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
      logError("spacecraft", getVersion(), "Failed to consume !!!", false, new dynobj@10325(), null, null);
    }
  }

  function tryConsume(count: st.ItemBase, _: other): Bool {
    count = if (count == null) {
      1;
    } else {
      count;
    };
    if (0 > count) {
      // thrown@23
      throw thrown("assert")
    }
    if (count == 0) {
      return true;
    }
    // remove@21681
    if (!remove(this.content, i, count)) {
      return false;
    }
    // get_storage@6660
    this.contentStorage = this.contentStorage - i.get_storage() * reg5;
    this.contentCount = this.contentCount - reg5;
    // networkSetBit@5031
    this.networkSetBit(2);
    this.onModified();
    return true;
  }

  function updateContent() {
    // networkSetBit@5031
    this.networkSetBit(2);
    this.onModified();
  }

  function networkAllow(propId: Int, client: Int, _: other): Bool {
    if (op == 1) {
      return this.get_source().hasStorageAccess(this, client, [unknown enum variant]);
    }
    // networkAllow@5006
    return this.networkAllow(op, propId, client);
  }

  function getItems(f: hl.Class, _: Function): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var out = <none>(alloc_array([missing expr], 0));
    var i = new haxe.iterators.ArrayIterator@8845(this.content);
    while (i.hasNext()) {
      i = i.next();
      // check@14
      if (cl.check(i.it)) {
        var v = i.it;
      }
      v = null;
      if (v != null) {
        if (f != null) {
        }
        if (f(v)) {
          // push@64
        }
      }
    }
    return out;
  }

  function allowAccess() {}

  function onPlayerChange(_: st.Player) {}

  function exchange__impl(__return: hl.types.ArrayObj, _: Function) {
    // getPlayer@5073
    var p = reg3.getPlayer();
    // alloc_array@333
    // <none>@334
    var transactions = <none>(alloc_array([missing expr], 0));
    var weightDiffs = new haxe.ds.ObjectMap@347();
    while (exchange.length > 0) {
      if (exchange.length <= 0) {
        var e = null;
      }
      e = exchange.array[0];
      0++;
      if (!e.from.<field45>().hasStorageAccess(e.from, p, [unknown enum variant])) {
        __return(false);
        return;
      }
      if (!e.to.<field45>().hasStorageAccess(e.to, p, [unknown enum variant])) {
        __return(false);
        return;
      }
      // consumableCount@7141
      if (e.count > e.from.consumableCount(e.it)) {
        __return(false);
        return;
      }
      // hasTransaction@5083
      if (e.from.hasTransaction()) {
        // contains@73
        if (!transactions.contains(e.from)) {
          // push@64
        }
      }
      // hasTransaction@5083
      if (e.to.hasTransaction()) {
        // contains@73
        if (!transactions.contains(e.to)) {
          // push@64
        }
      }
      // exists@2569
      if (!weightDiffs.exists(e.from)) {
        // set@2567
        weightDiffs.set(e.from, 0);
      }
      // exists@2569
      if (!weightDiffs.exists(e.to)) {
        // set@2567
        weightDiffs.set(e.to, 0);
      }
      // get_storage@6660
      var w = e.it.get_storage() * e.count;
      // get@2568
      // set@2567
      weightDiffs.set(e.from, weightDiffs.get(e.from) - w);
      // get@2568
      // set@2567
      weightDiffs.set(e.to, weightDiffs.get(e.to) + w);
    }
    if (weightDiffs == null) {
    } else {
      if (weightDiffs. == null) {
        weightDiffs. = weightDiffs;
      }
    }
    while (reg28.keys().hasNext()) {
      var s = reg28.keys().next();
      w = weightDiffs.get(s);
      // storableWeight@7142
      __return(false);
      return;
    }
    if (transactions.length > 0) {
      // onPlayerChange@7151
      reg3.onPlayerChange(p);
      // closure : <none>@27590
      // closure capture
      <construct0>().0 = __return;
      // closure capture
      <construct0>().1 = p;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@27591
      // transactions@5333
      transactions(transactions, exchange.<none>, (_: other) -> {
        // onPlayerChange@7151
        reg0.2.onPlayerChange(reg0.1);
        reg0.0(true);
      });
    } else {
      // onPlayerChange@7151
      reg3.onPlayerChange(p);
      while (exchange.length > 0) {
        if (exchange.length <= 0) {
          e = null;
        }
        e = exchange.array[0];
        0++;
        // consume@7145
        e.from.consume(e.it, e.count);
        // store@7144
        e.to.store(e.it, e.count);
      }
      // onPlayerChange@7151
      reg3.onPlayerChange(p);
      __return(true);
      return;
    }
  }

  function getCLID(): Int {
    return st.$Storage.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@7189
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
    // isClassFinal@5224
    schema.isFinal = isClassFinal(st.$Storage.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (this.capacity != null) {
      // doMarkReferences@27592
      doMarkReferences(this.capacity, mark, from);
    }
    if (this.content != null) {
      var __val = new haxe.iterators.ArrayIterator@8845(this.content);
      while (__val.hasNext()) {
        __val = __val.next();
        if (__val != null) {
          // markReferences@7178
          __val.markReferences(mark, from);
        }
      }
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
    // doClearReferences@27593
    var _e = doClearReferences(this.capacity, mark);
    if (_e != this.capacity) {
      // set_capacity@7161
    }
    var __arr = this.content;
    if (__arr != null) {
      while (__arr.length > 0) {
        if (__arr.length <= 0) {
          var __val = null;
        }
        __val = __arr.array[0];
        var i = 0;
        i++;
        if (__val != null) {
          // clearReferences@7179
          __val.clearReferences(mark);
        }
      }
    }
  }

  function unserializeInit() {
    // unserializeInit@4996
    this.unserializeInit();
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@7190
    doUnserialize(__ctx, this);
  }

  function __net_mark_capacity(_: other): other {
    // type_enum_eq@16377
    if (!type_enum_eq(this.capacity, v)) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    return v;
  }

  function set_capacity(_: other): other {
    // type_enum_eq@16377
    if (!type_enum_eq(this.capacity, v)) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    this.capacity = v;
    return v;
  }

  function get_networkPropCapacity(): Int {
    return 1;
  }

  function __net_mark_content(_: hl.types.ArrayObj): hl.types.ArrayObj {
    if (this.content != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    return v;
  }

  function get_networkPropContent(): Int {
    return 2;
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
    }
  }

  function exchange(onResult: hl.types.ArrayObj, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@7148
      if (!this.networkAllow(1, 1, this.__host.self.ownerObject)) {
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
      // closure : <none>@27594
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
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@27595
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    this.exchange__impl(exchange, onResult.array[0]);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
    if (b1 && 2 != 0) {
      // set@533
      ctx.usedEnums.set("st.Capacity", true);
      // doSerialize@27588
      doSerialize(ctx, this.capacity);
    }
    if (b1 && 4 != 0) {
      if (this.content == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.content.length + 1);
        while (this.content.length > 0) {
          if (this.content.length <= 0) {
          }
          0++;
          if (this.content.array[0] == null) {
            // addByte@5118
            ctx.addByte(0);
          }
          // serialize@7176
          this.content.array[0].serialize(ctx);
        }
      }
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      // doUnserialize@27589
      var __e = doUnserialize(ctx);
      // set_capacity@7161
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4 != 0) {
      this.__host.isSyncingProperty = 2;
      // getInt@5133
      if (ctx.getInt() == 0) {
        var v0 = null;
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        v0 = <none>(alloc_array([missing expr], 0));
        while (ctx.getInt() > 0) {
          reg14++;
          reg17++;
          ctx.inPos = reg17;
          // get@351
          if (ctx.input.get(ctx.inPos) == 0) {
            var e1 = null;
          }
          ctx.inPos--;
          ctx.inPos = ctx.inPos;
          // doUnserialize@7183
          e1 = doUnserialize(ctx);
          if (v0.length <= 0) {
            // __expand@84
            v0.__expand(0);
          }
          v0.array[0] = e1;
        }
      }
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 6;
    return mask;
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (1 > __id) {
      // networkRPC@5103
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    if (__id == 1) {
      var exchange = null;
      var __v = null;
      // getInt@5133
      if (__ctx.getInt() == 0) {
        exchange = null;
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        exchange = <none>(alloc_array([missing expr], 0));
        while (__ctx.getInt() > 0) {
          reg16++;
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
            reg24++;
            __ctx.inPos = reg24;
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
          // networkAllow@7148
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
      // closure : <none>@27596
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
      this.exchange__impl(exchange, onResult);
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
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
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
    if (1 > id) {
      // networkGetName@5105
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "capacity";
        return "content";
        return "exchange";
    }
  }
}

class st.$Capacity extends hl.Enum {
  var OnDemand: other;

  dynamic function Constant(): other {
    return Constant(reg0);
  }

  dynamic function Attribute(): other {
    return Attribute(reg0);
  }

  dynamic function Value(): other {
    return Value(reg0);
  }
}

class st.$Storage extends hl.Class {
  var INFINITE_CAPACITY: Float;
  var __clid: Int;

  dynamic function __constructor__(parent: other, _: other) {
    if (this.onModified == null) {
      // closure : onModified@7137
      this.onModified = this.onModified;
    }
    if (this.onItemStored == null) {
      // closure : onItemStored@7138
      this.onItemStored = this.onItemStored;
    }
    this.content = _hx_new();
    // check@14
    var st = if (st.$State.check(parent)) {
      parent;
    } else {
      null;
    };
    if (st != null) {
      if (st.databaseFlags && 1 == 0) {
      }
      if (false) {
        this.databaseFlags = this.databaseFlags && -2;
      } else {
        this.databaseFlags = this.databaseFlags || 1;
      }
    }
    // __constructor__@5334
    __constructor__(this, parent);
    // set_capacity@7161
    // getClass@15771
    if (getClass(this) == st.$Storage) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doUnserialize(__this: st.Storage) {
    // doUnserialize@27589
    var __e = doUnserialize(__ctx);
    // set_capacity@7161
    // getInt@5133
    if (__ctx.getInt() == 0) {
      var v0 = null;
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      v0 = <none>(alloc_array([missing expr], 0));
      while (__ctx.getInt() > 0) {
        reg13++;
        reg16++;
        __ctx.inPos = reg16;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          var e1 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@7183
        e1 = doUnserialize(__ctx);
        if (v0.length <= 0) {
          // __expand@84
          v0.__expand(0);
        }
        v0.array[0] = e1;
      }
    }
  }

  dynamic function doSerialize(__this: st.Storage) {
    // set@533
    __ctx.usedEnums.set("st.Capacity", true);
    // doSerialize@27588
    doSerialize(__ctx, __this.capacity);
    if (__this.content == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.content.length + 1);
      while (__this.content.length > 0) {
        if (__this.content.length <= 0) {
        }
        0++;
        if (__this.content.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // serialize@7176
        __this.content.array[0].serialize(__ctx);
      }
    }
  }
}

class st.$Temporary extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(parent: other, _: other) {
    if (parent == null) {
      if (new st.CustomSource@12358(null, null) == null) {
      } else {
        if (new st.CustomSource@12358(null, null). == null) {
          new st.CustomSource@12358(null, null). = new st.CustomSource@12358(null, null);
        }
      }
      parent = new st.CustomSource@12358(null, null);
    }
    this.databaseFlags = this.databaseFlags || 1;
    this.databaseFlags = this.databaseFlags || 2;
    // __constructor__@7191
    __constructor__(this, capacity, parent);
    // getClass@15771
    if (getClass(this) == st.$Temporary) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class st.$CustomSource extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(header: <none>, _: ui.comp.DynElement) {
    this.title = title;
    this.header = header;
    this.databaseFlags = this.databaseFlags || 1;
    this.databaseFlags = this.databaseFlags || 2;
    // __constructor__@5334
    __constructor__(this, null);
    // getClass@15771
    if (getClass(this) == st.$CustomSource) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class st.CustomSource extends st.State {
  var title: <none>;
  var header: ui.comp.DynElement;
  var : other;
  static var __clid: Int;

  static function __constructor__(title: st.CustomSource, header: <none>, _: ui.comp.DynElement) {
    this.title = title;
    this.header = header;
    this.databaseFlags = this.databaseFlags || 1;
    this.databaseFlags = this.databaseFlags || 2;
    // __constructor__@5334
    __constructor__(this, null);
    // getClass@15771
    if (getClass(this) == st.$CustomSource) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function getAttribute(_: <none>): Float {
    return 0;
  }

  function hasStorageAccess(_: st.Storage, _: st.Player, _: other): Bool {
    return true;
  }

  function getTitle(): <none> {
    return this.title;
  }

  function getCLID(): Int {
    return st.$CustomSource.__clid;
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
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
}

static function <none>(_: hl.types.ArrayObj) {
  while (reg0.length > 0) {
    if (reg0.length <= 0) {
      var e = null;
    }
    e = reg0.array[0];
    0++;
    // consumableCount@7141
    if (e.count <= e.from.consumableCount(e.it)) {
    }
    if (e.count > e.to.<field48>(e.it)) {
      continue;
    }
    // consume@7145
    e.from.consume(e.it, e.count);
    // store@7144
    e.to.store(e.it, e.count);
  }
}

static function <none>(_: other) {
  // onPlayerChange@7151
  reg0.2.onPlayerChange(reg0.1);
  reg0.0(true);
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

