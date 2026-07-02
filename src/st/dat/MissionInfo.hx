// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.dat.MissionInfo extends st.dat.Struct {
  var uid: Int;
  var guid: other;
  var current: Int;
  var current2: Int;
  var eventsFlags: Int;
  var vars: Dynamic;
  var target: ent.SpaceObject;
  var targets: hxbit.ArrayProxyData;
  var system: ent.System;
  var flags: hxbit.EnumFlagsData;
  var spaceCache: hxbit.MapData;
  var completed: Bool;
  var inf: other;
  static var __variants: hl.types.ArrayObj;
  static var __clid: Int;

  static function getMultiSchema(forSave: other): hxbit.Schema {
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

  static function __constructor__(kind: st.dat.MissionInfo, _: <none>) {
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

  static function doUnserialize(ctx: hxbit.Serializer): other {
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

  function getKind(): <none> {
    // get_inf@12920
    return this.get_inf().id;
  }

  function get_inf(): other {
    if (this.inf == null) {
      // get@1970
      this.inf = get(this.guid);
    }
    return this.inf;
  }

  function get_values(): other {
    // get_inf@12920
    return this.get_inf().values;
  }

  function getProgress(): Float {
    // get_inf@12920
    // get_inf@12920
    var total = this.get_inf().values.count + this.get_inf().values.count2;
    if (total == 0) {
      return this.current / 100;
    }
    return this.current + this.current2 / total;
  }

  function getTarget(_: Int): ent.SpaceObject {
    if (gid == 0) {
      return this.target;
    }
    if (this.targets == null) {
      return null;
    }
    if (this.targets.array.length <= gid - 1) {
    }
    return this.targets.array.array[gid - 1];
  }

  function hasEvent(_: <none>): Bool {
    // get_inf@12920
    while (this.get_inf().event.length > 0) {
      if (this.get_inf().event.length <= 0) {
        var e = null;
      }
      e = this.get_inf().event.array[0];
      var i = 0;
      i++;
      if (e.id == event) {
        if (this.eventsFlags && 1 << i != 0) {
        }
        return false;
      }
    }
    return false;
  }

  function setEvent(v: <none>, _: Bool) {
    // get_inf@12920
    while (this.get_inf().event.length > 0) {
      if (this.get_inf().event.length <= 0) {
        var e = null;
      }
      e = this.get_inf().event.array[0];
      var i = 0;
      i++;
      if (e.id == event) {
        if (v) {
          if (this.obj != null) {
          }
          this.eventsFlags = this.eventsFlags || 1 << i;
        }
        if (this.obj != null) {
        }
        this.eventsFlags = this.eventsFlags && 1 << i ^ -1;
        break;
      }
    }
  }

  function set_uid(_: Int): Int {
    if (this.obj != null) {
    }
    this.uid = v;
    return v;
  }

  function set_guid(_: other): other {
    if (this.obj != null) {
    }
    this.guid = v;
    return v;
  }

  function set_current(_: Int): Int {
    if (this.obj != null) {
    }
    this.current = v;
    return v;
  }

  function set_current2(_: Int): Int {
    if (this.obj != null) {
    }
    this.current2 = v;
    return v;
  }

  function set_eventsFlags(_: Int): Int {
    if (this.obj != null) {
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

  function set_target(_: ent.SpaceObject): ent.SpaceObject {
    if (this.obj != null) {
    }
    this.target = v;
    return v;
  }

  function set_targets(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.obj != null) {
    }
    if (this.targets != null) {
      // unbindHost@6885
      this.targets.unbindHost();
    }
    this.targets = v;
    if (v != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      v.bindHost(this, 0);
    }
    return v;
  }

  function set_system(_: ent.System): ent.System {
    if (this.obj != null) {
    }
    this.system = v;
    return v;
  }

  function set_flags(_: hxbit.EnumFlagsData): hxbit.EnumFlagsData {
    if (this.obj != null) {
    }
    if (this.flags != null) {
      // unbindHost@6885
      this.flags.unbindHost();
    }
    this.flags = v;
    if (v != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      v.bindHost(this, 0);
    }
    return v;
  }

  function set_spaceCache(_: hxbit.MapData): hxbit.MapData {
    if (this.obj != null) {
    }
    if (this.spaceCache != null) {
      // unbindHost@6885
      this.spaceCache.unbindHost();
    }
    this.spaceCache = v;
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
    return st.dat.$MissionInfo.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // set@533
    __ctx.usedStructs.set("st.dat.MissionInfo", true);
    // getCLID@12937
    // addByte@5118
    __ctx.addByte(this.getCLID());
    // addInt@5121
    __ctx.addInt(this.uid);
    // addInt64@5123
    __ctx.addInt64(this.guid);
    // addInt@5121
    __ctx.addInt(this.current);
    // addInt@5121
    __ctx.addInt(this.current2);
    // addInt@5121
    __ctx.addInt(this.eventsFlags);
    // addDynamic@5145
    __ctx.addDynamic(this.vars);
    if (this.target == null) {
    } else {
      if (this.target. == null) {
        this.target. = this.target;
      }
    }
    __ctx.input(this.target);
    if (this.targets == null) {
    }
    if (this.targets.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.targets.array.length + 1);
      while (this.targets.array.length > 0) {
        if (this.targets.array.length <= 0) {
        }
        0++;
        if (this.targets.array.array[0] == null) {
        }
        if (this.targets.array.array[0]. == null) {
          this.targets.array.array[0]. = this.targets.array.array[0];
        }
        __ctx.input(this.targets.array.array[0]);
      }
    }
    if (this.system == null) {
    } else {
      if (this.system. == null) {
        this.system. = this.system;
      }
    }
    __ctx.input(this.system);
    // addInt@5121
    __ctx.addInt(this.flags.value);
    if (this.spaceCache == null) {
    }
    if (this.spaceCache.map == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_array@333
      // <none>@334
      // keys@536
      while (this.spaceCache.map.keys().hasNext()) {
        // push@64
      }
      // addInt@5121
      __ctx.addInt(reg15.length + 1);
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        // addString@5139
        __ctx.addString(<none>(alloc_array([missing expr], 0)).array[0]);
        // get@532
        if (this.spaceCache.map.get(<none>(alloc_array([missing expr], 0)).array[0]) == null) {
        }
        if (this.spaceCache.map.get(<none>(alloc_array([missing expr], 0)).array[0]). == null) {
          this.spaceCache.map.get(<none>(alloc_array([missing expr], 0)).array[0]). = this.spaceCache.map.get(<none>(alloc_array([missing expr], 0)).array[0]);
        }
        __ctx.input(this.spaceCache.map.get(<none>(alloc_array([missing expr], 0)).array[0]));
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
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.vars != null) {
      // markReferencesDyn@5231
      markReferencesDyn(this.vars, mark, from);
    }
    if (this.target != null) {
      this.target.__bits1(mark, from);
    }
    if (this.targets != null) {
      if (this.targets == null) {
      }
      while (this.targets.array.length > 0) {
        reg10++;
        if (this.targets.array.length <= 0) {
          var __val = null;
        }
        __val = this.targets.array.array[0];
        if (__val != null) {
          __val.__bits1(mark, from);
        }
      }
    }
    if (this.system != null) {
      // markReferences@5561
      this.system.markReferences(mark, from);
    }
    if (this.spaceCache != null) {
      // iterator@537
      __val = this.spaceCache.map.iterator();
      while (__val.hasNext()) {
        __val = __val.next();
        if (__val != null) {
          __val.__bits1(mark, from);
        }
      }
    }
  }

  function clearReferences(_: Int) {
    // clearReferencesDyn@5232
    var _e = clearReferencesDyn(this.vars, mark);
    if (_e != this.vars) {
      if (this.obj != null) {
      }
      this.vars = _e;
    }
    if (this.target != null) {
      if (this.target.__mark && -2147483648 != 0) {
        if (this.obj != null) {
        }
        this.target = null;
      } else {
        this.target.__bits2(mark);
      }
    }
    var __arr = this.targets;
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
          __val.__bits2(mark);
        }
      }
    }
    if (this.system != null) {
      if (this.system.__mark && -2147483648 != 0) {
        if (this.obj != null) {
        }
        this.system = null;
      } else {
        // clearReferences@5562
        this.system.clearReferences(mark);
      }
    }
    var __map = this.spaceCache;
    if (__map != null) {
      if (__map.map == null) {
      } else {
        if (__map.map. == null) {
          __map.map. = __map.map;
        }
      }
      while (reg22.keys().hasNext()) {
        var __key = reg22.keys().next();
        __val = __map.map.get(__key);
        if (__val != null) {
          if (__val.__mark && -2147483648 != 0) {
            // remove@535
            if (__map.map.remove(__key)) {
              if (__map.obj != null) {
              }
            }
            continue;
          }
          __val.__bits2(mark);
        }
      }
    }
  }

  function unserializeInit() {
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
    this.completed = false;
  }

  function unserialize(_: hxbit.Serializer) {
    // getInt@5133
    if (this.obj != null) {
    }
    this.uid = __ctx.getInt();
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    if (this.obj != null) {
    }
    this.guid = v1;
    // getInt@5133
    if (this.obj != null) {
    }
    this.current = __ctx.getInt();
    // getInt@5133
    if (this.obj != null) {
    }
    this.current2 = __ctx.getInt();
    // getInt@5133
    if (this.obj != null) {
    }
    this.eventsFlags = __ctx.getInt();
    // getDynamic@5144
    if (this.obj != null) {
    }
    this.vars = __ctx.getDynamic();
    if (this.obj != null) {
    }
    this.target = __ctx.usedStructs(ent.$SpaceObject, ent.$SpaceObject.__clid);
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg19++;
        var e0 = __ctx.usedStructs(ent.$SpaceObject, ent.$SpaceObject.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    if (this.obj != null) {
    }
    if (this.targets != null) {
      // unbindHost@6885
      this.targets.unbindHost();
    }
    this.targets = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
    if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).bindHost(this, 0);
    }
    if (this.obj != null) {
    }
    this.system = __ctx.usedStructs(ent.$System, ent.$System.__clid);
    // getInt@5133
    var v = __ctx.getInt();
    if (this.obj != null) {
    }
    if (this.flags != null) {
      // unbindHost@6885
      this.flags.unbindHost();
    }
    this.flags = new hxbit.EnumFlagsData@3487(v);
    if (new hxbit.EnumFlagsData@3487(v) != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      new hxbit.EnumFlagsData@3487(v).bindHost(this, 0);
    }
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        // getString@5142
        var k0 = __ctx.getString();
        var v0 = __ctx.usedStructs(ent.$SpaceObject, ent.$SpaceObject.__clid);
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
    }
    if (this.obj != null) {
    }
    if (this.spaceCache != null) {
      // unbindHost@6885
      this.spaceCache.unbindHost();
    }
    this.spaceCache = new hxbit.MapData@937(new haxe.ds.StringMap@137());
    if (new hxbit.MapData@937(new haxe.ds.StringMap@137()) != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      new hxbit.MapData@937(new haxe.ds.StringMap@137()).bindHost(this, 0);
    }
  }
}

