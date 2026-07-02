// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.impl.$RemoteConsoleConnection extends hl.Class {
  var __rtti: <none>;

  dynamic function allocStatsFormat(): <none> {
    var sb = new StringBuf@3665();
    // closure : <none>@31501
    if ((s1: other, s2: other) -> {
      return -1;
      return 1;
    } == null) {
    } else {
      // closure : <none>@29925
    }
    // sort@68
    stats.sort((s1: other, s2: other) -> {
      return -1;
      return 1;
    }.<none>);
    var total = 0;
    var textureSize = 0;
    var bufferSize = 0;
    while (stats.length > 0) {
      if (stats.length <= 0) {
        var s = null;
      }
      s = stats.array[0];
      0++;
      var size = s.size / 1024;
      total = total + size;
      if (s.tex) {
        textureSize = textureSize + size;
      }
      bufferSize = bufferSize + size;
      if (s.tex) {
      }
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
      // __add__@21
      // add@377
      sb.add("Buffer " + "" + s.position + " #" + s.count + " " + s.size / 1024 + "kb
");
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // add@377
    sb.add("TOTAL: " + total + "kb
");
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // add@377
    sb.add("TEXTURE TOTAL: " + textureSize + "kb
");
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // add@377
    sb.add("BUFFER TOTAL: " + bufferSize + "kb
");
    // add@377
    sb.add("
DETAILS
");
    while (stats.length > 0) {
      if (stats.length <= 0) {
        s = null;
      }
      s = stats.array[0];
      0++;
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
      // add@377
      sb.add("" + s.position + " #" + s.count + " " + s.size / 1024 + "kb
");
      // closure : <none>@31502
      if ((s1: other, s2: other) -> {
        return -1;
        return 1;
      } == null) {
      }
      // closure : <none>@31503
      // sort@68
      s.stacks.sort((s1: other, s2: other) -> {
        return -1;
        return 1;
      }.<none>);
      while (s.stacks.length > 0) {
        if (s.stacks.length <= 0) {
          var stack = null;
        }
        stack = s.stacks.array[0];
        0++;
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // split@7
        // join@61
        // __add__@21
        // __add__@21
        // add@377
        sb.add("	#" + stack.count + " " + stack.size / 1024 + "kb " + stack.stack.split("
").join("
		") + "
");
        while (stack.stats.length > 0) {
          if (stack.stats.length <= 0) {
            s = null;
          }
          s = stack.stats.array[0];
          0++;
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // add@377
          sb.add("		" + s.name + " " + s.size / 1024 + "kb
");
        }
      }
    }
    // toString@380
    return sb.toString();
  }

  dynamic function __constructor__(s: hrt.impl.RemoteConsole, _: hxd.net.Socket) {
    if (this.onClose == null) {
      // closure : onClose@31451
      this.onClose = this.onClose;
    }
    if (this.log == null) {
      // closure : log@31452
      this.log = this.log;
    }
    if (this.logError == null) {
      // closure : logError@31453
      this.logError = this.logError;
    }
    if (this.onConsoleCommand == null) {
      // closure : onConsoleCommand@31466
      this.onConsoleCommand = this.onConsoleCommand;
    }
    if (this.onMenuAction == null) {
      // closure : onMenuAction@31469
      this.onMenuAction = this.onMenuAction;
    }
    if (this.onUri == null) {
      // closure : onUri@31471
      this.onUri = this.onUri;
    }
    this.menuActions = null;
    this.commands = new haxe.ds.StringMap@137();
    this.waitReply = new haxe.ds.IntMap@344();
    this.UID = 0;
    this.parent = parent;
    this.sock = s;
    // registerCommands@31459
    this.registerCommands(this);
  }
}

class hrt.impl.$RemoteConsole extends hl.Class {
  var DEFAULT_HOST: <none>;
  var DEFAULT_PORT: Int;
  var SILENT_CONNECT: Bool;

  dynamic function __constructor__(host: other, _: <none>) {
    if (this.onClose == null) {
      // closure : onClose@31445
      this.onClose = this.onClose;
    }
    if (this.log == null) {
      // closure : log@31446
      this.log = this.log;
    }
    if (this.logError == null) {
      // closure : logError@31447
      this.logError = this.logError;
    }
    if (host != null) {
    }
    this.host = hrt.impl.$RemoteConsole.DEFAULT_HOST;
    if (port != null) {
    }
    this.port = hrt.impl.$RemoteConsole.DEFAULT_PORT;
    // alloc_array@333
    // <none>@334
    this.connections = <none>(alloc_array([missing expr], 0));
  }
}

class hrt.impl.RemoteConsole {
  var host: <none>;
  var port: Int;
  var sock: hxd.net.Socket;
  var connections: hl.types.ArrayObj;
  static var DEFAULT_HOST: <none>;
  static var DEFAULT_PORT: Int;
  static var SILENT_CONNECT: Bool;

  dynamic function logError(_: <none>) {
    // __add__@21
    new dynobj@10325()["fileName"] = "hrt/impl/RemoteConsole.hx";
    new dynobj@10325()["lineNumber"] = 119;
    new dynobj@10325()["className"] = "hrt.impl.RemoteConsole";
    new dynobj@10325()["methodName"] = "logError";
    trace("[Error] " + msg);
  }

  dynamic function log(_: <none>) {
    new dynobj@10325()["fileName"] = "hrt/impl/RemoteConsole.hx";
    new dynobj@10325()["lineNumber"] = 115;
    new dynobj@10325()["className"] = "hrt.impl.RemoteConsole";
    new dynobj@10325()["methodName"] = "log";
    trace(msg);
  }

  dynamic function onClose() {}

  static function __constructor__(port: hrt.impl.RemoteConsole, host: other, _: <none>) {
    if (this.onClose == null) {
      // closure : onClose@31445
      this.onClose = this.onClose;
    }
    if (this.log == null) {
      // closure : log@31446
      this.log = this.log;
    }
    if (this.logError == null) {
      // closure : logError@31447
      this.logError = this.logError;
    }
    if (host != null) {
    }
    this.host = hrt.impl.$RemoteConsole.DEFAULT_HOST;
    if (port != null) {
    }
    this.port = hrt.impl.$RemoteConsole.DEFAULT_PORT;
    // alloc_array@333
    // <none>@334
    this.connections = <none>(alloc_array([missing expr], 0));
  }

  function startServer(_: Function) {
    // close@31443
    this.close();
    this.sock = new hxd.net.Socket@6370();
    // closure : <none>@31494
    this.sock.onError = this.<none>;
    // closure capture
    <construct0>().0 = onClient;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31495
    // bind@31483
    bind(this.sock, this.host, this.port, (s: other, _: hxd.net.Socket) -> {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = new hrt.impl.RemoteConsoleConnection@25576(s.1, reg1);
      // <none>@334
      var connection = <none>(alloc_array([missing expr], 1));
      if (connection.length <= 0) {
      }
      // push@64
      // closure : <none>@31496
      reg1.onError = connection.<none>;
      // closure : <none>@31497
      reg1.onData = connection.<none>;
      if (s.0 != null) {
        if (connection.length <= 0) {
        }
        s.0(connection.array[0]);
      }
      if (connection.length <= 0) {
      }
      connection.array[0].log("Client connected");
    }, 1);
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    this.log("Server started at " + this.host + ":" + this.port);
  }

  function connect(_: Function) {
    // close@31443
    this.close();
    this.sock = new hxd.net.Socket@6370();
    var connection = new hrt.impl.RemoteConsoleConnection@25576(this, this.sock);
    // push@64
    // closure capture
    <construct0>().0 = onConnected;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31498
    this.sock.onError = (msg: other, _: <none>) -> {
      if (!hrt.impl.$RemoteConsole.SILENT_CONNECT) {
        // __add__@21
        msg.1.logError("Socket Error: " + reg1);
      }
      // close@31443
      msg.1.close();
      if (msg.0 != null) {
        msg.0(false);
      }
    };
    // closure : <none>@31499
    this.sock.onData = connection.<none>;
    // closure capture
    <construct0>().0 = onConnected;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31500
    // connect@31482
    this.sock.connect(this.host, this.port, (_: other) -> {
      reg0.1.log("Connected to server");
      if (reg0.0 != null) {
        reg0.0(true);
      }
    });
    if (!hrt.impl.$RemoteConsole.SILENT_CONNECT) {
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      this.log("Connecting to " + this.host + ":" + this.port);
    }
  }

  function close() {
    if (this.sock != null) {
      // close@31484
      this.sock.close();
      this.sock = null;
    }
    var prevConnections = this.connections;
    // alloc_array@333
    // <none>@334
    this.connections = <none>(alloc_array([missing expr], 0));
    while (prevConnections.length > 0) {
      if (prevConnections.length <= 0) {
        var c = null;
      }
      c = prevConnections.array[0];
      0++;
      // close@31449
      c.close();
    }
    this.onClose();
  }

  function isConnected(): Bool {
    if (this.sock != null) {
    }
    return false;
  }

  function sendCommand(args: <none>, onResult: Dynamic, _: Function) {
    if (this.connections.length != 0) {
      if (this.connections.length == 1) {
        if (this.connections.length <= 0) {
        }
        // sendCommand@31454
        this.connections.array[0].sendCommand(cmd, args, onResult);
      } else {
        while (this.connections.length > 0) {
          if (this.connections.length <= 0) {
            var c = null;
          }
          c = this.connections.array[0];
          0++;
          // sendCommand@31454
          c.sendCommand(cmd, args, onResult);
        }
      }
    }
  }
}

class hrt.impl.RemoteConsoleConnection {
  var UID: Int;
  var parent: hrt.impl.RemoteConsole;
  var sock: hxd.net.Socket;
  var waitReply: haxe.ds.IntMap;
  var commands: haxe.ds.StringMap;
  var menuActions: hl.types.ArrayObj;
  static var __rtti: <none>;

  dynamic function onConsoleCommand(_: <none>): Int {
    // __add__@21
    // sendLogError@31463
    this.sendLogError("onConsoleCommand not implemented, received " + cmd);
    return -1;
  }

  dynamic function log(_: <none>) {
    new dynobj@10325()["fileName"] = "hrt/impl/RemoteConsole.hx";
    new dynobj@10325()["lineNumber"] = 173;
    new dynobj@10325()["className"] = "hrt.impl.RemoteConsoleConnection";
    new dynobj@10325()["methodName"] = "log";
    trace(msg);
  }

  dynamic function logError(_: <none>) {
    // __add__@21
    new dynobj@10325()["fileName"] = "hrt/impl/RemoteConsole.hx";
    new dynobj@10325()["lineNumber"] = 177;
    new dynobj@10325()["className"] = "hrt.impl.RemoteConsoleConnection";
    new dynobj@10325()["methodName"] = "logError";
    trace("[Error] " + msg);
  }

  dynamic function onClose() {}

  dynamic function onUri(_: <none>) {
    // sendLogError@31463
    this.sendLogError("onUri not implemented");
  }

  dynamic function onMenuAction(id: other, _: <none>): Int {
    // sendLogError@31463
    this.sendLogError("onMenuAction not implemented");
    return -1;
  }

  static function allocStatsFormat(stats: hl.types.ArrayObj): <none> {
    var sb = new StringBuf@3665();
    // closure : <none>@31501
    if ((s1: other, s2: other) -> {
      return -1;
      return 1;
    } == null) {
    } else {
      // closure : <none>@29925
    }
    // sort@68
    stats.sort((s1: other, s2: other) -> {
      return -1;
      return 1;
    }.<none>);
    var total = 0;
    var textureSize = 0;
    var bufferSize = 0;
    while (stats.length > 0) {
      if (stats.length <= 0) {
        var s = null;
      }
      s = stats.array[0];
      0++;
      var size = s.size / 1024;
      total = total + size;
      if (s.tex) {
        textureSize = textureSize + size;
      }
      bufferSize = bufferSize + size;
      if (s.tex) {
      }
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
      // __add__@21
      // add@377
      sb.add("Buffer " + "" + s.position + " #" + s.count + " " + s.size / 1024 + "kb
");
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // add@377
    sb.add("TOTAL: " + total + "kb
");
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // add@377
    sb.add("TEXTURE TOTAL: " + textureSize + "kb
");
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // add@377
    sb.add("BUFFER TOTAL: " + bufferSize + "kb
");
    // add@377
    sb.add("
DETAILS
");
    while (stats.length > 0) {
      if (stats.length <= 0) {
        s = null;
      }
      s = stats.array[0];
      0++;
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
      // add@377
      sb.add("" + s.position + " #" + s.count + " " + s.size / 1024 + "kb
");
      // closure : <none>@31502
      if ((s1: other, s2: other) -> {
        return -1;
        return 1;
      } == null) {
      }
      // closure : <none>@31503
      // sort@68
      s.stacks.sort((s1: other, s2: other) -> {
        return -1;
        return 1;
      }.<none>);
      while (s.stacks.length > 0) {
        if (s.stacks.length <= 0) {
          var stack = null;
        }
        stack = s.stacks.array[0];
        0++;
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // split@7
        // join@61
        // __add__@21
        // __add__@21
        // add@377
        sb.add("	#" + stack.count + " " + stack.size / 1024 + "kb " + stack.stack.split("
").join("
		") + "
");
        while (stack.stats.length > 0) {
          if (stack.stats.length <= 0) {
            s = null;
          }
          s = stack.stats.array[0];
          0++;
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // add@377
          sb.add("		" + s.name + " " + s.size / 1024 + "kb
");
        }
      }
    }
    // toString@380
    return sb.toString();
  }

  static function __constructor__(parent: hrt.impl.RemoteConsoleConnection, s: hrt.impl.RemoteConsole, _: hxd.net.Socket) {
    if (this.onClose == null) {
      // closure : onClose@31451
      this.onClose = this.onClose;
    }
    if (this.log == null) {
      // closure : log@31452
      this.log = this.log;
    }
    if (this.logError == null) {
      // closure : logError@31453
      this.logError = this.logError;
    }
    if (this.onConsoleCommand == null) {
      // closure : onConsoleCommand@31466
      this.onConsoleCommand = this.onConsoleCommand;
    }
    if (this.onMenuAction == null) {
      // closure : onMenuAction@31469
      this.onMenuAction = this.onMenuAction;
    }
    if (this.onUri == null) {
      // closure : onUri@31471
      this.onUri = this.onUri;
    }
    this.menuActions = null;
    this.commands = new haxe.ds.StringMap@137();
    this.waitReply = new haxe.ds.IntMap@344();
    this.UID = 0;
    this.parent = parent;
    this.sock = s;
    // registerCommands@31459
    this.registerCommands(this);
  }

  function close() {
    this.UID = 0;
    this.waitReply = new haxe.ds.IntMap@344();
    this.commands = new haxe.ds.StringMap@137();
    if (this.sock != null) {
      // close@31484
      this.sock.close();
    }
    this.sock = null;
    if (this.parent != null) {
      // remove@74
    }
    this.parent = null;
    this.onClose();
  }

  function isConnected(): Bool {
    if (this.sock != null) {
    }
    return false;
  }

  function sendCommand(args: <none>, onResult: Dynamic, _: Function) {
    if (this.sock == null) {
      return;
    }
    this.UID++;
    this.UID = this.UID;
    // set@2579
    this.waitReply.set(this.UID, onResult);
    // sendData@31455
    this.sendData(cmd, args, this.UID);
  }

  function sendData(args: <none>, id: Dynamic, _: Int) {
    if (this.sock == null) {
      return;
    }
    var obj = {args: args, cmd: cmd, id: id};
    // print@16673
    // __add__@21
    // ofString@368
    var bytes = ofString(print(obj, null, null) + "
", null);
  }

  function handleOnData() {
    while (this.sock.input.<field3>() > 0) {
      // readLine@14342
      // toString@10
      var str = this.sock.input.readLine().toString();
      try {
        // doParse@16689
        var obj = new haxe.format.JsonParser@10669(str).doParse();
      }
      // caught@2493
      var e = caught(new haxe.format.JsonParser@10669(str).doParse());
      if (true) {
        // string@388
        // __add__@21
        this.logError("Parse error: " + string(e));
        obj = null;
      }
      throw new haxe.format.JsonParser@10669(str).doParse()
      if (obj != null) {
      }
      if (obj.id == null) {
        continue;
      }
      var id = obj.id;
      if (id <= 0) {
        // get@2580
        var onResult = this.waitReply.get(-id);
        // remove@2582
        if (onResult != null) {
          onResult(obj.args);
        }
      }
      // closure capture
      <construct0>().0 = id;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@31504
      // onCommand@31457
      reg1.onCommand(obj.cmd, obj.args, (result: other, _: Dynamic) -> {
        // sendData@31455
        result.1.sendData(null, reg1, -result.0);
      });
    }
  }

  function onCommand(args: <none>, onDone: Dynamic, _: Function) {
    if (cmd == null) {
      return;
    }
    // get@532
    var command = this.commands.get(cmd);
    if (command == null) {
      // __add__@21
      this.logError("Unsupported command " + cmd);
      return;
    }
    command(args, onDone);
  }

  function registerCommand(f: <none>, _: Function) {
    // set@533
    this.commands.set(name, f);
  }

  function registerCommands(_: Dynamic) {
    // closure capture
    <construct0>().0 = o;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31505
    var regRec = (cl: other, _: Dynamic) -> {
      // hasRtti@31006
      if (!hasRtti(reg1)) {
        return;
      }
      // getRtti@30976
      var rtti = getRtti(reg1);
      while (rtti.fields.length > 0) {
        if (rtti.fields.length <= 0) {
          var field = null;
        }
        field = rtti.fields.array[0];
        0++;
        var cmd = null;
        while (field.meta.length > 0) {
          if (field.meta.length <= 0) {
            var m = null;
          }
          m = field.meta.array[0];
          0++;
          if (m.name == "cmd") {
            cmd = m;
            break;
          }
        }
        if (cmd != null) {
          if (field.type.constructorIndex == 4) {
            var args = field.type.0;
            var ret = field.type.1;
            var name = field.name;
            // field@15987
            var func = field(cl.0, field.name);
            var f = null;
            if (args.length == 0) {
              // closure capture
              <construct0>().0 = cl.0;
              // closure capture
              <construct0>().1 = func;
              // closure : <none>@31506
              f = (args: other, onDone: Dynamic, _: Function) -> {
                // alloc_array@333
                // <none>@334
                // alloc@626
                // callMethod@16370
                reg2(callMethod(args.0, args.1, alloc(<none>(alloc_array([missing expr], 0)), true)));
              };
              break;
            }
            if (args.length == 1) {
              if (args.length <= 0) {
              }
              if (args.array[0].t.constructorIndex == 4) {
                // closure capture
                <construct0>().0 = cl.0;
                // closure capture
                <construct0>().1 = func;
                // closure : <none>@31507
                f = (args: other, onDone: Dynamic, _: Function) -> {
                  // alloc_array@333
                  alloc_array([missing expr], 1)[0] = reg2;
                  // <none>@334
                  // alloc@626
                  // callMethod@16370
                };
                break;
              }
            }
            if (args.length == 1) {
              // closure capture
              <construct0>().0 = cl.0;
              // closure capture
              <construct0>().1 = func;
              // closure : <none>@31508
              f = (args: other, onDone: Dynamic, _: Function) -> {
                // alloc_array@333
                alloc_array([missing expr], 1)[0] = onDone;
                // <none>@334
                // alloc@626
                // callMethod@16370
                reg2(callMethod(args.0, args.1, alloc(<none>(alloc_array([missing expr], 1)), true)));
              };
              break;
            }
            if (args.length == 2) {
              if (args.length <= 1) {
              }
              if (args.array[1].t.constructorIndex == 4) {
                // closure capture
                <construct0>().0 = cl.0;
                // closure capture
                <construct0>().1 = func;
                // closure : <none>@31509
                f = (args: other, onDone: Dynamic, _: Function) -> {
                  // alloc_array@333
                  alloc_array([missing expr], 2)[0] = onDone;
                  alloc_array([missing expr], 2)[1] = reg2;
                  // <none>@334
                  // alloc@626
                  // callMethod@16370
                };
                break;
              }
            }
            // string@388
            // __add__@21
            cl.1.logError("Invalid @cmd, found: " + string(args));
            continue;
            // registerCommand@31458
            cl.1.registerCommand(name, f);
            if (cmd.params.length == 1) {
              if (cmd.params.length <= 0) {
              }
              // replace@490
              // trim@15799
              var alias = trim(replace(cmd.params.array[0], """, ""));
              // registerCommand@31458
              cl.1.registerCommand(alias, f);
            }
          }
        }
      }
    };
    // getClass@15771
    var cl = getClass(o);
    while (cl != null) {
      regRec(cl);
      // getSuperClass@16364
      cl = getSuperClass(cl);
    }
  }

  function logCmd(_: Dynamic) {
    // string@388
    // __add__@21
    this.log("[>] " + string(args));
  }

  function logErrorCmd(_: Dynamic) {
    // string@388
    // __add__@21
    this.logError("[>] " + string(args));
  }

  function sendLog(_: <none>) {
    // sendCommand@31454
    this.sendCommand("log", msg, null);
  }

  function sendLogError(_: <none>) {
    // sendCommand@31454
    this.sendCommand("logError", msg, null);
  }

  function info(): other {
    return {args: args(), cwd: getCwd(), programPath: programPath()};
  }

  function runInConsole(_: other): Int {
    if (args != null) {
    }
    if (null != null) {
    }
    return this.onConsoleCommand("");
  }

  function registerMenuActions(_: other) {
    if (args != null) {
    }
    this.menuActions = null;
  }

  function menuAction(_: other): Int {
    if (args != null) {
    }
    if (args != null) {
    }
    return this.onMenuAction(null, null);
  }

  function handleUri(_: <none>) {
    this.onUri(path);
  }

  function remotePrefab(_: other): other {
    if (args.kind != null) {
      if (args.kind.length == 4) {
        // string_compare@2484
      }
    }
    if (string_compare(args.kind.bytes, "Open", args.kind.length) != 0) {
      if (args.kind != null) {
        if (args.kind.length == 6) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(args.kind.bytes, "Update", args.kind.length) != 0) {
    } else {
      return null;
      // get@532
      var cb = hrt.impl.$RemoteTools.remotePrefabsCallbacks.get(args.id);
      if (cb != null) {
        cb(args.data);
        return {data: "ok"};
      }
      return {data: null};
    }
    return null;
  }

  function gcMajor(): Int {
    var start = sys_time();
    gc_major();
    var duration_us = sys_time() - start * 1000000;
    return duration_us;
  }

  function dumpMemory(_: other) {
    gc_major();
    if (args != null) {
    }
    // dumpMemory@31221
    dumpMemory(null);
    if (hxd.res.$Resource.LIVE_UPDATE) {
      var msg = "hxd.res.Resource.LIVE_UPDATE is on, you may want to disable it for mem dumps; RemoteConsole can also impact memdumps.";
      this.logError(msg);
      // sendLogError@31463
      this.sendLogError(msg);
    }
  }

  function liveObjects(_: other): Int {
    if (args != null) {
    }
    if (args.clname == null) {
      return -1;
    }
    gc_major();
    // resolveClass@16335
    var cl = resolveClass(args.clname);
    if (cl == null) {
      // __add__@21
      // sendLogError@31463
      this.sendLogError("Failed to find class for " + args.clname);
      return -1;
    }
    // getLiveObjects@31223
    var c = getLiveObjects(cl, 0);
    return c.count;
  }

  function profCpu(onDone: other, _: Function) {
    // closure : <none>@31525
    var doProf = this.<none>;
    if (args == null) {
      onDone(null);
    } else {
      if (args.delay_ms > 0) {
        // closure capture
        <construct0>().0 = args;
        // closure capture
        <construct0>().1 = onDone;
        // closure capture
        <construct0>().2 = doProf;
        // closure : <none>@31526
        // delay@2867
      } else {
        doProf(args);
        onDone(null);
      }
    }
  }

  function profTrack(_: other): Int {
    if (args != null) {
    }
    if (null == null) {
      if (args != null) {
      }
      // __add__@21
      // __add__@21
      // sendLogError@31463
      this.sendLogError("Action " + null + " not supported");
      return -1;
    }
    if (null != null) {
      if (null.length == 4) {
        // string_compare@2484
      }
    }
    if (string_compare(null.bytes, "dump", null.length) != 0) {
      if (null != null) {
        if (null.length == 5) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(null.bytes, "start", null.length) != 0) {
      if (args != null) {
      }
      // __add__@21
      // __add__@21
      // sendLogError@31463
      this.sendLogError("Action " + null + " not supported");
      return -1;
      // set_globalBits@31231
      // dump@31232
      dump("track.dump", args.bySize, null);
    } else {
      var tmp = get_globalBits();
      if (args.alloc) {
        tmp = tmp || 1;
      }
      if (args.casts) {
        tmp = tmp || 2;
      }
      if (args.dyn) {
        tmp = tmp || 8;
        tmp = tmp || 4;
      }
      // set_globalBits@31231
      track_reset();
    }
    return 0;
  }

  function dumpGpu(_: other): Int {
    if (args != null) {
    }
    if (null == null) {
      if (args != null) {
      }
      // __add__@21
      // __add__@21
      // sendLogError@31463
      this.sendLogError("Action " + null + " not supported");
      return -1;
    }
    if (null != null) {
      if (null.length == 7) {
        // string_compare@2484
      }
    }
    if (string_compare(null.bytes, "disable", null.length) != 0) {
      if (null != null) {
        if (null.length == 4) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(null.bytes, "dump", null.length) != 0) {
      if (null != null) {
        if (null.length == 6) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(null.bytes, "enable", null.length) != 0) {
      if (args != null) {
      }
      // __add__@21
      // __add__@21
      // sendLogError@31463
      this.sendLogError("Action " + null + " not supported");
      return -1;
      // enableTrackAlloc@2872
      enableTrackAlloc(false);
    } else {
      var engine = h3d.$Engine.CURRENT;
      if (engine == null) {
        // sendLogError@31463
        this.sendLogError("h3d.Engine.getCurrent() == null");
        return -1;
      }
      // allocStats@2688
      var stats = engine.mem.allocStats();
      if (stats.length <= 0) {
        var msg = "No alloc found, enable with h3d.impl.MemoryManager.enableTrackAlloc()";
        // sendLogError@31463
        this.sendLogError(msg);
        return -2;
      }
      // allocStatsFormat@14282
      var str = allocStatsFormat(stats);
      // saveContent@15991
      saveContent("gpudump.txt", str);
      // enableTrackAlloc@2872
      enableTrackAlloc(true);
    }
    return 0;
  }

  function profScene(_: other): Int {
    // sendLogError@31463
    this.sendLogError("SceneProf not supported, please compile with -D sceneprof");
    return -1;
  }

  function buildFiles(_: Function) {
    // sendLog@31462
    this.sendLog("Build files begin");
    // closure capture
    <construct0>().0 = onDone;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31527
    // buildAllFiles@31403
    buildAllFiles(null, null, null, (count: other, errCount: Int, _: Int) -> {
      if (reg2 > 0) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // sendLogError@31463
        count.1.sendLogError("Build files has " + reg2 + " errors, please check game log for more details");
      }
      count.0(errCount);
    });
  }
}

static function <none>(msg: hrt.impl.RemoteConsole, _: <none>) {
  // __add__@21
  msg.logError("Socket Error: " + reg1);
  // close@31443
  msg.close();
}

static function <none>(msg: hl.types.ArrayObj, _: <none>) {
  if (msg.length <= 0) {
  }
  // __add__@21
  msg.array[0].logError("Client error: " + reg1);
  if (msg.length <= 0) {
  }
  // close@31449
  msg.array[0].close();
  if (msg.length <= 0) {
    // __expand@84
    msg.__expand(0);
  }
  msg.array[0] = null;
}

static function <none>(_: hl.types.ArrayObj) {
  if (reg0.length <= 0) {
  }
  // handleOnData@31456
  reg0.array[0].handleOnData();
}

static function <none>(s: other, _: hxd.net.Socket) {
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = new hrt.impl.RemoteConsoleConnection@25576(s.1, reg1);
  // <none>@334
  var connection = <none>(alloc_array([missing expr], 1));
  if (connection.length <= 0) {
  }
  // push@64
  // closure : <none>@31496
  reg1.onError = connection.<none>;
  // closure : <none>@31497
  reg1.onData = connection.<none>;
  if (s.0 != null) {
    if (connection.length <= 0) {
    }
    s.0(connection.array[0]);
  }
  if (connection.length <= 0) {
  }
  connection.array[0].log("Client connected");
}

static function <none>(msg: other, _: <none>) {
  if (!hrt.impl.$RemoteConsole.SILENT_CONNECT) {
    // __add__@21
    msg.1.logError("Socket Error: " + reg1);
  }
  // close@31443
  msg.1.close();
  if (msg.0 != null) {
    msg.0(false);
  }
}

static function <none>(_: hrt.impl.RemoteConsoleConnection) {
  // handleOnData@31456
  reg0.handleOnData();
}

static function <none>(_: other) {
  reg0.1.log("Connected to server");
  if (reg0.0 != null) {
    reg0.0(true);
  }
}

static function <none>(s1: other, s2: other): Int {
  return -1;
  return 1;
}

static function <none>(s1: other, s2: other): Int {
  return -1;
  return 1;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(result: other, _: Dynamic) {
  // sendData@31455
  result.1.sendData(null, reg1, -result.0);
}

static function <none>(args: other, onDone: Dynamic, _: Function) {
  // alloc_array@333
  // <none>@334
  // alloc@626
  // callMethod@16370
  reg2(callMethod(args.0, args.1, alloc(<none>(alloc_array([missing expr], 0)), true)));
}

static function <none>(args: other, onDone: Dynamic, _: Function) {
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = reg2;
  // <none>@334
  // alloc@626
  // callMethod@16370
}

static function <none>(args: other, onDone: Dynamic, _: Function) {
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = onDone;
  // <none>@334
  // alloc@626
  // callMethod@16370
  reg2(callMethod(args.0, args.1, alloc(<none>(alloc_array([missing expr], 1)), true)));
}

static function <none>(args: other, onDone: Dynamic, _: Function) {
  // alloc_array@333
  alloc_array([missing expr], 2)[0] = onDone;
  alloc_array([missing expr], 2)[1] = reg2;
  // <none>@334
  // alloc@626
  // callMethod@16370
}

static function <none>(cl: other, _: Dynamic) {
  // hasRtti@31006
  if (!hasRtti(reg1)) {
    return;
  }
  // getRtti@30976
  var rtti = getRtti(reg1);
  while (rtti.fields.length > 0) {
    if (rtti.fields.length <= 0) {
      var field = null;
    }
    field = rtti.fields.array[0];
    0++;
    var cmd = null;
    while (field.meta.length > 0) {
      if (field.meta.length <= 0) {
        var m = null;
      }
      m = field.meta.array[0];
      0++;
      if (m.name == "cmd") {
        cmd = m;
        break;
      }
    }
    if (cmd != null) {
      if (field.type.constructorIndex == 4) {
        var args = field.type.0;
        var ret = field.type.1;
        var name = field.name;
        // field@15987
        var func = field(cl.0, field.name);
        var f = null;
        if (args.length == 0) {
          // closure capture
          <construct0>().0 = cl.0;
          // closure capture
          <construct0>().1 = func;
          // closure : <none>@31506
          f = (args: other, onDone: Dynamic, _: Function) -> {
            // alloc_array@333
            // <none>@334
            // alloc@626
            // callMethod@16370
            reg2(callMethod(args.0, args.1, alloc(<none>(alloc_array([missing expr], 0)), true)));
          };
          break;
        }
        if (args.length == 1) {
          if (args.length <= 0) {
          }
          if (args.array[0].t.constructorIndex == 4) {
            // closure capture
            <construct0>().0 = cl.0;
            // closure capture
            <construct0>().1 = func;
            // closure : <none>@31507
            f = (args: other, onDone: Dynamic, _: Function) -> {
              // alloc_array@333
              alloc_array([missing expr], 1)[0] = reg2;
              // <none>@334
              // alloc@626
              // callMethod@16370
            };
            break;
          }
        }
        if (args.length == 1) {
          // closure capture
          <construct0>().0 = cl.0;
          // closure capture
          <construct0>().1 = func;
          // closure : <none>@31508
          f = (args: other, onDone: Dynamic, _: Function) -> {
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = onDone;
            // <none>@334
            // alloc@626
            // callMethod@16370
            reg2(callMethod(args.0, args.1, alloc(<none>(alloc_array([missing expr], 1)), true)));
          };
          break;
        }
        if (args.length == 2) {
          if (args.length <= 1) {
          }
          if (args.array[1].t.constructorIndex == 4) {
            // closure capture
            <construct0>().0 = cl.0;
            // closure capture
            <construct0>().1 = func;
            // closure : <none>@31509
            f = (args: other, onDone: Dynamic, _: Function) -> {
              // alloc_array@333
              alloc_array([missing expr], 2)[0] = onDone;
              alloc_array([missing expr], 2)[1] = reg2;
              // <none>@334
              // alloc@626
              // callMethod@16370
            };
            break;
          }
        }
        // string@388
        // __add__@21
        cl.1.logError("Invalid @cmd, found: " + string(args));
        continue;
        // registerCommand@31458
        cl.1.registerCommand(name, f);
        if (cmd.params.length == 1) {
          if (cmd.params.length <= 0) {
          }
          // replace@490
          // trim@15799
          var alias = trim(replace(cmd.params.array[0], """, ""));
          // registerCommand@31458
          cl.1.registerCommand(alias, f);
        }
      }
    }
  }
}

static function <none>(args: hrt.impl.RemoteConsoleConnection, _: other) {
  if (reg1.action != null) {
    if (reg1.action.length == 4) {
      // string_compare@2484
    }
  }
  if (string_compare(reg1.action.bytes, "dump", reg1.action.length) != 0) {
    if (reg1.action != null) {
      if (reg1.action.length == 5) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(reg1.action.bytes, "pause", reg1.action.length) != 0) {
    if (reg1.action != null) {
      if (reg1.action.length == 6) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(reg1.action.bytes, "resume", reg1.action.length) != 0) {
    if (reg1.action != null) {
      if (reg1.action.length == 5) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(reg1.action.bytes, "start", reg1.action.length) != 0) {
    if (reg1 != null) {
    }
    // __add__@21
    // __add__@21
    // sendLogError@31463
    args.sendLogError("profCpu: action " + null + " not supported");
  } else {
    // event@19336
    event(-6, null);
    // event@19336
    event(-4, null);
    // event@19336
    event(-3, null);
    // event@19336
    event(-4, null);
    // event@19336
    event(-5, null);
    if (reg1.samples > 0) {
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    // event@19336
    event(-7, "" + 10000);
    // event@19336
    event(-3, null);
    // event@19336
    event(-5, null);
  }
}

static function <none>(_: other) {
  reg0.2(reg0.0);
  reg0.1(null);
}

static function <none>(count: other, errCount: Int, _: Int) {
  if (reg2 > 0) {
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // sendLogError@31463
    count.1.sendLogError("Build files has " + reg2 + " errors, please check game log for more details");
  }
  count.0(errCount);
}

