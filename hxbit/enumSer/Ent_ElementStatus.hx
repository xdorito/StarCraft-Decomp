// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.enumSer.Ent_ElementStatus {

  static function doUnserialize(ctx: hxbit.Serializer): other {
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

  static function doMarkReferences(value: other, mark: Int, from: other) {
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

  static function doClearReferences(__value: other, mark: Int): other {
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

  static function getSchema(): hxbit.Schema {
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

