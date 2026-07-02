// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.client.$SteamLobby extends hl.Class {

  dynamic function create(callb: Function) {
    if (!mpman.$Api.platformReady) {
      // closure capture
      <construct0>().0 = null;
      // closure capture
      <construct0>().1 = callb;
      // closure : <none>@37963
      // delay@2867
      return;
    }
    if (params.isPrivate) {
    }
    if (params.maxPlayers == null) {
    }
    // closure capture
    <construct0>().0 = params;
    // closure capture
    <construct0>().1 = callb;
    // closure : <none>@37964
    // createLobby@37925
  }

  dynamic function requestList(filters: Dynamic, distance: other) {
    if (!mpman.$Api.platformReady) {
      // alloc_array@333
      // <none>@334
      // closure capture
      <construct0>().0 = <none>(alloc_array([missing expr], 0));
      // closure capture
      <construct0>().1 = onDone;
      // closure : <none>@37947
      // delay@2867
      return;
    }
    // alloc_array@333
    // <none>@334
    new dynobj@10325()["stringFilters"] = <none>(alloc_array([missing expr], 0));
    var sfilters = new dynobj@10325();
    // fields@15986
    while (fields(filters).length > 0) {
      if (fields(filters).length <= 0) {
        var k = null;
      }
      k = fields(filters).array[0];
      0++;
      // field@15987
      // string@388
      // push@64
    }
    switch (distance.constructorIndex) {
      case 0:
      case 1:
      case 2:
      case 3:
    }
    sfilters.distance = 3;
    // closure : <none>@37949
    // requestLobbyList@37948
    requestLobbyList(onDone.<none>, sfilters, null);
  }

  dynamic function checkInvite() {
    // closure : <none>@37966
    // checkInvite@37965
    checkInvite(doInvite.<none>);
  }

  dynamic function __constructor__(_: steam.Lobby) {
    this.memberData = new haxe.ds.StringMap@137();
    // __constructor__@22031
    __constructor__(this);
    this.lobby = lobby;
    // getBytes@16245
    // fromPlatform@16247
    this.id = fromPlatform(Steam(getBytes(lobby.uid)));
    // get_maxMembers@37903
    this.maxMembers = lobby.get_maxMembers();
    // syncOwner@37950
    this.syncOwner();
  }
}

class mpman.client.SteamLobby extends mpman.Lobby {
  var lobby: steam.Lobby;
  var memberData: haxe.ds.StringMap;
  var currentData: <none>;
  var currentUserData: <none>;

  static function create(params: other, callb: Function) {
    if (!mpman.$Api.platformReady) {
      // closure capture
      <construct0>().0 = null;
      // closure capture
      <construct0>().1 = callb;
      // closure : <none>@37963
      // delay@2867
      return;
    }
    if (params.isPrivate) {
    }
    if (params.maxPlayers == null) {
    }
    // closure capture
    <construct0>().0 = params;
    // closure capture
    <construct0>().1 = callb;
    // closure : <none>@37964
    // createLobby@37925
  }

  static function requestList(onDone: Function, filters: Dynamic, distance: other) {
    if (!mpman.$Api.platformReady) {
      // alloc_array@333
      // <none>@334
      // closure capture
      <construct0>().0 = <none>(alloc_array([missing expr], 0));
      // closure capture
      <construct0>().1 = onDone;
      // closure : <none>@37947
      // delay@2867
      return;
    }
    // alloc_array@333
    // <none>@334
    new dynobj@10325()["stringFilters"] = <none>(alloc_array([missing expr], 0));
    var sfilters = new dynobj@10325();
    // fields@15986
    while (fields(filters).length > 0) {
      if (fields(filters).length <= 0) {
        var k = null;
      }
      k = fields(filters).array[0];
      0++;
      // field@15987
      // string@388
      // push@64
    }
    switch (distance.constructorIndex) {
      case 0:
      case 1:
      case 2:
      case 3:
    }
    sfilters.distance = 3;
    // closure : <none>@37949
    // requestLobbyList@37948
    requestLobbyList(onDone.<none>, sfilters, null);
  }

  static function checkInvite(doInvite: Function) {
    // closure : <none>@37966
    // checkInvite@37965
    checkInvite(doInvite.<none>);
  }

  static function __constructor__(lobby: mpman.client.SteamLobby, _: steam.Lobby) {
    this.memberData = new haxe.ds.StringMap@137();
    // __constructor__@22031
    __constructor__(this);
    this.lobby = lobby;
    // getBytes@16245
    // fromPlatform@16247
    this.id = fromPlatform(Steam(getBytes(lobby.uid)));
    // get_maxMembers@37903
    this.maxMembers = lobby.get_maxMembers();
    // syncOwner@37950
    this.syncOwner();
  }

  function syncOwner() {
    // get_owner@37885
    // makeSteamUser@16049
    this.owner = makeSteamUser(this.lobby.get_owner());
  }

  function loadData(): Bool {
    try {
      // getRawData@37881
      var rawData = this.lobby.getRawData("__data");
    }
    rawData = "";
    if (rawData != "") {
    }
    if (rawData == null) {
      return false;
    }
    // run@15982
    this.data = run(rawData);
    return true;
  }

  function setEvents(_: other) {
    if (e == null) {
      // dispose@37902
      this.lobby.dispose();
      return;
    }
    // closure capture
    <construct0>().0 = e;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@37972
    this.lobby.onDataUpdated = (_: other) -> {
      if (reg0.1.owner == getUser()) {
        return;
      }
      // loadData@37951
      if (reg0.1.loadData()) {
      }
    };
    // closure capture
    <construct0>().0 = e;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@37973
    this.lobby.onUserDataUpdated = (u: other, _: steam.User) -> {
      // makeSteamUser@16049
      u = makeSteamUser(reg1);
      if (u == getUser()) {
        return;
      }
      // remove@535
    };
    // closure : <none>@37974
    this.lobby.onUserJoined = e.<none>;
    // closure : <none>@37975
    this.lobby.onUserLeft = e.<none>;
    // closure capture
    <construct0>().0 = e;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@37976
    this.lobby.onChatMessage = (type: other, cid: Int, _: Int) -> {
      if (cid != 1) {
        return;
      }
      // getChatEntry@37897
      var msg = type.1.lobby.getChatEntry(reg2, 65536);
      // makeSteamUser@16049
      // toString@365
      // run@15982
    };
  }

  function getMembers(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    // getMembers@37887
    while (this.lobby.getMembers().length > 0) {
      if (this.lobby.getMembers().length <= 0) {
        var u = null;
      }
      u = this.lobby.getMembers().array[0];
      0++;
      // makeSteamUser@16049
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function getMemberData(_: mpman.User): Dynamic {
    // get@532
    var data = this.memberData.get(u.id);
    if (data == null) {
      if (u == getUser()) {
        return this.myData;
      }
      try {
        // toSteamUser@16050
        // getMemberData@37888
        data = this.lobby.getMemberData(toSteamUser(u.id), "__mdata");
      }
      data = "";
      if (data == null) {
        data = "";
      }
      // set@533
      this.memberData.set(u.id, data);
    }
    if (data == "") {
      return null;
    }
    // run@15982
    return run(data);
  }

  function join(onJoin: Dynamic, _: Function) {
    // closure capture
    <construct0>().0 = userData;
    // closure capture
    <construct0>().1 = onJoin;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@37977
    // join@37886
  }

  function setData(_: Dynamic) {
    if (data != null) {
      this.data = data;
    }
    // run@15990
    var str = run(this.data);
    if (str != this.currentData) {
      this.currentData = str;
      // setRawData@37878
      this.lobby.setRawData("__data", str);
    }
  }

  function setUserData(_: Dynamic) {
    if (userData != null) {
      this.myData = userData;
    }
    // run@15990
    var str = run(this.myData);
    if (str != this.currentUserData) {
      this.currentUserData = str;
      // setMemberData@37889
      this.lobby.setMemberData("__mdata", str);
    }
  }

  function broadcastMessage(_: Dynamic) {
    // run@15990
    // ofString@368
    // sendChatMessage@37898
    this.lobby.sendChatMessage(ofString(run(value), null));
  }

  function popupInviteFriends() {
    // inviteFriends@37899
    this.lobby.inviteFriends();
  }

  function inviteUser(_: <none>) {
    // getPlatform@14801
    if (getPlatform(uid).constructorIndex == 1) {
      // toSteamUser@16050
      // inviteUser@37900
    }
  }

  function leave() {
    // leave@37884
    this.lobby.leave();
    // dispose@37902
    this.lobby.dispose();
  }
}

static function <none>(_: other) {
  reg0.1(reg0.0);
}

static function <none>(lobbys: Function, _: hl.types.ArrayObj) {
  if (reg1 == null) {
    // alloc_array@333
    // <none>@334
    lobbys(<none>(alloc_array([missing expr], 0)));
    return;
  }
  // alloc_array@333
  // <none>@334
  var res = <none>(alloc_array([missing expr], 0));
  while (reg1.length > 0) {
    if (reg1.length <= 0) {
      var l = null;
    }
    l = reg1.array[0];
    0++;
    var s = new mpman.client.SteamLobby@32785(l);
    // loadData@37951
    if (!s.loadData()) {
      continue;
    }
    // push@64
  }
  lobbys(res);
}

static function <none>(_: other) {
  reg0.1(reg0.0);
}

static function <none>(lobby: other, _: steam.Lobby) {
  if (reg1 == null) {
    lobby.1(null);
    return;
  }
  var l = new mpman.client.SteamLobby@32785(reg1);
  l.data = lobby.0.data;
  l.myData = lobby.0.myData;
  try {
    // setData@37956
    l.setData(null);
    // setUserData@37957
    l.setUserData(null);
    // fields@15986
    while (fields(lobby.0.data).length > 0) {
      if (fields(lobby.0.data).length <= 0) {
        var k = null;
      }
      k = fields(lobby.0.data).array[0];
      0++;
      // field@15987
      // string@388
      // setRawData@37878
      reg1.setRawData(k, string(field(lobby.0.data, k)));
    }
  }
  // leave@37884
  reg1.leave();
  lobby.1(null);
  lobby.1(l);
}

static function <none>() {}

static function <none>() {}

static function <none>(lobby: other, _: mpman.Lobby) {
  // closure : <none>@37970
  lobby.0(reg1, () -> {
  });
}

static function <none>() {}

static function <none>(_: other) {
  // closure : <none>@37968
  reg0.1.onDataUpdated = () -> {
  };
  // get_value@15807
  if (get_value(mpman.$Api.__protocol) == null) {
  }
  switch (MPMan(null).constructorIndex) {
    case 0:
      // getRawData@37881
      // closure : <none>@37969
      // onExternalInvite@37693
      onExternalInvite(reg0.1.getRawData("invite"), (lobby: other, _: mpman.Lobby) -> {
        // closure : <none>@37970
        lobby.0(reg1, () -> {
        });
      });
    case 1:
      var s = new mpman.client.SteamLobby@32785(reg0.1);
      // loadData@37951
      if (!s.loadData()) {
        return;
      }
      // closure : <none>@37971
      reg0.0(s, () -> {
      });
  }
}

static function <none>(lobby: Function, _: steam.Lobby) {
  if (!mpman.$Api.platformReady) {
    return;
  }
  // closure capture
  <construct0>().0 = lobby;
  // closure capture
  <construct0>().1 = reg1;
  // closure : <none>@37967
  reg1.onDataUpdated = (_: other) -> {
    // closure : <none>@37968
    reg0.1.onDataUpdated = () -> {
    };
    // get_value@15807
    if (get_value(mpman.$Api.__protocol) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      case 0:
        // getRawData@37881
        // closure : <none>@37969
        // onExternalInvite@37693
        onExternalInvite(reg0.1.getRawData("invite"), (lobby: other, _: mpman.Lobby) -> {
          // closure : <none>@37970
          lobby.0(reg1, () -> {
          });
        });
      case 1:
        var s = new mpman.client.SteamLobby@32785(reg0.1);
        // loadData@37951
        if (!s.loadData()) {
          return;
        }
        // closure : <none>@37971
        reg0.0(s, () -> {
        });
    }
  };
  // requestData@37890
}

static function <none>(_: other) {
  if (reg0.1.owner == getUser()) {
    return;
  }
  // loadData@37951
  if (reg0.1.loadData()) {
  }
}

static function <none>(u: other, _: steam.User) {
  // makeSteamUser@16049
  u = makeSteamUser(reg1);
  if (u == getUser()) {
    return;
  }
  // remove@535
}

static function <none>(u: other, _: steam.User) {
  // makeSteamUser@16049
}

static function <none>(u: other, _: steam.User) {
  // makeSteamUser@16049
}

static function <none>(type: other, cid: Int, _: Int) {
  if (cid != 1) {
    return;
  }
  // getChatEntry@37897
  var msg = type.1.lobby.getChatEntry(reg2, 65536);
  // makeSteamUser@16049
  // toString@365
  // run@15982
}

static function <none>(inf: other, _: other) {
  if (reg1 == null) {
    inf.1(false);
    return;
  }
  // syncOwner@37950
  inf.2.syncOwner();
  // setUserData@37957
  inf.2.setUserData(inf.0);
  inf.1(true);
}

