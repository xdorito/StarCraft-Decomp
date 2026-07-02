// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class steam.$Lobby extends hl.Class {

  dynamic function __constructor__(_: hl.Bytes) {
    if (this.onDataUpdated == null) {
      // closure : onDataUpdated@37892
      this.onDataUpdated = this.onDataUpdated;
    }
    if (this.onUserDataUpdated == null) {
      // closure : onUserDataUpdated@37893
      this.onUserDataUpdated = this.onUserDataUpdated;
    }
    if (this.onUserJoined == null) {
      // closure : onUserJoined@37894
      this.onUserJoined = this.onUserJoined;
    }
    if (this.onUserLeft == null) {
      // closure : onUserLeft@37895
      this.onUserLeft = this.onUserLeft;
    }
    if (this.onChatMessage == null) {
      // closure : onChatMessage@37896
      this.onChatMessage = this.onChatMessage;
    }
    this.uid = uid;
  }
}

class steam.Lobby {
  var uid: hl.Bytes;

  dynamic function onChatMessage(cid: Int, _: Int) {}

  dynamic function onUserDataUpdated(_: steam.User) {}

  dynamic function onUserLeft(_: steam.User) {}

  dynamic function onDataUpdated() {}

  dynamic function onUserJoined(_: steam.User) {}

  static function __constructor__(uid: steam.Lobby, _: hl.Bytes) {
    if (this.onDataUpdated == null) {
      // closure : onDataUpdated@37892
      this.onDataUpdated = this.onDataUpdated;
    }
    if (this.onUserDataUpdated == null) {
      // closure : onUserDataUpdated@37893
      this.onUserDataUpdated = this.onUserDataUpdated;
    }
    if (this.onUserJoined == null) {
      // closure : onUserJoined@37894
      this.onUserJoined = this.onUserJoined;
    }
    if (this.onUserLeft == null) {
      // closure : onUserLeft@37895
      this.onUserLeft = this.onUserLeft;
    }
    if (this.onChatMessage == null) {
      // closure : onChatMessage@37896
      this.onChatMessage = this.onChatMessage;
    }
    this.uid = uid;
  }

  function set(value: <none>, _: Dynamic) {
    // run@15990
    // setRawData@37878
    this.setRawData(key, run(value));
  }

  function setRawData(value: <none>, _: <none>) {
    // toUtf8@11
    // toUtf8@11
    // set_lobby_data@42059
    if (!set_lobby_data(this.uid, key.toUtf8(), value.toUtf8())) {
      // thrown@23
      throw thrown("Failed to set lobby data")
    }
  }

  function remove(_: <none>): Bool {
    // toUtf8@11
    // delete_lobby_data@42060
    return delete_lobby_data(this.uid, key.toUtf8());
  }

  function get(_: <none>): Dynamic {
    // getRawData@37881
    var str = this.getRawData(key);
    if (str != null) {
    }
    if (str.length == 0) {
      return null;
    }
    // run@15982
    return run(str);
  }

  function getRawData(_: <none>): <none> {
    // toUtf8@11
    // get_lobby_data@42061
    var v = get_lobby_data(this.uid, key.toUtf8());
    if (v == null) {
      return null;
    }
    // fromUTF8@19
    return fromUTF8(v);
  }

  function getAllRaw(_: other): haxe.ds.StringMap {
    maxSize = if (maxSize == null) {
      65536;
    } else {
      maxSize;
    };
    var m = new haxe.ds.StringMap@137();
    // alloc_bytes@25
    var tmpKey = alloc_bytes(256);
    // alloc_bytes@25
    var tmpData = alloc_bytes(maxSize);
    // get_lobby_data_count@42062
    while (get_lobby_data_count(this.uid) > 0) {
      var i = 0;
      i++;
      // get_lobby_data_byindex@42063
      if (!get_lobby_data_byindex(this.uid, i, tmpKey, 256, tmpData, maxSize)) {
        // thrown@23
        throw thrown("Too much data")
      }
      // fromUTF8@19
      // fromUTF8@19
      // set@533
      m.set(fromUTF8(tmpKey), fromUTF8(tmpData));
    }
    return m;
  }

  function getAll(_: other): haxe.ds.StringMap {
    maxSize = if (maxSize == null) {
      65536;
    } else {
      maxSize;
    };
    // getAllRaw@37882
    var m = this.getAllRaw(maxSize);
    var out = new haxe.ds.StringMap@137();
    // keys@536
    var k = m.keys();
    while (k.hasNext()) {
      k = k.next();
      // get@532
      var value = m.get(k);
      if (value.length > 0) {
        try {
          // run@15982
          // set@533
          out.set(k, run(value));
        }
      }
    }
    return m;
  }

  function leave() {
    // dispose@37902
    this.dispose();
    // leave_lobby@42064
    leave_lobby(this.uid);
  }

  function get_owner(): steam.User {
    // get_lobby_owner@42068
    // fromUID@16088
    return fromUID(get_lobby_owner(this.uid));
  }

  function join(_: Function): other {
    // closure capture
    <construct0>().0 = onJoin;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@42077
    // join_lobby@42065
    return join_lobby(this.uid, (v: other, error: Bool, _: Bool) -> {
      if (!reg2) {
        // register@37891
        v.1.register();
      }
      if (reg2) {
      }
      v.0({inviteOnly: error});
    });
  }

  function getMembers(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    // get_num_lobby_members@42066
    while (get_num_lobby_members(this.uid) > 0) {
      var i = 0;
      i++;
      // get_lobby_member_by_index@42067
      // fromUID@16088
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function getMemberData(key: steam.User, _: <none>): <none> {
    // toUtf8@11
    // get_lobby_member_data@42073
    var v = get_lobby_member_data(this.uid, user.uid, key.toUtf8());
    if (v == null) {
      return null;
    }
    // fromUTF8@19
    return fromUTF8(v);
  }

  function setMemberData(value: <none>, _: <none>) {
    // toUtf8@11
    // toUtf8@11
    // set_lobby_member_data@42074
    set_lobby_member_data(this.uid, key.toUtf8(), value.toUtf8());
  }

  function requestData(): Bool {
    // register@37891
    this.register();
    // request_lobby_data@42058
    return request_lobby_data(this.uid);
  }

  function register() {
    // toString@19497
    // set@533
    steam.$Matchmaking.lobbies.set(toString(this.uid), this);
  }

  function getChatEntry(maxData: Int, _: other): other {
    maxData = if (maxData == null) {
      1024;
    } else {
      maxData;
    };
    // alloc_bytes@25
    var tmp = alloc_bytes(maxData);
    var type = 0;
    var len = 0;
    // get_lobby_chat_entry@42071
    var user = get_lobby_chat_entry(this.uid, cid, tmp, maxData, type, len);
    // fromUID@16088
    return {data: new haxe.io.Bytes@51([missing expr], len), type: type, user: fromUID(user)};
  }

  function sendChatMessage(_: haxe.io.Bytes) {
    // send_lobby_chat_msg@42070
    if (!send_lobby_chat_msg(this.uid, bytes.b, bytes.length)) {
      // thrown@23
      throw thrown("Failed to send chat message")
    }
  }

  function inviteFriends() {
    // lobby_invite_friends@42069
    lobby_invite_friends(this.uid);
  }

  function inviteUser(_: steam.User): Bool {
    // lobby_invite_user@42072
    return lobby_invite_user(this.uid, user.uid);
  }

  function toString(): <none> {
    // toString@19497
    // __add__@21
    return "Lobby#" + toString(this.uid);
  }

  function dispose() {
    // closure : <none>@42081
    this.onDataUpdated = () -> {
    };
    // closure : <none>@42082
    this.onUserLeft = (_: steam.User) -> {
    };
    this.onUserJoined = (_: steam.User) -> {
    };
    this.onUserDataUpdated = (_: steam.User) -> {
    };
    // closure : <none>@42083
    this.onChatMessage = (_: Int, _: Int) -> {
    };
    // toString@19497
    // remove@535
  }

  function get_maxMembers(): Int {
    // get_lobby_member_limit@42075
    return get_lobby_member_limit(this.uid);
  }

  function set_maxMembers(_: Int): Int {
    // set_lobby_member_limit@42076
    set_lobby_member_limit(this.uid, v);
    return v;
  }

  function __string(): hl.Bytes {
    // toString@37901
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

static function <none>(v: other, error: Bool, _: Bool) {
  if (!reg2) {
    // register@37891
    v.1.register();
  }
  if (reg2) {
  }
  v.0({inviteOnly: error});
}

static function <none>() {}

static function <none>(_: steam.User) {}

static function <none>(_: Int, _: Int) {}

