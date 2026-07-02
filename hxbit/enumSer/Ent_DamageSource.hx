// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.enumSer.Ent_DamageSource {

  static function doUnserialize(ctx: hxbit.Serializer): other {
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

  static function getSchema(): hxbit.Schema {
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

  static function doMarkReferences(value: other, mark: Int, from: other) {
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

  static function doClearReferences(__value: other, mark: Int): other {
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

