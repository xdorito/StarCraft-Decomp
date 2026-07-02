// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class steam._Friends.$OverlayKind_Impl_ extends hl.Class {
  var None: <none>;
  var Friends: <none>;
  var Community: <none>;
  var Players: <none>;
  var Settings: <none>;
  var OfficialGameGroup: <none>;
  var Stats: <none>;
  var Achievements: <none>;
  var SteamID: <none>;
  var Chat: <none>;
  var JoinTrade: <none>;
  var UserStats: <none>;
  var UserAchievements: <none>;
  var FriendAdd: <none>;
  var FriendRemove: <none>;
  var FriendRequestAccept: <none>;
  var FriendRequestIgnore: <none>;

  dynamic function toString(): <none> {
    return this;
  }
}

class steam.$Friends extends hl.Class {

  dynamic function activateOverlay(uid: hl.Bytes) {
    if (overlay == "none") {
    } else {
      // toString@42051
      // toUtf8@11
    }
    // activate_overlay_user@42056
    activate_overlay_user(toString(overlay).toUtf8(), uid);
  }

  dynamic function getFriends(): hl.types.ArrayObj {
    if (flags == null) {
      flags = 4;
    }
    // alloc_array@333
    // <none>@334
    // get_friends@42052
    while (get_friends(flags).length > 0) {
      var uid = get_friends(flags)[0];
      0++;
      // fromUID@16088
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  dynamic function hasFriend(flags: other): Bool {
    if (flags == null) {
      flags = 4;
    }
    // has_friend@42054
    return has_friend(user.uid, flags);
  }
}

class steam.Friends {

  static function activateOverlay(overlay: <none>, uid: hl.Bytes) {
    if (overlay == "none") {
    } else {
      // toString@42051
      // toUtf8@11
    }
    // activate_overlay_user@42056
    activate_overlay_user(toString(overlay).toUtf8(), uid);
  }

  static function getFriends(flags: other): hl.types.ArrayObj {
    if (flags == null) {
      flags = 4;
    }
    // alloc_array@333
    // <none>@334
    // get_friends@42052
    while (get_friends(flags).length > 0) {
      var uid = get_friends(flags)[0];
      0++;
      // fromUID@16088
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  static function hasFriend(user: steam.User, flags: other): Bool {
    if (flags == null) {
      flags = 4;
    }
    // has_friend@42054
    return has_friend(user.uid, flags);
  }
}

