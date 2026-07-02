// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.Sector extends st.State {
  var id: other;
  var quadrant: st.Quadrant;
  var systems: hxbit.ArrayProxyData;
  var nears: hxbit.ArrayProxyData;
  var inf: other;
  static var __clid: Int;

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.Sector) {
    // addInt64@5123
    __ctx.addInt64(__this.id);
    if (__this.quadrant == null) {
    } else {
      if (__this.quadrant. == null) {
        __this.quadrant. = __this.quadrant;
      }
    }
    __ctx.input(__this.quadrant);
    if (__this.systems == null) {
    }
    if (__this.systems.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.systems.array.length + 1);
      while (__this.systems.array.length > 0) {
        if (__this.systems.array.length <= 0) {
        }
        0++;
        if (__this.systems.array.array[0] == null) {
        }
        if (__this.systems.array.array[0]. == null) {
          __this.systems.array.array[0]. = __this.systems.array.array[0];
        }
        __ctx.input(__this.systems.array.array[0]);
      }
    }
    if (__this.nears == null) {
    }
    if (__this.nears.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.nears.array.length + 1);
      while (__this.nears.array.length > 0) {
        if (__this.nears.array.length <= 0) {
        }
        0++;
        if (__this.nears.array.array[0] == null) {
        }
        if (__this.nears.array.array[0]. == null) {
          __this.nears.array.array[0]. = __this.nears.array.array[0];
        }
        __ctx.input(__this.nears.array.array[0]);
      }
    }
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.Sector) {
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    // set_id@11658
    // set_quadrant@11661
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg17++;
        var e0 = __ctx.usedStructs(ent.$System, ent.$System.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_systems@11664
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg17++;
        e0 = __ctx.usedStructs(st.$Sector, st.$Sector.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_nears@11667
  }

  static function __constructor__(id: st.Sector, q: other, key: st.Quadrant, _: haxe.io.Bytes) {
    // set_id@11658
    // set_quadrant@11661
    // set_databaseKey@5026
    // addSector@11677
    this.quadrant.addSector(this);
    // closure : <none>@41806
    if ((s1: st.Sector, s2: st.Sector) -> {
      while ($Data.sector.all.length > 0) {
        reg8++;
        if ($Data.sector.all.length <= 0) {
        }
        // fromKind@1024
        if (fromKind($Data.sector.all.array[0].id) == s1.id) {
          break;
        }
        0++;
      }
      while ($Data.sector.all.length > 0) {
        reg16++;
        if ($Data.sector.all.length <= 0) {
        }
        // fromKind@1024
        if (fromKind($Data.sector.all.array[0].id) == s2.id) {
          break;
        }
        0++;
      }
      return 0 - 0;
    } == null) {
    } else {
      // closure : <none>@41807
    }
    // sort@68
    this.quadrant.sectors.array.sort((s1: st.Sector, s2: st.Sector) -> {
      while ($Data.sector.all.length > 0) {
        reg8++;
        if ($Data.sector.all.length <= 0) {
        }
        // fromKind@1024
        if (fromKind($Data.sector.all.array[0].id) == s1.id) {
          break;
        }
        0++;
      }
      while ($Data.sector.all.length > 0) {
        reg16++;
        if ($Data.sector.all.length <= 0) {
        }
        // fromKind@1024
        if (fromKind($Data.sector.all.array[0].id) == s2.id) {
          break;
        }
        0++;
      }
      return 0 - 0;
    }.<none>);
    if (this.quadrant.sectors.obj != null) {
    }
    // __constructor__@5334
    __constructor__(this, null);
    // getClass@15771
    if (getClass(this) == st.$Sector) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function initData() {
    // get@1022
    this.inf = get(this.id);
  }

  function getName(): <none> {
    return this.inf.name;
  }

  function addSystem(_: ent.System) {
    // closure capture
    <construct0>().0 = s;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41808
    // transaction@5082
    this.transaction((_: other) -> {
      // push@64
      if (reg0.1.systems.obj != null) {
      }
    }, null);
  }

  function isWorldState(): Bool {
    return true;
  }

  function hasTransaction(): Bool {
    return true;
  }

  function getCLID(): Int {
    return st.$Sector.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@11726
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
    schema.isFinal = isClassFinal(st.$Sector.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (this.quadrant != null) {
      // markReferences@11682
      this.quadrant.markReferences(mark, from);
    }
    if (this.systems != null) {
      if (this.systems == null) {
      }
      while (this.systems.array.length > 0) {
        reg5++;
        if (this.systems.array.length <= 0) {
          var __val = null;
        }
        __val = this.systems.array.array[0];
        if (__val != null) {
          // markReferences@5561
          __val.markReferences(mark, from);
        }
      }
    }
    if (this.nears != null) {
      if (this.nears == null) {
      }
      while (this.nears.array.length > 0) {
        reg5++;
        if (this.nears.array.length <= 0) {
          __val = null;
        }
        __val = this.nears.array.array[0];
        if (__val != null) {
          // markReferences@11653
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
    if (this.quadrant != null) {
      if (this.quadrant.__mark && -2147483648 != 0) {
        // set_quadrant@11661
      } else {
        // clearReferences@11683
        this.quadrant.clearReferences(mark);
      }
    }
    var __arr = this.systems;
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
          // clearReferences@5562
          __val.clearReferences(mark);
        }
      }
    }
    __arr = this.nears;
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
          // clearReferences@11654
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
    // set_systems@11664
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_nears@11667
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@11727
    doUnserialize(__ctx, this);
  }

  function __net_mark_id(_: other): other {
    if (this.id != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    return v;
  }

  function set_id(_: other): other {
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

  function __net_mark_quadrant(_: st.Quadrant): st.Quadrant {
    if (this.quadrant != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    return v;
  }

  function set_quadrant(_: st.Quadrant): st.Quadrant {
    if (this.quadrant != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    this.quadrant = v;
    return v;
  }

  function get_networkPropQuadrant(): Int {
    return 2;
  }

  function __net_mark_systems(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.systems != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 3);
      }
    }
    return v;
  }

  function set_systems(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.systems != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 3);
      }
    }
    this.systems = v;
    return v;
  }

  function get_networkPropSystems(): Int {
    return 3;
  }

  function __net_mark_nears(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.nears != v) {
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

  function set_nears(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.nears != v) {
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
    this.nears = v;
    return v;
  }

  function get_networkPropNears(): Int {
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
      // addInt64@5123
      ctx.addInt64(this.id);
    }
    if (b1 && 4 != 0) {
      if (this.quadrant == null) {
      } else {
        if (this.quadrant. == null) {
          this.quadrant. = this.quadrant;
        }
      }
      ctx.input(this.quadrant);
    }
    if (b1 && 8 != 0) {
      if (this.systems == null) {
      }
      if (this.systems.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.systems.array.length + 1);
        while (this.systems.array.length > 0) {
          if (this.systems.array.length <= 0) {
          }
          0++;
          if (this.systems.array.array[0] == null) {
          }
          if (this.systems.array.array[0]. == null) {
            this.systems.array.array[0]. = this.systems.array.array[0];
          }
          ctx.input(this.systems.array.array[0]);
        }
      }
    }
    if (b1 && 16 != 0) {
      if (this.nears == null) {
      }
      if (this.nears.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.nears.array.length + 1);
        while (this.nears.array.length > 0) {
          if (this.nears.array.length <= 0) {
          }
          0++;
          if (this.nears.array.array[0] == null) {
          }
          if (this.nears.array.array[0]. == null) {
            this.nears.array.array[0]. = this.nears.array.array[0];
          }
          ctx.input(this.nears.array.array[0]);
        }
      }
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      // getInt64@362
      ctx.inPos = ctx.inPos + 8;
      var v1 = ctx.input.getInt64(ctx.inPos);
      // set_id@11658
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4 != 0) {
      this.__host.isSyncingProperty = 2;
      // set_quadrant@11661
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8 != 0) {
      this.__host.isSyncingProperty = 3;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg18++;
          var e0 = ctx.usedStructs(ent.$System, ent.$System.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_systems@11664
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
          reg18++;
          e0 = ctx.usedStructs(st.$Sector, st.$Sector.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_nears@11667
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
    // set_systems@11664
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_nears@11667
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
        return "quadrant";
        return "systems";
        return "nears";
    }
  }
}

class st.$Sector extends hl.Class {
  var __clid: Int;

  dynamic function doSerialize(__this: st.Sector) {
    // addInt64@5123
    __ctx.addInt64(__this.id);
    if (__this.quadrant == null) {
    } else {
      if (__this.quadrant. == null) {
        __this.quadrant. = __this.quadrant;
      }
    }
    __ctx.input(__this.quadrant);
    if (__this.systems == null) {
    }
    if (__this.systems.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.systems.array.length + 1);
      while (__this.systems.array.length > 0) {
        if (__this.systems.array.length <= 0) {
        }
        0++;
        if (__this.systems.array.array[0] == null) {
        }
        if (__this.systems.array.array[0]. == null) {
          __this.systems.array.array[0]. = __this.systems.array.array[0];
        }
        __ctx.input(__this.systems.array.array[0]);
      }
    }
    if (__this.nears == null) {
    }
    if (__this.nears.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.nears.array.length + 1);
      while (__this.nears.array.length > 0) {
        if (__this.nears.array.length <= 0) {
        }
        0++;
        if (__this.nears.array.array[0] == null) {
        }
        if (__this.nears.array.array[0]. == null) {
          __this.nears.array.array[0]. = __this.nears.array.array[0];
        }
        __ctx.input(__this.nears.array.array[0]);
      }
    }
  }

  dynamic function doUnserialize(__this: st.Sector) {
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    // set_id@11658
    // set_quadrant@11661
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg17++;
        var e0 = __ctx.usedStructs(ent.$System, ent.$System.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_systems@11664
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg17++;
        e0 = __ctx.usedStructs(st.$Sector, st.$Sector.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_nears@11667
  }

  dynamic function __constructor__(q: other, key: st.Quadrant, _: haxe.io.Bytes) {
    // set_id@11658
    // set_quadrant@11661
    // set_databaseKey@5026
    // addSector@11677
    this.quadrant.addSector(this);
    // closure : <none>@41806
    if ((s1: st.Sector, s2: st.Sector) -> {
      while ($Data.sector.all.length > 0) {
        reg8++;
        if ($Data.sector.all.length <= 0) {
        }
        // fromKind@1024
        if (fromKind($Data.sector.all.array[0].id) == s1.id) {
          break;
        }
        0++;
      }
      while ($Data.sector.all.length > 0) {
        reg16++;
        if ($Data.sector.all.length <= 0) {
        }
        // fromKind@1024
        if (fromKind($Data.sector.all.array[0].id) == s2.id) {
          break;
        }
        0++;
      }
      return 0 - 0;
    } == null) {
    } else {
      // closure : <none>@41807
    }
    // sort@68
    this.quadrant.sectors.array.sort((s1: st.Sector, s2: st.Sector) -> {
      while ($Data.sector.all.length > 0) {
        reg8++;
        if ($Data.sector.all.length <= 0) {
        }
        // fromKind@1024
        if (fromKind($Data.sector.all.array[0].id) == s1.id) {
          break;
        }
        0++;
      }
      while ($Data.sector.all.length > 0) {
        reg16++;
        if ($Data.sector.all.length <= 0) {
        }
        // fromKind@1024
        if (fromKind($Data.sector.all.array[0].id) == s2.id) {
          break;
        }
        0++;
      }
      return 0 - 0;
    }.<none>);
    if (this.quadrant.sectors.obj != null) {
    }
    // __constructor__@5334
    __constructor__(this, null);
    // getClass@15771
    if (getClass(this) == st.$Sector) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

static function <none>(s1: st.Sector, s2: st.Sector): Int {
  while ($Data.sector.all.length > 0) {
    reg8++;
    if ($Data.sector.all.length <= 0) {
    }
    // fromKind@1024
    if (fromKind($Data.sector.all.array[0].id) == s1.id) {
      break;
    }
    0++;
  }
  while ($Data.sector.all.length > 0) {
    reg16++;
    if ($Data.sector.all.length <= 0) {
    }
    // fromKind@1024
    if (fromKind($Data.sector.all.array[0].id) == s2.id) {
      break;
    }
    0++;
  }
  return 0 - 0;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  // push@64
  if (reg0.1.systems.obj != null) {
  }
}

