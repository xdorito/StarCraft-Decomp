// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.NetworkHost {
  var isAuth: Bool;
  var rpcObject: other;
  var sendRate: Float;
  var totalSentBytes: Int;
  var syncingProperties: Bool;
  var autoPingTime: Float;
  var clientTimeout: Float;
  var fullSyncExtraTime: Float;
  var isDispatching: Bool;
  var isSyncingProperty: Int;
  var perPacketBytes: Int;
  var lastSentBytes: Int;
  var lastSentTime: Float;
  var currentTime: Float;
  var markHead: other;
  var registerHead: other;
  var ctx: hxbit.NetworkSerializer;
  var globalCtx: hxbit.NetworkSerializer;
  var pendingClients: hl.types.ArrayObj;
  var logger: Function;
  var stats: hxbit.NetworkStats;
  var rpcUID: Int;
  var rpcWaits: haxe.ds.IntMap;
  var targetClient: hxbit.NetworkClient;
  var rpcClientValue: hxbit.NetworkClient;
  var receivingClient: hxbit.NetworkClient;
  var aliveEvents: hl.types.ArrayObj;
  var clients: hl.types.ArrayObj;
  var self: hxbit.NetworkClient;
  var lateRegistration: Bool;
  var rootObject: other;
  var markInf: Int;
  static var SYNC: Int;
  static var REG: Int;
  static var UNREG: Int;
  static var FULLSYNC: Int;
  static var RPC: Int;
  static var RPC_WITH_RESULT: Int;
  static var RPC_RESULT: Int;
  static var MSG: Int;
  static var BMSG: Int;
  static var CANCEL_RPC: Int;
  static var VIS_RESET: Int;
  static var PONG: Int;
  static var PING_READY: Int;
  static var PING: Int;
  static var EOM: Int;
  static var __current: other;
  static var __SIGN: haxe.io.Bytes;
  static var VERSION: Int;
  static var VGROUPS: hl.types.ArrayObj;

  dynamic function onPong(_: hxbit.NetworkClient) {}

  dynamic function onMessageFlood(bytes: hxbit.NetworkClient, pos: haxe.io.Bytes, length: Int, _: Int) {}

  dynamic function onSync(bits1: other, bits2: Int, _: Int) {}

  dynamic function onInvalidSignature() {
    this.logError("Network signature mismatch", null);
  }

  dynamic function onUnregister(_: other) {}

  dynamic function onFullSync(_: other) {}

  dynamic function onMessage(msg: hxbit.NetworkClient, _: Dynamic) {}

  dynamic function logError(objectId: <none>, _: other) {
    if (objectId == null) {
    } else {
      if (objectId == null) {
      } else {
        // string@388
      }
      // __add__@21
      // __add__@21
    }
    // __add__@21
    // thrown@23
    throw thrown(msg + "(" + string(objectId) + ")")
  }

  static function enableReplication(o: other, b: Bool) {
    if (b) {
      if (o.__host != null) {
        return;
      }
      if (get_current() == null) {
        // thrown@23
        throw thrown("No NetworkHost defined")
      }
      // register@5277
      get_current().register(o);
    } else {
      if (o.__host == null) {
        return;
      }
      // unregister@5282
      o.__host.unregister(o);
    }
  }

  static function get_current(): hxbit.NetworkHost {
    // get_value@15807
    return get_value(hxbit.$NetworkHost.__current);
  }

  static function __constructor__(_: hxbit.NetworkHost) {
    if (this.logError == null) {
      // closure : logError@5251
      this.logError = this.logError;
    }
    if (this.onInvalidSignature == null) {
      // closure : onInvalidSignature@5252
      this.onInvalidSignature = this.onInvalidSignature;
    }
    if (this.onMessageFlood == null) {
      // closure : onMessageFlood@5253
      this.onMessageFlood = this.onMessageFlood;
    }
    if (this.onMessage == null) {
      // closure : onMessage@5254
      this.onMessage = this.onMessage;
    }
    if (this.onUnregister == null) {
      // closure : onUnregister@5255
      this.onUnregister = this.onUnregister;
    }
    if (this.onFullSync == null) {
      // closure : onFullSync@5256
      this.onFullSync = this.onFullSync;
    }
    if (this.onSync == null) {
      // closure : onSync@5257
      this.onSync = this.onSync;
    }
    if (this.onPong == null) {
      // closure : onPong@5258
      this.onPong = this.onPong;
    }
    this.markInf = 65537;
    this.lateRegistration = false;
    this.rpcWaits = new haxe.ds.IntMap@344();
    // random@386
    this.rpcUID = random(16777216);
    this.lastSentBytes = 0;
    this.perPacketBytes = 20;
    this.isSyncingProperty = -1;
    this.isDispatching = false;
    this.fullSyncExtraTime = 300;
    this.clientTimeout = 60;
    this.autoPingTime = 10;
    this.syncingProperties = false;
    this.totalSentBytes = 0;
    this.sendRate = 0;
    // set_current@5327
    this.isAuth = true;
    this.lastSentTime = sys_time();
    this.self = new hxbit.NetworkClient@835(this);
    // alloc_array@333
    // <none>@334
    this.clients = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.aliveEvents = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.pendingClients = <none>(alloc_array([missing expr], 0));
    // resetState@5243
    this.resetState();
  }

  static function set_current(v: hxbit.NetworkHost): hxbit.NetworkHost {
    // set_value@14402
    return v;
  }

  static function getSignature(): haxe.io.Bytes {
    if (hxbit.$NetworkHost.__SIGN != null) {
      return hxbit.$NetworkHost.__SIGN;
    }
    var s = new hxbit.Serializer@813();
    var CLASSES = hxbit.$Serializer.CLASSES;
    var CLIDS = hxbit.$Serializer.CLIDS;
    // begin@5112
    s.begin();
    // addInt@5121
    s.addInt(CLASSES.length);
    while (CLASSES.length > 0) {
      var i = 0;
      i++;
      if (CLIDS.length <= i) {
      }
      // addInt@5121
      s.addInt(CLIDS.bytes[i << 2]);
      if (CLASSES.length <= i) {
      }
      // createEmptyInstance@16346
      var inst = createEmptyInstance(CLASSES.array[i]);
      // get_checkSum@5203
      // addInt32@5122
      s.addInt32(inst.getSerializeSchema(null).get_checkSum());
      // check@14
      if (hxbit.$NetworkSerializable.check(inst)) {
        var ns = inst;
      }
      ns = null;
      if (ns != null) {
        // get_checkSum@5203
        // addInt32@5122
        s.addInt32(ns.getRPCSchema().get_checkSum());
      }
    }
    if (hxbit.$NetworkHost.VERSION > 0) {
      // addInt@5121
      s.addInt(hxbit.$NetworkHost.VERSION);
    }
    // end@5113
    // make@498
    hxbit.$NetworkHost.__SIGN = make(s.end());
    return make(s.end());
  }

  function get_checkEOM(): Bool {
    return true;
  }

  function set_targetClient(_: hxbit.NetworkClient): hxbit.NetworkClient {
    if (n == null) {
      if (this.isAuth) {
      }
    }
    this.ctx = n.ctx;
    this.targetClient = n;
    return n;
  }

  function dispose() {
    if (get_current() == this) {
      // set_current@5327
    }
  }

  function isConnected(_: other): Bool {
    // resolveClient@5241
    if (this.resolveClient(owner) != null) {
    }
    return false;
  }

  function resolveClient(_: other): hxbit.NetworkClient {
    if (this.self.ownerObject == owner) {
      return this.self;
    }
    while (this.clients.length > 0) {
      if (this.clients.length <= 0) {
        var c = null;
      }
      c = this.clients.array[0];
      0++;
      if (c.ownerObject == owner) {
        return c;
      }
    }
    return null;
  }

  function matchClient(from: other, _: other): Bool {
    // resolveClient@5241
    if (this.resolveClient(obj) != null) {
    }
    if (null == from) {
    }
    return false;
  }

  function resetState() {
    resetCounters();
    this.ctx = new hxbit.NetworkSerializer@834(this);
    // alloc_array@333
    // <none>@334
    this.ctx.newObjects = <none>(alloc_array([missing expr], 0));
    // begin@5112
    this.ctx.begin();
    this.globalCtx = this.ctx;
    this.ctx = null;
  }

  function saveState(): haxe.io.Bytes {
    var s = new hxbit.Serializer@813();
    // beginSave@5164
    s.beginSave();
    // alloc_array@333
    // <none>@334
    // hi64values@16680
    while (reg10.length > 0) {
      reg12++;
      var r = hi64values(this.ctx.refs)[0];
      // push@64
    }
    var refs = <none>(alloc_array([missing expr], 0));
    // closure : sortByUID@5228
    if ((o1: other, o2: other) -> {
      if (o1.__uid == o2.__uid) {
        return 0;
      }
      if (o1.__uid > o2.__uid) {
        return 1;
      }
      return -1;
    } == null) {
    } else {
      // closure : <none>@19263
    }
    // sort@68
    refs.sort((o1: other, o2: other) -> {
      if (o1.__uid == o2.__uid) {
        return 0;
      }
      if (o1.__uid > o2.__uid) {
        return 1;
      }
      return -1;
    }.<none>);
    while (refs.length > 0) {
      if (refs.length <= 0) {
        r = null;
      }
      r = refs.array[0];
      0++;
      // hi64exists@17629
      if (!hi64exists(s.refs, r.__uid)) {
        s.out(r);
      }
    }
    s.out(null);
    // endSave@5165
    return s.endSave(null);
  }

  function loadSave(_: haxe.io.Bytes) {
    this.ctx.enableChecks = false;
    this.ctx.refs = hi64alloc();
    // alloc_array@333
    // <none>@334
    this.ctx.newObjects = <none>(alloc_array([missing expr], 0));
    // beginLoad@5166
    this.ctx.beginLoad(bytes, null);
    while (true) {
      // getAnyRef@5161
      var v = this.ctx.getAnyRef();
      if (v == null) {
        break;
      }
    }
    // endLoad@5167
    this.ctx.endLoad();
    this.ctx.enableChecks = true;
  }

  function checkWrite(vid: other, _: Int): Bool {
    if (!this.isAuth) {
      if (!o.networkAllow(3, vid, this.self.ownerObject)) {
        var fieldName = o.networkGetName(vid, false);
        // __add__@21
        // __add__@21
        this.logError("Setting the property " + fieldName + " on a not allowed object", o.__uid);
        return false;
      }
    }
    return true;
  }

  function checkSyncingProperty(_: Int): Bool {
    if (this.isSyncingProperty == b) {
      this.isSyncingProperty = -1;
      return false;
    }
    return true;
  }

  function mark(_: other): Bool {
    if (this.markHead == null) {
    }
    reg2.__next = this.markHead;
    this.markHead = reg2;
    return true;
  }

  function get_rpcClient(): hxbit.NetworkClient {
    if (this.rpcClientValue == null) {
      return this.self;
    }
    return this.rpcClientValue;
  }

  function ping(_: other) {
    ready = if (ready == null) {
      false;
    } else {
      ready;
    };
    while (this.clients.length > 0) {
      if (this.clients.length <= 0) {
        var c = null;
      }
      c = this.clients.array[0];
      0++;
      if (c == null) {
        if (this.isAuth) {
        }
      }
      this.ctx = c.ctx;
      this.targetClient = c;
      if (ready) {
      }
      // addByte@5118
      this.ctx.addByte(254);
      // addByte@5118
      this.ctx.addByte(255);
      if (!this.isAuth) {
        // flushSend@5284
        this.flushSend();
      }
      if (null == null) {
        if (this.isAuth) {
        }
      }
      this.ctx = null.ctx;
      this.targetClient = null;
    }
  }

  function sendMessage(to: Dynamic, _: hxbit.NetworkClient) {
    this.flushProps();
    var prev = this.targetClient;
    if (to == null) {
      if (this.isAuth) {
      }
    }
    this.ctx = to.ctx;
    this.targetClient = to;
    // isOfType@387
    if (isOfType(msg, haxe.io.$Bytes)) {
      // addByte@5118
      this.ctx.addByte(9);
      // addBytes@5140
      this.ctx.addBytes(msg);
    } else {
      // addByte@5118
      this.ctx.addByte(8);
      // run@15990
      // addString@5139
      this.ctx.addString(run(msg));
    }
    // addByte@5118
    this.ctx.addByte(255);
    if (!this.isAuth) {
      // flushSend@5284
      this.flushSend();
    }
    if (prev == null) {
      if (this.isAuth) {
      }
    }
    this.ctx = prev.ctx;
    this.targetClient = prev;
  }

  function targetRPC(id: other, onResult: Int, serialize: Function, client: Function, _: hxbit.NetworkClient) {
    if (client == null) {
      if (this.isAuth) {
      }
    }
    this.ctx = client.ctx;
    this.targetClient = client;
    // beginRPC@5263
    var rpcPosition = beginRPC(this, this.ctx, o, id, onResult);
    if (0 > rpcPosition) {
      return;
    }
    serialize(this.ctx);
    // endRPC@5264
    this.endRPC(this.ctx, rpcPosition);
    if (!this.isAuth) {
      // flushSend@5284
      this.flushSend();
    }
  }

  function doRPC(id: other, onResult: Int, serialize: Function, _: Function) {
    while (this.clients.length > 0) {
      if (this.clients.length <= 0) {
        var c = null;
      }
      c = this.clients.array[0];
      0++;
      var ctx = c.ctx;
      if (this.targetClient != null) {
        if (this.targetClient != c) {
          continue;
        }
      }
      // beginRPC@5263
      var rpcPosition = beginRPC(this, ctx, o, id, onResult);
      if (0 > rpcPosition) {
        continue;
      }
      serialize(ctx);
      // endRPC@5264
      this.endRPC(ctx, rpcPosition);
    }
  }

  function beforeRPC(id: other, _: Int) {
    this.flushProps();
    if (this.logger != null) {
      // objStr@5267
      // __add__@21
      // __add__@21
      // __add__@21
      this.logger("RPC > " + this.objStr(o) + " " + o.networkGetName(id, true));
    }
  }

  function beginRPC(o: hxbit.NetworkSerializer, id: other, onResult: Int, _: Function): Int {
    // hi64get@14398
    if (hi64get(ctx.refs, o.__uid) == null) {
      if (this.isAuth) {
        return -1;
      }
      // thrown@23
      throw thrown("Can't call RPC on an object not previously transferred")
    }
    if (onResult != null) {
      reg13++;
      this.rpcUID = reg13;
      id = this.rpcUID;
      // addByte@5118
      ctx.addByte(6);
      // addInt@5121
      ctx.addInt(id);
      // set@2579
      this.rpcWaits.set(id, onResult);
    } else {
      // addByte@5118
      ctx.addByte(5);
    }
    if (ctx.out.pos + 8 > ctx.out.size) {
      // __expand@5199
      ctx.out.__expand(0);
    }
    ctx.out.b[ctx.out.pos] = o.__uid;
    ctx.out.b[ctx.out.pos + 4] = o.__uid >> 32;
    ctx.out.pos = ctx.out.pos + 8;
    var position = ctx.out.pos;
    // addInt32@5122
    ctx.addInt32(-1);
    // addByte@5118
    ctx.addByte(id);
    if (this.stats != null) {
      // beginRPC@5321
    }
    return position;
  }

  function endRPC(position: hxbit.NetworkSerializer, _: Int) {
    var size = ctx.out.pos - position;
    if (0 <= position) {
      ctx.out.b[position] = size - 5;
    }
    if (this.stats != null) {
      // endRPC@5322
      this.stats.endRPC(size);
    }
    // addByte@5118
    ctx.addByte(255);
  }

  function fullSync(_: hxbit.NetworkClient) {
    // remove@74
    if (!this.pendingClients.remove(c)) {
      return;
    }
    this.flushProps();
    var maxSeq = 4096;
    var seq = this.clients.length + 1;
    var start = seq;
    while (true) {
      var found = false;
      while (this.clients.length > 0) {
        if (this.clients.length <= 0) {
          c = null;
        }
        c = this.clients.array[0];
        0++;
        if (c.seqID == start) {
          found = true;
          break;
        }
      }
      if (!found) {
        break;
      }
      start++;
      if (start == maxSeq) {
        seq = 1;
      }
      if (seq == start) {
        c.processID();
        this.logError("Out of sequence number", null);
        return;
      }
    }
    if (c == null) {
      if (this.isAuth) {
      }
    }
    this.ctx = c.ctx;
    this.targetClient = c;
    c.seqID = seq;
    // push@64
    var refs = this.ctx.refs;
    this.ctx.enableChecks = false;
    // begin@5112
    this.ctx.begin();
    // addByte@5118
    this.ctx.addByte(4);
    // addInt@5121
    this.ctx.addInt(c.seqID);
    // addBytes@5140
    this.ctx.addBytes(getSignature());
    // alloc_array@333
    // <none>@334
    // hi64values@16680
    while (reg25.length > 0) {
      reg12++;
      var o = hi64values(refs)[0];
      if (o != null) {
        // push@64
      }
    }
    var objs = <none>(alloc_array([missing expr], 0));
    // closure : sortByUID@5228
    if ((o1: other, o2: other) -> {
      if (o1.__uid == o2.__uid) {
        return 0;
      }
      if (o1.__uid > o2.__uid) {
        return 1;
      }
      return -1;
    } == null) {
    } else {
      // closure : <none>@19263
    }
    // sort@68
    objs.sort((o1: other, o2: other) -> {
      if (o1.__uid == o2.__uid) {
        return 0;
      }
      if (o1.__uid > o2.__uid) {
        return 1;
      }
      return -1;
    }.<none>);
    while (objs.length > 0) {
      if (objs.length <= 0) {
        o = null;
      }
      o = objs.array[0];
      0++;
      // addAnyRef@5304
      this.ctx.addAnyRef(o);
    }
    if (this.rootObject != null) {
      // addAnyRef@5304
      this.ctx.addAnyRef(this.rootObject);
    }
    // addAnyRef@5304
    this.ctx.addAnyRef(null);
    // addByte@5118
    this.ctx.addByte(255);
    this.ctx.enableChecks = true;
    if (!this.isAuth) {
      // flushSend@5284
      this.flushSend();
    }
    if (null == null) {
      if (this.isAuth) {
      }
    }
    this.ctx = null.ctx;
    this.targetClient = null;
    c.lastMessage = sys_time() + this.fullSyncExtraTime;
  }

  function defaultLogger(_: Function) {
    var t0 = sys_time();
    // closure capture
    <construct0>().0 = filter;
    // closure capture
    <construct0>().1 = t0;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@36082
    // setLogger@5271
    this.setLogger((str: other, _: <none>) -> {
      if (str.0 != null) {
        if (!str.0(reg1)) {
          return;
        }
      }
      if (str.2.isAuth) {
      }
      // __add__@21
      str = "[C] " + reg1;
      // ftos@618
      // __alloc__@16
      // __add__@21
      // __add__@21
      str = __alloc__(ftos(sys_time() - str.1 * 100 / 100, sys_time() - str.1 * 100), sys_time() - str.1 * 100) + " " + str;
      // println@454
      println(str);
    });
  }

  function objStr(_: other): <none> {
    // string@388
    // __add__@21
    // hex@16273
    // __add__@21
    // hex@16273
    // __add__@21
    return string(o) + "#" + hex(o.__uid >> 32, null) + hex(o.__uid, 8);
  }

  function addAliveEvent(_: Function) {
    // push@64
  }

  function isAliveComplete(): Bool {
    if (this.ctx.newObjects.length == 0) {
    }
    if (this.aliveEvents.length == 0) {
    }
    return false;
  }

  function makeAlive() {
    var objs = this.globalCtx.newObjects;
    if (objs.length == 0) {
      return;
    }
    // closure : sortByUIDDesc@5229
    if ((o1: other, o2: other) -> {
      if (o1.__uid == o2.__uid) {
        return 0;
      }
      if (o1.__uid > o2.__uid) {
        return -1;
      }
      return 1;
    } == null) {
    } else {
      // closure : <none>@19263
    }
    // sort@68
    objs.sort((o1: other, o2: other) -> {
      if (o1.__uid == o2.__uid) {
        return 0;
      }
      if (o1.__uid > o2.__uid) {
        return -1;
      }
      return 1;
    }.<none>);
    while (objs.length > 0) {
      if (objs.length <= 0) {
        var o = null;
      }
      o = objs.array[0];
      0++;
      // check@14
      if (hxbit.$NetworkSerializable.check(o)) {
        var n = o;
      }
      n = null;
      if (n == null) {
        continue;
      }
      n.__host = this;
    }
    while (true) {
      // pop@63
      o = objs.pop();
      if (o == null) {
        break;
      }
      // check@14
      if (hxbit.$NetworkSerializable.check(o)) {
        n = o;
      }
      n = null;
      if (n == null) {
        continue;
      }
    }
    while (this.aliveEvents.length > 0) {
      // shift@66
      this.aliveEvents.shift()();
    }
  }

  function setLogger(_: Function) {
    this.logger = log;
  }

  function setStats(_: hxbit.NetworkStats) {
    this.stats = stats;
  }

  function onAddNewObject(_: other) {}

  function partialFlush() {
    this.flushProps();
  }

  function dispatchClients(_: Function) {
    this.flushProps();
    var old = this.targetClient;
    var newRefs = null;
    this.isDispatching = true;
    while (this.clients.length > 0) {
      if (this.clients.length <= 0) {
        var c = null;
      }
      c = this.clients.array[0];
      var i = 0;
      i++;
      callb(c);
    }
    this.isDispatching = false;
    if (old == null) {
      if (this.isAuth) {
      }
    }
    this.ctx = old.ctx;
    this.targetClient = old;
  }

  function onNewObject(_: other) {
    var client = this.receivingClient;
    if (client == null) {
      return;
    }
    // check@14
    var ns = if (hxbit.$NetworkSerializable.check(o)) {
      o;
    } else {
      null;
    };
    if (!this.isAuth) {
      if (ns != null) {
        ns.__host = this;
      }
      // hi64set@16671
      hi64set(client.ctx.refs, o.__uid, o);
      return;
    }
    if (ns != null) {
      if (!ns.networkAllow(4, 0, client.ownerObject)) {
        // hi64remove@16685
        // string@388
        // __add__@21
        this.logError("Client registering unallowed object " + string(o), o.__uid);
        return;
      }
    }
    if (ns != null) {
      ns.__host = this;
    }
    // hi64set@16671
    hi64set(this.globalCtx.refs, o.__uid, o);
    while (this.clients.length > 0) {
      if (this.clients.length <= 0) {
        var c = null;
      }
      c = this.clients.array[0];
      0++;
      if (c != client) {
        var ctx = c.ctx;
        // addByte@5118
        ctx.addByte(2);
        // addAnyRef@5304
        ctx.addAnyRef(o);
        // addByte@5118
        ctx.addByte(255);
      }
    }
  }

  function register(_: other) {
    o.__host = this;
    // hi64get@14398
    var o2 = hi64get(this.globalCtx.refs, o.__uid);
    if (o2 != null) {
      if (o2 != o) {
        this.logError("Register conflict between objects", o.__uid);
      }
      return;
    }
    if (!this.isAuth) {
      if (!o.networkAllow(4, 0, this.self.ownerObject)) {
        // string@388
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("Can't register " + string(o) + " without ownership")
      }
    }
    if (this.lateRegistration) {
      if (this.registerHead == null) {
        o.__next = o;
        this.registerHead = o;
      } else {
        o.__next = this.registerHead;
        this.registerHead = o;
      }
      return;
    }
    // flushRegister@5278
    this.flushRegister(o);
  }

  function flushRegister(_: other) {
    // logRegister@5279
    this.logRegister(o);
    // addByte@5118
    this.globalCtx.addByte(2);
    // addAnyRef@5304
    this.globalCtx.addAnyRef(o);
    // addByte@5118
    this.globalCtx.addByte(255);
    if (this.isAuth) {
      this.globalCtx.out.pos = 0;
    }
  }

  function logRegister(_: other) {
    if (this.logger == null) {
      return;
    }
    var groups = "";
    // evalVisibility@5303
    var bits = this.globalCtx.evalVisibility(o);
    if (bits != 0) {
      // alloc_array@333
      // <none>@334
      var gstr = <none>(alloc_array([missing expr], 0));
      while (hxbit.$NetworkHost.VGROUPS.length > 0) {
        if (hxbit.$NetworkHost.VGROUPS.length <= 0) {
          var g = null;
        }
        g = hxbit.$NetworkHost.VGROUPS.array[0];
        0++;
        if (bits && 1 << g.constructorIndex != 0) {
          // enumConstructor@16378
          // toLowerCase@1
          // push@64
        }
      }
      // join@61
      // __add__@21
      groups = " " + gstr.join("|");
    }
    // objStr@5267
    // __add__@21
    // __add__@21
    this.logger("Register " + this.objStr(o) + groups);
  }

  function unmark(_: other) {
    if (o.__next == null) {
      return;
    }
    var prev = null;
    var h = this.markHead;
    while (h != o) {
      prev = h;
      h = prev.__next;
    }
    var n = o.__next;
    if (prev == null) {
      if (n == o) {
      }
      this.markHead = n;
    } else {
      if (reg6 == o) {
      }
      reg7.__next = reg6;
    }
    o.__next = null;
  }

  function isPendingRegistration(_: other): Bool {
    var h = this.registerHead;
    var p = null;
    while (p != h) {
      if (h == o) {
        return true;
      }
      p = h;
      h = p.__next;
    }
    return false;
  }

  function unregister(_: other) {
    if (o.__host == null) {
      return;
    }
    if (!this.isAuth) {
      if (!o.networkAllow(5, 0, this.self.ownerObject)) {
        // string@388
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("Can't unregister " + string(o) + " without ownership")
      }
    }
    if (this.lateRegistration) {
      var h = this.registerHead;
      var p = null;
      while (p != h) {
        if (h == o) {
          var n = o.__next;
          if (p == null) {
            if (n == o) {
            }
            this.registerHead = n;
          }
          if (reg14 == o) {
          }
          reg15.__next = reg14;
          o.__host = null;
          o.__next = null;
          o.__bits1 = 0;
          o.__bits2 = 0;
          return;
        }
        p = h;
        h = p.__next;
      }
    }
    this.flushProps();
    o.__host = null;
    o.__bits1 = 0;
    o.__bits2 = 0;
    // unmark@5280
    this.unmark(o);
    if (this.logger != null) {
      // objStr@5267
      // __add__@21
      this.logger("Unregister " + this.objStr(o));
    }
    while (this.clients.length > 0) {
      if (this.clients.length <= 0) {
        var c = null;
      }
      c = this.clients.array[0];
      0++;
      var ctx = c.ctx;
      // hi64exists@17629
      if (!hi64exists(ctx.refs, o.__uid)) {
        continue;
      }
      // addByte@5118
      ctx.addByte(3);
      if (ctx.out.pos + 8 > ctx.out.size) {
        // __expand@5199
        ctx.out.__expand(0);
      }
      ctx.out.b[ctx.out.pos] = o.__uid;
      ctx.out.b[ctx.out.pos + 4] = o.__uid >> 32;
      ctx.out.pos = ctx.out.pos + 8;
      // addByte@5118
      ctx.addByte(255);
      // hi64remove@16685
      o.__visibilityCount--;
      o.__visibilityCount = o.__visibilityCount;
      // hi64remove@16685
    }
    // hi64remove@16685
  }

  function doSend() {
    if (!this.isAuth) {
      // flushSend@5284
      this.flushSend();
    }
  }

  function flushSend() {
    if (this.ctx.out.pos == 0) {
      return;
    }
    // getBytes@5201
    var bytes = this.ctx.out.getBytes();
    this.ctx.out = new haxe.io.BytesBuffer@814();
    // send@5285
    this.send(bytes);
  }

  function send(_: haxe.io.Bytes) {
    if (this.targetClient != null) {
      this.totalSentBytes = this.totalSentBytes + bytes.length + this.perPacketBytes;
      this.targetClient.host(bytes);
      this.targetClient.lastSentMessage = this.currentTime;
    } else {
      this.totalSentBytes = this.totalSentBytes + bytes.length + this.perPacketBytes * this.clients.length;
      if (this.clients.length == 0) {
        this.totalSentBytes = this.totalSentBytes + bytes.length + this.perPacketBytes;
      }
      while (this.clients.length > 0) {
        if (this.clients.length <= 0) {
          var c = null;
        }
        c = this.clients.array[0];
        0++;
        c.host(bytes);
        c.lastSentMessage = this.currentTime;
      }
    }
  }

  function flushProps() {
    while (this.registerHead != null) {
      var o = this.registerHead;
      this.registerHead = o.__next;
      o.__next = null;
      o.__bits1 = 0;
      o.__bits2 = 0;
      // hi64get@14398
      var o2 = hi64get(this.globalCtx.refs, o.__uid);
      if (o2 != null) {
        if (o2 != o) {
          this.logError("Register conflict between objects", o.__uid);
        }
        continue;
      }
      // flushRegister@5278
      this.flushRegister(o);
    }
    o = this.markHead;
    while (o != null) {
      if (o.__visibilityCount == 0) {
        if (this.isAuth) {
          o.__bits1 = 0;
          o.__bits2 = 0;
          o.__dirtyVisibilityGroups = 0;
        }
      }
      if (o.__bits1 || o.__bits2 || o.__dirtyVisibilityGroups != 0) {
        if (this.logger != null) {
          // alloc_array@333
          // <none>@334
          var props = <none>(alloc_array([missing expr], 0));
          var i = 0;
          while (o.__bits1 >> i != 0) {
            if (o.__bits1 && 1 << i != 0) {
              // push@64
            }
            i++;
          }
          i = 0;
          while (o.__bits2 >> i != 0) {
            if (o.__bits2 && 1 << i != 0) {
              // push@64
            }
            i++;
          }
          if (props.length > 0) {
            // objStr@5267
            // __add__@21
            // __add__@21
            // join@61
            // __add__@21
            this.logger("SYNC > " + this.objStr(o) + " " + props.join("|"));
          }
        }
        if (this.stats != null) {
          // preSync@5320
          this.stats.preSync(o);
        }
        var bits1 = o.__bits1;
        var bits2 = o.__bits2;
        while (this.clients.length > 0) {
          if (this.clients.length <= 0) {
            var c = null;
          }
          c = this.clients.array[0];
          0++;
          // hi64get@14398
          if (hi64get(c.ctx.refs, o.__uid) == null) {
            continue;
          }
          var ctx = c.ctx;
          if (this.isAuth) {
            // hi64get@14398
            var prevGroups = hi64get(c.ctx.cachedVisibility, o.__uid);
            // evalVisibility@5303
            var newGroups = ctx.evalVisibility(o);
            var mask = o.getVisibilityMask(newGroups);
            o.__bits1 = bits1 && mask && 1073741823;
            o.__bits2 = bits2 && mask >> 30;
            if (prevGroups != newGroups) {
              if (this.logger != null) {
                // alloc_array@333
                // <none>@334
                var groups = <none>(alloc_array([missing expr], 0));
                while (hxbit.$NetworkHost.VGROUPS.length > 0) {
                  if (hxbit.$NetworkHost.VGROUPS.length <= 0) {
                    var g = null;
                  }
                  g = hxbit.$NetworkHost.VGROUPS.array[0];
                  0++;
                  mask = 1 << g.constructorIndex;
                  if (prevGroups && mask != newGroups && mask) {
                    if (prevGroups && mask != 0) {
                    }
                    // enumConstructor@16378
                    // toLowerCase@1
                    // __add__@21
                    // push@64
                  }
                }
                // objStr@5267
                // __add__@21
                // __add__@21
                // join@61
                // __add__@21
                this.logger("VISIBILITY > " + this.objStr(o) + " " + groups.join("|"));
              }
              var activated = newGroups && prevGroups ^ -1;
              if (activated != 0) {
                mask = o.getVisibilityMask(activated);
                o.__bits1 = o.__bits1 || mask && 1073741823;
                o.__bits2 = o.__bits2 || mask >> 30;
              }
              var disabled = prevGroups && newGroups ^ -1;
              if (disabled != 0) {
                // addByte@5118
                ctx.addByte(13);
                if (ctx.out.pos + 8 > ctx.out.size) {
                  // __expand@5199
                  ctx.out.__expand(0);
                }
                ctx.out.b[ctx.out.pos] = o.__uid;
                ctx.out.b[ctx.out.pos + 4] = o.__uid >> 32;
                ctx.out.pos = ctx.out.pos + 8;
                // addInt@5121
                ctx.addInt(disabled);
                // addByte@5118
                ctx.addByte(255);
              }
            }
            if (o.__bits1 || o.__bits2 == 0) {
              continue;
            }
            ctx.visibilityGroups = newGroups;
          }
          if (this.stats != null) {
            // sync@5319
            this.stats.sync(o);
          }
          // addByte@5118
          ctx.addByte(1);
          if (ctx.out.pos + 8 > ctx.out.size) {
            // __expand@5199
            ctx.out.__expand(0);
          }
          ctx.out.b[ctx.out.pos] = o.__uid;
          ctx.out.b[ctx.out.pos + 4] = o.__uid >> 32;
          ctx.out.pos = ctx.out.pos + 8;
          var position = ctx.out.pos;
          if (!this.isAuth) {
            // addInt32@5122
            ctx.addInt32(-1);
          }
          if (!this.isAuth) {
            if (0 <= position) {
              ctx.out.b[position] = ctx.out.pos - position + 4;
            }
          }
          // addByte@5118
          ctx.addByte(255);
        }
        o.__dirtyVisibilityGroups = 0;
        o.__bits1 = 0;
        o.__bits2 = 0;
      }
      var n = o.__next;
      o.__next = null;
      o = n;
    }
    this.markHead = null;
  }

  function flush() {
    this.flushProps();
    if (this.globalCtx.out.pos > 0) {
      if (!this.isAuth) {
        // flushSend@5284
        reg1.flushSend();
      }
    }
    if (this.isAuth) {
      while (this.pendingClients.length > 0) {
        if (this.pendingClients.length <= 0) {
          var c = null;
        }
        c = this.pendingClients.array[0];
        0++;
        if (c.ctx.out.pos > 0) {
          if (c == null) {
            if (this.isAuth) {
            }
          }
          this.ctx = c.ctx;
          this.targetClient = c;
          // flushSend@5284
          this.flushSend();
          if (null == null) {
            if (this.isAuth) {
            }
          }
          this.ctx = null.ctx;
          this.targetClient = null;
        }
      }
      while (this.clients.length > 0) {
        if (this.clients.length <= 0) {
          c = null;
        }
        c = this.clients.array[0];
        0++;
        if (c.ctx.out.pos > 0) {
          if (c == null) {
            if (this.isAuth) {
            }
          }
          this.ctx = c.ctx;
          this.targetClient = c;
          // flushSend@5284
          this.flushSend();
          if (null == null) {
            if (this.isAuth) {
            }
          }
          this.ctx = null.ctx;
          this.targetClient = null;
        }
      }
    }
    var now = sys_time();
    var dt = now - this.lastSentTime;
    this.currentTime = now;
    var db = this.totalSentBytes - this.lastSentBytes;
    var rate = db / dt;
    if (this.sendRate != 0) {
      if (rate != 0) {
        if (rate / this.sendRate <= 3) {
        }
      }
    }
    this.sendRate = rate;
    this.sendRate = this.sendRate * 0.8 + rate * 0.2;
    if (db > 0) {
      this.lastSentTime = now;
      this.lastSentBytes = this.totalSentBytes;
    }
    while (this.pendingClients.length > 0) {
      if (this.pendingClients.length <= 0) {
        c = null;
      }
      c = this.pendingClients.array[0];
      0++;
      c.resultID();
    }
    while (this.clients.length > 0) {
      if (this.clients.length <= 0) {
        c = null;
      }
      c = this.clients.array[0];
      0++;
      c.resultID();
      var prev = this.targetClient;
      if (c == null) {
        if (this.isAuth) {
        }
      }
      this.ctx = c.ctx;
      this.targetClient = c;
      // addByte@5118
      this.ctx.addByte(254);
      // addByte@5118
      this.ctx.addByte(255);
      if (!this.isAuth) {
        // flushSend@5284
        reg1.flushSend();
      }
      if (prev == null) {
        if (this.isAuth) {
        }
      }
      this.ctx = prev.ctx;
      this.targetClient = prev;
      c.lastSentMessage = now;
    }
  }

  function checkReferences(_: hxbit.NetworkClient) {
    if (client == null) {
      while (this.clients.length > 0) {
        if (this.clients.length <= 0) {
          var c = null;
        }
        c = this.clients.array[0];
        0++;
        // checkReferences@5288
        this.checkReferences(c);
      }
      return;
    }
    // hi64values@16680
    while (reg13.length > 0) {
      reg7++;
      var o = hi64values(client.ctx.refs)[0];
      o.__mark = 0;
    }
    if (client == null) {
      if (this.isAuth) {
      }
    }
    this.ctx = client.ctx;
    this.targetClient = client;
    var toRemove = null;
    // hi64keys@30838
    while (hi64keys(reg19).length > 0) {
      reg7++;
      var key = hi64keys(reg19)[0];
      // hi64get@14398
      o = hi64get(client.ctx.refs, key);
      if (o.__mark != 0) {
        continue;
      }
      // addByte@5118
      this.ctx.addByte(3);
      if (this.ctx.out.pos + 8 > this.ctx.out.size) {
        // __expand@5199
        this.ctx.out.__expand(0);
      }
      this.ctx.out.b[this.ctx.out.pos] = o.__uid;
      this.ctx.out.b[this.ctx.out.pos + 4] = o.__uid >> 32;
      this.ctx.out.pos = this.ctx.out.pos + 8;
      // addByte@5118
      this.ctx.addByte(255);
      if (toRemove == null) {
        // alloc_bytes@14396
        // allocI64@58
        toRemove = allocI64(alloc_bytes(0), 0);
      }
      // push@132
      // check@14
      if (hxbit.$NetworkSerializable.check(o)) {
        var ns = o;
      }
      ns = null;
      if (ns != null) {
        ns.__visibilityCount--;
        ns.__visibilityCount = ns.__visibilityCount;
      }
      if (this.logger != null) {
        if (ns == null) {
          // string@388
          // __add__@21
        }
        // objStr@5267
        // __add__@21
        this.logger("UNREF > " + this.objStr(ns));
      }
    }
    if (toRemove != null) {
      while (toRemove.length > 0) {
        if (toRemove.length <= 0) {
          key = 0;
        }
        key = toRemove.bytes[0 << 3];
        0++;
        // hi64remove@16685
        // hi64remove@16685
      }
    }
    if (!this.isAuth) {
      // flushSend@5284
      this.flushSend();
    }
    if (null == null) {
      if (this.isAuth) {
      }
    }
    this.ctx = null.ctx;
    this.targetClient = null;
  }
}

class hxbit.NetworkClient {
  var host: hxbit.NetworkHost;
  var resultID: Int;
  var processID: Int;
  var needAlive: Bool;
  var wasSync: Bool;
  var seqID: Int;
  var ownerObject: other;
  var lastMessage: Float;
  var lastSentMessage: Float;
  var ctx: hxbit.NetworkSerializer;
  var pendingBuffer: haxe.io.Bytes;
  var pendingPos: Int;
  var messageLength: Int;

  static function __constructor__(h: hxbit.NetworkClient, _: hxbit.NetworkHost) {
    this.messageLength = -1;
    this.host = h;
    this.processID = 0;
    this.lastMessage = sys_time();
    if (this.host.isAuth) {
      this.ctx = new hxbit.NetworkSerializer@834(h);
      // begin@5112
      this.ctx.begin();
    } else {
      this.ctx = this.host.globalCtx;
    }
    this.ctx.hasVisibility = true;
  }

  function sync() {
    this.host.rpcObject(this);
  }

  function send(_: haxe.io.Bytes) {}

  function sendMessage(_: Dynamic) {
    if (this.host != null) {
      // sendMessage@5259
      this.host.sendMessage(msg, this);
    }
  }

  function error(_: <none>) {
    // thrown@23
    throw thrown(msg)
  }

  function set_ownerObject(_: other): other {
    this.ctx.currentTarget = o;
    this.ctx.cachedVisibility = hi64alloc();
    this.ownerObject = o;
    return o;
  }

  function processMessage(pos: haxe.io.Bytes, _: Int): Int {
    reg3.processID++;
    reg3.processID = reg3.processID;
    // setInput@5114
    this.ctx.setInput(bytes, pos);
    this.ctx.errorPropId = -1;
    // get_error@5302
    if (this.ctx.get_error()) {
      this.host.logError("Unhandled previous error", null);
    }
    reg15++;
    this.ctx.inPos = reg15;
    // get@351
    var mid = this.ctx.input.get(this.ctx.inPos);
    if (this.needAlive) {
      if (mid != 2) {
        this.needAlive = false;
        this.host.sendRate();
      }
    }
    if (!this.wasSync) {
      if (!this.host.isAuth) {
        switch (mid) {
          default:
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            this.host.logError("Message " + mid + " was received before sync", null);
          case 4:
        }
      }
    }
    switch (reg15) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // toHex@366
        // __add__@21
        // error@5292
        reg3.error("Unknown message code " + reg15 + " @" + pos + ":" + bytes.toHex());
      case 1:
        // getInt64@362
        var oid = this.ctx.input.getInt64(this.ctx.inPos);
        this.ctx.inPos = this.ctx.inPos + 8;
        var size = if (this.host.isAuth) {
          // getInt32@361
          this.ctx.inPos = this.ctx.inPos + 4;
          this.ctx.input.getInt32(this.ctx.inPos);
        } else {
          -1;
        };
        var startPos = this.ctx.inPos;
        // hi64get@14398
        var o = hi64get(this.ctx.refs, oid);
        // getInt@5133
        var rawBits = this.ctx.getInt();
        switch (rawBits >> 30) {
          default:
            var bits1 = 0;
            var bits2 = rawBits && 2147483647;
          case 0:
            bits1 = rawBits;
            bits2 = 0;
          case 1:
            bits1 = bits1 && 1073741823;
            // getInt@5133
            bits2 = this.ctx.getInt();
        }
        if (o == null) {
          if (this.host.isAuth) {
            if (size > 0) {
              return startPos + size;
            }
          }
          this.host.logError("Could not sync object", oid);
          return -1;
        }
        if (this.host.isAuth) {
          var invalidProp = -1;
          while (bits1 && 65535 != 0) {
            if (1 != bits1 && 65535 && -bits1 && 65535) {
            }
            if (2 != bits1 && 65535 && -bits1 && 65535) {
            }
            if (4 != bits1 && 65535 && -bits1 && 65535) {
            }
            if (8 != bits1 && 65535 && -bits1 && 65535) {
            }
            if (16 != bits1 && 65535 && -bits1 && 65535) {
            }
            if (32 != bits1 && 65535 && -bits1 && 65535) {
            }
            if (64 != bits1 && 65535 && -bits1 && 65535) {
            }
            if (128 != bits1 && 65535 && -bits1 && 65535) {
            }
            if (256 != bits1 && 65535 && -bits1 && 65535) {
            }
            if (512 != bits1 && 65535 && -bits1 && 65535) {
            }
            if (1024 != bits1 && 65535 && -bits1 && 65535) {
            }
            if (2048 != bits1 && 65535 && -bits1 && 65535) {
            }
            if (4096 != bits1 && 65535 && -bits1 && 65535) {
            }
            if (8192 != bits1 && 65535 && -bits1 && 65535) {
            }
            if (16384 != bits1 && 65535 && -bits1 && 65535) {
            }
            if (32768 != bits1 && 65535 && -bits1 && 65535) {
              // thrown@23
              throw thrown("assert")
            }
            if (!o.networkAllow(3, 0 + 15, this.ownerObject)) {
              invalidProp = 0 + 15;
              break;
            }
            invalidProp++;
          }
          if (bits1 && 65535 >> 15 + 1 == 0) {
            while (bits1 >> 16 != 0) {
              if (1 != bits1 >> 16 && -bits1 >> 16) {
              }
              if (2 != bits1 >> 16 && -bits1 >> 16) {
              }
              if (4 != bits1 >> 16 && -bits1 >> 16) {
              }
              if (8 != bits1 >> 16 && -bits1 >> 16) {
              }
              if (16 != bits1 >> 16 && -bits1 >> 16) {
              }
              if (32 != bits1 >> 16 && -bits1 >> 16) {
              }
              if (64 != bits1 >> 16 && -bits1 >> 16) {
              }
              if (128 != bits1 >> 16 && -bits1 >> 16) {
              }
              if (256 != bits1 >> 16 && -bits1 >> 16) {
              }
              if (512 != bits1 >> 16 && -bits1 >> 16) {
              }
              if (1024 != bits1 >> 16 && -bits1 >> 16) {
              }
              if (2048 != bits1 >> 16 && -bits1 >> 16) {
              }
              if (4096 != bits1 >> 16 && -bits1 >> 16) {
              }
              if (8192 != bits1 >> 16 && -bits1 >> 16) {
              }
              if (16384 != bits1 >> 16 && -bits1 >> 16) {
              }
              if (32768 != bits1 >> 16 && -bits1 >> 16) {
                // thrown@23
                throw thrown("assert")
              }
              if (!o.networkAllow(3, 16 + 15, this.ownerObject)) {
                invalidProp = 16 + 15;
                break;
              }
              invalidProp++;
            }
            if (bits1 >> 16 >> 15 + 1 != 0) {
            }
          }
          if (!true) {
            while (bits2 && 65535 != 0) {
              if (1 != bits2 && 65535 && -bits2 && 65535) {
              }
              if (2 != bits2 && 65535 && -bits2 && 65535) {
              }
              if (4 != bits2 && 65535 && -bits2 && 65535) {
              }
              if (8 != bits2 && 65535 && -bits2 && 65535) {
              }
              if (16 != bits2 && 65535 && -bits2 && 65535) {
              }
              if (32 != bits2 && 65535 && -bits2 && 65535) {
              }
              if (64 != bits2 && 65535 && -bits2 && 65535) {
              }
              if (128 != bits2 && 65535 && -bits2 && 65535) {
              }
              if (256 != bits2 && 65535 && -bits2 && 65535) {
              }
              if (512 != bits2 && 65535 && -bits2 && 65535) {
              }
              if (1024 != bits2 && 65535 && -bits2 && 65535) {
              }
              if (2048 != bits2 && 65535 && -bits2 && 65535) {
              }
              if (4096 != bits2 && 65535 && -bits2 && 65535) {
              }
              if (8192 != bits2 && 65535 && -bits2 && 65535) {
              }
              if (16384 != bits2 && 65535 && -bits2 && 65535) {
              }
              if (32768 != bits2 && 65535 && -bits2 && 65535) {
                // thrown@23
                throw thrown("assert")
              }
              if (!o.networkAllow(3, 30 + 15, this.ownerObject)) {
                invalidProp = 30 + 15;
                break;
              }
              invalidProp++;
            }
            if (bits2 && 65535 >> 15 + 1 != 0) {
            }
          }
          if (!true) {
            while (bits2 >> 16 != 0) {
              if (1 != bits2 >> 16 && -bits2 >> 16) {
              }
              if (2 != bits2 >> 16 && -bits2 >> 16) {
              }
              if (4 != bits2 >> 16 && -bits2 >> 16) {
              }
              if (8 != bits2 >> 16 && -bits2 >> 16) {
              }
              if (16 != bits2 >> 16 && -bits2 >> 16) {
              }
              if (32 != bits2 >> 16 && -bits2 >> 16) {
              }
              if (64 != bits2 >> 16 && -bits2 >> 16) {
              }
              if (128 != bits2 >> 16 && -bits2 >> 16) {
              }
              if (256 != bits2 >> 16 && -bits2 >> 16) {
              }
              if (512 != bits2 >> 16 && -bits2 >> 16) {
              }
              if (1024 != bits2 >> 16 && -bits2 >> 16) {
              }
              if (2048 != bits2 >> 16 && -bits2 >> 16) {
              }
              if (4096 != bits2 >> 16 && -bits2 >> 16) {
              }
              if (8192 != bits2 >> 16 && -bits2 >> 16) {
              }
              if (16384 != bits2 >> 16 && -bits2 >> 16) {
              }
              if (32768 != bits2 >> 16 && -bits2 >> 16) {
                // thrown@23
                throw thrown("assert")
              }
              if (!o.networkAllow(3, 46 + 15, this.ownerObject)) {
                invalidProp = 46 + 15;
                break;
              }
              invalidProp++;
            }
            if (bits2 >> 16 >> 15 + 1 != 0) {
            }
          }
          if (true) {
            if (0 > size) {
              // __add__@21
              // __add__@21
              // string@388
              // __add__@21
              this.host.logError("Client setting unallowed property " + o.networkGetName(invalidProp, null) + " on " + string(o), o.__uid);
              return -1;
            }
            return startPos + size;
          }
        }
        if (this.host.logger != null) {
          // alloc_array@333
          // <none>@334
          var props = <none>(alloc_array([missing expr], 0));
          while (bits1 >> 0 != 0) {
            if (bits1 && 1 << 0 != 0) {
              // push@64
            }
            0++;
          }
          while (bits2 >> 0 != 0) {
            if (bits2 && 1 << 0 != 0) {
              // push@64
            }
            0++;
          }
          // objStr@5267
          // __add__@21
          // __add__@21
          // join@61
          // __add__@21
          this.host.logger("SYNC < " + this.host.objStr(o) + " " + props.join("|"));
        }
        var old1 = o.__bits1;
        var old2 = o.__bits2;
        o.__bits1 = bits1;
        o.__bits2 = bits2;
        this.host.syncingProperties = true;
        this.host.syncingProperties = false;
        this.host.onSync(o, bits1, bits2);
        if (this.host.isAuth) {
          if (o.__next == null) {
            // mark@5248
          }
        }
        if (this.host.mark(o)) {
          o.__bits1 = old1 || bits1;
          o.__bits2 = old2 || bits2;
        } else {
          o.__bits1 = old1 && bits1 ^ -1;
          o.__bits2 = old2 && bits2 ^ -1;
        }
        // get_error@5302
        if (this.ctx.get_error()) {
          // string@388
          // __add__@21
          // __add__@21
          // __add__@21
          this.host.logError("Found unreferenced object while syncing " + string(o) + "." + o.networkGetName(this.ctx.errorPropId, null), null);
        }
      case 2:
        // getAnyRef@5161
        o = this.ctx.getAnyRef();
        // get_error@5302
        if (this.ctx.get_error()) {
          // string@388
          // __add__@21
          // __add__@21
          // __add__@21
          this.host.logError("Found unreferenced object while registering " + string(o) + "." + o.networkGetName(this.ctx.errorPropId, null), null);
        }
        this.needAlive = true;
      case 3:
        // getInt64@362
        oid = this.ctx.input.getInt64(this.ctx.inPos);
        this.ctx.inPos = this.ctx.inPos + 8;
        // hi64get@14398
        o = hi64get(this.ctx.refs, oid);
        if (o == null) {
          this.host.logError("Could not unregister object", oid);
        } else {
          o.__host = null;
          // hi64remove@16685
          this.host.onUnregister(o);
        }
      case 4:
        this.wasSync = true;
        this.host.receivingClient = null;
        this.ctx.refs = hi64alloc();
        // set_value@14402
        // getInt@5133
        this.seqID = this.ctx.getInt();
        // set_value@14402
        // alloc_array@333
        // <none>@334
        this.ctx.newObjects = <none>(alloc_array([missing expr], 0));
        // getBytes@5143
        var sign = this.ctx.getBytes();
        // compare@356
        if (sign.compare(getSignature()) != 0) {
          var host = this.host;
          this.stop();
          host.onInvalidSignature();
          return -1;
        }
        this.ctx.enableChecks = false;
        while (true) {
          // getAnyRef@5161
          o = this.ctx.getAnyRef();
          if (o == null) {
            break;
          }
        }
        this.ctx.enableChecks = true;
        var first = if (this.ctx.newObjects.length <= 0) {
          null;
        } else {
          this.ctx.newObjects.array[0];
        };
        this.host.sendRate();
        this.host.onFullSync(first);
        if (this.host == null) {
          return -1;
        }
        this.host.receivingClient = reg3;
      case 5:
        // getInt64@362
        oid = this.ctx.input.getInt64(this.ctx.inPos);
        this.ctx.inPos = this.ctx.inPos + 8;
        // hi64get@14398
        o = hi64get(this.ctx.refs, oid);
        // getInt32@361
        size = this.ctx.input.getInt32(this.ctx.inPos);
        this.ctx.inPos = this.ctx.inPos + 4;
        reg29++;
        this.ctx.inPos = reg29;
        // get@351
        var fid = this.ctx.input.get(this.ctx.inPos);
        this.host.rpcObject = o;
        if (o == null) {
          if (0 > size) {
            // thrown@23
            throw thrown("RPC on unreferenced object cannot be skip on this platform")
          }
          if (!this.host.isAuth) {
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            this.host.logError("RPC @" + fid + " on unreferenced object", oid);
          }
          this.ctx.inPos = this.ctx.inPos + size;
        } else {
          if (!this.host.isAuth) {
            if (!o.networkRPC(this.ctx, reg29, reg3)) {
              // __add__@21
              // __add__@21
              // string@388
              // __add__@21
              // __add__@21
              this.host.logError("RPC " + o.networkGetName(reg29, true) + " on " + string(o) + " has unreferenced object parameter", null);
            }
          } else {
            this.host.rpcClientValue = reg3;
            this.host.rpcClientValue = null;
          }
        }
        this.host.rpcObject = null;
        if (this.host.logger != null) {
          if (o != null) {
            // objStr@5267
            // __add__@21
            // __add__@21
            // __add__@21
            this.host.logger("RPC < " + this.host.objStr(o) + " " + o.networkGetName(reg29, true));
          }
        }
      case 6:
        var old = this.resultID;
        // getInt@5133
        this.resultID = this.ctx.getInt();
        // getInt64@362
        oid = this.ctx.input.getInt64(this.ctx.inPos);
        this.ctx.inPos = this.ctx.inPos + 8;
        // hi64get@14398
        o = hi64get(this.ctx.refs, oid);
        // getInt32@361
        size = this.ctx.input.getInt32(this.ctx.inPos);
        this.ctx.inPos = this.ctx.inPos + 4;
        reg30++;
        this.ctx.inPos = reg30;
        // get@351
        fid = this.ctx.input.get(this.ctx.inPos);
        this.host.rpcObject = o;
        if (o == null) {
          if (0 > size) {
            // thrown@23
            throw thrown("RPC on unreferenced object cannot be skip on this platform")
          }
          if (!this.host.isAuth) {
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            this.host.logError("RPC @" + fid + " on unreferenced object", oid);
          }
          this.ctx.inPos = this.ctx.inPos + size;
          this.host.ctx = this.ctx;
          this.host.targetClient = reg3;
          // addByte@5118
          this.ctx.addByte(12);
          // addInt@5121
          this.ctx.addInt(this.resultID);
        } else {
          if (!this.host.isAuth) {
            if (!o.networkRPC(this.ctx, reg30, reg3)) {
              // __add__@21
              // __add__@21
              // string@388
              // __add__@21
              // __add__@21
              this.host.logError("RPC " + o.networkGetName(reg30, true) + " on " + string(o) + " has unreferenced object parameter", null);
              this.host.ctx = this.ctx;
              this.host.targetClient = reg3;
              // addByte@5118
              this.ctx.addByte(12);
              // addInt@5121
              this.ctx.addInt(this.resultID);
            }
          } else {
            this.host.rpcClientValue = reg3;
            if (!o.networkRPC(this.ctx, reg30, reg3)) {
              this.host.ctx = this.ctx;
              this.host.targetClient = reg3;
              // addByte@5118
              this.ctx.addByte(12);
              // addInt@5121
              this.ctx.addInt(this.resultID);
            }
            if (this.host == null) {
              return -1;
            }
            this.host.rpcClientValue = null;
          }
        }
        this.host.rpcObject = null;
        if (this.host.logger != null) {
          if (o != null) {
            // objStr@5267
            // __add__@21
            // __add__@21
            // __add__@21
            this.host.logger("RPC < " + this.host.objStr(o) + " " + o.networkGetName(reg30, true));
          }
        }
        if (this.resultID != -1) {
          if (this.host.targetClient == null) {
            // thrown@23
            throw thrown("assert")
          }
          // addByte@5118
          this.ctx.addByte(255);
          if (!this.host.isAuth) {
            // flushSend@5284
            this.host.flushSend();
          }
          if (null == null) {
            if (this.host.isAuth) {
            }
          }
          this.host.ctx = null.ctx;
          this.host.targetClient = null;
        }
        this.resultID = old;
      case 7:
        // getInt@5133
        var resultID = this.ctx.getInt();
        // get@2580
        var callb = this.host.rpcWaits.get(resultID);
        // remove@2582
        this.host.sendRate();
        callb(this.ctx);
      case 8:
        // getString@5142
        // run@15982
        var msg = run(this.ctx.getString());
        this.host.onMessage(reg3, msg);
      case 9:
        // getBytes@5143
        msg = this.ctx.getBytes();
        this.host.onMessage(reg3, msg);
      case 12:
        // getInt@5133
        resultID = this.ctx.getInt();
        // remove@2582
      case 13:
        // getInt64@362
        oid = this.ctx.input.getInt64(this.ctx.inPos);
        this.ctx.inPos = this.ctx.inPos + 8;
        // hi64get@14398
        o = hi64get(this.ctx.refs, oid);
        // getInt@5133
        var groups = this.ctx.getInt();
        if (o != null) {
          var mask = o.getVisibilityMask(groups) && -1 - o.getVisibilityMask(0);
          old = o.__host;
          o.__host = null;
          while (64 > 0) {
            var i = 0;
            i++;
            var im = mask >> i;
            if (im == 0) {
              break;
            }
            if (im && 1 != 0) {
              var f = o.networkGetName(i, null);
              // setProperty@16405
              setProperty(o, f, null);
            }
          }
          o.__host = old;
        }
      case 252:
        this.host.onPong(reg3);
      case 253:
        this.lastMessage = sys_time();
      case 254:
        // addByte@5118
        this.ctx.addByte(252);
        // addByte@5118
        this.ctx.addByte(255);
    }
    if (this.processID != reg3.processID) {
      // error@5292
      reg3.error("Network data was reentrant");
    }
    return this.ctx.inPos;
  }

  function beginRPCResult() {
    if (this.host != null) {
      this.host.totalSentBytes();
    }
    if (this.host == null) {
      return;
    }
    if (this.host.logger != null) {
      // itos@24
      // __alloc__@16
      // __add__@21
      this.host.logger("RPC RESULT #" + this.resultID);
    }
    this.host.ctx = this.ctx;
    this.host.targetClient = this;
    var ctx = this.host.ctx;
    // addByte@5118
    ctx.addByte(7);
    // addInt@5121
    ctx.addInt(this.resultID);
  }

  function beginAsyncRPCResult(_: other): other {
    var prevID = this.resultID;
    if (rpc == null) {
      this.resultID = -1;
      return prevID;
    }
    this.resultID = rpc;
    // beginRPCResult@5295
    this.beginRPCResult();
    if (this.host == null) {
      this.resultID = -1;
      return null;
    }
    this.resultID = prevID;
    return rpc;
  }

  function endAsyncRPCResult() {
    // addByte@5118
    this.ctx.addByte(255);
    if (!this.host.isAuth) {
      // flushSend@5284
      this.host.flushSend();
    }
    if (null == null) {
      if (this.host.isAuth) {
      }
    }
    this.host.ctx = null.ctx;
    this.host.targetClient = null;
  }

  function readData(available: haxe.io.Input, _: Int): Bool {
    if (0 > this.messageLength) {
      if (4 > available) {
        return false;
      }
      // readInt32@14348
      this.messageLength = input.readInt32();
      if (this.pendingBuffer != null) {
      }
      if (this.messageLength > this.pendingBuffer.length) {
        // alloc@350
        this.pendingBuffer = alloc(this.messageLength);
      }
      this.pendingPos = 0;
    }
    var len = input.<field1>(this.pendingBuffer, this.pendingPos, this.messageLength - this.pendingPos);
    this.pendingPos = this.pendingPos + len;
    if (this.pendingPos == this.messageLength) {
      // processMessagesData@5299
      this.processMessagesData(this.pendingBuffer, 0, this.messageLength);
      this.messageLength = -1;
      return true;
    }
    return false;
  }

  function processMessagesData(pos: haxe.io.Bytes, length: Int, _: Int) {
    if (length > 0) {
      var now = sys_time();
      this.lastMessage = now;
    } else {
      this.lastMessage = this.lastMessage - 1;
    }
    if (this.host == null) {
      return;
    }
    var end = pos + length;
    this.host.receivingClient = this;
    var count = 0;
    var startPos = pos;
    if (this.host.isAuth) {
      if (length > 1000000) {
        this.host.onMessageFlood(this, data, startPos, length);
        count = -2147483648;
      }
    }
    while (end > startPos) {
      var oldPos = startPos;
      // processMessage@5294
      pos = this.processMessage(data, oldPos);
      if (0 > pos) {
        break;
      }
      // get@351
      if (data.get(pos) != 255) {
        var len = end - oldPos;
        if (len > 128) {
          len = 128;
        }
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // sub@355
        // toHex@366
        // __add__@21
        // thrown@23
        throw thrown("Message missing EOM @" + pos - oldPos + ":" + data.sub(oldPos, len).toHex())
      }
      pos++;
      reg15++;
      if (count > 100) {
        this.host.onMessageFlood(this, data, startPos, length);
        count = -2147483648;
      }
    }
    if (this.host != null) {
      this.host.receivingClient = null;
    }
    if (this.needAlive) {
      this.needAlive = false;
      this.host.sendRate();
    }
  }

  function timeout() {
    this.stop();
  }

  function stop() {
    if (this.host == null) {
      return;
    }
    // remove@74
    // remove@74
    // hi64values@16680
    while (reg8.length > 0) {
      reg11++;
      var r = hi64values(this.ctx.refs)[0];
      // check@14
      if (hxbit.$NetworkSerializable.check(r)) {
        var ns = r;
      }
      ns = null;
      if (ns != null) {
        ns.__visibilityCount--;
        ns.__visibilityCount = ns.__visibilityCount;
      }
    }
    if (this.host.rpcClientValue == this) {
      this.host.rpcClientValue = null;
    }
    this.host = null;
  }
}

class hxbit.$NetworkClient extends hl.Class {

  dynamic function __constructor__(_: hxbit.NetworkHost) {
    this.messageLength = -1;
    this.host = h;
    this.processID = 0;
    this.lastMessage = sys_time();
    if (this.host.isAuth) {
      this.ctx = new hxbit.NetworkSerializer@834(h);
      // begin@5112
      this.ctx.begin();
    } else {
      this.ctx = this.host.globalCtx;
    }
    this.ctx.hasVisibility = true;
  }
}

class hxbit.$NetworkHost extends hl.Class {
  var SYNC: Int;
  var REG: Int;
  var UNREG: Int;
  var FULLSYNC: Int;
  var RPC: Int;
  var RPC_WITH_RESULT: Int;
  var RPC_RESULT: Int;
  var MSG: Int;
  var BMSG: Int;
  var CANCEL_RPC: Int;
  var VIS_RESET: Int;
  var PONG: Int;
  var PING_READY: Int;
  var PING: Int;
  var EOM: Int;
  var __current: other;
  var __SIGN: haxe.io.Bytes;
  var VERSION: Int;
  var VGROUPS: hl.types.ArrayObj;

  dynamic function enableReplication(b: Bool) {
    if (b) {
      if (o.__host != null) {
        return;
      }
      if (get_current() == null) {
        // thrown@23
        throw thrown("No NetworkHost defined")
      }
      // register@5277
      get_current().register(o);
    } else {
      if (o.__host == null) {
        return;
      }
      // unregister@5282
      o.__host.unregister(o);
    }
  }

  dynamic function get_current(): hxbit.NetworkHost {
    // get_value@15807
    return get_value(hxbit.$NetworkHost.__current);
  }

  dynamic function __constructor__() {
    if (this.logError == null) {
      // closure : logError@5251
      this.logError = this.logError;
    }
    if (this.onInvalidSignature == null) {
      // closure : onInvalidSignature@5252
      this.onInvalidSignature = this.onInvalidSignature;
    }
    if (this.onMessageFlood == null) {
      // closure : onMessageFlood@5253
      this.onMessageFlood = this.onMessageFlood;
    }
    if (this.onMessage == null) {
      // closure : onMessage@5254
      this.onMessage = this.onMessage;
    }
    if (this.onUnregister == null) {
      // closure : onUnregister@5255
      this.onUnregister = this.onUnregister;
    }
    if (this.onFullSync == null) {
      // closure : onFullSync@5256
      this.onFullSync = this.onFullSync;
    }
    if (this.onSync == null) {
      // closure : onSync@5257
      this.onSync = this.onSync;
    }
    if (this.onPong == null) {
      // closure : onPong@5258
      this.onPong = this.onPong;
    }
    this.markInf = 65537;
    this.lateRegistration = false;
    this.rpcWaits = new haxe.ds.IntMap@344();
    // random@386
    this.rpcUID = random(16777216);
    this.lastSentBytes = 0;
    this.perPacketBytes = 20;
    this.isSyncingProperty = -1;
    this.isDispatching = false;
    this.fullSyncExtraTime = 300;
    this.clientTimeout = 60;
    this.autoPingTime = 10;
    this.syncingProperties = false;
    this.totalSentBytes = 0;
    this.sendRate = 0;
    // set_current@5327
    this.isAuth = true;
    this.lastSentTime = sys_time();
    this.self = new hxbit.NetworkClient@835(this);
    // alloc_array@333
    // <none>@334
    this.clients = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.aliveEvents = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.pendingClients = <none>(alloc_array([missing expr], 0));
    // resetState@5243
    this.resetState();
  }

  dynamic function set_current(): hxbit.NetworkHost {
    // set_value@14402
    return v;
  }

  dynamic function getSignature(): haxe.io.Bytes {
    if (hxbit.$NetworkHost.__SIGN != null) {
      return hxbit.$NetworkHost.__SIGN;
    }
    var s = new hxbit.Serializer@813();
    var CLASSES = hxbit.$Serializer.CLASSES;
    var CLIDS = hxbit.$Serializer.CLIDS;
    // begin@5112
    s.begin();
    // addInt@5121
    s.addInt(CLASSES.length);
    while (CLASSES.length > 0) {
      var i = 0;
      i++;
      if (CLIDS.length <= i) {
      }
      // addInt@5121
      s.addInt(CLIDS.bytes[i << 2]);
      if (CLASSES.length <= i) {
      }
      // createEmptyInstance@16346
      var inst = createEmptyInstance(CLASSES.array[i]);
      // get_checkSum@5203
      // addInt32@5122
      s.addInt32(inst.getSerializeSchema(null).get_checkSum());
      // check@14
      if (hxbit.$NetworkSerializable.check(inst)) {
        var ns = inst;
      }
      ns = null;
      if (ns != null) {
        // get_checkSum@5203
        // addInt32@5122
        s.addInt32(ns.getRPCSchema().get_checkSum());
      }
    }
    if (hxbit.$NetworkHost.VERSION > 0) {
      // addInt@5121
      s.addInt(hxbit.$NetworkHost.VERSION);
    }
    // end@5113
    // make@498
    hxbit.$NetworkHost.__SIGN = make(s.end());
    return make(s.end());
  }
}

static function <none>(str: other, _: <none>) {
  if (str.0 != null) {
    if (!str.0(reg1)) {
      return;
    }
  }
  if (str.2.isAuth) {
  }
  // __add__@21
  str = "[C] " + reg1;
  // ftos@618
  // __alloc__@16
  // __add__@21
  // __add__@21
  str = __alloc__(ftos(sys_time() - str.1 * 100 / 100, sys_time() - str.1 * 100), sys_time() - str.1 * 100) + " " + str;
  // println@454
  println(str);
}

