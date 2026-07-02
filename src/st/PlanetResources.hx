// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.PlanetResources extends st.State {
  var staticChunks: hxbit.ArrayProxyData;
  var dynamicChunks: hxbit.ArrayProxyData;
  var count: Int;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.PlanetResources) {
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg10++;
        var e0 = __ctx.usedStructs(st.$ResourceStaticChunk, st.$ResourceStaticChunk.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_staticChunks@11244
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg10++;
        e0 = __ctx.usedStructs(st.$ResourceDynamicChunk, st.$ResourceDynamicChunk.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_dynamicChunks@11247
    // getInt@5133
    // set_count@11250
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.PlanetResources) {
    if (__this.staticChunks == null) {
    }
    if (__this.staticChunks.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.staticChunks.array.length + 1);
      while (__this.staticChunks.array.length > 0) {
        if (__this.staticChunks.array.length <= 0) {
        }
        0++;
        if (__this.staticChunks.array.array[0] == null) {
        }
        if (__this.staticChunks.array.array[0]. == null) {
          __this.staticChunks.array.array[0]. = __this.staticChunks.array.array[0];
        }
        __ctx.input(__this.staticChunks.array.array[0]);
      }
    }
    if (__this.dynamicChunks == null) {
    }
    if (__this.dynamicChunks.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.dynamicChunks.array.length + 1);
      while (__this.dynamicChunks.array.length > 0) {
        if (__this.dynamicChunks.array.length <= 0) {
        }
        0++;
        if (__this.dynamicChunks.array.array[0] == null) {
        }
        if (__this.dynamicChunks.array.array[0]. == null) {
          __this.dynamicChunks.array.array[0]. = __this.dynamicChunks.array.array[0];
        }
        __ctx.input(__this.dynamicChunks.array.array[0]);
      }
    }
    // addInt@5121
    __ctx.addInt(__this.count);
  }

  static function __constructor__(parent: st.PlanetResources, initialCount: shiro.db.State, _: Int) {
    // __constructor__@5334
    __constructor__(this, parent);
    // resize@11224
    this.resize(initialCount);
    // getClass@15771
    if (getClass(this) == st.$PlanetResources) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function get_manager(): st.PlanetResourceManager {
    // check@14
    if (st.$PlanetResourceManager.check(this.parentState)) {
    }
    return null;
  }

  function isWorldState(): Bool {
    return true;
  }

  function get_slotCount(): Int {
    return this.count;
  }

  function resize(_: Int) {
    // math_ceil@621
    var numStaticChunks = math_ceil(newCount / 128);
    // math_ceil@621
    var numDynamicChunks = math_ceil(newCount / 128);
    if (this.staticChunks != null) {
      if (numStaticChunks <= this.staticChunks.array.length) {
      }
    }
    if (numDynamicChunks > this.dynamicChunks.array.length) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/st/PlanetResources.hx";
      new dynobj@10325()["lineNumber"] = 30;
      new dynobj@10325()["className"] = "st.PlanetResources";
      new dynobj@10325()["methodName"] = "resize";
      trace("Allocating " + numStaticChunks + " resource chunks (capacity " + 128 + "; mem " + reg8 * 128 * 24 + numDynamicChunks * 128 * 24 + "b)");
    }
    if (this.staticChunks == null) {
      // alloc_array@333
      // <none>@334
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_staticChunks@11244
    }
    var prevStaticLen = this.staticChunks.array.length;
    if (this.staticChunks.obj != null) {
    }
    // resize@83
    this.staticChunks.array.resize(reg8);
    while (this.staticChunks.array.length > prevStaticLen) {
      var i = prevStaticLen;
      i++;
      if (this.staticChunks.array.length <= i) {
        // __expand@84
        this.staticChunks.array.__expand(i);
      }
      this.staticChunks.array.array[i] = new st.ResourceStaticChunk@3477(this);
      if (this.staticChunks.obj != null) {
      }
    }
    if (this.dynamicChunks == null) {
      // alloc_array@333
      // <none>@334
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_dynamicChunks@11247
    }
    var prevDynamicLen = this.dynamicChunks.array.length;
    if (this.dynamicChunks.obj != null) {
    }
    // resize@83
    this.dynamicChunks.array.resize(numDynamicChunks);
    while (this.dynamicChunks.array.length > prevDynamicLen) {
      i = prevDynamicLen;
      i++;
      if (this.dynamicChunks.array.length <= i) {
        // __expand@84
        this.dynamicChunks.array.__expand(i);
      }
      this.dynamicChunks.array.array[i] = new st.ResourceDynamicChunk@3480(this);
      if (this.dynamicChunks.obj != null) {
      }
    }
    // set_count@11250
  }

  function getEffectiveSlotCount(_: st.PlanetResourceManager): Int {
    var i = this.count - 1;
    while (0 <= i) {
      if (mgr.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= i) {
      }
      if (mgr.resources.count <= i) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + i + "; count: " + mgr.resources.count)
      }
      if (mgr.resources.staticChunks.array.length <= reg9 >> 7) {
      }
      if (0 <= reg9 && 127) {
      }
      if (128 <= reg9 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var res.s = mgr.resources.staticChunks.array.array[reg9 >> 7].data[reg9 && 127];
      if (mgr.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg9) {
      }
      if (mgr.resources.count <= reg9) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg9 + "; count: " + mgr.resources.count)
      }
      if (mgr.resources.dynamicChunks.array.length <= reg10 >> 7) {
      }
      if (0 <= reg10 && 127) {
      }
      if (128 <= reg10 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var res.d = mgr.resources.dynamicChunks.array.array[reg10 >> 7].data[reg10 && 127];
      if (res.s.x == 0) {
        reg10--;
      }
      break;
    }
    return reg10 + 1;
  }

  function shrinkToFit(_: st.PlanetResourceManager) {
    // getEffectiveSlotCount@11225
    // resize@11224
    this.resize(this.getEffectiveSlotCount(mgr));
  }

  function getStaticData(_: Int): other {
    if (0 <= resId) {
    }
    if (this.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + this.count)
    }
    if (this.staticChunks.array.length <= reg2 >> 7) {
    }
    if (0 <= reg2 && 127) {
    }
    if (128 <= reg2 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    return this.staticChunks.array.array[reg2 >> 7].data[reg2 && 127];
  }

  function getDynamicData(_: Int): other {
    if (0 <= resId) {
    }
    if (this.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + this.count)
    }
    if (this.dynamicChunks.array.length <= reg2 >> 7) {
    }
    if (0 <= reg2 && 127) {
    }
    if (128 <= reg2 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    return this.dynamicChunks.array.array[reg2 >> 7].data[reg2 && 127];
  }

  function resetSlot(_: Int) {
    if (0 <= resId) {
    }
    if (this.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + this.count)
    }
    var sc = if (this.staticChunks.array.length <= reg3 >> 7) {
      null;
    } else {
      this.staticChunks.array.array[reg3 >> 7];
    };
    // resetElement@17050
    sc.resetElement(reg3 && 127);
    if (0 <= reg3) {
    }
    if (this.count <= reg3) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg3 + "; count: " + this.count)
    }
    var dc = if (this.dynamicChunks.array.length <= reg3 >> 7) {
      null;
    } else {
      this.dynamicChunks.array.array[reg3 >> 7];
    };
    // resetElement@17070
    dc.resetElement(reg3 && 127);
  }

  function getStaticChunk(_: Int): st.ResourceStaticChunk {
    if (0 <= resId) {
    }
    if (this.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + this.count)
    }
    if (this.staticChunks.array.length <= reg2 >> 7) {
    }
    return this.staticChunks.array.array[reg2 >> 7];
  }

  function getDynamicChunk(_: Int): st.ResourceDynamicChunk {
    if (0 <= resId) {
    }
    if (this.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + this.count)
    }
    if (this.dynamicChunks.array.length <= reg2 >> 7) {
    }
    return this.dynamicChunks.array.array[reg2 >> 7];
  }

  function checkIndex(_: Int) {
    if (0 <= i) {
    }
    if (this.count <= i) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + i + "; count: " + this.count)
    }
  }

  function rpcSyncDynamic__impl(count: Int, maxCount: Int, miningProgress: Int, _: Float) {
    // executeLocalRPC@5060
    if (!this.executeLocalRPC(1)) {
      return;
    }
    if (0 <= rid) {
    }
    if (this.count <= rid) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + rid + "; count: " + this.count)
    }
    if (this.dynamicChunks.array.length <= reg7 >> 7) {
    }
    if (0 <= reg7 && 127) {
    }
    if (128 <= reg7 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    var d = this.dynamicChunks.array.array[reg7 >> 7].data[reg7 && 127];
    if (0 > count) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("count underflow " + count)
    }
    if (reg9 > 255) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("count overflow " + reg9)
    }
    d._count = reg9;
    if (0 > maxCount) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("maxCount underflow " + maxCount)
    }
    if (reg9 > 4095) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("maxCount overflow " + reg9)
    }
    d._maxCountLow = reg9 && 255;
    d._countExtra = d._countExtra && 15 || reg9 >> 4 && 240;
    d.miningProgress = miningProgress;
  }

  function rpcDestroy__impl(_: hl.types.ArrayBytes_Int) {
    // executeLocalRPC@5060
    if (!this.executeLocalRPC(2)) {
      return;
    }
    while (rids.length > 0) {
      if (rids.length <= 0) {
        var id = 0;
      }
      id = rids.bytes[0 << 2];
      0++;
      // get_manager@11221
      // isAvailable@8057
      if (this.get_manager().isAvailable()) {
        // get_manager@11221
        // removeClientResourceById@8051
        this.get_manager().removeClientResourceById(id);
      }
      // resetSlot@11229
      this.resetSlot(id);
    }
  }

  function afterFlush(_: st.PlanetResourceManager) {
    if (this.staticChunks == null) {
    }
    while (this.staticChunks.array.length > 0) {
      reg7++;
      if (this.staticChunks.array.length <= 0) {
        var c = null;
      }
      c = this.staticChunks.array.array[0];
      // setDataModified@5032
      c.setDataModified();
      // networkSetBit@5031
      c.networkSetBit(1);
    }
    if (this.dynamicChunks == null) {
    }
    while (this.dynamicChunks.array.length > 0) {
      reg7++;
      if (this.dynamicChunks.array.length <= 0) {
        c = null;
      }
      c = this.dynamicChunks.array.array[0];
      // setDataModified@5032
      c.setDataModified();
      // networkSetBit@5031
      c.networkSetBit(1);
    }
    if (mgr != null) {
    }
    // rpcAfterFlush@11255
    this.rpcAfterFlush(null);
  }

  function rpcAfterFlush__impl(_: other) {
    // executeLocalRPC@5060
    if (!this.executeLocalRPC(3)) {
      return;
    }
    // resolve@23394
    mgr = resolve(mgr);
    mgr.pendingClientResourceRebuild = true;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (null == null) {
    } else {
      // closure : <none>@25149
    }
    // getWindow@13701
    var win = get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.ship.$ResourceRadar, null.<none>);
    if (win != null) {
      if (win != null) {
        if (win.parent != null) {
          win.parent.visible(win);
        }
      }
    }
  }

  function getCLID(): Int {
    return st.$PlanetResources.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@11262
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
    schema.isFinal = isClassFinal(st.$PlanetResources.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (this.staticChunks != null) {
      if (this.staticChunks == null) {
      }
      while (this.staticChunks.array.length > 0) {
        reg5++;
        if (this.staticChunks.array.length <= 0) {
          var __val = null;
        }
        __val = this.staticChunks.array.array[0];
        if (__val != null) {
          // markReferences@17054
          __val.markReferences(mark, from);
        }
      }
    }
    if (this.dynamicChunks != null) {
      if (this.dynamicChunks == null) {
      }
      while (this.dynamicChunks.array.length > 0) {
        reg5++;
        if (this.dynamicChunks.array.length <= 0) {
          __val = null;
        }
        __val = this.dynamicChunks.array.array[0];
        if (__val != null) {
          // markReferences@17074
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
    var __arr = this.staticChunks;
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
          // clearReferences@17055
          __val.clearReferences(mark);
        }
      }
    }
    __arr = this.dynamicChunks;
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
          // clearReferences@17075
          __val.clearReferences(mark);
        }
      }
    }
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@11263
    doUnserialize(__ctx, this);
  }

  function __net_mark_staticChunks(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.staticChunks != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 1);
      }
    }
    return v;
  }

  function set_staticChunks(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.staticChunks != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 1);
      }
    }
    this.staticChunks = v;
    return v;
  }

  function get_networkPropStaticChunks(): Int {
    return 1;
  }

  function __net_mark_dynamicChunks(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.dynamicChunks != v) {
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

  function set_dynamicChunks(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.dynamicChunks != v) {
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
    this.dynamicChunks = v;
    return v;
  }

  function get_networkPropDynamicChunks(): Int {
    return 2;
  }

  function __net_mark_count(_: Int): Int {
    if (this.count != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    return v;
  }

  function set_count(_: Int): Int {
    if (this.count != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    this.count = v;
    return v;
  }

  function get_networkPropCount(): Int {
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

  function rpcSyncDynamic(count: Int, maxCount: Int, miningProgress: Int, _: Float) {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 1);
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
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null)) {
            continue;
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(rid);
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(count);
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(maxCount);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(miningProgress);
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null));
        }
        return;
      }
    }
    // rpcSyncDynamic__impl@11233
    rpcSyncDynamic__impl(this, rid, count, maxCount, miningProgress);
  }

  function rpcDestroy(_: hl.types.ArrayBytes_Int) {
    if (this.__host != null) {
      if (this.__host.isAuth) {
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
          if (rids == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
            break;
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(rids.length + 1);
          while (rids.length > 0) {
            if (rids.length <= 0) {
            }
            0++;
            // addInt@5121
            this.__host.clients.array[0].ctx.addInt(rids.bytes[0 << 2]);
          }
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, null));
        }
        return;
      }
    }
    // rpcDestroy__impl@11234
    this.rpcDestroy__impl(rids);
  }

  function rpcAfterFlush(_: other) {
    if (this.__host != null) {
      if (this.__host.isAuth) {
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
          // addInt64@5123
          this.__host.clients.array[0].ctx.addInt64(mgr);
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, null));
        }
        return;
      }
    }
    // rpcAfterFlush__impl@11236
    this.rpcAfterFlush__impl(mgr);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
    if (b1 && 2 != 0) {
      if (this.staticChunks == null) {
      }
      if (this.staticChunks.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.staticChunks.array.length + 1);
        while (this.staticChunks.array.length > 0) {
          if (this.staticChunks.array.length <= 0) {
          }
          0++;
          if (this.staticChunks.array.array[0] == null) {
          }
          if (this.staticChunks.array.array[0]. == null) {
            this.staticChunks.array.array[0]. = this.staticChunks.array.array[0];
          }
          ctx.input(this.staticChunks.array.array[0]);
        }
      }
    }
    if (b1 && 4 != 0) {
      if (this.dynamicChunks == null) {
      }
      if (this.dynamicChunks.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.dynamicChunks.array.length + 1);
        while (this.dynamicChunks.array.length > 0) {
          if (this.dynamicChunks.array.length <= 0) {
          }
          0++;
          if (this.dynamicChunks.array.array[0] == null) {
          }
          if (this.dynamicChunks.array.array[0]. == null) {
            this.dynamicChunks.array.array[0]. = this.dynamicChunks.array.array[0];
          }
          ctx.input(this.dynamicChunks.array.array[0]);
        }
      }
    }
    if (b1 && 8 != 0) {
      // addInt@5121
      ctx.addInt(this.count);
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
          var e0 = ctx.usedStructs(st.$ResourceStaticChunk, st.$ResourceStaticChunk.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_staticChunks@11244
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
          e0 = ctx.usedStructs(st.$ResourceDynamicChunk, st.$ResourceDynamicChunk.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_dynamicChunks@11247
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8 != 0) {
      this.__host.isSyncingProperty = 3;
      // getInt@5133
      // set_count@11250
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
        var rid = null;
        var count = null;
        var maxCount = null;
        var miningProgress = null;
        // getInt@5133
        rid = __ctx.getInt();
        // getInt@5133
        count = __ctx.getInt();
        // getInt@5133
        maxCount = __ctx.getInt();
        // getFloat@358
        miningProgress = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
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
        // rpcSyncDynamic__impl@11233
        rpcSyncDynamic__impl(this, rid, count, maxCount, miningProgress);
      case 2:
        var rids = null;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          rids = null;
        } else {
          __ctx.getInt()--;
          // alloc_bytes@14396
          // allocI32@53
          rids = allocI32(alloc_bytes(0), 0);
          while (__ctx.getInt() > 0) {
            reg15++;
            // getInt@5133
            var e0 = __ctx.getInt();
            if (rids.length <= 0) {
              // __expand@332
              rids.__expand(0);
            }
            rids.bytes[0 << 2] = e0;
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
            return false;
          }
        }
        // rpcDestroy__impl@11234
        this.rpcDestroy__impl(rids);
      case 3:
        var mgr = null;
        // getInt64@362
        var v0 = __ctx.input.getInt64(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 8;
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
        // rpcAfterFlush__impl@11236
        this.rpcAfterFlush__impl(v0);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = [unknown enum variant];
    alloc_array([missing expr], 4)[1] = [unknown enum variant];
    alloc_array([missing expr], 4)[2] = [unknown enum variant];
    alloc_array([missing expr], 4)[3] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PArray([unknown enum variant]);
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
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
        return "staticChunks";
        return "dynamicChunks";
        return "count";
        return "rpcSyncDynamic";
        return "rpcDestroy";
        return "rpcAfterFlush";
    }
  }
}

class st.$PlanetResources extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: st.PlanetResources) {
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg10++;
        var e0 = __ctx.usedStructs(st.$ResourceStaticChunk, st.$ResourceStaticChunk.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_staticChunks@11244
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg10++;
        e0 = __ctx.usedStructs(st.$ResourceDynamicChunk, st.$ResourceDynamicChunk.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_dynamicChunks@11247
    // getInt@5133
    // set_count@11250
  }

  dynamic function doSerialize(__this: st.PlanetResources) {
    if (__this.staticChunks == null) {
    }
    if (__this.staticChunks.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.staticChunks.array.length + 1);
      while (__this.staticChunks.array.length > 0) {
        if (__this.staticChunks.array.length <= 0) {
        }
        0++;
        if (__this.staticChunks.array.array[0] == null) {
        }
        if (__this.staticChunks.array.array[0]. == null) {
          __this.staticChunks.array.array[0]. = __this.staticChunks.array.array[0];
        }
        __ctx.input(__this.staticChunks.array.array[0]);
      }
    }
    if (__this.dynamicChunks == null) {
    }
    if (__this.dynamicChunks.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.dynamicChunks.array.length + 1);
      while (__this.dynamicChunks.array.length > 0) {
        if (__this.dynamicChunks.array.length <= 0) {
        }
        0++;
        if (__this.dynamicChunks.array.array[0] == null) {
        }
        if (__this.dynamicChunks.array.array[0]. == null) {
          __this.dynamicChunks.array.array[0]. = __this.dynamicChunks.array.array[0];
        }
        __ctx.input(__this.dynamicChunks.array.array[0]);
      }
    }
    // addInt@5121
    __ctx.addInt(__this.count);
  }

  dynamic function __constructor__(initialCount: shiro.db.State, _: Int) {
    // __constructor__@5334
    __constructor__(this, parent);
    // resize@11224
    this.resize(initialCount);
    // getClass@15771
    if (getClass(this) == st.$PlanetResources) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class st.$ResourceStaticChunk extends hl.Class {
  var CAPACITY_BITS: Int;
  var CAPACITY: Int;
  var ELEMENT_SIZE: Int;
  var __clid: Int;

  dynamic function doUnserialize(__this: st.ResourceStaticChunk) {
    // getBytes@5143
    // set_dataBytes@17049
  }

  dynamic function __constructor__(_: st.State) {
    // __constructor__@5334
    __constructor__(this, parentState);
    // alloc@350
    // set_dataBytes@17049
    // getClass@15771
    if (getClass(this) == st.$ResourceStaticChunk) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doSerialize(__this: st.ResourceStaticChunk) {
    // addBytes@5140
    __ctx.addBytes(__this.dataBytes);
  }
}

class st.ResourceStaticChunk extends st.State {
  var dataBytes: haxe.io.Bytes;
  var data: other;
  static var CAPACITY_BITS: Int;
  static var CAPACITY: Int;
  static var ELEMENT_SIZE: Int;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.ResourceStaticChunk) {
    // getBytes@5143
    // set_dataBytes@17049
  }

  static function __constructor__(parentState: st.ResourceStaticChunk, _: st.State) {
    // __constructor__@5334
    __constructor__(this, parentState);
    // alloc@350
    // set_dataBytes@17049
    // getClass@15771
    if (getClass(this) == st.$ResourceStaticChunk) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.ResourceStaticChunk) {
    // addBytes@5140
    __ctx.addBytes(__this.dataBytes);
  }

  function get(_: Int): other {
    if (0 <= i) {
    }
    if (128 <= i) {
      // thrown@23
      throw thrown("OOB")
    }
    return this.data[i];
  }

  function isWorldState(): Bool {
    return true;
  }

  function set_dataBytes(_: haxe.io.Bytes): haxe.io.Bytes {
    if (this.dataBytes != b) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    this.dataBytes = b;
    this.data = b.b;
    return b;
  }

  function resetElement(_: Int) {
    // fill@354
    this.dataBytes.fill(i * 24, 24, 0);
  }

  function getCLID(): Int {
    return st.$ResourceStaticChunk.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@17064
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
    schema.isFinal = isClassFinal(st.$ResourceStaticChunk.__clid);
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
    // doUnserialize@17065
    doUnserialize(__ctx, this);
  }

  function __net_mark_dataBytes(_: haxe.io.Bytes): haxe.io.Bytes {
    if (this.dataBytes != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    return v;
  }

  function get_networkPropDataBytes(): Int {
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
      // addBytes@5140
      ctx.addBytes(this.dataBytes);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      // getBytes@5143
      // set_dataBytes@17049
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
      return "dataBytes";
    }
    return null;
  }
}

class st.$ResourceDynamicChunk extends hl.Class {
  var CAPACITY_BITS: Int;
  var CAPACITY: Int;
  var ELEMENT_SIZE: Int;
  var __clid: Int;

  dynamic function doSerialize(__this: st.ResourceDynamicChunk) {
    // addBytes@5140
    __ctx.addBytes(__this.dataBytes);
  }

  dynamic function doUnserialize(__this: st.ResourceDynamicChunk) {
    // getBytes@5143
    // set_dataBytes@17069
  }

  dynamic function __constructor__(_: st.State) {
    // __constructor__@5334
    __constructor__(this, parentState);
    // alloc@350
    // set_dataBytes@17069
    // getClass@15771
    if (getClass(this) == st.$ResourceDynamicChunk) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class st.ResourceDynamicChunk extends st.State {
  var dataBytes: haxe.io.Bytes;
  var data: other;
  static var CAPACITY_BITS: Int;
  static var CAPACITY: Int;
  static var ELEMENT_SIZE: Int;
  static var __clid: Int;

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.ResourceDynamicChunk) {
    // addBytes@5140
    __ctx.addBytes(__this.dataBytes);
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.ResourceDynamicChunk) {
    // getBytes@5143
    // set_dataBytes@17069
  }

  static function __constructor__(parentState: st.ResourceDynamicChunk, _: st.State) {
    // __constructor__@5334
    __constructor__(this, parentState);
    // alloc@350
    // set_dataBytes@17069
    // getClass@15771
    if (getClass(this) == st.$ResourceDynamicChunk) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function isWorldState(): Bool {
    return true;
  }

  function get(_: Int): other {
    if (0 <= i) {
    }
    if (128 <= i) {
      // thrown@23
      throw thrown("OOB")
    }
    return this.data[i];
  }

  function set_dataBytes(_: haxe.io.Bytes): haxe.io.Bytes {
    if (this.dataBytes != b) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    this.dataBytes = b;
    this.data = b.b;
    return b;
  }

  function resetElement(_: Int) {
    // fill@354
    this.dataBytes.fill(i * 24, 24, 0);
  }

  function getCLID(): Int {
    return st.$ResourceDynamicChunk.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@17084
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
    schema.isFinal = isClassFinal(st.$ResourceDynamicChunk.__clid);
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
    // doUnserialize@17085
    doUnserialize(__ctx, this);
  }

  function __net_mark_dataBytes(_: haxe.io.Bytes): haxe.io.Bytes {
    if (this.dataBytes != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    return v;
  }

  function get_networkPropDataBytes(): Int {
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
      // addBytes@5140
      ctx.addBytes(this.dataBytes);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      // getBytes@5143
      // set_dataBytes@17069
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
      return "dataBytes";
    }
    return null;
  }
}

class st.ResourceDynamicData {
  var _count: other;
  var _maxCountLow: other;
  var secondaryMined: other;
  var _countExtra: other;
  var miningProgress: other;
  var lastMining: Int;
  var locateTimeout: Int;
  var _unused2: Int;
  var _unused3: Int;
  static var SIZE: Int;

  function get_count(): Int {
    return this._count;
  }

  function set_count(_: Int): Int {
    if (0 > v) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("count underflow " + v)
    }
    if (reg2 > 255) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("count overflow " + reg2)
    }
    this._count = reg2;
    return reg2;
  }

  function get_maxCount(): Int {
    return this._maxCountLow || this._countExtra << 4 && 3840;
  }

  function set_maxCount(_: Int): Int {
    if (0 > v) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("maxCount underflow " + v)
    }
    if (reg2 > 4095) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("maxCount overflow " + reg2)
    }
    this._maxCountLow = reg2 && 255;
    this._countExtra = this._countExtra && 15 || reg2 >> 4 && 240;
    return reg2;
  }
}

class st.ResourceStaticData {
  var guidIndex: other;
  var asteroidIndex: other;
  var x: other;
  var y: other;
  var z: other;
  var parentIdPlusOne: other;
  var _unused1: other;
  var _unused2: Int;
  static var SIZE: Int;

  function getPos(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x, this.y, this.z);
  }

  function get_parentId(): Int {
    return this.parentIdPlusOne - 1;
  }

  function set_parentId(_: Int): Int {
    if (0 > id) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Parent ID underflow " + id)
    }
    if (reg2 > 65534) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Parent ID overflow " + reg2)
    }
    this.parentIdPlusOne = reg2 + 1;
    return reg2;
  }
}

