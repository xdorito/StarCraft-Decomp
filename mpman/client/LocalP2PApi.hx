// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.client.$LocalP2PApi extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    // __constructor__@16165
    __constructor__(this, configs);
  }
}

class mpman.client.LocalP2PApi extends mpman.client.MPApi {

  static function __constructor__(configs: mpman.client.LocalP2PApi, _: hl.types.ArrayObj) {
    // __constructor__@16165
    __constructor__(this, configs);
  }

  function get_isConnected(): Bool {
    return false;
  }

  function updateServerTimestamp(_: Function) {
    if (onReady != null) {
      onReady(null);
    }
  }

  function command(args: <none>, _: Dynamic): mpman.Promise {
    // thrown@23
    throw thrown("Not supported")
  }

  function login(forceSID: Function, _: other) {
    callb(true);
  }
}

