// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.enumSer.St_ProgressNotify {

  static function doMarkReferences(value: other, mark: Int, from: other) {
    if (value != null) {
      switch (value.constructorIndex) {
        case 0:
          var k = value.0;
        case 1:
          var a = value.0;
          var __from = value.1;
          var to = value.2;
          var level = value.3;
        case 2:
          k = value.0;
        case 3:
          k = value.0;
          var success = value.1;
        case 4:
          var p = value.0;
        case 5:
          k = value.0;
        case 6:
          var s = value.0;
          if (s != null) {
            s.__bits1(mark, from);
          }
        case 7:
          s = value.0;
          if (s != null) {
            // markReferences@11653
            s.markReferences(mark, from);
          }
        case 8:
          var amount = value.0;
        case 9:
          var kind = value.0;
        case 10:
          kind = value.0;
        case 11:
          kind = value.0;
        case 12:
          kind = value.0;
        case 13:
          kind = value.0;
          var enrichmentIdx = value.1;
        case 14:
          kind = value.0;
          var id = value.1;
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
          var _k = v.0;
          // addByte@5118
          ctx.addByte(1);
          // addString@5139
          ctx.addString(_k);
        case 1:
          var _a = v.0;
          var _from = v.1;
          var _to = v.2;
          var _level = v.3;
          // addByte@5118
          ctx.addByte(2);
          // addString@5139
          ctx.addString(_a);
          // addInt@5121
          ctx.addInt(_from);
          // addInt@5121
          ctx.addInt(_to);
          // addInt@5121
          ctx.addInt(_level);
        case 2:
          _k = v.0;
          // addByte@5118
          ctx.addByte(3);
          // addString@5139
          ctx.addString(_k);
        case 3:
          _k = v.0;
          var _success = v.1;
          // addByte@5118
          ctx.addByte(4);
          // addString@5139
          ctx.addString(_k);
          // addBool@5126
          ctx.addBool(_success);
        case 4:
          var _p = v.0;
          // addByte@5118
          ctx.addByte(5);
          // addString@5139
          ctx.addString(_p);
        case 5:
          _k = v.0;
          // addByte@5118
          ctx.addByte(6);
          // addString@5139
          ctx.addString(_k);
        case 6:
          var _s = v.0;
          // addByte@5118
          ctx.addByte(7);
          if (_s == null) {
          } else {
            if (_s. == null) {
              _s. = _s;
            }
          }
          ctx.input(_s);
        case 7:
          _s = v.0;
          // addByte@5118
          ctx.addByte(8);
          if (_s == null) {
          } else {
            if (_s. == null) {
              _s. = _s;
            }
          }
          ctx.input(_s);
        case 8:
          var _amount = v.0;
          // addByte@5118
          ctx.addByte(9);
          // addFloat@5124
          ctx.addFloat(_amount);
        case 9:
          var _kind = v.0;
          // addByte@5118
          ctx.addByte(10);
          // addString@5139
          ctx.addString(_kind);
        case 10:
          _kind = v.0;
          // addByte@5118
          ctx.addByte(11);
          // addString@5139
          ctx.addString(_kind);
        case 11:
          _kind = v.0;
          // addByte@5118
          ctx.addByte(12);
          // addString@5139
          ctx.addString(_kind);
        case 12:
          _kind = v.0;
          // addByte@5118
          ctx.addByte(13);
          // addString@5139
          ctx.addString(_kind);
        case 13:
          _kind = v.0;
          var _enrichmentIdx = v.1;
          // addByte@5118
          ctx.addByte(14);
          // addString@5139
          ctx.addString(_kind);
          // addInt@5121
          ctx.addInt(_enrichmentIdx);
        case 14:
          _kind = v.0;
          var _id = v.1;
          // addByte@5118
          ctx.addByte(15);
          // addString@5139
          ctx.addString(_kind);
          // addString@5139
          ctx.addString(_id);
      }
    }
  }

  static function getSchema(): hxbit.Schema {
    var s = new hxbit.Schema@825();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: null};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = {name: "a", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 4)[1] = {name: "from", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 4)[2] = {name: "to", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 4)[3] = {name: "level", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: null};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "k", opt: false, type: null};
    alloc_array([missing expr], 2)[1] = {name: "success", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "p", opt: false, type: null};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "s", opt: false, type: PSerializable("ent.SpaceObject")};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "s", opt: false, type: PSerializable("st.Sector")};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "amount", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "kind", opt: false, type: null};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "kind", opt: false, type: null};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "kind", opt: false, type: null};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "kind", opt: false, type: null};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "kind", opt: false, type: null};
    alloc_array([missing expr], 2)[1] = {name: "enrichmentIdx", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "kind", opt: false, type: null};
    alloc_array([missing expr], 2)[1] = {name: "id", opt: false, type: [unknown enum variant]};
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
        var k = __value.0;
        var __changed = false;
        if (__changed) {
          return NewItem(k);
        }
        return __value;
        var a = __value.0;
        var from = __value.1;
        var to = __value.2;
        var level = __value.3;
        __changed = false;
        if (__changed) {
          return XpGain(a, from, to, level);
        }
        return __value;
        k = __value.0;
        __changed = false;
        if (__changed) {
          return StartMission(k);
        }
        return __value;
        k = __value.0;
        var success = __value.1;
        __changed = false;
        if (__changed) {
          return EndMission(k, success);
        }
        return __value;
        var p = __value.0;
        __changed = false;
        if (__changed) {
          return PermitUnlock(p);
        }
        return __value;
        k = __value.0;
        __changed = false;
        if (__changed) {
          return NewResource(k);
        }
        return __value;
        var s = __value.0;
        __changed = false;
        if (s != null) {
          if (s.__mark && -2147483648 != 0) {
            s = null;
            __changed = true;
          } else {
            s.__bits2(mark);
          }
        }
        if (__changed) {
          return Discover(s);
        }
        return __value;
        s = __value.0;
        __changed = false;
        if (s != null) {
          if (s.__mark && -2147483648 != 0) {
            s = null;
            __changed = true;
          } else {
            // clearReferences@11654
            s.clearReferences(mark);
          }
        }
        if (__changed) {
          return DiscoverSector(s);
        }
        return __value;
        var amount = __value.0;
        __changed = false;
        if (__changed) {
          return Money(amount);
        }
        return __value;
        var kind = __value.0;
        __changed = false;
        if (__changed) {
          return ContractCompleted(kind);
        }
        return __value;
        kind = __value.0;
        __changed = false;
        if (__changed) {
          return CustoUnlock(kind);
        }
        return __value;
        kind = __value.0;
        __changed = false;
        if (__changed) {
          return NewKnowledge(kind);
        }
        return __value;
        kind = __value.0;
        __changed = false;
        if (__changed) {
          return StudyReady(kind);
        }
        return __value;
        kind = __value.0;
        var enrichmentIdx = __value.1;
        __changed = false;
        if (__changed) {
          return NewPlantEnrichment(kind, enrichmentIdx);
        }
        return __value;
        kind = __value.0;
        var id = __value.1;
        __changed = false;
        if (__changed) {
          return PlayMissionIntercom(kind, id);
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
    var conv = ctx.typeConvert.get("st.ProgressNotify");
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
        // getString@5142
        var v0 = ctx.getString();
        return NewItem(v0);
        // getString@5142
        v0 = ctx.getString();
        // getInt@5133
        var _from = ctx.getInt();
        // getInt@5133
        var _to = ctx.getInt();
        // getInt@5133
        var _level = ctx.getInt();
        return XpGain(v0, _from, _to, _level);
        // getString@5142
        v0 = ctx.getString();
        return StartMission(v0);
        // getString@5142
        v0 = ctx.getString();
        reg4++;
        ctx.inPos = reg4;
        // get@351
        var _success = if (ctx.input.get(ctx.inPos) != 0) {
          true;
        } else {
          false;
        };
        return EndMission(v0, _success);
        // getString@5142
        v0 = ctx.getString();
        return PermitUnlock(v0);
        // getString@5142
        v0 = ctx.getString();
        return NewResource(v0);
        var _s = ctx.usedStructs(ent.$SpaceObject, ent.$SpaceObject.__clid);
        return Discover(_s);
        _s = ctx.usedStructs(st.$Sector, st.$Sector.__clid);
        return DiscoverSector(_s);
        // getFloat@358
        var _amount = ctx.input.getFloat(ctx.inPos);
        ctx.inPos = ctx.inPos + 4;
        return Money(_amount);
        // getString@5142
        v0 = ctx.getString();
        return ContractCompleted(v0);
        // getString@5142
        v0 = ctx.getString();
        return CustoUnlock(v0);
        // getString@5142
        v0 = ctx.getString();
        return NewKnowledge(v0);
        // getString@5142
        v0 = ctx.getString();
        return StudyReady(v0);
        // getString@5142
        v0 = ctx.getString();
        // getInt@5133
        var _enrichmentIdx = ctx.getInt();
        return NewPlantEnrichment(v0, _enrichmentIdx);
        // getString@5142
        v0 = ctx.getString();
        var _kind = v0;
        // getString@5142
        v0 = ctx.getString();
        var _id = v0;
        return PlayMissionIntercom(_kind, _id);
    }
  }
}

