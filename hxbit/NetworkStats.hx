// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.NetworkStats {
  var classes: haxe.ds.IntMap;
  var structs: haxe.ds.StringMap;
  var curRPC: other;

  static function __constructor__(_: hxbit.NetworkStats) {
    this.classes = new haxe.ds.IntMap@344();
    this.structs = new haxe.ds.StringMap@137();
  }

  function getClass(_: other): other {
    var cid = o.getCLID();
    // get@2580
    var c = this.classes.get(cid);
    if (c == null) {
      // getClass@15771
      // getClassName@15770
      // alloc_array@333
      // <none>@334
      // alloc_array@333
      // <none>@334
      c = {name: getClassName(getClass(o)), props: <none>(alloc_array([missing expr], 0)), rpcs: <none>(alloc_array([missing expr], 0)), schema: o.getSerializeSchema(false), syncCount: 0};
      // set@2579
      this.classes.set(cid, c);
    }
    return c;
  }

  function getStruct(_: other): other {
    // getClass@15771
    // getClassName@15770
    var name = getClassName(getClass(o));
    // get@532
    var c = this.structs.get(name);
    if (c == null) {
      // alloc_array@333
      // <none>@334
      c = {name: name, props: <none>(alloc_array([missing expr], 0)), rpcs: null, schema: o.getSerializeSchema(false), syncCount: 0};
      // set@533
      this.structs.set(name, c);
    }
    return c;
  }

  function intSize(_: Int): Int {
    if (0 <= v) {
      if (128 > v) {
        return 1;
      }
    }
    return 5;
  }

  function uidSize(_: other): Int {
    return 8;
  }

  function isNullable(_: other): Bool {
    switch (t.constructorIndex) {
      default:
        return true;
        return false;
    }
  }

  function calcPropSize(v: other, _: Dynamic): Int {
    var size = 0;
    switch (t.constructorIndex) {
      case 0:
        if (0 <= v) {
        }
        if (128 > v) {
        }
        size = size + 5;
      case 1:
        size = size + 4;
      case 2:
        size++;
      case 3:
        if (v == null) {
          size++;
        } else {
          // ofString@368
          var b = ofString(v, null);
          if (0 <= b.length + 1) {
          }
          if (128 > b.length + 1) {
          }
          size = size + 5 + b.length;
        }
      case 4:
        if (v == null) {
          size++;
        } else {
          b = v;
          if (0 <= b.length + 1) {
          }
          if (128 > b.length + 1) {
          }
          size = size + 5 + b.length;
        }
      case 5:
        if (v == null) {
        }
        size = size + 8;
      case 6:
        if (v == null) {
        } else {
          // enumIndex@16379
          if (0 <= enumIndex(v) + 1) {
          }
          if (128 > enumIndex(v) + 1) {
          }
        }
        size = size + 5;
      case 7:
        var kt = t.0;
        var vt = t.1;
        if (v == null) {
          size++;
        } else {
          // isOfType@387
          if (isOfType(v, hxbit.$BaseProxy)) {
            v = v["map"];
          }
          switch (kt.constructorIndex) {
            default:
              var m = v;
              // alloc_array@333
              // <none>@334
              // alloc@626
              var k = m.keys();
              while (k.hasNext()) {
                k = k.next();
                // push@559
              }
              var keys = alloc(<none>(alloc_array([missing expr], 0)), true);
              // get_length@552
              if (0 <= keys.get_length() + 1) {
              }
              if (128 > keys.get_length() + 1) {
              }
              size = size + 5;
              while (keys.get_length() > 0) {
                // get_length@552
                v = keys.array(0);
                0++;
                // calcPropSize@5318
                // calcPropSize@5318
                size = size + this.calcPropSize(kt, v) + this.calcPropSize(vt, m.get(v));
              }
            case 0:
              m = v;
              // alloc_bytes@14396
              // allocI32@53
              // keys@2583
              k = m.keys();
              while (k.hasNext()) {
                k = k.next();
                // push@302
              }
              keys = allocI32(alloc_bytes(0), 0);
              if (0 <= keys.length + 1) {
              }
              if (128 > keys.length + 1) {
              }
              size = size + 5;
              while (keys.length > 0) {
                if (keys.length <= 0) {
                  v = 0;
                }
                v = keys.bytes[0 << 2];
                0++;
                if (0 <= v) {
                  if (128 > v) {
                  }
                }
                // get@2580
                // calcPropSize@5318
                size = size + 5 + this.calcPropSize(vt, m.get(v));
              }
            case 3:
              m = v;
              // alloc_array@333
              // <none>@334
              // keys@536
              k = m.keys();
              while (k.hasNext()) {
                k = k.next();
                // push@64
              }
              keys = <none>(alloc_array([missing expr], 0));
              if (0 <= keys.length + 1) {
              }
              if (128 > keys.length + 1) {
              }
              size = size + 5;
              while (keys.length > 0) {
                if (keys.length <= 0) {
                  v = null;
                }
                v = keys.array[0];
                0++;
                // calcPropSize@5318
                // get@532
                // calcPropSize@5318
                size = size + this.calcPropSize(kt, v) + this.calcPropSize(vt, m.get(v));
              }
          }
        }
      case 8:
        var at = t.0;
        // isOfType@387
        if (isOfType(v, hxbit.$BaseProxy)) {
          v = v["array"];
        }
        var a = v;
        if (a == null) {
          size++;
        } else {
          // get_length@552
          if (0 <= a.get_length() + 1) {
          }
          if (128 > a.get_length() + 1) {
          }
          size = size + 5;
          while (a.get_length() > 0) {
            // get_length@552
            v = a.array(0);
            0++;
            // calcPropSize@5318
            size = size + this.calcPropSize(at, v);
          }
        }
      case 9:
        var fields = t.0;
        if (v == null) {
          size++;
        } else {
          var fbits = 0;
          // alloc_array@333
          // <none>@334
          while (fields.length > 0) {
            if (fields.length <= 0) {
              var f = null;
            }
            f = fields.array[0];
            0++;
            // isNullable@5317
            if (this.isNullable(f.type)) {
              // push@64
            }
          }
          var nullables = <none>(alloc_array([missing expr], 0));
          while (nullables.length > 0) {
            var i = 0;
            i++;
            if (nullables.length <= i) {
            }
            // field@15987
            if (field(v, nullables.array[i].name) != null) {
              fbits = fbits || 1 << i;
            }
          }
          if (0 <= fbits + 1) {
          }
          if (128 > fbits + 1) {
          }
          size = size + 5;
          while (fields.length > 0) {
            if (fields.length <= 0) {
              f = null;
            }
            f = fields.array[0];
            0++;
            // indexOf@75
            var nidx = nullables.indexOf(f, null);
            if (0 <= nidx) {
              if (fbits && 1 << nidx == 0) {
                continue;
              }
            }
            // field@15987
            // calcPropSize@5318
            size = size + this.calcPropSize(f.type, field(v, f.name));
          }
        }
      case 10:
        t = t.0;
        // calcPropSize@5318
        return this.calcPropSize(t, v);
        t = t.0;
        if (v == null) {
          size++;
        } else {
          v = v;
          // get_length@552
          if (0 <= v.get_length() + 1) {
          }
          if (128 > v.get_length() + 1) {
          }
          size = size + 5;
          while (v.get_length() > 0) {
            // get_length@552
            var e = v.array(0);
            0++;
            // calcPropSize@5318
            size = size + this.calcPropSize(t, e);
          }
        }
      case 12:
        t = t.0;
        // calcPropSize@5318
        size = size + 1 + this.calcPropSize(t, v);
      case 13:
        // thrown@23
        throw thrown("assert")
        var s = new hxbit.Serializer@813();
        // begin@5112
        s.begin();
        // addDynamic@5145
        s.addDynamic(v);
        size = size + s.out.pos;
      case 15:
        size = size + 8;
      case 16:
        // isOfType@387
        if (isOfType(v, hxbit.$BaseProxy)) {
          v = v["value"];
        }
        if (0 <= v) {
        }
        if (128 > v) {
        }
        size = size + 5;
      case 17:
      case 18:
        if (v == null) {
        }
        size = size + 8;
      case 19:
        // thrown@23
        throw thrown("assert")
        t = t.0;
        // calcPropSize@5318
        return this.calcPropSize(t, v);
        t = t.0;
        // calcPropSize@5318
        return this.calcPropSize(t, v);
        var name = t.0;
        size++;
        if (v != null) {
          // getStruct@5314
          s = this.getStruct(v);
          while (s.schema.fieldsTypes.length > 0) {
            if (s.schema.fieldsTypes.length <= 0) {
              t = null;
            }
            t = s.schema.fieldsTypes.array[0];
            i = 0;
            i++;
            if (s.schema.fieldsNames.length <= i) {
            }
            // field@15987
            // calcPropSize@5318
            size = size + this.calcPropSize(t, field(v, s.schema.fieldsNames.array[i]));
          }
        }
      case 23:
        size = size + 8;
      case 24:
        // thrown@23
        throw thrown("assert")
    }
    return size;
  }

  function sync(_: other) {
    // getClass@5313
    var c = reg2.getClass(o);
    while (1 << 0 <= o.__bits1) {
      if (o.__bits1 && 1 << 0 != 0) {
        if (c.props.length <= 0) {
        }
        if (c.props.array[0] == null) {
          if (c.props.length <= 0) {
            // __expand@84
            c.props.__expand(0);
          }
          c.props.array[0] = reg11;
        }
        {bytes: 0, cl: c, count: 0, name: o.networkGetName(0, null), size: 0}.count++;
        {bytes: 0, cl: c, count: 0, name: o.networkGetName(0, null), size: 0}.count = {bytes: 0, cl: c, count: 0, name: o.networkGetName(0, null), size: 0}.count;
        if (c.schema.fieldsTypes.length <= 0) {
        }
        // field@15987
        // calcPropSize@5318
        {bytes: 0, cl: c, count: 0, name: o.networkGetName(0, null), size: 0}.bytes = {bytes: 0, cl: c, count: 0, name: o.networkGetName(0, null), size: 0}.bytes + this.calcPropSize(c.schema.fieldsTypes.array[0], field(o, {bytes: 0, cl: c, count: 0, name: o.networkGetName(0, null), size: 0}.name));
      }
      0++;
    }
    while (1 << 0 <= o.__bits2) {
      if (o.__bits2 && 1 << 0 != 0) {
        if (c.props.length <= 0 + 30) {
        }
        if (c.props.array[0 + 30] == null) {
          if (c.props.length <= 0 + 30) {
            // __expand@84
            c.props.__expand(0 + 30);
          }
          c.props.array[0 + 30] = reg11;
        }
        {bytes: 0, cl: c, count: 0, name: o.networkGetName(0 + 30, null), size: 0}.count++;
        {bytes: 0, cl: c, count: 0, name: o.networkGetName(0 + 30, null), size: 0}.count = {bytes: 0, cl: c, count: 0, name: o.networkGetName(0 + 30, null), size: 0}.count;
        if (c.schema.fieldsTypes.length <= 0 + 30) {
        }
        // field@15987
        // calcPropSize@5318
        {bytes: 0, cl: c, count: 0, name: o.networkGetName(0 + 30, null), size: 0}.bytes = {bytes: 0, cl: c, count: 0, name: o.networkGetName(0 + 30, null), size: 0}.bytes + this.calcPropSize(c.schema.fieldsTypes.array[0 + 30], field(o, {bytes: 0, cl: c, count: 0, name: o.networkGetName(0 + 30, null), size: 0}.name));
      }
      0++;
    }
  }

  function preSync(_: other) {
    // getClass@5313
    var c = this.getClass(o);
    c.syncCount++;
    c.syncCount = c.syncCount;
  }

  function beginRPC(id: other, _: Int): other {
    // getClass@5313
    var c = this.getClass(o);
    var r = if (c.rpcs.length <= id) {
      null;
    } else {
      c.rpcs.array[id];
    };
    if (r == null) {
      r = {bytes: 0, cl: c, count: 0, name: o.networkGetName(id, true), size: 0};
      if (c.rpcs.length <= id) {
        // __expand@84
        c.rpcs.__expand(id);
      }
      c.rpcs.array[id] = r;
    }
    this.curRPC = r;
    r.count++;
    r.count = r.count;
    return r;
  }

  function endRPC(_: Int) {
    this.curRPC.bytes = this.curRPC.bytes + size;
    this.curRPC = null;
  }

  function scoreSort(_: other): Int {
    return p.count * 4 + p.bytes;
  }

  function dump(_: Function) {
    // alloc_array@333
    // <none>@334
    var all = <none>(alloc_array([missing expr], 0));
    // iterator@2584
    var c = this.classes.iterator();
    while (c.hasNext()) {
      c = c.next();
      while (c.props.length > 0) {
        var i = 0;
        i++;
        if (c.props.length <= i) {
          var p = null;
        }
        p = c.props.array[i];
        if (p != null) {
          if (p.count > 0) {
            // push@64
          }
        }
      }
      while (c.rpcs.length > 0) {
        i = 0;
        i++;
        if (c.rpcs.length <= i) {
          p = null;
        }
        p = c.rpcs.array[i];
        if (p != null) {
          if (p.count > 0) {
            // push@64
          }
        }
      }
      // push@64
    }
    // closure : <none>@36086
    if (this.<none> == null) {
    } else {
      // closure : <none>@36087
    }
    // sort@68
    all.sort(this.<none>.<none>);
    var tot = 0;
    while (all.length > 0) {
      if (all.length <= 0) {
        p = null;
      }
      p = all.array[0];
      0++;
      tot = tot + p.bytes;
    }
    if (print == null) {
      // closure : println@454
      print = (v: Dynamic) -> {
        // string@388
        // sys_print@477
        sys_print(string(v).bytes);
        // sys_print@477
        sys_print("
".bytes);
      };
    }
    print("Stats	Class name	Count	Bytes	%");
    while (all.length > 0) {
      if (all.length <= 0) {
        p = null;
      }
      p = all.array[0];
      0++;
      // __add__@21
      if (p.name == null) {
      }
      // __add__@21
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // ftos@618
      // __alloc__@16
      // __add__@21
      print("	" + p.cl.name + "." + p.name + "	" + p.count + "	" + p.bytes + "	" + __alloc__(ftos(p.bytes * 1000 / tot / 10, p.bytes * 1000 / tot), p.bytes * 1000 / tot));
    }
  }

  function reset() {
    this.classes = new haxe.ds.IntMap@344();
  }
}

class hxbit.$NetworkStats extends hl.Class {

  dynamic function __constructor__() {
    this.classes = new haxe.ds.IntMap@344();
    this.structs = new haxe.ds.StringMap@137();
  }
}

static function <none>(p1: hxbit.NetworkStats, p2: other, _: other): Int {
  // scoreSort@5323
  // scoreSort@5323
  return p1.scoreSort(p2) - p1.scoreSort(reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

