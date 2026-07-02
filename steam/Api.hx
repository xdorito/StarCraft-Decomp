// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class steam.$LeaderboardScore extends hl.Class {

  dynamic function __constructor__(score_: <none>, detail_: Int, rank_: Int, _: other) {
    rank_ = if (rank_ == null) {
      -1;
    } else {
      rank_;
    };
    this.leaderboardId = leaderboardId_;
    this.score = score_;
    this.detail = detail_;
    this.rank = rank_;
  }

  dynamic function fromString(): steam.LeaderboardScore {
    // split@7
    var tokens = str.split(",");
    if (tokens.length == 4) {
      if (tokens.length <= 0) {
      }
      if (tokens.length <= 1) {
      }
      if (tokens.length <= 2) {
      }
      if (tokens.length <= 3) {
      }
      return new steam.LeaderboardScore@3258(tokens.array[0], 1, 2, 3);
    }
    return null;
  }
}

class steam.LeaderboardScore {
  var leaderboardId: <none>;
  var score: Int;
  var detail: Int;
  var rank: Int;

  static function __constructor__(leaderboardId_: steam.LeaderboardScore, score_: <none>, detail_: Int, rank_: Int, _: other) {
    rank_ = if (rank_ == null) {
      -1;
    } else {
      rank_;
    };
    this.leaderboardId = leaderboardId_;
    this.score = score_;
    this.detail = detail_;
    this.rank = rank_;
  }

  static function fromString(str: <none>): steam.LeaderboardScore {
    // split@7
    var tokens = str.split(",");
    if (tokens.length == 4) {
      if (tokens.length <= 0) {
      }
      if (tokens.length <= 1) {
      }
      if (tokens.length <= 2) {
      }
      if (tokens.length <= 3) {
      }
      return new steam.LeaderboardScore@3258(tokens.array[0], 1, 2, 3);
    }
    return null;
  }

  function toString(): <none> {
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    return this.leaderboardId + "," + this.score + "," + this.detail + "," + this.rank;
  }

  function __string(): hl.Bytes {
    // toString@16206
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class steam.$Api extends hl.Class {
  var active: Bool;
  var appId: Int;
  var controllers: steam.Controller;
  var whenGamepadTextInputDismissed: Function;
  var whenAchievementStored: Function;
  var whenLeaderboardScoreDownloaded: Function;
  var whenLeaderboardScoreUploaded: Function;
  var onOverlay: Function;
  var globalEvents: haxe.ds.IntMap;
  var authTicketCallbacks: haxe.ds.IntMap;
  var haveGlobalStats: Bool;
  var haveReceivedUserStats: Bool;
  var wantStoreStats: Bool;
  var leaderboardIds: hl.types.ArrayObj;
  var leaderboardOps: haxe.ds.List;

  dynamic function getNumAchievements(): Int {
    if (!steam.$Api.active) {
      return 0;
    }
    return get_num_achievements();
  }

  dynamic function isSteamInBigPictureMode(): Bool {
    if (!steam.$Api.active) {
      return false;
    }
    return is_steam_in_big_picture_mode();
  }

  dynamic function getAchievementDescription(): <none> {
    if (!steam.$Api.active) {
      return null;
    }
    // toUtf8@11
    // toUtf8@11
    // get_achievement_display_attribute@19460
    // fromUTF8@19
    return fromUTF8(get_achievement_display_attribute(id.toUtf8(), "desc".toUtf8()));
  }

  dynamic function getAppInstallDir(): <none> {
    // get_app_install_dir@19469
    var dir = get_app_install_dir(appid);
    if (dir == null) {
      return null;
    }
    // fromUTF8@19
    return fromUTF8(dir);
  }

  dynamic function isAchievementHidden(): Bool {
    if (steam.$Api.active) {
      // toUtf8@11
      // toUtf8@11
      // get_achievement_display_attribute@19460
      // fromUTF8@19
    }
    if (fromUTF8(get_achievement_display_attribute(id.toUtf8(), "hidden".toUtf8())) == "1") {
    }
    return false;
  }

  dynamic function isOverlayEnabled(): Bool {
    if (!steam.$Api.active) {
      return false;
    }
    return is_overlay_enabled();
  }

  dynamic function openOverlay() {
    if (!steam.$Api.active) {
      return;
    }
    // toUtf8@11
    // open_overlay@19476
  }

  dynamic function findLeaderboardIfNecessary() {
    // has@15954
    if (!has(steam.$Api.leaderboardIds, id)) {
      // closure : <none>@19457
      if (id.<none> == null) {
      } else {
        // closure : <none>@19458
      }
      // exists@15955
      if (!exists(steam.$Api.leaderboardOps, id.<none>.<none>)) {
        // add@3043
        steam.$Api.leaderboardOps.add(FIND(id));
      }
    }
  }

  dynamic function setStatFloat(val: Float): Bool {
    if (steam.$Api.active) {
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = id;
      // string@388
      alloc_array([missing expr], 2)[1] = string(val);
      // <none>@334
      // toUtf8@11
      // set_stat_float@19482
      // report@16204
    }
    if (report("setStatFloat", <none>(alloc_array([missing expr], 2)), set_stat_float(id.toUtf8(), val))) {
    }
    return false;
  }

  dynamic function getAuthTicket(): haxe.io.Bytes {
    var size = 0;
    var authTicket = 0;
    // get_auth_ticket@19484
    var ticket = get_auth_ticket(size, authTicket);
    if (size != 0) {
    }
    if (authTicket == 0) {
      return null;
    }
    if (onReady != null) {
      // set@2579
      steam.$Api.authTicketCallbacks.set(authTicket, onReady);
      // closure capture
      <construct0>().0 = authTicket;
      // closure : <none>@19485
      // delay@2867
    }
    return new haxe.io.Bytes@51(ticket, size);
  }

  dynamic function init(): Bool {
    if (steam.$Api.active) {
      return true;
    }
    steam.$Api.appId = appId_;
    steam.$Api.leaderboardIds = new hl.types.ArrayObj@45();
    steam.$Api.leaderboardOps = new haxe.ds.List@325();
    // closure : <none>@19441
    if ((data: other) -> {
      // fromUID@16088
      // onDataUpdated@16086
      fromUID(data.user).onDataUpdated(data.flags);
    } == null) {
    } else {
      // closure : <none>@19442
    }
    // registerGlobalEvent@16167
    registerGlobalEvent(304, (data: other) -> {
      // fromUID@16088
      // onDataUpdated@16086
      fromUID(data.user).onDataUpdated(data.flags);
    }.<none>);
    // closure : <none>@19443
    if ((data: other) -> {
      if (steam.$Api.onOverlay != null) {
        steam.$Api.onOverlay(data.active);
      }
    } == null) {
    } else {
      // closure : <none>@19444
    }
    // registerGlobalEvent@16167
    registerGlobalEvent(331, (data: other) -> {
      if (steam.$Api.onOverlay != null) {
        steam.$Api.onOverlay(data.active);
      }
    }.<none>);
    // closure : <none>@19445
    if ((data: other) -> {
      // get@2580
      var cb = steam.$Api.authTicketCallbacks.get(data.authTicket);
      if (cb != null) {
        if (data.result == 1) {
        }
        cb(false);
        // remove@2582
      }
    } == null) {
    } else {
      // closure : <none>@19446
    }
    // registerGlobalEvent@16167
    registerGlobalEvent(163, (data: other) -> {
      // get@2580
      var cb = steam.$Api.authTicketCallbacks.get(data.authTicket);
      if (cb != null) {
        if (data.result == 1) {
        }
        cb(false);
        // remove@2582
      }
    }.<none>);
    // closure : steamWrap_onEvent@16205
    // closure : onGlobalEvent@16168
    // init@19447
    steam.$Api.active = init((type: Int, success: Bool, data: hl.Bytes) -> {
      data = if (data == null) {
        null;
      } else {
        // fromUTF8@19
        fromUTF8(data);
      };
      // itos@24
      // __alloc__@16
      // __add__@21
      if (success) {
      }
      // __add__@21
      if (data == null) {
      } else {
        // __add__@21
        // __add__@21
      }
      // __add__@21
      steam.$Api.customTrace("[STEAM] Event@" + type + " FAIL" + " (" + data + ")");
      switch (reg9) {
        case 0:
        case 1:
          if (steam.$Api.whenGamepadTextInputDismissed != null) {
            if (success) {
              // getEnteredGamepadTextInput@16224
              steam.$Api.whenGamepadTextInputDismissed(steam.$Api.controllers.getEnteredGamepadTextInput());
            } else {
              steam.$Api.whenGamepadTextInputDismissed(null);
            }
          }
        case 2:
          steam.$Api.haveReceivedUserStats = success;
        case 3:
          steam.$Api.wantStoreStats = !success;
        case 4:
          if (steam.$Api.whenAchievementStored != null) {
            steam.$Api.whenAchievementStored(data);
          }
        case 5:
          if (success) {
            // push@64
          }
          processNextLeaderboardOp();
        case 6:
          if (success) {
            // fromString@16208
            var score = fromString(data);
            if (score != null) {
              if (steam.$Api.whenLeaderboardScoreUploaded != null) {
                steam.$Api.whenLeaderboardScoreUploaded(score);
              }
            }
          }
          processNextLeaderboardOp();
        case 7:
          if (success) {
            // split@7
            var scores = data.split(";");
            while (scores.length > 0) {
              if (scores.length <= 0) {
                score = null;
              }
              score = scores.array[0];
              0++;
              // fromString@16208
              score = fromString(data);
              if (score != null) {
                if (steam.$Api.whenLeaderboardScoreDownloaded != null) {
                  steam.$Api.whenLeaderboardScoreDownloaded(score);
                }
              }
            }
          }
          processNextLeaderboardOp();
        case 8:
          steam.$Api.haveGlobalStats = success;
      }
    }, (event: Int, data: Dynamic) -> {
      // get@2580
      var callb = steam.$Api.globalEvents.get(event);
      if (callb != null) {
        callb(data);
      } else {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // string@388
        // __add__@21
        // __add__@21
        steam.$Api.customTrace("Unhandled global event #" + event + " (" + string(data) + ")");
      }
    });
    if (steam.$Api.active) {
      steam.$Api.controllers = new steam.Controller@3261(steam.$Api.customTrace);
      // closure : sync@16169
      // add@16267
    } else {
      steam.$Api.customTrace("Steam failed to activate");
    }
    return steam.$Api.active;
  }

  dynamic function getCurrentGameLanguage(): <none> {
    var l = get_current_game_language();
    if (l == null) {
      return null;
    }
    // fromUTF8@19
    return fromUTF8(l);
  }

  dynamic function setStatInt(val: Int): Bool {
    if (steam.$Api.active) {
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = id;
      // string@388
      alloc_array([missing expr], 2)[1] = string(val);
      // <none>@334
      // toUtf8@11
      // set_stat_int@19483
      // report@16204
    }
    if (report("setStatInt", <none>(alloc_array([missing expr], 2)), set_stat_int(id.toUtf8(), val))) {
    }
    return false;
  }

  dynamic function getAchievementAPIName(): <none> {
    if (!steam.$Api.active) {
      return null;
    }
    // get_achievement_name@19481
    // fromUTF8@19
    return fromUTF8(get_achievement_name(index));
  }

  dynamic function getAchievement(): Bool {
    if (steam.$Api.active) {
      // toUtf8@11
      // get_achievement@19459
    }
    if (get_achievement(id.toUtf8())) {
    }
    return false;
  }

  dynamic function restartIfNecessary(): Bool {
    // restart_app_if_necessary@19477
    return restart_app_if_necessary(appId);
  }

  dynamic function getAchievementName(): <none> {
    if (!steam.$Api.active) {
      return null;
    }
    // toUtf8@11
    // toUtf8@11
    // get_achievement_display_attribute@19460
    // fromUTF8@19
    return fromUTF8(get_achievement_display_attribute(id.toUtf8(), "name".toUtf8()));
  }

  dynamic function storeStats(): Bool {
    if (steam.$Api.active) {
      // alloc_array@333
      // <none>@334
      // report@16204
    }
    if (report("storeStats", <none>(alloc_array([missing expr], 0)), store_stats())) {
    }
    return false;
  }

  dynamic function getCurrentBetaName(): <none> {
    var l = get_current_beta_name();
    if (l == null) {
      return null;
    }
    // fromUTF8@19
    return fromUTF8(l);
  }

  dynamic function steamWrap_onEvent(success: Bool, data: hl.Bytes) {
    data = if (data == null) {
      null;
    } else {
      // fromUTF8@19
      fromUTF8(data);
    };
    // itos@24
    // __alloc__@16
    // __add__@21
    if (success) {
    }
    // __add__@21
    if (data == null) {
    } else {
      // __add__@21
      // __add__@21
    }
    // __add__@21
    steam.$Api.customTrace("[STEAM] Event@" + type + " FAIL" + " (" + data + ")");
    switch (reg9) {
      case 0:
      case 1:
        if (steam.$Api.whenGamepadTextInputDismissed != null) {
          if (success) {
            // getEnteredGamepadTextInput@16224
            steam.$Api.whenGamepadTextInputDismissed(steam.$Api.controllers.getEnteredGamepadTextInput());
          } else {
            steam.$Api.whenGamepadTextInputDismissed(null);
          }
        }
      case 2:
        steam.$Api.haveReceivedUserStats = success;
      case 3:
        steam.$Api.wantStoreStats = !success;
      case 4:
        if (steam.$Api.whenAchievementStored != null) {
          steam.$Api.whenAchievementStored(data);
        }
      case 5:
        if (success) {
          // push@64
        }
        processNextLeaderboardOp();
      case 6:
        if (success) {
          // fromString@16208
          var score = fromString(data);
          if (score != null) {
            if (steam.$Api.whenLeaderboardScoreUploaded != null) {
              steam.$Api.whenLeaderboardScoreUploaded(score);
            }
          }
        }
        processNextLeaderboardOp();
      case 7:
        if (success) {
          // split@7
          var scores = data.split(";");
          while (scores.length > 0) {
            if (scores.length <= 0) {
              score = null;
            }
            score = scores.array[0];
            0++;
            // fromString@16208
            score = fromString(data);
            if (score != null) {
              if (steam.$Api.whenLeaderboardScoreDownloaded != null) {
                steam.$Api.whenLeaderboardScoreDownloaded(score);
              }
            }
          }
        }
        processNextLeaderboardOp();
      case 8:
        steam.$Api.haveGlobalStats = success;
    }
  }

  dynamic function indicateAchievementProgress(curProgress: Int, maxProgress: Int): Bool {
    if (steam.$Api.active) {
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = id;
      // string@388
      alloc_array([missing expr], 3)[1] = string(curProgress);
      // string@388
      alloc_array([missing expr], 3)[2] = string(maxProgress);
      // <none>@334
      // toUtf8@11
      // indicate_achievement_progress@19466
      // report@16204
    }
    if (report("indicateAchivevementProgress", <none>(alloc_array([missing expr], 3)), indicate_achievement_progress(id.toUtf8(), curProgress, maxProgress))) {
    }
    return false;
  }

  dynamic function registerGlobalEvent(callb: Function) {
    // set@2579
    steam.$Api.globalEvents.set(event, callb);
  }

  dynamic function getStatInt(): Int {
    if (!steam.$Api.active) {
      return 0;
    }
    // toUtf8@11
    // get_stat_int@19464
    var val = get_stat_int(id.toUtf8());
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = id;
    // <none>@334
    if (val != 0) {
    }
    // report@16204
    return val;
  }

  dynamic function report(params: hl.types.ArrayObj, result: Bool): Bool {
    // __add__@21
    // __add__@21
    // join@61
    // __add__@21
    // __add__@21
    if (result) {
    }
    // __add__@21
    var str = "[STEAM] " + func + "(" + params.join(",") + ") " + " FAILED";
    steam.$Api.customTrace(str);
    return result;
  }

  dynamic function clearAchievement(): Bool {
    if (steam.$Api.active) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = id;
      // <none>@334
      // toUtf8@11
      // clear_achievement@19453
      // report@16204
    }
    if (report("clearAchievement", <none>(alloc_array([missing expr], 1)), clear_achievement(id.toUtf8()))) {
    }
    return false;
  }

  dynamic function customTrace() {
    // println@454
    println(str);
  }

  dynamic function shutdown() {
    if (!steam.$Api.active) {
      return;
    }
    shutdown();
  }

  dynamic function processNextLeaderboardOp() {
    // pop@3045
    var op = steam.$Api.leaderboardOps.pop();
    if (op == null) {
      return;
    }
    switch (op.constructorIndex) {
      case 0:
        var id = op.0;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = id;
        // <none>@334
        // toUtf8@11
        // find_leaderboard@19488
        // report@16204
        if (!report("Leaderboard.FIND", <none>(alloc_array([missing expr], 1)), find_leaderboard(id.toUtf8()))) {
          processNextLeaderboardOp();
        }
      case 1:
        var score = op.0;
        // alloc_array@333
        // toString@16206
        alloc_array([missing expr], 1)[0] = score.toString();
        // <none>@334
        // toUtf8@11
        // upload_score@19489
        // report@16204
        if (!report("Leaderboard.UPLOAD", <none>(alloc_array([missing expr], 1)), upload_score(score.leaderboardId.toUtf8(), score.score, score.detail))) {
          processNextLeaderboardOp();
        }
      case 2:
        id = op.0;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = id;
        // <none>@334
        // toUtf8@11
        // download_scores@19490
        // report@16204
        if (!report("Leaderboard.DOWNLOAD", <none>(alloc_array([missing expr], 1)), download_scores(id.toUtf8(), 0, 0))) {
          processNextLeaderboardOp();
        }
    }
  }

  dynamic function uploadLeaderboardScore(): Bool {
    if (!steam.$Api.active) {
      return false;
    }
    var startProcessingNow = if (steam.$Api.leaderboardOps.length == 0) {
      true;
    } else {
      false;
    };
    // findLeaderboardIfNecessary@16172
    findLeaderboardIfNecessary(score.leaderboardId);
    // add@3043
    steam.$Api.leaderboardOps.add(UPLOAD(score));
    if (startProcessingNow) {
      processNextLeaderboardOp();
    }
    return true;
  }

  dynamic function setAchievement(): Bool {
    if (steam.$Api.active) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = id;
      // <none>@334
      // toUtf8@11
      // set_achievement@19479
      // report@16204
    }
    if (report("setAchievement", <none>(alloc_array([missing expr], 1)), set_achievement(id.toUtf8()))) {
    }
    return false;
  }

  dynamic function getStatFloat(): Float {
    if (!steam.$Api.active) {
      return 0;
    }
    // toUtf8@11
    // get_stat_float@19463
    var val = get_stat_float(id.toUtf8());
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = id;
    // <none>@334
    if (val != 0) {
    }
    // report@16204
    return val;
  }

  dynamic function BOverlayNeedsPresent(): Bool {
    if (!steam.$Api.active) {
      return false;
    }
    return boverlay_needs_present();
  }

  dynamic function getEncryptedAppTicket(onReady: Function) {
    var hlb = if (data != null) {
      data.b;
    } else {
      null;
    };
    var len = if (data != null) {
      data.length;
    } else {
      0;
    };
    // closure : <none>@19487
    // request_encrypted_app_ticket@19486
    request_encrypted_app_ticket(hlb, len, onReady.<none>);
  }

  dynamic function getUser(): steam.User {
    if (steam.$Api.active) {
      // fromUID@16088
      return fromUID(get_steam_id());
    }
    return null;
  }

  dynamic function isSteamRunningOnSteamDeck(): Bool {
    if (!steam.$Api.active) {
      return false;
    }
    return is_steam_running_on_steam_deck();
  }

  dynamic function downloadLeaderboardScore(): Bool {
    if (!steam.$Api.active) {
      return false;
    }
    var startProcessingNow = if (steam.$Api.leaderboardOps.length == 0) {
      true;
    } else {
      false;
    };
    // findLeaderboardIfNecessary@16172
    findLeaderboardIfNecessary(id);
    // add@3043
    steam.$Api.leaderboardOps.add(DOWNLOAD(id));
    if (startProcessingNow) {
      processNextLeaderboardOp();
    }
    return true;
  }

  dynamic function onGlobalEvent(data: Dynamic) {
    // get@2580
    var callb = steam.$Api.globalEvents.get(event);
    if (callb != null) {
      callb(data);
    } else {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      // __add__@21
      steam.$Api.customTrace("Unhandled global event #" + event + " (" + string(data) + ")");
    }
  }

  dynamic function isSteamRunning(): Bool {
    if (!steam.$Api.active) {
      return false;
    }
    return is_steam_running();
  }

  dynamic function sync() {
    if (!steam.$Api.active) {
      return;
    }
    run_callbacks();
    if (steam.$Api.wantStoreStats) {
      steam.$Api.wantStoreStats = false;
    }
  }

  dynamic function isDlcInstalled(): Bool {
    if (!steam.$Api.active) {
      return false;
    }
    // is_dlc_installed@19468
    return is_dlc_installed(appid);
  }
}

class steam._Api.$LeaderboardOp extends hl.Enum {

  dynamic function UPLOAD(): other {
    return UPLOAD(reg0);
  }

  dynamic function FIND(): other {
    return FIND(reg0);
  }

  dynamic function DOWNLOAD(): other {
    return DOWNLOAD(reg0);
  }
}

class steam.Api {
  static var active: Bool;
  static var appId: Int;
  static var controllers: steam.Controller;
  static var whenGamepadTextInputDismissed: Function;
  static var whenAchievementStored: Function;
  static var whenLeaderboardScoreDownloaded: Function;
  static var whenLeaderboardScoreUploaded: Function;
  static var onOverlay: Function;
  static var globalEvents: haxe.ds.IntMap;
  static var authTicketCallbacks: haxe.ds.IntMap;
  static var haveGlobalStats: Bool;
  static var haveReceivedUserStats: Bool;
  static var wantStoreStats: Bool;
  static var leaderboardIds: hl.types.ArrayObj;
  static var leaderboardOps: haxe.ds.List;

  static function getNumAchievements(): Int {
    if (!steam.$Api.active) {
      return 0;
    }
    return get_num_achievements();
  }

  static function isSteamInBigPictureMode(): Bool {
    if (!steam.$Api.active) {
      return false;
    }
    return is_steam_in_big_picture_mode();
  }

  static function getAchievementDescription(id: <none>): <none> {
    if (!steam.$Api.active) {
      return null;
    }
    // toUtf8@11
    // toUtf8@11
    // get_achievement_display_attribute@19460
    // fromUTF8@19
    return fromUTF8(get_achievement_display_attribute(id.toUtf8(), "desc".toUtf8()));
  }

  static function getAppInstallDir(appid: Int): <none> {
    // get_app_install_dir@19469
    var dir = get_app_install_dir(appid);
    if (dir == null) {
      return null;
    }
    // fromUTF8@19
    return fromUTF8(dir);
  }

  static function isAchievementHidden(id: <none>): Bool {
    if (steam.$Api.active) {
      // toUtf8@11
      // toUtf8@11
      // get_achievement_display_attribute@19460
      // fromUTF8@19
    }
    if (fromUTF8(get_achievement_display_attribute(id.toUtf8(), "hidden".toUtf8())) == "1") {
    }
    return false;
  }

  static function isOverlayEnabled(): Bool {
    if (!steam.$Api.active) {
      return false;
    }
    return is_overlay_enabled();
  }

  static function openOverlay(url: <none>) {
    if (!steam.$Api.active) {
      return;
    }
    // toUtf8@11
    // open_overlay@19476
  }

  static function findLeaderboardIfNecessary(id: <none>) {
    // has@15954
    if (!has(steam.$Api.leaderboardIds, id)) {
      // closure : <none>@19457
      if (id.<none> == null) {
      } else {
        // closure : <none>@19458
      }
      // exists@15955
      if (!exists(steam.$Api.leaderboardOps, id.<none>.<none>)) {
        // add@3043
        steam.$Api.leaderboardOps.add(FIND(id));
      }
    }
  }

  static function setStatFloat(id: <none>, val: Float): Bool {
    if (steam.$Api.active) {
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = id;
      // string@388
      alloc_array([missing expr], 2)[1] = string(val);
      // <none>@334
      // toUtf8@11
      // set_stat_float@19482
      // report@16204
    }
    if (report("setStatFloat", <none>(alloc_array([missing expr], 2)), set_stat_float(id.toUtf8(), val))) {
    }
    return false;
  }

  static function getAuthTicket(onReady: Function): haxe.io.Bytes {
    var size = 0;
    var authTicket = 0;
    // get_auth_ticket@19484
    var ticket = get_auth_ticket(size, authTicket);
    if (size != 0) {
    }
    if (authTicket == 0) {
      return null;
    }
    if (onReady != null) {
      // set@2579
      steam.$Api.authTicketCallbacks.set(authTicket, onReady);
      // closure capture
      <construct0>().0 = authTicket;
      // closure : <none>@19485
      // delay@2867
    }
    return new haxe.io.Bytes@51(ticket, size);
  }

  static function init(appId_: Int): Bool {
    if (steam.$Api.active) {
      return true;
    }
    steam.$Api.appId = appId_;
    steam.$Api.leaderboardIds = new hl.types.ArrayObj@45();
    steam.$Api.leaderboardOps = new haxe.ds.List@325();
    // closure : <none>@19441
    if ((data: other) -> {
      // fromUID@16088
      // onDataUpdated@16086
      fromUID(data.user).onDataUpdated(data.flags);
    } == null) {
    } else {
      // closure : <none>@19442
    }
    // registerGlobalEvent@16167
    registerGlobalEvent(304, (data: other) -> {
      // fromUID@16088
      // onDataUpdated@16086
      fromUID(data.user).onDataUpdated(data.flags);
    }.<none>);
    // closure : <none>@19443
    if ((data: other) -> {
      if (steam.$Api.onOverlay != null) {
        steam.$Api.onOverlay(data.active);
      }
    } == null) {
    } else {
      // closure : <none>@19444
    }
    // registerGlobalEvent@16167
    registerGlobalEvent(331, (data: other) -> {
      if (steam.$Api.onOverlay != null) {
        steam.$Api.onOverlay(data.active);
      }
    }.<none>);
    // closure : <none>@19445
    if ((data: other) -> {
      // get@2580
      var cb = steam.$Api.authTicketCallbacks.get(data.authTicket);
      if (cb != null) {
        if (data.result == 1) {
        }
        cb(false);
        // remove@2582
      }
    } == null) {
    } else {
      // closure : <none>@19446
    }
    // registerGlobalEvent@16167
    registerGlobalEvent(163, (data: other) -> {
      // get@2580
      var cb = steam.$Api.authTicketCallbacks.get(data.authTicket);
      if (cb != null) {
        if (data.result == 1) {
        }
        cb(false);
        // remove@2582
      }
    }.<none>);
    // closure : steamWrap_onEvent@16205
    // closure : onGlobalEvent@16168
    // init@19447
    steam.$Api.active = init((type: Int, success: Bool, data: hl.Bytes) -> {
      data = if (data == null) {
        null;
      } else {
        // fromUTF8@19
        fromUTF8(data);
      };
      // itos@24
      // __alloc__@16
      // __add__@21
      if (success) {
      }
      // __add__@21
      if (data == null) {
      } else {
        // __add__@21
        // __add__@21
      }
      // __add__@21
      steam.$Api.customTrace("[STEAM] Event@" + type + " FAIL" + " (" + data + ")");
      switch (reg9) {
        case 0:
        case 1:
          if (steam.$Api.whenGamepadTextInputDismissed != null) {
            if (success) {
              // getEnteredGamepadTextInput@16224
              steam.$Api.whenGamepadTextInputDismissed(steam.$Api.controllers.getEnteredGamepadTextInput());
            } else {
              steam.$Api.whenGamepadTextInputDismissed(null);
            }
          }
        case 2:
          steam.$Api.haveReceivedUserStats = success;
        case 3:
          steam.$Api.wantStoreStats = !success;
        case 4:
          if (steam.$Api.whenAchievementStored != null) {
            steam.$Api.whenAchievementStored(data);
          }
        case 5:
          if (success) {
            // push@64
          }
          processNextLeaderboardOp();
        case 6:
          if (success) {
            // fromString@16208
            var score = fromString(data);
            if (score != null) {
              if (steam.$Api.whenLeaderboardScoreUploaded != null) {
                steam.$Api.whenLeaderboardScoreUploaded(score);
              }
            }
          }
          processNextLeaderboardOp();
        case 7:
          if (success) {
            // split@7
            var scores = data.split(";");
            while (scores.length > 0) {
              if (scores.length <= 0) {
                score = null;
              }
              score = scores.array[0];
              0++;
              // fromString@16208
              score = fromString(data);
              if (score != null) {
                if (steam.$Api.whenLeaderboardScoreDownloaded != null) {
                  steam.$Api.whenLeaderboardScoreDownloaded(score);
                }
              }
            }
          }
          processNextLeaderboardOp();
        case 8:
          steam.$Api.haveGlobalStats = success;
      }
    }, (event: Int, data: Dynamic) -> {
      // get@2580
      var callb = steam.$Api.globalEvents.get(event);
      if (callb != null) {
        callb(data);
      } else {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // string@388
        // __add__@21
        // __add__@21
        steam.$Api.customTrace("Unhandled global event #" + event + " (" + string(data) + ")");
      }
    });
    if (steam.$Api.active) {
      steam.$Api.controllers = new steam.Controller@3261(steam.$Api.customTrace);
      // closure : sync@16169
      // add@16267
    } else {
      steam.$Api.customTrace("Steam failed to activate");
    }
    return steam.$Api.active;
  }

  static function getCurrentGameLanguage(): <none> {
    var l = get_current_game_language();
    if (l == null) {
      return null;
    }
    // fromUTF8@19
    return fromUTF8(l);
  }

  static function setStatInt(id: <none>, val: Int): Bool {
    if (steam.$Api.active) {
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = id;
      // string@388
      alloc_array([missing expr], 2)[1] = string(val);
      // <none>@334
      // toUtf8@11
      // set_stat_int@19483
      // report@16204
    }
    if (report("setStatInt", <none>(alloc_array([missing expr], 2)), set_stat_int(id.toUtf8(), val))) {
    }
    return false;
  }

  static function getAchievementAPIName(index: Int): <none> {
    if (!steam.$Api.active) {
      return null;
    }
    // get_achievement_name@19481
    // fromUTF8@19
    return fromUTF8(get_achievement_name(index));
  }

  static function getAchievement(id: <none>): Bool {
    if (steam.$Api.active) {
      // toUtf8@11
      // get_achievement@19459
    }
    if (get_achievement(id.toUtf8())) {
    }
    return false;
  }

  static function restartIfNecessary(appId: Int): Bool {
    // restart_app_if_necessary@19477
    return restart_app_if_necessary(appId);
  }

  static function getAchievementName(id: <none>): <none> {
    if (!steam.$Api.active) {
      return null;
    }
    // toUtf8@11
    // toUtf8@11
    // get_achievement_display_attribute@19460
    // fromUTF8@19
    return fromUTF8(get_achievement_display_attribute(id.toUtf8(), "name".toUtf8()));
  }

  static function storeStats(): Bool {
    if (steam.$Api.active) {
      // alloc_array@333
      // <none>@334
      // report@16204
    }
    if (report("storeStats", <none>(alloc_array([missing expr], 0)), store_stats())) {
    }
    return false;
  }

  static function getCurrentBetaName(): <none> {
    var l = get_current_beta_name();
    if (l == null) {
      return null;
    }
    // fromUTF8@19
    return fromUTF8(l);
  }

  static function steamWrap_onEvent(type: Int, success: Bool, data: hl.Bytes) {
    data = if (data == null) {
      null;
    } else {
      // fromUTF8@19
      fromUTF8(data);
    };
    // itos@24
    // __alloc__@16
    // __add__@21
    if (success) {
    }
    // __add__@21
    if (data == null) {
    } else {
      // __add__@21
      // __add__@21
    }
    // __add__@21
    steam.$Api.customTrace("[STEAM] Event@" + type + " FAIL" + " (" + data + ")");
    switch (reg9) {
      case 0:
      case 1:
        if (steam.$Api.whenGamepadTextInputDismissed != null) {
          if (success) {
            // getEnteredGamepadTextInput@16224
            steam.$Api.whenGamepadTextInputDismissed(steam.$Api.controllers.getEnteredGamepadTextInput());
          } else {
            steam.$Api.whenGamepadTextInputDismissed(null);
          }
        }
      case 2:
        steam.$Api.haveReceivedUserStats = success;
      case 3:
        steam.$Api.wantStoreStats = !success;
      case 4:
        if (steam.$Api.whenAchievementStored != null) {
          steam.$Api.whenAchievementStored(data);
        }
      case 5:
        if (success) {
          // push@64
        }
        processNextLeaderboardOp();
      case 6:
        if (success) {
          // fromString@16208
          var score = fromString(data);
          if (score != null) {
            if (steam.$Api.whenLeaderboardScoreUploaded != null) {
              steam.$Api.whenLeaderboardScoreUploaded(score);
            }
          }
        }
        processNextLeaderboardOp();
      case 7:
        if (success) {
          // split@7
          var scores = data.split(";");
          while (scores.length > 0) {
            if (scores.length <= 0) {
              score = null;
            }
            score = scores.array[0];
            0++;
            // fromString@16208
            score = fromString(data);
            if (score != null) {
              if (steam.$Api.whenLeaderboardScoreDownloaded != null) {
                steam.$Api.whenLeaderboardScoreDownloaded(score);
              }
            }
          }
        }
        processNextLeaderboardOp();
      case 8:
        steam.$Api.haveGlobalStats = success;
    }
  }

  static function indicateAchievementProgress(id: <none>, curProgress: Int, maxProgress: Int): Bool {
    if (steam.$Api.active) {
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = id;
      // string@388
      alloc_array([missing expr], 3)[1] = string(curProgress);
      // string@388
      alloc_array([missing expr], 3)[2] = string(maxProgress);
      // <none>@334
      // toUtf8@11
      // indicate_achievement_progress@19466
      // report@16204
    }
    if (report("indicateAchivevementProgress", <none>(alloc_array([missing expr], 3)), indicate_achievement_progress(id.toUtf8(), curProgress, maxProgress))) {
    }
    return false;
  }

  static function registerGlobalEvent(event: Int, callb: Function) {
    // set@2579
    steam.$Api.globalEvents.set(event, callb);
  }

  static function getStatInt(id: <none>): Int {
    if (!steam.$Api.active) {
      return 0;
    }
    // toUtf8@11
    // get_stat_int@19464
    var val = get_stat_int(id.toUtf8());
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = id;
    // <none>@334
    if (val != 0) {
    }
    // report@16204
    return val;
  }

  static function report(func: <none>, params: hl.types.ArrayObj, result: Bool): Bool {
    // __add__@21
    // __add__@21
    // join@61
    // __add__@21
    // __add__@21
    if (result) {
    }
    // __add__@21
    var str = "[STEAM] " + func + "(" + params.join(",") + ") " + " FAILED";
    steam.$Api.customTrace(str);
    return result;
  }

  static function clearAchievement(id: <none>): Bool {
    if (steam.$Api.active) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = id;
      // <none>@334
      // toUtf8@11
      // clear_achievement@19453
      // report@16204
    }
    if (report("clearAchievement", <none>(alloc_array([missing expr], 1)), clear_achievement(id.toUtf8()))) {
    }
    return false;
  }

  static function customTrace(str: <none>) {
    // println@454
    println(str);
  }

  static function shutdown() {
    if (!steam.$Api.active) {
      return;
    }
    shutdown();
  }

  static function processNextLeaderboardOp() {
    // pop@3045
    var op = steam.$Api.leaderboardOps.pop();
    if (op == null) {
      return;
    }
    switch (op.constructorIndex) {
      case 0:
        var id = op.0;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = id;
        // <none>@334
        // toUtf8@11
        // find_leaderboard@19488
        // report@16204
        if (!report("Leaderboard.FIND", <none>(alloc_array([missing expr], 1)), find_leaderboard(id.toUtf8()))) {
          processNextLeaderboardOp();
        }
      case 1:
        var score = op.0;
        // alloc_array@333
        // toString@16206
        alloc_array([missing expr], 1)[0] = score.toString();
        // <none>@334
        // toUtf8@11
        // upload_score@19489
        // report@16204
        if (!report("Leaderboard.UPLOAD", <none>(alloc_array([missing expr], 1)), upload_score(score.leaderboardId.toUtf8(), score.score, score.detail))) {
          processNextLeaderboardOp();
        }
      case 2:
        id = op.0;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = id;
        // <none>@334
        // toUtf8@11
        // download_scores@19490
        // report@16204
        if (!report("Leaderboard.DOWNLOAD", <none>(alloc_array([missing expr], 1)), download_scores(id.toUtf8(), 0, 0))) {
          processNextLeaderboardOp();
        }
    }
  }

  static function uploadLeaderboardScore(score: steam.LeaderboardScore): Bool {
    if (!steam.$Api.active) {
      return false;
    }
    var startProcessingNow = if (steam.$Api.leaderboardOps.length == 0) {
      true;
    } else {
      false;
    };
    // findLeaderboardIfNecessary@16172
    findLeaderboardIfNecessary(score.leaderboardId);
    // add@3043
    steam.$Api.leaderboardOps.add(UPLOAD(score));
    if (startProcessingNow) {
      processNextLeaderboardOp();
    }
    return true;
  }

  static function setAchievement(id: <none>): Bool {
    if (steam.$Api.active) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = id;
      // <none>@334
      // toUtf8@11
      // set_achievement@19479
      // report@16204
    }
    if (report("setAchievement", <none>(alloc_array([missing expr], 1)), set_achievement(id.toUtf8()))) {
    }
    return false;
  }

  static function getStatFloat(id: <none>): Float {
    if (!steam.$Api.active) {
      return 0;
    }
    // toUtf8@11
    // get_stat_float@19463
    var val = get_stat_float(id.toUtf8());
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = id;
    // <none>@334
    if (val != 0) {
    }
    // report@16204
    return val;
  }

  static function BOverlayNeedsPresent(): Bool {
    if (!steam.$Api.active) {
      return false;
    }
    return boverlay_needs_present();
  }

  static function getEncryptedAppTicket(data: haxe.io.Bytes, onReady: Function) {
    var hlb = if (data != null) {
      data.b;
    } else {
      null;
    };
    var len = if (data != null) {
      data.length;
    } else {
      0;
    };
    // closure : <none>@19487
    // request_encrypted_app_ticket@19486
    request_encrypted_app_ticket(hlb, len, onReady.<none>);
  }

  static function getUser(): steam.User {
    if (steam.$Api.active) {
      // fromUID@16088
      return fromUID(get_steam_id());
    }
    return null;
  }

  static function isSteamRunningOnSteamDeck(): Bool {
    if (!steam.$Api.active) {
      return false;
    }
    return is_steam_running_on_steam_deck();
  }

  static function downloadLeaderboardScore(id: <none>): Bool {
    if (!steam.$Api.active) {
      return false;
    }
    var startProcessingNow = if (steam.$Api.leaderboardOps.length == 0) {
      true;
    } else {
      false;
    };
    // findLeaderboardIfNecessary@16172
    findLeaderboardIfNecessary(id);
    // add@3043
    steam.$Api.leaderboardOps.add(DOWNLOAD(id));
    if (startProcessingNow) {
      processNextLeaderboardOp();
    }
    return true;
  }

  static function onGlobalEvent(event: Int, data: Dynamic) {
    // get@2580
    var callb = steam.$Api.globalEvents.get(event);
    if (callb != null) {
      callb(data);
    } else {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      // __add__@21
      steam.$Api.customTrace("Unhandled global event #" + event + " (" + string(data) + ")");
    }
  }

  static function isSteamRunning(): Bool {
    if (!steam.$Api.active) {
      return false;
    }
    return is_steam_running();
  }

  static function sync() {
    if (!steam.$Api.active) {
      return;
    }
    run_callbacks();
    if (steam.$Api.wantStoreStats) {
      steam.$Api.wantStoreStats = false;
    }
  }

  static function isDlcInstalled(appid: Int): Bool {
    if (!steam.$Api.active) {
      return false;
    }
    // is_dlc_installed@19468
    return is_dlc_installed(appid);
  }
}

static function <none>(data: other) {
  // fromUID@16088
  // onDataUpdated@16086
  fromUID(data.user).onDataUpdated(data.flags);
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(data: other) {
  if (steam.$Api.onOverlay != null) {
    steam.$Api.onOverlay(data.active);
  }
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(data: other) {
  // get@2580
  var cb = steam.$Api.authTicketCallbacks.get(data.authTicket);
  if (cb != null) {
    if (data.result == 1) {
    }
    cb(false);
    // remove@2582
  }
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(op: <none>, _: other): Bool {
  // type_enum_eq@16377
  return type_enum_eq(reg1, FIND(op));
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(_: other) {
  // get@2580
  var cb = steam.$Api.authTicketCallbacks.get(reg0.0);
  if (cb != null) {
    cb(false);
    // remove@2582
  }
}

static function <none>(rd: Function, rds: hl.Bytes, _: Int) {
  if (rd == null) {
    return;
  }
  var d = if (rds != null) {
    new haxe.io.Bytes@51(rds, reg2);
  } else {
    null;
  };
  rd(d);
}

