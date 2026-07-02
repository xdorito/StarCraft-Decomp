// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.$CorpoRanking extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: st.CorpoRanking) {
    // getInt@5133
    // set_tier@21366
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg10++;
        var e0 = __ctx.usedStructs(st.$Corpo, st.$Corpo.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_ranks@21369
  }

  dynamic function __constructor__(_: Int) {
    // __constructor__@5334
    __constructor__(this, null);
    // set_tier@21366
    // getClass@15771
    if (getClass(this) == st.$CorpoRanking) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doSerialize(__this: st.CorpoRanking) {
    // addInt@5121
    __ctx.addInt(__this.tier);
    if (__this.ranks == null) {
    }
    if (__this.ranks.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.ranks.array.length + 1);
      while (__this.ranks.array.length > 0) {
        if (__this.ranks.array.length <= 0) {
        }
        0++;
        if (__this.ranks.array.array[0] == null) {
        }
        if (__this.ranks.array.array[0]. == null) {
          __this.ranks.array.array[0]. = __this.ranks.array.array[0];
        }
        __ctx.input(__this.ranks.array.array[0]);
      }
    }
  }
}

class st.CorpoRanking extends st.State {
  var tier: Int;
  var ranks: hxbit.ArrayProxyData;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.CorpoRanking) {
    // getInt@5133
    // set_tier@21366
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg10++;
        var e0 = __ctx.usedStructs(st.$Corpo, st.$Corpo.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_ranks@21369
  }

  static function __constructor__(tier: st.CorpoRanking, _: Int) {
    // __constructor__@5334
    __constructor__(this, null);
    // set_tier@21366
    // getClass@15771
    if (getClass(this) == st.$CorpoRanking) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.CorpoRanking) {
    // addInt@5121
    __ctx.addInt(__this.tier);
    if (__this.ranks == null) {
    }
    if (__this.ranks.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.ranks.array.length + 1);
      while (__this.ranks.array.length > 0) {
        if (__this.ranks.array.length <= 0) {
        }
        0++;
        if (__this.ranks.array.array[0] == null) {
        }
        if (__this.ranks.array.array[0]. == null) {
          __this.ranks.array.array[0]. = __this.ranks.array.array[0];
        }
        __ctx.input(__this.ranks.array.array[0]);
      }
    }
  }

  function hasTransaction(): Bool {
    return true;
  }

  function addSort(_: st.Corpo) {
    if (c.singlePlayer != null) {
      // thrown@23
      throw thrown("assert")
    }
    if ($Const.RankingMinReput > c.reputation) {
      return;
    }
    // cleanup@21357
    this.cleanup();
    // indexOf@75
    if (0 > this.ranks.array.indexOf(c, null)) {
      // push@64
      if (this.ranks.obj != null) {
      }
    }
    // closure : <none>@41662
    if ((c1: st.Corpo, c2: st.Corpo) -> {
      return c2.reputation - c1.reputation;
    } == null) {
    } else {
      // closure : <none>@41663
    }
    // sort@68
    this.ranks.array.sort((c1: st.Corpo, c2: st.Corpo) -> {
      return c2.reputation - c1.reputation;
    }.<none>);
    if (this.ranks.obj != null) {
    }
  }

  function cleanup() {
    while (true) {
      // remove@74
      if (this.ranks.array.remove(null)) {
        if (this.ranks.obj != null) {
        }
      }
      if (!this.ranks.array.remove(null)) {
        break;
      }
    }
  }

  function getCLID(): Int {
    return st.$CorpoRanking.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@21377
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
    schema.isFinal = isClassFinal(st.$CorpoRanking.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (this.ranks != null) {
      if (this.ranks == null) {
      }
      while (this.ranks.array.length > 0) {
        reg5++;
        if (this.ranks.array.length <= 0) {
          var __val = null;
        }
        __val = this.ranks.array.array[0];
        if (__val != null) {
          // markReferences@6775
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
    var __arr = this.ranks;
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
          // clearReferences@6776
          __val.clearReferences(mark);
        }
      }
    }
  }

  function unserializeInit() {
    // unserializeInit@4996
    this.unserializeInit();
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_ranks@21369
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@21378
    doUnserialize(__ctx, this);
  }

  function __net_mark_tier(_: Int): Int {
    if (this.tier != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    return v;
  }

  function set_tier(_: Int): Int {
    if (this.tier != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    this.tier = v;
    return v;
  }

  function get_networkPropTier(): Int {
    return 1;
  }

  function __net_mark_ranks(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.ranks != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 2);
      }
    }
    return v;
  }

  function set_ranks(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.ranks != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 2);
      }
    }
    this.ranks = v;
    return v;
  }

  function get_networkPropRanks(): Int {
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

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
    if (b1 && 2 != 0) {
      // addInt@5121
      ctx.addInt(this.tier);
    }
    if (b1 && 4 != 0) {
      if (this.ranks == null) {
      }
      if (this.ranks.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.ranks.array.length + 1);
        while (this.ranks.array.length > 0) {
          if (this.ranks.array.length <= 0) {
          }
          0++;
          if (this.ranks.array.array[0] == null) {
          }
          if (this.ranks.array.array[0]. == null) {
            this.ranks.array.array[0]. = this.ranks.array.array[0];
          }
          ctx.input(this.ranks.array.array[0]);
        }
      }
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      // getInt@5133
      // set_tier@21366
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4 != 0) {
      this.__host.isSyncingProperty = 2;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg11++;
          var e0 = ctx.usedStructs(st.$Corpo, st.$Corpo.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_ranks@21369
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 6;
    return mask;
  }

  function networkInitProxys() {
    // networkInitProxys@5014
    this.networkInitProxys();
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_ranks@21369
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
        return "tier";
        return "ranks";
    }
  }
}

static function <none>(c1: st.Corpo, c2: st.Corpo): Int {
  return c2.reputation - c1.reputation;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

