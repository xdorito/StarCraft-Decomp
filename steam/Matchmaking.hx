// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class steam.$Matchmaking extends hl.Class {
  var lobbies: haxe.ds.StringMap;
  var _init: Bool;
  var inviteCheck: Bool;

  dynamic function requestLobbyList(filters: other, resultsCount: other) {
    if (filters != null) {
      var f = filters;
      if (f.stringFilters != null) {
        while (f.stringFilters.length > 0) {
          if (f.stringFilters.length <= 0) {
            f = null;
          }
          f = f.stringFilters.array[0];
          0++;
          // toUtf8@11
          // toUtf8@11
          // request_filter_string@42091
          request_filter_string(f.key.toUtf8(), f.value.toUtf8(), f.comparison);
        }
      }
      if (f.intFilters != null) {
        while (f.intFilters.length > 0) {
          if (f.intFilters.length <= 0) {
            f = null;
          }
          f = f.intFilters.array[0];
          0++;
          // toUtf8@11
          // request_filter_numerical@42092
          request_filter_numerical(f.key.toUtf8(), f.value, f.comparison);
        }
      }
      if (f.nearFilters != null) {
        while (f.nearFilters.length > 0) {
          if (f.nearFilters.length <= 0) {
            f = null;
          }
          f = f.nearFilters.array[0];
          0++;
          // toUtf8@11
          // request_filter_near_value@42093
          request_filter_near_value(f.key.toUtf8(), f.value);
        }
      }
      if (f.distance != null) {
        // request_filter_distance@42094
        request_filter_distance(f.distance);
      }
      if (f.availableSlots != null) {
        // request_filter_slots_available@42095
        request_filter_slots_available(f.availableSlots);
      }
    }
    if (resultsCount != null) {
      // request_result_count@42096
      request_result_count(resultsCount);
    }
    // closure : <none>@42098
    // request_lobby_list@42097
  }

  dynamic function checkInvite() {
    // closure : <none>@42102
    steam.$Matchmaking.onInvited = onInvite.<none>;
    if (steam.$Matchmaking.inviteCheck) {
      return;
    }
    steam.$Matchmaking.inviteCheck = true;
    var args = args();
    if (args.length <= 0) {
    }
    if (args.array[0] == "+connect_lobby") {
      if (args.length <= 1) {
      }
      // parseString@374
      var uid = parseString(args.array[1]);
      // alloc_bytes@25
      var bytes = alloc_bytes(8);
      bytes[0] = uid;
      bytes[4] = uid >> 32;
      onInvite(new steam.Lobby@7167(bytes));
    }
  }

  dynamic function init(): Bool {
    var eid = 500;
    var fid = 300;
    // closure : <none>@42084
    if ((data: other) -> {
      if (data == null) {
        steam.$Api.customTrace("Failed to retreive data");
        return;
      }
      // getLobby@42079
      var l = getLobby(data.lobby);
      if (l == null) {
        return;
      }
      if (data.user != null) {
        // fromUID@16088
        l.onUserDataUpdated(fromUID(data.user));
      } else {
        l.onDataUpdated();
      }
    } == null) {
    } else {
      // closure : <none>@42085
    }
    // registerGlobalEvent@16167
    registerGlobalEvent(eid + 5, (data: other) -> {
      if (data == null) {
        steam.$Api.customTrace("Failed to retreive data");
        return;
      }
      // getLobby@42079
      var l = getLobby(data.lobby);
      if (l == null) {
        return;
      }
      if (data.user != null) {
        // fromUID@16088
        l.onUserDataUpdated(fromUID(data.user));
      } else {
        l.onDataUpdated();
      }
    }.<none>);
    // closure : <none>@42086
    if ((data: other) -> {
      // getLobby@42079
      var l = getLobby(data.lobby);
      if (l == null) {
        return;
      }
      if (data.flags && 1 != 0) {
        // fromUID@16088
        l.onUserJoined(fromUID(data.user));
      } else {
        // fromUID@16088
        l.onUserLeft(fromUID(data.user));
      }
    } == null) {
    } else {
      // closure : <none>@42087
    }
    // registerGlobalEvent@16167
    registerGlobalEvent(eid + 6, (data: other) -> {
      // getLobby@42079
      var l = getLobby(data.lobby);
      if (l == null) {
        return;
      }
      if (data.flags && 1 != 0) {
        // fromUID@16088
        l.onUserJoined(fromUID(data.user));
      } else {
        // fromUID@16088
        l.onUserLeft(fromUID(data.user));
      }
    }.<none>);
    // closure : <none>@42088
    if ((data: other) -> {
      // getLobby@42079
      var l = getLobby(data.lobby);
      if (l == null) {
        return;
      }
      l.onChatMessage(data.type, data.cid);
    } == null) {
    } else {
      // closure : <none>@42089
    }
    // registerGlobalEvent@16167
    registerGlobalEvent(eid + 7, (data: other) -> {
      // getLobby@42079
      var l = getLobby(data.lobby);
      if (l == null) {
        return;
      }
      l.onChatMessage(data.type, data.cid);
    }.<none>);
    // closure : <none>@42090
    if ((data: other) -> {
      // toString@19497
      // get@532
      var l = steam.$Matchmaking.lobbies.get(toString(data.lobby));
      if (l == null) {
        l = new steam.Lobby@7167(data.lobby);
      }
      // fromUID@16088
      steam.$Matchmaking.onInvited(l, fromUID(data.user));
    } == null) {
    } else {
      // closure : <none>@42085
    }
    // registerGlobalEvent@16167
    registerGlobalEvent(fid + 33, (data: other) -> {
      // toString@19497
      // get@532
      var l = steam.$Matchmaking.lobbies.get(toString(data.lobby));
      if (l == null) {
        l = new steam.Lobby@7167(data.lobby);
      }
      // fromUID@16088
      steam.$Matchmaking.onInvited(l, fromUID(data.user));
    }.<none>);
    return true;
  }

  dynamic function onInvited(by: steam.User) {
    steam.$Api.customTrace("Invitation ignored - no checkInvite registered");
  }

  dynamic function getLobby(): steam.Lobby {
    // toString@19497
    // get@532
    var l = steam.$Matchmaking.lobbies.get(toString(lid));
    if (l == null) {
      if (lid == null) {
      } else {
        // toString@19497
      }
      // __add__@21
      steam.$Api.customTrace("Lobby not found " + toString(lid));
    }
    return l;
  }

  dynamic function createLobby(maxPlayers: Int, onResult: Function): other {
    // closure : <none>@42101
    // create_lobby@42100
    return create_lobby(kind, maxPlayers, onResult.<none>);
  }
}

class steam.Matchmaking {
  static var lobbies: haxe.ds.StringMap;
  static var _init: Bool;
  static var inviteCheck: Bool;

  static function requestLobbyList(onLobbyList: Function, filters: other, resultsCount: other) {
    if (filters != null) {
      var f = filters;
      if (f.stringFilters != null) {
        while (f.stringFilters.length > 0) {
          if (f.stringFilters.length <= 0) {
            f = null;
          }
          f = f.stringFilters.array[0];
          0++;
          // toUtf8@11
          // toUtf8@11
          // request_filter_string@42091
          request_filter_string(f.key.toUtf8(), f.value.toUtf8(), f.comparison);
        }
      }
      if (f.intFilters != null) {
        while (f.intFilters.length > 0) {
          if (f.intFilters.length <= 0) {
            f = null;
          }
          f = f.intFilters.array[0];
          0++;
          // toUtf8@11
          // request_filter_numerical@42092
          request_filter_numerical(f.key.toUtf8(), f.value, f.comparison);
        }
      }
      if (f.nearFilters != null) {
        while (f.nearFilters.length > 0) {
          if (f.nearFilters.length <= 0) {
            f = null;
          }
          f = f.nearFilters.array[0];
          0++;
          // toUtf8@11
          // request_filter_near_value@42093
          request_filter_near_value(f.key.toUtf8(), f.value);
        }
      }
      if (f.distance != null) {
        // request_filter_distance@42094
        request_filter_distance(f.distance);
      }
      if (f.availableSlots != null) {
        // request_filter_slots_available@42095
        request_filter_slots_available(f.availableSlots);
      }
    }
    if (resultsCount != null) {
      // request_result_count@42096
      request_result_count(resultsCount);
    }
    // closure : <none>@42098
    // request_lobby_list@42097
  }

  static function checkInvite(onInvite: Function) {
    // closure : <none>@42102
    steam.$Matchmaking.onInvited = onInvite.<none>;
    if (steam.$Matchmaking.inviteCheck) {
      return;
    }
    steam.$Matchmaking.inviteCheck = true;
    var args = args();
    if (args.length <= 0) {
    }
    if (args.array[0] == "+connect_lobby") {
      if (args.length <= 1) {
      }
      // parseString@374
      var uid = parseString(args.array[1]);
      // alloc_bytes@25
      var bytes = alloc_bytes(8);
      bytes[0] = uid;
      bytes[4] = uid >> 32;
      onInvite(new steam.Lobby@7167(bytes));
    }
  }

  static function init(): Bool {
    var eid = 500;
    var fid = 300;
    // closure : <none>@42084
    if ((data: other) -> {
      if (data == null) {
        steam.$Api.customTrace("Failed to retreive data");
        return;
      }
      // getLobby@42079
      var l = getLobby(data.lobby);
      if (l == null) {
        return;
      }
      if (data.user != null) {
        // fromUID@16088
        l.onUserDataUpdated(fromUID(data.user));
      } else {
        l.onDataUpdated();
      }
    } == null) {
    } else {
      // closure : <none>@42085
    }
    // registerGlobalEvent@16167
    registerGlobalEvent(eid + 5, (data: other) -> {
      if (data == null) {
        steam.$Api.customTrace("Failed to retreive data");
        return;
      }
      // getLobby@42079
      var l = getLobby(data.lobby);
      if (l == null) {
        return;
      }
      if (data.user != null) {
        // fromUID@16088
        l.onUserDataUpdated(fromUID(data.user));
      } else {
        l.onDataUpdated();
      }
    }.<none>);
    // closure : <none>@42086
    if ((data: other) -> {
      // getLobby@42079
      var l = getLobby(data.lobby);
      if (l == null) {
        return;
      }
      if (data.flags && 1 != 0) {
        // fromUID@16088
        l.onUserJoined(fromUID(data.user));
      } else {
        // fromUID@16088
        l.onUserLeft(fromUID(data.user));
      }
    } == null) {
    } else {
      // closure : <none>@42087
    }
    // registerGlobalEvent@16167
    registerGlobalEvent(eid + 6, (data: other) -> {
      // getLobby@42079
      var l = getLobby(data.lobby);
      if (l == null) {
        return;
      }
      if (data.flags && 1 != 0) {
        // fromUID@16088
        l.onUserJoined(fromUID(data.user));
      } else {
        // fromUID@16088
        l.onUserLeft(fromUID(data.user));
      }
    }.<none>);
    // closure : <none>@42088
    if ((data: other) -> {
      // getLobby@42079
      var l = getLobby(data.lobby);
      if (l == null) {
        return;
      }
      l.onChatMessage(data.type, data.cid);
    } == null) {
    } else {
      // closure : <none>@42089
    }
    // registerGlobalEvent@16167
    registerGlobalEvent(eid + 7, (data: other) -> {
      // getLobby@42079
      var l = getLobby(data.lobby);
      if (l == null) {
        return;
      }
      l.onChatMessage(data.type, data.cid);
    }.<none>);
    // closure : <none>@42090
    if ((data: other) -> {
      // toString@19497
      // get@532
      var l = steam.$Matchmaking.lobbies.get(toString(data.lobby));
      if (l == null) {
        l = new steam.Lobby@7167(data.lobby);
      }
      // fromUID@16088
      steam.$Matchmaking.onInvited(l, fromUID(data.user));
    } == null) {
    } else {
      // closure : <none>@42085
    }
    // registerGlobalEvent@16167
    registerGlobalEvent(fid + 33, (data: other) -> {
      // toString@19497
      // get@532
      var l = steam.$Matchmaking.lobbies.get(toString(data.lobby));
      if (l == null) {
        l = new steam.Lobby@7167(data.lobby);
      }
      // fromUID@16088
      steam.$Matchmaking.onInvited(l, fromUID(data.user));
    }.<none>);
    return true;
  }

  static function onInvited(lobby: steam.Lobby, by: steam.User) {
    steam.$Api.customTrace("Invitation ignored - no checkInvite registered");
  }

  static function getLobby(lid: hl.Bytes): steam.Lobby {
    // toString@19497
    // get@532
    var l = steam.$Matchmaking.lobbies.get(toString(lid));
    if (l == null) {
      if (lid == null) {
      } else {
        // toString@19497
      }
      // __add__@21
      steam.$Api.customTrace("Lobby not found " + toString(lid));
    }
    return l;
  }

  static function createLobby(kind: Int, maxPlayers: Int, onResult: Function): other {
    // closure : <none>@42101
    // create_lobby@42100
    return create_lobby(kind, maxPlayers, onResult.<none>);
  }
}

static function <none>(data: other) {
  if (data == null) {
    steam.$Api.customTrace("Failed to retreive data");
    return;
  }
  // getLobby@42079
  var l = getLobby(data.lobby);
  if (l == null) {
    return;
  }
  if (data.user != null) {
    // fromUID@16088
    l.onUserDataUpdated(fromUID(data.user));
  } else {
    l.onDataUpdated();
  }
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(data: other) {
  // getLobby@42079
  var l = getLobby(data.lobby);
  if (l == null) {
    return;
  }
  if (data.flags && 1 != 0) {
    // fromUID@16088
    l.onUserJoined(fromUID(data.user));
  } else {
    // fromUID@16088
    l.onUserLeft(fromUID(data.user));
  }
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(data: other) {
  // getLobby@42079
  var l = getLobby(data.lobby);
  if (l == null) {
    return;
  }
  l.onChatMessage(data.type, data.cid);
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(data: other) {
  // toString@19497
  // get@532
  var l = steam.$Matchmaking.lobbies.get(toString(data.lobby));
  if (l == null) {
    l = new steam.Lobby@7167(data.lobby);
  }
  // fromUID@16088
  steam.$Matchmaking.onInvited(l, fromUID(data.user));
}

static function <none>(count: Function, error: Int, _: Bool) {
  if (reg2) {
    count(null);
    return;
  }
  // alloc_array@333
  // <none>@334
  while (error > 0) {
    var i = 0;
    i++;
    // push@64
  }
  count(<none>(alloc_array([missing expr], 0)));
}

static function <none>(uid: Function, error: hl.Bytes, _: Bool) {
  if (reg2) {
    uid(null);
    return;
  }
  var l = new steam.Lobby@7167(error);
  // register@37891
  l.register();
  uid(l);
}

static function <none>(lobby: Function, _: steam.Lobby, _: steam.User) {
  lobby(_);
}

