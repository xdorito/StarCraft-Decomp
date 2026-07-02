// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.enumSer.Ent_PersonaLocation {

  static function doClearReferences(__value: other, mark: Int): other {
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

  static function doUnserialize(ctx: hxbit.Serializer): other {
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

  static function doSerialize(ctx: hxbit.Serializer, v: other) {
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

  static function doMarkReferences(value: other, mark: Int, from: other) {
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

  static function getSchema(): hxbit.Schema {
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

