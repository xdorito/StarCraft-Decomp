// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.$RpcThrottler extends hl.Class {
  var THROTTLED_BIT: Int;

  dynamic function __constructor__(_: Function) {
    this.syncTime = 0.06666666666666667;
    this.frame = 0;
    this.scope = false;
    this.rpcCallsMap = hi64alloc();
    this.allowSend = true;
    this.lastAllowTime = 1000000000;
    this.getObjF = getObjF;
  }
}

class lib.RpcThrottler {
  var lastAllowTime: Float;
  var allowSend: Bool;
  var rpcCallsMap: other;
  var scope: Bool;
  var scopeKey: Int;
  var frame: Int;
  var getObjF: Function;
  var syncTime: Float;
  static var THROTTLED_BIT: Int;

  static function __constructor__(getObjF: lib.RpcThrottler, _: Function) {
    this.syncTime = 0.06666666666666667;
    this.frame = 0;
    this.scope = false;
    this.rpcCallsMap = hi64alloc();
    this.allowSend = true;
    this.lastAllowTime = 1000000000;
    this.getObjF = getObjF;
  }

  function update(_: Float) {
    this.lastAllowTime = this.lastAllowTime + dt;
    this.lastAllowTime = 0;
    this.allowSend = true;
    this.allowSend = false;
  }

  function throttle(key: st.State, callb: Int, _: Function): Bool {
    if (this.scope) {
      this.scope = false;
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Throttle within throttle not supported");
      if (null != null) {
      }
      if (null != null) {
      }
      // toString@14286
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 102;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace(toString(callStack()));
      shiro.online.$Log.maxErrorCount = 10;
      if (null == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), "Throttle within throttle not supported", false, new dynobj@10325(), null, null);
    }
    this.scope = true;
    this.scopeKey = key;
    var ret = false;
    if (!this.allowSend) {
    }
    ret = if (st.__host == null) {
      if (callb()) {
        // onRPC@4988
        this.onRPC(st);
      }
      true;
    } else {
      var prevHost = st.__host;
      st.__host = null;
      if (callb()) {
        // onRPC@4988
        this.onRPC(st);
      }
      st.__host = prevHost;
      false;
    };
    this.scope = false;
    return ret;
  }

  function onRPC(_: st.State) {
    if (st.__host == null) {
    }
    // setCallInfo@4989
    this.setCallInfo(st.__uid, this.scopeKey, this.frame || 0);
  }

  function setCallInfo(key: other, info: Int, _: Int) {
    // hi64get@14398
    var arr = hi64get(this.rpcCallsMap, stUID);
    if (arr == null) {
      // alloc_bytes@14396
      // allocI32@53
      arr = allocI32(alloc_bytes(0), 0);
      // hi64set@16671
      hi64set(this.rpcCallsMap, stUID, arr);
    }
    if (arr.length <= key) {
      // __expand@332
      arr.__expand(key);
    }
    arr.bytes[key << 2] = info;
  }

  function flush() {
    // hi64keys@30838
    while (hi64keys(reg3).length > 0) {
      reg7++;
      // hi64get@14398
      var uid = hi64keys(reg3)[0];
      var arr = hi64get(this.rpcCallsMap, hi64keys(reg3)[0]);
      while (arr.length > 0) {
        if (arr.length <= 0) {
          var info = 0;
        }
        info = arr.bytes[0 << 2];
        var key = 0;
        key++;
        if (info == 0) {
          continue;
        }
        var thenF = info && lib.$RpcThrottler.THROTTLED_BIT ^ -1;
        if (this.frame > thenF) {
          if (info && lib.$RpcThrottler.THROTTLED_BIT != 0) {
            var wasThrottled = true;
          }
          wasThrottled = false;
          if (wasThrottled) {
            var st = this.getObjF(uid);
            if (st != null) {
              st.<field44>(key);
            }
            if (arr.length <= key) {
              // __expand@332
              arr.__expand(key);
            }
            arr.bytes[key << 2] = 0;
          }
        }
      }
    }
    this.frame++;
    this.frame = this.frame;
  }
}

