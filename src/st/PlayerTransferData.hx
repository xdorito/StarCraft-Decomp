// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.$PlayerTransferData extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: st.PlayerTransferData) {
    // getString@5142
    __this.name = __ctx.getString();
    reg6++;
    __ctx.inPos = reg6;
    // get@351
    if (__ctx.input.get(__ctx.inPos) == 0) {
      __this.progress = null;
    } else {
      __ctx.inPos--;
      __ctx.inPos = __ctx.inPos;
      // doUnserialize@41747
      __this.progress = doUnserialize(__ctx);
    }
    reg6++;
    __ctx.inPos = reg6;
    // get@351
    if (__ctx.input.get(__ctx.inPos) == 0) {
      __this.ship = null;
    } else {
      __ctx.inPos--;
      __ctx.inPos = __ctx.inPos;
      // doUnserialize@10809
      __this.ship = doUnserialize(__ctx);
    }
    // getInt@5133
    if (__ctx.getInt() == 0) {
      var v0 = null;
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      v0 = <none>(alloc_array([missing expr], 0));
      while (__ctx.getInt() > 0) {
        reg15++;
        reg17++;
        __ctx.inPos = reg17;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          var e1 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@7183
        e1 = doUnserialize(__ctx);
        if (v0.length <= 0) {
          // __expand@84
          v0.__expand(0);
        }
        v0.array[0] = e1;
      }
    }
    __this.inventory = v0;
    // getInt64@362
    v0 = __ctx.input.getInt64(__ctx.inPos);
    __ctx.inPos = __ctx.inPos + 8;
    __this.credits = v0;
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    __this.playTime = __ctx.input.getFloat(__ctx.inPos);
    // getInt@5133
    __this.corpoDebt = __ctx.getInt();
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg15++;
        reg17++;
        __ctx.inPos = reg17;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          var e0 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@6700
        e0 = doUnserialize(__ctx);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    __this.personaEquip = <none>(alloc_array([missing expr], 0));
    // getInt@5133
    __this.transferCount = __ctx.getInt();
    // getInt@5133
    __this.ftoil = __ctx.getInt();
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg15++;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          e0 = null;
        }
        __ctx.getInt()--;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        // getInt@5133
        e0 = {content: __ctx.input.getInt64(__ctx.inPos), quantity: __ctx.getInt()};
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    __this.shipTanks = <none>(alloc_array([missing expr], 0));
    // getInt@5133
    var fbits = __ctx.getInt();
    if (fbits == 0) {
      __this.appearance = null;
    } else {
      fbits--;
      var hairColor2_ = null;
      var hairColor_ = null;
      var hair_ = null;
      var eyeColor_ = null;
      // getInt64@362
      __ctx.inPos = __ctx.inPos + 8;
      var v2 = __ctx.input.getInt64(__ctx.inPos);
      if (fbits && 1 != 0) {
        // getString@5142
        eyeColor_ = __ctx.getString();
      }
      // getInt@5133
      var face_ = __ctx.getInt();
      // getInt@5133
      var faceColor_ = __ctx.getInt();
      if (fbits && 2 != 0) {
        // getString@5142
        hair_ = __ctx.getString();
      }
      if (fbits && 4 != 0) {
        // getString@5142
        hairColor_ = __ctx.getString();
      }
      if (fbits && 8 != 0) {
        // getString@5142
        hairColor2_ = __ctx.getString();
      }
      reg16++;
      __ctx.inPos = reg16;
      // get@351
      var woman_ = if (__ctx.input.get(__ctx.inPos) != 0) {
        true;
      } else {
        false;
      };
      __this.appearance = {custo: v2, eyeColor: eyeColor_, face: face_, faceColor: faceColor_, hair: hair_, hairColor: hairColor_, hairColor2: hairColor2_, woman: woman_};
    }
  }

  dynamic function doSerialize(__this: st.PlayerTransferData) {
    // addString@5139
    __ctx.addString(__this.name);
    var v = __this.progress;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // serialize@41739
      v.serialize(__ctx);
    }
    v = __this.ship;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // serialize@10793
      v.serialize(__ctx);
    }
    if (__this.inventory == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.inventory.length + 1);
      while (__this.inventory.length > 0) {
        if (__this.inventory.length <= 0) {
        }
        0++;
        if (__this.inventory.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // serialize@7176
        __this.inventory.array[0].serialize(__ctx);
      }
    }
    // addInt64@5123
    __ctx.addInt64(__this.credits);
    // addFloat@5124
    __ctx.addFloat(__this.playTime);
    // addInt@5121
    __ctx.addInt(__this.corpoDebt);
    if (__this.personaEquip == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.personaEquip.length + 1);
      while (__this.personaEquip.length > 0) {
        if (__this.personaEquip.length <= 0) {
        }
        0++;
        if (__this.personaEquip.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        __this.personaEquip.array[0].<field17>(__ctx);
      }
    }
    // addInt@5121
    __ctx.addInt(__this.transferCount);
    // addInt@5121
    __ctx.addInt(__this.ftoil);
    if (__this.shipTanks == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.shipTanks.length + 1);
      while (__this.shipTanks.length > 0) {
        if (__this.shipTanks.length <= 0) {
        }
        0++;
        if (__this.shipTanks.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // addInt@5121
        __ctx.addInt(0 + 1);
        // addInt64@5123
        __ctx.addInt64(__this.shipTanks.array[0].content);
        // addInt@5121
        __ctx.addInt(__this.shipTanks.array[0].quantity);
      }
    }
    v = __this.appearance;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      var fbits = 0;
      if (v.eyeColor != null) {
        fbits = fbits || 1;
      }
      if (v.hair != null) {
        fbits = fbits || 2;
      }
      if (v.hairColor != null) {
        fbits = fbits || 4;
      }
      if (v.hairColor2 != null) {
        fbits = fbits || 8;
      }
      // addInt@5121
      __ctx.addInt(fbits + 1);
      // addInt64@5123
      __ctx.addInt64(v.custo);
      if (fbits && 1 != 0) {
        // addString@5139
        __ctx.addString(v.eyeColor);
      }
      // addInt@5121
      __ctx.addInt(v.face);
      // addInt@5121
      __ctx.addInt(v.faceColor);
      if (fbits && 2 != 0) {
        // addString@5139
        __ctx.addString(v.hair);
      }
      if (fbits && 4 != 0) {
        // addString@5139
        __ctx.addString(v.hairColor);
      }
      if (fbits && 8 != 0) {
        // addString@5139
        __ctx.addString(v.hairColor2);
      }
      // addBool@5126
      __ctx.addBool(v.woman);
    }
  }

  dynamic function __constructor__(_: st.Player) {
    // get_value@15807
    // set_value@14402
    // get_value@15807
    // get_value@15807
    this.__uid = get_value(hxbit.$Serializer.__SEQ) << 52 || get_value(hxbit.$Serializer.__UID);
    if (p.solo) {
      // thrown@23
      throw thrown("assert")
    }
    this.name = p.nameRef.name;
    this.progress = new st.PlayerProgressTData@7422();
    // loadFrom@41745
    this.progress.loadFrom(p.progress);
    this.ship = p.lastShip.model;
    // getContent@7134
    this.inventory = p.storage.getContent();
    // fromFloat@37124
    this.credits = fromFloat(p.selfCorpo.__credits / 100 + p.selfCorpo.__credits % 100 / 100);
    // get_playTime@6896
    this.playTime = p.get_playTime();
    this.corpoDebt = p.selfCorpo.currentDebt;
    if (p.persona.equipmentPreset == null) {
    }
    // copy@78
    this.personaEquip = p.persona.equipmentPreset.array.copy();
    var a = p.persona.appearance;
    this.appearance = {custo: a.custo, eyeColor: a.eyeColor, face: a.face, faceColor: a.faceColor, hair: a.hair, hairColor: a.hairColor, hairColor2: a.hairColor2, woman: a.woman};
    this.transferCount = p.transferCount;
    this.ftoil = p.lastShip.systems.ftoil;
    var tanks = p.lastShip.systems.tanks;
    if (tanks != null) {
      // alloc_array@333
      // <none>@334
      if (tanks == null) {
      }
      while (tanks.array.length > 0) {
        reg38++;
        if (tanks.array.length <= 0) {
          var s = null;
        }
        s = tanks.array.array[0];
        // push@64
      }
      this.shipTanks = <none>(alloc_array([missing expr], 0));
    }
  }
}

class st.PlayerTransferData {
  var name: <none>;
  var progress: st.PlayerProgressTData;
  var ship: st.dat.Ship;
  var inventory: hl.types.ArrayObj;
  var credits: other;
  var playTime: Float;
  var corpoDebt: Int;
  var personaEquip: hl.types.ArrayObj;
  var transferCount: Int;
  var ftoil: Int;
  var shipTanks: hl.types.ArrayObj;
  var appearance: other;
  var __uid: other;
  var __mark: Int;
  var : other;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.PlayerTransferData) {
    // getString@5142
    __this.name = __ctx.getString();
    reg6++;
    __ctx.inPos = reg6;
    // get@351
    if (__ctx.input.get(__ctx.inPos) == 0) {
      __this.progress = null;
    } else {
      __ctx.inPos--;
      __ctx.inPos = __ctx.inPos;
      // doUnserialize@41747
      __this.progress = doUnserialize(__ctx);
    }
    reg6++;
    __ctx.inPos = reg6;
    // get@351
    if (__ctx.input.get(__ctx.inPos) == 0) {
      __this.ship = null;
    } else {
      __ctx.inPos--;
      __ctx.inPos = __ctx.inPos;
      // doUnserialize@10809
      __this.ship = doUnserialize(__ctx);
    }
    // getInt@5133
    if (__ctx.getInt() == 0) {
      var v0 = null;
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      v0 = <none>(alloc_array([missing expr], 0));
      while (__ctx.getInt() > 0) {
        reg15++;
        reg17++;
        __ctx.inPos = reg17;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          var e1 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@7183
        e1 = doUnserialize(__ctx);
        if (v0.length <= 0) {
          // __expand@84
          v0.__expand(0);
        }
        v0.array[0] = e1;
      }
    }
    __this.inventory = v0;
    // getInt64@362
    v0 = __ctx.input.getInt64(__ctx.inPos);
    __ctx.inPos = __ctx.inPos + 8;
    __this.credits = v0;
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    __this.playTime = __ctx.input.getFloat(__ctx.inPos);
    // getInt@5133
    __this.corpoDebt = __ctx.getInt();
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg15++;
        reg17++;
        __ctx.inPos = reg17;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          var e0 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@6700
        e0 = doUnserialize(__ctx);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    __this.personaEquip = <none>(alloc_array([missing expr], 0));
    // getInt@5133
    __this.transferCount = __ctx.getInt();
    // getInt@5133
    __this.ftoil = __ctx.getInt();
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg15++;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          e0 = null;
        }
        __ctx.getInt()--;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        // getInt@5133
        e0 = {content: __ctx.input.getInt64(__ctx.inPos), quantity: __ctx.getInt()};
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    __this.shipTanks = <none>(alloc_array([missing expr], 0));
    // getInt@5133
    var fbits = __ctx.getInt();
    if (fbits == 0) {
      __this.appearance = null;
    } else {
      fbits--;
      var hairColor2_ = null;
      var hairColor_ = null;
      var hair_ = null;
      var eyeColor_ = null;
      // getInt64@362
      __ctx.inPos = __ctx.inPos + 8;
      var v2 = __ctx.input.getInt64(__ctx.inPos);
      if (fbits && 1 != 0) {
        // getString@5142
        eyeColor_ = __ctx.getString();
      }
      // getInt@5133
      var face_ = __ctx.getInt();
      // getInt@5133
      var faceColor_ = __ctx.getInt();
      if (fbits && 2 != 0) {
        // getString@5142
        hair_ = __ctx.getString();
      }
      if (fbits && 4 != 0) {
        // getString@5142
        hairColor_ = __ctx.getString();
      }
      if (fbits && 8 != 0) {
        // getString@5142
        hairColor2_ = __ctx.getString();
      }
      reg16++;
      __ctx.inPos = reg16;
      // get@351
      var woman_ = if (__ctx.input.get(__ctx.inPos) != 0) {
        true;
      } else {
        false;
      };
      __this.appearance = {custo: v2, eyeColor: eyeColor_, face: face_, faceColor: faceColor_, hair: hair_, hairColor: hairColor_, hairColor2: hairColor2_, woman: woman_};
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.PlayerTransferData) {
    // addString@5139
    __ctx.addString(__this.name);
    var v = __this.progress;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // serialize@41739
      v.serialize(__ctx);
    }
    v = __this.ship;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // serialize@10793
      v.serialize(__ctx);
    }
    if (__this.inventory == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.inventory.length + 1);
      while (__this.inventory.length > 0) {
        if (__this.inventory.length <= 0) {
        }
        0++;
        if (__this.inventory.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // serialize@7176
        __this.inventory.array[0].serialize(__ctx);
      }
    }
    // addInt64@5123
    __ctx.addInt64(__this.credits);
    // addFloat@5124
    __ctx.addFloat(__this.playTime);
    // addInt@5121
    __ctx.addInt(__this.corpoDebt);
    if (__this.personaEquip == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.personaEquip.length + 1);
      while (__this.personaEquip.length > 0) {
        if (__this.personaEquip.length <= 0) {
        }
        0++;
        if (__this.personaEquip.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        __this.personaEquip.array[0].<field17>(__ctx);
      }
    }
    // addInt@5121
    __ctx.addInt(__this.transferCount);
    // addInt@5121
    __ctx.addInt(__this.ftoil);
    if (__this.shipTanks == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.shipTanks.length + 1);
      while (__this.shipTanks.length > 0) {
        if (__this.shipTanks.length <= 0) {
        }
        0++;
        if (__this.shipTanks.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // addInt@5121
        __ctx.addInt(0 + 1);
        // addInt64@5123
        __ctx.addInt64(__this.shipTanks.array[0].content);
        // addInt@5121
        __ctx.addInt(__this.shipTanks.array[0].quantity);
      }
    }
    v = __this.appearance;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      var fbits = 0;
      if (v.eyeColor != null) {
        fbits = fbits || 1;
      }
      if (v.hair != null) {
        fbits = fbits || 2;
      }
      if (v.hairColor != null) {
        fbits = fbits || 4;
      }
      if (v.hairColor2 != null) {
        fbits = fbits || 8;
      }
      // addInt@5121
      __ctx.addInt(fbits + 1);
      // addInt64@5123
      __ctx.addInt64(v.custo);
      if (fbits && 1 != 0) {
        // addString@5139
        __ctx.addString(v.eyeColor);
      }
      // addInt@5121
      __ctx.addInt(v.face);
      // addInt@5121
      __ctx.addInt(v.faceColor);
      if (fbits && 2 != 0) {
        // addString@5139
        __ctx.addString(v.hair);
      }
      if (fbits && 4 != 0) {
        // addString@5139
        __ctx.addString(v.hairColor);
      }
      if (fbits && 8 != 0) {
        // addString@5139
        __ctx.addString(v.hairColor2);
      }
      // addBool@5126
      __ctx.addBool(v.woman);
    }
  }

  static function __constructor__(p: st.PlayerTransferData, _: st.Player) {
    // get_value@15807
    // set_value@14402
    // get_value@15807
    // get_value@15807
    this.__uid = get_value(hxbit.$Serializer.__SEQ) << 52 || get_value(hxbit.$Serializer.__UID);
    if (p.solo) {
      // thrown@23
      throw thrown("assert")
    }
    this.name = p.nameRef.name;
    this.progress = new st.PlayerProgressTData@7422();
    // loadFrom@41745
    this.progress.loadFrom(p.progress);
    this.ship = p.lastShip.model;
    // getContent@7134
    this.inventory = p.storage.getContent();
    // fromFloat@37124
    this.credits = fromFloat(p.selfCorpo.__credits / 100 + p.selfCorpo.__credits % 100 / 100);
    // get_playTime@6896
    this.playTime = p.get_playTime();
    this.corpoDebt = p.selfCorpo.currentDebt;
    if (p.persona.equipmentPreset == null) {
    }
    // copy@78
    this.personaEquip = p.persona.equipmentPreset.array.copy();
    var a = p.persona.appearance;
    this.appearance = {custo: a.custo, eyeColor: a.eyeColor, face: a.face, faceColor: a.faceColor, hair: a.hair, hairColor: a.hairColor, hairColor2: a.hairColor2, woman: a.woman};
    this.transferCount = p.transferCount;
    this.ftoil = p.lastShip.systems.ftoil;
    var tanks = p.lastShip.systems.tanks;
    if (tanks != null) {
      // alloc_array@333
      // <none>@334
      if (tanks == null) {
      }
      while (tanks.array.length > 0) {
        reg38++;
        if (tanks.array.length <= 0) {
          var s = null;
        }
        s = tanks.array.array[0];
        // push@64
      }
      this.shipTanks = <none>(alloc_array([missing expr], 0));
    }
  }

  function applyTo(_: st.Player) {
    // setName@7086
    p.setName(this.name, null);
    // saveTo@41746
    this.progress.saveTo(p.progress);
    var ship = p.lastShip;
    // setUnitData@8839
    ship.setUnitData(Blueprint(this.ship), null);
    if (p.storage == null) {
    } else {
      if (p.storage. == null) {
        p.storage. = p.storage;
      }
    }
    // storeAll@22109
    // setAppearance@10186
    p.persona.setAppearance(this.appearance, false, null);
    // set_ftoil@10656
    // set_hull@8937
    // set_lastPlayTime@7035
    if (this.shipTanks != null) {
      while (this.shipTanks.length > 0) {
        if (this.shipTanks.length <= 0) {
          var s = null;
        }
        s = this.shipTanks.array[0];
        var i = 0;
        i++;
        if (ship.systems.tanks.array.length <= i) {
          var t = null;
        }
        t = ship.systems.tanks.array.array[i];
        if (t.obj != null) {
        }
        t.content = s.content;
        if (t.obj != null) {
        }
        t.quantity = s.quantity;
      }
    }
    // getTime@418
    // set_lastTransferTime@7064
    // set_transferCount@7061
    // copy@78
    if (this.personaEquip.copy() == null) {
    } else {
      while (this.personaEquip.copy().length > 0) {
        if (this.personaEquip.copy().length <= 0) {
        }
        0++;
        if (this.personaEquip.copy().array[0] != null) {
          if (new hxbit.ArrayProxyData@935(this.personaEquip.copy()) == null) {
          }
          if (new hxbit.ArrayProxyData@935(this.personaEquip.copy()). == null) {
            new hxbit.ArrayProxyData@935(this.personaEquip.copy()). = new hxbit.ArrayProxyData@935(this.personaEquip.copy());
          }
          // bindHost@10497
          this.personaEquip.copy().array[0].bindHost(new hxbit.ArrayProxyData@935(this.personaEquip.copy()), 0);
        }
      }
    }
    // set_equipmentPreset@10165
    // closure capture
    <construct0>().0 = p;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41803
    // transaction@5082
    p.selfCorpo.transaction((_: other) -> {
      // set___credits@6708
      // set_currentDebt@6818
    }, null);
  }

  function getCLID(): Int {
    return st.$PlayerTransferData.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // doSerialize@41750
    doSerialize(__ctx, this);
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
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "content", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "quantity", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 8)[0] = {name: "custo", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[1] = {name: "eyeColor", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[2] = {name: "face", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[3] = {name: "faceColor", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[4] = {name: "hair", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[5] = {name: "hairColor", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[6] = {name: "hairColor2", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[7] = {name: "woman", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(st.$PlayerTransferData.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    this.__mark = this.__mark && mark >> 16 || mark && 65535;
    if (this.progress != null) {
      // markReferences@41741
      this.progress.markReferences(mark, from);
    }
    if (this.ship != null) {
      // markReferences@10795
      this.ship.markReferences(mark, from);
    }
    if (this.inventory != null) {
      var __val = new haxe.iterators.ArrayIterator@8845(this.inventory);
      while (__val.hasNext()) {
        __val = __val.next();
        if (__val != null) {
          // markReferences@7178
          __val.markReferences(mark, from);
        }
      }
    }
    if (this.personaEquip != null) {
      while (this.personaEquip.length > 0) {
        if (this.personaEquip.length <= 0) {
          __val = null;
        }
        __val = this.personaEquip.array[0];
        0++;
        if (__val != null) {
          __val.<field19>(mark, from);
        }
      }
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    this.__mark = this.__mark && mark >> 16 || mark && 65535;
    if (this.progress != null) {
      // clearReferences@41742
      this.progress.clearReferences(mark);
    }
    if (this.ship != null) {
      // clearReferences@10796
      this.ship.clearReferences(mark);
    }
    var __arr = this.inventory;
    if (__arr != null) {
      while (__arr.length > 0) {
        if (__arr.length <= 0) {
          var __val = null;
        }
        __val = __arr.array[0];
        var i = 0;
        i++;
        if (__val != null) {
          // clearReferences@7179
          __val.clearReferences(mark);
        }
      }
    }
    __arr = this.personaEquip;
    if (__arr != null) {
      while (__arr.length > 0) {
        if (__arr.length <= 0) {
          __val = null;
        }
        __val = __arr.array[0];
        i = 0;
        i++;
        if (__val != null) {
          __val.<field20>(mark);
        }
      }
    }
  }

  function unserializeInit() {}

  function unserialize(_: hxbit.Serializer) {
    // doUnserialize@41751
    doUnserialize(__ctx, this);
  }
}

static function <none>(_: other) {
  // set___credits@6708
  // set_currentDebt@6818
}

