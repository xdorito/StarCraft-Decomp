// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.enumSer.Hxbit_PropTypeDesc {

  static function doMarkReferences(value: other, mark: Int, from: other) {
    if (value != null) {
      switch (value.constructorIndex) {
        case 5:
          var name = value.0;
        case 6:
          name = value.0;
        case 7:
          var k = value.0;
          var v = value.1;
          if (k != null) {
            // doMarkReferences@36141
            doMarkReferences(k, mark, from);
          }
          if (v != null) {
            // doMarkReferences@36141
            doMarkReferences(v, mark, from);
          }
        case 8:
          k = value.0;
          if (k != null) {
            // doMarkReferences@36141
            doMarkReferences(k, mark, from);
          }
        case 9:
          var fields = value.0;
          if (fields != null) {
            while (fields.length > 0) {
              if (fields.length <= 0) {
                var __val = null;
              }
              __val = fields.array[0];
              0++;
              if (__val != null) {
                if (__val.type != null) {
                  // doMarkReferences@36141
                  doMarkReferences(__val.type, mark, from);
                }
              }
            }
          }
        case 10:
          k = value.0;
          if (k != null) {
            // doMarkReferences@36141
            doMarkReferences(k, mark, from);
          }
        case 11:
          k = value.0;
          if (k != null) {
            // doMarkReferences@36141
            doMarkReferences(k, mark, from);
          }
        case 12:
          var t = value.0;
          if (t != null) {
            // doMarkReferences@36141
            doMarkReferences(t, mark, from);
          }
        case 16:
          t = value.0;
          if (t != null) {
            // doMarkReferences@36141
            doMarkReferences(t, mark, from);
          }
        case 18:
          name = value.0;
        case 19:
          name = value.0;
          fields = value.1;
          if (fields != null) {
            while (fields.length > 0) {
              if (fields.length <= 0) {
                __val = null;
              }
              __val = fields.array[0];
              0++;
              if (__val != null) {
                if (__val.type != null) {
                  // doMarkReferences@36141
                  doMarkReferences(__val.type, mark, from);
                }
              }
            }
          }
        case 20:
          k = value.0;
          if (k != null) {
            // doMarkReferences@36141
            doMarkReferences(k, mark, from);
          }
        case 21:
          k = value.0;
          if (k != null) {
            // doMarkReferences@36141
            doMarkReferences(k, mark, from);
          }
        case 22:
          name = value.0;
        case 24:
          var mode = value.0;
          var args = value.1;
          var ret = value.2;
          if (mode != null) {
            // doMarkReferences@36180
            doMarkReferences(mode, mark, from);
          }
          if (args != null) {
            while (args.length > 0) {
              if (args.length <= 0) {
                __val = null;
              }
              __val = args.array[0];
              0++;
              if (__val != null) {
                // doMarkReferences@36141
                doMarkReferences(__val, mark, from);
              }
            }
          }
          if (ret != null) {
            // doMarkReferences@36141
            doMarkReferences(ret, mark, from);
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
    var conv = ctx.typeConvert.get("hxbit.PropTypeDesc");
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
        // getString@5142
        var _name = ctx.getString();
        return PSerializable(_name);
        // getString@5142
        _name = ctx.getString();
        return PEnum(_name);
        // doUnserialize@36140
        var __e = doUnserialize(ctx);
        var _k = __e;
        // doUnserialize@36140
        __e = doUnserialize(ctx);
        var _v = __e;
        return PMap(_k, _v);
        // doUnserialize@36140
        __e = doUnserialize(ctx);
        return PArray(__e);
        // getInt@5133
        if (ctx.getInt() == 0) {
          var _fields = null;
        } else {
          ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          _fields = <none>(alloc_array([missing expr], 0));
          while (ctx.getInt() > 0) {
            reg24++;
            // getInt@5133
            if (ctx.getInt() == 0) {
              var e0 = null;
            }
            ctx.getInt()--;
            if (ctx.getInt() && 1 != 0) {
              // getString@5142
            }
            reg27++;
            ctx.inPos = reg27;
            // get@351
            if (ctx.input.get(ctx.inPos) != 0) {
            }
            if (ctx.getInt() && 2 != 0) {
              // doUnserialize@36140
            }
            e0 = {name: ctx.getString(), opt: false, type: doUnserialize(ctx)};
            if (_fields.length <= 0) {
              // __expand@84
              _fields.__expand(0);
            }
            _fields.array[0] = e0;
          }
        }
        return PObj(_fields);
        // doUnserialize@36140
        __e = doUnserialize(ctx);
        return PAlias(__e);
        // doUnserialize@36140
        __e = doUnserialize(ctx);
        return PVector(__e);
        // doUnserialize@36140
        __e = doUnserialize(ctx);
        return PNull(__e);
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        // doUnserialize@36140
        __e = doUnserialize(ctx);
        return PFlags(__e);
        return [unknown enum variant];
        // getString@5142
        _name = ctx.getString();
        return PSerInterface(_name);
        // getString@5142
        _name = ctx.getString();
        // getInt@5133
        if (ctx.getInt() == 0) {
          _fields = null;
        } else {
          ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          _fields = <none>(alloc_array([missing expr], 0));
          while (ctx.getInt() > 0) {
            reg24++;
            // getInt@5133
            if (ctx.getInt() == 0) {
              e0 = null;
            }
            ctx.getInt()--;
            if (ctx.getInt() && 1 != 0) {
              // getString@5142
            }
            if (ctx.getInt() && 2 != 0) {
              // doUnserialize@36140
            }
            e0 = {name: ctx.getString(), type: doUnserialize(ctx)};
            if (_fields.length <= 0) {
              // __expand@84
              _fields.__expand(0);
            }
            _fields.array[0] = e0;
          }
        }
        return POldStruct(_name, _fields);
        // doUnserialize@36140
        __e = doUnserialize(ctx);
        return PAliasCDB(__e);
        // doUnserialize@36140
        __e = doUnserialize(ctx);
        return PNoSave(__e);
        // getString@5142
        _name = ctx.getString();
        return PStruct(_name);
        return [unknown enum variant];
        // doUnserialize@36178
        __e = doUnserialize(ctx);
        var _mode = __e;
        // getInt@5133
        if (ctx.getInt() == 0) {
          var _args = null;
        } else {
          ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          _args = <none>(alloc_array([missing expr], 0));
          while (ctx.getInt() > 0) {
            reg24++;
            // doUnserialize@36140
            e0 = doUnserialize(ctx);
            if (_args.length <= 0) {
              // __expand@84
              _args.__expand(0);
            }
            _args.array[0] = e0;
          }
        }
        // doUnserialize@36140
        __e = doUnserialize(ctx);
        return PRPC(_mode, _args, __e);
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
          var _name = v.0;
          // addByte@5118
          ctx.addByte(6);
          // addString@5139
          ctx.addString(_name);
        case 6:
          _name = v.0;
          // addByte@5118
          ctx.addByte(7);
          // addString@5139
          ctx.addString(_name);
        case 7:
          var _k = v.0;
          var _v = v.1;
          // addByte@5118
          ctx.addByte(8);
          // set@533
          ctx.usedEnums.set("hxbit.PropTypeDesc", true);
          // doSerialize@36139
          doSerialize(ctx, _k);
          // set@533
          ctx.usedEnums.set("hxbit.PropTypeDesc", true);
          // doSerialize@36139
          doSerialize(ctx, _v);
        case 8:
          _k = v.0;
          // addByte@5118
          ctx.addByte(9);
          // set@533
          ctx.usedEnums.set("hxbit.PropTypeDesc", true);
          // doSerialize@36139
          doSerialize(ctx, _k);
        case 9:
          var _fields = v.0;
          // addByte@5118
          ctx.addByte(10);
          if (_fields == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            // addInt@5121
            ctx.addInt(_fields.length + 1);
            while (_fields.length > 0) {
              if (_fields.length <= 0) {
              }
              0++;
              if (_fields.array[0] == null) {
                // addByte@5118
                ctx.addByte(0);
              }
              if (_fields.array[0].name != null) {
              }
              if (_fields.array[0].type != null) {
              }
              // addInt@5121
              ctx.addInt(0 || 1 || 2 + 1);
              if (0 || 1 || 2 && 1 != 0) {
                // addString@5139
                ctx.addString(_fields.array[0].name);
              }
              // addBool@5126
              ctx.addBool(_fields.array[0].opt);
              if (0 || 1 || 2 && 2 != 0) {
                // set@533
                ctx.usedEnums.set("hxbit.PropTypeDesc", true);
                // doSerialize@36139
                doSerialize(ctx, _fields.array[0].type);
              }
            }
          }
        case 10:
          _k = v.0;
          // addByte@5118
          ctx.addByte(11);
          // set@533
          ctx.usedEnums.set("hxbit.PropTypeDesc", true);
          // doSerialize@36139
          doSerialize(ctx, _k);
        case 11:
          _k = v.0;
          // addByte@5118
          ctx.addByte(12);
          // set@533
          ctx.usedEnums.set("hxbit.PropTypeDesc", true);
          // doSerialize@36139
          doSerialize(ctx, _k);
        case 12:
          var _t = v.0;
          // addByte@5118
          ctx.addByte(13);
          // set@533
          ctx.usedEnums.set("hxbit.PropTypeDesc", true);
          // doSerialize@36139
          doSerialize(ctx, _t);
        case 13:
          // addByte@5118
          ctx.addByte(14);
        case 14:
          // addByte@5118
          ctx.addByte(15);
        case 15:
          // addByte@5118
          ctx.addByte(16);
        case 16:
          _t = v.0;
          // addByte@5118
          ctx.addByte(17);
          // set@533
          ctx.usedEnums.set("hxbit.PropTypeDesc", true);
          // doSerialize@36139
          doSerialize(ctx, _t);
        case 17:
          // addByte@5118
          ctx.addByte(18);
        case 18:
          _name = v.0;
          // addByte@5118
          ctx.addByte(19);
          // addString@5139
          ctx.addString(_name);
        case 19:
          _name = v.0;
          _fields = v.1;
          // addByte@5118
          ctx.addByte(20);
          // addString@5139
          ctx.addString(_name);
          if (_fields == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            // addInt@5121
            ctx.addInt(_fields.length + 1);
            while (_fields.length > 0) {
              if (_fields.length <= 0) {
              }
              0++;
              if (_fields.array[0] == null) {
                // addByte@5118
                ctx.addByte(0);
              }
              if (_fields.array[0].name != null) {
              }
              if (_fields.array[0].type != null) {
              }
              // addInt@5121
              ctx.addInt(0 || 1 || 2 + 1);
              if (0 || 1 || 2 && 1 != 0) {
                // addString@5139
                ctx.addString(_fields.array[0].name);
              }
              if (0 || 1 || 2 && 2 != 0) {
                // set@533
                ctx.usedEnums.set("hxbit.PropTypeDesc", true);
                // doSerialize@36139
                doSerialize(ctx, _fields.array[0].type);
              }
            }
          }
        case 20:
          _k = v.0;
          // addByte@5118
          ctx.addByte(21);
          // set@533
          ctx.usedEnums.set("hxbit.PropTypeDesc", true);
          // doSerialize@36139
          doSerialize(ctx, _k);
        case 21:
          _k = v.0;
          // addByte@5118
          ctx.addByte(22);
          // set@533
          ctx.usedEnums.set("hxbit.PropTypeDesc", true);
          // doSerialize@36139
          doSerialize(ctx, _k);
        case 22:
          _name = v.0;
          // addByte@5118
          ctx.addByte(23);
          // addString@5139
          ctx.addString(_name);
        case 23:
          // addByte@5118
          ctx.addByte(24);
        case 24:
          var _mode = v.0;
          var _args = v.1;
          var _ret = v.2;
          // addByte@5118
          ctx.addByte(25);
          // set@533
          ctx.usedEnums.set("hxbit.RpcMode", true);
          // doSerialize@36177
          doSerialize(ctx, _mode);
          if (_args == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            // addInt@5121
            ctx.addInt(_args.length + 1);
            while (_args.length > 0) {
              if (_args.length <= 0) {
              }
              0++;
              // set@533
              ctx.usedEnums.set("hxbit.PropTypeDesc", true);
              // doSerialize@36139
              doSerialize(ctx, _args.array[0]);
            }
          }
          // set@533
          ctx.usedEnums.set("hxbit.PropTypeDesc", true);
          // doSerialize@36139
          doSerialize(ctx, _ret);
      }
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
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "name", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "name", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "k", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    alloc_array([missing expr], 2)[1] = {name: "v", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "name", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "opt", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "type", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    // <none>@334
    alloc_array([missing expr], 1)[0] = {name: "fields", opt: false, type: PArray(PObj(<none>(alloc_array([missing expr], 3))))};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "t", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "t", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "name", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "name", opt: false, type: [unknown enum variant]};
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "name", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "type", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    // <none>@334
    alloc_array([missing expr], 2)[1] = {name: "fields", opt: false, type: PArray(PObj(<none>(alloc_array([missing expr], 2))))};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "k", opt: false, type: PEnum("hxbit.PropTypeDesc")};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "name", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "mode", opt: false, type: PEnum("hxbit.RpcMode")};
    alloc_array([missing expr], 3)[1] = {name: "args", opt: false, type: PArray(PEnum("hxbit.PropTypeDesc"))};
    alloc_array([missing expr], 3)[2] = {name: "ret", opt: false, type: PEnum("hxbit.PropTypeDesc")};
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
      default:
        return __value;
        var name = __value.0;
        var __changed = false;
        if (__changed) {
          return PSerializable(name);
        }
        return __value;
        name = __value.0;
        __changed = false;
        if (__changed) {
          return PEnum(name);
        }
        return __value;
        var k = __value.0;
        var v = __value.1;
        __changed = false;
        // doClearReferences@36142
        var _e = doClearReferences(k, mark);
        if (_e != k) {
          k = _e;
          __changed = true;
        }
        // doClearReferences@36142
        _e = doClearReferences(v, mark);
        if (_e != v) {
          v = _e;
          __changed = true;
        }
        if (__changed) {
          return PMap(k, v);
        }
        return __value;
        k = __value.0;
        __changed = false;
        // doClearReferences@36142
        _e = doClearReferences(k, mark);
        if (_e != k) {
          k = _e;
          __changed = true;
        }
        if (__changed) {
          return PArray(k);
        }
        return __value;
        var fields = __value.0;
        __changed = false;
        if (fields != null) {
          while (fields.length > 0) {
            if (fields.length <= 0) {
              var __val = null;
            }
            __val = fields.array[0];
            var i = 0;
            i++;
            if (__val != null) {
              // doClearReferences@36142
              _e = doClearReferences(__val.type, mark);
              if (_e != __val.type) {
                __val.type = _e;
              }
            }
          }
        }
        if (__changed) {
          return PObj(reg14);
        }
        return __value;
        k = __value.0;
        __changed = false;
        // doClearReferences@36142
        _e = doClearReferences(k, mark);
        if (_e != k) {
          k = _e;
          __changed = true;
        }
        if (__changed) {
          return PAlias(k);
        }
        return __value;
        k = __value.0;
        __changed = false;
        // doClearReferences@36142
        _e = doClearReferences(k, mark);
        if (_e != k) {
          k = _e;
          __changed = true;
        }
        if (__changed) {
          return PVector(k);
        }
        return __value;
        var t = __value.0;
        __changed = false;
        // doClearReferences@36142
        _e = doClearReferences(t, mark);
        if (_e != t) {
          t = _e;
          __changed = true;
        }
        if (__changed) {
          return PNull(t);
        }
        return __value;
        t = __value.0;
        __changed = false;
        // doClearReferences@36142
        _e = doClearReferences(t, mark);
        if (_e != t) {
          t = _e;
          __changed = true;
        }
        if (__changed) {
          return PFlags(t);
        }
        return __value;
        name = __value.0;
        __changed = false;
        if (__changed) {
          return PSerInterface(name);
        }
        return __value;
        name = __value.0;
        fields = __value.1;
        __changed = false;
        if (fields != null) {
          while (fields.length > 0) {
            if (fields.length <= 0) {
              __val = null;
            }
            __val = fields.array[0];
            i = 0;
            i++;
            if (__val != null) {
              // doClearReferences@36142
              _e = doClearReferences(__val.type, mark);
              if (_e != __val.type) {
                __val.type = _e;
              }
            }
          }
        }
        if (__changed) {
          return POldStruct(name, reg14);
        }
        return __value;
        k = __value.0;
        __changed = false;
        // doClearReferences@36142
        _e = doClearReferences(k, mark);
        if (_e != k) {
          k = _e;
          __changed = true;
        }
        if (__changed) {
          return PAliasCDB(k);
        }
        return __value;
        k = __value.0;
        __changed = false;
        // doClearReferences@36142
        _e = doClearReferences(k, mark);
        if (_e != k) {
          k = _e;
          __changed = true;
        }
        if (__changed) {
          return PNoSave(k);
        }
        return __value;
        name = __value.0;
        __changed = false;
        if (__changed) {
          return PStruct(name);
        }
        return __value;
        var mode = __value.0;
        var args = __value.1;
        var ret = __value.2;
        __changed = false;
        // doClearReferences@36181
        _e = doClearReferences(mode, mark);
        if (_e != mode) {
          mode = _e;
          __changed = true;
        }
        var __arr = args;
        if (__arr != null) {
          while (__arr.length > 0) {
            if (__arr.length <= 0) {
              __val = null;
            }
            __val = __arr.array[0];
            i = 0;
            i++;
            // doClearReferences@36142
            _e = doClearReferences(__val, mark);
            if (_e != __val) {
              if (__arr.length <= i) {
                // __expand@84
                __arr.__expand(i);
              }
              __arr.array[i] = _e;
            }
          }
        }
        // doClearReferences@36142
        _e = doClearReferences(ret, mark);
        if (_e != ret) {
          ret = _e;
          __changed = true;
        }
        if (__changed) {
          return PRPC(mode, reg14, ret);
        }
        return __value;
    }
  }
}

