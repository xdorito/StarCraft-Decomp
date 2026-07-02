// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$FTOilCistern extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(kind: ent.SpaceBase, _: <none>) {
    // __constructor__@5800
    __constructor__(this, base, kind);
    // getAttribute@5722
    // set_tank@23205
    // getClass@15771
    if (getClass(this) == ent.b.$FTOilCistern) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doUnserialize(__this: ent.b.FTOilCistern) {
    reg5++;
    __ctx.inPos = reg5;
    // get@351
    if (__ctx.input.get(__ctx.inPos) == 0) {
      // set_tank@23205
    } else {
      __ctx.inPos--;
      __ctx.inPos = __ctx.inPos;
      // doUnserialize@20116
      // set_tank@23205
    }
  }

  dynamic function doSerialize(__this: ent.b.FTOilCistern) {
    var v = __this.tank;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // serialize@20109
      v.serialize(__ctx);
    }
  }
}

class ent.b.FTOilCistern extends ent.b.BaseBuilding {
  var tank: st.FluidTank;
  static var __clid: Int;

  static function __constructor__(base: ent.b.FTOilCistern, kind: ent.SpaceBase, _: <none>) {
    // __constructor__@5800
    __constructor__(this, base, kind);
    // getAttribute@5722
    // set_tank@23205
    // getClass@15771
    if (getClass(this) == ent.b.$FTOilCistern) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.FTOilCistern) {
    reg5++;
    __ctx.inPos = reg5;
    // get@351
    if (__ctx.input.get(__ctx.inPos) == 0) {
      // set_tank@23205
    } else {
      __ctx.inPos--;
      __ctx.inPos = __ctx.inPos;
      // doUnserialize@20116
      // set_tank@23205
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.FTOilCistern) {
    var v = __this.tank;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // serialize@20109
      v.serialize(__ctx);
    }
  }

  function hasInteraction(): Bool {
    return true;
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
      // closure : <none>@28285
    }
    // getWindow@13701
    var currentWindow = get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.b.$FTOilCisternView, null.<none>);
    if (currentWindow != null) {
      if (currentWindow != null) {
        if (currentWindow.parent != null) {
          currentWindow.parent.visible(currentWindow);
        }
      }
    }
  }

  function clearTank__impl(): Bool {
    // clear@20104
    this.tank.clear();
    return true;
  }

  function transfer__impl(_: hl.types.ArrayObj) {
    while (pendings.length > 0) {
      if (pendings.length <= 0) {
        var p = null;
      }
      p = pendings.array[0];
      0++;
      if (p.ship.status.constructorIndex == 2) {
        p = p.ship.status.0;
        var pad = p.ship.status.1;
        if (pad == null) {
          return;
        }
      }
      return;
    }
    var toDistribute = 0;
    while (pendings.length > 0) {
      if (pendings.length <= 0) {
        p = null;
      }
      p = pendings.array[0];
      0++;
      if (p.amount > 0) {
        // chargeFTL@10615
        p.ship.systems.chargeFTL(p.amount);
      }
      if (0 > p.amount) {
        // consumeFTL@10616
      }
      toDistribute = toDistribute - p.amount;
    }
    if (toDistribute > 0) {
      // check@14
      if (ent.$SpaceBase.check(this.parentState)) {
      }
      // storeFluid@17182
      null.storeFluid("FToiL", toDistribute);
    } else {
      if (0 > toDistribute) {
        // check@14
        if (ent.$SpaceBase.check(this.parentState)) {
        }
        // consumeFluid@17181
      }
    }
  }

  function adminFillTank__impl(_: other): Bool {
    factor = if (factor == null) {
      1;
    } else {
      factor;
    };
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // store@20102
    this.tank.store("FToiL", this.tank.capacity * factor);
    return true;
  }

  function getCLID(): Int {
    return ent.b.$FTOilCistern.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5777
    this.serialize(__ctx);
    // doSerialize@23217
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5778
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.b.$FTOilCistern.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5779
    this.markReferences(mark, from);
    if (this.tank != null) {
      // markReferences@20111
      this.tank.markReferences(mark, from);
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5780
    this.clearReferences(mark);
    if (this.tank != null) {
      // clearReferences@20112
      this.tank.clearReferences(mark);
    }
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5782
    this.unserialize(__ctx);
    // doUnserialize@23218
    doUnserialize(__ctx, this);
  }

  function __net_mark_tank(_: st.FluidTank): st.FluidTank {
    if (this.tank != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 12);
      }
    }
    return v;
  }

  function set_tank(_: st.FluidTank): st.FluidTank {
    if (this.tank != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 12);
      }
    }
    this.tank = v;
    return v;
  }

  function get_networkPropTank(): Int {
    return 12;
  }

  function networkSetBitCond(_: Int) {
    if (b == 12) {
      // networkSetBit@5031
      this.networkSetBit(12);
    } else {
      // networkSetBitCond@5789
      this.networkSetBitCond(b);
    }
  }

  function clearTank(_: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 6, this.__host.self.ownerObject)) {
        // networkGetName@23216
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
      // closure : <none>@28286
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, onResult.<none>.<none>)) {
          continue;
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, onResult.<none>.<none>));
      }
      return;
    }
    // clearTank__impl@23195
    var _v = this.clearTank__impl();
    if (onResult != null) {
    }
  }

  function transfer(_: hl.types.ArrayObj) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 7, this.__host.self.ownerObject)) {
        // networkGetName@23216
        var fieldName = this.networkGetName(7, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 7);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, null)) {
          continue;
        }
        if (pendings == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
          break;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(pendings.length + 1);
        while (pendings.length > 0) {
          if (pendings.length <= 0) {
          }
          0++;
          if (pendings.array[0] == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          if (pendings.array[0].ship != null) {
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(0 || 1 + 1);
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(pendings.array[0].amount);
          if (0 || 1 && 1 != 0) {
            if (pendings.array[0].ship == null) {
            }
            if (pendings.array[0].ship. == null) {
              pendings.array[0].ship. = pendings.array[0].ship;
            }
            // addKnownRef@5305
            this.__host.clients.array[0].ctx.addKnownRef(pendings.array[0].ship);
          }
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, null));
      }
      return;
    }
    // transfer__impl@23196
    this.transfer__impl(pendings);
  }

  function adminFillTank(onResult: other, _: Function) {
    factor = if (factor == null) {
      1;
    } else {
      factor;
    };
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 8, this.__host.self.ownerObject)) {
        // networkGetName@23216
        var fieldName = this.networkGetName(8, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 8);
      // closure : <none>@28287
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, onResult.<none>.<none>)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(factor);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, onResult.<none>.<none>));
      }
      return;
    }
    // adminFillTank__impl@23197
    var _v = this.adminFillTank__impl(factor);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5792
    this.networkFlush(ctx);
    if (b1 && 4096 != 0) {
      var v = this.tank;
      if (v == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // serialize@20109
        v.serialize(ctx);
      }
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5793
    this.networkSync(ctx);
    if (this.__bits1 && 4096 != 0) {
      this.__host.isSyncingProperty = 12;
      reg4++;
      ctx.inPos = reg4;
      // get@351
      if (ctx.input.get(ctx.inPos) == 0) {
        // set_tank@23205
      } else {
        ctx.inPos--;
        ctx.inPos = ctx.inPos;
        // doUnserialize@20116
        // set_tank@23205
      }
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5794
    var mask = this.getVisibilityMask(groups) || 4096;
    return mask;
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (6 > __id) {
      // networkRPC@5795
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
        if (!this.networkAllow(1, 6, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // clearTank__impl@23195
        var result = this.clearTank__impl();
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 7:
        var pendings = null;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          pendings = null;
        } else {
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          pendings = <none>(alloc_array([missing expr], 0));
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
            e0 = {amount: __ctx.getInt(), ship: __ctx.getRef(ent.$Ship, ent.$Ship.__clid)};
            if (pendings.length <= 0) {
              // __expand@84
              pendings.__expand(0);
            }
            pendings.array[0] = e0;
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
        if (!this.networkAllow(1, 7, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // transfer__impl@23196
        this.transfer__impl(pendings);
      case 8:
        var factor = null;
        // getFloat@358
        factor = __ctx.input.getFloat(__ctx.inPos);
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
            // get_rpcClient@5249
            // networkAllow@5488
          }
        }
        if (!this.networkAllow(1, 8, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminFillTank__impl@23197
        result = this.adminFillTank__impl(factor);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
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
    // push@64
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "amount", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "ship", opt: false, type: PSerializable("ent.Ship")};
    // <none>@334
    alloc_array([missing expr], 1)[0] = PArray(PObj(<none>(alloc_array([missing expr], 2))));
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
    if (12 > id) {
      // networkGetName@5797
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "tank";
        return "clearTank";
        return "transfer";
        return "adminFillTank";
    }
  }
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg7++;
  reg1.inPos = reg7;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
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

