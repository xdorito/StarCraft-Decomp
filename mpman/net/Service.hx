// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.net.$Service extends hl.Class {

  dynamic function __constructor__(_: mpman.User) {
    if (this.onConnect == null) {
      // closure : onConnect@12742
      this.onConnect = this.onConnect;
    }
    if (this.onStop == null) {
      // closure : onStop@12743
      this.onStop = this.onStop;
    }
    if (this.onData == null) {
      // closure : onData@12744
      this.onData = this.onData;
    }
    if (this.onAuthChange == null) {
      // closure : onAuthChange@12745
      this.onAuthChange = this.onAuthChange;
    }
    this.user = user;
  }
}

class mpman.net.Service {
  var user: mpman.User;

  dynamic function onAuthChange(clients: Bool, _: hl.types.ArrayObj) {}

  dynamic function onStop() {}

  dynamic function onData(pos: haxe.io.Bytes, len: Int, _: Int) {}

  dynamic function onConnect(_: mpman.net.Service) {}

  static function __constructor__(user: mpman.net.Service, _: mpman.User) {
    if (this.onConnect == null) {
      // closure : onConnect@12742
      this.onConnect = this.onConnect;
    }
    if (this.onStop == null) {
      // closure : onStop@12743
      this.onStop = this.onStop;
    }
    if (this.onData == null) {
      // closure : onData@12744
      this.onData = this.onData;
    }
    if (this.onAuthChange == null) {
      // closure : onAuthChange@12745
      this.onAuthChange = this.onAuthChange;
    }
    this.user = user;
  }

  function getPacketHeaderSize(): Int {
    return 0;
  }

  function send(_: haxe.io.Bytes) {}

  function stop() {}
}

