// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class cdb.$Index extends hl.Class {

  dynamic function initLines() {
    var lines = sheet.lines;
    if (sheet.props.hasIndex) {
      // get_length@552
      while (lines.get_length() > 0) {
        var i = 0;
        i++;
        lines.array(i)["index"] = i;
      }
    }
    if (sheet.props.hasGroup) {
      var gid = -1;
      var sindex = 0;
      while (true) {
        if (sheet.separators.length <= sindex) {
          var s = null;
        }
        s = sheet.separators.array[sindex];
        if (s != null) {
          if (s.index != null) {
          }
        }
        if (s.index != 0) {
          break;
        }
        sindex++;
        if (s.title != null) {
          gid++;
        }
      }
      if (0 > gid) {
        gid++;
      }
      // get_length@552
      while (lines.get_length() > 0) {
        i = 0;
        i++;
        while (true) {
          if (sheet.separators.length <= sindex) {
            s = null;
          }
          s = sheet.separators.array[sindex];
          if (s != null) {
            if (s.index != null) {
            }
          }
          if (s.index != i) {
            break;
          }
          if (s.title != null) {
            gid++;
          }
          sindex++;
        }
        lines.array(i)["group"] = gid;
      }
    }
  }

  dynamic function __constructor__(name: other, _: <none>) {
    this.name = name;
    this.initSheet(data);
    if (this.sheet == null) {
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("'" + name + "' not found in CDB data")
    }
  }
}

class cdb.$IndexId extends hl.Class {

  dynamic function __constructor__(name: other, _: <none>) {
    // __constructor__@547
    __constructor__(this, data, name);
  }
}

class cdb.$IndexGuid extends hl.Class {

  dynamic function __constructor__(name: other, _: <none>) {
    if (this.getDefault == null) {
      // closure : getDefault@592
      this.getDefault = this.getDefault;
    }
    // __constructor__@587
    __constructor__(this, data, name);
  }
}

class cdb.Index {
  var all: hl.types.ArrayDyn;
  var name: <none>;
  var sheet: other;

  static function initLines(sheet: other) {
    var lines = sheet.lines;
    if (sheet.props.hasIndex) {
      // get_length@552
      while (lines.get_length() > 0) {
        var i = 0;
        i++;
        lines.array(i)["index"] = i;
      }
    }
    if (sheet.props.hasGroup) {
      var gid = -1;
      var sindex = 0;
      while (true) {
        if (sheet.separators.length <= sindex) {
          var s = null;
        }
        s = sheet.separators.array[sindex];
        if (s != null) {
          if (s.index != null) {
          }
        }
        if (s.index != 0) {
          break;
        }
        sindex++;
        if (s.title != null) {
          gid++;
        }
      }
      if (0 > gid) {
        gid++;
      }
      // get_length@552
      while (lines.get_length() > 0) {
        i = 0;
        i++;
        while (true) {
          if (sheet.separators.length <= sindex) {
            s = null;
          }
          s = sheet.separators.array[sindex];
          if (s != null) {
            if (s.index != null) {
            }
          }
          if (s.index != i) {
            break;
          }
          if (s.title != null) {
            gid++;
          }
          sindex++;
        }
        lines.array(i)["group"] = gid;
      }
    }
  }

  static function __constructor__(data: cdb.Index, name: other, _: <none>) {
    this.name = name;
    this.initSheet(data);
    if (this.sheet == null) {
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("'" + name + "' not found in CDB data")
    }
  }

  function initSheet(_: other) {
    while (data.sheets.length > 0) {
      if (data.sheets.length <= 0) {
        var s = null;
      }
      s = data.sheets.array[0];
      0++;
      if (s.name == this.name) {
        this.all = s.lines;
        this.sheet = s;
        // initLines@546
        initLines(s);
        break;
      }
    }
  }
}

class cdb.IndexId extends cdb.Index {
  var byIndex: hl.types.ArrayDyn;
  var byId: haxe.ds.StringMap;

  static function __constructor__(data: cdb.IndexId, name: other, _: <none>) {
    // __constructor__@547
    __constructor__(this, data, name);
  }

  function initSheet(_: other) {
    // initSheet@545
    this.initSheet(data);
    this.byId = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    // alloc@626
    this.byIndex = alloc(<none>(alloc_array([missing expr], 0)), true);
    if (this.sheet == null) {
      return;
    }
    while (this.sheet.columns.length > 0) {
      if (this.sheet.columns.length <= 0) {
        var c = null;
      }
      c = this.sheet.columns.array[0];
      0++;
      if (c.type.constructorIndex == 0) {
        var cname = c.name;
        while (this.sheet.lines.get_length() > 0) {
          // get_length@552
          var a = this.sheet.lines.array(0);
          0++;
          // field@15987
          var id = field(a, cname);
          if (id != null) {
            if (id != "") {
              // set@533
              this.byId.set(id, a);
              // push@559
            }
          }
        }
        break;
      }
    }
  }

  function reload(_: other) {
    var oldId = this.byId;
    var oldIndex = this.byIndex;
    this.initSheet(data);
    // keys@536
    var id = this.byId.keys();
    while (id.hasNext()) {
      id = id.next();
      // get@532
      var oldObj = oldId.get(id);
      if (oldObj == null) {
        continue;
      }
      // get@532
      var newObj = this.byId.get(id);
      // fields@15986
      var fields = fields(oldObj);
      // fields@15986
      while (fields(newObj).length > 0) {
        if (fields(newObj).length <= 0) {
          var f = null;
        }
        f = fields(newObj).array[0];
        0++;
        // field@15987
        // setField@15989
        setField(oldObj, f, field(newObj, f));
        // remove@74
      }
      while (fields.length > 0) {
        if (fields.length <= 0) {
          f = null;
        }
        f = fields.array[0];
        0++;
        // deleteField@16410
      }
      // indexOf@571
      var idx = this.byIndex.indexOf(newObj, null);
      if (0 <= idx) {
        this.byIndex.allowReinterpret(idx, oldObj);
      }
      // indexOf@571
      this.sheet.lines.allowReinterpret(this.sheet.lines.indexOf(newObj, null), oldObj);
      // set@533
      this.byId.set(id, oldObj);
    }
  }

  function get(_: Dynamic): Dynamic {
    // get@532
    return this.byId.get(k);
  }

  function resolve(opt: <none>, approximate: other, _: other): Dynamic {
    if (id == null) {
      return null;
    }
    // get@532
    var v = this.byId.get(id);
    if (v == null) {
      if (approximate) {
        // toLowerCase@1
        id = id.toLowerCase();
        var best = 1000;
        if (this.byId == null) {
        } else {
          if (this.byId. == null) {
            this.byId. = this.byId;
          }
        }
        while (reg11.keys().hasNext()) {
          var k = reg11.keys().next();
          var value = this.byId.get(k);
          // toLowerCase@1
          // startsWith@15800
          if (startsWith(k.toLowerCase(), id)) {
            if (best > k.length) {
              v = value;
              best = k.length;
            }
          }
        }
      }
    }
    if (v == null) {
      if (!opt) {
        // __add__@21
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("Missing " + this.name + "." + id)
      }
    }
    return v;
  }
}

class cdb.IndexGuid extends cdb.IndexId {
  var byGUID: haxe.ds.Int64Map;

  dynamic function getDefault(): Dynamic {
    return null;
  }

  static function __constructor__(data: cdb.IndexGuid, name: other, _: <none>) {
    if (this.getDefault == null) {
      // closure : getDefault@592
      this.getDefault = this.getDefault;
    }
    // __constructor__@587
    __constructor__(this, data, name);
  }

  function initSheet(_: other) {
    // initSheet@548
    this.initSheet(data);
    this.byGUID = new haxe.ds.Int64Map@156();
    var idCol = null;
    while (this.sheet.columns.length > 0) {
      if (this.sheet.columns.length <= 0) {
        var c = null;
      }
      c = this.sheet.columns.array[0];
      0++;
      if (c.type.constructorIndex == 0) {
        idCol = c;
        break;
      }
    }
    while (this.sheet.columns.length > 0) {
      if (this.sheet.columns.length <= 0) {
        c = null;
      }
      c = this.sheet.columns.array[0];
      0++;
      if (c.type.constructorIndex == 20) {
        var cname = c.name;
        while (this.sheet.lines.get_length() > 0) {
          // get_length@552
          var a = this.sheet.lines.array(0);
          0++;
          // field@15987
          var id = field(a, cname);
          if (id != null) {
            if (id != "") {
              // toInt@812
              var iid = toInt(id);
              // set@594
              this.byGUID.set(iid, a);
              if (idCol != null) {
                // field@15987
                id = field(a, idCol.name);
                if (id != null) {
                  if (id != "") {
                    if (id != null) {
                    }
                    // register_guid_name@16399
                    register_guid_name(iid, null);
                  }
                }
              }
            }
          }
        }
        break;
      }
    }
  }

  function reload(_: other) {
    var prev = this.byGUID;
    // reload@549
    this.reload(data);
    if (prev == null) {
      return;
    }
    // keys@598
    var id = this.byGUID.keys();
    while (id.hasNext()) {
      id = id.next();
      // get@595
      var oldObj = prev.get(id);
      if (oldObj != null) {
        // set@594
        this.byGUID.set(id, oldObj);
      }
    }
  }

  function getUID(_: other): Dynamic {
    // get@595
    if (this.byGUID.get(id) != null) {
      return this.byGUID.get(id);
    }
    return this.getDefault();
  }
}

class cdb._Types.$ArrayIterator extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayDyn) {
    this.a = a;
    this.pos = 0;
  }
}

class cdb._Types.$FlagsIterator extends hl.Class {

  dynamic function __constructor__(_: Int) {
    this.flags = flags;
    this.k = 0;
  }
}

class cdb.$BakedCurve extends hl.Class {

  dynamic function __constructor__(resolution: hl.types.ArrayBytes_Float, _: Int) {
    var numKeys = from.length / 6;
    if (numKeys == 0) {
      this.width = 0;
      return;
    }
    if (from.length <= 0) {
    }
    this.offset = from.bytes[0 << 3];
    if (from.length <= numKeys - 1 * 6) {
    }
    this.width = from.bytes[numKeys - 1 * 6 << 3] - this.offset;
    // alloc_bytes@14396
    // allocF64@57
    this.points = allocF64(alloc_bytes(0), 0);
    while (resolution > 0) {
      var point = 0;
      point++;
      var t = point / reg9 - 1 * this.width;
      // eval@17872
      if (this.points.length <= point) {
        // __expand@196
        this.points.__expand(point);
      }
      this.points.bytes[point << 3] = eval(from, t + this.offset);
    }
  }
}

class cdb._Types.$Curve_Impl_ extends hl.Class {
  var HandleData: Float;

  dynamic function prevDv(idx: Int): Float {
    // keyMode@17873
    if (keyMode(this, idx) == 1) {
      if (this.length <= idx * 6 + 3) {
      }
      return this.bytes[idx * 6 + 3 << 3];
    }
    return 0;
  }

  dynamic function numKeys(): Int {
    return this.length / 6;
  }

  dynamic function nextDv(idx: Int): Float {
    // keyMode@17873
    if (keyMode(this, idx) == 1) {
      if (this.length <= idx * 6 + 5) {
      }
      return this.bytes[idx * 6 + 5 << 3];
    }
    return 0;
  }

  dynamic function prevDt(idx: Int): Float {
    // keyMode@17873
    if (keyMode(this, idx) == 1) {
      if (this.length <= idx * 6 + 2) {
      }
      return this.bytes[idx * 6 + 2 << 3];
    }
    return 0;
  }

  dynamic function value(idx: Int): Float {
    if (this.length <= idx * 6 + 1) {
    }
    return this.bytes[idx * 6 + 1 << 3];
  }

  dynamic function nextDt(idx: Int): Float {
    // keyMode@17873
    if (keyMode(this, idx) == 1) {
      if (this.length <= idx * 6 + 4) {
      }
      return this.bytes[idx * 6 + 4 << 3];
    }
    return 0;
  }

  dynamic function keyMode(idx: Int): Int {
    if (this.length <= idx * 6 + 2) {
    }
    if (this.bytes[idx * 6 + 2 << 3] == cdb._Types.$Curve_Impl_.HandleData) {
      if (this.length <= idx * 6 + 3) {
      }
      return this.bytes[idx * 6 + 3 << 3];
    }
    return 1;
  }

  dynamic function get_data(): hl.types.ArrayBytes_Float {
    return this;
  }

  dynamic function _hx_new(): hl.types.ArrayBytes_Float {
    return d;
  }

  dynamic function time(idx: Int): Float {
    if (this.length <= idx * 6) {
    }
    return this.bytes[idx * 6 << 3];
  }

  dynamic function eval(t: Float): Float {
    var numKeys = this.length / 6;
    switch (numKeys) {
      case 0:
        return 0;
        if (this.length <= 1) {
        }
        return this.bytes[1 << 3];
    }
    var minTime = if (this.length <= 0) {
      0;
    } else {
      this.bytes[0 << 3];
    };
    t = minTime;
    var maxTime = if (this.length <= numKeys - 1 * 6) {
      0;
    } else {
      this.bytes[numKeys - 1 * 6 << 3];
    };
    t = maxTime;
    var idx = -1;
    while (numKeys > 0) {
      var ik = 0;
      ik++;
      if (this.length <= ik * 6) {
      }
      idx = ik;
    }
    if (0 > idx) {
      if (this.length <= 1) {
      }
      return this.bytes[1 << 3];
    }
    if (idx <= reg11 - 1) {
      // keyMode@17873
    }
    if (keyMode(this, idx) == 3) {
      if (this.length <= idx * 6 + 1) {
      }
      return this.bytes[idx * 6 + 1 << 3];
    }
    var cur = idx;
    var next = cur + 1;
    var minT = 0;
    var maxT = 1;
    var maxDelta = 0.04;
    while ([no condition]) {
      var curT = maxT + minT * 0.5;
      if (this.length <= cur * 6) {
      }
      // keyMode@17873
      if (keyMode(this, cur) == 1) {
        if (this.length <= cur * 6 + 4) {
        }
      }
      if (this.length <= next * 6) {
      }
      // keyMode@17873
      if (keyMode(this, next) == 1) {
        if (this.length <= next * 6 + 2) {
        }
      }
      if (this.length <= cur * 6) {
      }
      if (this.length <= next * 6) {
      }
      var x = 1 - curT * 1 - curT * 1 - curT * this.bytes[cur * 6 << 3] + this.bytes[cur * 6 << 3] + 0 * 3 * curT * 1 - curT * 1 - curT + this.bytes[next * 6 << 3] + 0 * 3 * curT * curT * 1 - curT + curT * curT * curT * this.bytes[next * 6 << 3];
      maxT = curT;
      minT = maxT;
    }
    if (this.length <= cur * 6) {
    }
    // keyMode@17873
    if (keyMode(this, cur) == 1) {
      if (this.length <= cur * 6 + 4) {
      }
    }
    if (this.length <= next * 6) {
    }
    // keyMode@17873
    if (keyMode(this, next) == 1) {
      if (this.length <= next * 6 + 2) {
      }
    }
    if (this.length <= cur * 6) {
    }
    if (this.length <= next * 6) {
    }
    var x0 = 1 - minT * 1 - minT * 1 - minT * this.bytes[cur * 6 << 3] + this.bytes[cur * 6 << 3] + 0 * 3 * minT * 1 - minT * 1 - minT + this.bytes[next * 6 << 3] + 0 * 3 * minT * minT * 1 - minT + minT * minT * minT * this.bytes[next * 6 << 3];
    if (this.length <= cur * 6) {
    }
    // keyMode@17873
    if (keyMode(this, cur) == 1) {
      if (this.length <= cur * 6 + 4) {
      }
    }
    if (this.length <= next * 6) {
    }
    // keyMode@17873
    if (keyMode(this, next) == 1) {
      if (this.length <= next * 6 + 2) {
      }
    }
    if (this.length <= cur * 6) {
    }
    if (this.length <= next * 6) {
    }
    var x1 = 1 - maxT * 1 - maxT * 1 - maxT * this.bytes[cur * 6 << 3] + this.bytes[cur * 6 << 3] + 0 * 3 * maxT * 1 - maxT * 1 - maxT + this.bytes[next * 6 << 3] + 0 * 3 * maxT * maxT * 1 - maxT + maxT * maxT * maxT * this.bytes[next * 6 << 3];
    var dx = x1 - x0;
    var xfactor = if (dx == 0) {
      0.5;
    } else {
      t - x0 / dx;
    };
    if (this.length <= cur * 6 + 1) {
    }
    // keyMode@17873
    if (keyMode(this, cur) == 1) {
      if (this.length <= cur * 6 + 5) {
      }
    }
    if (this.length <= next * 6 + 1) {
    }
    // keyMode@17873
    if (keyMode(this, next) == 1) {
      if (this.length <= next * 6 + 3) {
      }
    }
    if (this.length <= cur * 6 + 1) {
    }
    if (this.length <= next * 6 + 1) {
    }
    var y0 = 1 - minT * 1 - minT * 1 - minT * this.bytes[cur * 6 + 1 << 3] + this.bytes[cur * 6 + 1 << 3] + 0 * 3 * minT * 1 - minT * 1 - minT + this.bytes[next * 6 + 1 << 3] + 0 * 3 * minT * minT * 1 - minT + minT * minT * minT * this.bytes[next * 6 + 1 << 3];
    if (this.length <= cur * 6 + 1) {
    }
    // keyMode@17873
    if (keyMode(this, cur) == 1) {
      if (this.length <= cur * 6 + 5) {
      }
    }
    if (this.length <= next * 6 + 1) {
    }
    // keyMode@17873
    if (keyMode(this, next) == 1) {
      if (this.length <= next * 6 + 3) {
      }
    }
    if (this.length <= cur * 6 + 1) {
    }
    if (this.length <= next * 6 + 1) {
    }
    var y1 = 1 - maxT * 1 - maxT * 1 - maxT * this.bytes[cur * 6 + 1 << 3] + this.bytes[cur * 6 + 1 << 3] + 0 * 3 * maxT * 1 - maxT * 1 - maxT + this.bytes[next * 6 + 1 << 3] + 0 * 3 * maxT * maxT * 1 - maxT + maxT * maxT * maxT * this.bytes[next * 6 + 1 << 3];
    var y = y0 + y1 - y0 * xfactor;
    return y;
  }

  dynamic function bake(resolution: Int): cdb.BakedCurve {
    return new cdb.BakedCurve@3597(this, resolution);
  }
}

class cdb.BakedCurve {
  var width: Float;
  var offset: Float;
  var points: hl.types.ArrayBytes_Float;

  static function __constructor__(from: cdb.BakedCurve, resolution: hl.types.ArrayBytes_Float, _: Int) {
    var numKeys = from.length / 6;
    if (numKeys == 0) {
      this.width = 0;
      return;
    }
    if (from.length <= 0) {
    }
    this.offset = from.bytes[0 << 3];
    if (from.length <= numKeys - 1 * 6) {
    }
    this.width = from.bytes[numKeys - 1 * 6 << 3] - this.offset;
    // alloc_bytes@14396
    // allocF64@57
    this.points = allocF64(alloc_bytes(0), 0);
    while (resolution > 0) {
      var point = 0;
      point++;
      var t = point / reg9 - 1 * this.width;
      // eval@17872
      if (this.points.length <= point) {
        // __expand@196
        this.points.__expand(point);
      }
      this.points.bytes[point << 3] = eval(from, t + this.offset);
    }
  }

  function eval(_: Float): Float {
    if (this.width == 0) {
      return 0;
    }
    t = t - this.offset;
    var pointF = t / this.width * this.points.length - 1;
    // math_floor@619
    var point = math_floor(pointF);
    if (0 > point) {
      point = 0;
    }
    if (point > this.points.length - 2) {
      point = this.points.length - 2;
    }
    var blend = pointF - point;
    // max@394
    // min@393
    blend = min(this.width, max(0, blend));
    var a = if (this.points.length <= point) {
      0;
    } else {
      this.points.bytes[point << 3];
    };
    var b = if (this.points.length <= point + 1) {
      0;
    } else {
      this.points.bytes[point + 1 << 3];
    };
    return b - a * blend + a;
  }
}

class cdb._Types.$Guid_Impl_ extends hl.Class {
  var CHARS: <none>;
  var CVALUES: hl.types.ArrayBytes_Int;

  dynamic function toInt(): other {
    if (this == null) {
      return 0;
    }
    var k = 0;
    var tot = 0;
    while (13 > 0) {
      var i = 0;
      i++;
      if (i != 4) {
      }
      if (i == 9) {
        continue;
      }
      // charCodeAt@3
      if (cdb._Types.$Guid_Impl_.CVALUES.length <= this.charCodeAt(i)) {
        var v = 0;
      }
      v = cdb._Types.$Guid_Impl_.CVALUES.bytes[v << 2];
      if (0 > v) {
        // thrown@23
        throw thrown("assert")
      }
      reg14++;
      tot = tot || v << 60 - k * 6;
    }
    return tot;
  }

  dynamic function _hx_new(): <none> {
    return s;
  }

  dynamic function ofInt(): <none> {
    if (v == 0) {
      // _hx_new@17881
      return _hx_new(null);
    }
    var str = "";
    v = v;
    while (11 > 0) {
      var i = 0;
      i++;
      if (i != 4) {
      }
      if (i == 8) {
        // __add__@21
        str = str + "-";
      }
      // charAt@2
      // __add__@21
      str = str + cdb._Types.$Guid_Impl_.CHARS.charAt(v >> 60 - i * 6 && 63);
    }
    // _hx_new@17881
    return _hx_new(str);
  }
}

class cdb._Types.$ArrayRead_Impl_ extends hl.Class {

  dynamic function _hx_new(): hl.types.ArrayDyn {
    return a;
  }

  dynamic function iterator(): cdb._Types.ArrayIterator {
    return new cdb._Types.ArrayIterator@8745(this);
  }

  dynamic function castArray(): hl.types.ArrayDyn {
    return this;
  }

  dynamic function toIterable(): other {
    return this;
  }

  dynamic function getIndex(v: Int): Dynamic {
    return this.array(v);
  }

  dynamic function get_length(): Int {
    // get_length@552
    return this.get_length();
  }

  dynamic function toArrayCopy(): hl.types.ArrayDyn {
    // copy@573
    return this.copy();
  }
}

class cdb._Types.ArrayIterator {
  var a: hl.types.ArrayDyn;
  var pos: Int;

  static function __constructor__(a: cdb._Types.ArrayIterator, _: hl.types.ArrayDyn) {
    this.a = a;
    this.pos = 0;
  }

  function hasNext(): Bool {
    // get_length@552
    if (this.a.get_length() > this.pos) {
    }
    return false;
  }

  function next(): Dynamic {
    reg3++;
    this.pos = reg3;
    return this.a.array(this.pos);
  }
}

class cdb._Types.$Flags_Impl_ extends hl.Class {

  dynamic function set(t: Dynamic) {}

  dynamic function has(t: Dynamic): Bool {
    if (this && 1 << t != 0) {
    }
    return false;
  }

  dynamic function iterator(): cdb._Types.FlagsIterator {
    return new cdb._Types.FlagsIterator@8750(this);
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function unset(t: Dynamic) {}

  dynamic function _hx_new(): Int {
    return x;
  }
}

class cdb._Types.FlagsIterator {
  var flags: Int;
  var k: Int;

  static function __constructor__(flags: cdb._Types.FlagsIterator, _: Int) {
    this.flags = flags;
    this.k = 0;
  }

  function hasNext(): Bool {
    if (1 << this.k <= this.flags) {
    }
    return false;
  }

  function next(): Dynamic {
    while (this.flags && 1 << this.k == 0) {
      this.k++;
      this.k = this.k;
    }
    reg2++;
    this.k = reg2;
    return this.k;
  }
}

class cdb._Types.$Layer_Impl_ extends hl.Class {

  dynamic function decode(all: hl.types.ArrayDyn): hl.types.ArrayDyn {
    // decodeString@17821
    var k = decodeString(this);
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (k.length > 0) {
      var i = 0;
      i++;
      // get@351
      // push@559
    }
    return alloc(<none>(alloc_array([missing expr], 0)), true);
  }

  dynamic function _hx_new(): <none> {
    return x;
  }

  dynamic function encode(compress: Bool): <none> {
    // alloc@350
    var b = alloc(a.length);
    while (a.length > 0) {
      var i = 0;
      i++;
      if (a.length <= i) {
      }
      // set@352
      b.set(i, a.bytes[i << 2]);
    }
    // encodeBytes@17826
    return encodeBytes(b, compress);
  }
}

class cdb._Types.$TileLayerData_Impl_ extends hl.Class {

  dynamic function encode(compress: Bool): <none> {
    // alloc@350
    var b = alloc(a.length * 2);
    while (a.length > 0) {
      var i = 0;
      i++;
      if (a.length <= i) {
        var v = 0;
      }
      v = a.bytes[i << 2];
      // set@352
      b.set(i << 1, v && 255);
      // set@352
      b.set(i << 1 + 1, v >> 8 && 255);
    }
    // encodeBytes@17826
    // _hx_new@17858
    return _hx_new(encodeBytes(b, compress));
  }

  dynamic function _hx_new(): <none> {
    return v;
  }

  dynamic function decode(): hl.types.ArrayBytes_Int {
    // decodeString@17821
    var k = decodeString(this);
    // alloc_bytes@14396
    // allocI32@53
    while (k.length >> 1 > 0) {
      var i = 0;
      i++;
      // get@351
      // get@351
      // push@302
    }
    return allocI32(alloc_bytes(0), 0);
  }
}

class cdb._Types.$LevelPropsAccess_Impl_ extends hl.Class {

  dynamic function getLayer(name: <none>): other {
    if (this != null) {
    }
    if (this.layers == null) {
      return null;
    }
    while (this.layers.length > 0) {
      if (this.layers.length <= 0) {
        var l = null;
      }
      l = this.layers.array[0];
      0++;
      if (l.l == name) {
        return l.p;
      }
    }
    return null;
  }

  dynamic function get_tileSize(): Int {
    return this.tileSize;
  }

  dynamic function getTileset(i: cdb.Index, name: <none>): other {
    // field@15987
    return field(i.sheet.props.level.tileSets, name);
  }
}

class cdb._Types.$Gradient_Impl_ extends hl.Class {

  dynamic function _hx_new(): other {
    return g;
  }

  dynamic function generate(count: Int): hl.types.ArrayBytes_Int {
    var r0 = 0;
    var g0 = 0;
    var b0 = 0;
    var a0 = 0;
    var r1 = 0;
    var g1 = 0;
    var b1 = 0;
    var a1 = 0;
    var currentStop = 0;
    if (this.positions.length <= currentStop) {
    }
    var stop0 = if (this.positions.bytes[currentStop << 3] != null) {
      this.positions.bytes[currentStop << 3];
    } else {
      0;
    };
    var c = if (this.colors.length <= currentStop) {
      0;
    } else {
      this.colors.bytes[currentStop << 2];
    };
    a1 = c >> 24 && 255 / 255;
    a0 = a1;
    r1 = c >> 16 && 255 / 255;
    r0 = r1;
    g1 = c >> 8 && 255 / 255;
    g0 = g1;
    b1 = c && 255 / 255;
    b0 = b1;
    var stop1 = stop0;
    // alloc_bytes@14396
    // allocI32@53
    var outColors = allocI32(alloc_bytes(0), 0);
    while (count > 0) {
      var current = 0;
      current++;
      var currentPos = current / reg19 - 1;
      stop0 = stop1;
      a0 = a1;
      r0 = r1;
      g0 = g1;
      b0 = b1;
      currentStop++;
      if (this.positions.length > currentStop) {
        if (this.positions.length <= currentStop) {
        }
        stop1 = this.positions.bytes[currentStop << 3];
        if (this.colors.length <= currentStop) {
          c = 0;
        }
        c = this.colors.bytes[currentStop << 2];
        a1 = c >> 24 && 255 / 255;
        r1 = c >> 16 && 255 / 255;
        g1 = c >> 8 && 255 / 255;
        b1 = c && 255 / 255;
      }
      stop1 = 1;
      var r = r0;
      var b = b0;
      var g = g0;
      var a = a0;
      var blend = currentPos - stop0 / stop1 - stop0;
      // max@394
      // min@393
      blend = min(max(0, blend), 1);
      // max@394
      // min@393
      r = min(max(0, r1 - r * blend + r), 1);
      // max@394
      // min@393
      g = min(max(0, g1 - g * blend + g), 1);
      // max@394
      // min@393
      b = min(max(0, b1 - b * blend + b), 1);
      // max@394
      // min@393
      a = min(max(0, a1 - a * blend + a), 1);
      // math_round@16697
      // math_round@16697
      // math_round@16697
      // math_round@16697
      var cInt = math_round(a * 255) << 24 || math_round(r * 255) << 16 || math_round(g * 255) << 8 || math_round(b * 255);
      // push@302
    }
    return outColors;
  }

  dynamic function get_data(): other {
    return this;
  }
}

class cdb._Types.$GuidInt_Impl_ extends hl.Class {

  dynamic function toGuid(): <none> {
    // ofInt@17882
    return ofInt(this);
  }
}

class cdb._Types.$GuidMap_Impl_ extends hl.Class {

  dynamic function _hx_new(): haxe.ds.Int64Map {
    return new haxe.ds.Int64Map@156();
  }

  dynamic function get(key: other): Dynamic {
    // get@595
    return this.get(key);
  }

  dynamic function keys(): other {
    // keys@598
    return this.keys();
  }

  dynamic function set(key: other, value: Dynamic) {
    // set@594
    this.set(key, value);
  }
}

static function <none>(): hl.types.ArrayBytes_Int {
  // alloc_bytes@14396
  // allocI32@53
  while (128 > 0) {
    var i = 0;
    i++;
    // fromCharCode@15
    // indexOf@5
    // push@302
  }
  return allocI32(alloc_bytes(0), 0);
}

