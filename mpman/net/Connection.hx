// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.net.$Connection extends hl.Class {
  var LOG: Bool;

  dynamic function __constructor__() {
    if (this.onAuth == null) {
      // closure : onAuth@16146
      this.onAuth = this.onAuth;
    }
    if (this.onCommand == null) {
      // closure : onCommand@16152
      this.onCommand = this.onCommand;
    }
    if (this.onError == null) {
      // closure : onError@16153
      this.onError = this.onError;
    }
    if (this.onClosed == null) {
      // closure : onClosed@16154
      this.onClosed = this.onClosed;
    }
    this.autoClose = false;
    this.uid = 0;
    this.waitingCommands = new haxe.ds.IntMap@344();
  }
}

class mpman.net.Connection {
  var ssl: other;
  var identKey: <none>;
  var secretKey: <none>;
  var commandQueue: hl.types.ArrayObj;
  var waitingCommands: haxe.ds.IntMap;
  var uid: Int;
  var isClient: Bool;
  var autoClose: Bool;
  var lastCommand: Float;
  static var LOG: Bool;

  dynamic function onAuth(_: <none>): <none> {
    if (this.identKey != null) {
      if (ident == this.identKey) {
        return this.secretKey;
      }
    }
    return null;
  }

  dynamic function onClosed() {
    this.onError("Connection closed");
  }

  dynamic function onCommand(args: <none>, _: Dynamic): mpman.Promise {
    // value@16134
    return value(null);
  }

  dynamic function onError(_: Dynamic) {
    // thrown@23
    throw thrown(e)
  }

  static function __constructor__(_: mpman.net.Connection) {
    if (this.onAuth == null) {
      // closure : onAuth@16146
      this.onAuth = this.onAuth;
    }
    if (this.onCommand == null) {
      // closure : onCommand@16152
      this.onCommand = this.onCommand;
    }
    if (this.onError == null) {
      // closure : onError@16153
      this.onError = this.onError;
    }
    if (this.onClosed == null) {
      // closure : onClosed@16154
      this.onClosed = this.onClosed;
    }
    this.autoClose = false;
    this.uid = 0;
    this.waitingCommands = new haxe.ds.IntMap@344();
  }

  function hasPendingCommand(): Bool {
    if (this.commandQueue != null) {
      return true;
    }
    // iterator@2584
    return this.waitingCommands.iterator().hasNext();
  }

  function getIdent(): <none> {
    if (this.identKey == null) {
      return null;
    }
    // toString@10
    return this.identKey.toString();
  }

  function setAuth(secret: <none>, _: <none>) {
    this.identKey = ident;
    this.secretKey = secret;
  }

  function setSSL(cert: <none>, _: <none>) {
    this.ssl = {cert: cert, key: key};
  }

  function close() {
    if (mpman.net.$Connection.LOG) {
      if (this.get_connected()) {
        mpman.$Api.log("MPMAN> CLOSE");
      }
    }
    this.waitingCommands = new haxe.ds.IntMap@344();
    this.commandQueue = null;
  }

  function get_connected(): Bool {
    return false;
  }

  function copy(_: Dynamic): Dynamic {
    // doParse@16689
    return new haxe.format.JsonParser@10669(null).doParse();
  }

  function command(args: <none>, _: Dynamic): mpman.Promise {
    this.uid++;
    this.uid = this.uid;
    var p = new mpman.Promise@3220();
    if (this.commandQueue != null) {
      // copy@16149
      // closure capture
      <construct0>().0 = msg;
      // closure capture
      <construct0>().1 = this.copy(args);
      // closure capture
      <construct0>().2 = this.uid;
      // closure capture
      <construct0>().3 = this;
      // closure : <none>@37984
      // push@64
    } else {
      if (mpman.net.$Connection.LOG) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        // string@388
        // __add__@21
        mpman.$Api.log("MPMAN." + this.uid + "> " + msg + " " + string(args));
      }
      this.sendCommand(msg, args, reg9);
    }
    // set@2579
    this.waitingCommands.set(reg9, p);
    this.lastCommand = sys_time();
    return p;
  }

  function sendCommandLog(args: <none>, uid: Dynamic, _: Int) {
    if (mpman.net.$Connection.LOG) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      mpman.$Api.log("MPMAN." + uid + "> " + msg + " " + string(args));
    }
    this.sendCommand(msg, args, reg10);
  }

  function connect(port: <none>, ssl: Int, onReady: Bool, _: Function) {
    if (mpman.net.$Connection.LOG) {
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      if (ssl) {
      }
      // __add__@21
      mpman.$Api.log("MPMAN> Connect " + host + ":" + port + "");
    }
    this.close();
    this.isClient = true;
    // alloc_array@333
    // <none>@334
    this.commandQueue = <none>(alloc_array([missing expr], 0));
    // closure capture
    <construct0>().0 = onReady;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@37985
    var done = (_: other) -> {
      while (reg0.1.commandQueue.length > 0) {
        if (reg0.1.commandQueue.length <= 0) {
          var c = null;
        }
        c = reg0.1.commandQueue.array[0];
        0++;
        c();
      }
      reg0.1.commandQueue = null;
      reg0.0();
    };
    try {
      this.initConnect(host, reg12, ssl, done);
    }
    // caught@2493
    var e = caught([missing expr]).__exceptionMessage();
    this.close();
    this.onError(e);
  }

  function initConnect(port: <none>, ssl: Int, onReady: Bool, _: Function) {
    // thrown@23
    throw thrown("Not implemented")
  }

  function startServer(port: <none>, onConnect: Int, _: Function) {
    // thrown@23
    throw thrown("Not implemented")
  }

  function sendCommand(args: <none>, uid: Dynamic, _: Int) {
    // thrown@23
    throw thrown("Not implemented")
  }

  function onResult(value: Int, isError: Dynamic, _: Bool) {
    // get@2580
    var p = this.waitingCommands.get(uid);
    if (p == null) {
      if (!this.get_connected()) {
        return;
      }
      this.close();
      // itos@24
      // __alloc__@16
      // __add__@21
      this.onError("Missing callb #" + uid);
      return;
    }
    // remove@2582
    if (isError) {
      if (mpman.net.$Connection.LOG) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // string@388
        // __add__@21
        mpman.$Api.log("MPMAN." + reg6 + "< **ERROR** " + string(value));
      }
      if (this.isClient) {
        // onError@16130
        p.onError(value);
      } else {
        try {
          // onError@16130
          p.onError(reg4);
        }
        // caught@2493
        var e = caught(value).__exceptionMessage();
        this.close();
        this.onError(e);
      }
    } else {
      if (mpman.net.$Connection.LOG) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // string@388
        // __add__@21
        mpman.$Api.log("MPMAN." + reg6 + "< " + string(reg4));
      }
      // onResult@16131
    }
  }

  function handleCommand(args: <none>, uid: Dynamic, _: Int) {
    if (0 > uid) {
      if (cmd == "err") {
      }
      // onResult@16159
      this.onResult(-uid, args, false);
      return;
    }
    if (mpman.net.$Connection.LOG) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      mpman.$Api.log("MPMAN." + uid + "< " + cmd + " " + string(args));
    }
    if (this.isClient) {
      var p = this.onCommand(cmd, args);
      if (p == null) {
        // __add__@21
        // lateError@16121
        p = new mpman.Promise@3220().lateError("Unknow command " + cmd);
      }
      // closure capture
      <construct0>().0 = reg5;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@37986
      // handle@16124
      // closure : <none>@37987
      // handleError@16125
    } else {
      // closure capture
      <construct0>().0 = cmd;
      // closure capture
      <construct0>().1 = args;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@37988
      // shield@16139
      p = shield((_: other) -> {
        return reg0.2.onCommand(reg0.0, reg0.1);
      });
      if (p == null) {
        // __add__@21
        // lateError@16121
        p = new mpman.Promise@3220().lateError("Unknow command " + cmd);
      }
      // closure capture
      <construct0>().0 = reg5;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@37989
      // handle@16124
      // closure capture
      <construct0>().0 = reg5;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@37990
      // handleError@16125
    }
  }
}

static function <none>(_: other) {
  reg0.3.waitingCommands(reg0.0, reg0.1, reg0.2);
}

static function <none>(_: other) {
  while (reg0.1.commandQueue.length > 0) {
    if (reg0.1.commandQueue.length <= 0) {
      var c = null;
    }
    c = reg0.1.commandQueue.array[0];
    0++;
    c();
  }
  reg0.1.commandQueue = null;
  reg0.0();
}

static function <none>(result: other, _: Dynamic) {
  if (mpman.net.$Connection.LOG) {
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    mpman.$Api.log("MPMAN." + -result.0 + "> " + "" + " " + string(reg1));
  }
  result.1.waitingCommands("", reg1, reg9);
}

static function <none>(err: Dynamic) {
  // thrown@23
  throw thrown(err)
}

static function <none>(_: other): mpman.Promise {
  return reg0.2.onCommand(reg0.0, reg0.1);
}

static function <none>(result: other, _: Dynamic) {
  if (mpman.net.$Connection.LOG) {
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    mpman.$Api.log("MPMAN." + -result.0 + "> " + "" + " " + string(reg1));
  }
  result.1.waitingCommands("", reg1, reg9);
}

static function <none>(err: other, _: Dynamic) {
  // string@388
  if (mpman.net.$Connection.LOG) {
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    mpman.$Api.log("MPMAN." + -err.0 + "> " + "err" + " " + string(string(reg1)));
  }
  err.1.waitingCommands("err", string(reg1), reg10);
}

