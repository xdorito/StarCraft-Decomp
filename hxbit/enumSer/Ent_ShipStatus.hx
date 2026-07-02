// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.enumSer.Ent_ShipStatus {

  static function getSchema(): hxbit.Schema {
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

  static function doUnserialize(ctx: hxbit.Serializer): other {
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

  static function doMarkReferences(value: other, mark: Int, from: other) {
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

  static function doClearReferences(__value: other, mark: Int): other {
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

