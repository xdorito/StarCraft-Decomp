// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.online.$ShiroAnalytics extends hl.Class {
  var bearer: <none>;
  var url: <none>;
  var isInit: Bool;
  var sessionStart: other;

  dynamic function sendEvent(params: Dynamic, callback: Function) {
    if (!shiro.online.$ShiroAnalytics.isInit) {
      if (callback != null) {
        callback();
      }
      return;
    }
    // closure : httpJson@37047
    if ((parameters: other) -> {
      var http = new sys.Http@3929(parameters.url);
      // print@16673
      var json = print(parameters.structure, null, null);
      // ofString@368
      var post = ofString(json, null);
      // setPostBytes@19375
      http.setPostBytes(post);
      // addHeader@19374
      http.addHeader("Authorization", shiro.online.$ShiroAnalytics.bearer);
      // addHeader@19374
      http.addHeader("Content-Type", "application/json");
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var bytes = <none>(alloc_array([missing expr], 1));
      // closure : <none>@41296
      http.onBytes = bytes.<none>;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      // alloc@626
      var error = alloc(<none>(alloc_array([missing expr], 1)), true);
      // closure capture
      <construct0>().0 = http;
      // closure capture
      <construct0>().1 = error;
      // closure : <none>@41297
      http.onError = (received: other, _: <none>) -> {
        // __add__@21
        received.1.allowReinterpret(0, "" + reg1);
        // get_responseData@19382
        var response = received.0.get_responseData();
        if (response != null) {
          // string@388
          // __add__@21
          // __add__@21
          // __add__@21
          received.1.allowReinterpret(0, "" + string(received.1.array(0)) + " // " + response);
        }
      };
      // request@19384
      http.request(true);
      if (error.array(0) != null) {
        // string@388
        // __add__@21
        // __add__@21
        var msg = "ERROR=(" + string(error.array(0)) + ")";
        if (bytes.length <= 0) {
        }
        if (bytes.array[0] != null) {
          if (bytes.length <= 0) {
          }
          // toString@365
          // __add__@21
          // __add__@21
          // __add__@21
          msg = msg + "
PAYLOAD=(" + bytes.array[0].toString() + ")";
        }
        // thrown@23
        throw thrown(msg)
      }
      if (bytes.length <= 0) {
      }
      return bytes.array[0];
    } == null) {
    } else {
      // closure : <none>@41293
    }
    // __add__@21
    // __add__@21
    // closure : <none>@41294
    if (callback.<none> == null) {
    } else {
      // closure : <none>@19397
    }
    // closure : <none>@41295
    // run@19225
    run((parameters: other) -> {
      var http = new sys.Http@3929(parameters.url);
      // print@16673
      var json = print(parameters.structure, null, null);
      // ofString@368
      var post = ofString(json, null);
      // setPostBytes@19375
      http.setPostBytes(post);
      // addHeader@19374
      http.addHeader("Authorization", shiro.online.$ShiroAnalytics.bearer);
      // addHeader@19374
      http.addHeader("Content-Type", "application/json");
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var bytes = <none>(alloc_array([missing expr], 1));
      // closure : <none>@41296
      http.onBytes = bytes.<none>;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      // alloc@626
      var error = alloc(<none>(alloc_array([missing expr], 1)), true);
      // closure capture
      <construct0>().0 = http;
      // closure capture
      <construct0>().1 = error;
      // closure : <none>@41297
      http.onError = (received: other, _: <none>) -> {
        // __add__@21
        received.1.allowReinterpret(0, "" + reg1);
        // get_responseData@19382
        var response = received.0.get_responseData();
        if (response != null) {
          // string@388
          // __add__@21
          // __add__@21
          // __add__@21
          received.1.allowReinterpret(0, "" + string(received.1.array(0)) + " // " + response);
        }
      };
      // request@19384
      http.request(true);
      if (error.array(0) != null) {
        // string@388
        // __add__@21
        // __add__@21
        var msg = "ERROR=(" + string(error.array(0)) + ")";
        if (bytes.length <= 0) {
        }
        if (bytes.array[0] != null) {
          if (bytes.length <= 0) {
          }
          // toString@365
          // __add__@21
          // __add__@21
          // __add__@21
          msg = msg + "
PAYLOAD=(" + bytes.array[0].toString() + ")";
        }
        // thrown@23
        throw thrown(msg)
      }
      if (bytes.length <= 0) {
      }
      return bytes.array[0];
    }.<none>, {structure: params, url: shiro.online.$ShiroAnalytics.url + "/" + endpoint}, callback.<none>.<none>, callback.<none>);
  }

  dynamic function getUserName(): <none> {
    if (getUser() != null) {
    }
    if (null != null) {
      return null;
    }
    // toString@10
    return localhost().toString();
  }

  dynamic function sendSessionEnd(userId: <none>, callback: Function) {
    if (userId != null) {
    } else {
      if (getUser() != null) {
      }
      if (null != null) {
      }
      if (null != null) {
      } else {
        // toString@10
      }
    }
    // sendEvent@37046
    sendEvent("sendSession", {END_DATE: sys_time(), PLAY_TIME: playTime, START_DATE: shiro.online.$ShiroAnalytics.sessionStart, USER_ID: localhost().toString()}, callback);
  }

  dynamic function sendEventStep(stepId: <none>, playTime: Float, userId: <none>, callback: Function) {
    if (userId != null) {
    } else {
      if (getUser() != null) {
      }
      if (null != null) {
      }
      if (null != null) {
      } else {
        // toString@10
      }
    }
    // sendEvent@37046
    sendEvent("sendGameEventStep", {END_DATE: sys_time(), EVENT_ID: eventId, PLAY_TIME: playTime, STEP_ID: stepId, USER_ID: localhost().toString()}, callback);
  }

  dynamic function onError(callback: Function) {
    // string@388
    // __add__@21
    // println@454
    println("[ANALYTICS] Failed to send event : " + string(error));
    if (callback != null) {
      callback();
    }
  }

  dynamic function getUserId(): <none> {
    if (getUser() != null) {
    }
    if (null != null) {
    }
    if (null != null) {
      return null;
    }
    // toString@10
    return localhost().toString();
  }

  dynamic function sendSessionStart(userId: <none>, callback: Function) {
    shiro.online.$ShiroAnalytics.sessionStart = sys_time();
    if (userId != null) {
    } else {
      if (getUser() != null) {
      }
      if (null != null) {
      }
      if (null != null) {
      } else {
        // toString@10
      }
    }
    // sendEvent@37046
    sendEvent("sendSession", {END_DATE: null, PLAY_TIME: playTime, START_DATE: shiro.online.$ShiroAnalytics.sessionStart, USER_ID: localhost().toString()}, callback);
  }

  dynamic function httpJson(): haxe.io.Bytes {
    var http = new sys.Http@3929(parameters.url);
    // print@16673
    var json = print(parameters.structure, null, null);
    // ofString@368
    var post = ofString(json, null);
    // setPostBytes@19375
    http.setPostBytes(post);
    // addHeader@19374
    http.addHeader("Authorization", shiro.online.$ShiroAnalytics.bearer);
    // addHeader@19374
    http.addHeader("Content-Type", "application/json");
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var bytes = <none>(alloc_array([missing expr], 1));
    // closure : <none>@41296
    http.onBytes = bytes.<none>;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    // alloc@626
    var error = alloc(<none>(alloc_array([missing expr], 1)), true);
    // closure capture
    <construct0>().0 = http;
    // closure capture
    <construct0>().1 = error;
    // closure : <none>@41297
    http.onError = (received: other, _: <none>) -> {
      // __add__@21
      received.1.allowReinterpret(0, "" + reg1);
      // get_responseData@19382
      var response = received.0.get_responseData();
      if (response != null) {
        // string@388
        // __add__@21
        // __add__@21
        // __add__@21
        received.1.allowReinterpret(0, "" + string(received.1.array(0)) + " // " + response);
      }
    };
    // request@19384
    http.request(true);
    if (error.array(0) != null) {
      // string@388
      // __add__@21
      // __add__@21
      var msg = "ERROR=(" + string(error.array(0)) + ")";
      if (bytes.length <= 0) {
      }
      if (bytes.array[0] != null) {
        if (bytes.length <= 0) {
        }
        // toString@365
        // __add__@21
        // __add__@21
        // __add__@21
        msg = msg + "
PAYLOAD=(" + bytes.array[0].toString() + ")";
      }
      // thrown@23
      throw thrown(msg)
    }
    if (bytes.length <= 0) {
    }
    return bytes.array[0];
  }

  dynamic function sendSessionKeepAlive(userId: <none>, callback: Function) {
    // sendSessionEnd@37040
    sendSessionEnd(playTime, userId, callback);
  }

  dynamic function sendEventStart(playTime: Float, userId: <none>, callback: Function) {
    if (userId != null) {
    } else {
      if (getUser() != null) {
      }
      if (null != null) {
      }
      if (null != null) {
      } else {
        // toString@10
      }
    }
    // sendEvent@37046
    sendEvent("sendGameEvent", {EVENT_ID: eventId, PLAY_TIME: playTime, START_DATE: sys_time(), USER_ID: localhost().toString()}, callback);
  }

  dynamic function sendFeedback(feedback: <none>, userId: <none>, version: <none>, callback: Function) {
    if (userId != null) {
    } else {
      if (getUser() != null) {
      }
      if (null != null) {
      }
      if (null != null) {
      } else {
        // toString@10
      }
    }
    if (getUser() != null) {
    }
    if (null != null) {
    } else {
      // toString@10
    }
    // sendEvent@37046
    sendEvent("sendFeedback", {FEEDBACK: feedback, REVISION: version, TYPE: type, USER_ID: localhost().toString(), USER_NAME: localhost().toString()}, callback);
  }

  dynamic function sendCustomEvent(cols: Dynamic, callback: Function) {
    // sendEvent@37046
    sendEvent("sendCustomEvent", {cols: cols, event: event}, callback);
  }

  dynamic function init(bearer: <none>) {
    shiro.online.$ShiroAnalytics.bearer = bearer;
    shiro.online.$ShiroAnalytics.url = url;
    shiro.online.$ShiroAnalytics.sessionStart = null;
    shiro.online.$ShiroAnalytics.isInit = true;
  }

  dynamic function sendEventEnd(playTime: Float, userId: <none>, callback: Function) {
    if (userId != null) {
    } else {
      if (getUser() != null) {
      }
      if (null != null) {
      }
      if (null != null) {
      } else {
        // toString@10
      }
    }
    // sendEvent@37046
    sendEvent("sendGameEvent", {END_DATE: sys_time(), EVENT_ID: eventId, PLAY_TIME: playTime, USER_ID: localhost().toString()}, callback);
  }
}

class shiro.online.ShiroAnalytics {
  static var bearer: <none>;
  static var url: <none>;
  static var isInit: Bool;
  static var sessionStart: other;

  static function sendEvent(endpoint: <none>, params: Dynamic, callback: Function) {
    if (!shiro.online.$ShiroAnalytics.isInit) {
      if (callback != null) {
        callback();
      }
      return;
    }
    // closure : httpJson@37047
    if ((parameters: other) -> {
      var http = new sys.Http@3929(parameters.url);
      // print@16673
      var json = print(parameters.structure, null, null);
      // ofString@368
      var post = ofString(json, null);
      // setPostBytes@19375
      http.setPostBytes(post);
      // addHeader@19374
      http.addHeader("Authorization", shiro.online.$ShiroAnalytics.bearer);
      // addHeader@19374
      http.addHeader("Content-Type", "application/json");
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var bytes = <none>(alloc_array([missing expr], 1));
      // closure : <none>@41296
      http.onBytes = bytes.<none>;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      // alloc@626
      var error = alloc(<none>(alloc_array([missing expr], 1)), true);
      // closure capture
      <construct0>().0 = http;
      // closure capture
      <construct0>().1 = error;
      // closure : <none>@41297
      http.onError = (received: other, _: <none>) -> {
        // __add__@21
        received.1.allowReinterpret(0, "" + reg1);
        // get_responseData@19382
        var response = received.0.get_responseData();
        if (response != null) {
          // string@388
          // __add__@21
          // __add__@21
          // __add__@21
          received.1.allowReinterpret(0, "" + string(received.1.array(0)) + " // " + response);
        }
      };
      // request@19384
      http.request(true);
      if (error.array(0) != null) {
        // string@388
        // __add__@21
        // __add__@21
        var msg = "ERROR=(" + string(error.array(0)) + ")";
        if (bytes.length <= 0) {
        }
        if (bytes.array[0] != null) {
          if (bytes.length <= 0) {
          }
          // toString@365
          // __add__@21
          // __add__@21
          // __add__@21
          msg = msg + "
PAYLOAD=(" + bytes.array[0].toString() + ")";
        }
        // thrown@23
        throw thrown(msg)
      }
      if (bytes.length <= 0) {
      }
      return bytes.array[0];
    } == null) {
    } else {
      // closure : <none>@41293
    }
    // __add__@21
    // __add__@21
    // closure : <none>@41294
    if (callback.<none> == null) {
    } else {
      // closure : <none>@19397
    }
    // closure : <none>@41295
    // run@19225
    run((parameters: other) -> {
      var http = new sys.Http@3929(parameters.url);
      // print@16673
      var json = print(parameters.structure, null, null);
      // ofString@368
      var post = ofString(json, null);
      // setPostBytes@19375
      http.setPostBytes(post);
      // addHeader@19374
      http.addHeader("Authorization", shiro.online.$ShiroAnalytics.bearer);
      // addHeader@19374
      http.addHeader("Content-Type", "application/json");
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var bytes = <none>(alloc_array([missing expr], 1));
      // closure : <none>@41296
      http.onBytes = bytes.<none>;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      // alloc@626
      var error = alloc(<none>(alloc_array([missing expr], 1)), true);
      // closure capture
      <construct0>().0 = http;
      // closure capture
      <construct0>().1 = error;
      // closure : <none>@41297
      http.onError = (received: other, _: <none>) -> {
        // __add__@21
        received.1.allowReinterpret(0, "" + reg1);
        // get_responseData@19382
        var response = received.0.get_responseData();
        if (response != null) {
          // string@388
          // __add__@21
          // __add__@21
          // __add__@21
          received.1.allowReinterpret(0, "" + string(received.1.array(0)) + " // " + response);
        }
      };
      // request@19384
      http.request(true);
      if (error.array(0) != null) {
        // string@388
        // __add__@21
        // __add__@21
        var msg = "ERROR=(" + string(error.array(0)) + ")";
        if (bytes.length <= 0) {
        }
        if (bytes.array[0] != null) {
          if (bytes.length <= 0) {
          }
          // toString@365
          // __add__@21
          // __add__@21
          // __add__@21
          msg = msg + "
PAYLOAD=(" + bytes.array[0].toString() + ")";
        }
        // thrown@23
        throw thrown(msg)
      }
      if (bytes.length <= 0) {
      }
      return bytes.array[0];
    }.<none>, {structure: params, url: shiro.online.$ShiroAnalytics.url + "/" + endpoint}, callback.<none>.<none>, callback.<none>);
  }

  static function getUserName(): <none> {
    if (getUser() != null) {
    }
    if (null != null) {
      return null;
    }
    // toString@10
    return localhost().toString();
  }

  static function sendSessionEnd(playTime: Float, userId: <none>, callback: Function) {
    if (userId != null) {
    } else {
      if (getUser() != null) {
      }
      if (null != null) {
      }
      if (null != null) {
      } else {
        // toString@10
      }
    }
    // sendEvent@37046
    sendEvent("sendSession", {END_DATE: sys_time(), PLAY_TIME: playTime, START_DATE: shiro.online.$ShiroAnalytics.sessionStart, USER_ID: localhost().toString()}, callback);
  }

  static function sendEventStep(eventId: <none>, stepId: <none>, playTime: Float, userId: <none>, callback: Function) {
    if (userId != null) {
    } else {
      if (getUser() != null) {
      }
      if (null != null) {
      }
      if (null != null) {
      } else {
        // toString@10
      }
    }
    // sendEvent@37046
    sendEvent("sendGameEventStep", {END_DATE: sys_time(), EVENT_ID: eventId, PLAY_TIME: playTime, STEP_ID: stepId, USER_ID: localhost().toString()}, callback);
  }

  static function onError(error: Dynamic, callback: Function) {
    // string@388
    // __add__@21
    // println@454
    println("[ANALYTICS] Failed to send event : " + string(error));
    if (callback != null) {
      callback();
    }
  }

  static function getUserId(): <none> {
    if (getUser() != null) {
    }
    if (null != null) {
    }
    if (null != null) {
      return null;
    }
    // toString@10
    return localhost().toString();
  }

  static function sendSessionStart(playTime: Float, userId: <none>, callback: Function) {
    shiro.online.$ShiroAnalytics.sessionStart = sys_time();
    if (userId != null) {
    } else {
      if (getUser() != null) {
      }
      if (null != null) {
      }
      if (null != null) {
      } else {
        // toString@10
      }
    }
    // sendEvent@37046
    sendEvent("sendSession", {END_DATE: null, PLAY_TIME: playTime, START_DATE: shiro.online.$ShiroAnalytics.sessionStart, USER_ID: localhost().toString()}, callback);
  }

  static function httpJson(parameters: other): haxe.io.Bytes {
    var http = new sys.Http@3929(parameters.url);
    // print@16673
    var json = print(parameters.structure, null, null);
    // ofString@368
    var post = ofString(json, null);
    // setPostBytes@19375
    http.setPostBytes(post);
    // addHeader@19374
    http.addHeader("Authorization", shiro.online.$ShiroAnalytics.bearer);
    // addHeader@19374
    http.addHeader("Content-Type", "application/json");
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var bytes = <none>(alloc_array([missing expr], 1));
    // closure : <none>@41296
    http.onBytes = bytes.<none>;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    // alloc@626
    var error = alloc(<none>(alloc_array([missing expr], 1)), true);
    // closure capture
    <construct0>().0 = http;
    // closure capture
    <construct0>().1 = error;
    // closure : <none>@41297
    http.onError = (received: other, _: <none>) -> {
      // __add__@21
      received.1.allowReinterpret(0, "" + reg1);
      // get_responseData@19382
      var response = received.0.get_responseData();
      if (response != null) {
        // string@388
        // __add__@21
        // __add__@21
        // __add__@21
        received.1.allowReinterpret(0, "" + string(received.1.array(0)) + " // " + response);
      }
    };
    // request@19384
    http.request(true);
    if (error.array(0) != null) {
      // string@388
      // __add__@21
      // __add__@21
      var msg = "ERROR=(" + string(error.array(0)) + ")";
      if (bytes.length <= 0) {
      }
      if (bytes.array[0] != null) {
        if (bytes.length <= 0) {
        }
        // toString@365
        // __add__@21
        // __add__@21
        // __add__@21
        msg = msg + "
PAYLOAD=(" + bytes.array[0].toString() + ")";
      }
      // thrown@23
      throw thrown(msg)
    }
    if (bytes.length <= 0) {
    }
    return bytes.array[0];
  }

  static function sendSessionKeepAlive(playTime: Float, userId: <none>, callback: Function) {
    // sendSessionEnd@37040
    sendSessionEnd(playTime, userId, callback);
  }

  static function sendEventStart(eventId: <none>, playTime: Float, userId: <none>, callback: Function) {
    if (userId != null) {
    } else {
      if (getUser() != null) {
      }
      if (null != null) {
      }
      if (null != null) {
      } else {
        // toString@10
      }
    }
    // sendEvent@37046
    sendEvent("sendGameEvent", {EVENT_ID: eventId, PLAY_TIME: playTime, START_DATE: sys_time(), USER_ID: localhost().toString()}, callback);
  }

  static function sendFeedback(type: <none>, feedback: <none>, userId: <none>, version: <none>, callback: Function) {
    if (userId != null) {
    } else {
      if (getUser() != null) {
      }
      if (null != null) {
      }
      if (null != null) {
      } else {
        // toString@10
      }
    }
    if (getUser() != null) {
    }
    if (null != null) {
    } else {
      // toString@10
    }
    // sendEvent@37046
    sendEvent("sendFeedback", {FEEDBACK: feedback, REVISION: version, TYPE: type, USER_ID: localhost().toString(), USER_NAME: localhost().toString()}, callback);
  }

  static function sendCustomEvent(event: <none>, cols: Dynamic, callback: Function) {
    // sendEvent@37046
    sendEvent("sendCustomEvent", {cols: cols, event: event}, callback);
  }

  static function init(url: <none>, bearer: <none>) {
    shiro.online.$ShiroAnalytics.bearer = bearer;
    shiro.online.$ShiroAnalytics.url = url;
    shiro.online.$ShiroAnalytics.sessionStart = null;
    shiro.online.$ShiroAnalytics.isInit = true;
  }

  static function sendEventEnd(eventId: <none>, playTime: Float, userId: <none>, callback: Function) {
    if (userId != null) {
    } else {
      if (getUser() != null) {
      }
      if (null != null) {
      }
      if (null != null) {
      } else {
        // toString@10
      }
    }
    // sendEvent@37046
    sendEvent("sendGameEvent", {END_DATE: sys_time(), EVENT_ID: eventId, PLAY_TIME: playTime, USER_ID: localhost().toString()}, callback);
  }
}

static function <none>(_: Function, _: Dynamic): Dynamic {
  return reg0(reg1);
}

static function <none>(_: Function, _: haxe.io.Bytes) {
  _();
}

static function <none>(e: Function, _: Dynamic) {
  shiro.online.$ShiroAnalytics.onError(reg1, e);
}

static function <none>(received: hl.types.ArrayObj, _: haxe.io.Bytes) {
  if (received.length <= 0) {
    // __expand@84
    received.__expand(0);
  }
  received.array[0] = reg1;
}

static function <none>(received: other, _: <none>) {
  // __add__@21
  received.1.allowReinterpret(0, "" + reg1);
  // get_responseData@19382
  var response = received.0.get_responseData();
  if (response != null) {
    // string@388
    // __add__@21
    // __add__@21
    // __add__@21
    received.1.allowReinterpret(0, "" + string(received.1.array(0)) + " // " + response);
  }
}

