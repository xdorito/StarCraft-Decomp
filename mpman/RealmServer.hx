// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.RealmServer {

  static function saveUserInfo(id: <none>, inf: other, onSaved: Function) {
    if (inf.meta != null) {
      // toHex@366
    }
    // closure : <none>@37743
    if (onSaved.<none> == null) {
    } else {
      // closure : <none>@19227
    }
    // handle@16124
    // closure : <none>@37744
    // handleError@16125
  }

  static function broadcastMessage(msg: haxe.io.Bytes) {
    // toHex@366
  }

  static function setApi(api: other) {
    // closure : <none>@37741
    if (api.<none> == null) {
    } else {
      // closure : <none>@37742
    }
    // addService@16097
    get().addService("realm", api.<none>.<none>);
  }
}

