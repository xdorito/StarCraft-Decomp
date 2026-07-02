// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class ent.b.Station>

class ent.b.$StationFloor extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: ent.b.StationFloor) {
    // set_station@21012
    // getInt@5133
    // set_floorIdx@21015
  }

  dynamic function __constructor__(st: Int, _: ent.b.Station) {
    this.databaseFlags = this.databaseFlags || 1;
    // set_station@21012
    // set_floorIdx@21015
    // __constructor__@5702
    __constructor__(this, st.parentState, "StationFloor", null);
    // getClass@15771
    if (getClass(this) == ent.b.$StationFloor) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doSerialize(__this: ent.b.StationFloor) {
    if (__this.station == null) {
    } else {
      if (__this.station. == null) {
        __this.station. = __this.station;
      }
    }
    __ctx.input(__this.station);
    // addInt@5121
    __ctx.addInt(__this.floorIdx);
  }
}

class ent.b.StationFloor extends ent.Building {
  var station: ent.b.Station;
  var floorIdx: Int;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.StationFloor) {
    // set_station@21012
    // getInt@5133
    // set_floorIdx@21015
  }

  static function __constructor__(floorIdx: ent.b.StationFloor, st: Int, _: ent.b.Station) {
    this.databaseFlags = this.databaseFlags || 1;
    // set_station@21012
    // set_floorIdx@21015
    // __constructor__@5702
    __constructor__(this, st.parentState, "StationFloor", null);
    // getClass@15771
    if (getClass(this) == ent.b.$StationFloor) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.StationFloor) {
    if (__this.station == null) {
    } else {
      if (__this.station. == null) {
        __this.station. = __this.station;
      }
    }
    __ctx.input(__this.station);
    // addInt@5121
    __ctx.addInt(__this.floorIdx);
  }

  function useBatcher(): Bool {
    return true;
  }

  function isCurrentServer(): Bool {
    // isCurrentServer@5430
    return this.station.isCurrentServer();
  }

  function get_instance(): other {
    if (this.station.soInf.props.floors.length <= this.floorIdx) {
    }
    // get_instance@781
    return get_instance(this.station.soInf.props.floors.array[this.floorIdx]);
  }

  function get_rootBuilding(): ent.Building {
    return this.station;
  }

  function isInWorld(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.persona.location.constructorIndex == 1) {
      var st = get_value(st.$State.CURRENT_MODE).0.me.persona.location.0;
      var room = get_value(st.$State.CURRENT_MODE).0.me.persona.location.1;
      if (room && 63 != this.floorIdx) {
        return false;
      }
    } else {
      return false;
    }
    // isInWorld@5363
    var b = this.isInWorld();
    if (b) {
      return true;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
    }
    this.instanceID = get_value(st.$State.CURRENT_MODE).0.me.persona.instanceID;
    // isInWorld@5363
    b = this.isInWorld();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    var ctrl = if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
      get_value(st.$State.CURRENT_MODE).0.me.currentShip;
    } else {
      get_value(st.$State.CURRENT_MODE).0.me.persona;
    };
    ctrl.instanceID = this.instanceID;
    return b;
  }

  function getModel(): hxd.res.Resource {
    // get_instance@21000
    // load@14468
    return load(this.get_instance().props.prefab);
  }

  function getPreloads(_: other): hl.types.ArrayObj {
    if (when.constructorIndex == 0) {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    }
    // getPreloads@5374
    return this.getPreloads(when);
  }

  function getCLID(): Int {
    return ent.b.$StationFloor.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5673
    this.serialize(__ctx);
    // doSerialize@21022
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5674
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.b.$StationFloor.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5675
    this.markReferences(mark, from);
    if (this.station != null) {
      // markReferences@9500
      this.station.markReferences(mark, from);
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5676
    this.clearReferences(mark);
    if (this.station != null) {
      if (this.station.__mark && -2147483648 != 0) {
        // set_station@21012
      } else {
        // clearReferences@9501
        this.station.clearReferences(mark);
      }
    }
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5678
    this.unserialize(__ctx);
    // doUnserialize@21023
    doUnserialize(__ctx, this);
  }

  function __net_mark_station(_: ent.b.Station): ent.b.Station {
    if (this.station != v) {
      // networkSetBit@5031
      this.networkSetBit(10);
    }
    return v;
  }

  function set_station(_: ent.b.Station): ent.b.Station {
    if (this.station != v) {
      // networkSetBit@5031
      this.networkSetBit(10);
    }
    this.station = v;
    return v;
  }

  function get_networkPropStation(): Int {
    return 10;
  }

  function __net_mark_floorIdx(_: Int): Int {
    if (this.floorIdx != v) {
      // networkSetBit@5031
      this.networkSetBit(11);
    }
    return v;
  }

  function set_floorIdx(_: Int): Int {
    if (this.floorIdx != v) {
      // networkSetBit@5031
      this.networkSetBit(11);
    }
    this.floorIdx = v;
    return v;
  }

  function get_networkPropFloorIdx(): Int {
    return 11;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@5686
        this.networkSetBitCond(b);
      case 10:
        // networkSetBit@5031
        this.networkSetBit(10);
      case 11:
        // networkSetBit@5031
        this.networkSetBit(11);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5690
    this.networkFlush(ctx);
    if (b1 && 1024 != 0) {
      if (this.station == null) {
      } else {
        if (this.station. == null) {
          this.station. = this.station;
        }
      }
      ctx.input(this.station);
    }
    if (b1 && 2048 != 0) {
      // addInt@5121
      ctx.addInt(this.floorIdx);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5691
    this.networkSync(ctx);
    if (this.__bits1 && 1024 != 0) {
      this.__host.isSyncingProperty = 10;
      // set_station@21012
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 2048 != 0) {
      this.__host.isSyncingProperty = 11;
      // getInt@5133
      // set_floorIdx@21015
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5692
    var mask = this.getVisibilityMask(groups) || 3072;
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
    if (10 > id) {
      // networkGetName@5695
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "station";
        return "floorIdx";
    }
  }
}

class ent.b.$StationPrefab extends hl.Class {

  dynamic function __constructor__(d: hxd.res.Resource, _: hxd.res.Resource) {
    // check@14
    if (hrt.prefab.$Resource.check(s)) {
    }
    this.station = null;
    // check@14
    if (hrt.prefab.$Resource.check(d)) {
    }
    this.dock = null;
    // __constructor__@21027
    __constructor__(this);
    // __add__@21
    // __add__@21
    // setName@21026
    this.setName(this.station.entry.<field10>() + "@" + this.dock.entry.<field10>());
  }
}

class ent.b._Station.$RoomId_Impl_ extends hl.Class {

  dynamic function getRoom(): Int {
    return this;
  }

  dynamic function matchAccess(access: other): Bool {
    if (this == access.room) {
    }
    return false;
  }

  dynamic function toDockName(station: ent.b.Station): <none> {
    var floors = station.soInf.props.floors;
    if (floors == null) {
      return null;
    }
    var l = if (floors.length <= this && 63) {
      null;
    } else {
      floors.array[this && 63];
    };
    // get_instance@781
    var suffix = if (get_instance(l).props.flags && 1 << 1 != 0) {
      "L";
    } else {
      "S";
    };
    // fromCharCode@15
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    return fromCharCode(65 + this >> 8 && 255) + "-" + this >> 16 && 65535 + suffix;
  }

  dynamic function get_instance(): Int {
    return this >> 16 && 65535;
  }

  dynamic function _hx_new(size: other, entrance: other, instance: other): Int {
    if (0 > floor) {
      // thrown@23
      throw thrown("assert")
    }
    var floorSByte = floor && 63;
    var sizeSByte = size && 3 << 6;
    var entranceByte = entrance && 255 << 8;
    var instanceShort = instance && 65535 << 16;
    return floorSByte || sizeSByte || entranceByte || instanceShort;
  }

  dynamic function toAccess(slot: Int): other {
    return {room: this, slot: slot};
  }

  dynamic function toString(): <none> {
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
    return "Hangar(" + this >> 16 && 65535 + ":" + this >> 6 && 3 + ":" + this >> 8 && 255 + ")";
  }

  dynamic function get_size(): Int {
    return this >> 6 && 3;
  }

  dynamic function get_floor(): Int {
    return this && 63;
  }

  dynamic function getInstanceData(station: ent.b.Station): other {
    if (station.soInf.props != null) {
      if (station.soInf.props.floors.length <= this && 63) {
      }
    }
    if (null != null) {
      // get_instance@781
      return get_instance(null);
    }
    return null;
  }

  dynamic function getFloorBuilding(station: ent.b.Station): ent.Building {
    if (this && 63 != 63) {
    }
    if (this && 63 == 61) {
    } else {
      if (station.soInf.props != null) {
        if (station.soInf.props.floors.length <= this && 63) {
        }
      }
      if (null != null) {
        // get_instance@781
      }
      if (null != null) {
      }
      if (null.props.flags && 1 << 0 != 0) {
      }
    }
    if (false) {
      return station;
    }
    if (station.floors.array.length <= this && 63) {
    }
    return station.floors.array.array[this && 63];
  }

  dynamic function get_entrance(): Int {
    return this >> 8 && 255;
  }
}

class ent.b.StationPrefab extends logic.gen.GenPrefab {
  var station: hrt.prefab.Resource;
  var dock: hrt.prefab.Resource;

  static function __constructor__(s: ent.b.StationPrefab, d: hxd.res.Resource, _: hxd.res.Resource) {
    // check@14
    if (hrt.prefab.$Resource.check(s)) {
    }
    this.station = null;
    // check@14
    if (hrt.prefab.$Resource.check(d)) {
    }
    this.dock = null;
    // __constructor__@21027
    __constructor__(this);
    // __add__@21
    // __add__@21
    // setName@21026
    this.setName(this.station.entry.<field10>() + "@" + this.dock.entry.<field10>());
  }

  function loadRec(_: hrt.prefab.Prefab) {
    if (p._children != null) {
    }
    if (hrt.prefab.$Prefab.NULL_CHILDREN != null) {
      if (p._children != null) {
      }
    }
    var c = new haxe.iterators.ArrayIterator@8845(reg8);
    while (c.hasNext()) {
      c = c.next();
      // loadRec@21028
      this.loadRec(c);
    }
    // getCdbType@4796
    if (p.getCdbType() == "specialProps") {
      var spe = p.props;
      if (spe.kind != null) {
        if (spe.kind == 3) {
          c = this.dock.reloadedVersion().editorOnly(null, null, null);
          c.name = "_merged";
          // addChild@4776
          p.addChild(c);
        }
      }
    }
  }

  function loadBypassCache(): hrt.prefab.Prefab {
    var prefab = this.station.cacheVersion();
    // loadRec@21028
    this.loadRec(prefab);
    return prefab;
  }

  function load(): hrt.prefab.Prefab {
    var prefab = this.station.reloadedVersion().editorOnly(null, null, null);
    // loadRec@21028
    this.loadRec(prefab);
    return prefab;
  }
}

static function <none>(o: h3d.scene.Object): h3d.scene.pbr.Light {
  // check@14
  var l = if (h3d.scene.pbr.$Light.check(o)) {
    o;
  } else {
    null;
  };
  if (l != null) {
    if (l.flags && 2 != 0) {
      return l;
    }
  }
  return null;
}

static function <none>(_: ent.b.Station) {
  if (reg0.hangars.map == null) {
  } else {
    if (reg0.hangars.map. == null) {
    }
  }
  while (new haxe.iterators.MapKeyValueIterator@12961(reg0.hangars.map).hasNext()) {
    var roomId = new haxe.iterators.MapKeyValueIterator@12961(reg0.hangars.map).next().key;
    var h = new haxe.iterators.MapKeyValueIterator@12961(reg0.hangars.map).next().value;
    while (h.array.length > 0) {
      var i = 0;
      i++;
      if (h.array.length <= i) {
        var s = null;
      }
      s = h.array.array[i];
      if (s == null) {
        continue;
      }
      if (s.status.constructorIndex == 1) {
        var b = s.status.0;
        var access = s.status.1;
        if (b == reg0) {
          if (access.room == roomId) {
            var docked = true;
          }
        }
        docked = false;
      }
      docked = false;
      if (!docked) {
        // getName@5656
        // __add__@21
        // __add__@21
        // toString@21035
        // __add__@21
        new dynobj@10325()["fileName"] = "src/ent/b/Station.hx";
        new dynobj@10325()["lineNumber"] = 296;
        new dynobj@10325()["className"] = "ent.b.Station";
        new dynobj@10325()["methodName"] = "patch";
        trace("[WARNING] freeing outdated slot in " + reg0.getName() + " " + toString(roomId));
        if (h.array.length <= i) {
          // __expand@84
          h.array.__expand(i);
        }
        h.array.array[i] = null;
        if (h.obj != null) {
        }
      }
    }
  }
}

// <failed to decompile function <none>@21039>

static function <none>(c: h3d.scene.Object): hrt.prefab.l3d.CameraSyncObject {
  // check@14
  if (hrt.prefab.l3d.$CameraSyncObject.check(c)) {
  }
  return null;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  // getRef@5162
  _v = reg1.getRef(st.$Marketplace, st.$Marketplace.__clid);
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
  // getInt@5133
  if (reg1.getInt() == 0) {
    _v = null;
  } else {
    reg1.getInt()--;
    // alloc_array@333
    // <none>@334
    _v = <none>(alloc_array([missing expr], 0));
    while (reg1.getInt() > 0) {
      reg12++;
      // getInt@5133
      if (reg1.getInt() == 0) {
        var e0 = null;
      }
      reg1.getInt()--;
      if (reg1.getInt() && 1 != 0) {
        // getInt@5133
        if (reg1.getInt() == 0) {
          break;
        }
        reg1.getInt()--;
        // alloc_array@333
        // <none>@334
        while (reg1.getInt() > 0) {
          reg21++;
          // getRef@5162
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = reg1.getRef(ent.$Ship, ent.$Ship.__clid);
        }
      }
      // getInt@5133
      e0 = {accessShips: <none>(alloc_array([missing expr], 0)), room: reg1.getInt()};
      if (_v.length <= 0) {
        // __expand@84
        _v.__expand(0);
      }
      _v.array[0] = e0;
    }
  }
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

