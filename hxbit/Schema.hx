// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.Schema {
  var isFinal: Bool;
  var fieldsNames: hl.types.ArrayObj;
  var fieldsTypes: hl.types.ArrayObj;
  var __uid: other;
  var __mark: Int;
  var : other;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: hxbit.Schema) {
    reg5++;
    __ctx.inPos = reg5;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    __this.isFinal = false;
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg12++;
        // getString@5142
        var e0 = __ctx.getString();
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    __this.fieldsNames = <none>(alloc_array([missing expr], 0));
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg12++;
        // doUnserialize@36140
        e0 = doUnserialize(__ctx);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    __this.fieldsTypes = <none>(alloc_array([missing expr], 0));
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: hxbit.Schema) {
    // addBool@5126
    __ctx.addBool(__this.isFinal);
    if (__this.fieldsNames == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.fieldsNames.length + 1);
      while (__this.fieldsNames.length > 0) {
        if (__this.fieldsNames.length <= 0) {
        }
        0++;
        // addString@5139
        __ctx.addString(__this.fieldsNames.array[0]);
      }
    }
    if (__this.fieldsTypes == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.fieldsTypes.length + 1);
      while (__this.fieldsTypes.length > 0) {
        if (__this.fieldsTypes.length <= 0) {
        }
        0++;
        // set@533
        __ctx.usedEnums.set("hxbit.PropTypeDesc", true);
        // doSerialize@36139
        doSerialize(__ctx, __this.fieldsTypes.array[0]);
      }
    }
  }

  static function __constructor__(_: hxbit.Schema) {
    // get_value@15807
    // set_value@14402
    // get_value@15807
    // get_value@15807
    this.__uid = get_value(hxbit.$Serializer.__SEQ) << 52 || get_value(hxbit.$Serializer.__UID);
    // alloc_array@333
    // <none>@334
    this.fieldsNames = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.fieldsTypes = <none>(alloc_array([missing expr], 0));
  }

  function get_checkSum(): Int {
    var s = new hxbit.Serializer@813();
    // begin@5112
    s.begin();
    var old = this.__uid;
    this.__uid = 0;
    if (this. == null) {
      this. = this;
    }
    s.input(this);
    this.__uid = old;
    // end@5113
    var bytes = s.end();
    // make@17625
    return make(bytes);
  }

  function getCLID(): Int {
    return hxbit.$Schema.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // doSerialize@5211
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
    // isClassFinal@5224
    schema.isFinal = isClassFinal(hxbit.$Schema.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    this.__mark = this.__mark && mark >> 16 || mark && 65535;
    if (this.fieldsTypes != null) {
      while (this.fieldsTypes.length > 0) {
        if (this.fieldsTypes.length <= 0) {
          var __val = null;
        }
        __val = this.fieldsTypes.array[0];
        0++;
        if (__val != null) {
          // doMarkReferences@36141
          doMarkReferences(__val, mark, from);
        }
      }
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    this.__mark = this.__mark && mark >> 16 || mark && 65535;
    var __arr = this.fieldsTypes;
    if (__arr != null) {
      while (__arr.length > 0) {
        if (__arr.length <= 0) {
          var __val = null;
        }
        __val = __arr.array[0];
        var i = 0;
        i++;
        // doClearReferences@36142
        var _e = doClearReferences(__val, mark);
        if (_e != __val) {
          if (reg8.length <= i) {
            // __expand@84
            reg8.__expand(i);
          }
          reg8.array[i] = _e;
        }
      }
    }
  }

  function unserializeInit() {}

  function unserialize(_: hxbit.Serializer) {
    // doUnserialize@5212
    doUnserialize(__ctx, this);
  }
}

class hxbit.$Schema extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: hxbit.Schema) {
    reg5++;
    __ctx.inPos = reg5;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    __this.isFinal = false;
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg12++;
        // getString@5142
        var e0 = __ctx.getString();
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    __this.fieldsNames = <none>(alloc_array([missing expr], 0));
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg12++;
        // doUnserialize@36140
        e0 = doUnserialize(__ctx);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    __this.fieldsTypes = <none>(alloc_array([missing expr], 0));
  }

  dynamic function doSerialize(__this: hxbit.Schema) {
    // addBool@5126
    __ctx.addBool(__this.isFinal);
    if (__this.fieldsNames == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.fieldsNames.length + 1);
      while (__this.fieldsNames.length > 0) {
        if (__this.fieldsNames.length <= 0) {
        }
        0++;
        // addString@5139
        __ctx.addString(__this.fieldsNames.array[0]);
      }
    }
    if (__this.fieldsTypes == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.fieldsTypes.length + 1);
      while (__this.fieldsTypes.length > 0) {
        if (__this.fieldsTypes.length <= 0) {
        }
        0++;
        // set@533
        __ctx.usedEnums.set("hxbit.PropTypeDesc", true);
        // doSerialize@36139
        doSerialize(__ctx, __this.fieldsTypes.array[0]);
      }
    }
  }

  dynamic function __constructor__() {
    // get_value@15807
    // set_value@14402
    // get_value@15807
    // get_value@15807
    this.__uid = get_value(hxbit.$Serializer.__SEQ) << 52 || get_value(hxbit.$Serializer.__UID);
    // alloc_array@333
    // <none>@334
    this.fieldsNames = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.fieldsTypes = <none>(alloc_array([missing expr], 0));
  }
}

