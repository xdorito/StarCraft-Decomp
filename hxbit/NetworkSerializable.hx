// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.NetworkSerializer extends hxbit.Serializer {
  var hasError: Bool;
  var enableChecks: Bool;
  var errorPropId: Int;
  var currentTarget: other;
  var cachedVisibility: other;
  var host: hxbit.NetworkHost;
  var defaultVisibilityMask: Int;
  static var GROUPS: hl.types.ArrayObj;
  static var GROUP_BITS: Int;
  static var BITS_CACHE: hl.types.ArrayObj;

  static function onUnboundObject(ns: other) {
    // string@388
    // __add__@21
    // __add__@21
    // thrown@23
    throw thrown("Can't send unbound object " + string(ns) + " over network")
  }

  static function __constructor__(host: hxbit.NetworkSerializer, _: hxbit.NetworkHost) {
    this.defaultVisibilityMask = 0;
    this.errorPropId = -1;
    this.enableChecks = true;
    this.hasError = false;
    // __constructor__@5233
    __constructor__(this);
    this.host = host;
    this.forSave = false;
  }

  function get_error(): Bool {
    if (!this.hasError) {
      return false;
    }
    this.hasError = false;
    return true;
  }

  function evalVisibility(_: other): Int {
    if (this.currentTarget == null) {
      return this.defaultVisibilityMask;
    }
    // hi64get@14398
    var v = hi64get(this.cachedVisibility, ns.__uid);
    if (v != null) {
      var mask = ns.__dirtyVisibilityGroups;
      if (mask == 0) {
        return v;
      }
      var bits = v && v ^ -1;
    } else {
      bits = 0;
      mask = -1;
    }
    var groups = hxbit.$NetworkSerializer.GROUPS;
    while (groups.length > 0) {
      var i = 0;
      i++;
      if (mask && 1 << i != 0) {
        if (groups.length <= i) {
        }
        if (ns.evalVisibility(groups.array[i], this.currentTarget)) {
          bits = bits || 1 << i;
        }
      }
    }
    if (v != null) {
    }
    if (v != bits) {
      if (bits >> hxbit.$NetworkSerializer.GROUP_BITS == 0) {
        if (hxbit.$NetworkSerializer.BITS_CACHE.length <= bits) {
        }
      }
      // hi64set@16671
      hi64set(this.cachedVisibility, ns.__uid, bits);
    }
    return reg11;
  }

  function addAnyRef(_: other) {
    // isOfType@387
    if (isOfType(s, hxbit.$NetworkNoReplication)) {
      s = null;
    }
    // addAnyRef@5156
    this.addAnyRef(s);
  }

  function addKnownRef(_: other) {
    // isOfType@387
    if (isOfType(s, hxbit.$NetworkNoReplication)) {
      s = null;
    }
    // addKnownRef@5157
    this.addKnownRef(s);
  }

  function onNewObject(_: other) {
    // onNewObject@5276
    this.host.onNewObject(i);
  }

  function onAddNewObject(_: other) {
    // onAddNewObject@5273
    this.host.onAddNewObject(i);
  }

  function addObjRef(_: other) {
    if (!this.enableChecks) {
      // addObjRef@5150
      this.addObjRef(s);
      return;
    }
    if (this.out.pos + 8 > this.out.size) {
      // __expand@5199
      this.out.__expand(0);
    }
    this.out.b[this.out.pos] = s.__uid;
    this.out.b[this.out.pos + 4] = s.__uid >> 32;
    this.out.pos = this.out.pos + 8;
    // check@14
    var ns = if (hxbit.$NetworkSerializable.check(s)) {
      s;
    } else {
      null;
    };
    if (ns != null) {
      if (ns.__host == null) {
        if (ns.get_enableAutoReplication()) {
          ns.__next = null;
          ns.__host = this.host;
        } else {
          var prev = this.out;
          this.out = new haxe.io.BytesBuffer@814();
          hxbit.$NetworkSerializer.onUnboundObject(ns);
          if (ns.get_enableAutoReplication()) {
            this.out = prev;
            ns.__next = null;
            ns.__host = this.host;
          } else {
            // thrown@23
            throw thrown("assert")
          }
        }
      }
    }
    // hi64exists@17629
    // addBool@5126
    this.addBool(hi64exists(this.refs, s.__uid));
  }

  function getObjRef(): other {
    if (!this.enableChecks) {
      // getObjRef@5151
      return this.getObjRef();
    }
    // getInt64@362
    var id = this.input.getInt64(this.inPos);
    this.inPos = this.inPos + 8;
    if (id == 0) {
      return 0;
    }
    reg5++;
    this.inPos = reg5;
    // get@351
    var b = if (this.input.get(this.inPos) != 0) {
      true;
    } else {
      false;
    };
    if (b) {
      // hi64exists@17629
      if (!hi64exists(this.refs, id)) {
        this.hasError = true;
        if (this.host == null) {
        }
        this.errorPropId = this.host.isSyncingProperty;
        return 0;
      }
    }
    return id;
  }
}

class hxbit.$NetworkSerializer extends hl.Class {
  var GROUPS: hl.types.ArrayObj;
  var GROUP_BITS: Int;
  var BITS_CACHE: hl.types.ArrayObj;

  dynamic function onUnboundObject() {
    // string@388
    // __add__@21
    // __add__@21
    // thrown@23
    throw thrown("Can't send unbound object " + string(ns) + " over network")
  }

  dynamic function __constructor__(_: hxbit.NetworkHost) {
    this.defaultVisibilityMask = 0;
    this.errorPropId = -1;
    this.enableChecks = true;
    this.hasError = false;
    // __constructor__@5233
    __constructor__(this);
    this.host = host;
    this.forSave = false;
  }
}

class hxbit.BaseProxy {
  var obj: other;
  var bit: Int;
  var : other;
  var : other;

  static function objToString(o: Dynamic): <none> {
    // fields@15986
    var fl = fields(o);
    // remove@74
    // remove@74
    // copy@78
    while (fl.copy().length > 0) {
      if (fl.copy().length <= 0) {
        var f = null;
      }
      f = fl.copy().array[0];
      0++;
      // startsWith@15800
      if (!startsWith(f, "__ref_")) {
        // field@15987
      }
      if (field(o, f) == null) {
        // remove@74
      }
    }
    // alloc_array@333
    // <none>@334
    while (fl.length > 0) {
      if (fl.length <= 0) {
        f = null;
      }
      f = fl.array[0];
      0++;
      // __add__@21
      // field@15987
      // string@388
      // __add__@21
      // push@64
    }
    // join@61
    // __add__@21
    // __add__@21
    return "{" + <none>(alloc_array([missing expr], 0)).join(",") + "}";
  }

  function networkSetBitCond(_: Int) {
    if (this.obj != null) {
    }
  }

  function mark() {
    if (this.obj != null) {
    }
  }

  function bindHost(bit: other, _: Int) {
    if (this.obj != null) {
      if (o == this.obj) {
      }
      if (bit != this.bit) {
        // thrown@23
        throw thrown("Binding proxy twice")
      }
    }
    this.obj = o;
    this.bit = bit;
  }

  function unbindHost() {
    this.obj = null;
  }
}

class hxbit.$BaseProxy extends hl.Class {

  dynamic function objToString(): <none> {
    // fields@15986
    var fl = fields(o);
    // remove@74
    // remove@74
    // copy@78
    while (fl.copy().length > 0) {
      if (fl.copy().length <= 0) {
        var f = null;
      }
      f = fl.copy().array[0];
      0++;
      // startsWith@15800
      if (!startsWith(f, "__ref_")) {
        // field@15987
      }
      if (field(o, f) == null) {
        // remove@74
      }
    }
    // alloc_array@333
    // <none>@334
    while (fl.length > 0) {
      if (fl.length <= 0) {
        f = null;
      }
      f = fl.array[0];
      0++;
      // __add__@21
      // field@15987
      // string@388
      // __add__@21
      // push@64
    }
    // join@61
    // __add__@21
    // __add__@21
    return "{" + <none>(alloc_array([missing expr], 0)).join(",") + "}";
  }
}

class hxbit._NetworkSerializable.$NetworkProperty_Impl_ extends hl.Class {

  dynamic function _hx_new(): Int {
    return x;
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function opOr(a: Int): Int {
    return this || a;
  }
}

static function <none>(): Int {
  if (16 > hxbit.$NetworkSerializer.GROUPS.length) {
    return hxbit.$NetworkSerializer.GROUPS.length;
  }
  return 16;
}

static function <none>(): hl.types.ArrayObj {
  // alloc_array@333
  // <none>@334
  while (1 << hxbit.$NetworkSerializer.GROUP_BITS > 0) {
    var i = 0;
    i++;
    // push@64
  }
  return <none>(alloc_array([missing expr], 0));
}

