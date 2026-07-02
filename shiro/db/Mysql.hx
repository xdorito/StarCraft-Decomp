// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.db.$Mysql extends hl.Class {
  var LOG: Bool;
  var _UID: Int;
  var MAX_PACKET_SIZE: Int;

  dynamic function __constructor__(_: other) {
    if (this.onError == null) {
      // closure : onError@16794
      this.onError = this.onError;
    }
    if (this.onConnected == null) {
      // closure : onConnected@16795
      this.onConnected = this.onConnected;
    }
    if (this.onClose == null) {
      // closure : onClose@16796
      this.onClose = this.onClose;
    }
    this.resultFieldCount = 0;
    // alloc_bytes@14396
    // allocI32@53
    this.resultFieldTypes = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.resultFieldNames = <none>(alloc_array([missing expr], 0));
    this.resultCount = 0;
    // alloc_bytes@14396
    // allocI32@53
    this.resultOffsets = allocI32(alloc_bytes(0), 0);
    shiro.db.$Mysql._UID++;
    shiro.db.$Mysql._UID = shiro.db.$Mysql._UID;
    this.uid = shiro.db.$Mysql._UID;
    this.config = config;
    // alloc@350
    this.packetData = alloc(256);
    this.resultData = new mpman.net.Buffer@10720(null);
    this.buffer = new mpman.net.Buffer@10720(null);
    this.connect();
  }
}

class shiro.db.$MysqlRequest extends hl.Class {

  dynamic function __constructor__(cnx: <none>, _: shiro.db.Mysql) {
    // alloc_array@333
    // <none>@334
    this.paramsBytes = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocI64@58
    this.paramsInts = allocI64(alloc_bytes(0), 0);
    this.firstSend = true;
    this.nullFlags = 0;
    this.command = cmd;
    this.cnx = cnx;
  }
}

class shiro.db.$MysqlResult extends hl.Class {

  dynamic function __constructor__() {
    this.resultIndex = -1;
  }
}

class shiro.db.$MysqlQueue extends hl.Class {

  dynamic function __constructor__(_: other) {
    if (this.onReady == null) {
      // closure : onReady@16810
      this.onReady = this.onReady;
    }
    this.immediate = false;
    this.connectRetries = 0;
    this.prepareCache = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.queue = <none>(alloc_array([missing expr], 0));
    // __constructor__@16797
    __constructor__(this, config);
  }
}

class shiro.db._Mysql.$MysqlResultRequest extends hl.Class {

  dynamic function __constructor__() {
    this.nullFlags = 0;
    this.dataPos = 0;
    this.field = -1;
    // __constructor__@16837
    __constructor__(this);
  }
}

class shiro.db.Mysql {
  var uid: Int;
  var state: other;
  var sock: mpman.net.AsyncSocket;
  var config: other;
  var buffer: mpman.net.Buffer;
  var pos: Int;
  var maxPos: Int;
  var writePos: Int;
  var packetData: haxe.io.Bytes;
  var currentResult: shiro.db.MysqlResult;
  var currentRequest: shiro.db.MysqlRequest;
  var currentResultCallb: Function;
  var currentRequestCallb: Function;
  var currentReadyCallb: Function;
  var resultData: mpman.net.Buffer;
  var resultOffsets: hl.types.ArrayBytes_Int;
  var resultCount: Int;
  var resultFieldNames: hl.types.ArrayObj;
  var resultFieldTypes: hl.types.ArrayBytes_Int;
  var resultFieldCount: Int;
  var errorCode: Int;
  static var LOG: Bool;
  static var _UID: Int;
  static var MAX_PACKET_SIZE: Int;

  dynamic function onConnected() {}

  dynamic function onClose() {}

  dynamic function onError(_: <none>) {
    // thrown@23
    throw thrown(msg)
  }

  static function __constructor__(config: shiro.db.Mysql, _: other) {
    if (this.onError == null) {
      // closure : onError@16794
      this.onError = this.onError;
    }
    if (this.onConnected == null) {
      // closure : onConnected@16795
      this.onConnected = this.onConnected;
    }
    if (this.onClose == null) {
      // closure : onClose@16796
      this.onClose = this.onClose;
    }
    this.resultFieldCount = 0;
    // alloc_bytes@14396
    // allocI32@53
    this.resultFieldTypes = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.resultFieldNames = <none>(alloc_array([missing expr], 0));
    this.resultCount = 0;
    // alloc_bytes@14396
    // allocI32@53
    this.resultOffsets = allocI32(alloc_bytes(0), 0);
    shiro.db.$Mysql._UID++;
    shiro.db.$Mysql._UID = shiro.db.$Mysql._UID;
    this.uid = shiro.db.$Mysql._UID;
    this.config = config;
    // alloc@350
    this.packetData = alloc(256);
    this.resultData = new mpman.net.Buffer@10720(null);
    this.buffer = new mpman.net.Buffer@10720(null);
    this.connect();
  }

  function connect() {
    this.state = [unknown enum variant];
    // reset@16750
    this.reset();
    this.sock = new mpman.net.AsyncSocket@7184();
    if (this.config.port != null) {
    }
    // closure : <none>@41242
    // connect@16839
    connect(this.sock, new sys.net.Host@3957(this.config.host), 3306, false, this.<none>);
    // closure : <none>@41243
    this.sock.onData = this.<none>;
    // closure : error@16774
    if (this.error == null) {
    } else {
      // closure : <none>@21642
    }
    this.sock.onError = this.error.<none>;
    // closure : <none>@41244
    this.sock.onClose = this.<none>;
  }

  function reset() {
    this.currentReadyCallb = null;
    this.currentRequestCallb = null;
    this.currentResultCallb = null;
    this.currentRequest = null;
    this.currentResult = null;
  }

  function logStr(_: <none>) {
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // __add__@21
    // println@454
    println("[MYSQL:" + this.uid + "] " + str);
  }

  function onConnect(_: Bool) {
    if (!b) {
      // error@16774
      this.error("Connection failure");
    }
  }

  function selectDB(onReady: <none>, _: Function) {
    // beginPacket@16787
    this.beginPacket(null);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg7++;
    this.writePos = reg7;
    // set@352
    this.packetData.set(this.writePos, 2);
    // writeString@16784
    this.writeString(db);
    // sendPacket@16788
    this.sendPacket([unknown enum variant], null);
    this.currentReadyCallb = onReady;
  }

  function request(callb: <none>, _: Function) {
    if (shiro.db.$Mysql.LOG) {
      this.logStr(str);
    }
    // beginPacket@16787
    this.beginPacket(null);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg9++;
    this.writePos = reg9;
    // set@352
    this.packetData.set(this.writePos, 3);
    // writeString@16784
    this.writeString(str);
    // sendPacket@16788
    this.sendPacket([unknown enum variant], null);
    this.currentResultCallb = callb;
  }

  function readRequestAnswer() {
    var r = new shiro.db.MysqlResult@10721();
    // readVarInt@16785
    r.nfields = this.readVarInt();
    if (r.nfields == 0) {
      reg4++;
      this.pos = reg4;
      // get@351
      // readVarInt@16785
      r.nresults = this.readVarInt();
      // readVarInt@16785
      r.lastInsertId = this.readVarInt();
      if (shiro.db.$Mysql.LOG) {
        // itos@24
        // __alloc__@16
        // __add__@21
        this.logStr(r.nresults + " results");
      }
      var callb = this.currentResultCallb;
      this.currentResultCallb = null;
      this.state = [unknown enum variant];
      if (callb != null) {
        callb(r);
      }
      return;
    }
    this.currentResult = r;
    this.resultFieldCount = 0;
    this.resultCount = 0;
    // consume@16813
    this.resultData.consume(this.resultData.writePos - this.resultData.readPos);
    this.state = [unknown enum variant];
  }

  function readField() {
    // readVarInt@16785
    this.pos = this.pos + this.readVarInt();
    // readVarInt@16785
    this.pos = this.pos + this.readVarInt();
    // readVarInt@16785
    this.pos = this.pos + this.readVarInt();
    // readVarInt@16785
    this.pos = this.pos + this.readVarInt();
    // readStringVar@16772
    var name = this.readStringVar();
    // readVarInt@16785
    this.pos = this.pos + this.readVarInt();
    reg3++;
    this.pos = reg3;
    // get@351
    reg3++;
    this.pos = reg3;
    // get@351
    reg4++;
    this.pos = reg4;
    // get@351
    var charset = this.buffer.bytes.get(this.pos) || this.buffer.bytes.get(this.pos) << 8;
    // getInt32@361
    var length = this.buffer.bytes.getInt32(this.pos);
    this.pos = this.pos + 4;
    reg9++;
    this.pos = reg9;
    // get@351
    var type = this.buffer.bytes.get(this.pos);
    if (249 <= type) {
      if (type <= 251) {
        type = 252;
      }
    }
    var idx = this.resultFieldCount;
    idx++;
    this.resultFieldCount = idx;
    if (this.resultFieldNames.length <= idx) {
      // __expand@84
      this.resultFieldNames.__expand(idx);
    }
    this.resultFieldNames.array[idx] = name;
    if (this.resultFieldTypes.length <= idx) {
      // __expand@332
      this.resultFieldTypes.__expand(idx);
    }
    this.resultFieldTypes.bytes[idx << 2] = type;
  }

  function readResultFields() {
    var r = this.currentResult;
    // readField@16756
    this.readField();
    if (this.resultFieldCount == this.currentResult.nfields) {
      this.state = [unknown enum variant];
    }
  }

  function readResultOk() {
    reg5++;
    this.pos = reg5;
    // get@351
    if (this.buffer.bytes.get(this.pos) != 0) {
      // error@16774
      this.error("Invalid answer");
      return;
    }
    var r = this.currentResult;
    var callb = this.currentResultCallb;
    // readVarInt@16785
    r.nresults = this.readVarInt();
    // readVarInt@16785
    r.lastInsertId = this.readVarInt();
    this.currentResult = null;
    this.currentResultCallb = null;
    if (shiro.db.$Mysql.LOG) {
      // itos@24
      // __alloc__@16
      // __add__@21
      this.logStr(r.nresults + " results");
    }
    this.state = [unknown enum variant];
    if (callb != null) {
      callb(r);
    }
  }

  function readResultData() {
    var r = this.currentResult;
    reg6++;
    this.pos = reg6;
    // get@351
    if (this.buffer.bytes.get(this.pos) == 254) {
      var rq = this.currentRequest;
      r.data = this.resultData.bytes;
      r.offsets = this.resultOffsets;
      r.nresults = this.resultCount;
      if (rq == null) {
        r.fields = this.resultFieldNames;
        r.fieldsTypes = this.resultFieldTypes;
      } else {
        r.fields = rq.fields;
        r.fieldsTypes = rq.fieldsTypes;
      }
      var callb = this.currentResultCallb;
      this.currentResult = null;
      this.currentResultCallb = null;
      this.state = [unknown enum variant];
      if (shiro.db.$Mysql.LOG) {
        // getObject@16836
        // string@388
        // __add__@21
        this.logStr("> " + string(r.getObject(false)));
      }
      if (callb != null) {
        callb(r);
      }
      return;
    }
    this.pos--;
    this.pos = this.pos;
    var idx = this.resultCount;
    idx++;
    this.resultCount = idx;
    if (this.resultOffsets.length <= idx) {
      // __expand@332
      this.resultOffsets.__expand(idx);
    }
    this.resultOffsets.bytes[idx << 2] = this.resultData.writePos - this.resultData.readPos;
    var dataLen = this.maxPos - this.pos;
    // addData@16811
    this.resultData.addData(this.buffer.bytes, this.pos, dataLen);
  }

  function prepare(callb: <none>, _: Function) {
    // beginPacket@16787
    this.beginPacket(null);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg7++;
    this.writePos = reg7;
    // set@352
    this.packetData.set(this.writePos, 22);
    // writeString@16784
    this.writeString(str);
    // sendPacket@16788
    this.sendPacket([unknown enum variant], null);
    this.currentRequestCallb = callb;
    this.currentRequest = new shiro.db.MysqlRequest@10723(str, this);
  }

  function requestReady() {
    var rq = this.currentRequest;
    var callb = this.currentRequestCallb;
    this.currentRequest = null;
    this.currentRequestCallb = null;
    this.state = [unknown enum variant];
    if (callb != null) {
      callb(rq);
    }
  }

  function readPrepareAnswer() {
    reg5++;
    this.pos = reg5;
    // get@351
    if (this.buffer.bytes.get(this.pos) != 0) {
      // error@16774
      this.error("Invalid packet");
      return;
    }
    var rq = this.currentRequest;
    // getInt32@361
    this.pos = this.pos + 4;
    rq.uid = this.buffer.bytes.getInt32(this.pos);
    reg8++;
    this.pos = reg8;
    // get@351
    reg9++;
    this.pos = reg9;
    // get@351
    rq.nfields = this.buffer.bytes.get(this.pos) || this.buffer.bytes.get(this.pos) << 8;
    reg8++;
    this.pos = reg8;
    // get@351
    reg9++;
    this.pos = reg9;
    // get@351
    rq.nparams = this.buffer.bytes.get(this.pos) || this.buffer.bytes.get(this.pos) << 8;
    reg8++;
    this.pos = reg8;
    // get@351
    var waitCount = rq.nfields + rq.nparams;
    if (waitCount == 0) {
      // requestReady@16761
      this.requestReady();
      return;
    }
    this.resultFieldCount = 0;
    if (rq.nparams == 0) {
    }
    this.state = [unknown enum variant];
  }

  function readPrepareParams() {
    var rq = this.currentRequest;
    // readField@16756
    this.readField();
    if (this.resultFieldCount == rq.nparams) {
      // slice@67
      rq.params = this.resultFieldNames.slice(0, rq.nparams);
      // slice@306
      rq.paramsTypes = this.resultFieldTypes.slice(0, rq.nparams);
      this.resultFieldCount = 0;
      this.state = [unknown enum variant];
      if (rq.nfields == 0) {
        // requestReady@16761
        this.requestReady();
      }
    }
  }

  function readPrepareFields() {
    var rq = this.currentRequest;
    // readField@16756
    this.readField();
    if (this.resultFieldCount == rq.nfields) {
      // slice@67
      rq.fields = this.resultFieldNames.slice(0, rq.nfields);
      // slice@306
      rq.fieldsTypes = this.resultFieldTypes.slice(0, rq.nfields);
      // requestReady@16761
      this.requestReady();
    }
  }

  function requestPrepared(callb: shiro.db.MysqlRequest, _: Function) {
    if (shiro.db.$Mysql.LOG) {
      // getParams@16825
      // toString@566
      // __add__@21
      this.logStr(rq.command + rq.getParams().toString());
    }
    // beginPacket@16787
    this.beginPacket(null);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg12++;
    this.writePos = reg12;
    // set@352
    this.packetData.set(this.writePos, 23);
    // writeInt@16782
    this.writeInt(rq.uid);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg12++;
    this.writePos = reg12;
    // set@352
    this.packetData.set(this.writePos, 16);
    // writeInt@16782
    this.writeInt(1);
    if (rq.nparams <= 8) {
      // resizeWrite@16780
      this.resizeWrite(1);
      reg13++;
      this.writePos = reg13;
      // set@352
      this.packetData.set(this.writePos, rq.nullFlags);
    } else {
      if (rq.nparams <= 16) {
        // resizeWrite@16780
        this.resizeWrite(1);
        reg13++;
        this.writePos = reg13;
        // set@352
        this.packetData.set(this.writePos, rq.nullFlags);
        // resizeWrite@16780
        this.resizeWrite(1);
        reg13++;
        this.writePos = reg13;
        // set@352
        this.packetData.set(this.writePos, rq.nullFlags >> 8);
      } else {
        if (rq.nparams <= 24) {
          // resizeWrite@16780
          this.resizeWrite(1);
          reg13++;
          this.writePos = reg13;
          // set@352
          this.packetData.set(this.writePos, rq.nullFlags);
          // resizeWrite@16780
          this.resizeWrite(1);
          reg13++;
          this.writePos = reg13;
          // set@352
          this.packetData.set(this.writePos, rq.nullFlags >> 8);
          // resizeWrite@16780
          this.resizeWrite(1);
          reg13++;
          this.writePos = reg13;
          // set@352
          this.packetData.set(this.writePos, rq.nullFlags >> 16);
        } else {
          if (rq.nparams <= 32) {
            // resizeWrite@16780
            this.resizeWrite(1);
            reg13++;
            this.writePos = reg13;
            // set@352
            this.packetData.set(this.writePos, rq.nullFlags);
            // resizeWrite@16780
            this.resizeWrite(1);
            reg13++;
            this.writePos = reg13;
            // set@352
            this.packetData.set(this.writePos, rq.nullFlags >> 8);
            // resizeWrite@16780
            this.resizeWrite(1);
            reg13++;
            this.writePos = reg13;
            // set@352
            this.packetData.set(this.writePos, rq.nullFlags >> 16);
            // resizeWrite@16780
            this.resizeWrite(1);
            reg13++;
            this.writePos = reg13;
            // set@352
            this.packetData.set(this.writePos, rq.nullFlags >> 24);
          } else {
            // error@16774
            this.error("Too many params");
            return;
          }
        }
      }
    }
    if (rq.firstSend) {
      rq.firstSend = false;
      // resizeWrite@16780
      this.resizeWrite(1);
      reg12++;
      this.writePos = reg12;
      // set@352
      this.packetData.set(this.writePos, 1);
      while (rq.paramsTypes.length > 0) {
        if (rq.paramsTypes.length <= 0) {
          var t = 0;
        }
        t = rq.paramsTypes.bytes[0 << 2];
        0++;
        // resizeWrite@16780
        this.resizeWrite(1);
        reg17++;
        this.writePos = reg17;
        // set@352
        this.packetData.set(this.writePos, t);
        // resizeWrite@16780
        this.resizeWrite(1);
        reg17++;
        this.writePos = reg17;
        // set@352
        this.packetData.set(this.writePos, 0);
      }
    } else {
      // resizeWrite@16780
      this.resizeWrite(1);
      reg12++;
      this.writePos = reg12;
      // set@352
      this.packetData.set(this.writePos, 0);
    }
    while (rq.paramsTypes.length > 0) {
      if (rq.paramsTypes.length <= 0) {
        t = 0;
      }
      t = rq.paramsTypes.bytes[0 << 2];
      var i = 0;
      i++;
      if (rq.nullFlags && 1 << i != 0) {
        continue;
      }
      switch (t) {
        default:
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Don't know how to encode #" + t)
          // resizeWrite@16780
          this.resizeWrite(1);
          reg19++;
          this.writePos = reg19;
          if (rq.paramsInts.length <= i) {
          }
          // set@352
          this.packetData.set(this.writePos, rq.paramsInts.bytes[i << 3]);
        case 2:
          // resizeWrite@16780
          this.resizeWrite(2);
          if (rq.paramsInts.length <= i) {
          }
          var v = rq.paramsInts.bytes[i << 3];
          reg20++;
          this.writePos = reg20;
          // set@352
          this.packetData.set(this.writePos, v);
          reg20++;
          this.writePos = reg20;
          // set@352
          this.packetData.set(this.writePos, v >> 8);
        case 3:
          // resizeWrite@16780
          this.resizeWrite(4);
          if (rq.paramsInts.length <= i) {
          }
          v = rq.paramsInts.bytes[i << 3];
          // setInt32@363
          this.packetData.setInt32(this.writePos, v);
          this.writePos = this.writePos + 4;
        case 4:
          // resizeWrite@16780
          this.resizeWrite(4);
          if (rq.paramsInts.length <= i) {
          }
          v = rq.paramsInts.bytes[i << 3];
          // setInt32@363
          this.packetData.setInt32(this.writePos, v);
          this.writePos = this.writePos + 4;
        case 5:
          // resizeWrite@16780
          this.resizeWrite(8);
          if (rq.paramsInts.length <= i) {
            v = 0;
          }
          v = rq.paramsInts.bytes[i << 3];
          // setInt32@363
          this.packetData.setInt32(this.writePos + 4, v >> 32);
          // setInt32@363
          this.packetData.setInt32(this.writePos, v);
          this.writePos = this.writePos + 8;
        case 8:
          // resizeWrite@16780
          this.resizeWrite(8);
          if (rq.paramsInts.length <= i) {
          }
          // setInt32@363
          this.packetData.setInt32(this.writePos + 4, rq.paramsInts.bytes[i << 3] >> 32);
          // setInt32@363
          this.packetData.setInt32(this.writePos, rq.paramsInts.bytes[i << 3]);
          this.writePos = this.writePos + 8;
        case 252:
          if (rq.paramsBytes.length <= i) {
            v = null;
          }
          v = rq.paramsBytes.array[i];
          if (v == null) {
            // alloc@350
            v = alloc(0);
          }
          var len = v.length;
          // resizeWrite@16780
          this.resizeWrite(len + 5);
          if (len <= 251) {
            reg20++;
            this.writePos = reg20;
            // set@352
            this.packetData.set(this.writePos, len);
          }
          if (65536 > len) {
            reg20++;
            this.writePos = reg20;
            // set@352
            this.packetData.set(this.writePos, 252);
            if (this.packetData.length <= this.writePos + 1) {
              // thrown@23
              throw thrown([unknown enum variant])
            }
            this.writePos = this.writePos + 2;
          }
          reg20++;
          this.writePos = reg20;
          // set@352
          this.packetData.set(this.writePos, 254);
          // setInt32@363
          this.packetData.setInt32(this.writePos, len);
          this.writePos = this.writePos + 4;
          // blit@353
          blit(this.packetData, this.writePos, v, 0, len);
          this.writePos = this.writePos + len;
      }
    }
    this.currentRequest = rq;
    this.currentResultCallb = callb;
    this.currentResult = new shiro.db._Mysql.MysqlResultRequest@35723();
    // consume@16813
    this.resultData.consume(this.resultData.writePos - this.resultData.readPos);
    this.resultCount = 0;
    if (rq.nfields == 0) {
    }
    // sendPacket@16788
    this.sendPacket([unknown enum variant], null);
  }

  function readPrepareResultFieldCount() {
    reg5++;
    this.pos = reg5;
    // get@351
    if (this.buffer.bytes.get(this.pos) != this.currentRequest.nfields) {
      // error@16774
      this.error("assert");
      return;
    }
    this.resultFieldCount = 0;
    this.state = [unknown enum variant];
  }

  function readPrepareResultField() {
    this.resultFieldCount++;
    this.resultFieldCount = this.resultFieldCount;
    if (this.resultFieldCount == this.currentRequest.nfields) {
      this.state = [unknown enum variant];
    }
  }

  function readByte(): Int {
    reg4++;
    this.pos = reg4;
    // get@351
    return this.buffer.bytes.get(this.pos);
  }

  function readInt(): Int {
    // getInt32@361
    var v = this.buffer.bytes.getInt32(this.pos);
    this.pos = this.pos + 4;
    return v;
  }

  function readString(): <none> {
    var start = this.pos;
    while (this.buffer.bytes.get(this.pos) != 0) {
      reg5++;
      this.pos = reg5;
      // get@351
      if (this.pos == this.maxPos) {
        break;
      }
    }
    if (this.pos == this.maxPos) {
    }
    // getString@364
    return this.buffer.bytes.getString(start, this.pos - 1 - start, null);
  }

  function skipStringVar() {
    // readVarInt@16785
    var len = this.readVarInt();
    this.pos = this.pos + len;
  }

  function readStringVar(): <none> {
    // readVarInt@16785
    var len = this.readVarInt();
    // getString@364
    var str = this.buffer.bytes.getString(this.pos, len, null);
    this.pos = this.pos + len;
    return str;
  }

  function readBytes(_: Int): haxe.io.Bytes {
    if (this.pos + len > this.maxPos) {
      return null;
    }
    // sub@355
    var b = this.buffer.bytes.sub(this.pos, len);
    this.pos = this.pos + len;
    return b;
  }

  function error(_: <none>) {
    // close@16792
    this.close();
    this.onError(msg);
  }

  function checkError(): Bool {
    if (this.pos > this.maxPos) {
      // error@16774
      this.error("Invalid packet");
      return true;
    }
    return false;
  }

  function readUI16(): Int {
    reg4++;
    this.pos = reg4;
    // get@351
    reg5++;
    this.pos = reg5;
    // get@351
    return this.buffer.bytes.get(this.pos) || this.buffer.bytes.get(this.pos) << 8;
  }

  function readHandshake() {
    reg4++;
    this.pos = reg4;
    // get@351
    var version = this.buffer.bytes.get(this.pos);
    if (version == 255) {
      // error@16774
      this.error("Invalid handshake version");
      return;
    }
    // readString@16770
    var serverVersion = this.readString();
    // getInt32@361
    var threadId = this.buffer.bytes.getInt32(this.pos);
    this.pos = this.pos + 4;
    // readBytes@16773
    var scramble = this.readBytes(8);
    reg10++;
    this.pos = reg10;
    // get@351
    reg10++;
    this.pos = reg10;
    // get@351
    reg11++;
    this.pos = reg11;
    // get@351
    var flags = this.buffer.bytes.get(this.pos) || this.buffer.bytes.get(this.pos) << 8;
    reg11++;
    this.pos = reg11;
    // get@351
    var charset = this.buffer.bytes.get(this.pos);
    reg12++;
    this.pos = reg12;
    // get@351
    reg13++;
    this.pos = reg13;
    // get@351
    var status = this.buffer.bytes.get(this.pos) || this.buffer.bytes.get(this.pos) << 8;
    reg14++;
    this.pos = reg14;
    // get@351
    reg15++;
    this.pos = reg15;
    // get@351
    flags = flags || this.buffer.bytes.get(this.pos) || this.buffer.bytes.get(this.pos) << 8 << 16;
    reg13++;
    this.pos = reg13;
    // get@351
    // readBytes@16773
    if (flags && 512 == 0) {
      // error@16774
      this.error("Unsupported protocol");
      return;
    }
    // readBytes@16773
    var scramble2 = this.readBytes(12);
    reg14++;
    this.pos = reg14;
    // get@351
    // concat@16779
    scramble = this.concat(scramble, scramble2);
    // checkError@16775
    if (this.checkError()) {
      return;
    }
    flags = 0;
    flags = flags || 512;
    flags = flags || 8192;
    flags = flags || 32768;
    flags = flags || 16777216;
    flags = flags || 262144;
    // beginPacket@16787
    this.beginPacket(true);
    // writeInt@16782
    this.writeInt(flags);
    // writeInt@16782
    this.writeInt(shiro.db.$Mysql.MAX_PACKET_SIZE);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, charset);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    // writeString@16784
    this.writeString(this.config.user);
    // encryptPassword@16790
    var hpass = this.encryptPassword(this.config.pass, scramble);
    // writeVarInt@16786
    this.writeVarInt(hpass.length);
    // writeBytes@16783
    this.writeBytes(hpass);
    // resizeWrite@16780
    this.resizeWrite(1);
    reg15++;
    this.writePos = reg15;
    // set@352
    this.packetData.set(this.writePos, 0);
    this.state = [unknown enum variant];
    // sendPacket@16788
    this.sendPacket([unknown enum variant], 1);
  }

  function readError(): <none> {
    while (ecode == 65535) {
      // checkError@16775
      if (!this.checkError()) {
        reg5++;
        this.pos = reg5;
        // get@351
      }
      if (this.buffer.bytes.get(this.pos) != 255) {
        return "Unknown error";
      }
      reg7++;
      this.pos = reg7;
      // get@351
      reg8++;
      this.pos = reg8;
      // get@351
      var ecode = this.buffer.bytes.get(this.pos) || this.buffer.bytes.get(this.pos) << 8;
    }
    this.errorCode = ecode;
    reg7++;
    this.pos = reg7;
    // get@351
    if (this.buffer.bytes.get(this.pos) == 35) {
      this.pos = this.pos + 5;
    } else {
      this.pos--;
      this.pos = this.pos;
    }
    // readString@16770
    if (this.readString() != null) {
      return this.readString();
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    return "Error #" + ecode;
  }

  function concat(b: haxe.io.Bytes, _: haxe.io.Bytes): haxe.io.Bytes {
    // alloc@350
    var out = alloc(a.length + b.length);
    // blit@353
    blit(out, 0, a, 0, a.length);
    // blit@353
    blit(out, a.length, b, 0, b.length);
    return out;
  }

  function resizeWrite(_: Int) {
    if (this.writePos + len > this.packetData.length) {
      var grow = this.packetData.length;
      while (this.writePos + len > grow) {
        grow = grow * 3 >> 1;
      }
      // alloc@350
      var newData = alloc(grow);
      // blit@353
      blit(newData, 0, this.packetData, 0, this.writePos);
      this.packetData = newData;
    }
  }

  function writeByte(_: Int) {
    // resizeWrite@16780
    this.resizeWrite(1);
    reg5++;
    this.writePos = reg5;
    // set@352
    this.packetData.set(this.writePos, v);
  }

  function writeInt(_: Int) {
    // resizeWrite@16780
    this.resizeWrite(4);
    // setInt32@363
    this.packetData.setInt32(this.writePos, v);
    this.writePos = this.writePos + 4;
  }

  function writeBytes(_: haxe.io.Bytes) {
    // resizeWrite@16780
    this.resizeWrite(b.length);
    // blit@353
    blit(this.packetData, this.writePos, b, 0, b.length);
    this.writePos = this.writePos + b.length;
  }

  function writeString(_: <none>) {
    // ofString@368
    // writeBytes@16783
    this.writeBytes(ofString(s, null));
    // resizeWrite@16780
    this.resizeWrite(1);
    reg6++;
    this.writePos = reg6;
    // set@352
    this.packetData.set(this.writePos, 0);
  }

  function readVarInt(): Int {
    reg4++;
    this.pos = reg4;
    // get@351
    var v = this.buffer.bytes.get(this.pos);
    if (v <= 251) {
      return v;
    }
    if (v == 252) {
      reg5++;
      this.pos = reg5;
      // get@351
      reg6++;
      this.pos = reg6;
      // get@351
      return this.buffer.bytes.get(this.pos) || this.buffer.bytes.get(this.pos) << 8;
    }
    if (v == 253) {
      reg5++;
      this.pos = reg5;
      // get@351
      reg6++;
      this.pos = reg6;
      // get@351
      reg6++;
      this.pos = reg6;
      // get@351
      return this.buffer.bytes.get(this.pos) || this.buffer.bytes.get(this.pos) << 8 || this.buffer.bytes.get(this.pos) << 16;
    }
    // getInt32@361
    v = this.buffer.bytes.getInt32(this.pos);
    this.pos = this.pos + 4;
    this.pos = this.pos + 4;
    return v;
  }

  function writeVarInt(_: Int) {
    if (0 > v) {
      // thrown@23
      throw thrown("assert")
    }
    if (v <= 251) {
      // resizeWrite@16780
      this.resizeWrite(1);
      reg4++;
      this.writePos = reg4;
      // set@352
      this.packetData.set(this.writePos, v);
    } else {
      if (65536 > v) {
        // resizeWrite@16780
        this.resizeWrite(1);
        reg4++;
        this.writePos = reg4;
        // set@352
        this.packetData.set(this.writePos, 252);
        // resizeWrite@16780
        this.resizeWrite(1);
        reg4++;
        this.writePos = reg4;
        // set@352
        this.packetData.set(this.writePos, v && 255);
        // resizeWrite@16780
        this.resizeWrite(1);
        reg4++;
        this.writePos = reg4;
        // set@352
        this.packetData.set(this.writePos, v >> 8);
      } else {
        if (16777216 > v) {
          // resizeWrite@16780
          this.resizeWrite(1);
          reg4++;
          this.writePos = reg4;
          // set@352
          this.packetData.set(this.writePos, 253);
          // resizeWrite@16780
          this.resizeWrite(1);
          reg4++;
          this.writePos = reg4;
          // set@352
          this.packetData.set(this.writePos, v && 255);
          // resizeWrite@16780
          this.resizeWrite(1);
          reg4++;
          this.writePos = reg4;
          // set@352
          this.packetData.set(this.writePos, v >> 8);
          // resizeWrite@16780
          this.resizeWrite(1);
          reg4++;
          this.writePos = reg4;
          // set@352
          this.packetData.set(this.writePos, v >> 16);
        } else {
          // resizeWrite@16780
          this.resizeWrite(1);
          reg4++;
          this.writePos = reg4;
          // set@352
          this.packetData.set(this.writePos, 254);
          // writeInt@16782
          this.writeInt(v);
        }
      }
    }
  }

  function beginPacket(_: other) {
    answer = if (answer == null) {
      false;
    } else {
      answer;
    };
    if (!answer) {
      if (this.state != [unknown enum variant]) {
        // thrown@23
        throw thrown("Cannot request while another one is processing")
      }
    }
    this.writePos = 0;
    // writeInt@16782
    this.writeInt(0);
  }

  function sendPacket(packetId: other, _: other) {
    packetId = if (packetId == null) {
      0;
    } else {
      packetId;
    };
    if (this.sock != null) {
      if (this.state != [unknown enum variant]) {
        // thrown@23
        throw thrown("Cannot send data while no other data received")
      }
      this.state = state;
      // setInt32@363
      this.packetData.setInt32(0, packetId << 24 || this.writePos - 4);
      // write@16844
      this.sock.write(this.packetData, 0, this.writePos);
      this.writePos = 0;
    }
  }

  function processPackets() {
    while (true) {
      if (this.buffer.writePos - this.buffer.readPos <= 4) {
        break;
      }
      // getInt32@361
      var header = this.buffer.bytes.getInt32(this.buffer.readPos);
      var seq = header >> 24;
      var size = header && 16777215;
      var totSize = 4 + size;
      if (totSize > this.buffer.writePos - this.buffer.readPos) {
        break;
      }
      this.pos = this.buffer.readPos + 4;
      this.maxPos = this.pos + size;
      // consume@16813
      this.buffer.consume(totSize);
      var skip = false;
      if (this.state != [unknown enum variant]) {
        reg12++;
        this.pos = reg12;
        // get@351
        var err = this.buffer.bytes.get(this.pos);
        this.pos--;
        this.pos = this.pos;
        if (err == 255) {
          // reset@16750
          this.reset();
          if (this.state == [unknown enum variant]) {
            // close@16792
            this.close();
          }
          this.state = [unknown enum variant];
          // readError@16778
          this.onError(this.readError());
          if (this.sock == null) {
            break;
          }
          continue;
        }
      }
      switch (this.state.constructorIndex) {
        case 0:
        case 1:
          // readHandshake@16777
          this.readHandshake();
        case 2:
          this.state = [unknown enum variant];
          this.onConnected();
        case 3:
          // error@16774
          this.error("Unkown packet");
        case 4:
          reg12++;
          this.pos = reg12;
          // get@351
          if (this.buffer.bytes.get(this.pos) != 0) {
            // error@16774
            this.error("Invalid answer");
          }
          var callb = this.currentReadyCallb;
          this.currentReadyCallb = null;
          this.state = [unknown enum variant];
          if (callb != null) {
            callb();
          }
        case 5:
          // readRequestAnswer@16755
          this.readRequestAnswer();
        case 6:
          // readResultFields@16757
          this.readResultFields();
        case 7:
          // readResultData@16759
          this.readResultData();
        case 8:
          // readResultOk@16758
          this.readResultOk();
        case 9:
          // readPrepareAnswer@16762
          this.readPrepareAnswer();
        case 10:
          // readPrepareParams@16763
          this.readPrepareParams();
        case 11:
          // readPrepareFields@16764
          this.readPrepareFields();
        case 12:
          // readPrepareResultField@16767
          this.readPrepareResultField();
        case 13:
          // readPrepareResultFieldCount@16766
          this.readPrepareResultFieldCount();
      }
      if (this.sock == null) {
        break;
      }
    }
  }

  function encryptPassword(scramble: <none>, _: haxe.io.Bytes): haxe.io.Bytes {
    // ofString@368
    // make@16331
    var hpass1 = make(ofString(pass, null));
    // make@16331
    var hpass2 = make(hpass1);
    // concat@16779
    // make@16331
    var h = make(this.concat(scramble, hpass2));
    while (h.length > 0) {
      var i = 0;
      i++;
      // get@351
      // get@351
      // set@352
      h.set(i, h.get(i) ^ hpass1.get(i));
    }
    return h;
  }

  function get_connected(): Bool {
    if (3 <= this.state.constructorIndex) {
    }
    return false;
  }

  function close() {
    this.state = [unknown enum variant];
    if (this.sock != null) {
      // close@16848
      this.sock.close();
      this.sock = null;
    }
  }

  function isReady(): Bool {
    if (this.state == [unknown enum variant]) {
    }
    return false;
  }
}

class shiro.db.MysqlResult {
  var nresults: Int;
  var nfields: Int;
  var fields: hl.types.ArrayObj;
  var fieldsTypes: hl.types.ArrayBytes_Int;
  var lastInsertId: Int;
  var callb: Function;
  var data: haxe.io.Bytes;
  var offsets: hl.types.ArrayBytes_Int;
  var resultIndex: Int;

  static function __constructor__(_: shiro.db.MysqlResult) {
    this.resultIndex = -1;
  }

  function getLastInsertId(): Int {
    return this.lastInsertId;
  }

  function nextResult(): Bool {
    this.resultIndex++;
    this.resultIndex = this.resultIndex;
    if (this.nresults > this.resultIndex) {
    }
    return false;
  }

  function isNull(_: Int): Bool {
    var size = 0;
    // getFieldPos@16835
    var pos = this.getFieldPos(index, size);
    if (0 > size) {
    }
    return false;
  }

  function getInt(_: Int): Int {
    var size = 0;
    // getFieldPos@16835
    var pos = this.getFieldPos(index, size);
    if (0 > size) {
      return 0;
    }
    var v = 0;
    var m = 1;
    // get@351
    if (this.data.get(pos) == 45) {
      m = -1;
      pos++;
      size = size - 1;
    }
    var i = 0;
    while (size > i) {
      i++;
      v = v * 10;
      reg11++;
      // get@351
      v = v + this.data.get(pos) - 48;
    }
    return v * m;
  }

  function getFloat(_: Int): Float {
    var str = this.getString(index);
    if (str == null) {
      return 0;
    }
    // parseFloat@390
    return parseFloat(str);
  }

  function getInt64(_: Int): other {
    var size = 0;
    // getFieldPos@16835
    var pos = this.getFieldPos(index, size);
    if (0 > size) {
      return 0;
    }
    var v = 0;
    var m = 1;
    // get@351
    if (this.data.get(pos) == 45) {
      m = -1;
      pos++;
      size = size - 1;
    }
    var i = 0;
    while (size > i) {
      i++;
      v = v * 10;
      reg10++;
      // get@351
      v = v + this.data.get(pos) - 48;
    }
    return v * m;
  }

  function getBytes(copy: Int, _: other): haxe.io.Bytes {
    copy = if (copy == null) {
      true;
    } else {
      copy;
    };
    var size = 0;
    // getFieldPos@16835
    var pos = this.getFieldPos(index, size);
    if (0 > size) {
      return null;
    }
    if (!copy) {
      return new haxe.io.Bytes@51(this.data.b, size);
    }
    // sub@355
    return this.data.sub(pos, size);
  }

  function getString(_: Int): <none> {
    var size = 0;
    // getFieldPos@16835
    var pos = this.getFieldPos(index, size);
    if (0 > size) {
      return null;
    }
    // getString@364
    return this.data.getString(pos, size, null);
  }

  function getFieldPos(rsize: Int, _: other): Int {
    var pos = if (this.offsets.length <= this.resultIndex) {
      0;
    } else {
      this.offsets.bytes[pos << 2];
    };
    while (true) {
      reg5++;
      // get@351
      var size = this.data.get(pos);
      if (size > 251) {
        if (size == 252) {
          reg9++;
          // get@351
          reg10++;
          // get@351
          size = this.data.get(reg5) || this.data.get(reg9) << 8;
        }
        if (size == 253) {
          reg9++;
          // get@351
          reg10++;
          // get@351
          reg10++;
          // get@351
          size = this.data.get(reg10) || this.data.get(reg9) << 8 || this.data.get(reg10) << 16;
        }
        // getInt32@361
        size = this.data.getInt32(reg10) + 4;
      }
      if (index == 0) {
        if (size == 251) {
        }
        rsize = size;
        return reg10;
      }
      index--;
      pos = reg10 + reg9;
    }
    return 0;
  }

  function getObject(_: other): Dynamic {
    next = if (next == null) {
      true;
    } else {
      next;
    };
    if (next) {
      if (!this.nextResult()) {
        return null;
      }
    } else {
      if (this.nresults == 0) {
        return null;
      }
    }
    var o = new dynobj@10325();
    while (this.fields.length > 0) {
      if (this.fields.length <= 0) {
        var f = null;
      }
      f = this.fields.array[0];
      var i = 0;
      i++;
      if (this.isNull(i)) {
        continue;
      }
      if (this.fieldsTypes.length <= i) {
        var t = 0;
      }
      t = this.fieldsTypes.bytes[i << 2];
      switch (t) {
        default:
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Invalid type " + i)
          var val = this.getInt(reg19);
        case 4:
          val = this.getFloat(reg19);
        case 8:
          val = this.getInt64(reg19);
        case 252:
          val = this.getBytes(reg19, null);
        case 253:
          val = this.getString(reg19);
      }
      // setField@15989
      setField(o, f, val);
    }
    return o;
  }
}

class shiro.db.MysqlRequest {
  var command: <none>;
  var uid: Int;
  var nfields: Int;
  var nparams: Int;
  var nullFlags: Int;
  var cnx: shiro.db.Mysql;
  var firstSend: Bool;
  var paramsInts: hl.types.ArrayBytes_hl_I64;
  var paramsBytes: hl.types.ArrayObj;
  var fields: hl.types.ArrayObj;
  var fieldsTypes: hl.types.ArrayBytes_Int;
  var params: hl.types.ArrayObj;
  var paramsTypes: hl.types.ArrayBytes_Int;

  static function __constructor__(cmd: shiro.db.MysqlRequest, cnx: <none>, _: shiro.db.Mysql) {
    // alloc_array@333
    // <none>@334
    this.paramsBytes = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocI64@58
    this.paramsInts = allocI64(alloc_bytes(0), 0);
    this.firstSend = true;
    this.nullFlags = 0;
    this.command = cmd;
    this.cnx = cnx;
  }

  function isNull(_: Int): Bool {
    if (this.nullFlags && 1 << param != 0) {
    }
    return false;
  }

  function setNull(_: Int) {
    this.nullFlags = this.nullFlags || 1 << param;
  }

  function unsetNull(_: Int) {
    this.nullFlags = this.nullFlags && 1 << param ^ -1;
  }

  function setInt(value: Int, _: Int) {
    if (this.paramsInts.length <= param) {
      // __expand@162
      this.paramsInts.__expand(param);
    }
    this.paramsInts.bytes[param << 3] = value;
  }

  function setInt64(value: Int, _: other) {
    if (this.paramsInts.length <= param) {
      // __expand@162
      this.paramsInts.__expand(param);
    }
    this.paramsInts.bytes[param << 3] = value;
  }

  function setFloat(v: Int, _: Float) {
    // floatToI32@16012
    if (this.paramsInts.length <= param) {
      // __expand@162
      this.paramsInts.__expand(param);
    }
    this.paramsInts.bytes[param << 3] = floatToI32(v);
  }

  function setDouble(v: Int, _: Float) {
    // doubleToI64@16013
    if (this.paramsInts.length <= param) {
      // __expand@162
      this.paramsInts.__expand(param);
    }
    this.paramsInts.bytes[param << 3] = doubleToI64(v);
  }

  function setBytes(value: Int, _: haxe.io.Bytes) {
    if (this.paramsBytes.length <= param) {
      // __expand@84
      this.paramsBytes.__expand(param);
    }
    this.paramsBytes.array[param] = value;
  }

  function setString(value: Int, _: <none>) {
    // ofString@368
    if (this.paramsBytes.length <= param) {
      // __expand@84
      this.paramsBytes.__expand(param);
    }
    this.paramsBytes.array[param] = ofString(value, null);
  }

  function request(_: Function) {
    // requestPrepared@16765
    this.cnx.requestPrepared(this, callb);
  }

  function getParams(): hl.types.ArrayDyn {
    // alloc_array@333
    // <none>@334
    // alloc@626
    var arr = alloc(<none>(alloc_array([missing expr], 0)), true);
    while (this.params.length > 0) {
      var i = 0;
      i++;
      if (this.nullFlags && 1 << i != 0) {
        continue;
      }
      if (this.paramsTypes.length <= i) {
        var t = 0;
      }
      t = this.paramsTypes.bytes[i << 2];
      switch (t) {
        default:
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Invalid type " + i)
          if (this.paramsInts.length <= reg12) {
          }
          // i32ToFloat@22700
          var val = i32ToFloat(this.paramsInts.bytes[reg12 << 3]);
        case 5:
          if (this.paramsInts.length <= reg12) {
            i = 0;
          }
          i = this.paramsInts.bytes[reg12 << 3];
          // i64ToDouble@30872
          val = i64ToDouble(i, i >> 32);
        case 1:
          if (this.paramsInts.length <= reg12) {
          }
          val = this.paramsInts.bytes[reg12 << 3];
        case 252:
          if (this.paramsBytes.length <= reg12) {
          }
          val = this.paramsBytes.array[reg12];
        case 253:
          if (this.paramsBytes.length <= reg12) {
          }
          // toString@365
          val = this.paramsBytes.array[reg12].toString();
      }
      // push@559
    }
    return arr;
  }
}

// <failed to decompile class shiro.db.MysqlQueue>

class shiro.db._Mysql.MysqlResultRequest extends shiro.db.MysqlResult {
  var field: Int;
  var dataPos: Int;
  var nullFlags: Int;

  static function __constructor__(_: shiro.db._Mysql.MysqlResultRequest) {
    this.nullFlags = 0;
    this.dataPos = 0;
    this.field = -1;
    // __constructor__@16837
    __constructor__(this);
  }

  function setField(_: Int) {
    if (index != this.field) {
      // resetField@41235
      this.resetField(index);
    }
  }

  function isNull(_: Int): Bool {
    if (0 > this.field) {
      if (0 != this.field) {
        // resetField@41235
        this.resetField(0);
      }
    }
    if (this.nullFlags && 1 << index != 0) {
    }
    return false;
  }

  function invalidType(): Dynamic {
    if (this.fieldsTypes.length <= this.field) {
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    // thrown@23
    throw thrown("Invalid type " + this.fieldsTypes.bytes[0 << 2])
  }

  function resetField(_: Int) {
    if (this.offsets.length <= this.resultIndex) {
    }
    var pos = this.offsets.bytes[0 << 2] + 1;
    switch (this.fields.length + 7 + 2 >> 3) {
      default:
        // thrown@23
        throw thrown("TODO")
        reg4++;
        // get@351
        this.nullFlags = this.data.get(pos);
      case 2:
        reg4++;
        // get@351
        reg8++;
        // get@351
        this.nullFlags = this.data.get(reg4) || this.data.get(reg4) << 8;
      case 3:
        reg4++;
        // get@351
        reg8++;
        // get@351
        reg8++;
        // get@351
        this.nullFlags = this.data.get(reg8) || this.data.get(reg4) << 8 || this.data.get(reg8) << 8;
      case 4:
        // getInt32@361
        this.nullFlags = this.data.getInt32(reg8);
        pos = reg8 + 4;
    }
    this.nullFlags = this.nullFlags >> 2;
    var idx = 0;
    while (index > idx) {
      // isNull@41233
      if (this.isNull(idx)) {
        idx++;
        continue;
      }
      if (this.fieldsTypes.length <= idx) {
      }
      switch (this.fieldsTypes.bytes[idx << 2]) {
        default:
          this.field = idx;
          // invalidType@41234
        case 1:
          pos++;
        case 2:
          pos = pos + 2;
        case 3:
          pos = pos + 4;
        case 5:
          pos = pos + 8;
        case 252:
          reg8++;
          // get@351
          var size = this.data.get(pos);
          if (size > 251) {
            if (size == 252) {
              reg12++;
              // get@351
              reg14++;
              // get@351
              size = this.data.get(reg8) || this.data.get(reg12) << 8;
            }
            if (size == 253) {
              reg12++;
              // get@351
              reg14++;
              // get@351
              reg14++;
              // get@351
              size = this.data.get(reg14) || this.data.get(reg12) << 8 || this.data.get(reg14) << 16;
            }
            // getInt32@361
            size = this.data.getInt32(reg14) + 4;
          }
          pos = reg14 + size;
      }
      idx++;
    }
    this.field = index;
    this.dataPos = pos;
  }

  function getFloat(_: Int): Float {
    if (index != this.field) {
      // resetField@41235
      this.resetField(index);
    }
    // isNull@41233
    if (this.isNull(index)) {
      return 0;
    }
    if (this.fieldsTypes.length <= index) {
    }
    switch (this.fieldsTypes.bytes[index << 2]) {
      default:
        // getInt@41237
        return this.getInt(index);
        this.field++;
        this.field = this.field;
        // getFloat@358
        var v = this.data.getFloat(this.dataPos);
        this.dataPos = this.dataPos + 4;
        return v;
        this.field++;
        this.field = this.field;
        // getDouble@357
        v = this.data.getDouble(this.dataPos);
        this.dataPos = this.dataPos + 8;
        return v;
    }
  }

  function getInt(_: Int): Int {
    if (index != this.field) {
      // resetField@41235
      this.resetField(index);
    }
    // isNull@41233
    if (this.isNull(index)) {
      return 0;
    }
    if (this.fieldsTypes.length <= index) {
    }
    switch (this.fieldsTypes.bytes[index << 2]) {
      default:
        // invalidType@41234
        return this.invalidType();
        this.field++;
        this.field = this.field;
        reg4++;
        this.dataPos = reg4;
        // get@351
        return this.data.get(this.dataPos);
        this.field++;
        this.field = this.field;
        reg4++;
        this.dataPos = reg4;
        // get@351
        reg10++;
        this.dataPos = reg10;
        // get@351
        return this.data.get(this.dataPos) || this.data.get(this.dataPos) << 8;
        this.field++;
        this.field = this.field;
        // getInt32@361
        var v = this.data.getInt32(this.dataPos);
        this.dataPos = this.dataPos + 4;
        return v;
        // getFloat@41236
        return this.getFloat(index);
        this.field++;
        this.field = this.field;
        // getInt32@361
        v = this.data.getInt32(this.dataPos);
        this.dataPos = this.dataPos + 8;
        return v;
    }
  }

  function getInt64(_: Int): other {
    if (index != this.field) {
      // resetField@41235
      this.resetField(index);
    }
    // isNull@41233
    if (this.isNull(index)) {
      return 0;
    }
    if (this.fieldsTypes.length <= index) {
    }
    switch (this.fieldsTypes.bytes[index << 2]) {
      default:
        // invalidType@41234
        return this.invalidType();
        this.field++;
        this.field = this.field;
        reg4++;
        this.dataPos = reg4;
        // get@351
        return this.data.get(this.dataPos);
        this.field++;
        this.field = this.field;
        reg4++;
        this.dataPos = reg4;
        // get@351
        reg4++;
        this.dataPos = reg4;
        // get@351
        return this.data.get(this.dataPos) || this.data.get(this.dataPos) << 8;
        this.field++;
        this.field = this.field;
        // getInt32@361
        var v = this.data.getInt32(this.dataPos);
        this.dataPos = this.dataPos + 4;
        return v;
        this.field++;
        this.field = this.field;
        // getInt64@362
        v = this.data.getInt64(this.dataPos);
        this.dataPos = this.dataPos + 8;
        return v;
    }
  }

  function getString(_: Int): <none> {
    // getBytes@41240
    var b = this.getBytes(index, false);
    if (b == null) {
      return null;
    }
    // toString@365
    return b.toString();
  }

  function getBytes(copy: Int, _: other): haxe.io.Bytes {
    copy = if (copy == null) {
      true;
    } else {
      copy;
    };
    if (index != this.field) {
      // resetField@41235
      this.resetField(index);
    }
    // isNull@41233
    if (this.isNull(index)) {
      return null;
    }
    if (this.fieldsTypes.length <= index) {
    }
    switch (this.fieldsTypes.bytes[index << 2]) {
      default:
        // invalidType@41234
        return this.invalidType();
        var pos = this.dataPos;
        reg6++;
        // get@351
        var size = this.data.get(pos);
        if (size > 251) {
          size = if (size == 252) {
            reg12++;
            // get@351
            reg13++;
            // get@351
            this.data.get(reg6) || this.data.get(reg12) << 8;
          } else {
            if (size == 253) {
              reg12++;
              // get@351
              reg13++;
              // get@351
              reg13++;
              // get@351
              this.data.get(reg13) || this.data.get(reg12) << 8 || this.data.get(reg13) << 16;
            } else {
              // getInt32@361
              this.data.getInt32(reg13) + 4;
            };
          };
        }
        // sub@355
        var b = this.data.sub(reg13, size);
        pos = reg13 + size;
        this.dataPos = pos;
        this.field++;
        this.field = this.field;
        return b;
    }
  }

  function nextResult(): Bool {
    // nextResult@16828
    var b = this.nextResult();
    if (b) {
      this.field = -1;
    }
    return b;
  }
}

static function <none>(b: shiro.db.Mysql, _: Bool) {
  if (reg1) {
    // setFastSend@16841
    b.sock.setFastSend(true);
  } else {
    // close@16792
    b.close();
  }
  b.sock(reg1);
}

static function <none>(data: shiro.db.Mysql, len: haxe.io.Bytes, _: Int) {
  // addData@16811
  data.buffer.addData(len, 0, reg2);
  data.pos();
}

static function <none>(_: shiro.db.Mysql) {
  // close@16792
  reg0.close();
  reg0.onClose();
}

static function <none>(_: other) {
  // selectDB@16800
  reg0.2.selectDB(reg0.0, reg0.1);
}

static function <none>(_: shiro.db.MysqlQueue) {
  if (reg0.state == [unknown enum variant]) {
    // println@454
    println("*** MySQL connection lost, reconnecting... ***");
    reg0.connectRetries = 1;
    // connect@16798
    reg0.connect();
    if (reg0.selectedDB != null) {
      // closure capture
      <construct0>().0 = reg0.selectedDB;
      // closure capture
      <construct0>().1 = null;
      // closure capture
      <construct0>().2 = reg0;
      // closure : <none>@41246
      // unshift@71
      reg0.queue.unshift((_: other) -> {
        // selectDB@16800
        reg0.2.selectDB(reg0.0, reg0.1);
      });
    }
  } else {
    // close@16792
    reg0.close();
    reg0.onClose();
  }
}

static function <none>(_: other) {
  // selectDB@16800
  reg0.2.selectDB(reg0.0, reg0.1);
}

static function <none>(_: other) {
  // request@16801
  reg0.2.request(reg0.0, reg0.1);
}

static function <none>(_: other) {
  // prepared@16803
  reg0.3.prepared(reg0.0, reg0.1, reg0.2);
}

static function <none>(req: other, _: shiro.db.MysqlRequest) {
  // set@533
  req.3.prepareCache.set(req.0, reg1);
  req.1(reg1);
  // request@16824
  reg1.request(req.2);
}

static function <none>(_: Function, _: shiro.db.MysqlResult) {}

static function <none>(_: Function, _: shiro.db.MysqlResult) {
  _();
}

