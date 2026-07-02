// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.$Analytics extends hl.Class {
  var bearer: <none>;

  dynamic function sendFeedback(feedback: <none>, callback: Function) {
    if (!init()) {
      return;
    }
    // sendFeedback@37044
    sendFeedback(type, feedback, null, null, callback);
  }

  dynamic function sendQuestStep(missionKind: <none>, eventKind: <none>) {
    if (!init()) {
      return;
    }
    // get_playTime@6896
    // sendEventStep@37043
    sendEventStep(missionKind, eventKind, player.get_playTime(), player.uid, null);
  }

  dynamic function get_enabled(): Bool {
    return $Main.PREFS.analytics;
  }

  dynamic function sendCredits(amount: Float, reason: other) {
    if (!init()) {
      return;
    }
    switch (reason.constructorIndex) {
      default:
        var param = null;
      case 0:
        var it = reason.0;
        param = it.kind;
      case 1:
        it = reason.0;
        param = it.kind;
      case 2:
        var kind = reason.0;
        param = kind;
      case 3:
        kind = reason.0;
        param = kind;
      case 4:
        kind = reason.0;
        param = kind;
    }
    if (corpo.singlePlayer != null) {
    } else {
      // string@388
    }
    // enumConstructor@16378
    // sendCustomEvent@37045
    sendCustomEvent("CREDITS", {amount: amount, credits: corpo.__credits / 100 + corpo.__credits % 100 / 100, ownerId: string(corpo.__uid), reason: enumConstructor(reason), reasonParam: param}, null);
  }

  dynamic function sendQuestEnd(missionKind: <none>) {
    if (!init()) {
      return;
    }
    // get_playTime@6896
    // sendEventEnd@37042
    sendEventEnd(missionKind, player.get_playTime(), player.uid, null);
  }

  dynamic function sendQuestStart(missionKind: <none>) {
    if (!init()) {
      return;
    }
    // get_playTime@6896
    // sendEventStart@37041
    sendEventStart(missionKind, player.get_playTime(), player.uid, null);
  }

  dynamic function init(): Bool {
    if ($Main.PREFS.analytics) {
      if ($Const.ANALYTICS_ENDPOINT != null) {
        // init@37029
        init($Const.ANALYTICS_ENDPOINT, lib.$Analytics.bearer);
        // closure : <none>@37049
        shiro.online.$ShiroAnalytics.onError = (error: Dynamic, callback: Function) -> {
          // __add__@21
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 101;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace("[ERROR] " + error);
          if (null != null) {
          }
          if (null != null) {
          }
          // toString@14286
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 102;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace(toString(callStack()));
          shiro.online.$Log.maxErrorCount = 10;
          if (null == null) {
          }
          // fillExtra@14389
          fillExtra(new dynobj@10325());
          // aggregate@14390
          aggregate("stats.errors.sum", 1);
          // logError@14303
          logError("spacecraft", getVersion(), error, false, new dynobj@10325(), null, null);
          if (callback != null) {
            callback();
          }
        };
        return true;
      }
    }
    return false;
  }

  dynamic function sendSession(sendEnd: other, callback: Function) {
    sendEnd = if (sendEnd == null) {
      false;
    } else {
      sendEnd;
    };
    if (!init()) {
      if (callback != null) {
        callback();
      }
      return;
    }
    if (!sendEnd) {
      // get_playTime@6896
      // sendSessionStart@37038
      sendSessionStart(player.get_playTime(), player.uid, callback);
    } else {
      // get_playTime@6896
      // sendSessionEnd@37040
      sendSessionEnd(player.get_playTime(), player.uid, callback);
    }
  }
}

static function <none>(error: Dynamic, callback: Function) {
  // __add__@21
  new dynobj@10325()["fileName"] = "src/lib/Error.hx";
  new dynobj@10325()["lineNumber"] = 101;
  new dynobj@10325()["className"] = "lib.Error";
  new dynobj@10325()["methodName"] = "logError";
  trace("[ERROR] " + error);
  if (null != null) {
  }
  if (null != null) {
  }
  // toString@14286
  new dynobj@10325()["fileName"] = "src/lib/Error.hx";
  new dynobj@10325()["lineNumber"] = 102;
  new dynobj@10325()["className"] = "lib.Error";
  new dynobj@10325()["methodName"] = "logError";
  trace(toString(callStack()));
  shiro.online.$Log.maxErrorCount = 10;
  if (null == null) {
  }
  // fillExtra@14389
  fillExtra(new dynobj@10325());
  // aggregate@14390
  aggregate("stats.errors.sum", 1);
  // logError@14303
  logError("spacecraft", getVersion(), error, false, new dynobj@10325(), null, null);
  if (callback != null) {
    callback();
  }
}

