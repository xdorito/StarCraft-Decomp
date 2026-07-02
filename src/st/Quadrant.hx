// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.Quadrant extends st.State {
  var id: <none>;
  var sectors: hxbit.ArrayProxyData;
  var globals: st.QuadrantGlobals;
  var rankings: hxbit.ArrayProxyData;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.Quadrant) {
    // getString@5142
    // set_id@11687
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg11++;
        var e0 = __ctx.usedStructs(st.$Sector, st.$Sector.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_sectors@11690
    // set_globals@11693
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg11++;
        e0 = __ctx.usedStructs(st.$CorpoRanking, st.$CorpoRanking.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_rankings@11696
  }

  static function toName(id: <none>): <none> {
    // charAt@2
    // toUpperCase@0
    // substr@8
    // __add__@21
    return id.charAt(0).toUpperCase() + id.substr(1, null);
  }

  static function __constructor__(id: st.Quadrant, _: <none>) {
    // set_id@11687
    // ofString@368
    // set_databaseKey@5026
    // __constructor__@5334
    __constructor__(this, null);
    // set_globals@11693
    // push@64
    if (this.rankings.obj != null) {
    }
    // getClass@15771
    if (getClass(this) == st.$Quadrant) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.Quadrant) {
    // addString@5139
    __ctx.addString(__this.id);
    if (__this.sectors == null) {
    }
    if (__this.sectors.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.sectors.array.length + 1);
      while (__this.sectors.array.length > 0) {
        if (__this.sectors.array.length <= 0) {
        }
        0++;
        if (__this.sectors.array.array[0] == null) {
        }
        if (__this.sectors.array.array[0]. == null) {
          __this.sectors.array.array[0]. = __this.sectors.array.array[0];
        }
        __ctx.input(__this.sectors.array.array[0]);
      }
    }
    if (__this.globals == null) {
    } else {
      if (__this.globals. == null) {
        __this.globals. = __this.globals;
      }
    }
    __ctx.input(__this.globals);
    if (__this.rankings == null) {
    }
    if (__this.rankings.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.rankings.array.length + 1);
      while (__this.rankings.array.length > 0) {
        if (__this.rankings.array.length <= 0) {
        }
        0++;
        if (__this.rankings.array.array[0] == null) {
        }
        if (__this.rankings.array.array[0]. == null) {
          __this.rankings.array.array[0]. = __this.rankings.array.array[0];
        }
        __ctx.input(__this.rankings.array.array[0]);
      }
    }
  }

  function getName(): <none> {
    // toName@11722
    return toName(this.id);
  }

  function patch(_: Function) {
    // patch@5077
    this.patch(afterInit);
    if (this.rankings.array.length == 0) {
      // closure : <none>@41804
      // transaction@5082
      this.transaction(this.<none>, null);
    }
  }

  function addSector(_: st.Sector) {
    // closure capture
    <construct0>().0 = s;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41805
    // transaction@5082
    this.transaction((_: other) -> {
      // push@64
      if (reg0.1.sectors.obj != null) {
      }
    }, null);
  }

  function hasTransaction(): Bool {
    return true;
  }

  function getCLID(): Int {
    return st.$Quadrant.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@11723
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
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(st.$Quadrant.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (this.sectors != null) {
      if (this.sectors == null) {
      }
      while (this.sectors.array.length > 0) {
        reg5++;
        if (this.sectors.array.length <= 0) {
          var __val = null;
        }
        __val = this.sectors.array.array[0];
        if (__val != null) {
          // markReferences@11653
          __val.markReferences(mark, from);
        }
      }
    }
    if (this.globals != null) {
      // markReferences@11708
      this.globals.markReferences(mark, from);
    }
    if (this.rankings != null) {
      if (this.rankings == null) {
      }
      while (this.rankings.array.length > 0) {
        reg5++;
        if (this.rankings.array.length <= 0) {
          __val = null;
        }
        __val = this.rankings.array.array[0];
        if (__val != null) {
          // markReferences@21361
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
    var __arr = this.sectors;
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
          // clearReferences@11654
          __val.clearReferences(mark);
        }
      }
    }
    if (this.globals != null) {
      if (this.globals.__mark && -2147483648 != 0) {
        // set_globals@11693
      } else {
        // clearReferences@11709
        this.globals.clearReferences(mark);
      }
    }
    __arr = this.rankings;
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
          // clearReferences@21362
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
    // set_sectors@11690
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_rankings@11696
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@11724
    doUnserialize(__ctx, this);
  }

  function __net_mark_id(_: <none>): <none> {
    if (this.id != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    return v;
  }

  function set_id(_: <none>): <none> {
    if (this.id != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    this.id = v;
    return v;
  }

  function get_networkPropId(): Int {
    return 1;
  }

  function __net_mark_sectors(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.sectors != v) {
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

  function set_sectors(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.sectors != v) {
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
    this.sectors = v;
    return v;
  }

  function get_networkPropSectors(): Int {
    return 2;
  }

  function __net_mark_globals(_: st.QuadrantGlobals): st.QuadrantGlobals {
    if (this.globals != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    return v;
  }

  function set_globals(_: st.QuadrantGlobals): st.QuadrantGlobals {
    if (this.globals != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    this.globals = v;
    return v;
  }

  function get_networkPropGlobals(): Int {
    return 3;
  }

  function __net_mark_rankings(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.rankings != v) {
      // networkSetBit@5031
      this.networkSetBit(4);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 4);
      }
    }
    return v;
  }

  function set_rankings(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.rankings != v) {
      // networkSetBit@5031
      this.networkSetBit(4);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 4);
      }
    }
    this.rankings = v;
    return v;
  }

  function get_networkPropRankings(): Int {
    return 4;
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
      case 4:
        // networkSetBit@5031
        this.networkSetBit(4);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
    if (b1 && 2 != 0) {
      // addString@5139
      ctx.addString(this.id);
    }
    if (b1 && 4 != 0) {
      if (this.sectors == null) {
      }
      if (this.sectors.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.sectors.array.length + 1);
        while (this.sectors.array.length > 0) {
          if (this.sectors.array.length <= 0) {
          }
          0++;
          if (this.sectors.array.array[0] == null) {
          }
          if (this.sectors.array.array[0]. == null) {
            this.sectors.array.array[0]. = this.sectors.array.array[0];
          }
          ctx.input(this.sectors.array.array[0]);
        }
      }
    }
    if (b1 && 8 != 0) {
      if (this.globals == null) {
      } else {
        if (this.globals. == null) {
          this.globals. = this.globals;
        }
      }
      ctx.input(this.globals);
    }
    if (b1 && 16 != 0) {
      if (this.rankings == null) {
      }
      if (this.rankings.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.rankings.array.length + 1);
        while (this.rankings.array.length > 0) {
          if (this.rankings.array.length <= 0) {
          }
          0++;
          if (this.rankings.array.array[0] == null) {
          }
          if (this.rankings.array.array[0]. == null) {
            this.rankings.array.array[0]. = this.rankings.array.array[0];
          }
          ctx.input(this.rankings.array.array[0]);
        }
      }
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      // getString@5142
      // set_id@11687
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
          reg12++;
          var e0 = ctx.usedStructs(st.$Sector, st.$Sector.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_sectors@11690
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8 != 0) {
      this.__host.isSyncingProperty = 3;
      // set_globals@11693
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16 != 0) {
      this.__host.isSyncingProperty = 4;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg12++;
          e0 = ctx.usedStructs(st.$CorpoRanking, st.$CorpoRanking.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_rankings@11696
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 30;
    return mask;
  }

  function networkInitProxys() {
    // networkInitProxys@5014
    this.networkInitProxys();
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_sectors@11690
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_rankings@11696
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
        return "id";
        return "sectors";
        return "globals";
        return "rankings";
    }
  }
}

class st.QuadrantGlobals extends st.State {
  var savedTime: Float;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.QuadrantGlobals) {
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_savedTime@11712
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.QuadrantGlobals) {
    // addFloat@5124
    __ctx.addFloat(__this.savedTime);
  }

  static function __constructor__(q: st.QuadrantGlobals, _: shiro.db.State) {
    // __constructor__@5334
    __constructor__(this, q);
    // getClass@15771
    if (getClass(this) == st.$QuadrantGlobals) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function isCurrentServer(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // get_isQuadrantAuth@12683
    return get_value(st.$State.CURRENT_MODE).0.get_isQuadrantAuth();
  }

  function getCLID(): Int {
    return st.$QuadrantGlobals.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@11719
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5040
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(st.$QuadrantGlobals.__clid);
    return schema;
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

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5042
    this.clearReferences(mark);
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@11720
    doUnserialize(__ctx, this);
  }

  function __net_mark_savedTime(_: Float): Float {
    if (this.savedTime != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    return v;
  }

  function set_savedTime(_: Float): Float {
    if (this.savedTime != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    this.savedTime = v;
    return v;
  }

  function get_networkPropSavedTime(): Int {
    return 1;
  }

  function networkSetBitCond(_: Int) {
    if (b == 1) {
      // networkSetBit@5031
      this.networkSetBit(1);
    } else {
      // networkSetBitCond@5046
      this.networkSetBitCond(b);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
    if (b1 && 2 != 0) {
      // addFloat@5124
      ctx.addFloat(this.savedTime);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_savedTime@11712
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 2;
    return mask;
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
    if (id == 1) {
      return "savedTime";
    }
    return null;
  }
}

class st.$QuadrantGlobals extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: st.QuadrantGlobals) {
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_savedTime@11712
  }

  dynamic function doSerialize(__this: st.QuadrantGlobals) {
    // addFloat@5124
    __ctx.addFloat(__this.savedTime);
  }

  dynamic function __constructor__(_: shiro.db.State) {
    // __constructor__@5334
    __constructor__(this, q);
    // getClass@15771
    if (getClass(this) == st.$QuadrantGlobals) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class st.$Quadrant extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: st.Quadrant) {
    // getString@5142
    // set_id@11687
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg11++;
        var e0 = __ctx.usedStructs(st.$Sector, st.$Sector.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_sectors@11690
    // set_globals@11693
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg11++;
        e0 = __ctx.usedStructs(st.$CorpoRanking, st.$CorpoRanking.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_rankings@11696
  }

  dynamic function toName(): <none> {
    // charAt@2
    // toUpperCase@0
    // substr@8
    // __add__@21
    return id.charAt(0).toUpperCase() + id.substr(1, null);
  }

  dynamic function __constructor__(_: <none>) {
    // set_id@11687
    // ofString@368
    // set_databaseKey@5026
    // __constructor__@5334
    __constructor__(this, null);
    // set_globals@11693
    // push@64
    if (this.rankings.obj != null) {
    }
    // getClass@15771
    if (getClass(this) == st.$Quadrant) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doSerialize(__this: st.Quadrant) {
    // addString@5139
    __ctx.addString(__this.id);
    if (__this.sectors == null) {
    }
    if (__this.sectors.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.sectors.array.length + 1);
      while (__this.sectors.array.length > 0) {
        if (__this.sectors.array.length <= 0) {
        }
        0++;
        if (__this.sectors.array.array[0] == null) {
        }
        if (__this.sectors.array.array[0]. == null) {
          __this.sectors.array.array[0]. = __this.sectors.array.array[0];
        }
        __ctx.input(__this.sectors.array.array[0]);
      }
    }
    if (__this.globals == null) {
    } else {
      if (__this.globals. == null) {
        __this.globals. = __this.globals;
      }
    }
    __ctx.input(__this.globals);
    if (__this.rankings == null) {
    }
    if (__this.rankings.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.rankings.array.length + 1);
      while (__this.rankings.array.length > 0) {
        if (__this.rankings.array.length <= 0) {
        }
        0++;
        if (__this.rankings.array.array[0] == null) {
        }
        if (__this.rankings.array.array[0]. == null) {
          __this.rankings.array.array[0]. = __this.rankings.array.array[0];
        }
        __ctx.input(__this.rankings.array.array[0]);
      }
    }
  }
}

static function <none>(_: st.Quadrant) {
  if (reg0.rankings.array.length == 0) {
    // push@64
    if (reg0.rankings.obj != null) {
    }
  }
}

static function <none>(_: other) {
  // push@64
  if (reg0.1.sectors.obj != null) {
  }
}

