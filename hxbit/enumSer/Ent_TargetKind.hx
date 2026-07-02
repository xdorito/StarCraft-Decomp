// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.enumSer.Ent_TargetKind {

  static function getSchema(): hxbit.Schema {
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

  static function doSerialize(ctx: hxbit.Serializer, v: other) {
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

  static function doUnserialize(ctx: hxbit.Serializer): other {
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

  static function doMarkReferences(value: other, mark: Int, from: other) {
    if (value != null) {
    }
  }

  static function doClearReferences(__value: other, mark: Int): other {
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

