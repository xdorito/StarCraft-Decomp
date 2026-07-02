// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$Cistern extends hl.Class {
  var __clid: Int;

  dynamic function doSerialize(__this: ent.b.Cistern) {
    var v = __this.tank;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // serialize@20109
      v.serialize(__ctx);
    }
  }

  dynamic function doUnserialize(__this: ent.b.Cistern) {
    reg5++;
    __ctx.inPos = reg5;
    // get@351
    if (__ctx.input.get(__ctx.inPos) == 0) {
      // set_tank@20134
    } else {
      __ctx.inPos--;
      __ctx.inPos = __ctx.inPos;
      // doUnserialize@20116
      // set_tank@20134
    }
  }

  dynamic function __constructor__(kind: ent.SpaceBase, _: <none>) {
    // __constructor__@5800
    __constructor__(this, base, kind);
    // getAttribute@5722
    // set_tank@20134
    // getClass@15771
    if (getClass(this) == ent.b.$Cistern) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.b.Cistern extends ent.b.BaseBuilding {
  var tank: st.FluidTank;
  static var __clid: Int;

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.Cistern) {
    var v = __this.tank;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // serialize@20109
      v.serialize(__ctx);
    }
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.Cistern) {
    reg5++;
    __ctx.inPos = reg5;
    // get@351
    if (__ctx.input.get(__ctx.inPos) == 0) {
      // set_tank@20134
    } else {
      __ctx.inPos--;
      __ctx.inPos = __ctx.inPos;
      // doUnserialize@20116
      // set_tank@20134
    }
  }

  static function __constructor__(base: ent.b.Cistern, kind: ent.SpaceBase, _: <none>) {
    // __constructor__@5800
    __constructor__(this, base, kind);
    // getAttribute@5722
    // set_tank@20134
    // getClass@15771
    if (getClass(this) == ent.b.$Cistern) {
      // afterNew@5092
      this.afterNew();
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
      // closure : <none>@28179
    }
    // getWindow@13701
    var currentWindow = get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.b.$CisternView, null.<none>);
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
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // triggerFluidTanksModified@17180
    null.triggerFluidTanksModified();
    return true;
  }

  function transferCistern__impl(isFrom: ent.b.Cistern, _: Bool): Bool {
    var from = if (isFrom) {
      this.tank;
    } else {
      other.tank;
    };
    var to = if (isFrom) {
      other.tank;
    } else {
      this.tank;
    };
    if (from != null) {
      if (to != null) {
      }
    }
    if (from.content == 0) {
      return false;
    }
    // get@1423
    if (get(from.content) != null) {
    }
    // transfer@20115
    var result = transfer(null, from.quantity, from, to);
    if (result) {
      // check@14
      if (ent.$SpaceBase.check(this.parentState)) {
      }
      // triggerFluidTanksModified@17180
      null.triggerFluidTanksModified();
    }
    return result;
  }

  function transferShip__impl(tankIdx: ent.Ship, isFrom: Int, _: Bool): Bool {
    var from = if (isFrom) {
      this.tank;
    } else {
      if (s.systems.tanks.array.length <= tankIdx) {
        null;
      } else {
        s.systems.tanks.array.array[tankIdx];
      };
    };
    var to = if (isFrom) {
      if (s.systems.tanks.array.length <= tankIdx) {
        null;
      } else {
        s.systems.tanks.array.array[tankIdx];
      };
    } else {
      this.tank;
    };
    if (from != null) {
      if (to != null) {
      }
    }
    if (from.content == 0) {
      return false;
    }
    // get@1423
    if (get(from.content) != null) {
    }
    // transfer@20115
    var result = transfer(null, from.quantity, from, to);
    if (result) {
      // check@14
      if (ent.$SpaceBase.check(this.parentState)) {
      }
      // triggerFluidTanksModified@17180
      null.triggerFluidTanksModified();
    }
    return result;
  }

  function adminFillTank__impl(percent: <none>, _: other): Bool {
    percent = if (percent == null) {
      1;
    } else {
      percent;
    };
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // math_round@16697
    var amt = if (0 > math_round(this.tank.capacity * percent)) {
      0;
    } else {
      if (math_round(this.tank.capacity * percent) > this.tank.capacity) {
        this.tank.capacity;
      } else {
        math_round(this.tank.capacity * percent);
      };
    };
    // store@20102
    this.tank.store(fluid, amt);
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // triggerFluidTanksModified@17180
    null.triggerFluidTanksModified();
    return true;
  }

  function getCLID(): Int {
    return ent.b.$Cistern.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5777
    this.serialize(__ctx);
    // doSerialize@20147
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
    schema.isFinal = isClassFinal(ent.b.$Cistern.__clid);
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
    // doUnserialize@20148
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
        // networkGetName@20146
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
      // closure : <none>@28180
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
    // clearTank__impl@20123
    var _v = this.clearTank__impl();
    if (onResult != null) {
      onResult(_v);
    }
  }

  function transferCistern(isFrom: ent.b.Cistern, onResult: Bool, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 7, this.__host.self.ownerObject)) {
        // networkGetName@20146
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
      // closure : <none>@28181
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, onResult.<none>.<none>)) {
          continue;
        }
        if (other == null) {
        }
        if (other. == null) {
          other. = other;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(other);
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(isFrom);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, onResult.<none>.<none>));
      }
      return;
    }
    // transferCistern__impl@20124
    var _v = this.transferCistern__impl(other, isFrom);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function transferShip(tankIdx: ent.Ship, isFrom: Int, onResult: Bool, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 8, this.__host.self.ownerObject)) {
        // networkGetName@20146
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
      // closure : <none>@28182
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
        if (s == null) {
        }
        if (s. == null) {
          s. = s;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(s);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(tankIdx);
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(isFrom);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, onResult.<none>.<none>));
      }
      return;
    }
    // transferShip__impl@20125
    var _v = this.transferShip__impl(s, tankIdx, isFrom);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function adminFillTank(percent: <none>, onResult: other, _: Function) {
    percent = if (percent == null) {
      1;
    } else {
      percent;
    };
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 9, this.__host.self.ownerObject)) {
        // networkGetName@20146
        var fieldName = this.networkGetName(9, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 9);
      // closure : <none>@28183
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 9, onResult.<none>.<none>)) {
          continue;
        }
        // addString@5139
        this.__host.clients.array[0].ctx.addString(fluid);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(percent);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 9, onResult.<none>.<none>));
      }
      return;
    }
    // adminFillTank__impl@20126
    var _v = this.adminFillTank__impl(fluid, percent);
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
        // set_tank@20134
      } else {
        ctx.inPos--;
        ctx.inPos = ctx.inPos;
        // doUnserialize@20116
        // set_tank@20134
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
        // clearTank__impl@20123
        var result = this.clearTank__impl();
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 7:
        var other = null;
        var isFrom = null;
        // getRef@5162
        other = __ctx.getRef(ent.b.$Cistern, ent.b.$Cistern.__clid);
        reg6++;
        __ctx.inPos = reg6;
        // get@351
        if (__ctx.input.get(__ctx.inPos) != 0) {
        }
        isFrom = false;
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
        // transferCistern__impl@20124
        result = this.transferCistern__impl(other, isFrom);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 8:
        var s = null;
        var tankIdx = null;
        isFrom = null;
        // getRef@5162
        s = __ctx.getRef(ent.$Ship, ent.$Ship.__clid);
        // getInt@5133
        tankIdx = __ctx.getInt();
        reg26++;
        __ctx.inPos = reg26;
        // get@351
        if (__ctx.input.get(__ctx.inPos) != 0) {
        }
        isFrom = false;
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
        // transferShip__impl@20125
        result = this.transferShip__impl(s, tankIdx, isFrom);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 9:
        var fluid = null;
        var percent = null;
        // getString@5142
        var v0 = __ctx.getString();
        // getFloat@358
        percent = __ctx.input.getFloat(__ctx.inPos);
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
        if (!this.networkAllow(1, 9, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminFillTank__impl@20126
        result = this.adminFillTank__impl(v0, percent);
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
    alloc_array([missing expr], 2)[0] = PSerializable("ent.b.Cistern");
    alloc_array([missing expr], 2)[1] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = PSerializable("ent.Ship");
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    alloc_array([missing expr], 2)[1] = [unknown enum variant];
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
        return "transferCistern";
        return "transferShip";
        return "adminFillTank";
    }
  }
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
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

