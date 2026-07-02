// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.db._State.$State0 extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__() {
    this.__visibilityCount = -1;
    this.__dirtyVisibilityGroups = 0;
    this.__bits2 = 0;
    this.__bits1 = 0;
    // get_value@15807
    // set_value@14402
    // get_value@15807
    // get_value@15807
    this.__uid = get_value(hxbit.$Serializer.__SEQ) << 52 || get_value(hxbit.$Serializer.__UID);
    this.networkInitProxys();
  }

  dynamic function doSerialize(__this: shiro.db._State.State0) {}

  dynamic function doUnserialize(__this: shiro.db._State.State0) {}
}

class shiro.db._State.State0 {
  var __uid: other;
  var __mark: Int;
  var __host: hxbit.NetworkHost;
  var __bits1: Int;
  var __bits2: Int;
  var __next: other;
  var __dirtyVisibilityGroups: Int;
  var __visibilityCount: Int;
  var : other;
  var : other;
  var : other;
  static var __clid: Int;

  static function __constructor__(_: shiro.db._State.State0) {
    this.__visibilityCount = -1;
    this.__dirtyVisibilityGroups = 0;
    this.__bits2 = 0;
    this.__bits1 = 0;
    // get_value@15807
    // set_value@14402
    // get_value@15807
    // get_value@15807
    this.__uid = get_value(hxbit.$Serializer.__SEQ) << 52 || get_value(hxbit.$Serializer.__UID);
    this.networkInitProxys();
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: shiro.db._State.State0) {}

  static function doUnserialize(__ctx: hxbit.Serializer, __this: shiro.db._State.State0) {}

  function getCLID(): Int {
    return shiro.db._State.$State0.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // doSerialize@5018
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    var schema = new hxbit.Schema@825();
    // isClassFinal@5224
    schema.isFinal = isClassFinal(shiro.db._State.$State0.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    this.__mark = this.__mark && mark >> 16 || mark && 65535;
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    this.__mark = this.__mark && mark >> 16 || mark && 65535;
  }

  function unserializeInit() {}

  function unserialize(_: hxbit.Serializer) {
    // doUnserialize@5019
    doUnserialize(__ctx, this);
  }

  function networkSetBit(_: Int) {
    if (this.__host != null) {
      if (this.__host.isSyncingProperty == b) {
        this.__host.isSyncingProperty = -1;
      }
    }
    if (false) {
      if (!this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // checkWrite@5246
      }
      if (this.__host.checkWrite(this, b)) {
        if (this.__next == null) {
          if (this. == null) {
            this. = this;
          }
          // mark@5248
        }
        if (this.__host.mark(this)) {
          if (30 > b) {
            this.__bits1 = this.__bits1 || 1 << b;
          } else {
            this.__bits2 = this.__bits2 || 1 << b - 30;
          }
        }
      }
    }
  }

  function get_enableReplication(): Bool {
    if (this.__host != null) {
    }
    return false;
  }

  function get_enableAutoReplication(): Bool {
    if (this.__next == this) {
    }
    if (this.__host == null) {
    }
    return false;
  }

  function set_enableReplication(_: Bool): Bool {
    if (this. == null) {
      this. = this;
    }
    // enableReplication@5330
    enableReplication(this, b);
    return b;
  }

  function set_enableAutoReplication(_: Bool): Bool {
    if (this.__host != null) {
      return false;
    }
    if (this.__next == this) {
      if (!b) {
        this.__next = null;
      }
    } else {
      if (b) {
        if (this.__next != null) {
          // thrown@23
          throw thrown("Can't set auto replication if modified")
        }
        if (this. == null) {
          this. = this;
        }
        this.__next = this;
      }
    }
    return b;
  }

  function networkCancelProperty(_: Int) {
    if (30 > props) {
      this.__bits1 = this.__bits1 && 1 << props ^ -1;
    } else {
      this.__bits2 = this.__bits2 && 1 << props - 30 ^ -1;
    }
  }

  function networkLocalChange(_: Function) {
    var old = this.__host;
    this.__host = null;
    f();
    this.__host = old;
  }

  function setVisibilityDirty(_: other) {
    this.__dirtyVisibilityGroups = this.__dirtyVisibilityGroups || 1 << group.constructorIndex;
    if (this.__next == null) {
      if (this.__host != null) {
        if (this. == null) {
          this. = this;
        }
        // mark@5248
      }
    }
  }

  function networkAllow(prop: Int, client: Int, _: other): Bool {
    return false;
  }

  function alive() {
    // set_enableReplication@5001
  }

  function evalVisibility(from: other, _: other): Bool {
    return false;
  }

  function networkSetBitCond(_: Int) {
    this.networkSetBit(b);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    if (this.__bits2 == 0) {
      // addInt@5121
      ctx.addInt(this.__bits1);
    } else {
      if (this.__bits1 == 0) {
        // addInt@5121
        ctx.addInt(this.__bits2 || -2147483648);
      } else {
        // addInt@5121
        ctx.addInt(this.__bits1 || 1073741824);
        // addInt@5121
        ctx.addInt(this.__bits2);
      }
    }
    this.__bits1 = 0;
    this.__bits2 = 0;
  }

  function networkSync(_: hxbit.Serializer) {}

  function getVisibilityMask(_: Int): other {
    var mask = 0;
    return mask;
  }

  function getNoSaveMask(): other {
    var mask = 0 << 32 || 0 && haxe._Int64.$Int64_Impl_.MASK;
    return mask;
  }

  function networkInitProxys() {}

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    // itos@24
    // __alloc__@16
    // __add__@21
    // thrown@23
    throw thrown("Unknown RPC identifier " + __id)
  }

  function getRPCSchema(): hxbit.Schema {
    var schema = new hxbit.Schema@825();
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
    return null;
  }
}

class hxbit.$PropTypeDesc extends hl.Enum {
  var PBool: other;
  var PBytes: other;
  var PCustom: other;
  var PDouble: other;
  var PDynamic: other;
  var PFloat: other;
  var PInt: other;
  var PInt64: other;
  var PString: other;
  var PUnknown: other;

  dynamic function POldStruct(_: hl.types.ArrayObj): other {
    return POldStruct(reg0, reg1);
  }

  dynamic function PStruct(): other {
    return PStruct(reg0);
  }

  dynamic function PAlias(): other {
    return PAlias(reg0);
  }

  dynamic function PArray(): other {
    return PArray(reg0);
  }

  dynamic function PVector(): other {
    return PVector(reg0);
  }

  dynamic function PMap(_: Dynamic): other {
    return PMap(reg0, reg1);
  }

  dynamic function PEnum(): other {
    return PEnum(reg0);
  }

  dynamic function PNull(): other {
    return PNull(reg0);
  }

  dynamic function PObj(): other {
    return PObj(reg0);
  }

  dynamic function PNoSave(): other {
    return PNoSave(reg0);
  }

  dynamic function PSerializable(): other {
    return PSerializable(reg0);
  }

  dynamic function PAliasCDB(): other {
    return PAliasCDB(reg0);
  }

  dynamic function PFlags(): other {
    return PFlags(reg0);
  }

  dynamic function PSerInterface(): other {
    return PSerInterface(reg0);
  }

  dynamic function PRPC(_: hl.types.ArrayDyn, _: Dynamic): other {
    return PRPC(reg0, reg1, reg2);
  }
}

class hxbit.ObjProxy_Ox_Float_y_Float_z_Float {
  var obj: other;
  var bit: Int;
  var x: Float;
  var y: Float;
  var z: Float;
  var : other;
  var : other;

  static function __constructor__(x: hxbit.ObjProxy_Ox_Float_y_Float_z_Float, y: Float, z: Float, _: Float) {
    if (this.x != x) {
      if (this.obj != null) {
      }
    }
    this.x = x;
    if (this.y != y) {
      if (this.obj != null) {
      }
    }
    this.y = y;
    if (this.z != z) {
      if (this.obj != null) {
      }
    }
    this.z = z;
  }

  function get___value(): other {
    return this;
  }

  function mark() {
    if (this.obj != null) {
    }
  }

  function networkSetBitCond(_: Int) {
    if (this.obj != null) {
    }
  }

  function bindHost(bit: other, _: Int) {
    this.obj = obj;
    this.bit = bit;
  }

  function unbindHost() {
    this.obj = null;
  }

  function toString(): <none> {
    // objToString@6886
    return objToString(this);
  }

  function set_x(_: Float): Float {
    if (this.x != v) {
      if (this.obj != null) {
      }
    }
    this.x = v;
    return v;
  }

  function set_y(_: Float): Float {
    if (this.y != v) {
      if (this.obj != null) {
      }
    }
    this.y = v;
    return v;
  }

  function set_z(_: Float): Float {
    if (this.z != v) {
      if (this.obj != null) {
      }
    }
    this.z = v;
    return v;
  }

  function __load(_: other) {
    if (this.x != v.x) {
      if (this.obj != null) {
      }
    }
    this.x = v.x;
    if (this.y != v.y) {
      if (this.obj != null) {
      }
    }
    this.y = v.y;
    if (this.z != v.z) {
      if (this.obj != null) {
      }
    }
    this.z = v.z;
  }

  function __string(): hl.Bytes {
    // toString@11024
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class st.ProgressBackup extends st.dat.Struct {
  var storage: st.PlayerStorage;
  var missions: hxbit.MapData;
  static var __variants: hl.types.ArrayObj;
  static var __clid: Int;

  static function __constructor__(p: st.ProgressBackup, _: st.Player) {
    if (p == null) {
    } else {
      if (p. == null) {
      }
    }
    if (this.obj != null) {
    }
    this.storage = new st.PlayerStorage@1142(p);
    if (new haxe.ds.IntMap@344() == null) {
    } else {
      if (new haxe.ds.IntMap@344() == null) {
      } else {
        if (new haxe.ds.IntMap@344(). == null) {
        }
      }
      // iterator@9445
      while (new hxbit.MapData@937(new haxe.ds.IntMap@344()).iterator().hasNext()) {
        if (new hxbit.MapData@937(new haxe.ds.IntMap@344()) == null) {
        }
        if (new hxbit.MapData@937(new haxe.ds.IntMap@344()). == null) {
          new hxbit.MapData@937(new haxe.ds.IntMap@344()). = new hxbit.MapData@937(new haxe.ds.IntMap@344());
        }
        // bindHost@36130
        new hxbit.MapData@937(new haxe.ds.IntMap@344()).iterator().next().bindHost(new hxbit.MapData@937(new haxe.ds.IntMap@344()), 0);
      }
    }
    if (this.obj != null) {
    }
    if (this.missions != null) {
      // unbindHost@6885
      this.missions.unbindHost();
    }
    this.missions = new hxbit.MapData@937(new haxe.ds.IntMap@344());
    if (new hxbit.MapData@937(new haxe.ds.IntMap@344()) != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      new hxbit.MapData@937(new haxe.ds.IntMap@344()).bindHost(this, 0);
    }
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
    var conv = ctx.typeConvert.get("st.ProgressBackup");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$ProgressBackup.__variants.length <= clid) {
      null;
    } else {
      st.$ProgressBackup.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  static function getMultiSchema(forSave: other): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$ProgressBackup.__variants.length > 0) {
      if (st.$ProgressBackup.__variants.length <= 0) {
        var v = null;
      }
      v = st.$ProgressBackup.__variants.array[0];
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

  function set_storage(_: st.PlayerStorage): st.PlayerStorage {
    if (this.obj != null) {
    }
    this.storage = v;
    return v;
  }

  function set_missions(_: hxbit.MapData): hxbit.MapData {
    if (this.obj != null) {
    }
    if (this.missions != null) {
      // unbindHost@6885
      this.missions.unbindHost();
    }
    this.missions = v;
    if (v != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      v.bindHost(this, 0);
    }
    return v;
  }

  function getCLID(): Int {
    return st.$ProgressBackup.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // set@533
    __ctx.usedStructs.set("st.ProgressBackup", true);
    // getCLID@11568
    // addByte@5118
    __ctx.addByte(this.getCLID());
    if (this.storage == null) {
    } else {
      if (this.storage. == null) {
        this.storage. = this.storage;
      }
    }
    __ctx.input(this.storage);
    if (this.missions == null) {
    }
    if (this.missions.map == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_bytes@14396
      // allocI32@53
      // keys@2583
      while (this.missions.map.keys().hasNext()) {
        // push@302
      }
      // addInt@5121
      __ctx.addInt(reg17.length + 1);
      while (allocI32(alloc_bytes(0), 0).length > 0) {
        if (allocI32(alloc_bytes(0), 0).length <= 0) {
        }
        0++;
        // addInt@5121
        __ctx.addInt(allocI32(alloc_bytes(0), 0).bytes[0 << 2]);
        // get@2580
        if (this.missions.map.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]) == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        if (this.missions.map.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]).vars != null) {
        }
        // addInt@5121
        __ctx.addInt(0 || 1 + 1);
        // addInt@5121
        __ctx.addInt(this.missions.map.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]).current);
        // addInt@5121
        __ctx.addInt(this.missions.map.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]).current2);
        // addInt@5121
        __ctx.addInt(this.missions.map.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]).eventsFlags);
        if (0 || 1 && 1 != 0) {
          // addDynamic@5145
          __ctx.addDynamic(this.missions.map.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]).vars);
        }
      }
    }
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    var schema = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = {name: "current", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 4)[1] = {name: "current2", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 4)[2] = {name: "eventsFlags", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 4)[3] = {name: "vars", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.storage != null) {
      // markReferences@11298
      this.storage.markReferences(mark, from);
    }
    if (this.missions != null) {
      // iterator@2584
      var __val = this.missions.map.iterator();
      while (__val.hasNext()) {
        __val = __val.next();
        if (__val != null) {
          if (__val.vars != null) {
            // markReferencesDyn@5231
            markReferencesDyn(__val.vars, mark, from);
          }
        }
      }
    }
  }

  function clearReferences(_: Int) {
    if (this.storage != null) {
      if (this.storage.__mark && -2147483648 != 0) {
        if (this.obj != null) {
        }
        this.storage = null;
      } else {
        // clearReferences@7157
        this.storage.clearReferences(mark);
      }
    }
    var __map = this.missions;
    if (__map != null) {
      if (__map.map == null) {
      } else {
        if (__map.map. == null) {
          __map.map. = __map.map;
        }
      }
      while (reg10.keys().hasNext()) {
        var __key = {key: reg10.keys().next(), value: __map.map.get(reg10.keys().next())}.key;
        var __val = {key: reg10.keys().next(), value: __map.map.get(reg10.keys().next())}.value;
        if (__val != null) {
          // clearReferencesDyn@5232
          var _e = clearReferencesDyn(__val.vars, mark);
          if (_e != __val.vars) {
            if (__val.obj != null) {
            }
            __val.vars = _e;
          }
        }
      }
    }
  }

  function unserializeInit() {}

  function unserialize(_: hxbit.Serializer) {
    if (this.obj != null) {
    }
    this.storage = __ctx.usedStructs(st.$PlayerStorage, st.$PlayerStorage.__clid);
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        // getInt@5133
        var k0 = __ctx.getInt();
        // getInt@5133
        if (__ctx.getInt() == 0) {
          var v0 = null;
        }
        __ctx.getInt()--;
        // getInt@5133
        // getInt@5133
        // getInt@5133
        if (__ctx.getInt() && 1 != 0) {
          // getDynamic@5144
        }
        v0 = new hxbit.ObjProxy_fda831656fe95a268cbc47b5eab630db@30406(__ctx.getInt(), __ctx.getInt(), __ctx.getInt(), __ctx.getDynamic());
      }
    }
    if (new haxe.ds.IntMap@344() == null) {
    } else {
      if (new haxe.ds.IntMap@344() == null) {
      } else {
        if (new haxe.ds.IntMap@344(). == null) {
        }
      }
      while ([missing expr].hasNext()) {
        if (new hxbit.MapData@937(new haxe.ds.IntMap@344()) == null) {
        }
        if (new hxbit.MapData@937(new haxe.ds.IntMap@344()). == null) {
        }
        v0 = new hxbit.ObjProxy_fda831656fe95a268cbc47b5eab630db@30406(new hxbit.MapData@937(new haxe.ds.IntMap@344()), 0);
      }
    }
    if (this.obj != null) {
    }
    if (this.missions != null) {
      // unbindHost@6885
      this.missions.unbindHost();
    }
    this.missions = new hxbit.MapData@937(new haxe.ds.IntMap@344());
    if (new hxbit.MapData@937(new haxe.ds.IntMap@344()) != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      new hxbit.MapData@937(new haxe.ds.IntMap@344()).bindHost(this, 0);
    }
  }
}

class hxbit.ObjProxy_Oinst_Data_InstanceGuid_vars_Dynamic {
  var obj: other;
  var bit: Int;
  var inst: other;
  var vars: Dynamic;
  var : other;
  var : other;

  static function __constructor__(inst: hxbit.ObjProxy_Oinst_Data_InstanceGuid_vars_Dynamic, vars: other, _: Dynamic) {
    if (this.obj != null) {
    }
    this.inst = inst;
    if (this.obj != null) {
    }
    this.vars = vars;
  }

  function get___value(): other {
    return this;
  }

  function mark() {
    if (this.obj != null) {
    }
  }

  function networkSetBitCond(_: Int) {
    if (this.obj != null) {
    }
  }

  function bindHost(bit: other, _: Int) {
    this.obj = obj;
    this.bit = bit;
  }

  function unbindHost() {
    this.obj = null;
  }

  function toString(): <none> {
    // objToString@6886
    return objToString(this);
  }

  function set_inst(_: other): other {
    if (this.obj != null) {
    }
    this.inst = v;
    return v;
  }

  function set_vars(_: Dynamic): Dynamic {
    if (this.obj != null) {
    }
    this.vars = v;
    return v;
  }

  function __load(_: other) {
    if (this.obj != null) {
    }
    this.inst = v.inst;
    if (this.obj != null) {
    }
    this.vars = v.vars;
  }

  function __string(): hl.Bytes {
    // toString@11560
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class hxbit.ObjProxy_5d98f0d527e2f68fa8054ff518cd7f27 {
  var obj: other;
  var bit: Int;
  var combatSkills: hxbit.ArrayProxyData;
  var data: st.dat.Ship;
  var equipmentStates: hxbit.MapData;
  var explorationSkills: hxbit.ArrayProxyData;
  var ship: ent.Ship;
  var : other;
  var : other;

  static function __constructor__(combatSkills: hxbit.ObjProxy_5d98f0d527e2f68fa8054ff518cd7f27, data: hxbit.ArrayProxyData, equipmentStates: st.dat.Ship, explorationSkills: hxbit.MapData, ship: hxbit.ArrayProxyData, _: ent.Ship) {
    if (this.obj != null) {
    }
    if (this.combatSkills != null) {
      this.combatSkills.obj = null;
    }
    this.combatSkills = combatSkills;
    if (combatSkills != null) {
      if (this. == null) {
        this. = this;
      }
      combatSkills.obj = this;
      combatSkills.bit = 0;
    }
    if (this.obj != null) {
    }
    if (this.data != null) {
      // unbindHost@6885
      this.data.unbindHost();
    }
    this.data = data;
    if (data != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      data.bindHost(this, 0);
    }
    if (this.obj != null) {
    }
    if (this.equipmentStates != null) {
      // unbindHost@6885
      this.equipmentStates.unbindHost();
    }
    this.equipmentStates = equipmentStates;
    if (equipmentStates != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      equipmentStates.bindHost(this, 0);
    }
    if (this.obj != null) {
    }
    if (this.explorationSkills != null) {
      this.explorationSkills.obj = null;
    }
    this.explorationSkills = explorationSkills;
    if (explorationSkills != null) {
      if (this. == null) {
        this. = this;
      }
      explorationSkills.obj = this;
      explorationSkills.bit = 0;
    }
    if (this.obj != null) {
    }
    this.ship = ship;
  }

  function get___value(): other {
    return this;
  }

  function mark() {
    if (this.obj != null) {
    }
  }

  function networkSetBitCond(_: Int) {
    if (this.obj != null) {
    }
  }

  function bindHost(bit: other, _: Int) {
    this.obj = obj;
    this.bit = bit;
  }

  function unbindHost() {
    this.obj = null;
  }

  function toString(): <none> {
    // objToString@6886
    return objToString(this);
  }

  function set_combatSkills(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.obj != null) {
    }
    if (this.combatSkills != null) {
      this.combatSkills.obj = null;
    }
    this.combatSkills = v;
    if (v != null) {
      if (this. == null) {
        this. = this;
      }
      v.obj = this;
      v.bit = 0;
    }
    return v;
  }

  function set_data(_: st.dat.Ship): st.dat.Ship {
    if (this.obj != null) {
    }
    if (this.data != null) {
      // unbindHost@6885
      this.data.unbindHost();
    }
    this.data = v;
    if (v != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      v.bindHost(this, 0);
    }
    return v;
  }

  function set_equipmentStates(_: hxbit.MapData): hxbit.MapData {
    if (this.obj != null) {
    }
    if (this.equipmentStates != null) {
      // unbindHost@6885
      this.equipmentStates.unbindHost();
    }
    this.equipmentStates = v;
    if (v != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      v.bindHost(this, 0);
    }
    return v;
  }

  function set_explorationSkills(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.obj != null) {
    }
    if (this.explorationSkills != null) {
      this.explorationSkills.obj = null;
    }
    this.explorationSkills = v;
    if (v != null) {
      if (this. == null) {
        this. = this;
      }
      v.obj = this;
      v.bit = 0;
    }
    return v;
  }

  function set_ship(_: ent.Ship): ent.Ship {
    if (this.obj != null) {
    }
    this.ship = v;
    return v;
  }

  function __load(_: other) {
    if (this.obj != null) {
    }
    if (this.combatSkills != null) {
      this.combatSkills.obj = null;
    }
    this.combatSkills = v.combatSkills;
    if (v.combatSkills != null) {
      if (this. == null) {
        this. = this;
      }
      v.combatSkills.obj = this;
      v.combatSkills.bit = 0;
    }
    if (this.obj != null) {
    }
    if (this.data != null) {
      // unbindHost@6885
      this.data.unbindHost();
    }
    this.data = v.data;
    if (v.data != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      v.data.bindHost(this, 0);
    }
    if (this.obj != null) {
    }
    if (this.equipmentStates != null) {
      // unbindHost@6885
      this.equipmentStates.unbindHost();
    }
    this.equipmentStates = v.equipmentStates;
    if (v.equipmentStates != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      v.equipmentStates.bindHost(this, 0);
    }
    if (this.obj != null) {
    }
    if (this.explorationSkills != null) {
      this.explorationSkills.obj = null;
    }
    this.explorationSkills = v.explorationSkills;
    if (v.explorationSkills != null) {
      if (this. == null) {
        this. = this;
      }
      v.explorationSkills.obj = this;
      v.explorationSkills.bit = 0;
    }
    if (this.obj != null) {
    }
    this.ship = v.ship;
  }

  function __string(): hl.Bytes {
    // toString@11277
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class hxbit.ObjProxy_ba664651a841eaa7615a7c5eabd842ed {
  var obj: other;
  var bit: Int;
  var custo: other;
  var eyeColor: <none>;
  var face: Int;
  var faceColor: Int;
  var hair: <none>;
  var hairColor: <none>;
  var hairColor2: <none>;
  var woman: Bool;
  var : other;
  var : other;

  static function __constructor__(custo: hxbit.ObjProxy_ba664651a841eaa7615a7c5eabd842ed, eyeColor: other, face: <none>, faceColor: Int, hair: Int, hairColor: <none>, hairColor2: <none>, woman: <none>, _: Bool) {
    if (this.obj != null) {
    }
    this.custo = custo;
    if (this.eyeColor != eyeColor) {
      if (this.obj != null) {
      }
    }
    this.eyeColor = eyeColor;
    if (this.face != face) {
      if (this.obj != null) {
      }
    }
    this.face = face;
    if (this.faceColor != faceColor) {
      if (this.obj != null) {
      }
    }
    this.faceColor = faceColor;
    if (this.hair != hair) {
      if (this.obj != null) {
      }
    }
    this.hair = hair;
    if (this.hairColor != hairColor) {
      if (this.obj != null) {
      }
    }
    this.hairColor = hairColor;
    if (this.hairColor2 != hairColor2) {
      if (this.obj != null) {
      }
    }
    this.hairColor2 = hairColor2;
    if (this.woman != woman) {
      if (this.obj != null) {
      }
    }
    this.woman = woman;
  }

  function get___value(): other {
    return this;
  }

  function mark() {
    if (this.obj != null) {
    }
  }

  function networkSetBitCond(_: Int) {
    if (this.obj != null) {
    }
  }

  function bindHost(bit: other, _: Int) {
    this.obj = obj;
    this.bit = bit;
  }

  function unbindHost() {
    this.obj = null;
  }

  function toString(): <none> {
    // objToString@6886
    return objToString(this);
  }

  function set_custo(_: other): other {
    if (this.obj != null) {
    }
    this.custo = v;
    return v;
  }

  function set_eyeColor(_: <none>): <none> {
    if (this.eyeColor != v) {
      if (this.obj != null) {
      }
    }
    this.eyeColor = v;
    return v;
  }

  function set_face(_: Int): Int {
    if (this.face != v) {
      if (this.obj != null) {
      }
    }
    this.face = v;
    return v;
  }

  function set_faceColor(_: Int): Int {
    if (this.faceColor != v) {
      if (this.obj != null) {
      }
    }
    this.faceColor = v;
    return v;
  }

  function set_hair(_: <none>): <none> {
    if (this.hair != v) {
      if (this.obj != null) {
      }
    }
    this.hair = v;
    return v;
  }

  function set_hairColor(_: <none>): <none> {
    if (this.hairColor != v) {
      if (this.obj != null) {
      }
    }
    this.hairColor = v;
    return v;
  }

  function set_hairColor2(_: <none>): <none> {
    if (this.hairColor2 != v) {
      if (this.obj != null) {
      }
    }
    this.hairColor2 = v;
    return v;
  }

  function set_woman(_: Bool): Bool {
    if (this.woman != v) {
      if (this.obj != null) {
      }
    }
    this.woman = v;
    return v;
  }

  function __load(_: other) {
    if (this.obj != null) {
    }
    this.custo = v.custo;
    if (this.eyeColor != v.eyeColor) {
      if (this.obj != null) {
      }
    }
    this.eyeColor = v.eyeColor;
    if (this.face != v.face) {
      if (this.obj != null) {
      }
    }
    this.face = v.face;
    if (this.faceColor != v.faceColor) {
      if (this.obj != null) {
      }
    }
    this.faceColor = v.faceColor;
    if (this.hair != v.hair) {
      if (this.obj != null) {
      }
    }
    this.hair = v.hair;
    if (this.hairColor != v.hairColor) {
      if (this.obj != null) {
      }
    }
    this.hairColor = v.hairColor;
    if (this.hairColor2 != v.hairColor2) {
      if (this.obj != null) {
      }
    }
    this.hairColor2 = v.hairColor2;
    if (this.woman != v.woman) {
      if (this.obj != null) {
      }
    }
    this.woman = v.woman;
  }

  function __string(): hl.Bytes {
    // toString@10474
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class st.$ItemBase extends hl.Class {
  var __variants: hl.types.ArrayObj;
  var __clid: Int;

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.ItemBase");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$ItemBase.__variants.length <= clid) {
      null;
    } else {
      st.$ItemBase.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  dynamic function getMultiSchema(): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$ItemBase.__variants.length > 0) {
      if (st.$ItemBase.__variants.length <= 0) {
        var v = null;
      }
      v = st.$ItemBase.__variants.array[0];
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

  dynamic function __constructor__(_: <none>) {
    if (kind != null) {
      // get@532
      this.inf = $Data.item.byId.get(kind);
      // toInt@812
      this.iid = toInt(this.inf.guid);
    }
  }

  dynamic function getStorage(): Float {
    // get@532
    return $Data.item.byId.get(k).storage;
  }
}

class st.$ItemAmount extends hl.Class {
  var __variants: hl.types.ArrayObj;
  var __clid: Int;

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.ItemAmount");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$ItemAmount.__variants.length <= clid) {
      null;
    } else {
      st.$ItemAmount.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  dynamic function __constructor__(count: st.ItemBase, _: Int) {
    this.it = it;
    this.count = count;
  }

  dynamic function getMultiSchema(): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$ItemAmount.__variants.length > 0) {
      if (st.$ItemAmount.__variants.length <= 0) {
        var v = null;
      }
      v = st.$ItemAmount.__variants.array[0];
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
}

class st.MarketOrder {
  var uid: Int;
  var qty: Int;
  var unitPrice: Int;
  var timeout: other;
  var corpo: st.Corpo;
  var player: st.Player;
  var : other;
  static var __variants: hl.types.ArrayObj;
  static var __clid: Int;

  static function __constructor__(uid: st.MarketOrder, qty: Int, price: Int, timeout: Int, corpo: other, player: st.Corpo, _: st.Player) {
    this.uid = uid;
    this.qty = qty;
    this.unitPrice = price;
    this.timeout = timeout;
    this.corpo = corpo;
    this.player = player;
  }

  static function getMultiSchema(forSave: other): hxbit.Schema {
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

  static function doUnserialize(ctx: hxbit.Serializer): other {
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

  function getCLID(): Int {
    return st.$MarketOrder.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // set@533
    __ctx.usedStructs.set("st.MarketOrder", true);
    // getCLID@9568
    // addByte@5118
    __ctx.addByte(this.getCLID());
    // addInt@5121
    __ctx.addInt(this.uid);
    // addInt@5121
    __ctx.addInt(this.qty);
    // addInt@5121
    __ctx.addInt(this.unitPrice);
    // addFloat@5124
    __ctx.addFloat(this.timeout);
    if (this.corpo == null) {
    } else {
      if (this.corpo. == null) {
        this.corpo. = this.corpo;
      }
    }
    __ctx.input(this.corpo);
    if (this.player == null) {
    } else {
      if (this.player. == null) {
        this.player. = this.player;
      }
    }
    __ctx.input(this.player);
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
    // push@64
    // push@64
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.corpo != null) {
      // markReferences@6775
      this.corpo.markReferences(mark, from);
    }
    if (this.player != null) {
      // markReferences@6925
      this.player.markReferences(mark, from);
    }
  }

  function clearReferences(_: Int) {
    if (this.corpo != null) {
      if (this.corpo.__mark && -2147483648 != 0) {
        this.corpo = null;
      } else {
        // clearReferences@6776
        this.corpo.clearReferences(mark);
      }
    }
    if (this.player != null) {
      if (this.player.__mark && -2147483648 != 0) {
        this.player = null;
      } else {
        // clearReferences@7001
        this.player.clearReferences(mark);
      }
    }
  }

  function unserializeInit() {}

  function unserialize(_: hxbit.Serializer) {
    // getInt@5133
    this.uid = __ctx.getInt();
    // getInt@5133
    this.qty = __ctx.getInt();
    // getInt@5133
    this.unitPrice = __ctx.getInt();
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    this.timeout = __ctx.input.getFloat(__ctx.inPos);
    this.corpo = __ctx.usedStructs(st.$Corpo, st.$Corpo.__clid);
    this.player = __ctx.usedStructs(st.$Player, st.$Player.__clid);
  }
}

class st.dat.$Skill extends hl.Class {
  var __variants: hl.types.ArrayObj;
  var __clid: Int;

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.dat.Skill");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.dat.$Skill.__variants.length <= clid) {
      null;
    } else {
      st.dat.$Skill.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  dynamic function getMultiSchema(): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.dat.$Skill.__variants.length > 0) {
      if (st.dat.$Skill.__variants.length <= 0) {
        var v = null;
      }
      v = st.dat.$Skill.__variants.array[0];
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

  dynamic function __constructor__(attachment: <none>, _: <none>) {
    if (kind == null) {
      // thrown@23
      throw thrown("Skill must not be null")
    }
    if (this.obj != null) {
    }
    this.kind = kind;
    // fromKind@1425
    if (this.obj != null) {
    }
    this.attachmentId = fromKind(attachment);
  }
}

class st.$PersonaSystems extends hl.Class {
  var getMaximumRadioactiveResourceReachDistanceSq_initialized: Bool;
  var getMaximumRadioactiveResourceReachDistanceSq_cachedValue: Float;
  var __clid: Int;

  dynamic function doUnserialize(__this: st.PersonaSystems) {
    if (!__ctx.forSave) {
      reg6++;
      __ctx.inPos = reg6;
      // get@351
      if (__ctx.input.get(__ctx.inPos) != 0) {
      }
      // set_takingRadioactivityDamage@10439
    }
    if (!__ctx.forSave) {
      reg6++;
      __ctx.inPos = reg6;
      // get@351
      if (__ctx.input.get(__ctx.inPos) != 0) {
      }
      // set_takingHeatDamage@10442
    }
    if (!__ctx.forSave) {
      reg6++;
      __ctx.inPos = reg6;
      // get@351
      if (__ctx.input.get(__ctx.inPos) != 0) {
      }
      // set_takingColdDamage@10445
    }
    if (!__ctx.forSave) {
      // getFloat@358
      __ctx.inPos = __ctx.inPos + 4;
      // set_incomingHeat@10448
    }
    reg6++;
    __ctx.inPos = reg6;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set__empty@10451
  }

  dynamic function getMaximumRadioactiveResourceReachDistanceSq(): Float {
    clearCache = if (clearCache == null) {
      false;
    } else {
      clearCache;
    };
    if (st.$PersonaSystems.getMaximumRadioactiveResourceReachDistanceSq_initialized) {
    }
    if (clearCache) {
      var maxMaxRad = 0;
      while ($Data.resource.all.length > 0) {
        reg10++;
        if ($Data.resource.all.length <= 0) {
          var res = null;
        }
        res = $Data.resource.all.array[0];
        if (res.props.maxRadioactivity != null) {
          var maxRad = res.props.maxRadioactivity;
        }
        maxRad = 0;
        if (maxMaxRad <= maxRad) {
          maxMaxRad = maxRad;
        }
      }
      var attenutation = $Const.RadioactivityAttenuation;
      var zeroDistanceSq = maxMaxRad / attenutation;
      st.$PersonaSystems.getMaximumRadioactiveResourceReachDistanceSq_cachedValue = zeroDistanceSq;
      st.$PersonaSystems.getMaximumRadioactiveResourceReachDistanceSq_initialized = true;
    }
    return st.$PersonaSystems.getMaximumRadioactiveResourceReachDistanceSq_cachedValue;
  }

  dynamic function __constructor__(_: ent.Persona) {
    this.incomingRadioactivity = -1;
    // __constructor__@5334
    __constructor__(this, persona);
    this.persona = persona;
    // getClass@15771
    if (getClass(this) == st.$PersonaSystems) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doSerialize(__this: st.PersonaSystems) {
    if (!__ctx.forSave) {
      // addBool@5126
      __ctx.addBool(__this.takingRadioactivityDamage);
    }
    if (!__ctx.forSave) {
      // addBool@5126
      __ctx.addBool(__this.takingHeatDamage);
    }
    if (!__ctx.forSave) {
      // addBool@5126
      __ctx.addBool(__this.takingColdDamage);
    }
    if (!__ctx.forSave) {
      // addFloat@5124
      __ctx.addFloat(__this.incomingHeat);
    }
    // addBool@5126
    __ctx.addBool(__this._empty);
  }
}

class hxbit.$ObjProxy_ba664651a841eaa7615a7c5eabd842ed extends hl.Class {

  dynamic function __constructor__(eyeColor: other, face: <none>, faceColor: Int, hair: Int, hairColor: <none>, hairColor2: <none>, woman: <none>, _: Bool) {
    if (this.obj != null) {
    }
    this.custo = custo;
    if (this.eyeColor != eyeColor) {
      if (this.obj != null) {
      }
    }
    this.eyeColor = eyeColor;
    if (this.face != face) {
      if (this.obj != null) {
      }
    }
    this.face = face;
    if (this.faceColor != faceColor) {
      if (this.obj != null) {
      }
    }
    this.faceColor = faceColor;
    if (this.hair != hair) {
      if (this.obj != null) {
      }
    }
    this.hair = hair;
    if (this.hairColor != hairColor) {
      if (this.obj != null) {
      }
    }
    this.hairColor = hairColor;
    if (this.hairColor2 != hairColor2) {
      if (this.obj != null) {
      }
    }
    this.hairColor2 = hairColor2;
    if (this.woman != woman) {
      if (this.obj != null) {
      }
    }
    this.woman = woman;
  }
}

class ent.b.$Station extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: ent.b.Station) {
    if (__ctx.visibilityGroups && 1 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        while (__ctx.getInt() > 0) {
          __ctx.getInt()--;
          // getInt@5133
          var k0 = __ctx.getInt();
          // getInt@5133
          if (__ctx.getInt() == 0) {
            break;
          }
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          while (__ctx.getInt() > 0) {
            reg14++;
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
              // __expand@84
              <none>(alloc_array([missing expr], 0)).__expand(0);
            }
            <none>(alloc_array([missing expr], 0)).array[0] = __ctx.usedStructs(ent.$Ship, ent.$Ship.__clid);
          }
          if (<none>(alloc_array([missing expr], 0)) == null) {
            var v0 = null;
          }
          v0 = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          // set@2579
          new haxe.ds.IntMap@344().set(k0, v0);
        }
      }
      if (new haxe.ds.IntMap@344() == null) {
      } else {
        if (new haxe.ds.IntMap@344() == null) {
        } else {
          if (new haxe.ds.IntMap@344(). == null) {
          }
        }
        // iterator@9445
        while (new hxbit.MapData@937(new haxe.ds.IntMap@344()).iterator().hasNext()) {
          if (new hxbit.MapData@937(new haxe.ds.IntMap@344()) == null) {
          }
          if (new hxbit.MapData@937(new haxe.ds.IntMap@344()). == null) {
            new hxbit.MapData@937(new haxe.ds.IntMap@344()). = new hxbit.MapData@937(new haxe.ds.IntMap@344());
          }
          new hxbit.MapData@937(new haxe.ds.IntMap@344()).iterator().next()["bindHost"](new hxbit.MapData@937(new haxe.ds.IntMap@344()), 0);
        }
      }
      // set_hangars@9505
    } else {
      // set_hangars@9505
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        while (__ctx.getInt() > 0) {
          __ctx.getInt()--;
          // getString@5142
          k0 = __ctx.getString();
          // getInt@5133
          if (__ctx.getInt() == 0) {
            break;
          }
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          while (__ctx.getInt() > 0) {
            reg8++;
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
              // __expand@84
              <none>(alloc_array([missing expr], 0)).__expand(0);
            }
            <none>(alloc_array([missing expr], 0)).array[0] = __ctx.usedStructs(st.$State, st.$State.__clid);
          }
          if (<none>(alloc_array([missing expr], 0)) == null) {
            v0 = null;
          }
          v0 = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          // set@533
          new haxe.ds.StringMap@137().set(k0, v0);
        }
      }
      if (new haxe.ds.StringMap@137() == null) {
      } else {
        if (new haxe.ds.StringMap@137() == null) {
        } else {
          if (new haxe.ds.StringMap@137(). == null) {
          }
        }
        // iterator@9445
        while (new hxbit.MapData@937(new haxe.ds.StringMap@137()).iterator().hasNext()) {
          if (new hxbit.MapData@937(new haxe.ds.StringMap@137()) == null) {
          }
          if (new hxbit.MapData@937(new haxe.ds.StringMap@137()). == null) {
            new hxbit.MapData@937(new haxe.ds.StringMap@137()). = new hxbit.MapData@937(new haxe.ds.StringMap@137());
          }
          new hxbit.MapData@937(new haxe.ds.StringMap@137()).iterator().next()["bindHost"](new hxbit.MapData@937(new haxe.ds.StringMap@137()), 0);
        }
      }
      // set_elementsData@9508
    } else {
      // set_elementsData@9508
    }
    // set_owner@9511
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg7++;
        var e0 = __ctx.usedStructs(ent.b.$StationFloor, ent.b.$StationFloor.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_floors@9514
    if (__ctx.visibilityGroups && 1 != 0) {
      // set_market@9517
    } else {
      // set_market@9517
    }
  }

  dynamic function doSerialize(__this: ent.b.Station) {
    if (__ctx.visibilityGroups && 1 != 0) {
      if (__this.hangars == null) {
      }
      if (__this.hangars.map == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // alloc_bytes@14396
        // allocI32@53
        // keys@2583
        while (__this.hangars.map.keys().hasNext()) {
          // push@302
        }
        // addInt@5121
        __ctx.addInt(reg12.length + 1);
        while (allocI32(alloc_bytes(0), 0).length > 0) {
          if (allocI32(alloc_bytes(0), 0).length <= 0) {
          }
          0++;
          // addInt@5121
          __ctx.addInt(allocI32(alloc_bytes(0), 0).bytes[0 << 2]);
          // get@2580
          if (__this.hangars.map.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]) == null) {
          }
          if (__this.hangars.map.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]).array == null) {
            // addByte@5118
            __ctx.addByte(0);
            break;
          }
          // addInt@5121
          __ctx.addInt(__this.hangars.map.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]).array.length + 1);
          while (__this.hangars.map.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]).array.length > 0) {
            if (__this.hangars.map.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]).array.length <= 0) {
            }
            0++;
            if (__this.hangars.map.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]).array.array[0] == null) {
            }
            if (__this.hangars.map.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]).array.array[0]. == null) {
              __this.hangars.map.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]).array.array[0]. = __this.hangars.map.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]).array.array[0];
            }
            __ctx.input(__this.hangars.map.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]).array.array[0]);
          }
        }
      }
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      if (__this.elementsData == null) {
      }
      if (__this.elementsData.map == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // alloc_array@333
        // <none>@334
        // keys@536
        while (__this.elementsData.map.keys().hasNext()) {
          // push@64
        }
        // addInt@5121
        __ctx.addInt(reg18.length + 1);
        while (<none>(alloc_array([missing expr], 0)).length > 0) {
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          }
          0++;
          // addString@5139
          __ctx.addString(<none>(alloc_array([missing expr], 0)).array[0]);
          // get@532
          if (__this.elementsData.map.get(<none>(alloc_array([missing expr], 0)).array[0]) == null) {
          }
          if (__this.elementsData.map.get(<none>(alloc_array([missing expr], 0)).array[0]).array == null) {
            // addByte@5118
            __ctx.addByte(0);
            break;
          }
          // addInt@5121
          __ctx.addInt(__this.elementsData.map.get(<none>(alloc_array([missing expr], 0)).array[0]).array.length + 1);
          while (__this.elementsData.map.get(<none>(alloc_array([missing expr], 0)).array[0]).array.length > 0) {
            if (__this.elementsData.map.get(<none>(alloc_array([missing expr], 0)).array[0]).array.length <= 0) {
            }
            0++;
            if (__this.elementsData.map.get(<none>(alloc_array([missing expr], 0)).array[0]).array.array[0] == null) {
            }
            if (__this.elementsData.map.get(<none>(alloc_array([missing expr], 0)).array[0]).array.array[0]. == null) {
              __this.elementsData.map.get(<none>(alloc_array([missing expr], 0)).array[0]).array.array[0]. = __this.elementsData.map.get(<none>(alloc_array([missing expr], 0)).array[0]).array.array[0];
            }
            __ctx.input(__this.elementsData.map.get(<none>(alloc_array([missing expr], 0)).array[0]).array.array[0]);
          }
        }
      }
    }
    if (__this.owner == null) {
    } else {
      if (__this.owner. == null) {
        __this.owner. = __this.owner;
      }
    }
    __ctx.input(__this.owner);
    if (__this.floors == null) {
    }
    if (__this.floors.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.floors.array.length + 1);
      while (__this.floors.array.length > 0) {
        if (__this.floors.array.length <= 0) {
        }
        0++;
        if (__this.floors.array.array[0] == null) {
        }
        if (__this.floors.array.array[0]. == null) {
          __this.floors.array.array[0]. = __this.floors.array.array[0];
        }
        __ctx.input(__this.floors.array.array[0]);
      }
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      if (__this.market == null) {
      } else {
        if (__this.market. == null) {
          __this.market. = __this.market;
        }
      }
      __ctx.input(__this.market);
    }
  }

  dynamic function __constructor__(k: shiro.db.State, o: <none>, sk: st.Corpo, _: <none>) {
    // alloc_array@333
    // <none>@334
    this.computers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.lights = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.gameplayInstances = <none>(alloc_array([missing expr], 0));
    this.instanceIds = new haxe.ds.IntMap@344();
    // set_owner@9511
    // __constructor__@5702
    __constructor__(this, s, k, sk);
    // getClass@15771
    if (getClass(this) == ent.b.$Station) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class st.dat.$Piece extends hl.Class {
  var __variants: hl.types.ArrayObj;
  var __clid: Int;

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.dat.Piece");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.dat.$Piece.__variants.length <= clid) {
      null;
    } else {
      st.dat.$Piece.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  dynamic function __constructor__(kind: Int, patches: <none>, variant: hl.types.ArrayBytes_hl_GUID, _: other) {
    if (variant == null) {
    }
    this.subRotation = null;
    this.subTranslation = null;
    this.rotation = null;
    this.position = {x: 0, y: 0, z: 0};
    // alloc_bytes@14396
    // allocI32@53
    this.links = allocI32(alloc_bytes(0), 0);
    this.variant = 0;
    if (this.obj != null) {
    }
    this.id = id;
    // fromKind@1425
    if (this.obj != null) {
    }
    this.guid = fromKind(kind);
    // alloc_bytes@14396
    // allocGUID@59
    while (patches.length > 0) {
      if (patches.length <= 0) {
        var p = 0;
      }
      p = patches.bytes[0 << 3];
      0++;
      // push@98
    }
    if (allocGUID(alloc_bytes(0), 0) == null) {
    }
    if (this.obj != null) {
    }
    if (this.patches != null) {
      // unbindHost@6885
      this.patches.unbindHost();
    }
    this.patches = new hxbit.ArrayProxyData@935(allocGUID(alloc_bytes(0), 0));
    if (new hxbit.ArrayProxyData@935(allocGUID(alloc_bytes(0), 0)) != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      new hxbit.ArrayProxyData@935(allocGUID(alloc_bytes(0), 0)).bindHost(this, 0);
    }
    if (this.obj != null) {
    }
    this.variant = 0;
  }

  dynamic function getMultiSchema(): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.dat.$Piece.__variants.length > 0) {
      if (st.dat.$Piece.__variants.length <= 0) {
        var v = null;
      }
      v = st.dat.$Piece.__variants.array[0];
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
}

class hxbit.$ObjProxy_Ox_Float_y_Float_z_Float extends hl.Class {

  dynamic function __constructor__(y: Float, z: Float, _: Float) {
    if (this.x != x) {
      if (this.obj != null) {
      }
    }
    this.x = x;
    if (this.y != y) {
      if (this.obj != null) {
      }
    }
    this.y = y;
    if (this.z != z) {
      if (this.obj != null) {
      }
    }
    this.z = z;
  }
}

class hxbit.$ObjProxy_5d98f0d527e2f68fa8054ff518cd7f27 extends hl.Class {

  dynamic function __constructor__(data: hxbit.ArrayProxyData, equipmentStates: st.dat.Ship, explorationSkills: hxbit.MapData, ship: hxbit.ArrayProxyData, _: ent.Ship) {
    if (this.obj != null) {
    }
    if (this.combatSkills != null) {
      this.combatSkills.obj = null;
    }
    this.combatSkills = combatSkills;
    if (combatSkills != null) {
      if (this. == null) {
        this. = this;
      }
      combatSkills.obj = this;
      combatSkills.bit = 0;
    }
    if (this.obj != null) {
    }
    if (this.data != null) {
      // unbindHost@6885
      this.data.unbindHost();
    }
    this.data = data;
    if (data != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      data.bindHost(this, 0);
    }
    if (this.obj != null) {
    }
    if (this.equipmentStates != null) {
      // unbindHost@6885
      this.equipmentStates.unbindHost();
    }
    this.equipmentStates = equipmentStates;
    if (equipmentStates != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      equipmentStates.bindHost(this, 0);
    }
    if (this.obj != null) {
    }
    if (this.explorationSkills != null) {
      this.explorationSkills.obj = null;
    }
    this.explorationSkills = explorationSkills;
    if (explorationSkills != null) {
      if (this. == null) {
        this. = this;
      }
      explorationSkills.obj = this;
      explorationSkills.bit = 0;
    }
    if (this.obj != null) {
    }
    this.ship = ship;
  }
}

class hxbit.$ObjProxy_Oinst_Data_InstanceGuid_vars_Dynamic extends hl.Class {

  dynamic function __constructor__(vars: other, _: Dynamic) {
    if (this.obj != null) {
    }
    this.inst = inst;
    if (this.obj != null) {
    }
    this.vars = vars;
  }
}

class st.$CorpoGroup extends hl.Class {
  var __variants: hl.types.ArrayObj;
  var __clid: Int;

  dynamic function __constructor__(_: Int) {
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    if (this.obj != null) {
    }
    if (this.rights != null) {
      // unbindHost@6885
      this.rights.unbindHost();
    }
    this.rights = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
    if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).bindHost(this, 0);
    }
    if (this.obj != null) {
    }
    this.index = index;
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
    var conv = ctx.typeConvert.get("st.CorpoGroup");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$CorpoGroup.__variants.length <= clid) {
      null;
    } else {
      st.$CorpoGroup.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  dynamic function getMultiSchema(): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$CorpoGroup.__variants.length > 0) {
      if (st.$CorpoGroup.__variants.length <= 0) {
        var v = null;
      }
      v = st.$CorpoGroup.__variants.array[0];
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
}

class st.dat.$MissionInfo extends hl.Class {
  var __variants: hl.types.ArrayObj;
  var __clid: Int;

  dynamic function getMultiSchema(): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.dat.$MissionInfo.__variants.length > 0) {
      if (st.dat.$MissionInfo.__variants.length <= 0) {
        var v = null;
      }
      v = st.dat.$MissionInfo.__variants.array[0];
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

  dynamic function __constructor__(_: <none>) {
    this.completed = false;
    if (this.obj != null) {
    }
    if (this.flags != null) {
      // unbindHost@6885
      this.flags.unbindHost();
    }
    this.flags = new hxbit.EnumFlagsData@3487(0);
    if (new hxbit.EnumFlagsData@3487(0) != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      new hxbit.EnumFlagsData@3487(0).bindHost(this, 0);
    }
    // fromKind@1972
    if (this.obj != null) {
    }
    this.guid = fromKind(kind);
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
    var conv = ctx.typeConvert.get("st.dat.MissionInfo");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.dat.$MissionInfo.__variants.length <= clid) {
      null;
    } else {
      st.dat.$MissionInfo.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }
}

class st.service.$EnterLeave extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: st.service.EnterLeave) {}

  dynamic function __constructor__() {
    this.publicInstances = new haxe.ds.StringMap@137();
    // __constructor__@12875
    __constructor__(this);
    // getClass@15771
    if (getClass(this) == st.service.$EnterLeave) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function getDock(player: st.Player): Int {
    if (station.hangars.map == null) {
    } else {
      if (station.hangars.map. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(station.hangars.map).hasNext()) {
      var roomId = new haxe.iterators.MapKeyValueIterator@12961(station.hangars.map).next().key;
      var slots = new haxe.iterators.MapKeyValueIterator@12961(station.hangars.map).next().value;
      if (slots == null) {
      }
      while (slots.array.length > 0) {
        reg15++;
        if (slots.array.length <= 0) {
          var ship = null;
        }
        ship = slots.array.array[0];
        if (ship != null) {
          // allowAccess@9059
          if (ship.allowAccess(player)) {
            return roomId;
          }
        }
      }
    }
    if (station.hangars.map == null) {
    } else {
      if (station.hangars.map. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(station.hangars.map).hasNext()) {
      roomId = new haxe.iterators.MapKeyValueIterator@12961(station.hangars.map).next().key;
      var h = new haxe.iterators.MapKeyValueIterator@12961(station.hangars.map).next().value;
      if (station.dockConfig == null) {
        // initDockConfig@9494
        station.initDockConfig();
      }
      if (station.dockConfig.length > roomId >> 8 && 255) {
        return roomId;
      }
    }
    // getDockIndex@9483
    // _hx_new@17116
    return _hx_new(station.getDockIndex(null), null, null, null);
  }
}

class ent.b.$FoundationPreview extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: ent.b.FoundationPreview) {}

  dynamic function __constructor__(planet: ent.SpaceBase, localPersona: ent.Planet, _: ent.Persona) {
    this.overwrite = false;
    this.databaseFlags = this.databaseFlags || 2;
    // __constructor__@17306
    __constructor__(this, base, planet, "Foundation", localPersona);
    // getClass@15771
    if (getClass(this) == ent.b.$FoundationPreview) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class st.base.$Drone extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: st.base.Drone) {}

  dynamic function __constructor__(routeIdx: st.base.DroneSystem, place: Int, spawnAlongPath: Int, _: Bool) {
    this.currentSpeed = 0;
    this.localUpDir = new h3d.VectorImpl@664(0, 0, 0);
    this.forceHideCarryItem = false;
    // __constructor__@17540
    __constructor__(this, handler.parentState);
    this.databaseFlags = this.databaseFlags || 2;
    this.databaseFlags = this.databaseFlags || 1;
    this.routeIdx = routeIdx;
    this.place = place;
    // set_planet@5511
    // setPositionOnPath@17557
    this.setPositionOnPath(spawnAlongPath);
    // getClass@15771
    if (getClass(this) == st.base.$Drone) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class shiro.db._ObjectDB.ExtendedSchema extends hxbit.Schema {
  var types: hl.types.ArrayBytes_hl_I64;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: shiro.db._ObjectDB.ExtendedSchema) {
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocI64@58
      while (__ctx.getInt() > 0) {
        reg8++;
        // getInt64@362
        var e0 = __ctx.input.getInt64(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 8;
        if (allocI64(alloc_bytes(0), 0).length <= 0) {
          // __expand@162
          allocI64(alloc_bytes(0), 0).__expand(0);
        }
        allocI64(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    __this.types = allocI64(alloc_bytes(0), 0);
  }

  static function __constructor__(sch: shiro.db._ObjectDB.ExtendedSchema, _: hxbit.Schema) {
    // __constructor__@5213
    __constructor__(this);
    if (sch != null) {
      this.fieldsNames = sch.fieldsNames;
      this.fieldsTypes = sch.fieldsTypes;
      this.isFinal = sch.isFinal;
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: shiro.db._ObjectDB.ExtendedSchema) {
    if (__this.types == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.types.length + 1);
      while (__this.types.length > 0) {
        if (__this.types.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(__this.types.bytes[0 << 3]);
      }
    }
  }

  function getCLID(): Int {
    return shiro.db._ObjectDB.$ExtendedSchema.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5205
    this.serialize(__ctx);
    // doSerialize@17622
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5206
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(shiro.db._ObjectDB.$ExtendedSchema.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5207
    this.markReferences(mark, from);
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5208
    this.clearReferences(mark);
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5210
    this.unserialize(__ctx);
    // doUnserialize@17623
    doUnserialize(__ctx, this);
  }
}

class st.$CorpoMember extends hl.Class {
  var __variants: hl.types.ArrayObj;
  var __clid: Int;

  dynamic function getMultiSchema(): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$CorpoMember.__variants.length > 0) {
      if (st.$CorpoMember.__variants.length <= 0) {
        var v = null;
      }
      v = st.$CorpoMember.__variants.array[0];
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
    var conv = ctx.typeConvert.get("st.CorpoMember");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$CorpoMember.__variants.length <= clid) {
      null;
    } else {
      st.$CorpoMember.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  dynamic function __constructor__(g: st.Player, _: Int) {
    if (this.obj != null) {
    }
    this.player = p;
    if (this.obj != null) {
    }
    this.group = g;
  }
}

class st.$CorpoContractStatus extends hl.Class {
  var __variants: hl.types.ArrayObj;
  var __clid: Int;

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.CorpoContractStatus");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$CorpoContractStatus.__variants.length <= clid) {
      null;
    } else {
      st.$CorpoContractStatus.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  dynamic function getMultiSchema(): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$CorpoContractStatus.__variants.length > 0) {
      if (st.$CorpoContractStatus.__variants.length <= 0) {
        var v = null;
      }
      v = st.$CorpoContractStatus.__variants.array[0];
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

  dynamic function __constructor__(by: st.CorpoContract, time: st.Player, cycle: Float, _: Int) {
    // genUID@20691
    if (this.obj != null) {
    }
    this.uid = this.genUID();
    if (this.obj != null) {
    }
    this.contract = contract;
    if (this.obj != null) {
    }
    this.acceptedBy = by;
    if (this.obj != null) {
    }
    this.startTime = time;
    if (this.obj != null) {
    }
    this.startCycle = cycle;
  }
}

class hxbit.$ObjProxy_Oitem_st_Item_progress_Float extends hl.Class {

  dynamic function __constructor__(progress: st.ItemBase, _: Float) {
    if (this.obj != null) {
    }
    this.item = item;
    if (this.progress != progress) {
      if (this.obj != null) {
      }
    }
    this.progress = progress;
  }
}

class hxbit.ObjProxy_Oitem_st_Item_progress_Float {
  var obj: other;
  var bit: Int;
  var item: st.ItemBase;
  var progress: Float;
  var : other;
  var : other;

  static function __constructor__(item: hxbit.ObjProxy_Oitem_st_Item_progress_Float, progress: st.ItemBase, _: Float) {
    if (this.obj != null) {
    }
    this.item = item;
    if (this.progress != progress) {
      if (this.obj != null) {
      }
    }
    this.progress = progress;
  }

  function get___value(): other {
    return this;
  }

  function mark() {
    if (this.obj != null) {
    }
  }

  function networkSetBitCond(_: Int) {
    if (this.obj != null) {
    }
  }

  function bindHost(bit: other, _: Int) {
    this.obj = obj;
    this.bit = bit;
  }

  function unbindHost() {
    this.obj = null;
  }

  function toString(): <none> {
    // objToString@6886
    return objToString(this);
  }

  function set_item(_: st.ItemBase): st.ItemBase {
    if (this.obj != null) {
    }
    this.item = v;
    return v;
  }

  function set_progress(_: Float): Float {
    if (this.progress != v) {
      if (this.obj != null) {
      }
    }
    this.progress = v;
    return v;
  }

  function __load(_: other) {
    if (this.obj != null) {
    }
    this.item = v.item;
    if (this.progress != v.progress) {
      if (this.obj != null) {
      }
    }
    this.progress = v.progress;
  }

  function __string(): hl.Bytes {
    // toString@21985
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class hxbit.$ObjProxy_3c7426248b9d7e317e92caba3e73daf1 extends hl.Class {

  dynamic function __constructor__(from: Float, item: ent.b.BaseBuilding, to: st.ItemBase, transferIndex: ent.b.BaseBuilding, _: Int) {
    if (this.deployTime != deployTime) {
      if (this.obj != null) {
      }
    }
    this.deployTime = deployTime;
    if (this.obj != null) {
    }
    this.from = from;
    if (this.obj != null) {
    }
    this.item = item;
    if (this.obj != null) {
    }
    this.to = to;
    if (this.transferIndex != transferIndex) {
      if (this.obj != null) {
      }
    }
    this.transferIndex = transferIndex;
  }
}

class hxbit.$ObjProxy_7fafc905719f16215866369cbd8e1984 extends hl.Class {

  dynamic function __constructor__(durationExtra: Int, durationFruit: Int, plant: Int, progress: other, progressDeath: Int, progressExtra: Int, progressFruit: Int, _: Int) {
    if (this.duration != duration) {
      if (this.obj != null) {
      }
    }
    this.duration = duration;
    if (this.durationExtra != durationExtra) {
      if (this.obj != null) {
      }
    }
    this.durationExtra = durationExtra;
    if (this.durationFruit != durationFruit) {
      if (this.obj != null) {
      }
    }
    this.durationFruit = durationFruit;
    if (this.obj != null) {
    }
    this.plant = plant;
    if (this.progress != progress) {
      if (this.obj != null) {
      }
    }
    this.progress = progress;
    if (this.progressDeath != progressDeath) {
      if (this.obj != null) {
      }
    }
    this.progressDeath = progressDeath;
    if (this.progressExtra != progressExtra) {
      if (this.obj != null) {
      }
    }
    this.progressExtra = progressExtra;
    if (this.progressFruit != progressFruit) {
      if (this.obj != null) {
      }
    }
    this.progressFruit = progressFruit;
  }
}

class ent.$Npc extends hl.Class {
  var ACTION_BLEND_DURATION: Float;
  var __clid: Int;

  dynamic function doUnserialize(__this: ent.Npc) {}

  dynamic function __constructor__(parent: <none>, _: ent.Building) {
    this.isRotating = false;
    // __constructor__@10548
    __constructor__(this, kind, parent);
    // getClass@15771
    if (getClass(this) == ent.$Npc) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function isSitPose(): Bool {
    // indexOf@5
    if (pose.indexOf("Sit", null) != -1) {
    }
    return false;
  }
}

class hxbit.$ObjProxy_c30c5093743d57e78676f36a14a44208 extends hl.Class {

  dynamic function __constructor__(coeff: Float, cumulated: Float, cumulatedNorm: Float, pos: Float, score: other, _: Float) {
    if (this.affinity != affinity) {
      if (this.obj != null) {
      }
    }
    this.affinity = affinity;
    if (this.coeff != coeff) {
      if (this.obj != null) {
      }
    }
    this.coeff = coeff;
    if (this.cumulated != cumulated) {
      if (this.obj != null) {
      }
    }
    this.cumulated = cumulated;
    if (this.cumulatedNorm != cumulatedNorm) {
      if (this.obj != null) {
      }
    }
    this.cumulatedNorm = cumulatedNorm;
    if (this.obj != null) {
    }
    this.pos = pos;
    if (this.score != score) {
      if (this.obj != null) {
      }
    }
    this.score = score;
  }
}

class hxbit.$ObjProxy_56deb5c58e9e08ca4cdd18aaad4b7c92 extends hl.Class {

  dynamic function __constructor__(item: Float, level: other, ready: Int, start: Bool, _: Float) {
    if (this.end != end) {
      if (this.obj != null) {
      }
    }
    this.end = end;
    if (this.obj != null) {
    }
    this.item = item;
    if (this.level != level) {
      if (this.obj != null) {
      }
    }
    this.level = level;
    if (this.ready != ready) {
      if (this.obj != null) {
      }
    }
    this.ready = ready;
    if (this.start != start) {
      if (this.obj != null) {
      }
    }
    this.start = start;
  }
}

class hxbit.$ObjProxy_da041b8ca14d9ed95753950598a04459 extends hl.Class {

  dynamic function __constructor__(exportItem: ent.Building, exportLimit: st.ItemBase, slotIndex: Int, _: Int) {
    if (this.obj != null) {
    }
    this.building = building;
    if (this.obj != null) {
    }
    this.exportItem = exportItem;
    if (this.exportLimit != exportLimit) {
      if (this.obj != null) {
      }
    }
    this.exportLimit = exportLimit;
    if (this.slotIndex != slotIndex) {
      if (this.obj != null) {
      }
    }
    this.slotIndex = slotIndex;
  }
}

class st.$SpaceRoute extends hl.Class {
  var __variants: hl.types.ArrayObj;
  var __clid: Int;

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.SpaceRoute");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$SpaceRoute.__variants.length <= clid) {
      null;
    } else {
      st.$SpaceRoute.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  dynamic function getMultiSchema(): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$SpaceRoute.__variants.length > 0) {
      if (st.$SpaceRoute.__variants.length <= 0) {
        var v = null;
      }
      v = st.$SpaceRoute.__variants.array[0];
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

  dynamic function __constructor__() {
    this.state = [unknown enum variant];
    if (this.obj != null) {
    }
    this.cargo = _hx_new();
  }

  dynamic function getCorpoFromBuilding(): st.Corpo {
    // check@14
    var pad = if (ent.b.$ShuttlePad.check(b)) {
      b;
    } else {
      null;
    };
    if (pad == null) {
      return null;
    }
    // check@14
    if (ent.$SpaceBase.check(pad.parentState)) {
    }
    // get_owner@17122
    var corpo = null.get_owner();
    if (corpo.singlePlayer != null) {
      return corpo.singlePlayer.nameRef.corpo;
    }
    return corpo;
  }

  dynamic function createInactive(slotIndex: Int, shuttle: st.ItemBase): st.SpaceRoute {
    var r = new st.SpaceRoute@5484();
    if (r.obj != null) {
    }
    if (r.dst != null) {
    }
    if (new hxbit.ObjProxy_da041b8ca14d9ed95753950598a04459@5485(b, null, -1, slotIndex) != null) {
      if (r == null) {
      } else {
        if (r. == null) {
        }
      }
    }
    if (r.obj != null) {
    }
    r.state = [unknown enum variant];
    if (r.obj != null) {
    }
    r.shuttle = shuttle;
    return r;
  }

  dynamic function makeUnusedSlotIndex(): Int {
    if (0 > i) {
      // thrown@23
      throw thrown("Slot index must be positive")
    }
    return -i - 1;
  }

  dynamic function decodeUnusedSlotIndex(): Int {
    if (0 <= i) {
      // thrown@23
      throw thrown("Not an unused slot index")
    }
    return -i - 1;
  }
}

class hxbit.ObjProxy_da041b8ca14d9ed95753950598a04459 {
  var obj: other;
  var bit: Int;
  var building: ent.Building;
  var exportItem: st.ItemBase;
  var exportLimit: Int;
  var slotIndex: Int;
  var : other;
  var : other;

  static function __constructor__(building: hxbit.ObjProxy_da041b8ca14d9ed95753950598a04459, exportItem: ent.Building, exportLimit: st.ItemBase, slotIndex: Int, _: Int) {
    if (this.obj != null) {
    }
    this.building = building;
    if (this.obj != null) {
    }
    this.exportItem = exportItem;
    if (this.exportLimit != exportLimit) {
      if (this.obj != null) {
      }
    }
    this.exportLimit = exportLimit;
    if (this.slotIndex != slotIndex) {
      if (this.obj != null) {
      }
    }
    this.slotIndex = slotIndex;
  }

  function get___value(): other {
    return this;
  }

  function mark() {
    if (this.obj != null) {
    }
  }

  function networkSetBitCond(_: Int) {
    if (this.obj != null) {
    }
  }

  function bindHost(bit: other, _: Int) {
    this.obj = obj;
    this.bit = bit;
  }

  function unbindHost() {
    this.obj = null;
  }

  function toString(): <none> {
    // objToString@6886
    return objToString(this);
  }

  function set_building(_: ent.Building): ent.Building {
    if (this.obj != null) {
    }
    this.building = v;
    return v;
  }

  function set_exportItem(_: st.ItemBase): st.ItemBase {
    if (this.obj != null) {
    }
    this.exportItem = v;
    return v;
  }

  function set_exportLimit(_: Int): Int {
    if (this.exportLimit != v) {
      if (this.obj != null) {
      }
    }
    this.exportLimit = v;
    return v;
  }

  function set_slotIndex(_: Int): Int {
    if (this.slotIndex != v) {
      if (this.obj != null) {
      }
    }
    this.slotIndex = v;
    return v;
  }

  function __load(_: other) {
    if (this.obj != null) {
    }
    this.building = v.building;
    if (this.obj != null) {
    }
    this.exportItem = v.exportItem;
    if (this.exportLimit != v.exportLimit) {
      if (this.obj != null) {
      }
    }
    this.exportLimit = v.exportLimit;
    if (this.slotIndex != v.slotIndex) {
      if (this.obj != null) {
      }
    }
    this.slotIndex = v.slotIndex;
  }

  function __string(): hl.Bytes {
    // toString@26963
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class ent.$SecurityCamera extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: ent.SecurityCamera) {}

  dynamic function __constructor__(parent: <none>, _: ent.Building) {
    this.frameCounter = 0;
    // __constructor__@10548
    __constructor__(this, kind, parent);
    // getClass@15771
    if (getClass(this) == ent.$SecurityCamera) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class hxbit.$Macros extends hl.Class {
  var PREFIX_VARS: haxe.ds.StringMap;
  var IGNORED_META: haxe.ds.StringMap;
  var VISIBILITY_VALUES: hl.types.ArrayDyn;
  var CUSTOM_GETTERS: hl.types.ArrayObj;
  var SERIALIZABLES: haxe.ds.StringMap;
  var UNSERIALIZABLES: haxe.ds.StringMap;

  dynamic function initVisibility() {
    hxbit.$Macros.VISIBILITY_VALUES = vis;
  }

  dynamic function iterType(f: Function) {
    switch (t.constructorIndex) {
      case 7:
        var k = t.0;
        var v = t.1;
        f(k);
        f(v);
      case 8:
        t = t.0;
        f(t);
      case 9:
        var fields = t.0;
        while (fields.length > 0) {
          if (fields.length <= 0) {
            var tf = null;
          }
          tf = fields.array[0];
          0++;
          f(tf.type);
        }
      case 10:
        t = t.0;
        f(t);
      case 11:
        t = t.0;
        f(t);
      case 12:
        t = t.0;
        f(t);
      case 20:
        t = t.0;
        f(t);
    }
  }

  dynamic function makeEnumPath(): <none> {
    // split@7
    // join@61
    name = name.split(".").join("_");
    // charAt@2
    // toUpperCase@0
    // substr@8
    // __add__@21
    name = name.charAt(0).toUpperCase() + name.substr(1, null);
    // __add__@21
    return "hxbit.enumSer." + name;
  }
}

class hxbit.$ObjProxy_Ocount_Int_id_Int_planet_hxbit_UID extends hl.Class {

  dynamic function __constructor__(id: Int, planet: Int, _: other) {
    if (this.count != count) {
      if (this.obj != null) {
      }
    }
    this.count = count;
    if (this.id != id) {
      if (this.obj != null) {
      }
    }
    this.id = id;
    if (this.planet != planet) {
      if (this.obj != null) {
      }
    }
    this.planet = planet;
  }
}

class hxbit.$ObjProxy_Ocount_Int_it_Data_ItemGuid extends hl.Class {

  dynamic function __constructor__(it: Int, _: other) {
    if (this.count != count) {
      if (this.obj != null) {
      }
    }
    this.count = count;
    if (this.obj != null) {
    }
    this.it = it;
  }
}

class hxbit.$ObjProxy_ae675966e5b4c36b6d47dff135f5f259 extends hl.Class {

  dynamic function __constructor__(holder: Bool, system: ent.b.PathwayHolder, x: ent.System, y: Float, z: Float, _: Float) {
    if (this.available != available) {
      if (this.obj != null) {
      }
    }
    this.available = available;
    if (this.obj != null) {
    }
    this.holder = holder;
    if (this.obj != null) {
    }
    this.system = system;
    if (this.x != x) {
      if (this.obj != null) {
      }
    }
    this.x = x;
    if (this.y != y) {
      if (this.obj != null) {
      }
    }
    this.y = y;
    if (this.z != z) {
      if (this.obj != null) {
      }
    }
    this.z = z;
  }
}

class hxbit.$ObjProxy_fda831656fe95a268cbc47b5eab630db extends hl.Class {

  dynamic function __constructor__(current2: Int, eventsFlags: Int, vars: Int, _: Dynamic) {
    if (this.current != current) {
      if (this.obj != null) {
      }
    }
    this.current = current;
    if (this.current2 != current2) {
      if (this.obj != null) {
      }
    }
    this.current2 = current2;
    if (this.eventsFlags != eventsFlags) {
      if (this.obj != null) {
      }
    }
    this.eventsFlags = eventsFlags;
    if (this.obj != null) {
    }
    this.vars = vars;
  }
}

class st.$PlayerProgressTData extends hl.Class {
  var __variants: hl.types.ArrayObj;
  var __clid: Int;

  dynamic function getMultiSchema(): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$PlayerProgressTData.__variants.length > 0) {
      if (st.$PlayerProgressTData.__variants.length <= 0) {
        var v = null;
      }
      v = st.$PlayerProgressTData.__variants.array[0];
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
    var conv = ctx.typeConvert.get("st.PlayerProgressTData");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$PlayerProgressTData.__variants.length <= clid) {
      null;
    } else {
      st.$PlayerProgressTData.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.softShopLog = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocGUID@59
    this.unlockedCustos = allocGUID(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.attributes = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocGUID@59
    this.completedInstances = allocGUID(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocGUID@59
    this.completedTutorialContracts = allocGUID(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocI32@53
    this.completedMissionsFlags = allocI32(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocGUID@59
    this.completedMissions = allocGUID(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocGUID@59
    this.finishedCrafts = allocGUID(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocGUID@59
    this.permits = allocGUID(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocGUID@59
    this.deployedBuildings = allocGUID(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.knownBlueprints = <none>(alloc_array([missing expr], 0));
    this.knownSectors = new haxe.ds.Int64Map@156();
    this.knownPlants = new haxe.ds.Int64Map@156();
    this.knownResources = new haxe.ds.Int64Map@156();
    this.knownItems = new haxe.ds.Int64Map@156();
  }
}

class st.PlayerProgressTData {
  var knownItems: haxe.ds.Int64Map;
  var knownResources: haxe.ds.Int64Map;
  var knownPlants: haxe.ds.Int64Map;
  var knownSectors: haxe.ds.Int64Map;
  var knownBlueprints: hl.types.ArrayObj;
  var deployedBuildings: hl.types.ArrayBytes_hl_GUID;
  var permits: hl.types.ArrayBytes_hl_GUID;
  var finishedCrafts: hl.types.ArrayBytes_hl_GUID;
  var completedMissions: hl.types.ArrayBytes_hl_GUID;
  var completedMissionsFlags: hl.types.ArrayBytes_Int;
  var completedTutorialContracts: hl.types.ArrayBytes_hl_GUID;
  var completedInstances: hl.types.ArrayBytes_hl_GUID;
  var attributes: hl.types.ArrayObj;
  var totalBoughtValue: Float;
  var totalSoldValue: Float;
  var locateInstanceUses: Int;
  var unlockedCustos: hl.types.ArrayBytes_hl_GUID;
  var softMoney: Int;
  var softShopLog: hl.types.ArrayObj;
  var : other;
  static var __variants: hl.types.ArrayObj;
  static var __clid: Int;

  static function getMultiSchema(forSave: other): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$PlayerProgressTData.__variants.length > 0) {
      if (st.$PlayerProgressTData.__variants.length <= 0) {
        var v = null;
      }
      v = st.$PlayerProgressTData.__variants.array[0];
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
    var conv = ctx.typeConvert.get("st.PlayerProgressTData");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$PlayerProgressTData.__variants.length <= clid) {
      null;
    } else {
      st.$PlayerProgressTData.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  static function __constructor__(_: st.PlayerProgressTData) {
    // alloc_array@333
    // <none>@334
    this.softShopLog = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocGUID@59
    this.unlockedCustos = allocGUID(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.attributes = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocGUID@59
    this.completedInstances = allocGUID(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocGUID@59
    this.completedTutorialContracts = allocGUID(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocI32@53
    this.completedMissionsFlags = allocI32(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocGUID@59
    this.completedMissions = allocGUID(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocGUID@59
    this.finishedCrafts = allocGUID(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocGUID@59
    this.permits = allocGUID(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocGUID@59
    this.deployedBuildings = allocGUID(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.knownBlueprints = <none>(alloc_array([missing expr], 0));
    this.knownSectors = new haxe.ds.Int64Map@156();
    this.knownPlants = new haxe.ds.Int64Map@156();
    this.knownResources = new haxe.ds.Int64Map@156();
    this.knownItems = new haxe.ds.Int64Map@156();
  }

  function getCLID(): Int {
    return st.$PlayerProgressTData.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // set@533
    __ctx.usedStructs.set("st.PlayerProgressTData", true);
    // getCLID@41738
    // addByte@5118
    __ctx.addByte(this.getCLID());
    if (this.knownItems == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_bytes@14396
      // allocGUID@59
      // keys@598
      while (this.knownItems.keys().hasNext()) {
        // push@98
      }
      // addInt@5121
      __ctx.addInt(reg14.length + 1);
      while (allocGUID(alloc_bytes(0), 0).length > 0) {
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]);
        // get@595
        // addInt@5121
        __ctx.addInt(this.knownItems.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]));
      }
    }
    if (this.knownResources == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_bytes@14396
      // allocGUID@59
      // keys@598
      while (this.knownResources.keys().hasNext()) {
        // push@98
      }
      // addInt@5121
      __ctx.addInt(reg14.length + 1);
      while (allocGUID(alloc_bytes(0), 0).length > 0) {
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]);
        // get@595
        // addInt@5121
        __ctx.addInt(this.knownResources.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]));
      }
    }
    if (this.knownPlants == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_bytes@14396
      // allocGUID@59
      // keys@598
      while (this.knownPlants.keys().hasNext()) {
        // push@98
      }
      // addInt@5121
      __ctx.addInt(reg14.length + 1);
      while (allocGUID(alloc_bytes(0), 0).length > 0) {
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]);
        // get@595
        // addInt@5121
        __ctx.addInt(this.knownPlants.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]));
      }
    }
    if (this.knownSectors == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_bytes@14396
      // allocGUID@59
      // keys@598
      while (this.knownSectors.keys().hasNext()) {
        // push@98
      }
      // addInt@5121
      __ctx.addInt(reg14.length + 1);
      while (allocGUID(alloc_bytes(0), 0).length > 0) {
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]);
        // get@595
        // addInt@5121
        __ctx.addInt(this.knownSectors.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]));
      }
    }
    if (this.knownBlueprints == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.knownBlueprints.length + 1);
      while (this.knownBlueprints.length > 0) {
        if (this.knownBlueprints.length <= 0) {
        }
        0++;
        if (this.knownBlueprints.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // serialize@22856
        this.knownBlueprints.array[0].serialize(__ctx);
      }
    }
    if (this.deployedBuildings == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.deployedBuildings.length + 1);
      while (this.deployedBuildings.length > 0) {
        if (this.deployedBuildings.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(this.deployedBuildings.bytes[0 << 3]);
      }
    }
    if (this.permits == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.permits.length + 1);
      while (this.permits.length > 0) {
        if (this.permits.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(this.permits.bytes[0 << 3]);
      }
    }
    if (this.finishedCrafts == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.finishedCrafts.length + 1);
      while (this.finishedCrafts.length > 0) {
        if (this.finishedCrafts.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(this.finishedCrafts.bytes[0 << 3]);
      }
    }
    if (this.completedMissions == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.completedMissions.length + 1);
      while (this.completedMissions.length > 0) {
        if (this.completedMissions.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(this.completedMissions.bytes[0 << 3]);
      }
    }
    if (this.completedMissionsFlags == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.completedMissionsFlags.length + 1);
      while (this.completedMissionsFlags.length > 0) {
        if (this.completedMissionsFlags.length <= 0) {
        }
        0++;
        // addInt@5121
        __ctx.addInt(this.completedMissionsFlags.bytes[0 << 2]);
      }
    }
    if (this.completedTutorialContracts == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.completedTutorialContracts.length + 1);
      while (this.completedTutorialContracts.length > 0) {
        if (this.completedTutorialContracts.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(this.completedTutorialContracts.bytes[0 << 3]);
      }
    }
    if (this.completedInstances == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.completedInstances.length + 1);
      while (this.completedInstances.length > 0) {
        if (this.completedInstances.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(this.completedInstances.bytes[0 << 3]);
      }
    }
    if (this.attributes == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.attributes.length + 1);
      while (this.attributes.length > 0) {
        if (this.attributes.length <= 0) {
        }
        0++;
        if (this.attributes.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // serialize@18884
        this.attributes.array[0].serialize(__ctx);
      }
    }
    // addFloat@5124
    __ctx.addFloat(this.totalBoughtValue);
    // addFloat@5124
    __ctx.addFloat(this.totalSoldValue);
    // addInt@5121
    __ctx.addInt(this.locateInstanceUses);
    if (this.unlockedCustos == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.unlockedCustos.length + 1);
      while (this.unlockedCustos.length > 0) {
        if (this.unlockedCustos.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(this.unlockedCustos.bytes[0 << 3]);
      }
    }
    // addInt@5121
    __ctx.addInt(this.softMoney);
    if (this.softShopLog == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.softShopLog.length + 1);
      while (this.softShopLog.length > 0) {
        if (this.softShopLog.length <= 0) {
        }
        0++;
        if (this.softShopLog.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        if (this.softShopLog.array[0].date != null) {
        }
        // addInt@5121
        __ctx.addInt(0 || 1 + 1);
        // addInt64@5123
        __ctx.addInt64(this.softShopLog.array[0].custoId);
        if (0 || 1 && 1 != 0) {
          // addString@5139
          __ctx.addString(this.softShopLog.array[0].date);
        }
        // addInt@5121
        __ctx.addInt(this.softShopLog.array[0].softMoneyCost);
      }
    }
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
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "custoId", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "date", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "softMoneyCost", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.knownBlueprints != null) {
      while (this.knownBlueprints.length > 0) {
        if (this.knownBlueprints.length <= 0) {
          var __val = null;
        }
        __val = this.knownBlueprints.array[0];
        0++;
        if (__val != null) {
          // markReferences@22858
          __val.markReferences(mark, from);
        }
      }
    }
    if (this.attributes != null) {
      while (this.attributes.length > 0) {
        if (this.attributes.length <= 0) {
          __val = null;
        }
        __val = this.attributes.array[0];
        0++;
        if (__val != null) {
          // markReferences@18886
          __val.markReferences(mark, from);
        }
      }
    }
  }

  function clearReferences(_: Int) {
    var __arr = this.knownBlueprints;
    if (__arr != null) {
      while (__arr.length > 0) {
        if (__arr.length <= 0) {
          var __val = null;
        }
        __val = __arr.array[0];
        var i = 0;
        i++;
        if (__val != null) {
          // clearReferences@22859
          __val.clearReferences(mark);
        }
      }
    }
    __arr = this.attributes;
    if (__arr != null) {
      while (__arr.length > 0) {
        if (__arr.length <= 0) {
          __val = null;
        }
        __val = __arr.array[0];
        i = 0;
        i++;
        if (__val != null) {
          // clearReferences@18887
          __val.clearReferences(mark);
        }
      }
    }
  }

  function unserializeInit() {
    this.knownItems = new haxe.ds.Int64Map@156();
    this.knownResources = new haxe.ds.Int64Map@156();
    this.knownPlants = new haxe.ds.Int64Map@156();
    this.knownSectors = new haxe.ds.Int64Map@156();
    // alloc_array@333
    // <none>@334
    this.knownBlueprints = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocGUID@59
    this.deployedBuildings = allocGUID(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocGUID@59
    this.permits = allocGUID(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocGUID@59
    this.finishedCrafts = allocGUID(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocGUID@59
    this.completedMissions = allocGUID(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocI32@53
    this.completedMissionsFlags = allocI32(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocGUID@59
    this.completedTutorialContracts = allocGUID(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocGUID@59
    this.completedInstances = allocGUID(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.attributes = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocGUID@59
    this.unlockedCustos = allocGUID(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.softShopLog = <none>(alloc_array([missing expr], 0));
  }

  function unserialize(_: hxbit.Serializer) {
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        var k0 = __ctx.input.getInt64(__ctx.inPos);
        // getInt@5133
        var v0 = __ctx.getInt();
        // set@594
        new haxe.ds.Int64Map@156().set(k0, v0);
      }
    }
    this.knownItems = new haxe.ds.Int64Map@156();
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        k0 = __ctx.input.getInt64(__ctx.inPos);
        // getInt@5133
        v0 = __ctx.getInt();
        // set@594
        new haxe.ds.Int64Map@156().set(k0, v0);
      }
    }
    this.knownResources = new haxe.ds.Int64Map@156();
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        k0 = __ctx.input.getInt64(__ctx.inPos);
        // getInt@5133
        v0 = __ctx.getInt();
        // set@594
        new haxe.ds.Int64Map@156().set(k0, v0);
      }
    }
    this.knownPlants = new haxe.ds.Int64Map@156();
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        k0 = __ctx.input.getInt64(__ctx.inPos);
        // getInt@5133
        v0 = __ctx.getInt();
        // set@594
        new haxe.ds.Int64Map@156().set(k0, v0);
      }
    }
    this.knownSectors = new haxe.ds.Int64Map@156();
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg10++;
        reg17++;
        __ctx.inPos = reg17;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          var e0 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@6700
        e0 = doUnserialize(__ctx);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    this.knownBlueprints = <none>(alloc_array([missing expr], 0));
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocGUID@59
      while (__ctx.getInt() > 0) {
        reg10++;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        e0 = __ctx.input.getInt64(__ctx.inPos);
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          // __expand@128
          allocGUID(alloc_bytes(0), 0).__expand(0);
        }
        allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    this.deployedBuildings = allocGUID(alloc_bytes(0), 0);
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocGUID@59
      while (__ctx.getInt() > 0) {
        reg10++;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        e0 = __ctx.input.getInt64(__ctx.inPos);
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          // __expand@128
          allocGUID(alloc_bytes(0), 0).__expand(0);
        }
        allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    this.permits = allocGUID(alloc_bytes(0), 0);
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocGUID@59
      while (__ctx.getInt() > 0) {
        reg10++;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        e0 = __ctx.input.getInt64(__ctx.inPos);
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          // __expand@128
          allocGUID(alloc_bytes(0), 0).__expand(0);
        }
        allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    this.finishedCrafts = allocGUID(alloc_bytes(0), 0);
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocGUID@59
      while (__ctx.getInt() > 0) {
        reg10++;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        e0 = __ctx.input.getInt64(__ctx.inPos);
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          // __expand@128
          allocGUID(alloc_bytes(0), 0).__expand(0);
        }
        allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    this.completedMissions = allocGUID(alloc_bytes(0), 0);
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocI32@53
      while (__ctx.getInt() > 0) {
        reg10++;
        // getInt@5133
        e0 = __ctx.getInt();
        if (allocI32(alloc_bytes(0), 0).length <= 0) {
          // __expand@332
          allocI32(alloc_bytes(0), 0).__expand(0);
        }
        allocI32(alloc_bytes(0), 0).bytes[0 << 2] = e0;
      }
    }
    this.completedMissionsFlags = allocI32(alloc_bytes(0), 0);
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocGUID@59
      while (__ctx.getInt() > 0) {
        reg10++;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        e0 = __ctx.input.getInt64(__ctx.inPos);
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          // __expand@128
          allocGUID(alloc_bytes(0), 0).__expand(0);
        }
        allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    this.completedTutorialContracts = allocGUID(alloc_bytes(0), 0);
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocGUID@59
      while (__ctx.getInt() > 0) {
        reg10++;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        e0 = __ctx.input.getInt64(__ctx.inPos);
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          // __expand@128
          allocGUID(alloc_bytes(0), 0).__expand(0);
        }
        allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    this.completedInstances = allocGUID(alloc_bytes(0), 0);
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg10++;
        reg17++;
        __ctx.inPos = reg17;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          e0 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@18890
        e0 = doUnserialize(__ctx);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    this.attributes = <none>(alloc_array([missing expr], 0));
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    this.totalBoughtValue = __ctx.input.getFloat(__ctx.inPos);
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    this.totalSoldValue = __ctx.input.getFloat(__ctx.inPos);
    // getInt@5133
    this.locateInstanceUses = __ctx.getInt();
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocGUID@59
      while (__ctx.getInt() > 0) {
        reg10++;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        e0 = __ctx.input.getInt64(__ctx.inPos);
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          // __expand@128
          allocGUID(alloc_bytes(0), 0).__expand(0);
        }
        allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    this.unlockedCustos = allocGUID(alloc_bytes(0), 0);
    // getInt@5133
    this.softMoney = __ctx.getInt();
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
          e0 = null;
        }
        __ctx.getInt()--;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        if (__ctx.getInt() && 1 != 0) {
          // getString@5142
        }
        // getInt@5133
        e0 = {custoId: __ctx.input.getInt64(__ctx.inPos), date: __ctx.getString(), softMoneyCost: __ctx.getInt()};
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    this.softShopLog = <none>(alloc_array([missing expr], 0));
  }

  function loadFrom(_: st.PlayerProgress) {
    if (value.knownItems == null) {
    }
    this.knownItems = value.knownItems.map;
    if (value.knownResources == null) {
    }
    this.knownResources = value.knownResources.map;
    if (value.knownPlants == null) {
    }
    this.knownPlants = value.knownPlants.map;
    if (value.knownBlueprints == null) {
    }
    this.knownBlueprints = value.knownBlueprints.array;
    if (value.deployedBuildings == null) {
    }
    this.deployedBuildings = value.deployedBuildings.array;
    if (value.permits == null) {
    }
    this.permits = value.permits.array;
    if (value.finishedCrafts == null) {
    }
    this.finishedCrafts = value.finishedCrafts.array;
    if (value.completedMissions == null) {
    }
    this.completedMissions = value.completedMissions.array;
    if (value.completedMissionsFlags == null) {
    }
    this.completedMissionsFlags = value.completedMissionsFlags.array;
    if (value.completedTutorialContracts == null) {
    }
    this.completedTutorialContracts = value.completedTutorialContracts.array;
    if (value.completedInstances == null) {
    }
    this.completedInstances = value.completedInstances.array;
    if (value.attributes == null) {
    }
    this.attributes = value.attributes.array;
    this.totalBoughtValue = value.totalBoughtValue;
    this.totalSoldValue = value.totalSoldValue;
    this.locateInstanceUses = value.locateInstanceUses;
    if (value.unlockedCustos == null) {
    }
    this.unlockedCustos = value.unlockedCustos.array;
    this.softMoney = value.softMoney;
    if (value.softShopLog == null) {
    }
    this.softShopLog = value.softShopLog.array;
  }

  function saveTo(_: st.PlayerProgress) {
    if (this.knownItems == null) {
    } else {
      if (this.knownItems == null) {
      } else {
        if (this.knownItems. == null) {
        }
      }
    }
    // set_knownItems@11442
    if (this.knownResources == null) {
    } else {
      if (this.knownResources == null) {
      } else {
        if (this.knownResources. == null) {
        }
      }
    }
    // set_knownResources@11353
    if (this.knownPlants == null) {
    } else {
      if (this.knownPlants == null) {
      } else {
        if (this.knownPlants. == null) {
        }
      }
    }
    // set_knownPlants@11447
    if (this.knownBlueprints == null) {
    }
    // set_knownBlueprints@11453
    if (this.deployedBuildings == null) {
    }
    // set_deployedBuildings@11456
    if (this.permits == null) {
    }
    // set_permits@11384
    if (this.finishedCrafts == null) {
    }
    // set_finishedCrafts@11461
    if (this.completedMissions == null) {
    }
    // set_completedMissions@11464
    if (this.completedMissionsFlags == null) {
    }
    // set_completedMissionsFlags@11467
    if (this.completedTutorialContracts == null) {
    }
    // set_completedTutorialContracts@11470
    if (this.completedInstances == null) {
    }
    // set_completedInstances@11473
    if (this.attributes == null) {
    } else {
      while (this.attributes.length > 0) {
        if (this.attributes.length <= 0) {
        }
        0++;
        if (this.attributes.array[0] != null) {
          if (new hxbit.ArrayProxyData@935(this.attributes) == null) {
          }
          if (new hxbit.ArrayProxyData@935(this.attributes). == null) {
            new hxbit.ArrayProxyData@935(this.attributes). = new hxbit.ArrayProxyData@935(this.attributes);
          }
          // bindHost@6884
          this.attributes.array[0].bindHost(new hxbit.ArrayProxyData@935(this.attributes), 0);
        }
      }
    }
    // set_attributes@11478
    // set_totalBoughtValue@11481
    // set_totalSoldValue@11484
    // set_locateInstanceUses@11496
    if (this.unlockedCustos == null) {
    }
    // set_unlockedCustos@11499
    // set_softMoney@11304
    if (this.softShopLog == null) {
    }
    // set_softShopLog@11507
  }
}

class st.dat.ShipBlueprint {
  var ship: st.dat.Ship;
  var __uid: other;
  var __mark: Int;
  var : other;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.dat.ShipBlueprint) {
    reg5++;
    __ctx.inPos = reg5;
    // get@351
    if (__ctx.input.get(__ctx.inPos) == 0) {
      __this.ship = null;
    } else {
      __ctx.inPos--;
      __ctx.inPos = __ctx.inPos;
      // doUnserialize@10809
      __this.ship = doUnserialize(__ctx);
    }
  }

  static function __constructor__(_: st.dat.ShipBlueprint) {
    // get_value@15807
    // set_value@14402
    // get_value@15807
    // get_value@15807
    this.__uid = get_value(hxbit.$Serializer.__SEQ) << 52 || get_value(hxbit.$Serializer.__UID);
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.dat.ShipBlueprint) {
    var v = __this.ship;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // serialize@10793
      v.serialize(__ctx);
    }
  }

  function getCLID(): Int {
    return st.dat.$ShipBlueprint.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // doSerialize@41898
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    var schema = new hxbit.Schema@825();
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(st.dat.$ShipBlueprint.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    this.__mark = this.__mark && mark >> 16 || mark && 65535;
    if (this.ship != null) {
      // markReferences@10795
      this.ship.markReferences(mark, from);
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    this.__mark = this.__mark && mark >> 16 || mark && 65535;
    if (this.ship != null) {
      // clearReferences@10796
      this.ship.clearReferences(mark);
    }
  }

  function unserializeInit() {}

  function unserialize(_: hxbit.Serializer) {
    // doUnserialize@41899
    doUnserialize(__ctx, this);
  }
}

class hxbit.enumSer.$Ent_DamageSource extends hl.Class {

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("ent.DamageSource");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        var _u = ctx.usedStructs(ent.$Unit, ent.$Unit.__clid);
        return Unit(_u);
        // getInt@5133
        var _resId = ctx.getInt();
        return Resource(_resId);
        return [unknown enum variant];
    }
  }

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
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
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "u", opt: false, type: PSerializable("ent.Unit")};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "resId", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    return s;
  }

  dynamic function doMarkReferences(mark: Int, from: other) {
    if (value != null) {
      switch (value.constructorIndex) {
        case 8:
          var u = value.0;
          if (u != null) {
            u.__bits1(mark, from);
          }
        case 9:
          var resId = value.0;
      }
    }
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          // addByte@5118
          ctx.addByte(2);
        case 2:
          // addByte@5118
          ctx.addByte(3);
        case 3:
          // addByte@5118
          ctx.addByte(4);
        case 4:
          // addByte@5118
          ctx.addByte(5);
        case 5:
          // addByte@5118
          ctx.addByte(6);
        case 6:
          // addByte@5118
          ctx.addByte(7);
        case 7:
          // addByte@5118
          ctx.addByte(8);
        case 8:
          var _u = v.0;
          // addByte@5118
          ctx.addByte(9);
          if (_u == null) {
          } else {
            if (_u. == null) {
              _u. = _u;
            }
          }
          ctx.input(_u);
        case 9:
          var _resId = v.0;
          // addByte@5118
          ctx.addByte(10);
          // addInt@5121
          ctx.addInt(_resId);
        case 10:
          // addByte@5118
          ctx.addByte(11);
      }
    }
  }

  dynamic function doClearReferences(mark: Int): other {
    if (__value == null) {
      return null;
    }
    switch (__value.constructorIndex) {
      default:
        return __value;
        var u = __value.0;
        var __changed = false;
        if (u != null) {
          if (u.__mark && -2147483648 != 0) {
            u = null;
            __changed = true;
          } else {
            u.__bits2(mark);
          }
        }
        if (__changed) {
          return Unit(u);
        }
        return __value;
        var resId = __value.0;
        __changed = false;
        if (__changed) {
          return Resource(resId);
        }
        return __value;
    }
  }
}

class hxbit.enumSer.$Ent_ElementStatus extends hl.Class {

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("ent.ElementStatus");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        return [unknown enum variant];
        return [unknown enum variant];
        var _persona = ctx.usedStructs(ent.$Persona, ent.$Persona.__clid);
        return Picked(_persona);
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }

  dynamic function doMarkReferences(mark: Int, from: other) {
    if (value != null) {
      if (value.constructorIndex == 2) {
        var persona = value.0;
        if (persona != null) {
          // markReferences@10148
          persona.markReferences(mark, from);
        }
      }
    }
  }

  dynamic function doClearReferences(mark: Int): other {
    if (__value == null) {
      return null;
    }
    if (__value.constructorIndex == 2) {
      var persona = __value.0;
      var __changed = false;
      if (persona != null) {
        if (persona.__mark && -2147483648 != 0) {
          persona = null;
          __changed = true;
        } else {
          // clearReferences@10149
          persona.clearReferences(mark);
        }
      }
      if (__changed) {
        return Picked(persona);
      }
      return __value;
    }
    return __value;
  }

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "persona", opt: false, type: PSerializable("ent.Persona")};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    return s;
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          // addByte@5118
          ctx.addByte(2);
        case 2:
          var _persona = v.0;
          // addByte@5118
          ctx.addByte(3);
          if (_persona == null) {
          } else {
            if (_persona. == null) {
              _persona. = _persona;
            }
          }
          ctx.input(_persona);
        case 3:
          // addByte@5118
          ctx.addByte(4);
        case 4:
          // addByte@5118
          ctx.addByte(5);
        case 5:
          // addByte@5118
          ctx.addByte(6);
      }
    }
  }
}

class hxbit.enumSer.$Ent_InHandItem extends hl.Class {

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "item", opt: false, type: PStruct("st.ItemBase")};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "el", opt: false, type: PSerializable("ent.Element")};
    // <none>@334
    // push@64
    // push@64
    return s;
  }

  dynamic function doClearReferences(mark: Int): other {
    if (__value == null) {
      return null;
    }
    switch (__value.constructorIndex) {
      case 0:
        var item = __value.0;
        var __changed = false;
        if (item != null) {
          item.<field20>(mark);
        }
        if (__changed) {
          return Tool(item);
        }
        return __value;
        var el = __value.0;
        __changed = false;
        if (el != null) {
          if (el.__mark && -2147483648 != 0) {
            el = null;
            __changed = true;
          } else {
            el.__bits2(mark);
          }
        }
        if (__changed) {
          return Element(el);
        }
        return __value;
    }
    return null;
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          var _item = v.0;
          // addByte@5118
          ctx.addByte(1);
          v = _item;
          if (v == null) {
            // addByte@5118
            ctx.addByte(0);
          }
        case 1:
          var _el = v.0;
          // addByte@5118
          ctx.addByte(2);
          if (_el == null) {
          } else {
            if (_el. == null) {
              _el. = _el;
            }
          }
          ctx.input(_el);
      }
    }
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("ent.InHandItem");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        reg4++;
        ctx.inPos = reg4;
        // get@351
        var v0 = if (ctx.input.get(ctx.inPos) == 0) {
          null;
        } else {
          ctx.inPos--;
          ctx.inPos = ctx.inPos;
          // doUnserialize@6700
          doUnserialize(ctx);
        };
        return Tool(v0);
        var _el = ctx.usedStructs(ent.$Element, ent.$Element.__clid);
        return Element(_el);
    }
  }

  dynamic function doMarkReferences(mark: Int, from: other) {
    if (value != null) {
      switch (value.constructorIndex) {
        case 0:
          var item = value.0;
          if (item != null) {
            item.<field19>(mark, from);
          }
        case 1:
          var el = value.0;
          if (el != null) {
            el.__bits1(mark, from);
          }
      }
    }
  }
}

class hxbit.enumSer.$Ent_JobKind extends hl.Class {

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          // addByte@5118
          ctx.addByte(2);
        case 2:
          // addByte@5118
          ctx.addByte(3);
        case 3:
          // addByte@5118
          ctx.addByte(4);
        case 4:
          // addByte@5118
          ctx.addByte(5);
      }
    }
  }

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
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
    return s;
  }

  dynamic function doMarkReferences(mark: Int, from: other) {}

  dynamic function doClearReferences(mark: Int): other {
    return __value;
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("ent.JobKind");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }
}

class hxbit.enumSer.$Ent_MissionOp extends hl.Class {

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("ent.MissionOp");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }

  dynamic function doClearReferences(mark: Int): other {
    return __value;
  }

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // push@64
    return s;
  }

  dynamic function doMarkReferences(mark: Int, from: other) {}

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          // addByte@5118
          ctx.addByte(2);
      }
    }
  }
}

class hxbit.enumSer.$Ent_PersonaLocation extends hl.Class {

  dynamic function doClearReferences(mark: Int): other {
    if (__value == null) {
      return null;
    }
    switch (__value.constructorIndex) {
      default:
        return __value;
        var st = __value.0;
        var room = __value.1;
        var __changed = false;
        if (st != null) {
          if (st.__mark && -2147483648 != 0) {
            st = null;
            __changed = true;
          } else {
            // clearReferences@9501
            st.clearReferences(mark);
          }
        }
        if (__changed) {
          return InStation(st, room);
        }
        return __value;
        var p = __value.0;
        __changed = false;
        if (p != null) {
          if (p.__mark && -2147483648 != 0) {
            p = null;
            __changed = true;
          } else {
            p.__bits2(mark);
          }
        }
        if (__changed) {
          return PlanetWalk(p);
        }
        return __value;
        var b = __value.0;
        __changed = false;
        if (b != null) {
          if (b.__mark && -2147483648 != 0) {
            b = null;
            __changed = true;
          } else {
            // clearReferences@9612
            b.clearReferences(mark);
          }
        }
        if (__changed) {
          return InInstance(b);
        }
        return __value;
    }
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("ent.PersonaLocation");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        return [unknown enum variant];
        var _st = ctx.usedStructs(ent.b.$Station, ent.b.$Station.__clid);
        // getInt@5133
        var v0 = ctx.getInt();
        return InStation(_st, v0);
        var _p = ctx.usedStructs(ent.$Planet, ent.$Planet.__clid);
        return PlanetWalk(_p);
        var _b = ctx.usedStructs(ent.b.$InstanceBuilding, ent.b.$InstanceBuilding.__clid);
        return InInstance(_b);
    }
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          var _st = v.0;
          var _room = v.1;
          // addByte@5118
          ctx.addByte(2);
          if (_st == null) {
          } else {
            if (_st. == null) {
              _st. = _st;
            }
          }
          ctx.input(_st);
          // addInt@5121
          ctx.addInt(_room);
        case 2:
          var _p = v.0;
          // addByte@5118
          ctx.addByte(3);
          if (_p == null) {
          } else {
            if (_p. == null) {
              _p. = _p;
            }
          }
          ctx.input(_p);
        case 3:
          var _b = v.0;
          // addByte@5118
          ctx.addByte(4);
          if (_b == null) {
          } else {
            if (_b. == null) {
              _b. = _b;
            }
          }
          ctx.input(_b);
      }
    }
  }

  dynamic function doMarkReferences(mark: Int, from: other) {
    if (value != null) {
      switch (value.constructorIndex) {
        case 1:
          var st = value.0;
          var room = value.1;
          if (st != null) {
            // markReferences@9500
            st.markReferences(mark, from);
          }
        case 2:
          var p = value.0;
          if (p != null) {
            p.__bits1(mark, from);
          }
        case 3:
          var b = value.0;
          if (b != null) {
            // markReferences@9611
            b.markReferences(mark, from);
          }
      }
    }
  }

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "st", opt: false, type: PSerializable("ent.b.Station")};
    alloc_array([missing expr], 2)[1] = {name: "room", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "p", opt: false, type: PSerializable("ent.Planet")};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "b", opt: false, type: PSerializable("ent.b.InstanceBuilding")};
    // <none>@334
    // push@64
    // push@64
    return s;
  }
}

class hxbit.enumSer.$Ent_ShipStatus extends hl.Class {

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "sta", opt: false, type: PSerializable("ent.b.Station")};
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "room", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "slot", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 2)[1] = {name: "dockingAccess", opt: true, type: PObj(<none>(alloc_array([missing expr], 2)))};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "p", opt: false, type: PSerializable("ent.Planet")};
    alloc_array([missing expr], 2)[1] = {name: "landingPad", opt: true, type: PSerializable("ent.b.LandingPad")};
    // <none>@334
    // push@64
    // push@64
    return s;
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("ent.ShipStatus");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        return [unknown enum variant];
        var _sta = ctx.usedStructs(ent.b.$Station, ent.b.$Station.__clid);
        // getInt@5133
        var fbits = ctx.getInt();
        var _dockingAccess = if (fbits == 0) {
          null;
        } else {
          fbits--;
          // getInt@5133
          var v1 = ctx.getInt();
          var room_ = v1;
          // getInt@5133
          var slot_ = ctx.getInt();
          {room: room_, slot: slot_};
        };
        return Docked(_sta, _dockingAccess);
        var _p = ctx.usedStructs(ent.$Planet, ent.$Planet.__clid);
        var _landingPad = ctx.usedStructs(ent.b.$LandingPad, ent.b.$LandingPad.__clid);
        return Landed(_p, _landingPad);
    }
  }

  dynamic function doMarkReferences(mark: Int, from: other) {
    if (value != null) {
      switch (value.constructorIndex) {
        case 1:
          var sta = value.0;
          var dockingAccess = value.1;
          if (sta != null) {
            // markReferences@9500
            sta.markReferences(mark, from);
          }
        case 2:
          var p = value.0;
          var landingPad = value.1;
          if (p != null) {
            p.__bits1(mark, from);
          }
          if (landingPad != null) {
            landingPad.__bits1(mark, from);
          }
      }
    }
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          var _sta = v.0;
          var _dockingAccess = v.1;
          // addByte@5118
          ctx.addByte(2);
          if (_sta == null) {
          } else {
            if (_sta. == null) {
              _sta. = _sta;
            }
          }
          ctx.input(_sta);
          if (_dockingAccess == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            var fbits = 0;
            // addInt@5121
            ctx.addInt(fbits + 1);
            // addInt@5121
            ctx.addInt(_dockingAccess.room);
            // addInt@5121
            ctx.addInt(_dockingAccess.slot);
          }
        case 2:
          var _p = v.0;
          var _landingPad = v.1;
          // addByte@5118
          ctx.addByte(3);
          if (_p == null) {
          } else {
            if (_p. == null) {
              _p. = _p;
            }
          }
          ctx.input(_p);
          if (_landingPad == null) {
          } else {
            if (_landingPad. == null) {
              _landingPad. = _landingPad;
            }
          }
          ctx.input(_landingPad);
      }
    }
  }

  dynamic function doClearReferences(mark: Int): other {
    if (__value == null) {
      return null;
    }
    switch (__value.constructorIndex) {
      default:
        return __value;
        var sta = __value.0;
        var dockingAccess = __value.1;
        var __changed = false;
        if (sta != null) {
          if (sta.__mark && -2147483648 != 0) {
            sta = null;
            __changed = true;
          } else {
            // clearReferences@9501
            sta.clearReferences(mark);
          }
        }
        if (__changed) {
          return Docked(sta, dockingAccess);
        }
        return __value;
        var p = __value.0;
        var landingPad = __value.1;
        __changed = false;
        if (p != null) {
          if (p.__mark && -2147483648 != 0) {
            p = null;
            __changed = true;
          } else {
            p.__bits2(mark);
          }
        }
        if (landingPad != null) {
          if (landingPad.__mark && -2147483648 != 0) {
            landingPad = null;
            __changed = true;
          } else {
            // clearReferences@10586
            landingPad.clearReferences(mark);
          }
        }
        if (__changed) {
          return Landed(p, landingPad);
        }
        return __value;
    }
  }
}

class hxbit.enumSer.$Ent_TargetKind extends hl.Class {

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = {name: "eid", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 4)[1] = {name: "x", opt: true, type: PNull([unknown enum variant])};
    alloc_array([missing expr], 4)[2] = {name: "y", opt: true, type: PNull([unknown enum variant])};
    alloc_array([missing expr], 4)[3] = {name: "z", opt: true, type: PNull([unknown enum variant])};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = {name: "planet", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 5)[1] = {name: "resId", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 5)[2] = {name: "x", opt: true, type: PNull([unknown enum variant])};
    alloc_array([missing expr], 5)[3] = {name: "y", opt: true, type: PNull([unknown enum variant])};
    alloc_array([missing expr], 5)[4] = {name: "z", opt: true, type: PNull([unknown enum variant])};
    // <none>@334
    // push@64
    // push@64
    return s;
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          var _x = v.0;
          var _y = v.1;
          var _z = v.2;
          // addByte@5118
          ctx.addByte(1);
          // addFloat@5124
          ctx.addFloat(_x);
          // addFloat@5124
          ctx.addFloat(_y);
          // addFloat@5124
          ctx.addFloat(_z);
        case 1:
          _x = v.0;
          _y = v.1;
          _z = v.2;
          // addByte@5118
          ctx.addByte(2);
          // addFloat@5124
          ctx.addFloat(_x);
          // addFloat@5124
          ctx.addFloat(_y);
          // addFloat@5124
          ctx.addFloat(_z);
        case 2:
          var _eid = v.0;
          _x = v.1;
          _y = v.2;
          _z = v.3;
          // addByte@5118
          ctx.addByte(3);
          // addInt64@5123
          ctx.addInt64(_eid);
          if (_x == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            // addByte@5118
            ctx.addByte(1);
            // addFloat@5124
            ctx.addFloat(_x);
          }
          if (_y == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            // addByte@5118
            ctx.addByte(1);
            // addFloat@5124
            ctx.addFloat(_y);
          }
          if (_z == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            // addByte@5118
            ctx.addByte(1);
            // addFloat@5124
            ctx.addFloat(_z);
          }
        case 3:
          var _planet = v.0;
          var _resId = v.1;
          _x = v.2;
          _y = v.3;
          _z = v.4;
          // addByte@5118
          ctx.addByte(4);
          // addInt64@5123
          ctx.addInt64(_planet);
          // addInt@5121
          ctx.addInt(_resId);
          if (_x == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            // addByte@5118
            ctx.addByte(1);
            // addFloat@5124
            ctx.addFloat(_x);
          }
          if (_y == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            // addByte@5118
            ctx.addByte(1);
            // addFloat@5124
            ctx.addFloat(_y);
          }
          if (_z == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            // addByte@5118
            ctx.addByte(1);
            // addFloat@5124
            ctx.addFloat(_z);
          }
      }
    }
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("ent.TargetKind");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        // getFloat@358
        var _x = ctx.input.getFloat(ctx.inPos);
        ctx.inPos = ctx.inPos + 4;
        // getFloat@358
        var _y = ctx.input.getFloat(ctx.inPos);
        ctx.inPos = ctx.inPos + 4;
        // getFloat@358
        var _z = ctx.input.getFloat(ctx.inPos);
        ctx.inPos = ctx.inPos + 4;
        return TPoint(_x, _y, _z);
        // getFloat@358
        _x = ctx.input.getFloat(ctx.inPos);
        ctx.inPos = ctx.inPos + 4;
        // getFloat@358
        _y = ctx.input.getFloat(ctx.inPos);
        ctx.inPos = ctx.inPos + 4;
        // getFloat@358
        _z = ctx.input.getFloat(ctx.inPos);
        ctx.inPos = ctx.inPos + 4;
        return TDirection(_x, _y, _z);
        // getInt64@362
        var _eid = ctx.input.getInt64(ctx.inPos);
        ctx.inPos = ctx.inPos + 8;
        reg4++;
        ctx.inPos = reg4;
        // get@351
        _x = if (ctx.input.get(ctx.inPos) == 0) {
          null;
        } else {
          // getFloat@358
          ctx.inPos = ctx.inPos + 4;
          ctx.input.getFloat(ctx.inPos);
        };
        reg4++;
        ctx.inPos = reg4;
        // get@351
        _y = if (ctx.input.get(ctx.inPos) == 0) {
          null;
        } else {
          // getFloat@358
          ctx.inPos = ctx.inPos + 4;
          ctx.input.getFloat(ctx.inPos);
        };
        reg4++;
        ctx.inPos = reg4;
        // get@351
        _z = if (ctx.input.get(ctx.inPos) == 0) {
          null;
        } else {
          // getFloat@358
          ctx.inPos = ctx.inPos + 4;
          ctx.input.getFloat(ctx.inPos);
        };
        return TEntity(_eid, _x, _y, _z);
        // getInt64@362
        var _planet = ctx.input.getInt64(ctx.inPos);
        ctx.inPos = ctx.inPos + 8;
        // getInt@5133
        var _resId = ctx.getInt();
        reg24++;
        ctx.inPos = reg24;
        // get@351
        _x = if (ctx.input.get(ctx.inPos) == 0) {
          null;
        } else {
          // getFloat@358
          ctx.inPos = ctx.inPos + 4;
          ctx.input.getFloat(ctx.inPos);
        };
        reg24++;
        ctx.inPos = reg24;
        // get@351
        _y = if (ctx.input.get(ctx.inPos) == 0) {
          null;
        } else {
          // getFloat@358
          ctx.inPos = ctx.inPos + 4;
          ctx.input.getFloat(ctx.inPos);
        };
        reg24++;
        ctx.inPos = reg24;
        // get@351
        _z = if (ctx.input.get(ctx.inPos) == 0) {
          null;
        } else {
          // getFloat@358
          ctx.inPos = ctx.inPos + 4;
          ctx.input.getFloat(ctx.inPos);
        };
        return TResource(_planet, _resId, _x, _y, _z);
    }
  }

  dynamic function doMarkReferences(mark: Int, from: other) {
    if (value != null) {
    }
  }

  dynamic function doClearReferences(mark: Int): other {
    if (__value == null) {
      return null;
    }
    switch (__value.constructorIndex) {
      case 0:
        var x = __value.0;
        var y = __value.1;
        var z = __value.2;
        var __changed = false;
        if (__changed) {
          return TPoint(x, y, z);
        }
        return __value;
        x = __value.0;
        y = __value.1;
        z = __value.2;
        __changed = false;
        if (__changed) {
          return TDirection(x, y, z);
        }
        return __value;
        var eid = __value.0;
        x = __value.1;
        y = __value.2;
        z = __value.3;
        __changed = false;
        if (__changed) {
          return TEntity(eid, x, y, z);
        }
        return __value;
        var planet = __value.0;
        var resId = __value.1;
        x = __value.2;
        y = __value.3;
        z = __value.4;
        __changed = false;
        if (__changed) {
          return TResource(planet, resId, x, y, z);
        }
        return __value;
    }
    return null;
  }
}

class hxbit.enumSer.$Ent_b_InstanceOrigin extends hl.Class {

  dynamic function doMarkReferences(mark: Int, from: other) {
    if (value != null) {
      switch (value.constructorIndex) {
        case 0:
          var e = value.0;
          var seed = value.1;
          if (e != null) {
            // markReferences@9655
            e.markReferences(mark, from);
          }
        case 1:
          var s = value.0;
          if (s != null) {
            // markReferences@9500
            s.markReferences(mark, from);
          }
      }
    }
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          var _e = v.0;
          var _seed = v.1;
          // addByte@5118
          ctx.addByte(1);
          if (_e == null) {
          } else {
            if (_e. == null) {
              _e. = _e;
            }
          }
          ctx.input(_e);
          // addInt@5121
          ctx.addInt(_seed);
        case 1:
          var _s = v.0;
          // addByte@5118
          ctx.addByte(2);
          if (_s == null) {
          } else {
            if (_s. == null) {
              _s. = _s;
            }
          }
          ctx.input(_s);
      }
    }
  }

  dynamic function doClearReferences(mark: Int): other {
    if (__value == null) {
      return null;
    }
    switch (__value.constructorIndex) {
      case 0:
        var e = __value.0;
        var seed = __value.1;
        var __changed = false;
        if (e != null) {
          if (e.__mark && -2147483648 != 0) {
            e = null;
            __changed = true;
          } else {
            // clearReferences@9656
            e.clearReferences(mark);
          }
        }
        if (__changed) {
          return Entrance(e, seed);
        }
        return __value;
        var s = __value.0;
        __changed = false;
        if (s != null) {
          if (s.__mark && -2147483648 != 0) {
            s = null;
            __changed = true;
          } else {
            // clearReferences@9501
            s.clearReferences(mark);
          }
        }
        if (__changed) {
          return Station(s);
        }
        return __value;
    }
    return null;
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("ent.b.InstanceOrigin");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        var _e = ctx.usedStructs(ent.b.$InstanceEntrance, ent.b.$InstanceEntrance.__clid);
        // getInt@5133
        var _seed = ctx.getInt();
        return Entrance(_e, _seed);
        var _s = ctx.usedStructs(ent.b.$Station, ent.b.$Station.__clid);
        return Station(_s);
    }
  }

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "e", opt: false, type: PSerializable("ent.b.InstanceEntrance")};
    alloc_array([missing expr], 2)[1] = {name: "seed", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "s", opt: false, type: PSerializable("ent.b.Station")};
    // <none>@334
    // push@64
    // push@64
    return s;
  }
}

class hxbit.enumSer.$Ent_b_InstanceState extends hl.Class {

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("ent.b.InstanceState");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          // addByte@5118
          ctx.addByte(2);
      }
    }
  }

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // push@64
    return s;
  }

  dynamic function doMarkReferences(mark: Int, from: other) {}

  dynamic function doClearReferences(mark: Int): other {
    return __value;
  }
}

class hxbit.enumSer.$Hxbit_PropTypeDesc extends hl.Class {

  dynamic function doMarkReferences(mark: Int, from: other) {
    if (value != null) {
      switch (value.constructorIndex) {
        case 5:
          var name = value.0;
        case 6:
          name = value.0;
        case 7:
          var k = value.0;
          var v = value.1;
          if (k != null) {
            // doMarkReferences@36141
            doMarkReferences(k, mark, from);
          }
          if (v != null) {
            // doMarkReferences@36141
            doMarkReferences(v, mark, from);
          }
        case 8:
          k = value.0;
          if (k != null) {
            // doMarkReferences@36141
            doMarkReferences(k, mark, from);
          }
        case 9:
          var fields = value.0;
          if (fields != null) {
            while (fields.length > 0) {
              if (fields.length <= 0) {
                var __val = null;
              }
              __val = fields.array[0];
              0++;
              if (__val != null) {
                if (__val.type != null) {
                  // doMarkReferences@36141
                  doMarkReferences(__val.type, mark, from);
                }
              }
            }
          }
        case 10:
          k = value.0;
          if (k != null) {
            // doMarkReferences@36141
            doMarkReferences(k, mark, from);
          }
        case 11:
          k = value.0;
          if (k != null) {
            // doMarkReferences@36141
            doMarkReferences(k, mark, from);
          }
        case 12:
          var t = value.0;
          if (t != null) {
            // doMarkReferences@36141
            doMarkReferences(t, mark, from);
          }
        case 16:
          t = value.0;
          if (t != null) {
            // doMarkReferences@36141
            doMarkReferences(t, mark, from);
          }
        case 18:
          name = value.0;
        case 19:
          name = value.0;
          fields = value.1;
          if (fields != null) {
            while (fields.length > 0) {
              if (fields.length <= 0) {
                __val = null;
              }
              __val = fields.array[0];
              0++;
              if (__val != null) {
                if (__val.type != null) {
                  // doMarkReferences@36141
                  doMarkReferences(__val.type, mark, from);
                }
              }
            }
          }
        case 20:
          k = value.0;
          if (k != null) {
            // doMarkReferences@36141
            doMarkReferences(k, mark, from);
          }
        case 21:
          k = value.0;
          if (k != null) {
            // doMarkReferences@36141
            doMarkReferences(k, mark, from);
          }
        case 22:
          name = value.0;
        case 24:
          var mode = value.0;
          var args = value.1;
          var ret = value.2;
          if (mode != null) {
            // doMarkReferences@36180
            doMarkReferences(mode, mark, from);
          }
          if (args != null) {
            while (args.length > 0) {
              if (args.length <= 0) {
                __val = null;
              }
              __val = args.array[0];
              0++;
              if (__val != null) {
                // doMarkReferences@36141
                doMarkReferences(__val, mark, from);
              }
            }
          }
          if (ret != null) {
            // doMarkReferences@36141
            doMarkReferences(ret, mark, from);
          }
      }
    }
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("hxbit.PropTypeDesc");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        // getString@5142
        var _name = ctx.getString();
        return PSerializable(_name);
        // getString@5142
        _name = ctx.getString();
        return PEnum(_name);
        // doUnserialize@36140
        var __e = doUnserialize(ctx);
        var _k = __e;
        // doUnserialize@36140
        __e = doUnserialize(ctx);
        var _v = __e;
        return PMap(_k, _v);
        // doUnserialize@36140
        __e = doUnserialize(ctx);
        return PArray(__e);
        // getInt@5133
        if (ctx.getInt() == 0) {
          var _fields = null;
        } else {
          ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          _fields = <none>(alloc_array([missing expr], 0));
          while (ctx.getInt() > 0) {
            reg24++;
            // getInt@5133
            if (ctx.getInt() == 0) {
              var e0 = null;
            }
            ctx.getInt()--;
            if (ctx.getInt() && 1 != 0) {
              // getString@5142
            }
            reg27++;
            ctx.inPos = reg27;
            // get@351
            if (ctx.input.get(ctx.inPos) != 0) {
            }
            if (ctx.getInt() && 2 != 0) {
              // doUnserialize@36140
            }
            e0 = {name: ctx.getString(), opt: false, type: doUnserialize(ctx)};
            if (_fields.length <= 0) {
              // __expand@84
              _fields.__expand(0);
            }
            _fields.array[0] = e0;
          }
        }
        return PObj(_fields);
        // doUnserialize@36140
        __e = doUnserialize(ctx);
        return PAlias(__e);
        // doUnserialize@36140
        __e = doUnserialize(ctx);
        return PVector(__e);
        // doUnserialize@36140
        __e = doUnserialize(ctx);
        return PNull(__e);
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        // doUnserialize@36140
        __e = doUnserialize(ctx);
        return PFlags(__e);
        return [unknown enum variant];
        // getString@5142
        _name = ctx.getString();
        return PSerInterface(_name);
        // getString@5142
        _name = ctx.getString();
        // getInt@5133
        if (ctx.getInt() == 0) {
          _fields = null;
        } else {
          ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          _fields = <none>(alloc_array([missing expr], 0));
          while (ctx.getInt() > 0) {
            reg24++;
            // getInt@5133
            if (ctx.getInt() == 0) {
              e0 = null;
            }
            ctx.getInt()--;
            if (ctx.getInt() && 1 != 0) {
              // getString@5142
            }
            if (ctx.getInt() && 2 != 0) {
              // doUnserialize@36140
            }
            e0 = {name: ctx.getString(), type: doUnserialize(ctx)};
            if (_fields.length <= 0) {
              // __expand@84
              _fields.__expand(0);
            }
            _fields.array[0] = e0;
          }
        }
        return POldStruct(_name, _fields);
        // doUnserialize@36140
        __e = doUnserialize(ctx);
        return PAliasCDB(__e);
        // doUnserialize@36140
        __e = doUnserialize(ctx);
        return PNoSave(__e);
        // getString@5142
        _name = ctx.getString();
        return PStruct(_name);
        return [unknown enum variant];
        // doUnserialize@36178
        __e = doUnserialize(ctx);
        var _mode = __e;
        // getInt@5133
        if (ctx.getInt() == 0) {
          var _args = null;
        } else {
          ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          _args = <none>(alloc_array([missing expr], 0));
          while (ctx.getInt() > 0) {
            reg24++;
            // doUnserialize@36140
            e0 = doUnserialize(ctx);
            if (_args.length <= 0) {
              // __expand@84
              _args.__expand(0);
            }
            _args.array[0] = e0;
          }
        }
        // doUnserialize@36140
        __e = doUnserialize(ctx);
        return PRPC(_mode, _args, __e);
    }
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          // addByte@5118
          ctx.addByte(2);
        case 2:
          // addByte@5118
          ctx.addByte(3);
        case 3:
          // addByte@5118
          ctx.addByte(4);
        case 4:
          // addByte@5118
          ctx.addByte(5);
        case 5:
          var _name = v.0;
          // addByte@5118
          ctx.addByte(6);
          // addString@5139
          ctx.addString(_name);
        case 6:
          _name = v.0;
          // addByte@5118
          ctx.addByte(7);
          // addString@5139
          ctx.addString(_name);
        case 7:
          var _k = v.0;
          var _v = v.1;
          // addByte@5118
          ctx.addByte(8);
          // set@533
          ctx.usedEnums.set("hxbit.PropTypeDesc", true);
          // doSerialize@36139
          doSerialize(ctx, _k);
          // set@533
          ctx.usedEnums.set("hxbit.PropTypeDesc", true);
          // doSerialize@36139
          doSerialize(ctx, _v);
        case 8:
          _k = v.0;
          // addByte@5118
          ctx.addByte(9);
          // set@533
          ctx.usedEnums.set("hxbit.PropTypeDesc", true);
          // doSerialize@36139
          doSerialize(ctx, _k);
        case 9:
          var _fields = v.0;
          // addByte@5118
          ctx.addByte(10);
          if (_fields == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            // addInt@5121
            ctx.addInt(_fields.length + 1);
            while (_fields.length > 0) {
              if (_fields.length <= 0) {
              }
              0++;
              if (_fields.array[0] == null) {
                // addByte@5118
                ctx.addByte(0);
              }
              if (_fields.array[0].name != null) {
              }
              if (_fields.array[0].type != null) {
              }
              // addInt@5121
              ctx.addInt(0 || 1 || 2 + 1);
              if (0 || 1 || 2 && 1 != 0) {
                // addString@5139
                ctx.addString(_fields.array[0].name);
              }
              // addBool@5126
              ctx.addBool(_fields.array[0].opt);
              if (0 || 1 || 2 && 2 != 0) {
                // set@533
                ctx.usedEnums.set("hxbit.PropTypeDesc", true);
                // doSerialize@36139
                doSerialize(ctx, _fields.array[0].type);
              }
            }
          }
        case 10:
          _k = v.0;
          // addByte@5118
          ctx.addByte(11);
          // set@533
          ctx.usedEnums.set("hxbit.PropTypeDesc", true);
          // doSerialize@36139
          doSerialize(ctx, _k);
        case 11:
          _k = v.0;
          // addByte@5118
          ctx.addByte(12);
          // set@533
          ctx.usedEnums.set("hxbit.PropTypeDesc", true);
          // doSerialize@36139
          doSerialize(ctx, _k);
        case 12:
          var _t = v.0;
          // addByte@5118
          ctx.addByte(13);
          // set@533
          ctx.usedEnums.set("hxbit.PropTypeDesc", true);
          // doSerialize@36139
          doSerialize(ctx, _t);
        case 13:
          // addByte@5118
          ctx.addByte(14);
        case 14:
          // addByte@5118
          ctx.addByte(15);
        case 15:
          // addByte@5118
          ctx.addByte(16);
        case 16:
          _t = v.0;
          // addByte@5118
          ctx.addByte(17);
          // set@533
          ctx.usedEnums.set("hxbit.PropTypeDesc", true);
          // doSerialize@36139
          doSerialize(ctx, _t);
        case 17:
          // addByte@5118
          ctx.addByte(18);
        case 18:
          _name = v.0;
          // addByte@5118
          ctx.addByte(19);
          // addString@5139
          ctx.addString(_name);
        case 19:
          _name = v.0;
          _fields = v.1;
          // addByte@5118
          ctx.addByte(20);
          // addString@5139
          ctx.addString(_name);
          if (_fields == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            // addInt@5121
            ctx.addInt(_fields.length + 1);
            while (_fields.length > 0) {
              if (_fields.length <= 0) {
              }
              0++;
              if (_fields.array[0] == null) {
                // addByte@5118
                ctx.addByte(0);
              }
              if (_fields.array[0].name != null) {
              }
              if (_fields.array[0].type != null) {
              }
              // addInt@5121
              ctx.addInt(0 || 1 || 2 + 1);
              if (0 || 1 || 2 && 1 != 0) {
                // addString@5139
                ctx.addString(_fields.array[0].name);
              }
              if (0 || 1 || 2 && 2 != 0) {
                // set@533
                ctx.usedEnums.set("hxbit.PropTypeDesc", true);
                // doSerialize@36139
                doSerialize(ctx, _fields.array[0].type);
              }
            }
          }
        case 20:
          _k = v.0;
          // addByte@5118
          ctx.addByte(21);
          // set@533
          ctx.usedEnums.set("hxbit.PropTypeDesc", true);
          // doSerialize@36139
          doSerialize(ctx, _k);
        case 21:
          _k = v.0;
          // addByte@5118
          ctx.addByte(22);
          // set@533
          ctx.usedEnums.set("hxbit.PropTypeDesc", true);
          // doSerialize@36139
          doSerialize(ctx, _k);
        case 22:
          _name = v.0;
          // addByte@5118
          ctx.addByte(23);
          // addString@5139
          ctx.addString(_name);
        case 23:
          // addByte@5118
          ctx.addByte(24);
        case 24:
          var _mode = v.0;
          var _args = v.1;
          var _ret = v.2;
          // addByte@5118
          ctx.addByte(25);
          // set@533
          ctx.usedEnums.set("hxbit.RpcMode", true);
          // doSerialize@36177
          doSerialize(ctx, _mode);
          if (_args == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            // addInt@5121
            ctx.addInt(_args.length + 1);
            while (_args.length > 0) {
              if (_args.length <= 0) {
              }
              0++;
              // set@533
              ctx.usedEnums.set("hxbit.PropTypeDesc", true);
              // doSerialize@36139
              doSerialize(ctx, _args.array[0]);
            }
          }
          // set@533
          ctx.usedEnums.set("hxbit.PropTypeDesc", true);
          // doSerialize@36139
          doSerialize(ctx, _ret);
      }
    }
  }

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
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
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "name", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "name", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "k", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    alloc_array([missing expr], 2)[1] = {name: "v", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "name", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "opt", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "type", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    // <none>@334
    alloc_array([missing expr], 1)[0] = {name: "fields", opt: false, type: PArray(PObj(<none>(alloc_array([missing expr], 3))))};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "t", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "t", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "name", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "name", opt: false, type: [unknown enum variant]};
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "name", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "type", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    // <none>@334
    alloc_array([missing expr], 2)[1] = {name: "fields", opt: false, type: PArray(PObj(<none>(alloc_array([missing expr], 2))))};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "name", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "mode", opt: false, type: PEnum("hxbit.RpcMode")};
    alloc_array([missing expr], 3)[1] = {name: "args", opt: false, type: PArray(PEnum("hxbit.PropTypeDesc"))};
    alloc_array([missing expr], 3)[2] = {name: "ret", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    // <none>@334
    // push@64
    // push@64
    return s;
  }

  dynamic function doClearReferences(mark: Int): other {
    if (__value == null) {
      return null;
    }
    switch (__value.constructorIndex) {
      default:
        return __value;
        var name = __value.0;
        var __changed = false;
        if (__changed) {
          return PSerializable(name);
        }
        return __value;
        name = __value.0;
        __changed = false;
        if (__changed) {
          return PEnum(name);
        }
        return __value;
        var k = __value.0;
        var v = __value.1;
        __changed = false;
        // doClearReferences@36142
        var _e = doClearReferences(k, mark);
        if (_e != k) {
          k = _e;
          __changed = true;
        }
        // doClearReferences@36142
        _e = doClearReferences(v, mark);
        if (_e != v) {
          v = _e;
          __changed = true;
        }
        if (__changed) {
          return PMap(k, v);
        }
        return __value;
        k = __value.0;
        __changed = false;
        // doClearReferences@36142
        _e = doClearReferences(k, mark);
        if (_e != k) {
          k = _e;
          __changed = true;
        }
        if (__changed) {
          return PArray(k);
        }
        return __value;
        var fields = __value.0;
        __changed = false;
        if (fields != null) {
          while (fields.length > 0) {
            if (fields.length <= 0) {
              var __val = null;
            }
            __val = fields.array[0];
            var i = 0;
            i++;
            if (__val != null) {
              // doClearReferences@36142
              _e = doClearReferences(__val.type, mark);
              if (_e != __val.type) {
                __val.type = _e;
              }
            }
          }
        }
        if (__changed) {
          return PObj(reg14);
        }
        return __value;
        k = __value.0;
        __changed = false;
        // doClearReferences@36142
        _e = doClearReferences(k, mark);
        if (_e != k) {
          k = _e;
          __changed = true;
        }
        if (__changed) {
          return PAlias(k);
        }
        return __value;
        k = __value.0;
        __changed = false;
        // doClearReferences@36142
        _e = doClearReferences(k, mark);
        if (_e != k) {
          k = _e;
          __changed = true;
        }
        if (__changed) {
          return PVector(k);
        }
        return __value;
        var t = __value.0;
        __changed = false;
        // doClearReferences@36142
        _e = doClearReferences(t, mark);
        if (_e != t) {
          t = _e;
          __changed = true;
        }
        if (__changed) {
          return PNull(t);
        }
        return __value;
        t = __value.0;
        __changed = false;
        // doClearReferences@36142
        _e = doClearReferences(t, mark);
        if (_e != t) {
          t = _e;
          __changed = true;
        }
        if (__changed) {
          return PFlags(t);
        }
        return __value;
        name = __value.0;
        __changed = false;
        if (__changed) {
          return PSerInterface(name);
        }
        return __value;
        name = __value.0;
        fields = __value.1;
        __changed = false;
        if (fields != null) {
          while (fields.length > 0) {
            if (fields.length <= 0) {
              __val = null;
            }
            __val = fields.array[0];
            i = 0;
            i++;
            if (__val != null) {
              // doClearReferences@36142
              _e = doClearReferences(__val.type, mark);
              if (_e != __val.type) {
                __val.type = _e;
              }
            }
          }
        }
        if (__changed) {
          return POldStruct(name, reg14);
        }
        return __value;
        k = __value.0;
        __changed = false;
        // doClearReferences@36142
        _e = doClearReferences(k, mark);
        if (_e != k) {
          k = _e;
          __changed = true;
        }
        if (__changed) {
          return PAliasCDB(k);
        }
        return __value;
        k = __value.0;
        __changed = false;
        // doClearReferences@36142
        _e = doClearReferences(k, mark);
        if (_e != k) {
          k = _e;
          __changed = true;
        }
        if (__changed) {
          return PNoSave(k);
        }
        return __value;
        name = __value.0;
        __changed = false;
        if (__changed) {
          return PStruct(name);
        }
        return __value;
        var mode = __value.0;
        var args = __value.1;
        var ret = __value.2;
        __changed = false;
        // doClearReferences@36181
        _e = doClearReferences(mode, mark);
        if (_e != mode) {
          mode = _e;
          __changed = true;
        }
        var __arr = args;
        if (__arr != null) {
          while (__arr.length > 0) {
            if (__arr.length <= 0) {
              __val = null;
            }
            __val = __arr.array[0];
            i = 0;
            i++;
            // doClearReferences@36142
            _e = doClearReferences(__val, mark);
            if (_e != __val) {
              if (__arr.length <= i) {
                // __expand@84
                __arr.__expand(i);
              }
              __arr.array[i] = _e;
            }
          }
        }
        // doClearReferences@36142
        _e = doClearReferences(ret, mark);
        if (_e != ret) {
          ret = _e;
          __changed = true;
        }
        if (__changed) {
          return PRPC(mode, reg14, ret);
        }
        return __value;
    }
  }
}

class hxbit.enumSer.$Hxbit_RpcMode extends hl.Class {

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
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
    // push@64
    // push@64
    return s;
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("hxbit.RpcMode");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          // addByte@5118
          ctx.addByte(2);
        case 2:
          // addByte@5118
          ctx.addByte(3);
        case 3:
          // addByte@5118
          ctx.addByte(4);
        case 4:
          // addByte@5118
          ctx.addByte(5);
        case 5:
          // addByte@5118
          ctx.addByte(6);
      }
    }
  }

  dynamic function doMarkReferences(mark: Int, from: other) {}

  dynamic function doClearReferences(mark: Int): other {
    return __value;
  }
}

class hxbit.enumSer.$Logic_script_SystemStatus extends hl.Class {

  dynamic function doMarkReferences(mark: Int, from: other) {
    if (value != null) {
    }
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          var _k = v.0;
          // addByte@5118
          ctx.addByte(1);
          // addString@5139
          ctx.addString(_k);
        case 1:
          _k = v.0;
          // addByte@5118
          ctx.addByte(2);
          // addString@5139
          ctx.addString(_k);
        case 2:
          _k = v.0;
          // addByte@5118
          ctx.addByte(3);
          // addString@5139
          ctx.addString(_k);
        case 3:
          _k = v.0;
          // addByte@5118
          ctx.addByte(4);
          // addString@5139
          ctx.addString(_k);
        case 4:
          var _uid = v.0;
          // addByte@5118
          ctx.addByte(5);
          // addInt64@5123
          ctx.addInt64(_uid);
        case 5:
          // addByte@5118
          ctx.addByte(6);
        case 6:
          // addByte@5118
          ctx.addByte(7);
      }
    }
  }

  dynamic function doClearReferences(mark: Int): other {
    if (__value == null) {
      return null;
    }
    switch (__value.constructorIndex) {
      default:
        return __value;
        var k = __value.0;
        var __changed = false;
        if (__changed) {
          return HasDetected(k);
        }
        return __value;
        k = __value.0;
        __changed = false;
        if (__changed) {
          return HasResPinned(k);
        }
        return __value;
        k = __value.0;
        __changed = false;
        if (__changed) {
          return HasResAtRange(k);
        }
        return __value;
        k = __value.0;
        __changed = false;
        if (__changed) {
          return ResourceTarget(k);
        }
        return __value;
        var uid = __value.0;
        __changed = false;
        if (__changed) {
          return IsTargeting(uid);
        }
        return __value;
    }
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("logic.script.SystemStatus");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        // getString@5142
        var v0 = ctx.getString();
        return HasDetected(v0);
        // getString@5142
        v0 = ctx.getString();
        return HasResPinned(v0);
        // getString@5142
        v0 = ctx.getString();
        return HasResAtRange(v0);
        // getString@5142
        v0 = ctx.getString();
        return ResourceTarget(v0);
        // getInt64@362
        var _uid = ctx.input.getInt64(ctx.inPos);
        ctx.inPos = ctx.inPos + 8;
        return IsTargeting(_uid);
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "uid", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    return s;
  }
}

class hxbit.enumSer.$St_BeaconKind extends hl.Class {

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "iid", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "res", opt: false, type: PArray([unknown enum variant])};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "r", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    return s;
  }

  dynamic function doClearReferences(mark: Int): other {
    if (__value == null) {
      return null;
    }
    switch (__value.constructorIndex) {
      default:
        return __value;
        var iid = __value.0;
        var __changed = false;
        if (__changed) {
          return BInstance(iid);
        }
        return __value;
        var res = __value.0;
        __changed = false;
        if (__changed) {
          return BDeposits(res);
        }
        return __value;
        var r = __value.0;
        __changed = false;
        if (__changed) {
          return BResourceDetected(r);
        }
        return __value;
    }
  }

  dynamic function doMarkReferences(mark: Int, from: other) {
    if (value != null) {
    }
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.BeaconKind");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        // getInt64@362
        ctx.inPos = ctx.inPos + 8;
        var v1 = ctx.input.getInt64(ctx.inPos);
        return BInstance(v1);
        // getInt@5133
        if (ctx.getInt() == 0) {
          var _res = null;
        } else {
          ctx.getInt()--;
          // alloc_bytes@14396
          // allocGUID@59
          _res = allocGUID(alloc_bytes(0), 0);
          while (ctx.getInt() > 0) {
            reg21++;
            // getInt64@362
            ctx.inPos = ctx.inPos + 8;
            var e0 = ctx.input.getInt64(ctx.inPos);
            if (_res.length <= 0) {
              // __expand@128
              _res.__expand(0);
            }
            _res.bytes[0 << 3] = e0;
          }
        }
        return BDeposits(_res);
        return [unknown enum variant];
        // getInt64@362
        ctx.inPos = ctx.inPos + 8;
        v1 = ctx.input.getInt64(ctx.inPos);
        return BResourceDetected(v1);
        return [unknown enum variant];
    }
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          var _iid = v.0;
          // addByte@5118
          ctx.addByte(1);
          // addInt64@5123
          ctx.addInt64(_iid);
        case 1:
          var _res = v.0;
          // addByte@5118
          ctx.addByte(2);
          if (_res == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            // addInt@5121
            ctx.addInt(_res.length + 1);
            while (_res.length > 0) {
              if (_res.length <= 0) {
              }
              0++;
              // addInt64@5123
              ctx.addInt64(_res.bytes[0 << 3]);
            }
          }
        case 2:
          // addByte@5118
          ctx.addByte(3);
        case 3:
          var _r = v.0;
          // addByte@5118
          ctx.addByte(4);
          // addInt64@5123
          ctx.addInt64(_r);
        case 4:
          // addByte@5118
          ctx.addByte(5);
      }
    }
  }
}

class hxbit.enumSer.$St_Capacity extends hl.Class {

  dynamic function doClearReferences(mark: Int): other {
    if (__value == null) {
      return null;
    }
    switch (__value.constructorIndex) {
      default:
        return __value;
        var v = __value.0;
        var __changed = false;
        if (__changed) {
          return Value(v);
        }
        return __value;
        var const = __value.0;
        __changed = false;
        if (__changed) {
          return Constant(const);
        }
        return __value;
        var attr = __value.0;
        __changed = false;
        if (__changed) {
          return Attribute(attr);
        }
        return __value;
    }
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.Capacity");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        // getInt@5133
        var _v = ctx.getInt();
        return Value(_v);
        // getString@5142
        var v0 = ctx.getString();
        return Constant(v0);
        // getString@5142
        v0 = ctx.getString();
        return Attribute(v0);
        return [unknown enum variant];
    }
  }

  dynamic function doMarkReferences(mark: Int, from: other) {
    if (value != null) {
    }
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          var _v = v.0;
          // addByte@5118
          ctx.addByte(1);
          // addInt@5121
          ctx.addInt(_v);
        case 1:
          var _const = v.0;
          // addByte@5118
          ctx.addByte(2);
          // addString@5139
          ctx.addString(_const);
        case 2:
          var _attr = v.0;
          // addByte@5118
          ctx.addByte(3);
          // addString@5139
          ctx.addString(_attr);
        case 3:
          // addByte@5118
          ctx.addByte(4);
      }
    }
  }

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "v", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "const", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "attr", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    return s;
  }
}

class hxbit.enumSer.$St_ClientAction extends hl.Class {

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    return s;
  }

  dynamic function doClearReferences(mark: Int): other {
    return __value;
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.ClientAction");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          // addByte@5118
          ctx.addByte(2);
        case 2:
          // addByte@5118
          ctx.addByte(3);
      }
    }
  }

  dynamic function doMarkReferences(mark: Int, from: other) {}
}

class hxbit.enumSer.$St_CorpoLogMessage extends hl.Class {

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "uid", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "uid", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "msg", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    return s;
  }

  dynamic function doClearReferences(mark: Int): other {
    if (__value == null) {
      return null;
    }
    switch (__value.constructorIndex) {
      default:
        return __value;
        var uid = __value.0;
        var __changed = false;
        if (__changed) {
          return CompletedContract(uid);
        }
        return __value;
        uid = __value.0;
        __changed = false;
        if (__changed) {
          return FailedContract(uid);
        }
        return __value;
        var msg = __value.0;
        __changed = false;
        if (__changed) {
          return ChatMessage(msg);
        }
        return __value;
    }
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          // addByte@5118
          ctx.addByte(2);
        case 2:
          var _uid = v.0;
          // addByte@5118
          ctx.addByte(3);
          // addInt64@5123
          ctx.addInt64(_uid);
        case 3:
          _uid = v.0;
          // addByte@5118
          ctx.addByte(4);
          // addInt64@5123
          ctx.addInt64(_uid);
        case 4:
          var _msg = v.0;
          // addByte@5118
          ctx.addByte(5);
          // addString@5139
          ctx.addString(_msg);
      }
    }
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.CorpoLogMessage");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        return [unknown enum variant];
        return [unknown enum variant];
        // getInt64@362
        ctx.inPos = ctx.inPos + 8;
        var v1 = ctx.input.getInt64(ctx.inPos);
        return CompletedContract(v1);
        // getInt64@362
        ctx.inPos = ctx.inPos + 8;
        v1 = ctx.input.getInt64(ctx.inPos);
        return FailedContract(v1);
        // getString@5142
        var _msg = ctx.getString();
        return ChatMessage(_msg);
    }
  }

  dynamic function doMarkReferences(mark: Int, from: other) {
    if (value != null) {
    }
  }
}

class hxbit.enumSer.$St_HeatState extends hl.Class {

  dynamic function doClearReferences(mark: Int): other {
    return __value;
  }

  dynamic function doMarkReferences(mark: Int, from: other) {}

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          // addByte@5118
          ctx.addByte(2);
        case 2:
          // addByte@5118
          ctx.addByte(3);
        case 3:
          // addByte@5118
          ctx.addByte(4);
        case 4:
          // addByte@5118
          ctx.addByte(5);
        case 5:
          // addByte@5118
          ctx.addByte(6);
      }
    }
  }

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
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
    // push@64
    // push@64
    return s;
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.HeatState");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }
}

class hxbit.enumSer.$St_PatchResult extends hl.Class {

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "attrib", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    return s;
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.PatchResult");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        // getString@5142
        var v0 = ctx.getString();
        return ExistingAttribute(v0);
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }

  dynamic function doClearReferences(mark: Int): other {
    if (__value == null) {
      return null;
    }
    if (__value.constructorIndex == 4) {
      var attrib = __value.0;
      var __changed = false;
      if (__changed) {
        return ExistingAttribute(attrib);
      }
      return __value;
    }
    return __value;
  }

  dynamic function doMarkReferences(mark: Int, from: other) {
    if (value != null) {
    }
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          // addByte@5118
          ctx.addByte(2);
        case 2:
          // addByte@5118
          ctx.addByte(3);
        case 3:
          // addByte@5118
          ctx.addByte(4);
        case 4:
          var _attrib = v.0;
          // addByte@5118
          ctx.addByte(5);
          // addString@5139
          ctx.addString(_attrib);
        case 5:
          // addByte@5118
          ctx.addByte(6);
        case 6:
          // addByte@5118
          ctx.addByte(7);
        case 7:
          // addByte@5118
          ctx.addByte(8);
      }
    }
  }
}

class hxbit.enumSer.$St_Positioning extends hl.Class {

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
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
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    return s;
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.Positioning");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          // addByte@5118
          ctx.addByte(2);
        case 2:
          // addByte@5118
          ctx.addByte(3);
        case 3:
          // addByte@5118
          ctx.addByte(4);
        case 4:
          // addByte@5118
          ctx.addByte(5);
        case 5:
          // addByte@5118
          ctx.addByte(6);
        case 6:
          // addByte@5118
          ctx.addByte(7);
        case 7:
          // addByte@5118
          ctx.addByte(8);
      }
    }
  }

  dynamic function doMarkReferences(mark: Int, from: other) {}

  dynamic function doClearReferences(mark: Int): other {
    return __value;
  }
}

class hxbit.enumSer.$St_PositioningPhase extends hl.Class {

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          // addByte@5118
          ctx.addByte(2);
        case 2:
          // addByte@5118
          ctx.addByte(3);
      }
    }
  }

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    return s;
  }

  dynamic function doClearReferences(mark: Int): other {
    return __value;
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.PositioningPhase");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }

  dynamic function doMarkReferences(mark: Int, from: other) {}
}

class hxbit.enumSer.$St_ProgressNotify extends hl.Class {

  dynamic function doMarkReferences(mark: Int, from: other) {
    if (value != null) {
      switch (value.constructorIndex) {
        case 0:
          var k = value.0;
        case 1:
          var a = value.0;
          var __from = value.1;
          var to = value.2;
          var level = value.3;
        case 2:
          k = value.0;
        case 3:
          k = value.0;
          var success = value.1;
        case 4:
          var p = value.0;
        case 5:
          k = value.0;
        case 6:
          var s = value.0;
          if (s != null) {
            s.__bits1(mark, from);
          }
        case 7:
          s = value.0;
          if (s != null) {
            // markReferences@11653
            s.markReferences(mark, from);
          }
        case 8:
          var amount = value.0;
        case 9:
          var kind = value.0;
        case 10:
          kind = value.0;
        case 11:
          kind = value.0;
        case 12:
          kind = value.0;
        case 13:
          kind = value.0;
          var enrichmentIdx = value.1;
        case 14:
          kind = value.0;
          var id = value.1;
      }
    }
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          var _k = v.0;
          // addByte@5118
          ctx.addByte(1);
          // addString@5139
          ctx.addString(_k);
        case 1:
          var _a = v.0;
          var _from = v.1;
          var _to = v.2;
          var _level = v.3;
          // addByte@5118
          ctx.addByte(2);
          // addString@5139
          ctx.addString(_a);
          // addInt@5121
          ctx.addInt(_from);
          // addInt@5121
          ctx.addInt(_to);
          // addInt@5121
          ctx.addInt(_level);
        case 2:
          _k = v.0;
          // addByte@5118
          ctx.addByte(3);
          // addString@5139
          ctx.addString(_k);
        case 3:
          _k = v.0;
          var _success = v.1;
          // addByte@5118
          ctx.addByte(4);
          // addString@5139
          ctx.addString(_k);
          // addBool@5126
          ctx.addBool(_success);
        case 4:
          var _p = v.0;
          // addByte@5118
          ctx.addByte(5);
          // addString@5139
          ctx.addString(_p);
        case 5:
          _k = v.0;
          // addByte@5118
          ctx.addByte(6);
          // addString@5139
          ctx.addString(_k);
        case 6:
          var _s = v.0;
          // addByte@5118
          ctx.addByte(7);
          if (_s == null) {
          } else {
            if (_s. == null) {
              _s. = _s;
            }
          }
          ctx.input(_s);
        case 7:
          _s = v.0;
          // addByte@5118
          ctx.addByte(8);
          if (_s == null) {
          } else {
            if (_s. == null) {
              _s. = _s;
            }
          }
          ctx.input(_s);
        case 8:
          var _amount = v.0;
          // addByte@5118
          ctx.addByte(9);
          // addFloat@5124
          ctx.addFloat(_amount);
        case 9:
          var _kind = v.0;
          // addByte@5118
          ctx.addByte(10);
          // addString@5139
          ctx.addString(_kind);
        case 10:
          _kind = v.0;
          // addByte@5118
          ctx.addByte(11);
          // addString@5139
          ctx.addString(_kind);
        case 11:
          _kind = v.0;
          // addByte@5118
          ctx.addByte(12);
          // addString@5139
          ctx.addString(_kind);
        case 12:
          _kind = v.0;
          // addByte@5118
          ctx.addByte(13);
          // addString@5139
          ctx.addString(_kind);
        case 13:
          _kind = v.0;
          var _enrichmentIdx = v.1;
          // addByte@5118
          ctx.addByte(14);
          // addString@5139
          ctx.addString(_kind);
          // addInt@5121
          ctx.addInt(_enrichmentIdx);
        case 14:
          _kind = v.0;
          var _id = v.1;
          // addByte@5118
          ctx.addByte(15);
          // addString@5139
          ctx.addString(_kind);
          // addString@5139
          ctx.addString(_id);
      }
    }
  }

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: null};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = {name: "a", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 4)[1] = {name: "from", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 4)[2] = {name: "to", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 4)[3] = {name: "level", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: null};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "k", opt: false, type: null};
    alloc_array([missing expr], 2)[1] = {name: "success", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "p", opt: false, type: null};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "s", opt: false, type: PSerializable("ent.SpaceObject")};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "s", opt: false, type: PSerializable("st.Sector")};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "amount", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "kind", opt: false, type: null};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "kind", opt: false, type: null};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "kind", opt: false, type: null};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "kind", opt: false, type: null};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "kind", opt: false, type: null};
    alloc_array([missing expr], 2)[1] = {name: "enrichmentIdx", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "kind", opt: false, type: null};
    alloc_array([missing expr], 2)[1] = {name: "id", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    return s;
  }

  dynamic function doClearReferences(mark: Int): other {
    if (__value == null) {
      return null;
    }
    switch (__value.constructorIndex) {
      case 0:
        var k = __value.0;
        var __changed = false;
        if (__changed) {
          return NewItem(k);
        }
        return __value;
        var a = __value.0;
        var from = __value.1;
        var to = __value.2;
        var level = __value.3;
        __changed = false;
        if (__changed) {
          return XpGain(a, from, to, level);
        }
        return __value;
        k = __value.0;
        __changed = false;
        if (__changed) {
          return StartMission(k);
        }
        return __value;
        k = __value.0;
        var success = __value.1;
        __changed = false;
        if (__changed) {
          return EndMission(k, success);
        }
        return __value;
        var p = __value.0;
        __changed = false;
        if (__changed) {
          return PermitUnlock(p);
        }
        return __value;
        k = __value.0;
        __changed = false;
        if (__changed) {
          return NewResource(k);
        }
        return __value;
        var s = __value.0;
        __changed = false;
        if (s != null) {
          if (s.__mark && -2147483648 != 0) {
            s = null;
            __changed = true;
          } else {
            s.__bits2(mark);
          }
        }
        if (__changed) {
          return Discover(s);
        }
        return __value;
        s = __value.0;
        __changed = false;
        if (s != null) {
          if (s.__mark && -2147483648 != 0) {
            s = null;
            __changed = true;
          } else {
            // clearReferences@11654
            s.clearReferences(mark);
          }
        }
        if (__changed) {
          return DiscoverSector(s);
        }
        return __value;
        var amount = __value.0;
        __changed = false;
        if (__changed) {
          return Money(amount);
        }
        return __value;
        var kind = __value.0;
        __changed = false;
        if (__changed) {
          return ContractCompleted(kind);
        }
        return __value;
        kind = __value.0;
        __changed = false;
        if (__changed) {
          return CustoUnlock(kind);
        }
        return __value;
        kind = __value.0;
        __changed = false;
        if (__changed) {
          return NewKnowledge(kind);
        }
        return __value;
        kind = __value.0;
        __changed = false;
        if (__changed) {
          return StudyReady(kind);
        }
        return __value;
        kind = __value.0;
        var enrichmentIdx = __value.1;
        __changed = false;
        if (__changed) {
          return NewPlantEnrichment(kind, enrichmentIdx);
        }
        return __value;
        kind = __value.0;
        var id = __value.1;
        __changed = false;
        if (__changed) {
          return PlayMissionIntercom(kind, id);
        }
        return __value;
    }
    return null;
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.ProgressNotify");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        // getString@5142
        var v0 = ctx.getString();
        return NewItem(v0);
        // getString@5142
        v0 = ctx.getString();
        // getInt@5133
        var _from = ctx.getInt();
        // getInt@5133
        var _to = ctx.getInt();
        // getInt@5133
        var _level = ctx.getInt();
        return XpGain(v0, _from, _to, _level);
        // getString@5142
        v0 = ctx.getString();
        return StartMission(v0);
        // getString@5142
        v0 = ctx.getString();
        reg4++;
        ctx.inPos = reg4;
        // get@351
        var _success = if (ctx.input.get(ctx.inPos) != 0) {
          true;
        } else {
          false;
        };
        return EndMission(v0, _success);
        // getString@5142
        v0 = ctx.getString();
        return PermitUnlock(v0);
        // getString@5142
        v0 = ctx.getString();
        return NewResource(v0);
        var _s = ctx.usedStructs(ent.$SpaceObject, ent.$SpaceObject.__clid);
        return Discover(_s);
        _s = ctx.usedStructs(st.$Sector, st.$Sector.__clid);
        return DiscoverSector(_s);
        // getFloat@358
        var _amount = ctx.input.getFloat(ctx.inPos);
        ctx.inPos = ctx.inPos + 4;
        return Money(_amount);
        // getString@5142
        v0 = ctx.getString();
        return ContractCompleted(v0);
        // getString@5142
        v0 = ctx.getString();
        return CustoUnlock(v0);
        // getString@5142
        v0 = ctx.getString();
        return NewKnowledge(v0);
        // getString@5142
        v0 = ctx.getString();
        return StudyReady(v0);
        // getString@5142
        v0 = ctx.getString();
        // getInt@5133
        var _enrichmentIdx = ctx.getInt();
        return NewPlantEnrichment(v0, _enrichmentIdx);
        // getString@5142
        v0 = ctx.getString();
        var _kind = v0;
        // getString@5142
        v0 = ctx.getString();
        var _id = v0;
        return PlayMissionIntercom(_kind, _id);
    }
  }
}

class hxbit.enumSer.$St_RouteState extends hl.Class {

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    return s;
  }

  dynamic function doMarkReferences(mark: Int, from: other) {}

  dynamic function doClearReferences(mark: Int): other {
    return __value;
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.RouteState");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          // addByte@5118
          ctx.addByte(2);
        case 2:
          // addByte@5118
          ctx.addByte(3);
        case 3:
          // addByte@5118
          ctx.addByte(4);
      }
    }
  }
}

class hxbit.enumSer.$St_ShipRetrieveResult extends hl.Class {

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          // addByte@5118
          ctx.addByte(2);
        case 2:
          // addByte@5118
          ctx.addByte(3);
        case 3:
          // addByte@5118
          ctx.addByte(4);
      }
    }
  }

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    return s;
  }

  dynamic function doMarkReferences(mark: Int, from: other) {}

  dynamic function doClearReferences(mark: Int): other {
    return __value;
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.ShipRetrieveResult");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }
}

class hxbit.enumSer.$St_ThrottleMode extends hl.Class {

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    return s;
  }

  dynamic function doClearReferences(mark: Int): other {
    return __value;
  }

  dynamic function doMarkReferences(mark: Int, from: other) {}

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          // addByte@5118
          ctx.addByte(2);
        case 2:
          // addByte@5118
          ctx.addByte(3);
      }
    }
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.ThrottleMode");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }
}

class hxbit.enumSer.$St_service_LocateResourceAction extends hl.Class {

  dynamic function doClearReferences(mark: Int): other {
    return __value;
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.service.LocateResourceAction");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }

  dynamic function doMarkReferences(mark: Int, from: other) {}

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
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
    return s;
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          // addByte@5118
          ctx.addByte(2);
        case 2:
          // addByte@5118
          ctx.addByte(3);
        case 3:
          // addByte@5118
          ctx.addByte(4);
        case 4:
          // addByte@5118
          ctx.addByte(5);
      }
    }
  }
}

class hxbit.enumSer.$St_service_MoveResult extends hl.Class {

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "items", opt: false, type: PArray(PStruct("st.ItemAmount"))};
    // <none>@334
    // push@64
    // push@64
    return s;
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.service.MoveResult");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        return [unknown enum variant];
        // getInt@5133
        if (ctx.getInt() == 0) {
          var v0 = null;
        } else {
          ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          v0 = <none>(alloc_array([missing expr], 0));
          while (ctx.getInt() > 0) {
            reg22++;
            reg24++;
            ctx.inPos = reg24;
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
        return Success(v0);
    }
  }

  dynamic function doClearReferences(mark: Int): other {
    if (__value == null) {
      return null;
    }
    if (__value.constructorIndex == 1) {
      var items = __value.0;
      var __changed = false;
      if (items != null) {
        while (items.length > 0) {
          if (items.length <= 0) {
            var __val = null;
          }
          __val = items.array[0];
          var i = 0;
          i++;
          if (__val != null) {
            // clearReferences@7179
            __val.clearReferences(mark);
          }
        }
      }
      if (__changed) {
        return Success(reg9);
      }
      return __value;
    }
    return __value;
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          var _items = v.0;
          // addByte@5118
          ctx.addByte(2);
          if (reg5 == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            // addInt@5121
            ctx.addInt(reg5.length + 1);
            while (_items.length > 0) {
              if (_items.length <= 0) {
              }
              0++;
              if (_items.array[0] == null) {
                // addByte@5118
                ctx.addByte(0);
              }
              // serialize@7176
              _items.array[0].serialize(ctx);
            }
          }
      }
    }
  }

  dynamic function doMarkReferences(mark: Int, from: other) {
    if (value != null) {
      if (value.constructorIndex == 1) {
        var items = value.0;
        if (items != null) {
          var __val = new haxe.iterators.ArrayIterator@8845(items);
          while (__val.hasNext()) {
            __val = __val.next();
            if (__val != null) {
              // markReferences@7178
              __val.markReferences(mark, from);
            }
          }
        }
      }
    }
  }
}

class hxbit.enumSer.$Ui_win_AlertKind extends hl.Class {

  dynamic function doClearReferences(mark: Int): other {
    return __value;
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      // addByte@5118
      ctx.addByte(1);
    }
  }

  dynamic function doMarkReferences(mark: Int, from: other) {}

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // push@64
    // push@64
    return s;
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("ui.win.AlertKind");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    if (b == 1) {
      return [unknown enum variant];
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    // thrown@23
    throw thrown("Invalid enum index " + b)
  }
}

class hxbit.enumSer.$Ui_win_ChatChannelId extends hl.Class {

  dynamic function doClearReferences(mark: Int): other {
    return __value;
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var b = ctx.input.get(ctx.inPos);
    if (b == 0) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("ui.win.ChatChannelId");
    if (conv != null) {
      if (conv.constructs.length <= b - 1) {
      }
      if (conv.constructs.array[b - 1] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    switch (b) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid enum index " + b)
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }

  dynamic function doSerialize(v: other) {
    if (v == null) {
      // addByte@5118
      ctx.addByte(0);
    } else {
      switch (v.constructorIndex) {
        case 0:
          // addByte@5118
          ctx.addByte(1);
        case 1:
          // addByte@5118
          ctx.addByte(2);
      }
    }
  }

  dynamic function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // push@64
    return s;
  }

  dynamic function doMarkReferences(mark: Int, from: other) {}
}

class st.Temporary extends st.Storage {
  static var __clid: Int;

  static function __constructor__(capacity: st.Temporary, parent: other, _: other) {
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

  function getCLID(): Int {
    return st.$Temporary.__clid;
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@7167
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@7168
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@7169
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@7156
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

class st.CorpoMember extends st.dat.Struct {
  var player: st.Player;
  var group: Int;
  static var __variants: hl.types.ArrayObj;
  static var __clid: Int;

  static function getMultiSchema(forSave: other): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$CorpoMember.__variants.length > 0) {
      if (st.$CorpoMember.__variants.length <= 0) {
        var v = null;
      }
      v = st.$CorpoMember.__variants.array[0];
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
    var conv = ctx.typeConvert.get("st.CorpoMember");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$CorpoMember.__variants.length <= clid) {
      null;
    } else {
      st.$CorpoMember.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  static function __constructor__(p: st.CorpoMember, g: st.Player, _: Int) {
    if (this.obj != null) {
    }
    this.player = p;
    if (this.obj != null) {
    }
    this.group = g;
  }

  function set_player(_: st.Player): st.Player {
    if (this.obj != null) {
    }
    this.player = v;
    return v;
  }

  function set_group(_: Int): Int {
    if (this.obj != null) {
    }
    this.group = v;
    return v;
  }

  function getCLID(): Int {
    return st.$CorpoMember.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // set@533
    __ctx.usedStructs.set("st.CorpoMember", true);
    // getCLID@20055
    // addByte@5118
    __ctx.addByte(this.getCLID());
    if (this.player == null) {
    } else {
      if (this.player. == null) {
        this.player. = this.player;
      }
    }
    __ctx.input(this.player);
    // addInt@5121
    __ctx.addInt(this.group);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    var schema = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // push@64
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.player != null) {
      // markReferences@6925
      this.player.markReferences(mark, from);
    }
  }

  function clearReferences(_: Int) {
    if (this.player != null) {
      if (this.player.__mark && -2147483648 != 0) {
        if (this.obj != null) {
        }
        this.player = null;
      } else {
        // clearReferences@7001
        this.player.clearReferences(mark);
      }
    }
  }

  function unserializeInit() {}

  function unserialize(_: hxbit.Serializer) {
    if (this.obj != null) {
    }
    this.player = __ctx.usedStructs(st.$Player, st.$Player.__clid);
    // getInt@5133
    if (this.obj != null) {
    }
    this.group = __ctx.getInt();
  }
}

class hxbit.ObjProxy_3c7426248b9d7e317e92caba3e73daf1 {
  var obj: other;
  var bit: Int;
  var deployTime: Float;
  var from: ent.b.BaseBuilding;
  var item: st.ItemBase;
  var to: ent.b.BaseBuilding;
  var transferIndex: Int;
  var : other;
  var : other;

  static function __constructor__(deployTime: hxbit.ObjProxy_3c7426248b9d7e317e92caba3e73daf1, from: Float, item: ent.b.BaseBuilding, to: st.ItemBase, transferIndex: ent.b.BaseBuilding, _: Int) {
    if (this.deployTime != deployTime) {
      if (this.obj != null) {
      }
    }
    this.deployTime = deployTime;
    if (this.obj != null) {
    }
    this.from = from;
    if (this.obj != null) {
    }
    this.item = item;
    if (this.obj != null) {
    }
    this.to = to;
    if (this.transferIndex != transferIndex) {
      if (this.obj != null) {
      }
    }
    this.transferIndex = transferIndex;
  }

  function get___value(): other {
    return this;
  }

  function mark() {
    if (this.obj != null) {
    }
  }

  function networkSetBitCond(_: Int) {
    if (this.obj != null) {
    }
  }

  function bindHost(bit: other, _: Int) {
    this.obj = obj;
    this.bit = bit;
  }

  function unbindHost() {
    this.obj = null;
  }

  function toString(): <none> {
    // objToString@6886
    return objToString(this);
  }

  function set_deployTime(_: Float): Float {
    if (this.deployTime != v) {
      if (this.obj != null) {
      }
    }
    this.deployTime = v;
    return v;
  }

  function set_from(_: ent.b.BaseBuilding): ent.b.BaseBuilding {
    if (this.obj != null) {
    }
    this.from = v;
    return v;
  }

  function set_item(_: st.ItemBase): st.ItemBase {
    if (this.obj != null) {
    }
    this.item = v;
    return v;
  }

  function set_to(_: ent.b.BaseBuilding): ent.b.BaseBuilding {
    if (this.obj != null) {
    }
    this.to = v;
    return v;
  }

  function set_transferIndex(_: Int): Int {
    if (this.transferIndex != v) {
      if (this.obj != null) {
      }
    }
    this.transferIndex = v;
    return v;
  }

  function __load(_: other) {
    if (this.deployTime != v.deployTime) {
      if (this.obj != null) {
      }
    }
    this.deployTime = v.deployTime;
    if (this.obj != null) {
    }
    this.from = v.from;
    if (this.obj != null) {
    }
    this.item = v.item;
    if (this.obj != null) {
    }
    this.to = v.to;
    if (this.transferIndex != v.transferIndex) {
      if (this.obj != null) {
      }
    }
    this.transferIndex = v.transferIndex;
  }

  function __string(): hl.Bytes {
    // toString@22259
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class hxbit.ObjProxy_7fafc905719f16215866369cbd8e1984 {
  var obj: other;
  var bit: Int;
  var duration: Int;
  var durationExtra: Int;
  var durationFruit: Int;
  var plant: other;
  var progress: Int;
  var progressDeath: Int;
  var progressExtra: Int;
  var progressFruit: Int;
  var : other;
  var : other;

  static function __constructor__(duration: hxbit.ObjProxy_7fafc905719f16215866369cbd8e1984, durationExtra: Int, durationFruit: Int, plant: Int, progress: other, progressDeath: Int, progressExtra: Int, progressFruit: Int, _: Int) {
    if (this.duration != duration) {
      if (this.obj != null) {
      }
    }
    this.duration = duration;
    if (this.durationExtra != durationExtra) {
      if (this.obj != null) {
      }
    }
    this.durationExtra = durationExtra;
    if (this.durationFruit != durationFruit) {
      if (this.obj != null) {
      }
    }
    this.durationFruit = durationFruit;
    if (this.obj != null) {
    }
    this.plant = plant;
    if (this.progress != progress) {
      if (this.obj != null) {
      }
    }
    this.progress = progress;
    if (this.progressDeath != progressDeath) {
      if (this.obj != null) {
      }
    }
    this.progressDeath = progressDeath;
    if (this.progressExtra != progressExtra) {
      if (this.obj != null) {
      }
    }
    this.progressExtra = progressExtra;
    if (this.progressFruit != progressFruit) {
      if (this.obj != null) {
      }
    }
    this.progressFruit = progressFruit;
  }

  function get___value(): other {
    return this;
  }

  function mark() {
    if (this.obj != null) {
    }
  }

  function networkSetBitCond(_: Int) {
    if (this.obj != null) {
    }
  }

  function bindHost(bit: other, _: Int) {
    this.obj = obj;
    this.bit = bit;
  }

  function unbindHost() {
    this.obj = null;
  }

  function toString(): <none> {
    // objToString@6886
    return objToString(this);
  }

  function set_duration(_: Int): Int {
    if (this.duration != v) {
      if (this.obj != null) {
      }
    }
    this.duration = v;
    return v;
  }

  function set_durationExtra(_: Int): Int {
    if (this.durationExtra != v) {
      if (this.obj != null) {
      }
    }
    this.durationExtra = v;
    return v;
  }

  function set_durationFruit(_: Int): Int {
    if (this.durationFruit != v) {
      if (this.obj != null) {
      }
    }
    this.durationFruit = v;
    return v;
  }

  function set_plant(_: other): other {
    if (this.obj != null) {
    }
    this.plant = v;
    return v;
  }

  function set_progress(_: Int): Int {
    if (this.progress != v) {
      if (this.obj != null) {
      }
    }
    this.progress = v;
    return v;
  }

  function set_progressDeath(_: Int): Int {
    if (this.progressDeath != v) {
      if (this.obj != null) {
      }
    }
    this.progressDeath = v;
    return v;
  }

  function set_progressExtra(_: Int): Int {
    if (this.progressExtra != v) {
      if (this.obj != null) {
      }
    }
    this.progressExtra = v;
    return v;
  }

  function set_progressFruit(_: Int): Int {
    if (this.progressFruit != v) {
      if (this.obj != null) {
      }
    }
    this.progressFruit = v;
    return v;
  }

  function __load(_: other) {
    if (this.duration != v.duration) {
      if (this.obj != null) {
      }
    }
    this.duration = v.duration;
    if (this.durationExtra != v.durationExtra) {
      if (this.obj != null) {
      }
    }
    this.durationExtra = v.durationExtra;
    if (this.durationFruit != v.durationFruit) {
      if (this.obj != null) {
      }
    }
    this.durationFruit = v.durationFruit;
    if (this.obj != null) {
    }
    this.plant = v.plant;
    if (this.progress != v.progress) {
      if (this.obj != null) {
      }
    }
    this.progress = v.progress;
    if (this.progressDeath != v.progressDeath) {
      if (this.obj != null) {
      }
    }
    this.progressDeath = v.progressDeath;
    if (this.progressExtra != v.progressExtra) {
      if (this.obj != null) {
      }
    }
    this.progressExtra = v.progressExtra;
    if (this.progressFruit != v.progressFruit) {
      if (this.obj != null) {
      }
    }
    this.progressFruit = v.progressFruit;
  }

  function __string(): hl.Bytes {
    // toString@22336
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208 {
  var obj: other;
  var bit: Int;
  var affinity: Float;
  var coeff: Float;
  var cumulated: Float;
  var cumulatedNorm: Float;
  var pos: other;
  var score: Float;
  var : other;
  var : other;

  static function __constructor__(affinity: hxbit.ObjProxy_c30c5093743d57e78676f36a14a44208, coeff: Float, cumulated: Float, cumulatedNorm: Float, pos: Float, score: other, _: Float) {
    if (this.affinity != affinity) {
      if (this.obj != null) {
      }
    }
    this.affinity = affinity;
    if (this.coeff != coeff) {
      if (this.obj != null) {
      }
    }
    this.coeff = coeff;
    if (this.cumulated != cumulated) {
      if (this.obj != null) {
      }
    }
    this.cumulated = cumulated;
    if (this.cumulatedNorm != cumulatedNorm) {
      if (this.obj != null) {
      }
    }
    this.cumulatedNorm = cumulatedNorm;
    if (this.obj != null) {
    }
    this.pos = pos;
    if (this.score != score) {
      if (this.obj != null) {
      }
    }
    this.score = score;
  }

  function get___value(): other {
    return this;
  }

  function mark() {
    if (this.obj != null) {
    }
  }

  function networkSetBitCond(_: Int) {
    if (this.obj != null) {
    }
  }

  function bindHost(bit: other, _: Int) {
    this.obj = obj;
    this.bit = bit;
  }

  function unbindHost() {
    this.obj = null;
  }

  function toString(): <none> {
    // objToString@6886
    return objToString(this);
  }

  function set_affinity(_: Float): Float {
    if (this.affinity != v) {
      if (this.obj != null) {
      }
    }
    this.affinity = v;
    return v;
  }

  function set_coeff(_: Float): Float {
    if (this.coeff != v) {
      if (this.obj != null) {
      }
    }
    this.coeff = v;
    return v;
  }

  function set_cumulated(_: Float): Float {
    if (this.cumulated != v) {
      if (this.obj != null) {
      }
    }
    this.cumulated = v;
    return v;
  }

  function set_cumulatedNorm(_: Float): Float {
    if (this.cumulatedNorm != v) {
      if (this.obj != null) {
      }
    }
    this.cumulatedNorm = v;
    return v;
  }

  function set_pos(_: other): other {
    if (this.obj != null) {
    }
    this.pos = v;
    return v;
  }

  function set_score(_: Float): Float {
    if (this.score != v) {
      if (this.obj != null) {
      }
    }
    this.score = v;
    return v;
  }

  function __load(_: other) {
    if (this.affinity != v.affinity) {
      if (this.obj != null) {
      }
    }
    this.affinity = v.affinity;
    if (this.coeff != v.coeff) {
      if (this.obj != null) {
      }
    }
    this.coeff = v.coeff;
    if (this.cumulated != v.cumulated) {
      if (this.obj != null) {
      }
    }
    this.cumulated = v.cumulated;
    if (this.cumulatedNorm != v.cumulatedNorm) {
      if (this.obj != null) {
      }
    }
    this.cumulatedNorm = v.cumulatedNorm;
    if (this.obj != null) {
    }
    this.pos = v.pos;
    if (this.score != v.score) {
      if (this.obj != null) {
      }
    }
    this.score = v.score;
  }

  function __string(): hl.Bytes {
    // toString@23327
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class hxbit.ObjProxy_56deb5c58e9e08ca4cdd18aaad4b7c92 {
  var obj: other;
  var bit: Int;
  var end: Float;
  var item: other;
  var level: Int;
  var ready: Bool;
  var start: Float;
  var : other;
  var : other;

  static function __constructor__(end: hxbit.ObjProxy_56deb5c58e9e08ca4cdd18aaad4b7c92, item: Float, level: other, ready: Int, start: Bool, _: Float) {
    if (this.end != end) {
      if (this.obj != null) {
      }
    }
    this.end = end;
    if (this.obj != null) {
    }
    this.item = item;
    if (this.level != level) {
      if (this.obj != null) {
      }
    }
    this.level = level;
    if (this.ready != ready) {
      if (this.obj != null) {
      }
    }
    this.ready = ready;
    if (this.start != start) {
      if (this.obj != null) {
      }
    }
    this.start = start;
  }

  function get___value(): other {
    return this;
  }

  function mark() {
    if (this.obj != null) {
    }
  }

  function networkSetBitCond(_: Int) {
    if (this.obj != null) {
    }
  }

  function bindHost(bit: other, _: Int) {
    this.obj = obj;
    this.bit = bit;
  }

  function unbindHost() {
    this.obj = null;
  }

  function toString(): <none> {
    // objToString@6886
    return objToString(this);
  }

  function set_end(_: Float): Float {
    if (this.end != v) {
      if (this.obj != null) {
      }
    }
    this.end = v;
    return v;
  }

  function set_item(_: other): other {
    if (this.obj != null) {
    }
    this.item = v;
    return v;
  }

  function set_level(_: Int): Int {
    if (this.level != v) {
      if (this.obj != null) {
      }
    }
    this.level = v;
    return v;
  }

  function set_ready(_: Bool): Bool {
    if (this.ready != v) {
      if (this.obj != null) {
      }
    }
    this.ready = v;
    return v;
  }

  function set_start(_: Float): Float {
    if (this.start != v) {
      if (this.obj != null) {
      }
    }
    this.start = v;
    return v;
  }

  function __load(_: other) {
    if (this.end != v.end) {
      if (this.obj != null) {
      }
    }
    this.end = v.end;
    if (this.obj != null) {
    }
    this.item = v.item;
    if (this.level != v.level) {
      if (this.obj != null) {
      }
    }
    this.level = v.level;
    if (this.ready != v.ready) {
      if (this.obj != null) {
      }
    }
    this.ready = v.ready;
    if (this.start != v.start) {
      if (this.obj != null) {
      }
    }
    this.start = v.start;
  }

  function __string(): hl.Bytes {
    // toString@26731
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class hxbit.ObjProxy_Ocount_Int_id_Int_planet_hxbit_UID {
  var obj: other;
  var bit: Int;
  var count: Int;
  var id: Int;
  var planet: other;
  var : other;
  var : other;

  static function __constructor__(count: hxbit.ObjProxy_Ocount_Int_id_Int_planet_hxbit_UID, id: Int, planet: Int, _: other) {
    if (this.count != count) {
      if (this.obj != null) {
      }
    }
    this.count = count;
    if (this.id != id) {
      if (this.obj != null) {
      }
    }
    this.id = id;
    if (this.planet != planet) {
      if (this.obj != null) {
      }
    }
    this.planet = planet;
  }

  function get___value(): other {
    return this;
  }

  function mark() {
    if (this.obj != null) {
    }
  }

  function networkSetBitCond(_: Int) {
    if (this.obj != null) {
    }
  }

  function bindHost(bit: other, _: Int) {
    this.obj = obj;
    this.bit = bit;
  }

  function unbindHost() {
    this.obj = null;
  }

  function toString(): <none> {
    // objToString@6886
    return objToString(this);
  }

  function set_count(_: Int): Int {
    if (this.count != v) {
      if (this.obj != null) {
      }
    }
    this.count = v;
    return v;
  }

  function set_id(_: Int): Int {
    if (this.id != v) {
      if (this.obj != null) {
      }
    }
    this.id = v;
    return v;
  }

  function set_planet(_: other): other {
    if (this.planet != v) {
      if (this.obj != null) {
      }
    }
    this.planet = v;
    return v;
  }

  function __load(_: other) {
    if (this.count != v.count) {
      if (this.obj != null) {
      }
    }
    this.count = v.count;
    if (this.id != v.id) {
      if (this.obj != null) {
      }
    }
    this.id = v.id;
    if (this.planet != v.planet) {
      if (this.obj != null) {
      }
    }
    this.planet = v.planet;
  }

  function __string(): hl.Bytes {
    // toString@36094
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class hxbit.ObjProxy_Ocount_Int_it_Data_ItemGuid {
  var obj: other;
  var bit: Int;
  var count: Int;
  var it: other;
  var : other;
  var : other;

  static function __constructor__(count: hxbit.ObjProxy_Ocount_Int_it_Data_ItemGuid, it: Int, _: other) {
    if (this.count != count) {
      if (this.obj != null) {
      }
    }
    this.count = count;
    if (this.obj != null) {
    }
    this.it = it;
  }

  function get___value(): other {
    return this;
  }

  function mark() {
    if (this.obj != null) {
    }
  }

  function networkSetBitCond(_: Int) {
    if (this.obj != null) {
    }
  }

  function bindHost(bit: other, _: Int) {
    this.obj = obj;
    this.bit = bit;
  }

  function unbindHost() {
    this.obj = null;
  }

  function toString(): <none> {
    // objToString@6886
    return objToString(this);
  }

  function set_count(_: Int): Int {
    if (this.count != v) {
      if (this.obj != null) {
      }
    }
    this.count = v;
    return v;
  }

  function set_it(_: other): other {
    if (this.obj != null) {
    }
    this.it = v;
    return v;
  }

  function __load(_: other) {
    if (this.count != v.count) {
      if (this.obj != null) {
      }
    }
    this.count = v.count;
    if (this.obj != null) {
    }
    this.it = v.it;
  }

  function __string(): hl.Bytes {
    // toString@36106
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class hxbit.ObjProxy_ae675966e5b4c36b6d47dff135f5f259 {
  var obj: other;
  var bit: Int;
  var available: Bool;
  var holder: ent.b.PathwayHolder;
  var system: ent.System;
  var x: Float;
  var y: Float;
  var z: Float;
  var : other;
  var : other;

  static function __constructor__(available: hxbit.ObjProxy_ae675966e5b4c36b6d47dff135f5f259, holder: Bool, system: ent.b.PathwayHolder, x: ent.System, y: Float, z: Float, _: Float) {
    if (this.available != available) {
      if (this.obj != null) {
      }
    }
    this.available = available;
    if (this.obj != null) {
    }
    this.holder = holder;
    if (this.obj != null) {
    }
    this.system = system;
    if (this.x != x) {
      if (this.obj != null) {
      }
    }
    this.x = x;
    if (this.y != y) {
      if (this.obj != null) {
      }
    }
    this.y = y;
    if (this.z != z) {
      if (this.obj != null) {
      }
    }
    this.z = z;
  }

  function get___value(): other {
    return this;
  }

  function mark() {
    if (this.obj != null) {
    }
  }

  function networkSetBitCond(_: Int) {
    if (this.obj != null) {
    }
  }

  function bindHost(bit: other, _: Int) {
    this.obj = obj;
    this.bit = bit;
  }

  function unbindHost() {
    this.obj = null;
  }

  function toString(): <none> {
    // objToString@6886
    return objToString(this);
  }

  function set_available(_: Bool): Bool {
    if (this.available != v) {
      if (this.obj != null) {
      }
    }
    this.available = v;
    return v;
  }

  function set_holder(_: ent.b.PathwayHolder): ent.b.PathwayHolder {
    if (this.obj != null) {
    }
    this.holder = v;
    return v;
  }

  function set_system(_: ent.System): ent.System {
    if (this.obj != null) {
    }
    this.system = v;
    return v;
  }

  function set_x(_: Float): Float {
    if (this.x != v) {
      if (this.obj != null) {
      }
    }
    this.x = v;
    return v;
  }

  function set_y(_: Float): Float {
    if (this.y != v) {
      if (this.obj != null) {
      }
    }
    this.y = v;
    return v;
  }

  function set_z(_: Float): Float {
    if (this.z != v) {
      if (this.obj != null) {
      }
    }
    this.z = v;
    return v;
  }

  function __load(_: other) {
    if (this.available != v.available) {
      if (this.obj != null) {
      }
    }
    this.available = v.available;
    if (this.obj != null) {
    }
    this.holder = v.holder;
    if (this.obj != null) {
    }
    this.system = v.system;
    if (this.x != v.x) {
      if (this.obj != null) {
      }
    }
    this.x = v.x;
    if (this.y != v.y) {
      if (this.obj != null) {
      }
    }
    this.y = v.y;
    if (this.z != v.z) {
      if (this.obj != null) {
      }
    }
    this.z = v.z;
  }

  function __string(): hl.Bytes {
    // toString@36117
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class hxbit.ObjProxy_fda831656fe95a268cbc47b5eab630db {
  var obj: other;
  var bit: Int;
  var current: Int;
  var current2: Int;
  var eventsFlags: Int;
  var vars: Dynamic;
  var : other;
  var : other;

  static function __constructor__(current: hxbit.ObjProxy_fda831656fe95a268cbc47b5eab630db, current2: Int, eventsFlags: Int, vars: Int, _: Dynamic) {
    if (this.current != current) {
      if (this.obj != null) {
      }
    }
    this.current = current;
    if (this.current2 != current2) {
      if (this.obj != null) {
      }
    }
    this.current2 = current2;
    if (this.eventsFlags != eventsFlags) {
      if (this.obj != null) {
      }
    }
    this.eventsFlags = eventsFlags;
    if (this.obj != null) {
    }
    this.vars = vars;
  }

  function get___value(): other {
    return this;
  }

  function mark() {
    if (this.obj != null) {
    }
  }

  function networkSetBitCond(_: Int) {
    if (this.obj != null) {
    }
  }

  function bindHost(bit: other, _: Int) {
    this.obj = obj;
    this.bit = bit;
  }

  function unbindHost() {
    this.obj = null;
  }

  function toString(): <none> {
    // objToString@6886
    return objToString(this);
  }

  function set_current(_: Int): Int {
    if (this.current != v) {
      if (this.obj != null) {
      }
    }
    this.current = v;
    return v;
  }

  function set_current2(_: Int): Int {
    if (this.current2 != v) {
      if (this.obj != null) {
      }
    }
    this.current2 = v;
    return v;
  }

  function set_eventsFlags(_: Int): Int {
    if (this.eventsFlags != v) {
      if (this.obj != null) {
      }
    }
    this.eventsFlags = v;
    return v;
  }

  function set_vars(_: Dynamic): Dynamic {
    if (this.obj != null) {
    }
    this.vars = v;
    return v;
  }

  function __load(_: other) {
    if (this.current != v.current) {
      if (this.obj != null) {
      }
    }
    this.current = v.current;
    if (this.current2 != v.current2) {
      if (this.obj != null) {
      }
    }
    this.current2 = v.current2;
    if (this.eventsFlags != v.eventsFlags) {
      if (this.obj != null) {
      }
    }
    this.eventsFlags = v.eventsFlags;
    if (this.obj != null) {
    }
    this.vars = v.vars;
  }

  function __string(): hl.Bytes {
    // toString@36132
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class st.dat._Struct.ExtendedSchema extends hxbit.Schema {
  static var __clid: Int;

  static function __constructor__(_: st.dat._Struct.ExtendedSchema) {
    // __constructor__@5213
    __constructor__(this);
  }

  function getCLID(): Int {
    return st.dat._Struct.$ExtendedSchema.__clid;
  }
}

class hxbit.Macros {
  static var PREFIX_VARS: haxe.ds.StringMap;
  static var IGNORED_META: haxe.ds.StringMap;
  static var VISIBILITY_VALUES: hl.types.ArrayDyn;
  static var CUSTOM_GETTERS: hl.types.ArrayObj;
  static var SERIALIZABLES: haxe.ds.StringMap;
  static var UNSERIALIZABLES: haxe.ds.StringMap;

  static function initVisibility(vis: hl.types.ArrayDyn) {
    hxbit.$Macros.VISIBILITY_VALUES = vis;
  }

  static function iterType(t: other, f: Function) {
    switch (t.constructorIndex) {
      case 7:
        var k = t.0;
        var v = t.1;
        f(k);
        f(v);
      case 8:
        t = t.0;
        f(t);
      case 9:
        var fields = t.0;
        while (fields.length > 0) {
          if (fields.length <= 0) {
            var tf = null;
          }
          tf = fields.array[0];
          0++;
          f(tf.type);
        }
      case 10:
        t = t.0;
        f(t);
      case 11:
        t = t.0;
        f(t);
      case 12:
        t = t.0;
        f(t);
      case 20:
        t = t.0;
        f(t);
    }
  }

  static function makeEnumPath(name: <none>): <none> {
    // split@7
    // join@61
    name = name.split(".").join("_");
    // charAt@2
    // toUpperCase@0
    // substr@8
    // __add__@21
    name = name.charAt(0).toUpperCase() + name.substr(1, null);
    // __add__@21
    return "hxbit.enumSer." + name;
  }
}

static function <none>(_: Bool) {}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(_: other) {
  if (reg0.1.length <= 0) {
  }
  reg0.0(reg0.1.array[0]);
}

static function <none>(_: other) {
  // addContract@20722
  reg0.0(reg0.2.addContract(reg0.1));
}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: hl.types.ArrayObj) {}

static function <none>(_: Bool) {}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: hl.types.ArrayObj) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  if (reg1 == null) {
    // addByte@5118
    v.0.addByte(0);
  } else {
    // addInt@5121
    v.0.addInt(reg1.length + 1);
    while (reg1.length > 0) {
      if (reg1.length <= 0) {
      }
      0++;
      if (reg1.array[0] == null) {
      }
      if (reg1.array[0]. == null) {
        reg1.array[0]. = reg1.array[0];
      }
      // addKnownRef@5305
      v.0.addKnownRef(reg1.array[0]);
    }
  }
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(_: other) {
  // deleteUser@6716
  reg0.1(reg0.2.deleteUser(reg0.0));
}

static function <none>(success: Function, _: Bool) {
  success(reg1);
}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(_: Function) {
  reg0(true);
}

static function <none>(_: other) {
  // deliverContract@20725
  reg0.2(deliverContract(reg0.5, reg0.4, reg0.0, reg0.1, reg0.3));
}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(_: other) {
  if (reg0.1.length <= 0) {
  }
  reg0.0(reg0.1.array[0]);
}

static function <none>(_: Bool) {}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(_: other) {
  reg0.2(true);
}

static function <none>(_: Bool) {}

static function <none>(_: hl.types.ArrayObj) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: hl.types.ArrayObj) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  if (reg1 == null) {
    // addByte@5118
    v.0.addByte(0);
  } else {
    // addInt@5121
    v.0.addInt(reg1.length + 1);
    while (reg1.length > 0) {
      if (reg1.length <= 0) {
      }
      0++;
      if (reg1.array[0] == null) {
      }
      if (reg1.array[0]. == null) {
        reg1.array[0]. = reg1.array[0];
      }
      // addKnownRef@5305
      v.0.addKnownRef(reg1.array[0]);
    }
  }
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(_: Bool) {}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(success: Function, _: Bool, _: hl.types.ArrayObj) {
  success(_);
}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(_: ent.b.BaseBuilding) {}

static function <none>(_: hl.types.ArrayObj) {}

static function <none>(_: Bool) {}

static function <none>(v: other, _: ent.b.BaseBuilding) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  if (reg1 == null) {
  } else {
    if (reg1. == null) {
      reg1. = reg1;
    }
  }
  // addKnownRef@5305
  v.0.addKnownRef(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: hl.types.ArrayObj) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  if (reg6 == null) {
    // addByte@5118
    v.0.addByte(0);
  } else {
    // addInt@5121
    v.0.addInt(reg6.length + 1);
    while (reg1.length > 0) {
      if (reg1.length <= 0) {
      }
      0++;
      if (reg1.array[0] == null) {
        // addByte@5118
        v.0.addByte(0);
      }
      // serialize@7176
      reg1.array[0].serialize(v.0);
    }
  }
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(_: Bool) {}

static function <none>(_: Bool) {}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(_: ent.Ship) {}

static function <none>(_: Bool) {}

static function <none>(v: other, _: ent.Ship) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  if (reg1 == null) {
  } else {
    if (reg1. == null) {
      reg1. = reg1;
    }
  }
  // addKnownRef@5305
  v.0.addKnownRef(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(v: other, _: Bool) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  // addBool@5126
  v.0.addBool(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

static function <none>(_: ent.Planet) {}

static function <none>(v: other, _: ent.Planet) {
  // beginAsyncRPCResult@5296
  if (v.1.beginAsyncRPCResult(v.2) == null) {
    return;
  }
  if (reg1 == null) {
  } else {
    if (reg1. == null) {
      reg1. = reg1;
    }
  }
  // addKnownRef@5305
  v.0.addKnownRef(reg1);
  // endAsyncRPCResult@5297
  v.1.endAsyncRPCResult();
}

