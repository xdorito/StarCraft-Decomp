// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.$Realms extends hl.Class {

  dynamic function resolveServerAddress(sid: <none>, userDefinedParams: Dynamic, callb: Function) {
    // run@15990
    // closure : <none>@37739
    // send@16113
    // closure : <none>@37740
    if (callb.<none> == null) {
    } else {
      // closure : <none>@21642
    }
    // handle@16124
  }

  dynamic function loadUserInfo(zone: <none>, callb: Function) {
    // closure : <none>@37726
    // send@16113
    // closure : <none>@37727
    if (callb.<none> == null) {
    } else {
      // closure : <none>@37729
    }
    // handle@16124
  }

  dynamic function loadRealmDetails(callb: Function) {
    // closure : <none>@37733
    // send@16113
    // closure : <none>@37734
    if (callb.<none> == null) {
    } else {
      // closure : <none>@37735
    }
    // handle@16124
  }

  dynamic function loadCurrentRealms(callb: Function) {
    // closure : <none>@37730
    // send@16113
    // closure : <none>@37731
    if (callb.<none> == null) {
    } else {
      // closure : <none>@37732
    }
    // handle@16124
  }

  dynamic function loadFriendsRealms(friends: hl.types.ArrayObj, callb: Function) {
    // closure : <none>@37736
    // send@16113
    // closure : <none>@37737
    if (callb.<none> == null) {
    } else {
      // closure : <none>@37738
    }
    // handle@16124
  }
}

class mpman.$RealmServer extends hl.Class {

  dynamic function saveUserInfo(inf: other, onSaved: Function) {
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

  dynamic function broadcastMessage() {
    // toHex@366
  }

  dynamic function setApi() {
    // closure : <none>@37741
    if (api.<none> == null) {
    } else {
      // closure : <none>@37742
    }
    // addService@16097
    get().addService("realm", api.<none>.<none>);
  }
}

class mpman.Realms {

  static function resolveServerAddress(realm: <none>, sid: <none>, userDefinedParams: Dynamic, callb: Function) {
    // run@15990
    // closure : <none>@37739
    // send@16113
    // closure : <none>@37740
    if (callb.<none> == null) {
    } else {
      // closure : <none>@21642
    }
    // handle@16124
  }

  static function loadUserInfo(id: <none>, zone: <none>, callb: Function) {
    // closure : <none>@37726
    // send@16113
    // closure : <none>@37727
    if (callb.<none> == null) {
    } else {
      // closure : <none>@37729
    }
    // handle@16124
  }

  static function loadRealmDetails(realm: <none>, callb: Function) {
    // closure : <none>@37733
    // send@16113
    // closure : <none>@37734
    if (callb.<none> == null) {
    } else {
      // closure : <none>@37735
    }
    // handle@16124
  }

  static function loadCurrentRealms(zone: <none>, callb: Function) {
    // closure : <none>@37730
    // send@16113
    // closure : <none>@37731
    if (callb.<none> == null) {
    } else {
      // closure : <none>@37732
    }
    // handle@16124
  }

  static function loadFriendsRealms(zone: <none>, friends: hl.types.ArrayObj, callb: Function) {
    // closure : <none>@37736
    // send@16113
    // closure : <none>@37737
    if (callb.<none> == null) {
    } else {
      // closure : <none>@37738
    }
    // handle@16124
  }
}

static function <none>(_: Function) {
  // alloc_array@333
  // <none>@334
  reg0(<none>(alloc_array([missing expr], 0)));
}

static function <none>(r: other): other {
  // ofHex@370
  return {meta: ofHex(r.meta), realm: r.realm, zone: r.zone};
}

static function <none>(r: Function, _: other) {
  // closure : <none>@37728
  r(reg1.map((r: other) -> {
    // ofHex@370
    return {meta: ofHex(r.meta), realm: r.realm, zone: r.zone};
  }));
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(_: Function) {
  reg0(null);
}

static function <none>(r: Function, _: other) {
  r(reg1);
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(_: Function) {
  reg0(null);
}

static function <none>(r: Function, _: other) {
  r(reg1);
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(_: Function) {
  reg0(null);
}

static function <none>(r: Function, _: hl.types.ArrayObj) {
  r(reg1);
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(_: Function) {
  reg0(null);
}

static function <none>(r: Function, _: <none>) {
  r(reg1);
}

static function <none>(cmd: other, args: <none>, _: other): mpman.Promise {
  if (args != null) {
    if (args.length == 19) {
      // string_compare@2484
    }
  }
  if (string_compare(args.bytes, "realm/alertshutdown", args.length) != 0) {
    if (args != null) {
      if (args.length == 15) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(args.bytes, "realm/broadcast", args.length) != 0) {
    if (args != null) {
      if (args.length == 19) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(args.bytes, "realm/globalmessage", args.length) != 0) {
  } else {
    // value@16134
    return value(true);
    // ofHex@370
    // value@16134
    return value(true);
    var amsgs = reg2.msgs;
    var msgs = new haxe.ds.StringMap@137();
    while (reg2.msgs.length > 0) {
      if (reg2.msgs.length <= 0) {
        var lang = null;
      }
      lang = reg2.msgs.array[0];
      0++;
      // set@533
      msgs.set(lang.code, lang.msg);
    }
    // value@16134
    return value(true);
  }
  return null;
}

static function <none>(_: Function, _: <none>, _: Dynamic): mpman.Promise {
  return reg0(reg1, reg2);
}

static function <none>(r: Function, _: Bool) {
  if (r != null) {
    r(reg1);
  }
}

static function <none>(e: Function, _: Dynamic) {
  if (e != null) {
    e(false);
  }
}

