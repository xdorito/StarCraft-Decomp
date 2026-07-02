// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.enumSer.Ent_b_InstanceOrigin {

  static function doMarkReferences(value: other, mark: Int, from: other) {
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

  static function doSerialize(ctx: hxbit.Serializer, v: other) {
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

  static function doClearReferences(__value: other, mark: Int): other {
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

  static function doUnserialize(ctx: hxbit.Serializer): other {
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

  static function getSchema(): hxbit.Schema {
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

