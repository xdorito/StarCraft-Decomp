// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.$InvitationResult extends hl.Enum {
  var Accepted: other;
  var RefusedHandled: other;

  dynamic function Refused(): other {
    return Refused(reg0);
  }
}

class mpman.$Lobby extends hl.Class {

  dynamic function requestLobby(onDone: Function) {
    // get_value@15807
    if (get_value(mpman.$Api.__protocol) == null) {
    }
    if (MPMan(null).constructorIndex == 0) {
      // requestLobby@37684
      requestLobby(lobbyId, onDone);
    } else {
      // thrown@23
      throw thrown("Not supported on this platform")
    }
  }

  dynamic function requestByShortCode(filters: Dynamic, cb: Function) {
    // get_value@15807
    if (get_value(mpman.$Api.__protocol) == null) {
    }
    if (MPMan(null).constructorIndex == 0) {
      // requestByShortCode@37687
      requestByShortCode(shortCode, filters, cb);
    } else {
      // thrown@23
      throw thrown("Not supported on this platform")
    }
  }

  dynamic function checkPlayTogether() {}

  dynamic function checkCrossInvite() {
    if (!mpman.$Api.platformReady) {
      try {
        // get_value@15807
        if (get_value(mpman.$Api.__platform) == null) {
        }
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Call Lobby.checkCrossInvite() on a not ready platform : " + string(MPMan(null)))
      }
      // caught@2493
      var e = caught(thrown("Call Lobby.checkCrossInvite() on a not ready platform : " + string(MPMan(null)))).__exceptionMessage();
      // string@388
      // exceptionStack@14810
      // toString@14286
      // __add__@21
      mpman.$Api.logError(string(e) + toString(exceptionStack(true)));
      return;
    }
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    if (MPMan(null).constructorIndex == 1) {
    }
  }

  dynamic function create(callb: Function) {
    // get_value@15807
    if (get_value(mpman.$Api.__protocol) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      default:
        // get_value@15807
        if (get_value(mpman.$Api.__protocol) == null) {
        }
        // string@388
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("Not supported on this platform (" + string(MPMan(null)) + ")")
        // createLobby@37688
        createLobby(params, callb);
      case 1:
        // create@37689
        create(params, callb);
      case 14:
    }
  }

  dynamic function checkInvite(invitedSession: <none>) {
    if (invitedSession != null) {
      // closure : <none>@37694
      // onExternalInvite@37693
      onExternalInvite(invitedSession, onInvite.<none>);
    }
    if (!mpman.$Api.platformReady) {
      try {
        // get_value@15807
        if (get_value(mpman.$Api.__platform) == null) {
        }
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Call Lobby.checkInvite() on a not ready platform : " + string(MPMan(null)))
      }
      // caught@2493
      var e = caught(thrown("Call Lobby.checkInvite() on a not ready platform : " + string(MPMan(null)))).__exceptionMessage();
      // string@388
      // exceptionStack@14810
      // toString@14286
      // __add__@21
      mpman.$Api.logError(string(e) + toString(exceptionStack(true)));
      return;
    }
    // get_value@15807
    if (get_value(mpman.$Api.__protocol) == null) {
    }
    if (MPMan(null).constructorIndex != 0) {
      try {
        // get_value@15807
        if (get_value(mpman.$Api.__protocol) == null) {
        }
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Call Lobby.checkInvite() on a not supported protocol : " + string(MPMan(null)))
      }
      // caught@2493
      e = caught(thrown("Call Lobby.checkInvite() on a not supported protocol : " + string(MPMan(null)))).__exceptionMessage();
      // string@388
      // exceptionStack@14810
      // toString@14286
      // __add__@21
      mpman.$Api.logError(string(e) + toString(exceptionStack(true)));
      return;
    }
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      default:
        // get_value@15807
        if (get_value(mpman.$Api.__platform) == null) {
        }
        // string@388
        // __add__@21
        mpman.$Api.logError("Lobby.checkInvite() is not implemented for platform " + string(MPMan(null)));
      case 1:
        // closure : <none>@37697
        // checkInvite@37696
        checkInvite(onInvite.<none>);
      case 2:
      case 3:
      case 4:
      case 5:
      case 7:
      case 9:
      case 10:
      case 12:
    }
  }

  dynamic function __constructor__() {}

  dynamic function requestList(filters: Dynamic, distance: other) {
    if (distance == null) {
      distance = [unknown enum variant];
    }
    // get_value@15807
    if (get_value(mpman.$Api.__protocol) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      default:
        // thrown@23
        throw thrown("Not supported on this platform")
        // requestList@37685
        requestList(onDone, filters, distance);
      case 1:
        // requestList@37686
        requestList(onDone, filters, distance);
      case 14:
    }
  }

  dynamic function doInvite(onInvite: Function, onDone: Function) {
    if (lobby == null) {
      return;
    }
    // closure : <none>@37690
    onInvite(lobby, onDone.<none>);
  }
}

class mpman.Lobby {
  var id: <none>;
  var shortData: Dynamic;
  var data: Dynamic;
  var myData: Dynamic;
  var isPrivate: Bool;
  var maxMembers: Int;
  var owner: mpman.User;

  static function requestLobby(lobbyId: <none>, onDone: Function) {
    // get_value@15807
    if (get_value(mpman.$Api.__protocol) == null) {
    }
    if (MPMan(null).constructorIndex == 0) {
      // requestLobby@37684
      requestLobby(lobbyId, onDone);
    } else {
      // thrown@23
      throw thrown("Not supported on this platform")
    }
  }

  static function requestByShortCode(shortCode: <none>, filters: Dynamic, cb: Function) {
    // get_value@15807
    if (get_value(mpman.$Api.__protocol) == null) {
    }
    if (MPMan(null).constructorIndex == 0) {
      // requestByShortCode@37687
      requestByShortCode(shortCode, filters, cb);
    } else {
      // thrown@23
      throw thrown("Not supported on this platform")
    }
  }

  static function checkPlayTogether(onPlayTogether: Function) {}

  static function checkCrossInvite(onInvite: Function) {
    if (!mpman.$Api.platformReady) {
      try {
        // get_value@15807
        if (get_value(mpman.$Api.__platform) == null) {
        }
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Call Lobby.checkCrossInvite() on a not ready platform : " + string(MPMan(null)))
      }
      // caught@2493
      var e = caught(thrown("Call Lobby.checkCrossInvite() on a not ready platform : " + string(MPMan(null)))).__exceptionMessage();
      // string@388
      // exceptionStack@14810
      // toString@14286
      // __add__@21
      mpman.$Api.logError(string(e) + toString(exceptionStack(true)));
      return;
    }
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    if (MPMan(null).constructorIndex == 1) {
    }
  }

  static function create(params: other, callb: Function) {
    // get_value@15807
    if (get_value(mpman.$Api.__protocol) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      default:
        // get_value@15807
        if (get_value(mpman.$Api.__protocol) == null) {
        }
        // string@388
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("Not supported on this platform (" + string(MPMan(null)) + ")")
        // createLobby@37688
        createLobby(params, callb);
      case 1:
        // create@37689
        create(params, callb);
      case 14:
    }
  }

  static function checkInvite(onInvite: Function, invitedSession: <none>) {
    if (invitedSession != null) {
      // closure : <none>@37694
      // onExternalInvite@37693
      onExternalInvite(invitedSession, onInvite.<none>);
    }
    if (!mpman.$Api.platformReady) {
      try {
        // get_value@15807
        if (get_value(mpman.$Api.__platform) == null) {
        }
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Call Lobby.checkInvite() on a not ready platform : " + string(MPMan(null)))
      }
      // caught@2493
      var e = caught(thrown("Call Lobby.checkInvite() on a not ready platform : " + string(MPMan(null)))).__exceptionMessage();
      // string@388
      // exceptionStack@14810
      // toString@14286
      // __add__@21
      mpman.$Api.logError(string(e) + toString(exceptionStack(true)));
      return;
    }
    // get_value@15807
    if (get_value(mpman.$Api.__protocol) == null) {
    }
    if (MPMan(null).constructorIndex != 0) {
      try {
        // get_value@15807
        if (get_value(mpman.$Api.__protocol) == null) {
        }
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Call Lobby.checkInvite() on a not supported protocol : " + string(MPMan(null)))
      }
      // caught@2493
      e = caught(thrown("Call Lobby.checkInvite() on a not supported protocol : " + string(MPMan(null)))).__exceptionMessage();
      // string@388
      // exceptionStack@14810
      // toString@14286
      // __add__@21
      mpman.$Api.logError(string(e) + toString(exceptionStack(true)));
      return;
    }
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      default:
        // get_value@15807
        if (get_value(mpman.$Api.__platform) == null) {
        }
        // string@388
        // __add__@21
        mpman.$Api.logError("Lobby.checkInvite() is not implemented for platform " + string(MPMan(null)));
      case 1:
        // closure : <none>@37697
        // checkInvite@37696
        checkInvite(onInvite.<none>);
      case 2:
      case 3:
      case 4:
      case 5:
      case 7:
      case 9:
      case 10:
      case 12:
    }
  }

  static function __constructor__(_: mpman.Lobby) {}

  static function requestList(onDone: Function, filters: Dynamic, distance: other) {
    if (distance == null) {
      distance = [unknown enum variant];
    }
    // get_value@15807
    if (get_value(mpman.$Api.__protocol) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      default:
        // thrown@23
        throw thrown("Not supported on this platform")
        // requestList@37685
        requestList(onDone, filters, distance);
      case 1:
        // requestList@37686
        requestList(onDone, filters, distance);
      case 14:
    }
  }

  static function doInvite(lobby: mpman.Lobby, onInvite: Function, onDone: Function) {
    if (lobby == null) {
      return;
    }
    // closure : <none>@37690
    onInvite(lobby, onDone.<none>);
  }

  function setEvents(_: other) {}

  function leave() {
    // thrown@23
    throw thrown("TODO")
  }

  function join(onJoin: Dynamic, _: Function) {
    // thrown@23
    throw thrown("TODO")
  }

  function setShortData(_: Dynamic) {
    // thrown@23
    throw thrown("Not implemented")
  }

  function setData(_: Dynamic) {
    // thrown@23
    throw thrown("TODO")
  }

  function setUserData(_: Dynamic) {
    // thrown@23
    throw thrown("TODO")
  }

  function getMemberData(_: mpman.User): Dynamic {
    // thrown@23
    throw thrown("TODO")
  }

  function getMembers(): hl.types.ArrayObj {
    // thrown@23
    throw thrown("TODO")
  }

  function broadcastMessage(_: Dynamic) {
    // thrown@23
    throw thrown("TODO")
  }

  function popupInviteFriends() {
    // thrown@23
    throw thrown("Not implemented")
  }

  function inviteUser(_: <none>) {
    // thrown@23
    throw thrown("Not implemented")
  }

  function transferOwnership(_: mpman.User) {
    // thrown@23
    throw thrown("Not implemented")
  }

  function createShortCode(_: Function) {
    // thrown@23
    throw thrown("Not implemented")
  }

  function reportUser(data: <none>, _: Dynamic) {
    // thrown@23
    throw thrown("Not implemented")
  }
}

static function <none>(result: Function, _: other) {
  switch (reg1.constructorIndex) {
    case 1:
      var s2d = reg1.0;
      // popup@37692
      popup([unknown enum variant], s2d);
    case 0:
  }
  result(reg1);
}

static function <none>(r: other) {}

static function <none>(lobby: Function, _: mpman.Lobby) {
  // closure : <none>@37695
  // doInvite@22028
  doInvite(reg1, lobby, (r: other) -> {
  });
}

static function <none>(r: Function, _: other) {
  r();
}

static function <none>(lobby: Function, cb: mpman.Lobby, _: Function) {
  // closure : <none>@37698
  // doInvite@22028
  doInvite(cb, lobby, reg2.<none>);
}

