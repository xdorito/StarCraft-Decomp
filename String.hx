// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class <none> {
  var bytes: hl.Bytes;
  var length: Int;
  static var CHARS: other;

  static function __alloc__(b: hl.Bytes, length: Int): <none> {
    return [missing expr];
  }

  static function __constructor__(string: <none>, _: <none>) {
    this.bytes = string.bytes;
    this.length = string.length;
  }

  static function call_toString(v: Dynamic): hl.Bytes {
    var s = v["toString"]();
    return s.bytes;
  }

  static function __add__(a: <none>, b: <none>): <none> {
    if (a == null) {
      a = "null";
    }
    if (b == null) {
      b = "null";
    }
    if (a.length == 0) {
      return b;
    }
    if (b.length == 0) {
      return a;
    }
    var asize = a.length << 1;
    var bsize = b.length << 1;
    var tot = asize + bsize;
    // alloc_bytes@25
    var bytes = alloc_bytes(tot + 2);
    // bytes_blit@28
    bytes_blit(bytes, 0, a.bytes, 0, asize);
    // bytes_blit@28
    bytes_blit(bytes, asize, b.bytes, 0, bsize);
    return b;
  }

  static function fromUTF8(b: hl.Bytes): <none> {
    var outLen = 0;
    // utf8_to_utf16@27
    var b2 = utf8_to_utf16(b, 0, outLen);
    if (outLen == 2) {
      if (256 > 0) {
        // __char__@20
        return __char__(0);
      }
    }
    return __char__(0);
  }

  static function fromCharCode(code: Int): <none> {
    if (0 <= code) {
      if (65536 > code) {
        if (55296 <= code) {
          if (code <= 57343) {
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown("Invalid unicode char " + code)
          }
        }
        // __char__@20
        return __char__(reg1);
      }
    }
    if (1114112 > reg1) {
      // alloc_bytes@25
      var b = alloc_bytes(6);
      code = reg1 - 65536;
      return __char__(reg1);
    }
    // thrown@23
    throw thrown(new String@13(code))
  }

  static function fromUCS2(b: hl.Bytes): <none> {
    return [missing expr];
  }

  static function __char__(code: Int): <none> {
    if (256 > code) {
      var s = $String.CHARS[code];
      if (s == null) {
        // alloc_bytes@25
        var b = alloc_bytes(4);
        s = [missing expr];
        $String.CHARS[code] = s;
      }
      return s;
    }
    return s;
  }

  function toUpperCase(): <none> {
    // ucs2_upper@29
    return [missing expr];
  }

  function toLowerCase(): <none> {
    // ucs2_lower@30
    return [missing expr];
  }

  function charAt(_: Int): <none> {
    if (this.length <= index) {
      return "";
    }
    // __char__@20
    return __char__(index << 1);
  }

  function charCodeAt(_: Int): other {
    if (this.length <= index) {
      return null;
    }
    return index << 1;
  }

  function findChar(len: Int, src: Int, srcLen: hl.Bytes, _: Int): Int {
    var p = 0;
    while (true) {
      // bytes_find@31
      p = bytes_find(this.bytes, start, len - start, src, 0, srcLen);
      if (0 <= p) {
      }
      if (p && 1 == 0) {
        break;
      }
      start = p + 1;
    }
    return p;
  }

  function indexOf(startIndex: <none>, _: other): Int {
    var startByte = 0;
    if (startIndex != null) {
      if (startIndex != null) {
        if (startIndex > 0) {
          if (startIndex != null) {
            if (this.length <= startIndex) {
              if (str == "") {
                return this.length;
              }
              return -1;
            }
          }
          startByte = startIndex << 1;
        }
      }
    }
    while (true) {
      // bytes_find@31
      if (0 <= reg9) {
      }
      if (reg9 && 1 == 0) {
        break;
      }
    }
    var p = bytes_find(this.bytes, startByte, this.length << 1 - startByte, str.bytes, 0, str.length << 1);
    if (p > 0) {
      p = p >> 1;
    }
    return p;
  }

  function lastIndexOf(startIndex: <none>, _: other): Int {
    var max = this.length;
    if (startIndex != null) {
      max = startIndex + str.length;
      if (0 > max) {
        max = 0;
      }
      if (max > this.length) {
        max = this.length;
      }
    }
    var pos = max - str.length;
    var slen = str.length << 1;
    while (0 <= pos) {
      // bytes_compare@32
      if (bytes_compare(this.bytes, pos << 1, str.bytes, 0, slen) == 0) {
        return pos;
      }
      pos--;
    }
    return -1;
  }

  function split(_: <none>): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var out = <none>(alloc_array([missing expr], 0));
    if (this.length == 0) {
      // push@64
      return out;
    }
    if (delimiter.length == 0) {
      while (this.length > 0) {
        var i = 0;
        i++;
        // substr@8
        // push@64
      }
      return out;
    }
    var pos = 0;
    var dlen = delimiter.length;
    while (true) {
      var p = 0;
      while (true) {
        // bytes_find@31
        p = bytes_find(this.bytes, pos << 1, this.length << 1 - pos << 1, delimiter.bytes, 0, dlen << 1);
        if (0 <= p) {
        }
        if (p && 1 == 0) {
          break;
        }
      }
      if (0 > p) {
        // substr@8
        // push@64
        break;
      }
      p = p >> 1;
      // substr@8
      // push@64
      pos = p + dlen;
    }
    return out;
  }

  function substr(len: Int, _: other): <none> {
    var sl = this.length;
    len = if (len != null) {
      len;
    } else {
      sl;
    };
    if (len == 0) {
      return "";
    }
    if (0 > pos) {
      pos = len + pos;
      if (0 > pos) {
        pos = 0;
      }
    }
    if (0 > len) {
      len = len + len - pos;
      if (0 > len) {
        return "";
      }
    }
    if (pos + len > len) {
      len = len - pos;
    }
    if (0 <= pos) {
    }
    if (len <= 0) {
      return "";
    }
    if (len == 1) {
      // __char__@20
      return __char__(pos << 1);
    }
    // alloc_bytes@25
    var b = alloc_bytes(len + 1 << 1);
    // bytes_blit@28
    bytes_blit(b, 0, this.bytes, pos << 1, len << 1);
    return __char__(pos << 1);
  }

  function substring(endIndex: Int, _: other): <none> {
    if (endIndex == null) {
      var end = this.length;
    } else {
      end = endIndex;
      if (0 > end) {
        end = 0;
      } else {
        if (end > this.length) {
          end = this.length;
        }
      }
    }
    if (0 > startIndex) {
      startIndex = 0;
    } else {
      if (startIndex > this.length) {
        startIndex = this.length;
      }
    }
    if (startIndex > end) {
      var tmp = startIndex;
      startIndex = end;
      end = tmp;
    }
    // substr@8
    return this.substr(startIndex, end - startIndex);
  }

  function toString(): <none> {
    return this;
  }

  function toUtf8(): hl.Bytes {
    // utf16_to_utf8@335
    return utf16_to_utf8(this.bytes, 0, null);
  }

  function __string(): hl.Bytes {
    return this.bytes;
  }

  function __compare(_: Dynamic): Int {
    // check@14
    var s = if ($String.check(v)) {
      v;
    } else {
      null;
    };
    if (s == null) {
      // ptr_compare@336
      return ptr_compare(this, v);
    }
    if (s.length > this.length) {
    }
    // bytes_compare16@337
    v = bytes_compare16(this.bytes, s.bytes, s.length);
    if (v == 0) {
      return this.length - s.length;
    }
    return v;
  }
}

class $String extends hl.Class {
  var CHARS: other;

  dynamic function __alloc__(length: Int): <none> {
    return [missing expr];
  }

  dynamic function __constructor__(_: <none>) {
    this.bytes = string.bytes;
    this.length = string.length;
  }

  dynamic function call_toString(): hl.Bytes {
    var s = v["toString"]();
    return s.bytes;
  }

  dynamic function __add__(b: <none>): <none> {
    if (a == null) {
      a = "null";
    }
    if (b == null) {
      b = "null";
    }
    if (a.length == 0) {
      return b;
    }
    if (b.length == 0) {
      return a;
    }
    var asize = a.length << 1;
    var bsize = b.length << 1;
    var tot = asize + bsize;
    // alloc_bytes@25
    var bytes = alloc_bytes(tot + 2);
    // bytes_blit@28
    bytes_blit(bytes, 0, a.bytes, 0, asize);
    // bytes_blit@28
    bytes_blit(bytes, asize, b.bytes, 0, bsize);
    return b;
  }

  dynamic function fromUTF8(): <none> {
    var outLen = 0;
    // utf8_to_utf16@27
    var b2 = utf8_to_utf16(b, 0, outLen);
    if (outLen == 2) {
      if (256 > 0) {
        // __char__@20
        return __char__(0);
      }
    }
    return __char__(0);
  }

  dynamic function fromCharCode(): <none> {
    if (0 <= code) {
      if (65536 > code) {
        if (55296 <= code) {
          if (code <= 57343) {
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown("Invalid unicode char " + code)
          }
        }
        // __char__@20
        return __char__(reg1);
      }
    }
    if (1114112 > reg1) {
      // alloc_bytes@25
      var b = alloc_bytes(6);
      code = reg1 - 65536;
      return __char__(reg1);
    }
    // thrown@23
    throw thrown(new String@13(code))
  }

  dynamic function fromUCS2(): <none> {
    return [missing expr];
  }

  dynamic function __char__(): <none> {
    if (256 > code) {
      var s = $String.CHARS[code];
      if (s == null) {
        // alloc_bytes@25
        var b = alloc_bytes(4);
        s = [missing expr];
        $String.CHARS[code] = s;
      }
      return s;
    }
    return s;
  }
}

class h2d.col.Collider {

  function contains(_: h2d.col.PointImpl): Bool {
    throw null
  }

  function collideCircle(_: h2d.col.Circle): Bool {
    throw null
  }

  function collideBounds(_: h2d.col.Bounds): Bool {
    throw null
  }
}

class h3d.col.Collider {

  function rayIntersection(bestMatch: h3d.col.Ray, _: Bool): Float {
    throw null
  }

  function contains(_: h3d.VectorImpl): Bool {
    throw null
  }

  function inFrustum(localMatrix: h3d.col.Frustum, _: h3d.MatrixImpl): Bool {
    throw null
  }

  function inSphere(_: h3d.col.Sphere): Bool {
    throw null
  }

  function dimension(): Float {
    throw null
  }

  function closestPoint(_: h3d.VectorImpl): h3d.VectorImpl {
    throw null
  }

  function makeDebugObj(): h3d.scene.Object {
    throw null
  }
}

class st.dat.Struct extends hxbit.BaseProxy {
  var : other;

  function unserializeInit() {
    throw null
  }

  function unserialize(_: hxbit.Serializer) {
    throw null
  }

  function serialize(_: hxbit.Serializer) {
    throw null
  }

  function markReferences(from: Int, _: other) {
    throw null
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    throw null
  }

  function getCLID(): Int {
    throw null
  }

  function clearReferences(_: Int) {
    throw null
  }
}

class shiro.physics.collision.broadphase.TreeVisitor {
  var stack: other;
  var inUse: Bool;

  function visitNode(_: other): Bool {
    throw null
  }

  function visitBody(_: other): Bool {
    throw null
  }
}

class shiro.physics.collision.shapes.ConvexShape extends shiro.physics.collision.shapes.Shape {

  function getSupportClass(): hl.Class {
    throw null
  }

  function getSupportFunction(scale: shiro.physics.collision.shapes.ConvexSupport, _: other) {
    support.<field0>(this, scale);
  }
}

class shiro.physics.collision.shapes.ConvexSupport {

  static function __constructor__(_: shiro.physics.collision.shapes.ConvexSupport) {}

  function init(scale: shiro.physics.collision.shapes.Shape, _: other) {
    throw null
  }

  function getSupportWithMargin(out: other, _: other) {
    throw null
  }

  function getSupport(out: other, _: other) {
    throw null
  }

  function getMargin(): Float {
    throw null
  }
}

class shiro.physics.utils.Profiler {

  function mark(_: <none>) {
    throw null
  }
}

class shiro.db.Database {
  var autoVersioning: Bool;
  var seed: other;
  var serverID: Int;
  var lastT: Int;
  var increment: Int;
  var incrementCount: Int;
  var deadlock: shiro.db.DataObject;

  dynamic function onUpdateFail(_: shiro.db.DataObject) {}

  dynamic function onFatalError(_: <none>) {
    // thrown@23
    throw thrown(msg)
  }

  static function __constructor__(serverID: shiro.db.Database, _: Int) {
    if (this.onUpdateFail == null) {
      // closure : onUpdateFail@13050
      this.onUpdateFail = this.onUpdateFail;
    }
    if (this.onFatalError == null) {
      // closure : onFatalError@13051
      this.onFatalError = this.onFatalError;
    }
    this.autoVersioning = true;
    this.serverID = serverID;
    if (0 <= serverID) {
    }
    if (131072 <= serverID) {
      // thrown@23
      throw thrown("Invalid ServerDB ID")
    }
    this.seed = serverID << 18;
    // random@386
    this.increment = random(262144);
    this.deadlock = new shiro.db.DataObject@854();
    this.deadlock.dataSize = -1;
  }

  function search(key: Int, onResult: haxe.io.Bytes, _: Function) {
    throw null
  }

  function searchSync(key: Int, _: haxe.io.Bytes): shiro.db.DataObject {
    throw null
  }

  function insert(_: shiro.db.DataObject) {
    throw null
  }

  function update(keyChanged: shiro.db.DataObject, _: Bool) {
    throw null
  }

  function updateParent(_: shiro.db.DataObject) {
    throw null
  }

  function delete(_: other) {
    throw null
  }

  function fetchImmediate(_: other): shiro.db.DataObject {
    throw null
  }

  function fetchAll(_: Int): hl.types.ArrayObj {
    throw null
  }

  function fetchChildren(_: other): hl.types.ArrayObj {
    throw null
  }

  function fetchAsync(onResult: other, _: Function) {
    throw null
  }

  function fetchAsyncMulti(onResult: hl.types.ArrayBytes_hl_I64, _: Function) {
    throw null
  }

  function fetchChildrenAsync(onResult: other, kind: Function, _: other) {
    throw null
  }

  function runBatch(_: Function) {
    cb();
  }

  function beginTransaction() {
    throw null
  }

  function commitTransaction(_: Function) {
    throw null
  }

  function rollbackTransaction() {
    throw null
  }

  function saveMeta(data: <none>, _: haxe.io.Bytes) {
    throw null
  }

  function loadMeta(onResult: <none>, _: Function) {
    throw null
  }

  function close() {
    throw null
  }

  function waitAsync() {}

  function genUID(): other {
    // getTime@418
    var t = now().getTime() / 1000 - 1656881152;
    if (t == this.lastT) {
      this.incrementCount++;
      this.incrementCount = this.incrementCount;
      if (this.incrementCount == 262144) {
        // println@454
        println("Too many inserts, sleeping 1s...");
        // sys_sleep@486
        sys_sleep(1);
        t++;
        this.lastT = t;
        this.incrementCount = 1;
      }
    } else {
      this.lastT = t;
      this.incrementCount = 1;
    }
    var thigh = t && 536870911;
    this.increment++;
    this.increment = this.increment;
    this.increment = this.increment && 262143;
    if (this.increment && 255 == 0) {
      this.increment++;
      this.increment = this.increment;
    }
    return thigh << 35 || this.seed || this.increment;
  }
}

class ent.b.ProductionBuilding extends ent.b.BaseBuilding {
  var lastSyncTime: Float;
  var progressTime: Float;
  var started: Bool;
  var productionTime: Float;
  var localProgressTime: Float;
  static var SYNC_TIME: Int;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.ProductionBuilding) {
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_lastSyncTime@21468
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_progressTime@21481
    reg6++;
    __ctx.inPos = reg6;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_started@21484
  }

  static function __constructor__(base: ent.b.ProductionBuilding, kind: ent.SpaceBase, _: <none>) {
    this.productionTime = -1;
    // __constructor__@5800
    __constructor__(this, base, kind);
    // getClass@15771
    if (getClass(this) == ent.b.$ProductionBuilding) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.ProductionBuilding) {
    // addFloat@5124
    __ctx.addFloat(__this.lastSyncTime);
    // addFloat@5124
    __ctx.addFloat(__this.progressTime);
    // addBool@5126
    __ctx.addBool(__this.started);
  }

  function getProduceTime(): Float {
    throw null
  }

  function produce() {
    throw null
  }

  function start() {}

  function stop() {}

  function get_productionTime(): Float {
    this.productionTime = this.getProduceTime();
    this.productionTime = 1000000000;
    return this.productionTime;
  }

  function onEnabled() {
    // set_progressTime@21481
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    // set_lastSyncTime@21468
    this.productionTime = -1;
  }

  function onDisabled() {
    // set_progressTime@21481
    this.localProgressTime = 0;
    if (this.started) {
      // set_started@21484
      // stop@21464
      this.stop();
    }
  }

  function set_lastSyncTime(_: Float): Float {
    if (this.lastSyncTime != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    this.lastSyncTime = v;
    this.localProgressTime = 0;
    return v;
  }

  function getProgress(): Float {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // isWorking@5755
      if (this.isWorking()) {
        // get_value@15807
        switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
          case 0:
          case 1:
        }
        this.localProgressTime = this.localProgressTime + 0 * this.network.powerEfficiency;
        this.productionTime = this.<field127>();
        this.productionTime = 1000000000;
        this.productionTime = this.<field127>();
        this.productionTime = 1000000000;
        this.localProgressTime = this.productionTime - this.progressTime;
      }
      // get_value@15807
      switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
        case 0:
        case 1:
      }
      this.lastSyncTime = get_value(st.$State.CURRENT_MODE).0.state.time;
    }
    this.productionTime = this.getProduceTime();
    this.productionTime = 1000000000;
    return this.progressTime + this.localProgressTime / this.productionTime;
  }

  function serverRegularUpdate(_: Float) {
    if (!this.started) {
      // set_started@21484
      this.start();
    }
    if (this.network != null) {
    }
    if (null != null) {
    }
    this.localProgressTime = this.localProgressTime + dt * 0;
    this.productionTime = this.getProduceTime();
    this.productionTime = 1000000000;
    this.localProgressTime = 0;
    // set_progressTime@21481
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    // set_lastSyncTime@21468
    this.produce();
    // hasServerRegularUpdate@5760
    if (this.hasServerRegularUpdate()) {
      this.start();
    } else {
      // set_started@21484
      // stop@21464
      this.stop();
    }
    // set_progressTime@21481
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    // set_lastSyncTime@21468
    this.localProgressTime = 0;
  }

  function getCLID(): Int {
    return ent.b.$ProductionBuilding.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5777
    this.serialize(__ctx);
    // doSerialize@21491
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5778
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.b.$ProductionBuilding.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5779
    this.markReferences(mark, from);
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5780
    this.clearReferences(mark);
  }

  function unserializeInit() {
    // unserializeInit@5781
    this.unserializeInit();
    this.productionTime = -1;
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5782
    this.unserialize(__ctx);
    // doUnserialize@21492
    doUnserialize(__ctx, this);
  }

  function __net_mark_lastSyncTime(_: Float): Float {
    if (this.lastSyncTime != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    return v;
  }

  function get_networkPropLastSyncTime(): Int {
    return 12;
  }

  function __net_mark_progressTime(_: Float): Float {
    if (this.progressTime != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    return v;
  }

  function set_progressTime(_: Float): Float {
    if (this.progressTime != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    this.progressTime = v;
    return v;
  }

  function get_networkPropProgressTime(): Int {
    return 13;
  }

  function __net_mark_started(_: Bool): Bool {
    if (this.started != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    return v;
  }

  function set_started(_: Bool): Bool {
    if (this.started != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    this.started = v;
    return v;
  }

  function get_networkPropStarted(): Int {
    return 14;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@5789
        this.networkSetBitCond(b);
      case 12:
        // networkSetBit@5031
        this.networkSetBit(12);
      case 13:
        // networkSetBit@5031
        this.networkSetBit(13);
      case 14:
        // networkSetBit@5031
        this.networkSetBit(14);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5792
    this.networkFlush(ctx);
    if (b1 && 4096 != 0) {
      // addFloat@5124
      ctx.addFloat(this.lastSyncTime);
    }
    if (b1 && 8192 != 0) {
      // addFloat@5124
      ctx.addFloat(this.progressTime);
    }
    if (b1 && 16384 != 0) {
      // addBool@5126
      ctx.addBool(this.started);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5793
    this.networkSync(ctx);
    if (this.__bits1 && 4096 != 0) {
      this.__host.isSyncingProperty = 12;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_lastSyncTime@21468
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8192 != 0) {
      this.__host.isSyncingProperty = 13;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_progressTime@21481
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16384 != 0) {
      this.__host.isSyncingProperty = 14;
      reg4++;
      ctx.inPos = reg4;
      // get@351
      if (ctx.input.get(ctx.inPos) != 0) {
      }
      // set_started@21484
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5794
    var mask = this.getVisibilityMask(groups) || 28672;
    return mask;
  }

  function networkGetName(isRPC: Int, _: other): <none> {
    isRPC = if (isRPC == null) {
      false;
    } else {
      isRPC;
    };
    if (isRPC) {
    }
    if (12 > id) {
      // networkGetName@5797
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "lastSyncTime";
        return "progressTime";
        return "started";
    }
  }
}

class hxd.DroppedFile {
  var file: <none>;

  static function __constructor__(file: hxd.DroppedFile, _: <none>) {
    this.file = file;
  }

  function getBytes(_: Function) {
    throw null
  }
}

