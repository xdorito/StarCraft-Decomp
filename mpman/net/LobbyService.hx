// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.net._LobbyService.$LobbyUserService extends hl.Class {

  dynamic function __constructor__(user: mpman.net.LobbyService, _: mpman.User) {
    // __constructor__@12753
    __constructor__(this, null);
    this.service = service;
    this.user = user;
  }
}

class mpman.net.$LobbyService extends hl.Class {

  dynamic function connectTo(): mpman.net.LobbyService {
    // get@532
    var lb = mpman.client.$MPLobby.LOBBIES.get(lobby);
    if (lb == null) {
      if (lobby == null) {
      }
      // __add__@21
      // thrown@23
      throw thrown("Lobby not found " + lobby)
    }
    return new mpman.net.LobbyService@7205(lb);
  }

  dynamic function __constructor__(_: mpman.client.MPLobby) {
    // alloc_array@333
    // <none>@334
    this.users = <none>(alloc_array([missing expr], 0));
    // __constructor__@12753
    __constructor__(this, null);
    this.lobby = lobby;
    this.prevEvents = lobby.events;
    if (this.prevEvents == null) {
      // thrown@23
      throw thrown("Lobby events should be set before connecting to lobby")
    }
    // closure : onUserJoined@38029
    new dynobj@10325()["onUserJoined"] = this.onUserJoined;
    // closure : onUserLeft@38030
    new dynobj@10325()["onUserLeft"] = this.onUserLeft;
    // closure : onOwnerChanged@38028
    new dynobj@10325()["onOwnerChanged"] = this.onOwnerChanged;
    new dynobj@10325()["onUserDataUpdated"] = this.prevEvents["onUserDataUpdated"];
    new dynobj@10325()["onLobbyDataUpdated"] = this.prevEvents["onLobbyDataUpdated"];
    // closure : onMessage@38031
    new dynobj@10325()["onMessage"] = this.onMessage;
    // setEvents@37863
    lobby.setEvents(new dynobj@10325());
    // closure : <none>@38049
    // delay@2867
  }
}

class mpman.net.LobbyService extends mpman.net.Service {
  var lobby: mpman.client.MPLobby;
  var prevEvents: other;
  var users: hl.types.ArrayObj;

  static function connectTo(lobby: <none>): mpman.net.LobbyService {
    // get@532
    var lb = mpman.client.$MPLobby.LOBBIES.get(lobby);
    if (lb == null) {
      if (lobby == null) {
      }
      // __add__@21
      // thrown@23
      throw thrown("Lobby not found " + lobby)
    }
    return new mpman.net.LobbyService@7205(lb);
  }

  static function __constructor__(lobby: mpman.net.LobbyService, _: mpman.client.MPLobby) {
    // alloc_array@333
    // <none>@334
    this.users = <none>(alloc_array([missing expr], 0));
    // __constructor__@12753
    __constructor__(this, null);
    this.lobby = lobby;
    this.prevEvents = lobby.events;
    if (this.prevEvents == null) {
      // thrown@23
      throw thrown("Lobby events should be set before connecting to lobby")
    }
    // closure : onUserJoined@38029
    new dynobj@10325()["onUserJoined"] = this.onUserJoined;
    // closure : onUserLeft@38030
    new dynobj@10325()["onUserLeft"] = this.onUserLeft;
    // closure : onOwnerChanged@38028
    new dynobj@10325()["onOwnerChanged"] = this.onOwnerChanged;
    new dynobj@10325()["onUserDataUpdated"] = this.prevEvents["onUserDataUpdated"];
    new dynobj@10325()["onLobbyDataUpdated"] = this.prevEvents["onLobbyDataUpdated"];
    // closure : onMessage@38031
    new dynobj@10325()["onMessage"] = this.onMessage;
    // setEvents@37863
    lobby.setEvents(new dynobj@10325());
    // closure : <none>@38049
    // delay@2867
  }

  function get_isAuth(): Bool {
    if (this.lobby.owner == getUser()) {
    }
    return false;
  }

  function onOwnerChanged() {
    // get_isAuth@38027
    if (this.get_isAuth()) {
      // getMembers@37874
      while (this.lobby.getMembers().length > 0) {
        if (this.lobby.getMembers().length <= 0) {
          var u = null;
        }
        u = this.lobby.getMembers().array[0];
        0++;
        var found = false;
        if (u == getUser()) {
          continue;
        }
        while (this.users.length > 0) {
          if (this.users.length <= 0) {
            var u2 = null;
          }
          u2 = this.users.array[0];
          0++;
          if (u2.user == u) {
            found = true;
            break;
          }
        }
        if (!found) {
          u = new mpman.net._LobbyService.LobbyUserService@32895(this, u);
          // push@64
        }
      }
    } else {
      // alloc_array@333
      // <none>@334
      this.users = <none>(alloc_array([missing expr], 0));
    }
    // get_isAuth@38027
    // alloc_array@333
    // <none>@334
    while (this.users.length > 0) {
      if (this.users.length <= 0) {
        u = null;
      }
      u = this.users.array[0];
      0++;
      // push@64
    }
    this.onAuthChange(this.get_isAuth(), <none>(alloc_array([missing expr], 0)));
  }

  function onUserJoined(_: mpman.User) {
    // get_isAuth@38027
    if (this.get_isAuth()) {
      var u = new mpman.net._LobbyService.LobbyUserService@32895(this, user);
      // push@64
      this.onConnect(u);
    }
  }

  function onUserLeft(_: mpman.User) {
    while (this.users.length > 0) {
      if (this.users.length <= 0) {
        var u = null;
      }
      u = this.users.array[0];
      0++;
      if (u.user == user) {
        u.onStop();
        // remove@74
        break;
      }
    }
  }

  function onMessage(data: mpman.User, _: Dynamic) {
    // isOfType@387
    if (!isOfType(data, mpman.net.$LobbyMessageData)) {
      return;
    }
    data = data.0;
    var uid = data.1;
    if (uid == getUser().id) {
      // get_isAuth@38027
      if (this.get_isAuth()) {
        while (this.users.length > 0) {
          if (this.users.length <= 0) {
            var u = null;
          }
          u = this.users.array[0];
          0++;
          if (u.user == user) {
            u.onData(data, 0, data.length);
            return;
          }
        }
        return;
      }
      this.onData(data, 0, data.length);
    }
  }

  function send(_: haxe.io.Bytes) {
    // get_isAuth@38027
    if (this.get_isAuth()) {
      return;
    }
    // broadcastMessage@37872
    this.lobby.broadcastMessage(Packet(data, this.lobby.owner.id));
  }

  function stop() {
    if (this.lobby != null) {
      // setEvents@37863
      this.lobby.setEvents(this.prevEvents);
      this.lobby = null;
    }
  }
}

class mpman.net.$LobbyMessageData extends hl.Enum {

  dynamic function Packet(_: <none>): other {
    return Packet(reg0, reg1);
  }
}

class mpman.net._LobbyService.LobbyUserService extends mpman.net.Service {
  var service: mpman.net.LobbyService;

  static function __constructor__(service: mpman.net._LobbyService.LobbyUserService, user: mpman.net.LobbyService, _: mpman.User) {
    // __constructor__@12753
    __constructor__(this, null);
    this.service = service;
    this.user = user;
  }

  function send(_: haxe.io.Bytes) {
    // broadcastMessage@37872
    this.service.lobby.broadcastMessage(Packet(data, this.user.id));
  }
}

static function <none>(_: mpman.net.LobbyService) {
  // get_isAuth@38027
  // alloc_array@333
  // <none>@334
  reg0.onAuthChange(reg0.get_isAuth(), <none>(alloc_array([missing expr], 0)));
  reg0.onConnect(reg0);
}

