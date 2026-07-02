// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.client.$MPLobby extends hl.Class {
  var LOBBIES: haxe.ds.StringMap;

  dynamic function make(id: <none>): mpman.client.MPLobby {
    return new mpman.client.MPLobby@7163(api, id);
  }

  dynamic function createLobby(callb: Function) {
    var api = get();
    // run@15990
    var udata = run(params.myData);
    // encodeData@37855
    var props = {data: encodeData(params.data), isPrivate: params.isPrivate, maxPlayers: params.maxPlayers, myData: udata};
    // closure capture
    <construct0>().0 = callb;
    // closure capture
    <construct0>().1 = api;
    // closure capture
    <construct0>().2 = udata;
    // closure capture
    <construct0>().3 = props;
    // closure : <none>@37920
    api._cnx((b: other, _: Bool) -> {
      if (!reg1) {
        b.0(null);
        return;
      }
      // closure : <none>@37921
      // send@16113
      // closure : <none>@37922
      if ((id: other, _: <none>) -> {
        if (reg1 == null) {
          id.0(null);
          return;
        }
        var me = getUser();
        if (reg1 != null) {
          // charAt@2
          // indexOf@5
          if (0 > mpman._UserID.$UserID_Impl_.PF_CHARS.indexOf(reg1.charAt(0), null)) {
            // __add__@21
            // __add__@21
            // __add__@21
            // __add__@21
            // thrown@23
            throw thrown("Invalid identifier " + reg1 + " (not in " + mpman._UserID.$UserID_Impl_.PF_CHARS + ")")
          }
        }
        // make@37908
        var lobby = make(id.1, reg1);
        new dynobj@10325()["id"] = lobby.id;
        new dynobj@10325()["props"] = id.3;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = {data: id.2, id: me.id, name: me.name};
        // <none>@334
        new dynobj@10325()["users"] = <none>(alloc_array([missing expr], 1));
        // init@37862
        lobby.init(new dynobj@10325());
        // watch@37869
        lobby.watch();
        // create@37861
        lobby.create(id.0);
      } == null) {
      } else {
        // closure : <none>@21642
      }
      // handle@16124
    }, null);
  }

  dynamic function __constructor__(id: mpman.client.MPApi, _: <none>) {
    this.oldUsers = new haxe.ds.StringMap@137();
    // __constructor__@22031
    __constructor__(this);
    this.api = api;
    this.id = id;
    if (api != null) {
      // closure : onCommand@37907
      // addService@16097
      api.addService("lobby", (cmd: <none>, args: Dynamic) -> {
        // get@532
        var l = mpman.client.$MPLobby.LOBBIES.get(args["id"]);
        if (l == null) {
          // value@16134
          return value(false);
        }
        if (cmd != null) {
          if (cmd.length == 10) {
            // string_compare@2484
          }
        }
        if (string_compare(cmd.bytes, "lobby/chat", cmd.length) != 0) {
          if (cmd != null) {
            if (cmd.length == 10) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(cmd.bytes, "lobby/join", cmd.length) != 0) {
          if (cmd != null) {
            if (cmd.length == 11) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(cmd.bytes, "lobby/leave", cmd.length) != 0) {
          if (cmd != null) {
            if (cmd.length == 13) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(cmd.bytes, "lobby/setData", cmd.length) != 0) {
          if (cmd != null) {
            if (cmd.length == 17) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(cmd.bytes, "lobby/setUserData", cmd.length) != 0) {
          if (cmd != null) {
            if (cmd.length == 14) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(cmd.bytes, "lobby/transfer", cmd.length) != 0) {
        } else {
          try {
            // run@15982
            var d = run(args["msg"]);
          }
          if (true) {
            d = null;
          } else {
            throw d
          }
          if (d == null) {
            // value@16134
            return value(false);
          }
          if (l.events != null) {
            // get@532
          }
          // value@16134
          return value(true);
          // make@12750
          var u = make(args["uid"], args["name"]);
          try {
            // run@15982
            var v = run(args["data"]);
          }
          if (true) {
            v = null;
          } else {
            throw v
          }
          if (v == null) {
            // value@16134
            return value(false);
          }
          // push@64
          if (l.events != null) {
          }
          // value@16134
          return value(true);
          // get@532
          u = mpman.$User.userMap.get(args["uid"]);
          while (l.users.length > 0) {
            if (l.users.length <= 0) {
              var m = null;
            }
            m = l.users.array[0];
            0++;
            if (m.user == u) {
              // remove@74
              // set@533
              l.oldUsers.set(args["uid"], m);
              if (l.owner == m.user) {
                if (l.users.length > 0) {
                  if (l.users.length <= 0) {
                  }
                }
                l.owner = getNull();
                if (l.events != null) {
                }
              }
              if (l.events != null) {
              }
              break;
            }
          }
          // value@16134
          return value(true);
          if (l.owner != getUser()) {
            // decodeData@37854
            l.data = decodeData(args["data"]);
            // run@15990
            l.currentData = run(l.data);
          }
          if (l.events != null) {
          }
          // value@16134
          return value(true);
          while (l.users.length > 0) {
            if (l.users.length <= 0) {
              u = null;
            }
            u = l.users.array[0];
            0++;
            if (u.user.id == args["uid"]) {
              try {
                // run@15982
                v = run(args["data"]);
              }
              if (true) {
                v = null;
              }
              throw v
              if (v != null) {
                u.data = v;
                if (l.events != null) {
                }
              }
              break;
            }
          }
          // value@16134
          return value(true);
          // get@532
          l.owner = mpman.$User.userMap.get(args["uid"]);
          if (l.events != null) {
          }
          // value@16134
          return value(true);
        }
        return null;
      });
    }
  }

  dynamic function requestList(filters: Dynamic, distance: other) {
    var api = get();
    // closure capture
    <construct0>().0 = onDone;
    // closure capture
    <construct0>().1 = filters;
    // closure capture
    <construct0>().2 = distance;
    // closure capture
    <construct0>().3 = api;
    // closure : <none>@37911
    api._cnx((b: other, _: Bool) -> {
      if (!reg1) {
        // alloc_array@333
        // <none>@334
        b.0(<none>(alloc_array([missing expr], 0)));
        return;
      }
      // encodeData@37855
      // closure : <none>@37912
      // send@16113
      // closure : <none>@37913
      if ((arr: other, _: hl.types.ArrayObj) -> {
        // alloc_array@333
        // <none>@334
        while (reg1.length > 0) {
          if (reg1.length <= 0) {
            var a = null;
          }
          a = reg1.array[0];
          0++;
          // make@37908
          var l = make(arr.3, a.id);
          // init@37862
          l.init(a);
          // push@64
        }
        arr.0(<none>(alloc_array([missing expr], 0)));
      } == null) {
      } else {
        // closure : <none>@37738
      }
      // handle@16124
    }, null);
  }

  dynamic function requestLobby(onDone: Function) {
    var api = get();
    // closure capture
    <construct0>().0 = lobbyId;
    // closure capture
    <construct0>().1 = onDone;
    // closure capture
    <construct0>().2 = api;
    // closure : <none>@37914
    api._cnx((b: other, _: Bool) -> {
      if (!reg1) {
        b.1(false, null);
        return;
      }
      // closure : <none>@37915
      // send@16113
      // closure : <none>@37916
      if ((lobby: other, _: other) -> {
        // make@37908
        var l = make(lobby.2, reg1.id);
        // init@37862
        l.init(reg1);
        lobby.1(true, l);
      } == null) {
      } else {
        // closure : <none>@37910
      }
      // handle@16124
    }, null);
  }

  dynamic function requestByShortCode(filters: Dynamic, cb: Function) {
    var api = get();
    // closure capture
    <construct0>().0 = shortCode;
    // closure capture
    <construct0>().1 = filters;
    // closure capture
    <construct0>().2 = cb;
    // closure capture
    <construct0>().3 = api;
    // closure : <none>@37917
    api._cnx((b: other, _: Bool) -> {
      // encodeData@37855
      // closure : <none>@37918
      // send@16113
      // closure : <none>@37919
      if ((li: other, _: other) -> {
        // make@37908
        var l = make(li.3, reg1.id);
        // init@37862
        l.init(reg1);
        li.2(l);
      } == null) {
      } else {
        // closure : <none>@37910
      }
      // handle@16124
    }, null);
  }

  dynamic function decodeData(): Dynamic {
    var o = new dynobj@10325();
    // fields@15986
    while (fields(dat).length > 0) {
      if (fields(dat).length <= 0) {
        var f = null;
      }
      f = fields(dat).array[0];
      0++;
      try {
        // field@15987
        // run@15982
        var v = run(field(dat, f));
      }
      if (true) {
        v = null;
      }
      throw v
      if (v != null) {
        // setField@15989
        setField(o, f, v);
      }
    }
    return o;
  }

  dynamic function onCommand(args: Dynamic): mpman.Promise {
    // get@532
    var l = mpman.client.$MPLobby.LOBBIES.get(args["id"]);
    if (l == null) {
      // value@16134
      return value(false);
    }
    if (cmd != null) {
      if (cmd.length == 10) {
        // string_compare@2484
      }
    }
    if (string_compare(cmd.bytes, "lobby/chat", cmd.length) != 0) {
      if (cmd != null) {
        if (cmd.length == 10) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cmd.bytes, "lobby/join", cmd.length) != 0) {
      if (cmd != null) {
        if (cmd.length == 11) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cmd.bytes, "lobby/leave", cmd.length) != 0) {
      if (cmd != null) {
        if (cmd.length == 13) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cmd.bytes, "lobby/setData", cmd.length) != 0) {
      if (cmd != null) {
        if (cmd.length == 17) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cmd.bytes, "lobby/setUserData", cmd.length) != 0) {
      if (cmd != null) {
        if (cmd.length == 14) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cmd.bytes, "lobby/transfer", cmd.length) != 0) {
    } else {
      try {
        // run@15982
        var d = run(args["msg"]);
      }
      if (true) {
        d = null;
      } else {
        throw d
      }
      if (d == null) {
        // value@16134
        return value(false);
      }
      if (l.events != null) {
        // get@532
      }
      // value@16134
      return value(true);
      // make@12750
      var u = make(args["uid"], args["name"]);
      try {
        // run@15982
        var v = run(args["data"]);
      }
      if (true) {
        v = null;
      } else {
        throw v
      }
      if (v == null) {
        // value@16134
        return value(false);
      }
      // push@64
      if (l.events != null) {
      }
      // value@16134
      return value(true);
      // get@532
      u = mpman.$User.userMap.get(args["uid"]);
      while (l.users.length > 0) {
        if (l.users.length <= 0) {
          var m = null;
        }
        m = l.users.array[0];
        0++;
        if (m.user == u) {
          // remove@74
          // set@533
          l.oldUsers.set(args["uid"], m);
          if (l.owner == m.user) {
            if (l.users.length > 0) {
              if (l.users.length <= 0) {
              }
            }
            l.owner = getNull();
            if (l.events != null) {
            }
          }
          if (l.events != null) {
          }
          break;
        }
      }
      // value@16134
      return value(true);
      if (l.owner != getUser()) {
        // decodeData@37854
        l.data = decodeData(args["data"]);
        // run@15990
        l.currentData = run(l.data);
      }
      if (l.events != null) {
      }
      // value@16134
      return value(true);
      while (l.users.length > 0) {
        if (l.users.length <= 0) {
          u = null;
        }
        u = l.users.array[0];
        0++;
        if (u.user.id == args["uid"]) {
          try {
            // run@15982
            v = run(args["data"]);
          }
          if (true) {
            v = null;
          }
          throw v
          if (v != null) {
            u.data = v;
            if (l.events != null) {
            }
          }
          break;
        }
      }
      // value@16134
      return value(true);
      // get@532
      l.owner = mpman.$User.userMap.get(args["uid"]);
      if (l.events != null) {
      }
      // value@16134
      return value(true);
    }
    return null;
  }

  dynamic function onExternalInvite(onInvite: Function) {
    if (inviteCode == null) {
      return;
    }
    var api = get();
    // closure capture
    <construct0>().0 = inviteCode;
    // closure capture
    <construct0>().1 = onInvite;
    // closure capture
    <construct0>().2 = api;
    // closure : <none>@37856
    api._cnx((b: other, _: Bool) -> {
      if (!reg1) {
        b.1(null);
        return;
      }
      // closure : <none>@37857
      // send@16113
      // closure : <none>@37858
      if ((a: other, _: other) -> {
        if (reg1 == null) {
          a.1(null);
          return;
        }
        // make@37908
        var l = make(a.2, reg1.id);
        // init@37862
        l.init(reg1);
        a.1(l);
      } == null) {
      } else {
        // closure : <none>@37910
      }
      // handle@16124
    }, null);
  }

  dynamic function encodeData(): Dynamic {
    var o = new dynobj@10325();
    // fields@15986
    while (fields(data).length > 0) {
      if (fields(data).length <= 0) {
        var f = null;
      }
      f = fields(data).array[0];
      0++;
      // field@15987
      // run@15990
      // setField@15989
      setField(o, f, run(field(data, f)));
    }
    return o;
  }
}

class mpman.client.MPLobby extends mpman.Lobby {
  var api: mpman.client.MPApi;
  var currentData: <none>;
  var currentUserData: <none>;
  var events: other;
  var users: hl.types.ArrayObj;
  var oldUsers: haxe.ds.StringMap;
  var inviteLobby: steam.Lobby;
  static var LOBBIES: haxe.ds.StringMap;

  static function make(api: mpman.client.MPApi, id: <none>): mpman.client.MPLobby {
    return new mpman.client.MPLobby@7163(api, id);
  }

  static function createLobby(params: other, callb: Function) {
    var api = get();
    // run@15990
    var udata = run(params.myData);
    // encodeData@37855
    var props = {data: encodeData(params.data), isPrivate: params.isPrivate, maxPlayers: params.maxPlayers, myData: udata};
    // closure capture
    <construct0>().0 = callb;
    // closure capture
    <construct0>().1 = api;
    // closure capture
    <construct0>().2 = udata;
    // closure capture
    <construct0>().3 = props;
    // closure : <none>@37920
    api._cnx((b: other, _: Bool) -> {
      if (!reg1) {
        b.0(null);
        return;
      }
      // closure : <none>@37921
      // send@16113
      // closure : <none>@37922
      if ((id: other, _: <none>) -> {
        if (reg1 == null) {
          id.0(null);
          return;
        }
        var me = getUser();
        if (reg1 != null) {
          // charAt@2
          // indexOf@5
          if (0 > mpman._UserID.$UserID_Impl_.PF_CHARS.indexOf(reg1.charAt(0), null)) {
            // __add__@21
            // __add__@21
            // __add__@21
            // __add__@21
            // thrown@23
            throw thrown("Invalid identifier " + reg1 + " (not in " + mpman._UserID.$UserID_Impl_.PF_CHARS + ")")
          }
        }
        // make@37908
        var lobby = make(id.1, reg1);
        new dynobj@10325()["id"] = lobby.id;
        new dynobj@10325()["props"] = id.3;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = {data: id.2, id: me.id, name: me.name};
        // <none>@334
        new dynobj@10325()["users"] = <none>(alloc_array([missing expr], 1));
        // init@37862
        lobby.init(new dynobj@10325());
        // watch@37869
        lobby.watch();
        // create@37861
        lobby.create(id.0);
      } == null) {
      } else {
        // closure : <none>@21642
      }
      // handle@16124
    }, null);
  }

  static function __constructor__(api: mpman.client.MPLobby, id: mpman.client.MPApi, _: <none>) {
    this.oldUsers = new haxe.ds.StringMap@137();
    // __constructor__@22031
    __constructor__(this);
    this.api = api;
    this.id = id;
    if (api != null) {
      // closure : onCommand@37907
      // addService@16097
      api.addService("lobby", (cmd: <none>, args: Dynamic) -> {
        // get@532
        var l = mpman.client.$MPLobby.LOBBIES.get(args["id"]);
        if (l == null) {
          // value@16134
          return value(false);
        }
        if (cmd != null) {
          if (cmd.length == 10) {
            // string_compare@2484
          }
        }
        if (string_compare(cmd.bytes, "lobby/chat", cmd.length) != 0) {
          if (cmd != null) {
            if (cmd.length == 10) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(cmd.bytes, "lobby/join", cmd.length) != 0) {
          if (cmd != null) {
            if (cmd.length == 11) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(cmd.bytes, "lobby/leave", cmd.length) != 0) {
          if (cmd != null) {
            if (cmd.length == 13) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(cmd.bytes, "lobby/setData", cmd.length) != 0) {
          if (cmd != null) {
            if (cmd.length == 17) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(cmd.bytes, "lobby/setUserData", cmd.length) != 0) {
          if (cmd != null) {
            if (cmd.length == 14) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(cmd.bytes, "lobby/transfer", cmd.length) != 0) {
        } else {
          try {
            // run@15982
            var d = run(args["msg"]);
          }
          if (true) {
            d = null;
          } else {
            throw d
          }
          if (d == null) {
            // value@16134
            return value(false);
          }
          if (l.events != null) {
            // get@532
          }
          // value@16134
          return value(true);
          // make@12750
          var u = make(args["uid"], args["name"]);
          try {
            // run@15982
            var v = run(args["data"]);
          }
          if (true) {
            v = null;
          } else {
            throw v
          }
          if (v == null) {
            // value@16134
            return value(false);
          }
          // push@64
          if (l.events != null) {
          }
          // value@16134
          return value(true);
          // get@532
          u = mpman.$User.userMap.get(args["uid"]);
          while (l.users.length > 0) {
            if (l.users.length <= 0) {
              var m = null;
            }
            m = l.users.array[0];
            0++;
            if (m.user == u) {
              // remove@74
              // set@533
              l.oldUsers.set(args["uid"], m);
              if (l.owner == m.user) {
                if (l.users.length > 0) {
                  if (l.users.length <= 0) {
                  }
                }
                l.owner = getNull();
                if (l.events != null) {
                }
              }
              if (l.events != null) {
              }
              break;
            }
          }
          // value@16134
          return value(true);
          if (l.owner != getUser()) {
            // decodeData@37854
            l.data = decodeData(args["data"]);
            // run@15990
            l.currentData = run(l.data);
          }
          if (l.events != null) {
          }
          // value@16134
          return value(true);
          while (l.users.length > 0) {
            if (l.users.length <= 0) {
              u = null;
            }
            u = l.users.array[0];
            0++;
            if (u.user.id == args["uid"]) {
              try {
                // run@15982
                v = run(args["data"]);
              }
              if (true) {
                v = null;
              }
              throw v
              if (v != null) {
                u.data = v;
                if (l.events != null) {
                }
              }
              break;
            }
          }
          // value@16134
          return value(true);
          // get@532
          l.owner = mpman.$User.userMap.get(args["uid"]);
          if (l.events != null) {
          }
          // value@16134
          return value(true);
        }
        return null;
      });
    }
  }

  static function requestList(onDone: Function, filters: Dynamic, distance: other) {
    var api = get();
    // closure capture
    <construct0>().0 = onDone;
    // closure capture
    <construct0>().1 = filters;
    // closure capture
    <construct0>().2 = distance;
    // closure capture
    <construct0>().3 = api;
    // closure : <none>@37911
    api._cnx((b: other, _: Bool) -> {
      if (!reg1) {
        // alloc_array@333
        // <none>@334
        b.0(<none>(alloc_array([missing expr], 0)));
        return;
      }
      // encodeData@37855
      // closure : <none>@37912
      // send@16113
      // closure : <none>@37913
      if ((arr: other, _: hl.types.ArrayObj) -> {
        // alloc_array@333
        // <none>@334
        while (reg1.length > 0) {
          if (reg1.length <= 0) {
            var a = null;
          }
          a = reg1.array[0];
          0++;
          // make@37908
          var l = make(arr.3, a.id);
          // init@37862
          l.init(a);
          // push@64
        }
        arr.0(<none>(alloc_array([missing expr], 0)));
      } == null) {
      } else {
        // closure : <none>@37738
      }
      // handle@16124
    }, null);
  }

  static function requestLobby(lobbyId: <none>, onDone: Function) {
    var api = get();
    // closure capture
    <construct0>().0 = lobbyId;
    // closure capture
    <construct0>().1 = onDone;
    // closure capture
    <construct0>().2 = api;
    // closure : <none>@37914
    api._cnx((b: other, _: Bool) -> {
      if (!reg1) {
        b.1(false, null);
        return;
      }
      // closure : <none>@37915
      // send@16113
      // closure : <none>@37916
      if ((lobby: other, _: other) -> {
        // make@37908
        var l = make(lobby.2, reg1.id);
        // init@37862
        l.init(reg1);
        lobby.1(true, l);
      } == null) {
      } else {
        // closure : <none>@37910
      }
      // handle@16124
    }, null);
  }

  static function requestByShortCode(shortCode: <none>, filters: Dynamic, cb: Function) {
    var api = get();
    // closure capture
    <construct0>().0 = shortCode;
    // closure capture
    <construct0>().1 = filters;
    // closure capture
    <construct0>().2 = cb;
    // closure capture
    <construct0>().3 = api;
    // closure : <none>@37917
    api._cnx((b: other, _: Bool) -> {
      // encodeData@37855
      // closure : <none>@37918
      // send@16113
      // closure : <none>@37919
      if ((li: other, _: other) -> {
        // make@37908
        var l = make(li.3, reg1.id);
        // init@37862
        l.init(reg1);
        li.2(l);
      } == null) {
      } else {
        // closure : <none>@37910
      }
      // handle@16124
    }, null);
  }

  static function decodeData(dat: Dynamic): Dynamic {
    var o = new dynobj@10325();
    // fields@15986
    while (fields(dat).length > 0) {
      if (fields(dat).length <= 0) {
        var f = null;
      }
      f = fields(dat).array[0];
      0++;
      try {
        // field@15987
        // run@15982
        var v = run(field(dat, f));
      }
      if (true) {
        v = null;
      }
      throw v
      if (v != null) {
        // setField@15989
        setField(o, f, v);
      }
    }
    return o;
  }

  static function onCommand(cmd: <none>, args: Dynamic): mpman.Promise {
    // get@532
    var l = mpman.client.$MPLobby.LOBBIES.get(args["id"]);
    if (l == null) {
      // value@16134
      return value(false);
    }
    if (cmd != null) {
      if (cmd.length == 10) {
        // string_compare@2484
      }
    }
    if (string_compare(cmd.bytes, "lobby/chat", cmd.length) != 0) {
      if (cmd != null) {
        if (cmd.length == 10) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cmd.bytes, "lobby/join", cmd.length) != 0) {
      if (cmd != null) {
        if (cmd.length == 11) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cmd.bytes, "lobby/leave", cmd.length) != 0) {
      if (cmd != null) {
        if (cmd.length == 13) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cmd.bytes, "lobby/setData", cmd.length) != 0) {
      if (cmd != null) {
        if (cmd.length == 17) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cmd.bytes, "lobby/setUserData", cmd.length) != 0) {
      if (cmd != null) {
        if (cmd.length == 14) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cmd.bytes, "lobby/transfer", cmd.length) != 0) {
    } else {
      try {
        // run@15982
        var d = run(args["msg"]);
      }
      if (true) {
        d = null;
      } else {
        throw d
      }
      if (d == null) {
        // value@16134
        return value(false);
      }
      if (l.events != null) {
        // get@532
      }
      // value@16134
      return value(true);
      // make@12750
      var u = make(args["uid"], args["name"]);
      try {
        // run@15982
        var v = run(args["data"]);
      }
      if (true) {
        v = null;
      } else {
        throw v
      }
      if (v == null) {
        // value@16134
        return value(false);
      }
      // push@64
      if (l.events != null) {
      }
      // value@16134
      return value(true);
      // get@532
      u = mpman.$User.userMap.get(args["uid"]);
      while (l.users.length > 0) {
        if (l.users.length <= 0) {
          var m = null;
        }
        m = l.users.array[0];
        0++;
        if (m.user == u) {
          // remove@74
          // set@533
          l.oldUsers.set(args["uid"], m);
          if (l.owner == m.user) {
            if (l.users.length > 0) {
              if (l.users.length <= 0) {
              }
            }
            l.owner = getNull();
            if (l.events != null) {
            }
          }
          if (l.events != null) {
          }
          break;
        }
      }
      // value@16134
      return value(true);
      if (l.owner != getUser()) {
        // decodeData@37854
        l.data = decodeData(args["data"]);
        // run@15990
        l.currentData = run(l.data);
      }
      if (l.events != null) {
      }
      // value@16134
      return value(true);
      while (l.users.length > 0) {
        if (l.users.length <= 0) {
          u = null;
        }
        u = l.users.array[0];
        0++;
        if (u.user.id == args["uid"]) {
          try {
            // run@15982
            v = run(args["data"]);
          }
          if (true) {
            v = null;
          }
          throw v
          if (v != null) {
            u.data = v;
            if (l.events != null) {
            }
          }
          break;
        }
      }
      // value@16134
      return value(true);
      // get@532
      l.owner = mpman.$User.userMap.get(args["uid"]);
      if (l.events != null) {
      }
      // value@16134
      return value(true);
    }
    return null;
  }

  static function onExternalInvite(inviteCode: <none>, onInvite: Function) {
    if (inviteCode == null) {
      return;
    }
    var api = get();
    // closure capture
    <construct0>().0 = inviteCode;
    // closure capture
    <construct0>().1 = onInvite;
    // closure capture
    <construct0>().2 = api;
    // closure : <none>@37856
    api._cnx((b: other, _: Bool) -> {
      if (!reg1) {
        b.1(null);
        return;
      }
      // closure : <none>@37857
      // send@16113
      // closure : <none>@37858
      if ((a: other, _: other) -> {
        if (reg1 == null) {
          a.1(null);
          return;
        }
        // make@37908
        var l = make(a.2, reg1.id);
        // init@37862
        l.init(reg1);
        a.1(l);
      } == null) {
      } else {
        // closure : <none>@37910
      }
      // handle@16124
    }, null);
  }

  static function encodeData(data: Dynamic): Dynamic {
    var o = new dynobj@10325();
    // fields@15986
    while (fields(data).length > 0) {
      if (fields(data).length <= 0) {
        var f = null;
      }
      f = fields(data).array[0];
      0++;
      // field@15987
      // run@15990
      // setField@15989
      setField(o, f, run(field(data, f)));
    }
    return o;
  }

  function inviteUser(_: <none>) {
    if (!mpman.$Api.platformReady) {
      return;
    }
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    if (MPMan(null).constructorIndex == 1) {
      // getPlatform@14801
      if (getPlatform(uid).constructorIndex == 1) {
        if (this.inviteLobby != null) {
          // toSteamUser@16050
          // inviteUser@37900
          return;
        }
        // closure : <none>@37923
        // sendCommand@37865
        // closure capture
        <construct0>().0 = uid;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@37924
        if ((code: other, _: <none>) -> {
          if (reg1 == null) {
            return;
          }
          // closure capture
          <construct0>().0 = code.0;
          // closure capture
          <construct0>().1 = code.1;
          // closure capture
          <construct0>().2 = reg1;
          // closure : <none>@37926
          // createLobby@37925
        } == null) {
        } else {
          // closure : <none>@21642
        }
        // handle@16124
      } else {
        mpman.$Api.logError("can't invite a non steam user to a steam lobby");
      }
    } else {
      mpman.$Api.logError("inviteUser not implemented for this platform");
    }
  }

  function popupInviteFriends() {
    if (!mpman.$Api.platformReady) {
      return;
    }
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      default:
        mpman.$Api.logError("popupInviteFriends not implemented for this platform");
      case 1:
        if (this.inviteLobby != null) {
          // inviteFriends@37899
          this.inviteLobby.inviteFriends();
          return;
        }
        // closure : <none>@37927
        // sendCommand@37865
        // closure : <none>@37928
        if (this.<none> == null) {
        } else {
          // closure : <none>@21642
        }
        // handle@16124
      case 2:
      case 3:
      case 5:
      case 10:
    }
  }

  function create(_: Function) {
    callb(this);
  }

  function init(_: other) {
    // decodeData@37854
    this.data = decodeData(inf.props.data);
    // run@15990
    this.currentData = run(this.data);
    this.isPrivate = inf.props.isPrivate;
    this.maxMembers = inf.props.maxPlayers;
    var me = getUser();
    // alloc_array@333
    // <none>@334
    while (inf.users.length > 0) {
      if (inf.users.length <= 0) {
        var ui = null;
      }
      ui = inf.users.array[0];
      0++;
      // make@12750
      var u = make(ui.id, ui.name);
      if (ui.data == null) {
        var data = null;
      }
      try {
        // run@15982
        data = run(ui.data);
      }
      if (true) {
        data = null;
      }
      throw data
      if (u == me) {
        this.myData = data;
        this.currentUserData = ui.data;
      }
      // push@64
    }
    this.users = <none>(alloc_array([missing expr], 0));
    if (inf.owner == null) {
      if (this.users.length == 0) {
      } else {
        if (this.users.length <= 0) {
        }
      }
    } else {
      // get@532
    }
    this.owner = mpman.$User.userMap.get(inf.owner);
  }

  function setEvents(_: other) {
    this.events = e;
  }

  function setData(_: Dynamic) {
    if (this.owner != getUser()) {
      // thrown@23
      throw thrown("Cannot set data if not owner")
    }
    if (data != null) {
      this.data = data;
    }
    // run@15990
    var str = run(this.data);
    if (str != this.currentData) {
      this.currentData = str;
      // encodeData@37855
      // sendCommand@37865
    }
  }

  function sendCommand(params: <none>, error: Dynamic, _: Function): mpman.Promise {
    // send@16113
    return this.api.send(msg, params, error);
  }

  function createShortCode(_: Function) {
    // closure : <none>@37930
    // sendCommand@37865
    // closure : <none>@37931
    if (cb.<none> == null) {
    } else {
      // closure : <none>@37932
    }
    // handle@16124
  }

  function reportUser(data: <none>, _: Dynamic) {
    if (data != null) {
    }
    // sendCommand@37865
  }

  function setUserData(_: Dynamic) {
    if (userData != null) {
      this.myData = userData;
    }
    // run@15990
    var str = run(this.myData);
    if (str != this.currentUserData) {
      this.currentUserData = str;
      // sendCommand@37865
    }
  }

  function watch() {
    // waitFor@16098
    this.api.waitFor(this);
    // set@533
    mpman.client.$MPLobby.LOBBIES.set(this.id, this);
  }

  function join(onJoin: Dynamic, _: Function) {
    // run@15990
    this.currentUserData = run(userData);
    var me = getUser();
    // closure capture
    <construct0>().0 = onJoin;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@37933
    this.api._cnx((b: other, _: Bool) -> {
      if (!reg1) {
        b.0(false);
        return;
      }
      // closure : <none>@37934
      // sendCommand@37865
      // closure : <none>@37935
      if ((r: other, _: other) -> {
        if (reg1 == null) {
          r.0(false);
          return;
        }
        // watch@37869
        r.1.watch();
        // init@37862
        r.1.init(reg1);
        r.0(true);
      } == null) {
      } else {
        // closure : <none>@37910
      }
      // handle@16124
    }, null);
  }

  function leave() {
    var me = getUser();
    while (this.users.length > 0) {
      if (this.users.length <= 0) {
        var u = null;
      }
      u = this.users.array[0];
      0++;
      if (u.user == me) {
        me = null;
        break;
      }
    }
    if (me != null) {
      return;
    }
    // sendCommand@37865
    this.currentUserData = null;
    // alloc_array@333
    // <none>@334
    this.users = <none>(alloc_array([missing expr], 0));
    this.events = null;
    // unwait@16099
    this.api.unwait(this);
    // remove@535
    if (this.inviteLobby != null) {
      // leave@37884
      this.inviteLobby.leave();
      this.inviteLobby = null;
    }
  }

  function broadcastMessage(_: Dynamic) {
    // run@15990
    // sendCommand@37865
  }

  function getMemberData(_: mpman.User): Dynamic {
    while (this.users.length > 0) {
      if (this.users.length <= 0) {
        var m = null;
      }
      m = this.users.array[0];
      0++;
      if (m.user == u) {
        return m.data;
      }
    }
    return null;
  }

  function getMembers(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while (this.users.length > 0) {
      if (this.users.length <= 0) {
        var u = null;
      }
      u = this.users.array[0];
      0++;
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function transferOwnership(_: mpman.User) {
    if (this.owner != getUser()) {
      // thrown@23
      throw thrown("Cannot set data if not owner")
    }
    // sendCommand@37865
  }

  function getOldUser(_: <none>): other {
    // get@532
    return this.oldUsers.get(userId);
  }
}

static function <none>() {}

static function <none>(a: other, _: other) {
  if (reg1 == null) {
    a.1(null);
    return;
  }
  // make@37908
  var l = make(a.2, reg1.id);
  // init@37862
  l.init(reg1);
  a.1(l);
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(b: other, _: Bool) {
  if (!reg1) {
    b.1(null);
    return;
  }
  // closure : <none>@37857
  // send@16113
  // closure : <none>@37858
  if ((a: other, _: other) -> {
    if (reg1 == null) {
      a.1(null);
      return;
    }
    // make@37908
    var l = make(a.2, reg1.id);
    // init@37862
    l.init(reg1);
    a.1(l);
  } == null) {
  } else {
    // closure : <none>@37910
  }
  // handle@16124
}

static function <none>(_: other) {
  // alloc_array@333
  // <none>@334
  reg0.0(<none>(alloc_array([missing expr], 0)));
}

static function <none>(arr: other, _: hl.types.ArrayObj) {
  // alloc_array@333
  // <none>@334
  while (reg1.length > 0) {
    if (reg1.length <= 0) {
      var a = null;
    }
    a = reg1.array[0];
    0++;
    // make@37908
    var l = make(arr.3, a.id);
    // init@37862
    l.init(a);
    // push@64
  }
  arr.0(<none>(alloc_array([missing expr], 0)));
}

static function <none>(b: other, _: Bool) {
  if (!reg1) {
    // alloc_array@333
    // <none>@334
    b.0(<none>(alloc_array([missing expr], 0)));
    return;
  }
  // encodeData@37855
  // closure : <none>@37912
  // send@16113
  // closure : <none>@37913
  if ((arr: other, _: hl.types.ArrayObj) -> {
    // alloc_array@333
    // <none>@334
    while (reg1.length > 0) {
      if (reg1.length <= 0) {
        var a = null;
      }
      a = reg1.array[0];
      0++;
      // make@37908
      var l = make(arr.3, a.id);
      // init@37862
      l.init(a);
      // push@64
    }
    arr.0(<none>(alloc_array([missing expr], 0)));
  } == null) {
  } else {
    // closure : <none>@37738
  }
  // handle@16124
}

static function <none>(_: other) {
  reg0.1(false, null);
}

static function <none>(lobby: other, _: other) {
  // make@37908
  var l = make(lobby.2, reg1.id);
  // init@37862
  l.init(reg1);
  lobby.1(true, l);
}

static function <none>(b: other, _: Bool) {
  if (!reg1) {
    b.1(false, null);
    return;
  }
  // closure : <none>@37915
  // send@16113
  // closure : <none>@37916
  if ((lobby: other, _: other) -> {
    // make@37908
    var l = make(lobby.2, reg1.id);
    // init@37862
    l.init(reg1);
    lobby.1(true, l);
  } == null) {
  } else {
    // closure : <none>@37910
  }
  // handle@16124
}

static function <none>(_: other) {
  reg0.2(null);
}

static function <none>(li: other, _: other) {
  // make@37908
  var l = make(li.3, reg1.id);
  // init@37862
  l.init(reg1);
  li.2(l);
}

static function <none>(b: other, _: Bool) {
  // encodeData@37855
  // closure : <none>@37918
  // send@16113
  // closure : <none>@37919
  if ((li: other, _: other) -> {
    // make@37908
    var l = make(li.3, reg1.id);
    // init@37862
    l.init(reg1);
    li.2(l);
  } == null) {
  } else {
    // closure : <none>@37910
  }
  // handle@16124
}

static function <none>(_: other) {
  reg0.0(null);
}

static function <none>(id: other, _: <none>) {
  if (reg1 == null) {
    id.0(null);
    return;
  }
  var me = getUser();
  if (reg1 != null) {
    // charAt@2
    // indexOf@5
    if (0 > mpman._UserID.$UserID_Impl_.PF_CHARS.indexOf(reg1.charAt(0), null)) {
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Invalid identifier " + reg1 + " (not in " + mpman._UserID.$UserID_Impl_.PF_CHARS + ")")
    }
  }
  // make@37908
  var lobby = make(id.1, reg1);
  new dynobj@10325()["id"] = lobby.id;
  new dynobj@10325()["props"] = id.3;
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = {data: id.2, id: me.id, name: me.name};
  // <none>@334
  new dynobj@10325()["users"] = <none>(alloc_array([missing expr], 1));
  // init@37862
  lobby.init(new dynobj@10325());
  // watch@37869
  lobby.watch();
  // create@37861
  lobby.create(id.0);
}

static function <none>(b: other, _: Bool) {
  if (!reg1) {
    b.0(null);
    return;
  }
  // closure : <none>@37921
  // send@16113
  // closure : <none>@37922
  if ((id: other, _: <none>) -> {
    if (reg1 == null) {
      id.0(null);
      return;
    }
    var me = getUser();
    if (reg1 != null) {
      // charAt@2
      // indexOf@5
      if (0 > mpman._UserID.$UserID_Impl_.PF_CHARS.indexOf(reg1.charAt(0), null)) {
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("Invalid identifier " + reg1 + " (not in " + mpman._UserID.$UserID_Impl_.PF_CHARS + ")")
      }
    }
    // make@37908
    var lobby = make(id.1, reg1);
    new dynobj@10325()["id"] = lobby.id;
    new dynobj@10325()["props"] = id.3;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {data: id.2, id: me.id, name: me.name};
    // <none>@334
    new dynobj@10325()["users"] = <none>(alloc_array([missing expr], 1));
    // init@37862
    lobby.init(new dynobj@10325());
    // watch@37869
    lobby.watch();
    // create@37861
    lobby.create(id.0);
  } == null) {
  } else {
    // closure : <none>@21642
  }
  // handle@16124
}

static function <none>() {}

static function <none>(slobby: other, _: steam.Lobby) {
  if (reg1 == null) {
    mpman.$Api.logError("Failed to create steam lobby for invite");
    return;
  }
  // setRawData@37878
  reg1.setRawData("invite", slobby.2);
  // toSteamUser@16050
  // inviteUser@37900
  slobby.1.inviteLobby = reg1;
}

static function <none>(code: other, _: <none>) {
  if (reg1 == null) {
    return;
  }
  // closure capture
  <construct0>().0 = code.0;
  // closure capture
  <construct0>().1 = code.1;
  // closure capture
  <construct0>().2 = reg1;
  // closure : <none>@37926
  // createLobby@37925
}

static function <none>() {}

static function <none>(slobby: other, _: steam.Lobby) {
  if (reg1 == null) {
    mpman.$Api.logError("Failed to create steam lobby for invite");
    return;
  }
  // setRawData@37878
  reg1.setRawData("invite", slobby.1);
  // inviteFriends@37899
  reg1.inviteFriends();
  slobby.0.inviteLobby = reg1;
}

static function <none>(code: mpman.client.MPLobby, _: <none>) {
  if (reg1 == null) {
    return;
  }
  // closure capture
  <construct0>().0 = code;
  // closure capture
  <construct0>().1 = reg1;
  // closure : <none>@37929
  // createLobby@37925
}

static function <none>(_: Function) {
  reg0(null);
}

static function <none>(data: Function, _: other) {
  if (reg1 != null) {
  }
  data(null);
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(_: other) {
  reg0.0(false);
}

static function <none>(r: other, _: other) {
  if (reg1 == null) {
    r.0(false);
    return;
  }
  // watch@37869
  r.1.watch();
  // init@37862
  r.1.init(reg1);
  r.0(true);
}

static function <none>(b: other, _: Bool) {
  if (!reg1) {
    b.0(false);
    return;
  }
  // closure : <none>@37934
  // sendCommand@37865
  // closure : <none>@37935
  if ((r: other, _: other) -> {
    if (reg1 == null) {
      r.0(false);
      return;
    }
    // watch@37869
    r.1.watch();
    // init@37862
    r.1.init(reg1);
    r.0(true);
  } == null) {
  } else {
    // closure : <none>@37910
  }
  // handle@16124
}

