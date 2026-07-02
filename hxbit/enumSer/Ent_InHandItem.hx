// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.enumSer.Ent_InHandItem {

  static function getSchema(): hxbit.Schema {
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

  static function doClearReferences(__value: other, mark: Int): other {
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

  static function doSerialize(ctx: hxbit.Serializer, v: other) {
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

  static function doUnserialize(ctx: hxbit.Serializer): other {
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

  static function doMarkReferences(value: other, mark: Int, from: other) {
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

