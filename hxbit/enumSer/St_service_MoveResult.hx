// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.enumSer.St_service_MoveResult {

  static function getSchema(): hxbit.Schema {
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

  static function doUnserialize(ctx: hxbit.Serializer): other {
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

  static function doClearReferences(__value: other, mark: Int): other {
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

  static function doMarkReferences(value: other, mark: Int, from: other) {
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

