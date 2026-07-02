// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hl.$Result extends hl.Class {

  dynamic function __constructor__(count: other, info: Int, _: Int) {
    this.t = t;
    this.count = count;
    this.info = info;
  }
}

class hl.$Profile extends hl.Class {
  var KINDS: hl.types.ArrayObj;
  var BUFSIZE: Int;
  var buf: hl.Bytes;

  dynamic function event(data: <none>) {
    if (data == null) {
    }
    if (data == null) {
    }
    // sys_profile_event@31245
    sys_profile_event(code, data.bytes, data.length << 1);
  }

  dynamic function get_globalBits(): Int {
    // track_get_bits@31241
    return track_get_bits(false);
  }

  dynamic function resolveSymbol(): <none> {
    var size = hl.$Profile.BUFSIZE;
    if (hl.$Profile.buf == null) {
      // alloc_bytes@25
      hl.$Profile.buf = alloc_bytes(hl.$Profile.BUFSIZE * 2);
    }
    // resolve_symbol@31243
    var bytes = resolve_symbol(s, hl.$Profile.buf, size);
    if (bytes == null) {
      return "<???>";
    }
    // sub@345
    return "<???>";
  }

  dynamic function dump(sortBySize: other, reset: other) {
    if (fileName == null) {
    }
    sortBySize = if (sortBySize == null) {
      false;
    } else {
      sortBySize;
    };
    reset = if (reset == null) {
      true;
    } else {
      reset;
    };
    var old = get_globalBits();
    // set_globalBits@31231
    // write@15994
    var f = write("track.dump", null);
    // getData@31229
    var data = getData(sortBySize, reset);
    var allocCount = 0;
    var allocSize = 0;
    var castCount = 0;
    var dynCount = 0;
    while (data.length > 0) {
      if (data.length <= 0) {
        var o = null;
      }
      o = data.array[0];
      0++;
      switch (o.kind.constructorIndex) {
        case 0:
          allocCount = allocCount + o.count;
          allocSize = allocSize + o.info;
        case 1:
          castCount = castCount + o.count;
        case 2:
          dynCount = dynCount + o.count;
      }
    }
    if (data.length == 0) {
      // writeString@476
      f.writeString("Nothing
", null);
    }
    if (allocCount > 0) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // writeString@476
      f.writeString(allocCount + " total allocs (" + allocSize + " bytes)
", null);
    }
    if (castCount > 0) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // writeString@476
      f.writeString(castCount + " total casts
", null);
    }
    if (dynCount > 0) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // writeString@476
      f.writeString(dynCount + " total dynamic accesses/calls
", null);
    }
    while (data.length > 0) {
      if (data.length <= 0) {
        o = null;
      }
      o = data.array[0];
      0++;
      // itos@24
      // __alloc__@16
      // __add__@21
      // lpad@2504
      var pcount = lpad("" + o.count, " ", 5);
      switch (o.kind.constructorIndex) {
        case 0:
          // __add__@21
          // __add__@21
          // string@388
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // writeString@476
          f.writeString("alloc    " + pcount + " " + string(o.t) + " (" + o.info + " bytes)
", null);
        case 1:
          // __add__@21
          // __add__@21
          // string@388
          // __add__@21
          // __add__@21
          // writeString@476
          f.writeString("cast     " + pcount + " " + string(o.t) + "
", null);
        case 2:
          // __add__@21
          // __add__@21
          // string@388
          // __add__@21
          // __add__@21
          // field_name@31240
          // string@388
          // __add__@21
          // __add__@21
          // writeString@476
          f.writeString("dynfield " + pcount + " " + string(o.t) + "." + string(field_name(o.info)) + "
", null);
        case 3:
          // __add__@21
          // __add__@21
          // string@388
          // __add__@21
          // __add__@21
          // field_name@31240
          // string@388
          // __add__@21
          // __add__@21
          // writeString@476
          f.writeString("dyncall  " + pcount + " " + string(o.t) + "." + string(field_name(o.info)) + "()
", null);
      }
      while (o.stack.length > 0) {
        if (o.stack.length <= 0) {
          var s = null;
        }
        s = o.stack.array[0];
        0++;
        // __add__@21
        // __add__@21
        // writeString@476
        f.writeString("				" + s + "
", null);
      }
    }
    // close@482
    f.close();
    // set_globalBits@31231
  }

  dynamic function set_globalBits(): Int {
    // track_set_bits@31242
    track_set_bits(v, false);
    return v;
  }

  dynamic function getData(reset: other): hl.types.ArrayObj {
    sortBySize = if (sortBySize == null) {
      false;
    } else {
      sortBySize;
    };
    reset = if (reset == null) {
      true;
    } else {
      reset;
    };
    var old = get_globalBits();
    // set_globalBits@31231
    if (hl.$Profile.buf == null) {
      // alloc_bytes@25
      hl.$Profile.buf = alloc_bytes(hl.$Profile.BUFSIZE * 2);
    }
    // track_lock@31234
    track_lock(true);
    var maxDepth = 0;
    // track_count@31235
    var count = track_count(maxDepth);
    // alloc_array@333
    var arr = alloc_array([missing expr], maxDepth);
    // alloc_array@333
    // <none>@334
    var out = <none>(alloc_array([missing expr], 0));
    if (hl.$Profile.KINDS == null) {
      // allEnums@16382
      hl.$Profile.KINDS = allEnums(hl.$TrackKind);
    }
    while (count > 0) {
      var i = 0;
      i++;
      count = 0;
      var info = 0;
      // track_entry@31236
      var k = track_entry(i, [missing expr], count, info, arr);
      if (count == 0) {
        continue;
      }
      var a = new hl.Result@25087([missing expr], count, info);
      if (hl.$Profile.KINDS.length <= k) {
      }
      a.kind = hl.$Profile.KINDS.array[k];
      // alloc_array@333
      // <none>@334
      while (arr.length > 0) {
        a = arr[0];
        0++;
        // resolveSymbol@31233
        // push@64
      }
      a.stack = <none>(alloc_array([missing expr], 0));
      // push@64
    }
    // closure capture
    <construct0>().0 = sortBySize;
    // closure : <none>@31237
    if ((a1: other, a2: hl.Result, _: hl.Result) -> {
      if (a2.kind != reg2.kind) {
        return a2.kind.constructorIndex - reg2.kind.constructorIndex;
      }
      if (a1.0) {
        if (a2.kind == [unknown enum variant]) {
          return reg2.info - a2.info;
        }
      }
      return reg2.count - a2.count;
    } == null) {
    } else {
      // closure : <none>@31238
    }
    // sort@68
    out.sort((a1: other, a2: hl.Result, _: hl.Result) -> {
      if (a2.kind != reg2.kind) {
        return a2.kind.constructorIndex - reg2.kind.constructorIndex;
      }
      if (a1.0) {
        if (a2.kind == [unknown enum variant]) {
          return reg2.info - a2.info;
        }
      }
      return reg2.count - a2.count;
    }.<none>);
    // track_lock@31234
    track_lock(false);
    if (reset) {
      track_reset();
    }
    // set_globalBits@31231
    return out;
  }
}

class hl.Result {
  var t: other;
  var kind: other;
  var count: Int;
  var info: Int;
  var stack: hl.types.ArrayObj;

  static function __constructor__(t: hl.Result, count: other, info: Int, _: Int) {
    this.t = t;
    this.count = count;
    this.info = info;
  }

  function toString(): <none> {
    // string@388
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    return string(this.t) + "(" + this.count + ")";
  }

  function __string(): hl.Bytes {
    // toString@31227
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class hl.Profile {
  static var KINDS: hl.types.ArrayObj;
  static var BUFSIZE: Int;
  static var buf: hl.Bytes;

  static function event(code: Int, data: <none>) {
    if (data == null) {
    }
    if (data == null) {
    }
    // sys_profile_event@31245
    sys_profile_event(code, data.bytes, data.length << 1);
  }

  static function get_globalBits(): Int {
    // track_get_bits@31241
    return track_get_bits(false);
  }

  static function resolveSymbol(s: other): <none> {
    var size = hl.$Profile.BUFSIZE;
    if (hl.$Profile.buf == null) {
      // alloc_bytes@25
      hl.$Profile.buf = alloc_bytes(hl.$Profile.BUFSIZE * 2);
    }
    // resolve_symbol@31243
    var bytes = resolve_symbol(s, hl.$Profile.buf, size);
    if (bytes == null) {
      return "<???>";
    }
    // sub@345
    return "<???>";
  }

  static function dump(fileName: <none>, sortBySize: other, reset: other) {
    if (fileName == null) {
    }
    sortBySize = if (sortBySize == null) {
      false;
    } else {
      sortBySize;
    };
    reset = if (reset == null) {
      true;
    } else {
      reset;
    };
    var old = get_globalBits();
    // set_globalBits@31231
    // write@15994
    var f = write("track.dump", null);
    // getData@31229
    var data = getData(sortBySize, reset);
    var allocCount = 0;
    var allocSize = 0;
    var castCount = 0;
    var dynCount = 0;
    while (data.length > 0) {
      if (data.length <= 0) {
        var o = null;
      }
      o = data.array[0];
      0++;
      switch (o.kind.constructorIndex) {
        case 0:
          allocCount = allocCount + o.count;
          allocSize = allocSize + o.info;
        case 1:
          castCount = castCount + o.count;
        case 2:
          dynCount = dynCount + o.count;
      }
    }
    if (data.length == 0) {
      // writeString@476
      f.writeString("Nothing
", null);
    }
    if (allocCount > 0) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // writeString@476
      f.writeString(allocCount + " total allocs (" + allocSize + " bytes)
", null);
    }
    if (castCount > 0) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // writeString@476
      f.writeString(castCount + " total casts
", null);
    }
    if (dynCount > 0) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // writeString@476
      f.writeString(dynCount + " total dynamic accesses/calls
", null);
    }
    while (data.length > 0) {
      if (data.length <= 0) {
        o = null;
      }
      o = data.array[0];
      0++;
      // itos@24
      // __alloc__@16
      // __add__@21
      // lpad@2504
      var pcount = lpad("" + o.count, " ", 5);
      switch (o.kind.constructorIndex) {
        case 0:
          // __add__@21
          // __add__@21
          // string@388
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // writeString@476
          f.writeString("alloc    " + pcount + " " + string(o.t) + " (" + o.info + " bytes)
", null);
        case 1:
          // __add__@21
          // __add__@21
          // string@388
          // __add__@21
          // __add__@21
          // writeString@476
          f.writeString("cast     " + pcount + " " + string(o.t) + "
", null);
        case 2:
          // __add__@21
          // __add__@21
          // string@388
          // __add__@21
          // __add__@21
          // field_name@31240
          // string@388
          // __add__@21
          // __add__@21
          // writeString@476
          f.writeString("dynfield " + pcount + " " + string(o.t) + "." + string(field_name(o.info)) + "
", null);
        case 3:
          // __add__@21
          // __add__@21
          // string@388
          // __add__@21
          // __add__@21
          // field_name@31240
          // string@388
          // __add__@21
          // __add__@21
          // writeString@476
          f.writeString("dyncall  " + pcount + " " + string(o.t) + "." + string(field_name(o.info)) + "()
", null);
      }
      while (o.stack.length > 0) {
        if (o.stack.length <= 0) {
          var s = null;
        }
        s = o.stack.array[0];
        0++;
        // __add__@21
        // __add__@21
        // writeString@476
        f.writeString("				" + s + "
", null);
      }
    }
    // close@482
    f.close();
    // set_globalBits@31231
  }

  static function set_globalBits(v: Int): Int {
    // track_set_bits@31242
    track_set_bits(v, false);
    return v;
  }

  static function getData(sortBySize: other, reset: other): hl.types.ArrayObj {
    sortBySize = if (sortBySize == null) {
      false;
    } else {
      sortBySize;
    };
    reset = if (reset == null) {
      true;
    } else {
      reset;
    };
    var old = get_globalBits();
    // set_globalBits@31231
    if (hl.$Profile.buf == null) {
      // alloc_bytes@25
      hl.$Profile.buf = alloc_bytes(hl.$Profile.BUFSIZE * 2);
    }
    // track_lock@31234
    track_lock(true);
    var maxDepth = 0;
    // track_count@31235
    var count = track_count(maxDepth);
    // alloc_array@333
    var arr = alloc_array([missing expr], maxDepth);
    // alloc_array@333
    // <none>@334
    var out = <none>(alloc_array([missing expr], 0));
    if (hl.$Profile.KINDS == null) {
      // allEnums@16382
      hl.$Profile.KINDS = allEnums(hl.$TrackKind);
    }
    while (count > 0) {
      var i = 0;
      i++;
      count = 0;
      var info = 0;
      // track_entry@31236
      var k = track_entry(i, [missing expr], count, info, arr);
      if (count == 0) {
        continue;
      }
      var a = new hl.Result@25087([missing expr], count, info);
      if (hl.$Profile.KINDS.length <= k) {
      }
      a.kind = hl.$Profile.KINDS.array[k];
      // alloc_array@333
      // <none>@334
      while (arr.length > 0) {
        a = arr[0];
        0++;
        // resolveSymbol@31233
        // push@64
      }
      a.stack = <none>(alloc_array([missing expr], 0));
      // push@64
    }
    // closure capture
    <construct0>().0 = sortBySize;
    // closure : <none>@31237
    if ((a1: other, a2: hl.Result, _: hl.Result) -> {
      if (a2.kind != reg2.kind) {
        return a2.kind.constructorIndex - reg2.kind.constructorIndex;
      }
      if (a1.0) {
        if (a2.kind == [unknown enum variant]) {
          return reg2.info - a2.info;
        }
      }
      return reg2.count - a2.count;
    } == null) {
    } else {
      // closure : <none>@31238
    }
    // sort@68
    out.sort((a1: other, a2: hl.Result, _: hl.Result) -> {
      if (a2.kind != reg2.kind) {
        return a2.kind.constructorIndex - reg2.kind.constructorIndex;
      }
      if (a1.0) {
        if (a2.kind == [unknown enum variant]) {
          return reg2.info - a2.info;
        }
      }
      return reg2.count - a2.count;
    }.<none>);
    // track_lock@31234
    track_lock(false);
    if (reset) {
      track_reset();
    }
    // set_globalBits@31231
    return out;
  }
}

static function <none>(a1: other, a2: hl.Result, _: hl.Result): Int {
  if (a2.kind != reg2.kind) {
    return a2.kind.constructorIndex - reg2.kind.constructorIndex;
  }
  if (a1.0) {
    if (a2.kind == [unknown enum variant]) {
      return reg2.info - a2.info;
    }
  }
  return reg2.count - a2.count;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

