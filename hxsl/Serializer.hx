// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl.$Serializer extends hl.Class {
  var TVECS: haxe.ds.IntMap;
  var TDIMS: hl.types.ArrayObj;
  var BOPS: hl.types.ArrayObj;
  var UNOPS: hl.types.ArrayObj;
  var TGLOBALS: hl.types.ArrayObj;
  var TSWIZ: haxe.ds.IntMap;
  var REGS: hl.types.ArrayObj;
  var VKINDS: hl.types.ArrayObj;
  var PRECS: hl.types.ArrayObj;
  var FKIND: hl.types.ArrayObj;
  var SIGN: Int;

  dynamic function __constructor__() {
    this.tid = 1;
    this.uid = 1;
  }

  dynamic function run(): <none> {
    // serialize@29152
    return new hxsl.Serializer@21849().serialize(s);
  }
}

class hxsl.Serializer {
  var out: haxe.io.BytesBuffer;
  var input: haxe.io.BytesInput;
  var varMap: haxe.ds.IntMap;
  var idMap: haxe.ds.IntMap;
  var typeIdMap: haxe.ds.EnumValueMap;
  var types: hl.types.ArrayObj;
  var uid: Int;
  var tid: Int;
  var version: Int;
  static var TVECS: haxe.ds.IntMap;
  static var TDIMS: hl.types.ArrayObj;
  static var BOPS: hl.types.ArrayObj;
  static var UNOPS: hl.types.ArrayObj;
  static var TGLOBALS: hl.types.ArrayObj;
  static var TSWIZ: haxe.ds.IntMap;
  static var REGS: hl.types.ArrayObj;
  static var VKINDS: hl.types.ArrayObj;
  static var PRECS: hl.types.ArrayObj;
  static var FKIND: hl.types.ArrayObj;
  static var SIGN: Int;

  static function __constructor__(_: hxsl.Serializer) {
    this.tid = 1;
    this.uid = 1;
  }

  static function run(s: other): <none> {
    // serialize@29152
    return new hxsl.Serializer@21849().serialize(s);
  }

  function writeArr(f: hl.types.ArrayDyn, _: Function) {
    // get_length@552
    // writeVarInt@29135
    this.writeVarInt(arr.get_length());
    while (arr.get_length() > 0) {
      // get_length@552
      var v = arr.array(0);
      0++;
      f(v);
    }
  }

  function readArr(_: Function): hl.types.ArrayDyn {
    // alloc_array@333
    // <none>@334
    // alloc@626
    var i = 0;
    // readVarInt@29134
    while (this.readVarInt() > i) {
      i++;
      // push@559
    }
    return alloc(<none>(alloc_array([missing expr], 0)), true);
  }

  function readVarInt(): Int {
    // readByte@16665
    var b = this.input.readByte();
    if (128 > b) {
      return b;
    }
    if (b == 255) {
      // readInt32@14348
      return this.input.readInt32();
    }
    // readByte@16665
    return b && 127 << 8 || this.input.readByte();
  }

  function writeVarInt(_: Int) {
    if (128 > id) {
      if (this.out.pos == this.out.size) {
        // __expand@5199
        this.out.__expand(0);
      }
      reg4++;
      this.out.pos = reg4;
    } else {
      var n = id >> 8;
      if (127 <= n) {
        if (this.out.pos == this.out.size) {
          // __expand@5199
          this.out.__expand(0);
        }
        reg7++;
        this.out.pos = reg7;
        if (this.out.pos + 4 > this.out.size) {
          // __expand@5199
          this.out.__expand(0);
        }
        this.out.b[this.out.pos] = n;
        this.out.pos = this.out.pos + 4;
      } else {
        if (this.out.pos == this.out.size) {
          // __expand@5199
          this.out.__expand(0);
        }
        reg8++;
        this.out.pos = reg8;
        if (this.out.pos == this.out.size) {
          // __expand@5199
          this.out.__expand(0);
        }
        reg8++;
        this.out.pos = reg8;
      }
    }
  }

  function writeID(_: Int) {
    // get@2580
    var id2 = this.idMap.get(id);
    if (id2 == null) {
      reg8++;
      this.uid = reg8;
      id2 = this.uid;
      // set@2579
      this.idMap.set(id, id2);
    }
    // writeVarInt@29135
    this.writeVarInt(id2);
  }

  function readID(): Int {
    // readVarInt@29134
    return this.readVarInt();
  }

  function writeTID(_: other): Bool {
    // get@13570
    var tid = this.typeIdMap.get(t);
    if (tid != null) {
      // writeVarInt@29135
      this.writeVarInt(tid);
      return false;
    }
    reg9++;
    this.tid = reg9;
    tid = this.tid;
    // set@13569
    this.typeIdMap.set(t, tid);
    // writeVarInt@29135
    this.writeVarInt(tid);
    return true;
  }

  function writeType(_: other) {
    if (this.out.pos == this.out.size) {
      // __expand@5199
      this.out.__expand(0);
    }
    reg7++;
    this.out.pos = reg7;
    switch (t.constructorIndex) {
      case 5:
        var size = t.0;
        t = t.1;
        if (this.out.pos == this.out.size) {
          // __expand@5199
          this.out.__expand(0);
        }
        reg9++;
        this.out.pos = reg9;
      case 9:
        size = t.0;
        if (this.out.pos + 4 > this.out.size) {
          // __expand@5199
          this.out.__expand(0);
        }
        this.out.b[this.out.pos] = size;
        this.out.pos = this.out.pos + 4;
      case 10:
        var dim = t.0;
        var arr = t.1;
        if (arr) {
        }
        if (this.out.pos == this.out.size) {
          // __expand@5199
          this.out.__expand(0);
        }
        reg7++;
        this.out.pos = reg7;
      case 11:
        dim = t.0;
        arr = t.1;
        var chans = t.2;
        if (arr) {
        }
        if (this.out.pos == this.out.size) {
          // __expand@5199
          this.out.__expand(0);
        }
        reg9++;
        this.out.pos = reg9;
      case 13:
        var vl = t.0;
        // writeTID@29138
        if (this.writeTID(t)) {
          // closure : writeVar@29143
          // writeVarInt@29135
          this.writeVarInt(vl.length);
          while (vl.length > 0) {
            if (vl.length <= 0) {
            }
            0++;
            this.writeVar(vl.array[0]);
          }
        }
      case 14:
        var variants = t.0;
      case 15:
        t = t.0;
        size = t.1;
        // writeType@29139
        this.writeType(t);
        switch (size.constructorIndex) {
          case 0:
            var v = size.0;
            if (this.out.pos == this.out.size) {
              // __expand@5199
              this.out.__expand(0);
            }
            reg7++;
            this.out.pos = reg7;
            // writeVarInt@29135
            this.writeVarInt(v);
          case 1:
            v = size.0;
            // writeVar@29143
            this.writeVar(v);
        }
      case 16:
        t = t.0;
        size = t.1;
        var kind = t.2;
        if (kind.constructorIndex == 0) {
          // writeType@29139
          this.writeType(t);
          switch (size.constructorIndex) {
            case 0:
              v = size.0;
              if (this.out.pos == this.out.size) {
                // __expand@5199
                this.out.__expand(0);
              }
              reg7++;
              this.out.pos = reg7;
              // writeVarInt@29135
              this.writeVarInt(v);
            case 1:
              v = size.0;
              // writeVar@29143
              this.writeVar(v);
          }
        } else {
          if (this.out.pos == this.out.size) {
            // __expand@5199
            this.out.__expand(0);
          }
          reg7++;
          this.out.pos = reg7;
          // writeType@29139
          this.writeType(t);
          switch (size.constructorIndex) {
            case 0:
              v = size.0;
              if (this.out.pos == this.out.size) {
                // __expand@5199
                this.out.__expand(0);
              }
              reg7++;
              this.out.pos = reg7;
              // writeVarInt@29135
              this.writeVarInt(v);
            case 1:
              v = size.0;
              // writeVar@29143
              this.writeVar(v);
          }
        }
      case 17:
        size = t.0;
        if (this.out.pos == this.out.size) {
          // __expand@5199
          this.out.__expand(0);
        }
        reg7++;
        this.out.pos = reg7;
      case 0:
    }
  }

  function readType(): other {
    // readByte@16665
    switch (this.input.readByte()) {
      default:
        // thrown@23
        throw thrown("assert")
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        // readByte@16665
        var bits = this.input.readByte();
        // get@2580
        var v = hxsl.$Serializer.TVECS.get(bits);
        if (v == null) {
          // createEnumIndex@16371
          v = TVec(bits && 7, createEnumIndex(hxsl.$VecType, bits >> 3, null));
          // set@2579
          hxsl.$Serializer.TVECS.set(bits, v);
        }
        return v;
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        // readInt32@14348
        return TBytes(this.input.readInt32());
        if (this.version == 0) {
          return TSampler([unknown enum variant], false);
        }
        // readByte@16665
        var b = this.input.readByte();
        var dim = if (hxsl.$Serializer.TDIMS.length <= b >> 1) {
          null;
        } else {
          hxsl.$Serializer.TDIMS.array[b >> 1];
        };
        if (b && 1 != 0) {
        }
        return TSampler(dim, false);
        if (this.version == 0) {
          return TSampler([unknown enum variant], true);
        }
        // readByte@16665
        b = this.input.readByte();
        dim = if (hxsl.$Serializer.TDIMS.length <= b >> 3) {
          null;
        } else {
          hxsl.$Serializer.TDIMS.array[b >> 3];
        };
        if (b && 1 != 0) {
        }
        return TRWTexture(dim, false, b >> 1 && 3 + 1);
        if (this.version == 0) {
          return TSampler([unknown enum variant], false);
        }
        return [unknown enum variant];
        // readVarInt@29134
        var id = this.readVarInt();
        var t = if (this.types.length <= id) {
          null;
        } else {
          this.types.array[id];
        };
        if (t != null) {
          return t;
        }
        // alloc_array@333
        // <none>@334
        // readVarInt@29134
        while (this.readVarInt() > 0) {
          0++;
          // push@64
        }
        t = TStruct(<none>(alloc_array([missing expr], 0)));
        if (this.types.length <= id) {
          // __expand@84
          this.types.__expand(id);
        }
        this.types.array[id] = t;
        return t;
        return TFun(null);
        // readType@29140
        t = this.readType();
        v = this.readVar();
        if (v == null) {
          // readVarInt@29134
        }
        return TArray(t, SVar(v));
        // readByte@16665
        var tag = this.input.readByte();
        var kind = [unknown enum variant];
        if (tag && 128 == 0) {
          // set_position@16664
        } else {
          // createEnumIndex@16371
          kind = createEnumIndex(hxsl.$BufferKind, tag && 127, null);
        }
        // readType@29140
        t = this.readType();
        v = this.readVar();
        if (v == null) {
          // readVarInt@29134
        }
        return TBuffer(t, SVar(v), kind);
        // readByte@16665
        return TChannel(this.input.readByte());
        if (this.version == 0) {
          return [unknown enum variant];
        }
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }

  function writeString(_: <none>) {
    // ofString@368
    var bytes = ofString(s, null);
    // writeVarInt@29135
    this.writeVarInt(bytes.length);
    // __add@5200
    this.out.__add(bytes.b, 0, bytes.length);
  }

  function readString(): <none> {
    // readVarInt@29134
    var len = this.readVarInt();
    // read@14340
    // getString@364
    var s = this.input.read(len).getString(0, len, null);
    return s;
  }

  function writeVar(_: hxsl.TVar) {
    if (v == null) {
      if (this.out.pos == this.out.size) {
        // __expand@5199
        this.out.__expand(0);
      }
      reg6++;
      this.out.pos = reg6;
      return;
    }
    // writeID@29136
    this.writeID(v.id);
    // exists@2581
    if (this.varMap.exists(v.id)) {
      return;
    }
    // set@2579
    this.varMap.set(v.id, v);
    // writeString@29141
    this.writeString(v.name);
    // writeType@29139
    this.writeType(v.type);
    if (this.out.pos == this.out.size) {
      // __expand@5199
      this.out.__expand(0);
    }
    reg8++;
    this.out.pos = reg8;
    // writeVar@29143
    this.writeVar(v.parent);
    if (v.qualifiers == null) {
      if (this.out.pos == this.out.size) {
        // __expand@5199
        this.out.__expand(0);
      }
      reg6++;
      this.out.pos = reg6;
    } else {
      if (this.out.pos == this.out.size) {
        // __expand@5199
        this.out.__expand(0);
      }
      reg8++;
      this.out.pos = reg8;
      while (v.qualifiers.length > 0) {
        if (v.qualifiers.length <= 0) {
          var q = null;
        }
        q = v.qualifiers.array[0];
        0++;
        if (this.out.pos == this.out.size) {
          // __expand@5199
          this.out.__expand(0);
        }
        reg15++;
        this.out.pos = reg15;
        switch (q.constructorIndex) {
          case 0:
            var max = q.0;
            if (this.out.pos + 4 > this.out.size) {
              // __expand@5199
              this.out.__expand(0);
            }
            if (max == null) {
            }
            this.out.b[this.out.pos] = max;
            this.out.pos = this.out.pos + 4;
          case 4:
            var n = q.0;
            // writeString@29141
            this.writeString(n);
          case 6:
            var p = q.0;
            if (this.out.pos == this.out.size) {
              // __expand@5199
              this.out.__expand(0);
            }
            reg15++;
            this.out.pos = reg15;
          case 7:
            var min = q.0;
            max = q.1;
            if (this.out.pos + 8 > this.out.size) {
              // __expand@5199
              this.out.__expand(0);
            }
            this.out.b[this.out.pos] = min;
            this.out.pos = this.out.pos + 8;
            if (this.out.pos + 8 > this.out.size) {
              // __expand@5199
              this.out.__expand(0);
            }
            this.out.b[this.out.pos] = max;
            this.out.pos = this.out.pos + 8;
          case 9:
            v = q.0;
            if (this.out.pos + 4 > this.out.size) {
              // __expand@5199
              this.out.__expand(0);
            }
            this.out.b[this.out.pos] = v;
            this.out.pos = this.out.pos + 4;
          case 10:
            var s = q.0;
            // writeString@29141
            this.writeString(s);
          case 11:
            s = q.0;
            // writeString@29141
            this.writeString(s);
          case 12:
            s = q.0;
            // writeString@29141
            this.writeString(s);
          case 1:
        }
      }
    }
  }

  function writeFun(_: other) {
    if (this.out.pos == this.out.size) {
      // __expand@5199
      this.out.__expand(0);
    }
    reg7++;
    this.out.pos = reg7;
    // writeVar@29143
    this.writeVar(f.ref);
    // closure : writeVar@29143
    // writeVarInt@29135
    this.writeVarInt(f.args.length);
    while (f.args.length > 0) {
      if (f.args.length <= 0) {
      }
      0++;
      this.writeVar(f.args.array[0]);
    }
    // writeType@29139
    this.writeType(f.ret);
    // writeExpr@29146
    this.writeExpr(f.expr);
  }

  function writeConst(_: other) {
    if (this.out.pos == this.out.size) {
      // __expand@5199
      this.out.__expand(0);
    }
    reg6++;
    this.out.pos = reg6;
    switch (c.constructorIndex) {
      case 0:
      case 1:
        var b = c.0;
        if (b) {
        }
        if (this.out.pos == this.out.size) {
          // __expand@5199
          this.out.__expand(0);
        }
        reg6++;
        this.out.pos = reg6;
      case 2:
        var v = c.0;
        if (this.out.pos + 4 > this.out.size) {
          // __expand@5199
          this.out.__expand(0);
        }
        this.out.b[this.out.pos] = v;
        this.out.pos = this.out.pos + 4;
      case 3:
        v = c.0;
        if (this.out.pos + 8 > this.out.size) {
          // __expand@5199
          this.out.__expand(0);
        }
        this.out.b[this.out.pos] = v;
        this.out.pos = this.out.pos + 8;
      case 4:
        v = c.0;
        // writeString@29141
        this.writeString(v);
    }
  }

  function writeExpr(_: hxsl.TExpr) {
    if (e == null) {
      if (this.out.pos == this.out.size) {
        // __expand@5199
        this.out.__expand(0);
      }
      reg7++;
      this.out.pos = reg7;
      return;
    }
    if (this.out.pos == this.out.size) {
      // __expand@5199
      this.out.__expand(0);
    }
    reg9++;
    this.out.pos = reg9;
    switch (e.e.constructorIndex) {
      case 0:
        var c = e.e.0;
        // writeConst@29145
        reg2.writeConst(c);
      case 1:
        var v = e.e.0;
        // writeVar@29143
        reg2.writeVar(v);
      case 2:
        var g = e.e.0;
        if (this.out.pos == this.out.size) {
          // __expand@5199
          this.out.__expand(0);
        }
        reg9++;
        this.out.pos = reg9;
      case 3:
        e = e.e.0;
        // writeExpr@29146
        reg2.writeExpr(e);
      case 4:
        var el = e.e.0;
        // closure : writeExpr@29146
        // writeVarInt@29135
        reg2.writeVarInt(el.length);
        while (el.length > 0) {
          if (el.length <= 0) {
          }
          0++;
          reg2.writeExpr(el.array[0]);
        }
      case 5:
        var op = e.e.0;
        var e1 = e.e.1;
        var e2 = e.e.2;
        if (op.constructorIndex == 20) {
          op = op.0;
          if (this.out.pos == this.out.size) {
            // __expand@5199
            this.out.__expand(0);
          }
          reg9++;
          this.out.pos = reg9;
        } else {
          if (this.out.pos == this.out.size) {
            // __expand@5199
            this.out.__expand(0);
          }
          reg9++;
          this.out.pos = reg9;
        }
        // writeExpr@29146
        reg2.writeExpr(e1);
        // writeExpr@29146
        reg2.writeExpr(e2);
      case 6:
        op = e.e.0;
        e1 = e.e.1;
        if (this.out.pos == this.out.size) {
          // __expand@5199
          this.out.__expand(0);
        }
        reg9++;
        this.out.pos = reg9;
        // writeExpr@29146
        reg2.writeExpr(e1);
      case 7:
        v = e.e.0;
        var init = e.e.1;
        // writeVar@29143
        reg2.writeVar(v);
        // writeExpr@29146
        reg2.writeExpr(init);
      case 8:
        e = e.e.0;
        var args = e.e.1;
        // writeExpr@29146
        reg2.writeExpr(e);
        // closure : writeExpr@29146
        // writeVarInt@29135
        reg2.writeVarInt(args.length);
        while (args.length > 0) {
          if (args.length <= 0) {
          }
          0++;
          reg2.writeExpr(args.array[0]);
        }
      case 9:
        e = e.e.0;
        var regs = e.e.1;
        // writeExpr@29146
        reg2.writeExpr(e);
        if (regs.length == 0) {
          // thrown@23
          throw thrown("assert")
        }
        var bits = regs.length - 1;
        var k = 2;
        while (regs.length > 0) {
          if (regs.length <= 0) {
            var r = null;
          }
          r = regs.array[0];
          0++;
          bits = bits || r.constructorIndex << k;
          k = k + 2;
        }
        if (this.out.pos == this.out.size) {
          // __expand@5199
          this.out.__expand(0);
        }
        reg26++;
        this.out.pos = reg26;
        if (this.out.pos == this.out.size) {
          // __expand@5199
          this.out.__expand(0);
        }
        reg26++;
        this.out.pos = reg26;
      case 10:
        var econd = e.e.0;
        var eif = e.e.1;
        var eelse = e.e.2;
        // writeExpr@29146
        reg2.writeExpr(econd);
        // writeExpr@29146
        reg2.writeExpr(eif);
        // writeExpr@29146
        reg2.writeExpr(eelse);
      case 11:
      case 12:
        e = e.e.0;
        // writeExpr@29146
        reg2.writeExpr(e);
      case 13:
        v = e.e.0;
        var it = e.e.1;
        var loop = e.e.2;
        // writeVar@29143
        reg2.writeVar(v);
        // writeExpr@29146
        reg2.writeExpr(it);
        // writeExpr@29146
        reg2.writeExpr(loop);
      case 14:
      case 15:
      case 16:
        e = e.e.0;
        var index = e.e.1;
        // writeExpr@29146
        reg2.writeExpr(e);
        // writeExpr@29146
        reg2.writeExpr(index);
      case 17:
        el = e.e.0;
        // closure : writeExpr@29146
        // writeVarInt@29135
        reg2.writeVarInt(el.length);
        while (el.length > 0) {
          if (el.length <= 0) {
          }
          0++;
          reg2.writeExpr(el.array[0]);
        }
      case 18:
        e = e.e.0;
        var cases = e.e.1;
        var def = e.e.2;
        // writeExpr@29146
        reg2.writeExpr(e);
        // writeVarInt@29135
        reg2.writeVarInt(cases.length);
        while (cases.length > 0) {
          if (cases.length <= 0) {
          }
          0++;
          // closure : writeExpr@29146
          // writeVarInt@29135
          this.writeVarInt(cases.array[0].values.length);
          while (cases.array[0].values.length > 0) {
            if (cases.array[0].values.length <= 0) {
            }
            0++;
            this.writeExpr(cases.array[0].values.array[0]);
          }
          // writeExpr@29146
          this.writeExpr(cases.array[0].expr);
        }
        // writeExpr@29146
        reg2.writeExpr(def);
      case 19:
        e = e.e.0;
        loop = e.e.1;
        var normalWhile = e.e.2;
        // writeExpr@29146
        reg2.writeExpr(e);
        // writeExpr@29146
        reg2.writeExpr(loop);
        if (normalWhile) {
        }
        if (this.out.pos == this.out.size) {
          // __expand@5199
          this.out.__expand(0);
        }
        reg9++;
        this.out.pos = reg9;
      case 20:
        var m = e.e.0;
        args = e.e.1;
        e = e.e.2;
        // writeString@29141
        reg2.writeString(m);
        // closure : writeConst@29145
        // writeVarInt@29135
        reg2.writeVarInt(args.length);
        while (args.length > 0) {
          if (args.length <= 0) {
          }
          0++;
          reg2.writeConst(args.array[0]);
        }
        // writeExpr@29146
        reg2.writeExpr(e);
      case 21:
        e = e.e.0;
        var name = e.e.1;
        // writeExpr@29146
        reg2.writeExpr(e);
        // writeString@29141
        reg2.writeString(name);
      case 22:
        var target = e.e.0;
        var code = e.e.1;
        args = e.e.2;
        // writeString@29141
        reg2.writeString(target);
        // writeString@29141
        reg2.writeString(code);
        // writeVarInt@29135
        reg2.writeVarInt(args.length);
        while (args.length > 0) {
          if (args.length <= 0) {
          }
          0++;
          // writeExpr@29146
          this.writeExpr(args.array[0].e);
          if (this.out.pos == this.out.size) {
            // __expand@5199
            this.out.__expand(0);
          }
          reg12++;
          this.out.pos = reg12;
        }
    }
    // writeType@29139
    reg2.writeType(e.t);
  }

  function readConst(): other {
    // readByte@16665
    switch (this.input.readByte()) {
      default:
        // thrown@23
        throw thrown("assert")
        return [unknown enum variant];
        // readByte@16665
        if (this.input.readByte() != 0) {
        }
        return CBool(false);
        // readInt32@14348
        return CInt(this.input.readInt32());
        // readDouble@14344
        return CFloat(this.input.readDouble());
        // readString@29142
        return CString(this.readString());
    }
  }

  function readExpr(): hxsl.TExpr {
    // readByte@16665
    var k = this.input.readByte();
    reg5--;
    if (k == 0) {
      return null;
    }
    switch (reg5) {
      default:
        // thrown@23
        throw thrown("assert")
        // readConst@29147
        var e = TConst(reg1.readConst());
      case 1:
        e = TVar(this.readVar());
      case 2:
        // readByte@16665
        if (hxsl.$Serializer.TGLOBALS.length <= this.input.readByte()) {
        }
        e = TGlobal(hxsl.$Serializer.TGLOBALS.array[this.input.readByte()]);
      case 3:
        // readExpr@29148
        e = TParenthesis(reg1.readExpr());
      case 4:
        // closure : readExpr@29148
        // alloc_array@333
        // <none>@334
        // readVarInt@29134
        while (reg1.readVarInt() > 0) {
          0++;
          // push@64
        }
        e = TBlock(<none>(alloc_array([missing expr], 0)));
      case 5:
        // readByte@16665
        var op = this.input.readByte();
        if (128 <= op) {
          if (hxsl.$Serializer.BOPS.length <= op && 127) {
          }
        } else {
          if (hxsl.$Serializer.BOPS.length <= op) {
          }
        }
        // readExpr@29148
        // readExpr@29148
        e = TBinop(hxsl.$Serializer.BOPS.array[op], reg1.readExpr(), reg1.readExpr());
      case 6:
        // readByte@16665
        if (hxsl.$Serializer.UNOPS.length <= this.input.readByte()) {
        }
        // readExpr@29148
        e = TUnop(hxsl.$Serializer.UNOPS.array[this.input.readByte()], reg1.readExpr());
      case 7:
        // readExpr@29148
        e = TVarDecl(this.readVar(), reg1.readExpr());
      case 8:
        // readExpr@29148
        // closure : readExpr@29148
        // alloc_array@333
        // <none>@334
        // readVarInt@29134
        while (reg1.readVarInt() > 0) {
          0++;
          // push@64
        }
        e = TCall(reg1.readExpr(), <none>(alloc_array([missing expr], 0)));
      case 9:
        // readExpr@29148
        e = reg1.readExpr();
        // readUInt16@14346
        var bits = this.input.readUInt16();
        // get@2580
        var swiz = hxsl.$Serializer.TSWIZ.get(bits);
        if (swiz == null) {
          // alloc_array@333
          // <none>@334
          while (bits && 3 + 1 > 0) {
            var i = 0;
            i++;
            if (hxsl.$Serializer.REGS.length <= bits >> i * 2 + 2 && 3) {
            }
            // push@64
          }
          swiz = <none>(alloc_array([missing expr], 0));
          // set@2579
          hxsl.$Serializer.TSWIZ.set(bits, swiz);
        }
        e = TSwiz(e, swiz);
      case 10:
        // readExpr@29148
        // readExpr@29148
        // readExpr@29148
        e = TIf(reg1.readExpr(), reg1.readExpr(), reg1.readExpr());
      case 11:
        e = [unknown enum variant];
      case 12:
        // readExpr@29148
        e = TReturn(reg1.readExpr());
      case 13:
        // readExpr@29148
        // readExpr@29148
        e = TFor(this.readVar(), reg1.readExpr(), reg1.readExpr());
      case 14:
        e = [unknown enum variant];
      case 15:
        e = [unknown enum variant];
      case 16:
        // readExpr@29148
        // readExpr@29148
        e = TArray(reg1.readExpr(), reg1.readExpr());
      case 17:
        // closure : readExpr@29148
        // alloc_array@333
        // <none>@334
        // readVarInt@29134
        while (reg1.readVarInt() > 0) {
          0++;
          // push@64
        }
        e = TArrayDecl(<none>(alloc_array([missing expr], 0)));
      case 18:
        // readExpr@29148
        // alloc_array@333
        // <none>@334
        // readVarInt@29134
        while (reg1.readVarInt() > 0) {
          0++;
          // closure : readExpr@29148
          // alloc_array@333
          // <none>@334
          // readVarInt@29134
          while (this.readVarInt() > 0) {
            0++;
            // push@64
          }
          // readExpr@29148
          // push@64
        }
        // readExpr@29148
        e = TSwitch(reg1.readExpr(), <none>(alloc_array([missing expr], 0)), reg1.readExpr());
      case 19:
        // readExpr@29148
        // readExpr@29148
        // readByte@16665
        if (this.input.readByte() != 0) {
        }
        e = TWhile(reg1.readExpr(), reg1.readExpr(), false);
      case 20:
        // readString@29142
        // closure : readConst@29147
        // alloc_array@333
        // <none>@334
        // readVarInt@29134
        while (reg1.readVarInt() > 0) {
          0++;
          // push@64
        }
        // readExpr@29148
        e = TMeta(reg1.readString(), <none>(alloc_array([missing expr], 0)), reg1.readExpr());
      case 21:
        // readExpr@29148
        // readString@29142
        e = TField(reg1.readExpr(), reg1.readString());
      case 22:
        // readString@29142
        // readString@29142
        // alloc_array@333
        // <none>@334
        // readVarInt@29134
        while (reg1.readVarInt() > 0) {
          0++;
          // readExpr@29148
          // readByte@16665
          // createEnumIndex@16371
          // push@64
        }
        e = TSyntax(reg1.readString(), reg1.readString(), <none>(alloc_array([missing expr], 0)));
    }
    return new hxsl.TExpr@506(e, [missing expr], null);
  }

  function readVar(): hxsl.TVar {
    // readVarInt@29134
    var id = this.readVarInt();
    if (id == 0) {
      return null;
    }
    // get@2580
    var v = this.varMap.get(id);
    if (v != null) {
      return v;
    }
    v = new hxsl.TVar@438(allocVarId(), [missing expr], null, null, null, null);
    if (hxsl.$Serializer.VKINDS.length <= allocVarId()) {
    }
    if (allocVarId() > 0) {
      var i = 0;
      while (allocVarId() > i) {
        i++;
        switch ([missing expr]) {
          default:
            throw hxsl.$Serializer.VKINDS.array[allocVarId()]
            if ([missing expr] == 0) {
            }
            var q = Const([missing expr]);
          case 1:
            q = [unknown enum variant];
          case 2:
            q = [unknown enum variant];
          case 3:
            q = [unknown enum variant];
          case 4:
            q = Name("assert");
          case 5:
            q = [unknown enum variant];
          case 6:
            if (hxsl.$Serializer.PRECS.length <= [missing expr]) {
            }
            q = Precision(hxsl.$Serializer.PRECS.array[[missing expr]]);
          case 7:
            q = Range([missing expr], [missing expr]);
          case 8:
            q = [unknown enum variant];
          case 9:
            q = PerInstance([missing expr]);
          case 10:
            q = Doc("assert");
          case 11:
            q = Borrow("assert");
          case 12:
            q = Sampler("assert");
          case 13:
            q = [unknown enum variant];
          case 14:
            q = [unknown enum variant];
        }
      }
    }
    return v;
  }

  function readFun(): other {
    // readByte@16665
    if (hxsl.$Serializer.FKIND.length <= this.input.readByte()) {
    }
    // alloc_array@333
    // <none>@334
    // readVarInt@29134
    while (this.readVarInt() > 0) {
      0++;
      // push@64
    }
    // readType@29140
    // readExpr@29148
    return {args: <none>(alloc_array([missing expr], 0)), expr: this.readExpr(), kind: hxsl.$Serializer.FKIND.array[this.input.readByte()], ref: this.readVar(), ret: this.readType()};
  }

  function unserialize(_: <none>): other {
    this.input = new haxe.io.BytesInput@10629([missing expr], null, null);
    // readByte@16665
    if (this.input.readByte() == hxsl.$Serializer.SIGN && 255) {
      // readByte@16665
    }
    if (this.input.readByte() != hxsl.$Serializer.SIGN >> 8 && 255) {
      // thrown@23
      throw thrown("Invalid HXSL data")
    }
    // readByte@16665
    this.version = this.input.readByte() - 139;
    if (0 <= this.version) {
    }
    if (this.version > 1) {
      // thrown@23
      throw thrown("Invalid HXSL data")
    }
    this.varMap = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.types = <none>(alloc_array([missing expr], 0));
    // readString@29142
    // alloc_array@333
    // <none>@334
    // readVarInt@29134
    while (this.readVarInt() > 0) {
      0++;
      // push@64
    }
    // closure : readFun@29150
    // alloc_array@333
    // <none>@334
    // readVarInt@29134
    while (this.readVarInt() > 0) {
      0++;
      // push@64
    }
    return {funs: <none>(alloc_array([missing expr], 0)), name: this.readString(), vars: <none>(alloc_array([missing expr], 0))};
  }

  function serialize(_: other): <none> {
    this.varMap = new haxe.ds.IntMap@344();
    this.idMap = new haxe.ds.IntMap@344();
    this.typeIdMap = new haxe.ds.EnumValueMap@2251();
    this.out = new haxe.io.BytesBuffer@814();
    if (this.out.pos == this.out.size) {
      // __expand@5199
      this.out.__expand(0);
    }
    reg9++;
    this.out.pos = reg9;
    if (this.out.pos == this.out.size) {
      // __expand@5199
      this.out.__expand(0);
    }
    reg9++;
    this.out.pos = reg9;
    if (this.out.pos == this.out.size) {
      // __expand@5199
      this.out.__expand(0);
    }
    reg9++;
    this.out.pos = reg9;
    // writeString@29141
    this.writeString(s.name);
    // closure : writeVar@29143
    // writeVarInt@29135
    this.writeVarInt(s.vars.length);
    while (s.vars.length > 0) {
      if (s.vars.length <= 0) {
      }
      0++;
      this.writeVar(s.vars.array[0]);
    }
    // closure : writeFun@29144
    // writeVarInt@29135
    this.writeVarInt(s.funs.length);
    while (s.funs.length > 0) {
      if (s.funs.length <= 0) {
      }
      0++;
      this.writeFun(s.funs.array[0]);
    }
    // getBytes@5201
    // encode@17828
    return encode(this.out.getBytes(), false);
  }
}

static function <none>(): hl.types.ArrayObj {
  // allEnums@16382
  var ops = allEnums(haxe.macro.$Binop);
  // insert@72
  ops.insert(OpAssignOp(null).constructorIndex, null);
  return ops;
}

