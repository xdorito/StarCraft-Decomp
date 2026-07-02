// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.net.$Step extends hl.Enum {
  var WaitMessage: other;

  dynamic function Header(): other {
    return Header(reg0);
  }
}

class mpman.net.$WSConnection extends hl.Class {
  var MAX_BUFFER_SIZE: Int;
  var BIG_PACKET: Int;

  dynamic function __constructor__() {
    if (this.onJSON == null) {
      // closure : onJSON@37834
      this.onJSON = this.onJSON;
    }
    if (this.onBinaryData == null) {
      // closure : onBinaryData@37835
      this.onBinaryData = this.onBinaryData;
    }
    this.lastReceive = sys_time();
    // alloc@350
    this.headerBytes = alloc(32);
    this.inputPosition = 0;
    this.lesserOutput = 0;
    this.deliverPosition = 0;
    // __constructor__@16161
    __constructor__(this);
  }
}

class mpman.net.WSConnection extends mpman.net.Connection {
  var socket: mpman.net.AsyncSocket;
  var inputBuffer: haxe.io.Bytes;
  var outputBuffer: haxe.io.Bytes;
  var deliverBuffer: haxe.io.Bytes;
  var deliverPosition: Int;
  var lesserOutput: Int;
  var inputPosition: Int;
  var step: other;
  var headerBytes: haxe.io.Bytes;
  var isServer: Bool;
  var lastReceive: Float;
  static var MAX_BUFFER_SIZE: Int;
  static var BIG_PACKET: Int;

  dynamic function onBinaryData(pos: haxe.io.Bytes, len: Int, _: Int) {
    this.onError("Binary data is not accepted");
  }

  dynamic function onJSON(_: Dynamic) {
    // handleCommand@16160
    this.handleCommand(obj["cmd"], obj["args"], obj["uid"]);
  }

  static function __constructor__(_: mpman.net.WSConnection) {
    if (this.onJSON == null) {
      // closure : onJSON@37834
      this.onJSON = this.onJSON;
    }
    if (this.onBinaryData == null) {
      // closure : onBinaryData@37835
      this.onBinaryData = this.onBinaryData;
    }
    this.lastReceive = sys_time();
    // alloc@350
    this.headerBytes = alloc(32);
    this.inputPosition = 0;
    this.lesserOutput = 0;
    this.deliverPosition = 0;
    // __constructor__@16161
    __constructor__(this);
  }

  function get_connected(): Bool {
    if (this.socket != null) {
    }
    return false;
  }

  function startServer(port: <none>, _tmp_onConnect: Int, _: Function) {
    this.socket = new mpman.net.AsyncSocket@7184();
    // closure : <none>@38107
    this.socket.onData = (_: haxe.io.Bytes, _: Int) -> {
      // thrown@23
      throw thrown("assert")
    };
    // closure : <none>@38108
    this.socket.onClose = () -> {
      mpman.$Api.logError("Server socket was closed, exiting...");
      // closure : <none>@38109
      // delay@2867
      // toString@14286
      new dynobj@10325()["fileName"] = "mpman/net/WSConnection.hx";
      new dynobj@10325()["lineNumber"] = 195;
      new dynobj@10325()["className"] = "mpman.net.WSConnection";
      new dynobj@10325()["methodName"] = "startServer";
      trace(toString(callStack()));
    };
    // closure : <none>@38110
    // startServer@16842
    startServer(this.socket, host, port, this.ssl, _tmp_onConnect.<none>);
  }

  function forceClose() {
    if (this.socket == null) {
      return;
    }
    // close@37833
    this.close();
    this.onClosed();
  }

  function initConnect(port: <none>, ssl: Int, done: Bool, _: Function) {
    this.socket = new mpman.net.AsyncSocket@7184();
    // closure : processData@37828
    this.socket.onData = this.processData;
    // closure : <none>@38111
    this.socket.onClose = this.<none>;
    // closure : <none>@38112
    this.socket.onError = this.<none>;
    // closure capture
    <construct0>().0 = host;
    // closure capture
    <construct0>().1 = done;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@38113
    // connect@16839
    connect(this.socket, new sys.net.Host@3957(host), port, ssl, (b: other, _: Bool) -> {
      if (!reg1) {
        // close@37833
        b.2.close();
        b.2.onError("Connection failure");
        return;
      }
      // setFastSend@16841
      b.2.socket.setFastSend(true);
      // alloc@350
      var randomKey = alloc(16);
      while (randomKey.length > 0) {
        var i = 0;
        i++;
        // random@386
        // set@352
        randomKey.set(i, random(256));
      }
      // alloc_array@333
      alloc_array([missing expr], 10)[0] = "GET / HTTP/1.1";
      // __add__@21
      alloc_array([missing expr], 10)[1] = "Host: " + b.0;
      alloc_array([missing expr], 10)[2] = "Upgrade: websocket";
      alloc_array([missing expr], 10)[3] = "Connection: Upgrade";
      // encode@17828
      // __add__@21
      alloc_array([missing expr], 10)[4] = "Sec-WebSocket-Key: " + encode(randomKey, null);
      alloc_array([missing expr], 10)[5] = "Sec-WebSocket-Version: 13";
      // __add__@21
      alloc_array([missing expr], 10)[6] = "X-Ident: " + b.2.identKey;
      // toHex@366
      // __add__@21
      // encode@15973
      // __add__@21
      alloc_array([missing expr], 10)[7] = "X-Pass: " + encode(randomKey.toHex() + b.2.secretKey);
      alloc_array([missing expr], 10)[8] = "";
      alloc_array([missing expr], 10)[9] = "";
      // <none>@334
      var header = <none>(alloc_array([missing expr], 10));
      // join@61
      // writeString@16843
      b.2.socket.writeString(header.join("
"));
      b.2.step = Header(b.1);
    });
  }

  function handleRequest(_: haxe.ds.StringMap): Bool {
    // get@532
    var hash = headers.get("x-hash");
    // get@532
    var sec = headers.get("sec-websocket-key");
    if (hash == null) {
      hash = sec;
    }
    // get@532
    var ident = headers.get("x-ident");
    // get@532
    var pass = headers.get("x-pass");
    var key = if (hash == null) {
      null;
    } else {
      try {
        // decode@17822
        key = decode(hash, null);
      }
      null;
    };
    var authPass = if (ident == null) {
      null;
    } else {
      this.onAuth(ident);
    };
    if (key != null) {
      if (ident != null) {
        if (pass != null) {
          if (authPass != null) {
            // toHex@366
            // __add__@21
            // encode@15973
          }
        }
      }
    }
    if (encode(key.toHex() + authPass) != pass) {
      // forceClose@37824
      this.forceClose();
      return false;
    }
    this.identKey = ident;
    // __add__@21
    // ofString@368
    var bytes = ofString(hash + "258EAFA5-E914-47DA-95CA-C5AB0DC85B11", null);
    // alloc_array@333
    alloc_array([missing expr], 6)[0] = "HTTP/1.1 101 Switching Protocols";
    alloc_array([missing expr], 6)[1] = "Upgrade: websocket";
    alloc_array([missing expr], 6)[2] = "Connection: Upgrade";
    // make@16331
    // encode@17828
    // __add__@21
    alloc_array([missing expr], 6)[3] = "Sec-WebSocket-Accept: " + encode(make(bytes), null);
    alloc_array([missing expr], 6)[4] = "";
    alloc_array([missing expr], 6)[5] = "";
    // <none>@334
    var response = <none>(alloc_array([missing expr], 6));
    // join@61
    // writeString@16843
    this.socket.writeString(response.join("
"));
    return true;
  }

  function discardBytes(_: Int) {
    if (len > this.inputPosition) {
      // thrown@23
      throw thrown("assert")
    }
    this.inputPosition = this.inputPosition - len;
    // blit@353
    blit(this.inputBuffer, 0, this.inputBuffer, len, this.inputPosition);
  }

  function processData(len: haxe.io.Bytes, _: Int) {
    if (buf == null) {
      // close@37833
      this.close();
      this.onClosed();
      return;
    }
    if (this.socket == null) {
      this.onError("Receive data after close()");
      return;
    }
    if (this.inputBuffer == null) {
      // alloc@350
      this.inputBuffer = alloc(1024);
    }
    if (this.inputPosition + len > this.inputBuffer.length) {
      var nsize = this.inputBuffer.length;
      var req = this.inputPosition + len;
      if (req > mpman.net.$WSConnection.MAX_BUFFER_SIZE) {
        // close@37833
        this.close();
        this.onError("Maximum buffer size exceeded");
        return;
      }
      while (req > nsize) {
        nsize = nsize * 3 >> 1;
      }
      // alloc@350
      var nbuf = alloc(nsize);
      // blit@353
      blit(nbuf, 0, this.inputBuffer, 0, this.inputPosition);
      this.inputBuffer = nbuf;
    }
    // blit@353
    blit(this.inputBuffer, this.inputPosition, buf, 0, len);
    this.inputPosition = this.inputPosition + len;
    this.lastReceive = sys_time();
    var inputBuffer = this.inputBuffer;
    while (this.inputPosition > 0) {
      switch (this.step.constructorIndex) {
        case 0:
          var done = this.step.0;
          var sep = "

";
          var pos = 0;
          var i = 0;
          while (this.inputPosition > i) {
            reg12++;
            // get@351
            var b = inputBuffer.get(i);
            // charCodeAt@3
            if (sep.charCodeAt(pos) != null) {
              if (sep.charCodeAt(pos) == b) {
                pos++;
                if (pos == sep.length) {
                  try {
                    // getString@364
                    // split@7
                    var headerLines = inputBuffer.getString(0, reg12 - 4, null).split("
");
                  }
                  // close@37833
                  this.close();
                  this.onError("Failed to decode headers");
                  return;
                  if (this.isServer) {
                    var headers = new haxe.ds.StringMap@137();
                    while (headerLines.length > 0) {
                      if (headerLines.length <= 0) {
                        var h = null;
                      }
                      h = headerLines.array[0];
                      0++;
                      // indexOf@5
                      var p = h.indexOf(": ", null);
                      if (0 > p) {
                        continue;
                      }
                      // substr@8
                      // toLowerCase@1
                      var key = h.substr(0, p).toLowerCase();
                      // substr@8
                      var value = h.substr(p + 2, null);
                      // toLowerCase@1
                      // set@533
                      headers.set(key.toLowerCase(), value);
                    }
                    // handleRequest@37826
                    if (!this.handleRequest(headers)) {
                      return;
                    }
                  }
                  if (headerLines.length == 0) {
                    // alloc_array@333
                    // <none>@334
                    var parts = <none>(alloc_array([missing expr], 0));
                  }
                  if (parts.length <= 0) {
                  }
                  // split@7
                  parts = parts.array[0].split(" ");
                  if (parts.length <= 1) {
                  }
                  if (parts.array[1] != "101") {
                    // close@37833
                    this.close();
                    this.onError("Websocket refused");
                    return;
                  }
                  // discardBytes@37827
                  this.discardBytes(reg12);
                  this.step = [unknown enum variant];
                  if (done != null) {
                    done();
                  }
                  break;
                }
              }
            }
            if (pos > 0) {
              reg12--;
              pos = 0;
            }
          }
          if (this.step.constructorIndex == 0) {
            break;
          }
        case 1:
          if (2 > this.inputPosition) {
            return;
          }
          pos = 0;
          if (inputBuffer.length <= pos + 1) {
            var header = 0;
          }
          header = header;
          pos = pos + 2;
          var op = header && 15;
          if (header && 128 != 0) {
            var fin = true;
          }
          fin = false;
          var rsv = header >> 4 && 7;
          if (header && 32768 != 0) {
            var hasMask = true;
          }
          hasMask = false;
          len = header >> 8 && 127;
          if (rsv != 0) {
            // close@37833
            this.close();
            this.onError("Invalid WS:RSV");
            return;
          }
          if (!fin) {
            // close@37833
            this.close();
            this.onError("Invalid WS:FIN");
            return;
          }
          if (len == 126) {
            if (4 > this.inputPosition) {
              return;
            }
            reg25++;
            // get@351
            reg33++;
            // get@351
            len = inputBuffer.get(pos) << 8 || inputBuffer.get(reg25);
          }
          if (len == 127) {
            if (10 > this.inputPosition) {
              return;
            }
            reg25++;
            // get@351
            if (inputBuffer.get(reg33) == 0) {
              reg25++;
              // get@351
              if (inputBuffer.get(reg25) == 0) {
                reg25++;
                // get@351
                if (inputBuffer.get(reg25) == 0) {
                  reg25++;
                  // get@351
                  if (inputBuffer.get(reg25) == 0) {
                    var isBigInt = false;
                  }
                }
              }
            }
            isBigInt = true;
            reg25++;
            // get@351
            reg33++;
            // get@351
            reg33++;
            // get@351
            reg33++;
            // get@351
            len = inputBuffer.get(reg25) << 24 || inputBuffer.get(reg25) << 16 || inputBuffer.get(reg33) << 8 || inputBuffer.get(reg33);
            if (!isBigInt) {
              if (0 <= len) {
              }
            }
            if (len > mpman.net.$WSConnection.MAX_BUFFER_SIZE) {
              // close@37833
              this.close();
              this.onError("Maximum buffer size exceeded");
              return;
            }
          }
          if (hasMask) {
          }
          if (len + reg33 + 0 > this.inputPosition) {
            return;
          }
          if (hasMask) {
            // getInt32@361
            var mask = inputBuffer.getInt32(reg33);
            p = reg33 + 4;
            pos = p;
            i = 0;
            while (len >> 2 > i) {
              i++;
              // getInt32@361
              var d = inputBuffer.getInt32(pos) ^ mask;
              // setInt32@363
              inputBuffer.setInt32(pos, d);
              p = pos + 4;
            }
            while (pos + len > p) {
              // get@351
              d = inputBuffer.get(p) ^ mask && 255;
              // set@352
              inputBuffer.set(p, d);
              mask = mask >> 8;
              p++;
            }
          }
          switch (op) {
            default:
              // close@37833
              this.close();
              // itos@24
              // __alloc__@16
              // __add__@21
              this.onError("Unsupported WS:OP " + op);
              return;
              try {
                // doParse@16689
                var obj = new haxe.format.JsonParser@10669("Unsupported WS:OP " + op).doParse();
              }
              // close@37833
              this.close();
              this.onError("Could not decode command");
              return;
              this.onJSON(obj);
            case 2:
              if (this.deliverBuffer != null) {
              }
              if (this.deliverPosition + len > this.deliverBuffer.length) {
                // alloc@350
                this.deliverBuffer = alloc(this.deliverPosition + len);
              }
              // blit@353
              blit(this.deliverBuffer, this.deliverPosition, inputBuffer, pos, len);
              pos = pos + len;
              // discardBytes@37827
              this.discardBytes(pos);
              var dpos = this.deliverPosition;
              this.deliverPosition = this.deliverPosition + len;
              this.onBinaryData(this.deliverBuffer, dpos, len);
              this.deliverPosition = dpos;
              if (this.inputBuffer == null) {
                break;
              }
              continue;
              // close@37833
              this.close();
              this.onClosed();
              return;
              // sub@355
              // sendMessage@37829
              this.sendMessage(10, inputBuffer.sub(pos, len));
            case 10:
          }
          if (this.inputBuffer == null) {
            break;
          }
          pos = pos + len;
          // discardBytes@37827
          this.discardBytes(pos);
      }
    }
    if (this.autoClose) {
      // keys@2583
      if (!this.waitingCommands.keys().hasNext()) {
        // close@37833
        this.close();
      }
    }
  }

  function sendMessage(bytes: Int, _: haxe.io.Bytes) {
    var need = bytes.length + 10;
    if (this.outputBuffer != null) {
    }
    if (need > this.outputBuffer.length) {
      var size = 1024;
      while (need > size) {
        size = size * 3 / 2;
      }
      // alloc@350
      this.outputBuffer = alloc(size);
    } else {
      if (this.outputBuffer.length >> 1 > need) {
      }
      if (this.outputBuffer.length > 1024) {
        this.lesserOutput++;
        this.lesserOutput = this.lesserOutput;
        if (this.lesserOutput > 1024) {
          // alloc@350
          this.outputBuffer = alloc(this.outputBuffer.length >> 1);
          this.lesserOutput = 0;
        }
      } else {
        this.lesserOutput = 0;
      }
    }
    var pos = 0;
    var header = this.outputBuffer;
    reg7++;
    // toInt@38106
    // set@352
    header.set(pos, 128 || toInt(message));
    if (126 > bytes.length) {
      reg7++;
      // set@352
      header.set(reg7, bytes.length);
    } else {
      if (65536 > bytes.length) {
        reg7++;
        // set@352
        header.set(reg7, 126);
        reg7++;
        // set@352
        header.set(reg7, bytes.length >> 8);
        reg7++;
        // set@352
        header.set(reg7, bytes.length && 255);
      } else {
        reg7++;
        // set@352
        header.set(reg7, 127);
        reg7++;
        // set@352
        header.set(reg7, 0);
        reg7++;
        // set@352
        header.set(reg7, 0);
        reg7++;
        // set@352
        header.set(reg7, 0);
        reg7++;
        // set@352
        header.set(reg7, 0);
        reg7++;
        // set@352
        header.set(reg7, bytes.length >> 24);
        reg7++;
        // set@352
        header.set(reg7, bytes.length >> 16 && 255);
        reg7++;
        // set@352
        header.set(reg7, bytes.length >> 8 && 255);
        reg7++;
        // set@352
        header.set(reg7, bytes.length && 255);
      }
    }
    // blit@353
    blit(header, reg7, bytes, 0, bytes.length);
    pos = reg7 + bytes.length;
    // write@16844
    this.socket.write(header, 0, pos);
    if (bytes.length > 262144) {
      this.lastReceive = sys_time() + bytes.length / 65536;
    }
  }

  function sendText(_: <none>) {
    // ofString@368
    // sendMessage@37829
    this.sendMessage(1, ofString(text, null));
  }

  function sendBytes(_: haxe.io.Bytes) {
    // sendMessage@37829
    this.sendMessage(2, bytes);
  }

  function sendPing(_: haxe.io.Bytes) {
    if (bytes == null) {
      // alloc@350
    }
    // sendMessage@37829
    this.sendMessage(9, bytes);
  }

  function close() {
    // close@16147
    this.close();
    this.lastReceive = 0;
    this.step = [unknown enum variant];
    if (this.socket != null) {
      // close@16848
      this.socket.close();
      this.socket = null;
    }
    this.outputBuffer = null;
    this.inputBuffer = null;
    this.inputPosition = 0;
    this.deliverBuffer = null;
    this.deliverPosition = 0;
  }

  function sendCommand(args: <none>, uid: Dynamic, _: Int) {
    // get_connected@37822
    if (!this.get_connected()) {
      return;
    }
    var obj = {uid: uid};
    if (args != null) {
      obj["args"] = args;
    }
    if (cmd != "") {
      obj["cmd"] = cmd;
    }
    // print@16673
    // ofString@368
    // sendMessage@37829
    this.sendMessage(1, ofString(print(obj, null, null), null));
  }
}

class mpman.net._WSConnection.$Message_Impl_ extends hl.Class {
  var Text: Int;
  var Binary: Int;
  var Ping: Int;
  var Pong: Int;

  dynamic function toInt(): Int {
    return this;
  }
}

static function <none>(_: haxe.io.Bytes, _: Int) {
  // thrown@23
  throw thrown("assert")
}

static function <none>() {
  // sys_exit@402
  sys_exit(-1);
}

static function <none>() {
  mpman.$Api.logError("Server socket was closed, exiting...");
  // closure : <none>@38109
  // delay@2867
  // toString@14286
  new dynobj@10325()["fileName"] = "mpman/net/WSConnection.hx";
  new dynobj@10325()["lineNumber"] = 195;
  new dynobj@10325()["className"] = "mpman.net.WSConnection";
  new dynobj@10325()["methodName"] = "startServer";
  trace(toString(callStack()));
}

static function <none>(s: Function, _: mpman.net.AsyncSocket) {
  var ws = new mpman.net.WSConnection@7183();
  // setFastSend@16841
  reg1.setFastSend(true);
  // closure : processData@37828
  reg1.onData = ws.processData;
  // closure : forceClose@37824
  reg1.onClose = ws.forceClose;
  ws.step = Header(null);
  ws.isServer = true;
  ws.socket = reg1;
  s(ws);
}

static function <none>(_: mpman.net.WSConnection) {
  // close@37833
  reg0.close();
  reg0.onClosed();
}

static function <none>(e: mpman.net.WSConnection, _: Dynamic) {
  // close@37833
  e.close();
  // string@388
  e.onError(string(reg1));
}

static function <none>(b: other, _: Bool) {
  if (!reg1) {
    // close@37833
    b.2.close();
    b.2.onError("Connection failure");
    return;
  }
  // setFastSend@16841
  b.2.socket.setFastSend(true);
  // alloc@350
  var randomKey = alloc(16);
  while (randomKey.length > 0) {
    var i = 0;
    i++;
    // random@386
    // set@352
    randomKey.set(i, random(256));
  }
  // alloc_array@333
  alloc_array([missing expr], 10)[0] = "GET / HTTP/1.1";
  // __add__@21
  alloc_array([missing expr], 10)[1] = "Host: " + b.0;
  alloc_array([missing expr], 10)[2] = "Upgrade: websocket";
  alloc_array([missing expr], 10)[3] = "Connection: Upgrade";
  // encode@17828
  // __add__@21
  alloc_array([missing expr], 10)[4] = "Sec-WebSocket-Key: " + encode(randomKey, null);
  alloc_array([missing expr], 10)[5] = "Sec-WebSocket-Version: 13";
  // __add__@21
  alloc_array([missing expr], 10)[6] = "X-Ident: " + b.2.identKey;
  // toHex@366
  // __add__@21
  // encode@15973
  // __add__@21
  alloc_array([missing expr], 10)[7] = "X-Pass: " + encode(randomKey.toHex() + b.2.secretKey);
  alloc_array([missing expr], 10)[8] = "";
  alloc_array([missing expr], 10)[9] = "";
  // <none>@334
  var header = <none>(alloc_array([missing expr], 10));
  // join@61
  // writeString@16843
  b.2.socket.writeString(header.join("
"));
  b.2.step = Header(b.1);
}

