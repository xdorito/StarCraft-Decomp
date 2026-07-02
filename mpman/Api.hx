// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.$Api extends hl.Class {
  var __protocol: other;
  var __platform: other;
  var __mpmanApi: other;
  var platformReady: Bool;
  var initPlatformInProgress: hl.types.ArrayObj;
  var ___ME: other;
  var ___cleanups: other;
  var steamInit: Bool;
  var initDone: Bool;
  var currentPad: hxd.Pad;
  var onPadCallback: Function;
  var allPads: hl.types.ArrayObj;

  dynamic function onDoneSetPlatform() {}

  dynamic function logError() {
    // format@2503
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    new dynobj@10325()["fileName"] = "mpman/Api.hx";
    new dynobj@10325()["lineNumber"] = 128;
    new dynobj@10325()["className"] = "mpman.Api";
    new dynobj@10325()["methodName"] = "logError";
    trace("[MPMAN] [" + format(now(), "%y/%m/%d %H:%M:%S") + "] [ERROR] " + string(e));
  }

  dynamic function set___cleanups(): hl.types.ArrayObj {
    // set_value@14402
    return v;
  }

  dynamic function get_platform(): other {
    // get_value@15807
    var v = get_value(mpman.$Api.__platform);
    if (v == null) {
      v = MPMan(null);
    }
    return v;
  }

  dynamic function setPlatform() {
    // get_value@15807
    if (get_value(mpman.$Api.__protocol) == null) {
    }
    if (MPMan(null).constructorIndex != p.constructorIndex) {
      resetUser();
    }
    mpman.$Api.platformReady = false;
    // set_value@14402
    switch (p.constructorIndex) {
      case 0:
        onPlatformReady();
      case 1:
      case 2:
        // thrown@23
        throw thrown("Origin platform requires -D hlorigin")
        // thrown@23
        throw thrown("GOG platform requires -D hlgog")
        // thrown@23
        throw thrown("EGS platform requires -D hlegs")
        // thrown@23
        throw thrown("XBL platform requires -D hlxbl")
      case 7:
        onPlatformReady();
      case 8:
        onPlatformReady();
      case 9:
        // thrown@23
        throw thrown("Console platform requires -lib hlxbo")
        // thrown@23
        throw thrown("NX platform requires -lib hlnx")
        // thrown@23
        throw thrown("Mobile platform requires -lib hlmobile for the target platform")
        var mp = p.0;
        // thrown@23
        throw thrown("PS4 platform requires -lib hlps")
        onPlatformReady();
      case 14:
        onPlatformReady();
      case 15:
        onPlatformReady();
      case 16:
        onPlatformReady();
    }
  }

  dynamic function set_platform(): other {
    // set_value@14402
    return v;
  }

  dynamic function set_protocol(): other {
    // set_value@14402
    return v;
  }

  dynamic function waitForPadInput() {
    if (mpman.$Api.currentPad != null) {
      if (mpman.$Api.allPads.length <= 1) {
        return;
      }
    }
    var prevPad = mpman.$Api.currentPad;
    while (mpman.$Api.allPads.length > 0) {
      if (mpman.$Api.allPads.length <= 0) {
        var p = null;
      }
      p = mpman.$Api.allPads.array[0];
      0++;
      if (p != mpman.$Api.currentPad) {
        // isPressed@16061
        if (p.isPressed(hxd.$Pad.DEFAULT_CONFIG.A)) {
          mpman.$Api.currentPad = p;
          break;
        }
      }
    }
    if (mpman.$Api.currentPad == prevPad) {
      return;
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    mpman.$Api.log("PAD ACTIVE " + mpman.$Api.currentPad.index);
    mpman.$Api.onPadCallback(mpman.$Api.currentPad);
  }

  dynamic function initSteam(): Bool {
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      default:
        // thrown@23
        throw thrown("assert")
        var appid = MPMan(null).0;
        if (!mpman.$Api.steamInit) {
          mpman.$Api.steamInit = true;
          var old = get_allowTimeout();
          // set_allowTimeout@16256
          // init@16166
          // set_allowTimeout@16256
          initSoftwareKeyboard();
          onPlatformReady();
          retryUnlockAll();
        } else {
          onPlatformReady();
        }
        return steam.$Api.active;
        onPlatformReady();
        return true;
        onPlatformReady();
        return true;
    }
  }

  dynamic function initSoftwareKeyboard() {
    // closure : <none>@16259
    h2d.$TextInput.showSoftwareKeyboard = (target: h2d.TextInput) -> {
      if (steam.$Api.controllers == null) {
        return;
      }
      if (target.multiline) {
      }
      // showGamepadTextInput@16223
      var b = showGamepadTextInput(steam.$Api.controllers, 0, 0, "", 4096, target.text);
      if (b) {
        // closure : <none>@16260
        steam.$Api.whenGamepadTextInputDismissed = target.<none>;
      }
    };
    // closure : <none>@16262
    h2d.$TextInput.hideSoftwareKeyboard = (target: h2d.TextInput) -> {
      // closure : <none>@16263
      steam.$Api.whenGamepadTextInputDismissed = (str: <none>) -> {
      };
    };
  }

  dynamic function log() {
    // format@2503
    // __add__@21
    // __add__@21
    // __add__@21
    new dynobj@10325()["fileName"] = "mpman/Api.hx";
    new dynobj@10325()["lineNumber"] = 124;
    new dynobj@10325()["className"] = "mpman.Api";
    new dynobj@10325()["methodName"] = "log";
    trace("[MPMAN] [" + format(now(), "%y/%m/%d %H:%M:%S") + "] [INFO] " + e);
  }

  dynamic function selectUser() {}

  dynamic function waitPad(returnToTitle: Function) {
    mpman.$Api.onPadCallback = onPad;
    if (mpman.$Api.initDone) {
      if (mpman.$Api.currentPad != null) {
        // closure : <none>@16264
        // delay@2867
      }
      return;
    }
    mpman.$Api.initDone = true;
    // alloc_array@333
    // <none>@334
    mpman.$Api.allPads = <none>(alloc_array([missing expr], 0));
    // closure : <none>@16265
    // wait@16076
    wait((p: hxd.Pad) -> {
      // itos@24
      // __alloc__@16
      // __add__@21
      mpman.$Api.log("PAD CONNECTED " + p.index);
      // push@64
      // closure : <none>@16266
      p.onDisconnect = p.<none>;
    });
    // closure : waitForPadInput@16054
    // add@16267
  }

  dynamic function set___ME(): mpman.User {
    // set_value@14402
    return v;
  }

  dynamic function get_protocol(): other {
    // get_value@15807
    var v = get_value(mpman.$Api.__protocol);
    if (v == null) {
      v = MPMan(null);
    }
    return v;
  }

  dynamic function makeSteamUser(): mpman.User {
    // getBytes@16245
    // fromPlatform@16247
    // get_name@16081
    // make@12750
    return make(fromPlatform(Steam(getBytes(u.uid))), u.get_name());
  }

  dynamic function getUser(): mpman.User {
    if (!mpman.$Api.platformReady) {
      return getNull();
    }
    if (get___ME() != null) {
      return get___ME();
    }
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      case 0:
        // set___ME@16039
      case 1:
        if (steam.$Api.active) {
          // makeSteamUser@16049
          // set___ME@16039
        } else {
          return getNull();
        }
      case 2:
      case 3:
      case 4:
      case 5:
      case 6:
        // getBytes@16245
        var uid = getBytes(gameserver_get_steam_id());
        // toHex@366
        if (uid.toHex() == "0000000000004001") {
          // thrown@23
          throw thrown("Calling getUser() before game server ready")
        }
        // fromPlatform@16247
        // make@12750
        // set___ME@16039
      case 7:
        var name = MPMan(null).0;
        // fromPlatform@16247
        // make@12750
        // set___ME@16039
      case 8:
        var host = MPMan(null).0;
        var port = MPMan(null).1;
        var ssl = MPMan(null).2;
        // split@7
        if (host.split(":").length <= 0) {
        }
        host = host.split(":").array[0];
        if (ssl != null) {
        }
        // fromPlatform@16247
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        if (ssl == null) {
        }
        // __add__@21
        // make@12750
        // set___ME@16039
      case 9:
      case 10:
      case 11:
        var platform = MPMan(null).0;
      case 12:
        var mp = MPMan(null).0;
      case 13:
        var pl = MPMan(null).0;
        // alloc_array@333
        // <none>@334
        var ids = <none>(alloc_array([missing expr], 0));
        // get_value@15807
        if (get_value(mpman.$Api.__platform) == null) {
        }
        var old = MPMan(null);
        try {
          while (pl.length > 0) {
            if (pl.length <= 0) {
              var p = null;
            }
            p = pl.array[0];
            0++;
            // set_value@14402
            var me = getUser();
            if (me.id != "N") {
              // push@64
            }
            // set___ME@16039
          }
          // set_value@14402
          // fromPlatform@16247
          // make@12750
          // set___ME@16039
        }
        // caught@2493
        var e = caught(set_value(mpman.$Api.__platform, old));
        if (true) {
          // set_value@14402
          // set___ME@16039
          // thrown@23
          throw thrown(e)
        }
        throw set_value(mpman.$Api.__platform, old)
      case 14:
        // thrown@23
        throw thrown("LocaP2P is not a platform, use setPlatform(NX)")
        host = MPMan(null).0;
        port = MPMan(null).1;
        ssl = MPMan(null).2;
        var pw = MPMan(null).3;
        if (ssl != null) {
        }
        // fromPlatform@16247
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        if (ssl == null) {
        }
        // __add__@21
        // __add__@21
        // __add__@21
        // make@12750
        // set___ME@16039
      case 16:
        name = MPMan(null).0;
        // fromPlatform@16247
        // make@12750
        // set___ME@16039
    }
    return get___ME();
  }

  dynamic function get(): mpman.client.MPApi {
    // get_value@15807
    if (get_value(mpman.$Api.__mpmanApi) == null) {
      // get_value@15807
      if (get_value(mpman.$Api.__protocol) == null) {
      }
      switch (MPMan(null).constructorIndex) {
        default:
          // thrown@23
          throw thrown("Unsupported")
          var configs = MPMan(null).0;
          if (configs == null) {
            // thrown@23
            throw thrown("Missing Api.setProtocol config")
          }
          // set_value@14402
          // closure : <none>@16249
          // registerCleanup@16045
          registerCleanup(() -> {
            // get_value@15807
            if (get_value(mpman.$Api.__mpmanApi) != null) {
              // get_value@15807
              // stop@16101
              get_value(mpman.$Api.__mpmanApi).stop();
            }
            // set_value@14402
          });
        case 14:
          // set_value@14402
      }
    }
    // get_value@15807
    return get_value(mpman.$Api.__mpmanApi);
  }

  dynamic function resetUser() {
    // set___ME@16039
    while (get___cleanups().length > 0) {
      if (get___cleanups().length <= 0) {
        var f = null;
      }
      f = get___cleanups().array[0];
      0++;
      f();
    }
    // alloc_array@333
    // <none>@334
    // set___cleanups@16040
  }

  dynamic function set_mpmanApi(): mpman.client.MPApi {
    // set_value@14402
    return v;
  }

  dynamic function checkProfanity(lang: <none>): <none> {
    // check@16248
    return check(text);
  }

  dynamic function get___ME(): mpman.User {
    // get_value@15807
    return get_value(mpman.$Api.___ME);
  }

  dynamic function onPlatformReady() {
    if (mpman.$Api.platformReady) {
      return;
    }
    mpman.$Api.platformReady = true;
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      default:
        // get_value@15807
        if (get_value(mpman.$Api.__platform) == null) {
        }
        mpman.$Api.onDoneSetPlatform(MPMan(null));
      case 0:
      case 14:
    }
    while (mpman.$Api.initPlatformInProgress.length > 0) {
      if (mpman.$Api.initPlatformInProgress.length <= 0) {
        var callb = null;
      }
      callb = mpman.$Api.initPlatformInProgress.array[0];
      0++;
      get()._cnx(callb, true);
    }
    // alloc_array@333
    // <none>@334
    mpman.$Api.initPlatformInProgress = <none>(alloc_array([missing expr], 0));
  }

  dynamic function checkNetwork() {
    if (!mpman.$Api.platformReady) {
      // push@64
      return;
    }
    get()._cnx(callb, true);
  }

  dynamic function isAvailable(): Bool {
    if (getUser().id != "N") {
    }
    return false;
  }

  dynamic function registerCleanup() {
    // push@64
  }

  dynamic function stopNetwork() {
    // stop@16101
    get().stop();
  }

  dynamic function get___cleanups(): hl.types.ArrayObj {
    // get_value@15807
    var v = get_value(mpman.$Api.___cleanups);
    if (v == null) {
      // alloc_array@333
      // <none>@334
      v = <none>(alloc_array([missing expr], 0));
      // set_value@14402
    }
    return v;
  }

  dynamic function setProtocol(platformOverwrite: other) {
    platformOverwrite = if (platformOverwrite == null) {
      true;
    } else {
      platformOverwrite;
    };
    if (platformOverwrite) {
      // setPlatform@16033
      setPlatform(p);
    }
    // set_value@14402
    // get_value@15807
    if (get_value(mpman.$Api.__mpmanApi) != null) {
      // get_value@15807
      // stop@16101
      get_value(mpman.$Api.__mpmanApi).stop();
      // set_value@14402
    }
  }

  dynamic function toSteamUser(): steam.User {
    // getPlatform@14801
    if (getPlatform(uid).constructorIndex == 1) {
      var bytes = getPlatform(uid).0;
      // fromBytes@16258
      // fromUID@16088
      return fromUID(fromBytes(bytes));
    }
    return null;
  }

  dynamic function get_mpmanApi(): mpman.client.MPApi {
    // get_value@15807
    return get_value(mpman.$Api.__mpmanApi);
  }
}

class mpman.Api {
  static var __protocol: other;
  static var __platform: other;
  static var __mpmanApi: other;
  static var platformReady: Bool;
  static var initPlatformInProgress: hl.types.ArrayObj;
  static var ___ME: other;
  static var ___cleanups: other;
  static var steamInit: Bool;
  static var initDone: Bool;
  static var currentPad: hxd.Pad;
  static var onPadCallback: Function;
  static var allPads: hl.types.ArrayObj;

  static function onDoneSetPlatform(p: other) {}

  static function logError(e: Dynamic) {
    // format@2503
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    new dynobj@10325()["fileName"] = "mpman/Api.hx";
    new dynobj@10325()["lineNumber"] = 128;
    new dynobj@10325()["className"] = "mpman.Api";
    new dynobj@10325()["methodName"] = "logError";
    trace("[MPMAN] [" + format(now(), "%y/%m/%d %H:%M:%S") + "] [ERROR] " + string(e));
  }

  static function set___cleanups(v: hl.types.ArrayObj): hl.types.ArrayObj {
    // set_value@14402
    return v;
  }

  static function get_platform(): other {
    // get_value@15807
    var v = get_value(mpman.$Api.__platform);
    if (v == null) {
      v = MPMan(null);
    }
    return v;
  }

  static function setPlatform(p: other) {
    // get_value@15807
    if (get_value(mpman.$Api.__protocol) == null) {
    }
    if (MPMan(null).constructorIndex != p.constructorIndex) {
      resetUser();
    }
    mpman.$Api.platformReady = false;
    // set_value@14402
    switch (p.constructorIndex) {
      case 0:
        onPlatformReady();
      case 1:
      case 2:
        // thrown@23
        throw thrown("Origin platform requires -D hlorigin")
        // thrown@23
        throw thrown("GOG platform requires -D hlgog")
        // thrown@23
        throw thrown("EGS platform requires -D hlegs")
        // thrown@23
        throw thrown("XBL platform requires -D hlxbl")
      case 7:
        onPlatformReady();
      case 8:
        onPlatformReady();
      case 9:
        // thrown@23
        throw thrown("Console platform requires -lib hlxbo")
        // thrown@23
        throw thrown("NX platform requires -lib hlnx")
        // thrown@23
        throw thrown("Mobile platform requires -lib hlmobile for the target platform")
        var mp = p.0;
        // thrown@23
        throw thrown("PS4 platform requires -lib hlps")
        onPlatformReady();
      case 14:
        onPlatformReady();
      case 15:
        onPlatformReady();
      case 16:
        onPlatformReady();
    }
  }

  static function set_platform(v: other): other {
    // set_value@14402
    return v;
  }

  static function set_protocol(v: other): other {
    // set_value@14402
    return v;
  }

  static function waitForPadInput() {
    if (mpman.$Api.currentPad != null) {
      if (mpman.$Api.allPads.length <= 1) {
        return;
      }
    }
    var prevPad = mpman.$Api.currentPad;
    while (mpman.$Api.allPads.length > 0) {
      if (mpman.$Api.allPads.length <= 0) {
        var p = null;
      }
      p = mpman.$Api.allPads.array[0];
      0++;
      if (p != mpman.$Api.currentPad) {
        // isPressed@16061
        if (p.isPressed(hxd.$Pad.DEFAULT_CONFIG.A)) {
          mpman.$Api.currentPad = p;
          break;
        }
      }
    }
    if (mpman.$Api.currentPad == prevPad) {
      return;
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    mpman.$Api.log("PAD ACTIVE " + mpman.$Api.currentPad.index);
    mpman.$Api.onPadCallback(mpman.$Api.currentPad);
  }

  static function initSteam(): Bool {
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      default:
        // thrown@23
        throw thrown("assert")
        var appid = MPMan(null).0;
        if (!mpman.$Api.steamInit) {
          mpman.$Api.steamInit = true;
          var old = get_allowTimeout();
          // set_allowTimeout@16256
          // init@16166
          // set_allowTimeout@16256
          initSoftwareKeyboard();
          onPlatformReady();
          retryUnlockAll();
        } else {
          onPlatformReady();
        }
        return steam.$Api.active;
        onPlatformReady();
        return true;
        onPlatformReady();
        return true;
    }
  }

  static function initSoftwareKeyboard() {
    // closure : <none>@16259
    h2d.$TextInput.showSoftwareKeyboard = (target: h2d.TextInput) -> {
      if (steam.$Api.controllers == null) {
        return;
      }
      if (target.multiline) {
      }
      // showGamepadTextInput@16223
      var b = showGamepadTextInput(steam.$Api.controllers, 0, 0, "", 4096, target.text);
      if (b) {
        // closure : <none>@16260
        steam.$Api.whenGamepadTextInputDismissed = target.<none>;
      }
    };
    // closure : <none>@16262
    h2d.$TextInput.hideSoftwareKeyboard = (target: h2d.TextInput) -> {
      // closure : <none>@16263
      steam.$Api.whenGamepadTextInputDismissed = (str: <none>) -> {
      };
    };
  }

  static function log(e: <none>) {
    // format@2503
    // __add__@21
    // __add__@21
    // __add__@21
    new dynobj@10325()["fileName"] = "mpman/Api.hx";
    new dynobj@10325()["lineNumber"] = 124;
    new dynobj@10325()["className"] = "mpman.Api";
    new dynobj@10325()["methodName"] = "log";
    trace("[MPMAN] [" + format(now(), "%y/%m/%d %H:%M:%S") + "] [INFO] " + e);
  }

  static function selectUser() {}

  static function waitPad(onPad: Function, returnToTitle: Function) {
    mpman.$Api.onPadCallback = onPad;
    if (mpman.$Api.initDone) {
      if (mpman.$Api.currentPad != null) {
        // closure : <none>@16264
        // delay@2867
      }
      return;
    }
    mpman.$Api.initDone = true;
    // alloc_array@333
    // <none>@334
    mpman.$Api.allPads = <none>(alloc_array([missing expr], 0));
    // closure : <none>@16265
    // wait@16076
    wait((p: hxd.Pad) -> {
      // itos@24
      // __alloc__@16
      // __add__@21
      mpman.$Api.log("PAD CONNECTED " + p.index);
      // push@64
      // closure : <none>@16266
      p.onDisconnect = p.<none>;
    });
    // closure : waitForPadInput@16054
    // add@16267
  }

  static function set___ME(v: mpman.User): mpman.User {
    // set_value@14402
    return v;
  }

  static function get_protocol(): other {
    // get_value@15807
    var v = get_value(mpman.$Api.__protocol);
    if (v == null) {
      v = MPMan(null);
    }
    return v;
  }

  static function makeSteamUser(u: steam.User): mpman.User {
    // getBytes@16245
    // fromPlatform@16247
    // get_name@16081
    // make@12750
    return make(fromPlatform(Steam(getBytes(u.uid))), u.get_name());
  }

  static function getUser(): mpman.User {
    if (!mpman.$Api.platformReady) {
      return getNull();
    }
    if (get___ME() != null) {
      return get___ME();
    }
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      case 0:
        // set___ME@16039
      case 1:
        if (steam.$Api.active) {
          // makeSteamUser@16049
          // set___ME@16039
        } else {
          return getNull();
        }
      case 2:
      case 3:
      case 4:
      case 5:
      case 6:
        // getBytes@16245
        var uid = getBytes(gameserver_get_steam_id());
        // toHex@366
        if (uid.toHex() == "0000000000004001") {
          // thrown@23
          throw thrown("Calling getUser() before game server ready")
        }
        // fromPlatform@16247
        // make@12750
        // set___ME@16039
      case 7:
        var name = MPMan(null).0;
        // fromPlatform@16247
        // make@12750
        // set___ME@16039
      case 8:
        var host = MPMan(null).0;
        var port = MPMan(null).1;
        var ssl = MPMan(null).2;
        // split@7
        if (host.split(":").length <= 0) {
        }
        host = host.split(":").array[0];
        if (ssl != null) {
        }
        // fromPlatform@16247
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        if (ssl == null) {
        }
        // __add__@21
        // make@12750
        // set___ME@16039
      case 9:
      case 10:
      case 11:
        var platform = MPMan(null).0;
      case 12:
        var mp = MPMan(null).0;
      case 13:
        var pl = MPMan(null).0;
        // alloc_array@333
        // <none>@334
        var ids = <none>(alloc_array([missing expr], 0));
        // get_value@15807
        if (get_value(mpman.$Api.__platform) == null) {
        }
        var old = MPMan(null);
        try {
          while (pl.length > 0) {
            if (pl.length <= 0) {
              var p = null;
            }
            p = pl.array[0];
            0++;
            // set_value@14402
            var me = getUser();
            if (me.id != "N") {
              // push@64
            }
            // set___ME@16039
          }
          // set_value@14402
          // fromPlatform@16247
          // make@12750
          // set___ME@16039
        }
        // caught@2493
        var e = caught(set_value(mpman.$Api.__platform, old));
        if (true) {
          // set_value@14402
          // set___ME@16039
          // thrown@23
          throw thrown(e)
        }
        throw set_value(mpman.$Api.__platform, old)
      case 14:
        // thrown@23
        throw thrown("LocaP2P is not a platform, use setPlatform(NX)")
        host = MPMan(null).0;
        port = MPMan(null).1;
        ssl = MPMan(null).2;
        var pw = MPMan(null).3;
        if (ssl != null) {
        }
        // fromPlatform@16247
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        if (ssl == null) {
        }
        // __add__@21
        // __add__@21
        // __add__@21
        // make@12750
        // set___ME@16039
      case 16:
        name = MPMan(null).0;
        // fromPlatform@16247
        // make@12750
        // set___ME@16039
    }
    return get___ME();
  }

  static function get(): mpman.client.MPApi {
    // get_value@15807
    if (get_value(mpman.$Api.__mpmanApi) == null) {
      // get_value@15807
      if (get_value(mpman.$Api.__protocol) == null) {
      }
      switch (MPMan(null).constructorIndex) {
        default:
          // thrown@23
          throw thrown("Unsupported")
          var configs = MPMan(null).0;
          if (configs == null) {
            // thrown@23
            throw thrown("Missing Api.setProtocol config")
          }
          // set_value@14402
          // closure : <none>@16249
          // registerCleanup@16045
          registerCleanup(() -> {
            // get_value@15807
            if (get_value(mpman.$Api.__mpmanApi) != null) {
              // get_value@15807
              // stop@16101
              get_value(mpman.$Api.__mpmanApi).stop();
            }
            // set_value@14402
          });
        case 14:
          // set_value@14402
      }
    }
    // get_value@15807
    return get_value(mpman.$Api.__mpmanApi);
  }

  static function resetUser() {
    // set___ME@16039
    while (get___cleanups().length > 0) {
      if (get___cleanups().length <= 0) {
        var f = null;
      }
      f = get___cleanups().array[0];
      0++;
      f();
    }
    // alloc_array@333
    // <none>@334
    // set___cleanups@16040
  }

  static function set_mpmanApi(v: mpman.client.MPApi): mpman.client.MPApi {
    // set_value@14402
    return v;
  }

  static function checkProfanity(text: <none>, lang: <none>): <none> {
    // check@16248
    return check(text);
  }

  static function get___ME(): mpman.User {
    // get_value@15807
    return get_value(mpman.$Api.___ME);
  }

  static function onPlatformReady() {
    if (mpman.$Api.platformReady) {
      return;
    }
    mpman.$Api.platformReady = true;
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      default:
        // get_value@15807
        if (get_value(mpman.$Api.__platform) == null) {
        }
        mpman.$Api.onDoneSetPlatform(MPMan(null));
      case 0:
      case 14:
    }
    while (mpman.$Api.initPlatformInProgress.length > 0) {
      if (mpman.$Api.initPlatformInProgress.length <= 0) {
        var callb = null;
      }
      callb = mpman.$Api.initPlatformInProgress.array[0];
      0++;
      get()._cnx(callb, true);
    }
    // alloc_array@333
    // <none>@334
    mpman.$Api.initPlatformInProgress = <none>(alloc_array([missing expr], 0));
  }

  static function checkNetwork(callb: Function) {
    if (!mpman.$Api.platformReady) {
      // push@64
      return;
    }
    get()._cnx(callb, true);
  }

  static function isAvailable(): Bool {
    if (getUser().id != "N") {
    }
    return false;
  }

  static function registerCleanup(f: Function) {
    // push@64
  }

  static function stopNetwork() {
    // stop@16101
    get().stop();
  }

  static function get___cleanups(): hl.types.ArrayObj {
    // get_value@15807
    var v = get_value(mpman.$Api.___cleanups);
    if (v == null) {
      // alloc_array@333
      // <none>@334
      v = <none>(alloc_array([missing expr], 0));
      // set_value@14402
    }
    return v;
  }

  static function setProtocol(p: other, platformOverwrite: other) {
    platformOverwrite = if (platformOverwrite == null) {
      true;
    } else {
      platformOverwrite;
    };
    if (platformOverwrite) {
      // setPlatform@16033
      setPlatform(p);
    }
    // set_value@14402
    // get_value@15807
    if (get_value(mpman.$Api.__mpmanApi) != null) {
      // get_value@15807
      // stop@16101
      get_value(mpman.$Api.__mpmanApi).stop();
      // set_value@14402
    }
  }

  static function toSteamUser(uid: <none>): steam.User {
    // getPlatform@14801
    if (getPlatform(uid).constructorIndex == 1) {
      var bytes = getPlatform(uid).0;
      // fromBytes@16258
      // fromUID@16088
      return fromUID(fromBytes(bytes));
    }
    return null;
  }

  static function get_mpmanApi(): mpman.client.MPApi {
    // get_value@15807
    return get_value(mpman.$Api.__mpmanApi);
  }
}

static function <none>() {
  // get_value@15807
  if (get_value(mpman.$Api.__mpmanApi) != null) {
    // get_value@15807
    // stop@16101
    get_value(mpman.$Api.__mpmanApi).stop();
  }
  // set_value@14402
}

static function <none>(str: <none>) {}

static function <none>(str: h2d.TextInput, _: <none>) {
  // closure : <none>@16261
  steam.$Api.whenGamepadTextInputDismissed = (str: <none>) -> {
  };
  if (reg1 != null) {
    if (str.text != reg1) {
      // beforeChange@12324
      str.beforeChange();
      // set_text@12331
      str.onChange();
    }
  }
  // blur@3764
  str.interactive.blur();
}

static function <none>(target: h2d.TextInput) {
  if (steam.$Api.controllers == null) {
    return;
  }
  if (target.multiline) {
  }
  // showGamepadTextInput@16223
  var b = showGamepadTextInput(steam.$Api.controllers, 0, 0, "", 4096, target.text);
  if (b) {
    // closure : <none>@16260
    steam.$Api.whenGamepadTextInputDismissed = target.<none>;
  }
}

static function <none>(str: <none>) {}

static function <none>(target: h2d.TextInput) {
  // closure : <none>@16263
  steam.$Api.whenGamepadTextInputDismissed = (str: <none>) -> {
  };
}

static function <none>(_: Function) {
  if (mpman.$Api.currentPad != null) {
    reg0(mpman.$Api.currentPad);
  }
}

static function <none>(_: hxd.Pad) {
  // reset@16063
  reg0.reset();
  // itos@24
  // __alloc__@16
  // __add__@21
  mpman.$Api.log("PAD DISCONNECTED " + reg0.index);
  // remove@74
  if (reg0 == mpman.$Api.currentPad) {
    mpman.$Api.currentPad = null;
  }
}

static function <none>(p: hxd.Pad) {
  // itos@24
  // __alloc__@16
  // __add__@21
  mpman.$Api.log("PAD CONNECTED " + p.index);
  // push@64
  // closure : <none>@16266
  p.onDisconnect = p.<none>;
}

