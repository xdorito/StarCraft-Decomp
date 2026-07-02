// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.net.$Client extends hl.Class {

  dynamic function __constructor__(s: mpman.net.Host, _: mpman.net.Service) {
    if (this.onDisconnected == null) {
      // closure : onDisconnected@12731
      this.onDisconnected = this.onDisconnected;
    }
    this.processData = true;
    // __constructor__@5312
    __constructor__(this, host);
    this.service = s;
    // closure : <none>@37982
    s.onData = this.<none>;
    // closure : <none>@37983
    s.onStop = this.<none>;
  }
}

class mpman.net.Client extends hxbit.NetworkClient {
  var service: mpman.net.Service;
  var processData: Bool;
  var bufferedData: haxe.io.BytesBuffer;

  dynamic function onDisconnected() {}

  static function __constructor__(host: mpman.net.Client, s: mpman.net.Host, _: mpman.net.Service) {
    if (this.onDisconnected == null) {
      // closure : onDisconnected@12731
      this.onDisconnected = this.onDisconnected;
    }
    this.processData = true;
    // __constructor__@5312
    __constructor__(this, host);
    this.service = s;
    // closure : <none>@37982
    s.onData = this.<none>;
    // closure : <none>@37983
    s.onStop = this.<none>;
  }

  function set_processData(_: Bool): Bool {
    if (this.processData == b) {
      return b;
    }
    if (!b) {
      this.bufferedData = new haxe.io.BytesBuffer@814();
    } else {
      // getBytes@5201
      var bytes = this.bufferedData.getBytes();
      this.bufferedData = null;
      // processMessagesData@5299
      this.processMessagesData(bytes, 0, bytes.length);
    }
    this.processData = b;
    return b;
  }

  function toString(): <none> {
    if (this.service == null) {
      return "STOPPED";
    }
    if (this.service.user == null) {
      return "NOTAUTH";
    }
    // toString@12747
    return this.service.user.toString();
  }

  function get_user(): mpman.User {
    var u = if (this.service == null) {
      null;
    } else {
      this.service.user;
    };
    if (u == null) {
      u = getNull();
    }
    return u;
  }

  function send(_: haxe.io.Bytes) {
    this.service.onConnect(data);
  }

  function timeout() {
    var s = this.service;
    // timeout@5300
    this.timeout();
    this.onDisconnected();
    if (s != null) {
      s.onConnect(null);
    }
  }

  function stop() {
    // stop@5301
    this.stop();
    if (this.service != null) {
      this.service.onStop();
      this.service = null;
    }
  }

  function __string(): hl.Bytes {
    // toString@12733
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

static function <none>(data: mpman.net.Client, pos: haxe.io.Bytes, len: Int, _: Int) {
  if (!data.processData) {
    if (0 <= len) {
      if (0 <= reg3) {
      }
    }
    if (len + reg3 > pos.length) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    // __add@5200
    data.bufferedData.__add(pos.b, len, reg3);
    return;
  }
  // processMessagesData@5299
  data.processMessagesData(pos, len, reg3);
}

static function <none>(_: mpman.net.Client) {
  reg0.service = null;
  // stop@12737
  reg0.stop();
  reg0.onDisconnected();
}

