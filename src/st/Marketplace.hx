// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.Marketplace extends st.State {
  var orders: hl.types.ArrayObj;
  var itemIndex: haxe.ds.Int64Map;
  var orderUID: Int;
  static var __clid: Int;

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.Marketplace) {
    if (__this.orders == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.orders.length + 1);
      while (__this.orders.length > 0) {
        if (__this.orders.length <= 0) {
        }
        0++;
        if (__this.orders.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
          break;
        }
        // addInt@5121
        __ctx.addInt(__this.orders.array[0].length + 1);
        while (__this.orders.array[0].length > 0) {
          if (__this.orders.array[0].length <= 0) {
          }
          0++;
          if (__this.orders.array[0].array[0] == null) {
            // addByte@5118
            __ctx.addByte(0);
          }
          // serialize@9569
          __this.orders.array[0].array[0].serialize(__ctx);
        }
      }
    }
    if (__this.itemIndex == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_bytes@14396
      // allocGUID@59
      // keys@598
      while (__this.itemIndex.keys().hasNext()) {
        // push@98
      }
      // addInt@5121
      __ctx.addInt(reg20.length + 1);
      while (allocGUID(alloc_bytes(0), 0).length > 0) {
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]);
        // get@595
        if (__this.itemIndex.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]) == null) {
          // addByte@5118
          __ctx.addByte(0);
          break;
        }
        // addInt@5121
        __ctx.addInt(__this.itemIndex.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]).length + 1);
        while (__this.itemIndex.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]).length > 0) {
          if (__this.itemIndex.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]).length <= 0) {
          }
          0++;
          if (__this.itemIndex.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]).array[0] == null) {
            // addByte@5118
            __ctx.addByte(0);
          }
          // serialize@24620
          __this.itemIndex.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]).array[0].serialize(__ctx);
        }
      }
    }
    // addInt@5121
    __ctx.addInt(__this.orderUID);
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.Marketplace) {
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg10++;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          var e0 = null;
          break;
        }
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        e0 = <none>(alloc_array([missing expr], 0));
        while (__ctx.getInt() > 0) {
          reg16++;
          reg19++;
          __ctx.inPos = reg19;
          // get@351
          if (__ctx.input.get(__ctx.inPos) == 0) {
          }
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@9575
          if (e0.length <= 0) {
            // __expand@84
            e0.__expand(0);
          }
          e0.array[0] = doUnserialize(__ctx);
        }
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    // set_orders@9550
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        var k0 = __ctx.input.getInt64(__ctx.inPos);
        // getInt@5133
        if (__ctx.getInt() == 0) {
          var v0 = null;
          break;
        }
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        v0 = <none>(alloc_array([missing expr], 0));
        while (__ctx.getInt() > 0) {
          reg11++;
          reg13++;
          __ctx.inPos = reg13;
          // get@351
          if (__ctx.input.get(__ctx.inPos) == 0) {
          }
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@24626
          if (v0.length <= 0) {
            // __expand@84
            v0.__expand(0);
          }
          v0.array[0] = doUnserialize(__ctx);
        }
        // set@594
        new haxe.ds.Int64Map@156().set(k0, v0);
      }
    }
    // set_itemIndex@9553
    // getInt@5133
    // set_orderUID@9556
  }

  static function sortByPrice(o1: st.MarketOrder, o2: st.MarketOrder): Int {
    if (o2.unitPrice > o1.unitPrice) {
      return -1;
    }
    if (o1.unitPrice > o2.unitPrice) {
      return 1;
    }
    return o1.uid - o2.uid;
  }

  static function __constructor__(station: st.Marketplace, _: ent.b.Station) {
    this.itemIndex = new haxe.ds.Int64Map@156();
    // alloc_array@333
    // <none>@334
    this.orders = <none>(alloc_array([missing expr], 0));
    // __constructor__@5334
    __constructor__(this, station);
    // getClass@15771
    if (getClass(this) == st.$Marketplace) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function networkAllow(prop: Int, client: Int, _: other): Bool {
    if (mode == 1) {
      // getStation@10098
      // get_station@9531
      if (client.persona.getStation() == this.get_station()) {
      }
      return false;
    }
    // networkAllow@5006
    return this.networkAllow(mode, prop, client);
  }

  function get_station(): ent.b.Station {
    return this.parentState;
  }

  function calcSellTax(qty: st.ItemBase, unitPrice: Int, _: Float): Float {
    // math_pow@620
    // math_fceil@16699
    return math_fceil(100 * $Const.MarketSellTaxFixed + $Const.MarketSellTaxVariable * unitPrice * math_pow(qty, $Const.MarketSellTaxPower)) / 100;
  }

  function getOrder(_: Int): st.MarketOrder {
    while (this.orders.length > 0) {
      if (this.orders.length <= 0) {
        var o = null;
      }
      o = this.orders.array[0];
      0++;
      while (o.length > 0) {
        if (o.length <= 0) {
          var oo = null;
        }
        oo = o.array[0];
        0++;
        if (oo.uid == uid) {
          return oo;
        }
      }
    }
    return null;
  }

  function getOrders(_: st.ItemBase): hl.types.ArrayObj {
    // getIndex@9537
    var i = this.getIndex(it, null);
    if (i == null) {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    }
    if (this.orders.length <= i.index) {
    }
    return null.array[i.index];
  }

  function getAllOrders(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    // iterator@599
    var il = this.itemIndex.iterator();
    while (il.hasNext()) {
      il = il.next();
      while (il.length > 0) {
        if (il.length <= 0) {
          var it = null;
        }
        it = il.array[0];
        0++;
        if (this.orders.length <= it.index) {
        }
        // push@64
      }
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function getBuyPriceCents(qty: st.ItemBase, _: Int): Int {
    var tot = 0;
    var rem = qty;
    // getOrders@9534
    while (this.getOrders(it).length > 0) {
      if (this.getOrders(it).length <= 0) {
        var o = null;
      }
      o = this.getOrders(it).array[0];
      0++;
      if (rem > o.qty) {
        var k = o.qty;
      }
      k = rem;
      tot = tot + o.unitPrice * k;
      rem = k - k;
      if (rem == 0) {
        break;
      }
    }
    if (rem > 0) {
      return 0;
    }
    return tot;
  }

  function getIndex(insert: st.ItemBase, _: other): st.MarketItem {
    insert = if (insert == null) {
      false;
    } else {
      insert;
    };
    // getKind@6667
    // fromKind@1425
    // get@595
    var idx = this.itemIndex.get(fromKind(it.getKind()));
    if (idx == null) {
      if (!insert) {
        return null;
      }
      // alloc_array@333
      // <none>@334
      idx = <none>(alloc_array([missing expr], 0));
      // getKind@6667
      // fromKind@1425
      // set@594
      this.itemIndex.set(fromKind(it.getKind()), idx);
    }
    while (idx.length > 0) {
      if (idx.length <= 0) {
        var i = null;
      }
      i = idx.array[0];
      0++;
      if (i.item.inf(it)) {
        return i;
      }
    }
    if (!insert) {
      return null;
    }
    i = new st.MarketItem@16347(it, this.orders.length);
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    return i;
  }

  function deleteOrder__impl(it: Int, __return: st.ItemBase, _: Function) {
    // getOrder@9533
    var o = this.getOrder(uid);
    if (o == null) {
      __return(false);
      return;
    }
    // getIndex@9537
    var idx = this.getIndex(it, null);
    if (idx != null) {
    }
    if (!idx.item.inf(it)) {
      __return(false);
      return;
    }
    // getPlayer@5073
    var p = this.getPlayer();
    if (p != o.player) {
      __return(false);
      return;
    }
    // closure capture
    <construct0>().0 = uid;
    // closure capture
    <construct0>().1 = it;
    // closure capture
    <construct0>().2 = __return;
    // closure capture
    <construct0>().3 = idx;
    // closure capture
    <construct0>().4 = p;
    // closure capture
    <construct0>().5 = this;
    // closure : <none>@41680
    // transaction@5082
    o.corpo.transaction((_: other) -> {
      // getOrder@9533
      var o = reg0.5.getOrder(reg0.0);
      if (o == null) {
        reg0.2(false);
        return;
      }
      // get_station@9531
      // getStorage@6714
      var store = o.corpo.getStorage(reg0.5.get_station());
      if (store != null) {
        var it = new st.ItemOrder@13414(reg0.1, null, reg0.0);
        // consume@7145
        store.consume(it, o.qty);
      }
      // store@7144
      reg0.4.storage.store(reg0.1, o.qty);
      if (reg0.5.orders.length <= reg0.3.index) {
      }
      // remove@74
      // networkSetBit@5031
      reg0.5.networkSetBit(1);
      reg0.2(true);
    }, null);
  }

  function orderBuy__impl(qty: st.ItemBase, maxPrice: Int, __return: Int, _: Function) {
    if (qty > 0) {
    }
    if (maxPrice <= 0) {
      __return(false);
      return;
    }
    // getPlayer@5073
    var player = reg5.getPlayer();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = player.selfCorpo;
    // <none>@334
    var corpos = <none>(alloc_array([missing expr], 1));
    var tot = 0;
    // getOrders@9534
    while (reg5.getOrders(item).length > 0) {
      if (reg5.getOrders(item).length <= 0) {
        var o = null;
      }
      o = reg5.getOrders(item).array[0];
      0++;
      // indexOf@75
      if (0 > corpos.indexOf(o.corpo, null)) {
        // push@64
      }
      if (o.player != null) {
      }
      // indexOf@75
      if (0 > corpos.indexOf(null, null)) {
        // push@64
      }
      tot = tot + o.qty;
      if (qty <= tot) {
        break;
      }
    }
    // closure capture
    <construct0>().0 = item;
    // closure capture
    <construct0>().1 = qty;
    // closure capture
    <construct0>().2 = maxPrice;
    // closure capture
    <construct0>().3 = __return;
    // closure capture
    <construct0>().4 = player;
    // closure capture
    <construct0>().5 = corpos;
    // closure capture
    <construct0>().6 = this;
    // closure : <none>@41681
    // transactions@5333
    transactions(corpos, (_: other) -> {
      // get_station@9531
      var station = reg0.6.get_station();
      // getBuyPriceCents@9536
      var price = reg0.6.getBuyPriceCents(reg0.0, reg0.1);
      if (price > 0) {
        if (price <= reg0.2) {
        }
      }
      if (true) {
        reg0.3(false);
        return;
      }
      var tot = 0;
      // getOrders@9534
      var orders = reg0.6.getOrders(reg0.0);
      while (orders.length > 0) {
        if (orders.length <= 0) {
          var o = null;
        }
        o = orders.array[0];
        0++;
        // indexOf@75
        if (0 > reg0.5.indexOf(o.corpo, null)) {
          reg0.3(false);
          return;
        }
        if (o.player != null) {
        }
        if (null != null) {
          if (o.player != null) {
          }
          // indexOf@75
          if (0 > reg0.5.indexOf(null, null)) {
          }
        }
        if (false) {
          reg0.3(false);
          return;
        }
        tot = tot + o.qty;
        if (reg0.1 <= tot) {
          break;
        }
      }
      if (reg0.1 > tot) {
        reg0.3(false);
        return;
      }
      // spend@6721
      // set_totalMarketBuy@6850
      var rem = reg0.1;
      var toRem = null;
      while (orders.length > 0) {
        if (orders.length <= 0) {
          o = null;
        }
        o = orders.array[0];
        0++;
        if (rem > o.qty) {
          var k = o.qty;
        }
        k = rem;
        o.qty = o.qty - k;
        rem = k - k;
        if (o.qty == 0) {
          if (toRem == null) {
            // alloc_array@333
            // <none>@334
            toRem = <none>(alloc_array([missing expr], 0));
          }
          // push@64
        }
        // getStorage@6714
        var store = o.corpo.getStorage(station);
        if (store != null) {
          var it = new st.ItemOrder@13414(reg0.0, null, o.uid);
          // consume@7145
          store.consume(it, k);
        }
        var money = o.unitPrice * 1 - $Const.MarketBuyTaxPercent / 100 * reg33;
        if (o.player != null) {
          // addMoney@6723
          o.player.selfCorpo.addMoney(money / 100, [unknown enum variant]);
        }
        if (o.player != null) {
          // set_totalMarketSell@6853
        }
        if (rem == 0) {
          break;
        }
      }
      if (toRem != null) {
        while (toRem.length > 0) {
          if (toRem.length <= 0) {
            o = null;
          }
          o = toRem.array[0];
          0++;
          // remove@74
        }
      }
      // getIndex@9537
      // get_value@15807
      switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
        case 0:
        case 1:
      }
      // update@24617
      reg0.6.getIndex(reg0.0, null).update(get_value(st.$State.CURRENT_MODE).0.state.time, price / reg0.1, reg0.1);
      // networkSetBit@5031
      reg0.6.networkSetBit(1);
      // networkSetBit@5031
      reg0.6.networkSetBit(2);
      // store@7144
      reg0.4.storage.store(reg0.0, reg0.1);
      // event@6967
      reg0.4.event(SpecialAction([unknown enum variant]));
      reg0.3(true);
    }, null);
  }

  function getMinPrice(_: st.ItemBase): Float {
    var min = it.();
    return min * $Const.MarketMinPriceFactor;
  }

  function orderSell__impl(qty: st.ItemBase, unitPrice: Int, __return: Int, _: Function) {
    // getPlayer@5073
    var player = this.getPlayer();
    var corpo = player.nameRef.corpo;
    // calcSellTax@9532
    var tax = this.calcSellTax(it, qty, unitPrice / 100);
    // closure capture
    <construct0>().0 = it;
    // closure capture
    <construct0>().1 = qty;
    // closure capture
    <construct0>().2 = unitPrice;
    // closure capture
    <construct0>().3 = __return;
    // closure capture
    <construct0>().4 = player;
    // closure capture
    <construct0>().5 = corpo;
    // closure capture
    <construct0>().6 = tax;
    // closure capture
    <construct0>().7 = this;
    // closure : <none>@41682
    // transaction@5082
    player.selfCorpo.transaction((_: other) -> {
      // getMinPrice@9540
      var minPrice = reg0.7.getMinPrice(reg0.0);
      if (reg0.1 > 0) {
        if (minPrice <= reg0.2 / 100) {
        }
      }
      if (minPrice == 0) {
        reg0.3(false);
        return;
      }
      reg0.3(false);
      // get_station@9531
      // getStorage@6714
      var storage = reg0.5.getStorage(reg0.7.get_station());
      if (storage != null) {
        // get_storage@6660
        // storableCount@7140
      }
      if (reg0.1 > storage.storableCount(reg0.0)) {
        reg0.3(false);
        return;
      }
      // tryConsume@7146
      if (!reg0.4.storage.tryConsume(reg0.0, reg0.1)) {
        reg0.3(false);
        return;
      }
      // spend@6721
      // getIndex@9537
      var index = reg0.7.getIndex(reg0.0, true);
      // getOrders@9534
      var orders = reg0.7.getOrders(reg0.0);
      // get_value@15807
      switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
        case 0:
        case 1:
      }
      var now = get_value(st.$State.CURRENT_MODE).0.state.time;
      var timeout = now + $Const.MarkerOrderTimeoutDays * $Const.DAY;
      // set_orderUID@9556
      var uid = reg0.7.set_orderUID(reg0.7.orderUID + 1);
      // closure : sortByPrice@9578
      if ((o1: st.MarketOrder, o2: st.MarketOrder) -> {
        if (o2.unitPrice > o1.unitPrice) {
          return -1;
        }
        if (o1.unitPrice > o2.unitPrice) {
          return 1;
        }
        return o1.uid - o2.uid;
      } == null) {
      } else {
        // closure : <none>@41683
      }
      reg0.3(true);
    }, null);
  }

  function getCLID(): Int {
    return st.$Marketplace.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@9579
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
    // isClassFinal@5224
    schema.isFinal = isClassFinal(st.$Marketplace.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (this.orders != null) {
      while (this.orders.length > 0) {
        if (this.orders.length <= 0) {
          var __val = null;
        }
        __val = this.orders.array[0];
        0++;
        if (__val != null) {
          while (__val.length > 0) {
            if (__val.length <= 0) {
              __val = null;
            }
            __val = __val.array[0];
            0++;
            if (__val != null) {
              // markReferences@9571
              __val.markReferences(mark, from);
            }
          }
        }
      }
    }
    if (this.itemIndex != null) {
      // iterator@599
      __val = this.itemIndex.iterator();
      while (__val.hasNext()) {
        __val = __val.next();
        if (__val != null) {
          while (__val.length > 0) {
            if (__val.length <= 0) {
              __val = null;
            }
            __val = __val.array[0];
            0++;
            if (__val != null) {
              // markReferences@24622
              __val.markReferences(mark, from);
            }
          }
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
    var __arr = this.orders;
    if (__arr != null) {
      while (__arr.length > 0) {
        if (__arr.length <= 0) {
          var __val = null;
        }
        __val = __arr.array[0];
        var i = 0;
        i++;
        if (__val != null) {
          while (__val.length > 0) {
            if (__val.length <= 0) {
              __val = null;
            }
            __val = __val.array[0];
            i = 0;
            i++;
            if (__val != null) {
              // clearReferences@9572
              __val.clearReferences(mark);
            }
          }
        }
      }
    }
    var __map = this.itemIndex;
    if (__map != null) {
      if (__map == null) {
      } else {
        if (__map. == null) {
        }
      }
      while (new haxe.iterators.MapKeyValueIterator@12961(__map).hasNext()) {
        var __key = new haxe.iterators.MapKeyValueIterator@12961(__map).next().key;
        __val = new haxe.iterators.MapKeyValueIterator@12961(__map).next().value;
        if (__val != null) {
          while (__val.length > 0) {
            if (__val.length <= 0) {
              __val = null;
            }
            __val = __val.array[0];
            i = 0;
            i++;
            if (__val != null) {
              // clearReferences@24623
              __val.clearReferences(mark);
            }
          }
        }
      }
    }
  }

  function unserializeInit() {
    // unserializeInit@4996
    this.unserializeInit();
    // alloc_array@333
    // <none>@334
    // set_orders@9550
    // set_itemIndex@9553
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@9580
    doUnserialize(__ctx, this);
  }

  function __net_mark_orders(_: hl.types.ArrayObj): hl.types.ArrayObj {
    if (this.orders != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    return v;
  }

  function set_orders(_: hl.types.ArrayObj): hl.types.ArrayObj {
    if (this.orders != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    this.orders = v;
    return v;
  }

  function get_networkPropOrders(): Int {
    return 1;
  }

  function __net_mark_itemIndex(_: haxe.ds.Int64Map): haxe.ds.Int64Map {
    if (this.itemIndex != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    return v;
  }

  function set_itemIndex(_: haxe.ds.Int64Map): haxe.ds.Int64Map {
    if (this.itemIndex != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    this.itemIndex = v;
    return v;
  }

  function get_networkPropItemIndex(): Int {
    return 2;
  }

  function __net_mark_orderUID(_: Int): Int {
    if (this.orderUID != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    return v;
  }

  function set_orderUID(_: Int): Int {
    if (this.orderUID != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    this.orderUID = v;
    return v;
  }

  function get_networkPropOrderUID(): Int {
    return 3;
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
    }
  }

  function deleteOrder(it: Int, onResult: st.ItemBase, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9530
      if (!this.networkAllow(1, 1, this.__host.self.ownerObject)) {
        // networkGetName@9567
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
      // closure : <none>@41684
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
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(uid);
        if (it == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41685
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // deleteOrder__impl@9538
    this.deleteOrder__impl(uid, it, onResult.array[0]);
  }

  function orderBuy(qty: st.ItemBase, maxPrice: Int, onResult: Int, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9530
      if (!this.networkAllow(1, 2, this.__host.self.ownerObject)) {
        // networkGetName@9567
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
      // closure : <none>@41686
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
        if (item == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(qty);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(maxPrice);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41687
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // orderBuy__impl@9539
    orderBuy__impl(this, item, qty, maxPrice, onResult.array[0]);
  }

  function orderSell(qty: st.ItemBase, unitPrice: Int, onResult: Int, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9530
      if (!this.networkAllow(1, 3, this.__host.self.ownerObject)) {
        // networkGetName@9567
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
      // closure : <none>@41688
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
        if (it == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(qty);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(unitPrice);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41689
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // orderSell__impl@9541
    orderSell__impl(this, it, qty, unitPrice, onResult.array[0]);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
    if (b1 && 2 != 0) {
      if (this.orders == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.orders.length + 1);
        while (this.orders.length > 0) {
          if (this.orders.length <= 0) {
          }
          0++;
          if (this.orders.array[0] == null) {
            // addByte@5118
            ctx.addByte(0);
            break;
          }
          // addInt@5121
          ctx.addInt(this.orders.array[0].length + 1);
          while (this.orders.array[0].length > 0) {
            if (this.orders.array[0].length <= 0) {
            }
            0++;
            if (this.orders.array[0].array[0] == null) {
              // addByte@5118
              ctx.addByte(0);
            }
            // serialize@9569
            this.orders.array[0].array[0].serialize(ctx);
          }
        }
      }
    }
    if (b1 && 4 != 0) {
      if (this.itemIndex == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // alloc_bytes@14396
        // allocGUID@59
        // keys@598
        while (this.itemIndex.keys().hasNext()) {
          // push@98
        }
        // addInt@5121
        ctx.addInt(reg22.length + 1);
        while (allocGUID(alloc_bytes(0), 0).length > 0) {
          if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          }
          0++;
          // addInt64@5123
          ctx.addInt64(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]);
          // get@595
          if (this.itemIndex.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]) == null) {
            // addByte@5118
            ctx.addByte(0);
            break;
          }
          // addInt@5121
          ctx.addInt(this.itemIndex.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]).length + 1);
          while (this.itemIndex.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]).length > 0) {
            if (this.itemIndex.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]).length <= 0) {
            }
            0++;
            if (this.itemIndex.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]).array[0] == null) {
              // addByte@5118
              ctx.addByte(0);
            }
            // serialize@24620
            this.itemIndex.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]).array[0].serialize(ctx);
          }
        }
      }
    }
    if (b1 && 8 != 0) {
      // addInt@5121
      ctx.addInt(this.orderUID);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg11++;
          // getInt@5133
          if (ctx.getInt() == 0) {
            var e0 = null;
            break;
          }
          ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          e0 = <none>(alloc_array([missing expr], 0));
          while (ctx.getInt() > 0) {
            reg17++;
            reg20++;
            ctx.inPos = reg20;
            // get@351
            if (ctx.input.get(ctx.inPos) == 0) {
            }
            ctx.inPos--;
            ctx.inPos = ctx.inPos;
            // doUnserialize@9575
            if (e0.length <= 0) {
              // __expand@84
              e0.__expand(0);
            }
            e0.array[0] = doUnserialize(ctx);
          }
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      // set_orders@9550
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4 != 0) {
      this.__host.isSyncingProperty = 2;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        while (ctx.getInt() > 0) {
          ctx.getInt()--;
          // getInt64@362
          ctx.inPos = ctx.inPos + 8;
          var k0 = ctx.input.getInt64(ctx.inPos);
          // getInt@5133
          if (ctx.getInt() == 0) {
            var v0 = null;
            break;
          }
          ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          v0 = <none>(alloc_array([missing expr], 0));
          while (ctx.getInt() > 0) {
            reg12++;
            reg14++;
            ctx.inPos = reg14;
            // get@351
            if (ctx.input.get(ctx.inPos) == 0) {
            }
            ctx.inPos--;
            ctx.inPos = ctx.inPos;
            // doUnserialize@24626
            if (v0.length <= 0) {
              // __expand@84
              v0.__expand(0);
            }
            v0.array[0] = doUnserialize(ctx);
          }
          // set@594
          new haxe.ds.Int64Map@156().set(k0, v0);
        }
      }
      // set_itemIndex@9553
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8 != 0) {
      this.__host.isSyncingProperty = 3;
      // getInt@5133
      // set_orderUID@9556
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 14;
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
        var uid = null;
        var it = null;
        var __v = null;
        // getInt@5133
        uid = __ctx.getInt();
        reg16++;
        __ctx.inPos = reg16;
        // get@351
        var v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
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
            // networkAllow@9530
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
        // closure : <none>@41690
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
        // deleteOrder__impl@9538
        this.deleteOrder__impl(uid, v0, onResult);
      case 2:
        var item = null;
        var qty = null;
        var maxPrice = null;
        __v = null;
        reg25++;
        __ctx.inPos = reg25;
        // get@351
        v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        // getInt@5133
        qty = __ctx.getInt();
        // getInt@5133
        maxPrice = __ctx.getInt();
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
            // networkAllow@9530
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
        // closure : <none>@41691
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
        // orderBuy__impl@9539
        orderBuy__impl(this, v0, qty, maxPrice, onResult);
      case 3:
        it = null;
        qty = null;
        var unitPrice = null;
        __v = null;
        reg25++;
        __ctx.inPos = reg25;
        // get@351
        v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        // getInt@5133
        qty = __ctx.getInt();
        // getInt@5133
        unitPrice = __ctx.getInt();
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
            // networkAllow@9530
          }
        }
        if (!this.networkAllow(1, 3, this.__host.get_rpcClient().ownerObject)) {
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
        // closure : <none>@41692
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
        // orderSell__impl@9541
        orderSell__impl(this, v0, qty, unitPrice, onResult);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    alloc_array([missing expr], 2)[1] = PStruct("st.ItemBase");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = PStruct("st.ItemBase");
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = PStruct("st.ItemBase");
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = [unknown enum variant];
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
        return "orders";
        return "itemIndex";
        return "orderUID";
        return "deleteOrder";
        return "orderBuy";
        return "orderSell";
    }
  }
}

class st.$MarketOrder extends hl.Class {
  var __variants: hl.types.ArrayObj;
  var __clid: Int;

  dynamic function __constructor__(qty: Int, price: Int, timeout: Int, corpo: other, player: st.Corpo, _: st.Player) {
    this.uid = uid;
    this.qty = qty;
    this.unitPrice = price;
    this.timeout = timeout;
    this.corpo = corpo;
    this.player = player;
  }

  dynamic function getMultiSchema(): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$MarketOrder.__variants.length > 0) {
      if (st.$MarketOrder.__variants.length <= 0) {
        var v = null;
      }
      v = st.$MarketOrder.__variants.array[0];
      0++;
      // createEmptyInstance@16346
      var sv = createEmptyInstance(v).getSerializeSchema(true);
      // getClassName@15770
      // push@64
      // alloc_array@333
      // <none>@334
      while (sv.fieldsTypes.length > 0) {
        if (sv.fieldsTypes.length <= 0) {
          var t = null;
        }
        t = sv.fieldsTypes.array[0];
        var i = 0;
        i++;
        if (sv.fieldsNames.length <= i) {
        }
        // push@64
      }
      // push@64
    }
    return s;
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.MarketOrder");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$MarketOrder.__variants.length <= clid) {
      null;
    } else {
      st.$MarketOrder.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }
}

class st.$Marketplace extends hl.Class {
  var __clid: Int;

  dynamic function doSerialize(__this: st.Marketplace) {
    if (__this.orders == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.orders.length + 1);
      while (__this.orders.length > 0) {
        if (__this.orders.length <= 0) {
        }
        0++;
        if (__this.orders.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
          break;
        }
        // addInt@5121
        __ctx.addInt(__this.orders.array[0].length + 1);
        while (__this.orders.array[0].length > 0) {
          if (__this.orders.array[0].length <= 0) {
          }
          0++;
          if (__this.orders.array[0].array[0] == null) {
            // addByte@5118
            __ctx.addByte(0);
          }
          // serialize@9569
          __this.orders.array[0].array[0].serialize(__ctx);
        }
      }
    }
    if (__this.itemIndex == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_bytes@14396
      // allocGUID@59
      // keys@598
      while (__this.itemIndex.keys().hasNext()) {
        // push@98
      }
      // addInt@5121
      __ctx.addInt(reg20.length + 1);
      while (allocGUID(alloc_bytes(0), 0).length > 0) {
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]);
        // get@595
        if (__this.itemIndex.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]) == null) {
          // addByte@5118
          __ctx.addByte(0);
          break;
        }
        // addInt@5121
        __ctx.addInt(__this.itemIndex.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]).length + 1);
        while (__this.itemIndex.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]).length > 0) {
          if (__this.itemIndex.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]).length <= 0) {
          }
          0++;
          if (__this.itemIndex.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]).array[0] == null) {
            // addByte@5118
            __ctx.addByte(0);
          }
          // serialize@24620
          __this.itemIndex.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]).array[0].serialize(__ctx);
        }
      }
    }
    // addInt@5121
    __ctx.addInt(__this.orderUID);
  }

  dynamic function doUnserialize(__this: st.Marketplace) {
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg10++;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          var e0 = null;
          break;
        }
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        e0 = <none>(alloc_array([missing expr], 0));
        while (__ctx.getInt() > 0) {
          reg16++;
          reg19++;
          __ctx.inPos = reg19;
          // get@351
          if (__ctx.input.get(__ctx.inPos) == 0) {
          }
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@9575
          if (e0.length <= 0) {
            // __expand@84
            e0.__expand(0);
          }
          e0.array[0] = doUnserialize(__ctx);
        }
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    // set_orders@9550
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        var k0 = __ctx.input.getInt64(__ctx.inPos);
        // getInt@5133
        if (__ctx.getInt() == 0) {
          var v0 = null;
          break;
        }
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        v0 = <none>(alloc_array([missing expr], 0));
        while (__ctx.getInt() > 0) {
          reg11++;
          reg13++;
          __ctx.inPos = reg13;
          // get@351
          if (__ctx.input.get(__ctx.inPos) == 0) {
          }
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@24626
          if (v0.length <= 0) {
            // __expand@84
            v0.__expand(0);
          }
          v0.array[0] = doUnserialize(__ctx);
        }
        // set@594
        new haxe.ds.Int64Map@156().set(k0, v0);
      }
    }
    // set_itemIndex@9553
    // getInt@5133
    // set_orderUID@9556
  }

  dynamic function sortByPrice(o2: st.MarketOrder): Int {
    if (o2.unitPrice > o1.unitPrice) {
      return -1;
    }
    if (o1.unitPrice > o2.unitPrice) {
      return 1;
    }
    return o1.uid - o2.uid;
  }

  dynamic function __constructor__(_: ent.b.Station) {
    this.itemIndex = new haxe.ds.Int64Map@156();
    // alloc_array@333
    // <none>@334
    this.orders = <none>(alloc_array([missing expr], 0));
    // __constructor__@5334
    __constructor__(this, station);
    // getClass@15771
    if (getClass(this) == st.$Marketplace) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class st.$MarketItem extends hl.Class {
  var __variants: hl.types.ArrayObj;
  var __clid: Int;

  dynamic function __constructor__(index: st.ItemBase, _: Int) {
    this.item = item;
    this.index = index;
  }

  dynamic function getMultiSchema(): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$MarketItem.__variants.length > 0) {
      if (st.$MarketItem.__variants.length <= 0) {
        var v = null;
      }
      v = st.$MarketItem.__variants.array[0];
      0++;
      // createEmptyInstance@16346
      var sv = createEmptyInstance(v).getSerializeSchema(true);
      // getClassName@15770
      // push@64
      // alloc_array@333
      // <none>@334
      while (sv.fieldsTypes.length > 0) {
        if (sv.fieldsTypes.length <= 0) {
          var t = null;
        }
        t = sv.fieldsTypes.array[0];
        var i = 0;
        i++;
        if (sv.fieldsNames.length <= i) {
        }
        // push@64
      }
      // push@64
    }
    return s;
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.MarketItem");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$MarketItem.__variants.length <= clid) {
      null;
    } else {
      st.$MarketItem.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }
}

class st.MarketItem {
  var item: st.ItemBase;
  var index: Int;
  var price: Float;
  var volume: Float;
  var lastOrder: Float;
  var : other;
  static var __variants: hl.types.ArrayObj;
  static var __clid: Int;

  static function __constructor__(item: st.MarketItem, index: st.ItemBase, _: Int) {
    this.item = item;
    this.index = index;
  }

  static function getMultiSchema(forSave: other): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$MarketItem.__variants.length > 0) {
      if (st.$MarketItem.__variants.length <= 0) {
        var v = null;
      }
      v = st.$MarketItem.__variants.array[0];
      0++;
      // createEmptyInstance@16346
      var sv = createEmptyInstance(v).getSerializeSchema(true);
      // getClassName@15770
      // push@64
      // alloc_array@333
      // <none>@334
      while (sv.fieldsTypes.length > 0) {
        if (sv.fieldsTypes.length <= 0) {
          var t = null;
        }
        t = sv.fieldsTypes.array[0];
        var i = 0;
        i++;
        if (sv.fieldsNames.length <= i) {
        }
        // push@64
      }
      // push@64
    }
    return s;
  }

  static function doUnserialize(ctx: hxbit.Serializer): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.MarketItem");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$MarketItem.__variants.length <= clid) {
      null;
    } else {
      st.$MarketItem.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  function initSell(volume: Int, _: Int) {
    if (this.lastOrder == 0) {
      if (this.price != 0) {
      }
      this.price = price;
      this.volume = volume;
    }
  }

  function update(price: Float, volume: Int, _: Int) {
    if (this.lastOrder == 0) {
      this.price = price;
      this.volume = volume;
    } else {
      // math_exp@16702
      var alphaTime = math_exp(-time - this.lastOrder / $Const.WEEK);
      this.volume = this.volume * alphaTime + volume;
      // math_exp@16702
      var alphaPrice = 1 - math_exp(-volume / this.volume) * alphaTime;
      this.price = this.price + alphaPrice * price - this.price;
    }
    this.lastOrder = time;
  }

  function getPrice(): Float {
    return this.price / 100;
  }

  function getCLID(): Int {
    return st.$MarketItem.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // set@533
    __ctx.usedStructs.set("st.MarketItem", true);
    // getCLID@24619
    // addByte@5118
    __ctx.addByte(this.getCLID());
    var v = this.item;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    }
    // addInt@5121
    __ctx.addInt(this.index);
    // addFloat@5124
    __ctx.addFloat(this.price);
    // addFloat@5124
    __ctx.addFloat(this.volume);
    // addFloat@5124
    __ctx.addFloat(this.lastOrder);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    var schema = new hxbit.Schema@825();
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
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.item != null) {
      this.item.<field19>(mark, from);
    }
  }

  function clearReferences(_: Int) {
    if (this.item != null) {
      this.item.<field20>(mark);
    }
  }

  function unserializeInit() {}

  function unserialize(_: hxbit.Serializer) {
    reg5++;
    __ctx.inPos = reg5;
    // get@351
    var v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
      null;
    } else {
      __ctx.inPos--;
      __ctx.inPos = __ctx.inPos;
      // doUnserialize@6700
      doUnserialize(__ctx);
    };
    this.item = v0;
    // getInt@5133
    this.index = __ctx.getInt();
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    this.price = __ctx.input.getFloat(__ctx.inPos);
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    this.volume = __ctx.input.getFloat(__ctx.inPos);
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    this.lastOrder = __ctx.input.getFloat(__ctx.inPos);
  }
}

static function <none>(_: other) {
  // getOrder@9533
  var o = reg0.5.getOrder(reg0.0);
  if (o == null) {
    reg0.2(false);
    return;
  }
  // get_station@9531
  // getStorage@6714
  var store = o.corpo.getStorage(reg0.5.get_station());
  if (store != null) {
    var it = new st.ItemOrder@13414(reg0.1, null, reg0.0);
    // consume@7145
    store.consume(it, o.qty);
  }
  // store@7144
  reg0.4.storage.store(reg0.1, o.qty);
  if (reg0.5.orders.length <= reg0.3.index) {
  }
  // remove@74
  // networkSetBit@5031
  reg0.5.networkSetBit(1);
  reg0.2(true);
}

static function <none>(_: other) {
  // get_station@9531
  var station = reg0.6.get_station();
  // getBuyPriceCents@9536
  var price = reg0.6.getBuyPriceCents(reg0.0, reg0.1);
  if (price > 0) {
    if (price <= reg0.2) {
    }
  }
  if (true) {
    reg0.3(false);
    return;
  }
  var tot = 0;
  // getOrders@9534
  var orders = reg0.6.getOrders(reg0.0);
  while (orders.length > 0) {
    if (orders.length <= 0) {
      var o = null;
    }
    o = orders.array[0];
    0++;
    // indexOf@75
    if (0 > reg0.5.indexOf(o.corpo, null)) {
      reg0.3(false);
      return;
    }
    if (o.player != null) {
    }
    if (null != null) {
      if (o.player != null) {
      }
      // indexOf@75
      if (0 > reg0.5.indexOf(null, null)) {
      }
    }
    if (false) {
      reg0.3(false);
      return;
    }
    tot = tot + o.qty;
    if (reg0.1 <= tot) {
      break;
    }
  }
  if (reg0.1 > tot) {
    reg0.3(false);
    return;
  }
  // spend@6721
  // set_totalMarketBuy@6850
  var rem = reg0.1;
  var toRem = null;
  while (orders.length > 0) {
    if (orders.length <= 0) {
      o = null;
    }
    o = orders.array[0];
    0++;
    if (rem > o.qty) {
      var k = o.qty;
    }
    k = rem;
    o.qty = o.qty - k;
    rem = k - k;
    if (o.qty == 0) {
      if (toRem == null) {
        // alloc_array@333
        // <none>@334
        toRem = <none>(alloc_array([missing expr], 0));
      }
      // push@64
    }
    // getStorage@6714
    var store = o.corpo.getStorage(station);
    if (store != null) {
      var it = new st.ItemOrder@13414(reg0.0, null, o.uid);
      // consume@7145
      store.consume(it, k);
    }
    var money = o.unitPrice * 1 - $Const.MarketBuyTaxPercent / 100 * reg33;
    if (o.player != null) {
      // addMoney@6723
      o.player.selfCorpo.addMoney(money / 100, [unknown enum variant]);
    }
    if (o.player != null) {
      // set_totalMarketSell@6853
    }
    if (rem == 0) {
      break;
    }
  }
  if (toRem != null) {
    while (toRem.length > 0) {
      if (toRem.length <= 0) {
        o = null;
      }
      o = toRem.array[0];
      0++;
      // remove@74
    }
  }
  // getIndex@9537
  // get_value@15807
  switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
    case 0:
    case 1:
  }
  // update@24617
  reg0.6.getIndex(reg0.0, null).update(get_value(st.$State.CURRENT_MODE).0.state.time, price / reg0.1, reg0.1);
  // networkSetBit@5031
  reg0.6.networkSetBit(1);
  // networkSetBit@5031
  reg0.6.networkSetBit(2);
  // store@7144
  reg0.4.storage.store(reg0.0, reg0.1);
  // event@6967
  reg0.4.event(SpecialAction([unknown enum variant]));
  reg0.3(true);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  // getMinPrice@9540
  var minPrice = reg0.7.getMinPrice(reg0.0);
  if (reg0.1 > 0) {
    if (minPrice <= reg0.2 / 100) {
    }
  }
  if (minPrice == 0) {
    reg0.3(false);
    return;
  }
  reg0.3(false);
  // get_station@9531
  // getStorage@6714
  var storage = reg0.5.getStorage(reg0.7.get_station());
  if (storage != null) {
    // get_storage@6660
    // storableCount@7140
  }
  if (reg0.1 > storage.storableCount(reg0.0)) {
    reg0.3(false);
    return;
  }
  // tryConsume@7146
  if (!reg0.4.storage.tryConsume(reg0.0, reg0.1)) {
    reg0.3(false);
    return;
  }
  // spend@6721
  // getIndex@9537
  var index = reg0.7.getIndex(reg0.0, true);
  // getOrders@9534
  var orders = reg0.7.getOrders(reg0.0);
  // get_value@15807
  switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
    case 0:
    case 1:
  }
  var now = get_value(st.$State.CURRENT_MODE).0.state.time;
  var timeout = now + $Const.MarkerOrderTimeoutDays * $Const.DAY;
  // set_orderUID@9556
  var uid = reg0.7.set_orderUID(reg0.7.orderUID + 1);
  // closure : sortByPrice@9578
  if ((o1: st.MarketOrder, o2: st.MarketOrder) -> {
    if (o2.unitPrice > o1.unitPrice) {
      return -1;
    }
    if (o1.unitPrice > o2.unitPrice) {
      return 1;
    }
    return o1.uid - o2.uid;
  } == null) {
  } else {
    // closure : <none>@41683
  }
  reg0.3(true);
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

