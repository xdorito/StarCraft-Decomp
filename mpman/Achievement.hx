// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.$Achievement extends hl.Class {
  var unlockAllOnce: Bool;
  var userAch: haxe.ds.StringMap;
  var nativeNames: haxe.ds.StringMap;
  var loaded: Bool;

  dynamic function progress(currentValue: Int, maxValue: Int): Int {
    load();
    if (0 > currentValue) {
      currentValue = 0;
    }
    if (currentValue > maxValue) {
      currentValue = maxValue;
    }
    // get@532
    var a = mpman.$Achievement.userAch.get(achID);
    if (a == null) {
      a = {unlock: false, value: 0};
    }
    if (a.value == currentValue) {
      return currentValue;
    }
    if (a.unlock) {
      return currentValue;
    }
    a.value = currentValue;
    // set@533
    mpman.$Achievement.userAch.set(achID, a);
    save();
    if (currentValue > currentValue) {
      // nativeProgress@37622
      nativeProgress(achID, currentValue, currentValue);
    }
    if (currentValue == currentValue) {
      // unlock@37619
      unlock(achID);
    }
    return currentValue;
  }

  dynamic function unlock() {
    load();
    // get@532
    var a = mpman.$Achievement.userAch.get(achID);
    if (a == null) {
      a = {unlock: false, value: 0};
    }
    if (a.unlock) {
      return;
    }
    a.unlock = true;
    // set@533
    mpman.$Achievement.userAch.set(achID, a);
    save();
    // nativeUnlock@37620
    nativeUnlock(achID);
  }

  dynamic function resolve(): <none> {
    var nid = getNativeId();
    if (nid != null) {
      if (mpman.$Achievement.nativeNames != null) {
        // get@532
        return mpman.$Achievement.nativeNames.get(achID);
      }
    }
    return achID;
  }

  dynamic function getNativeId(): <none> {
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      default:
        return null;
        return "steamId";
        return "originId";
        return "steamId";
        return "steamId";
        return "xboId";
        return null;
        return "ps4Id";
    }
  }

  dynamic function resynchronize(onReady: Function) {
    if (!mpman.$Api.platformReady) {
      try {
        // get_value@15807
        if (get_value(mpman.$Api.__platform) == null) {
        }
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Call resynchronize() on a not ready platform : " + string(MPMan(null)))
      }
      // caught@2493
      var e = caught(thrown("Call resynchronize() on a not ready platform : " + string(MPMan(null)))).__exceptionMessage();
      // string@388
      // exceptionStack@14810
      // toString@14286
      // __add__@21
      mpman.$Api.logError(string(e) + toString(exceptionStack(true)));
      return;
    }
    load();
    // alloc_array@333
    // <none>@334
    while (names.length > 0) {
      if (names.length <= 0) {
      }
      0++;
      if (mpman.$Achievement.nativeNames != null) {
        // get@532
      }
      if (null != null) {
        if (null != "") {
        }
      }
      // push@64
    }
    names = <none>(alloc_array([missing expr], 0));
    if (mpman.$Achievement.nativeNames != null) {
      var reverseNativeNames = new haxe.ds.StringMap@137();
      if (mpman.$Achievement.nativeNames == null) {
      } else {
        if (mpman.$Achievement.nativeNames. == null) {
          mpman.$Achievement.nativeNames. = mpman.$Achievement.nativeNames;
        }
      }
      while (reg30.keys().hasNext()) {
        var k = reg30.keys().next();
        var v = mpman.$Achievement.nativeNames.get(k);
        // set@533
        reverseNativeNames.set(v, k);
      }
    } else {
      reverseNativeNames = new haxe.ds.StringMap@137();
    }
    // closure : <none>@37625
    var unresolve = reverseNativeNames.<none>;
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
        // __add__@21
        mpman.$Api.logError("resynchronize() not implemented for " + string(MPMan(null)) + " platform.");
        if (onReady != null) {
          onReady();
        }
      case 1:
        while (names.length > 0) {
          if (names.length <= 0) {
            var nativeName = null;
          }
          nativeName = names.array[0];
          0++;
          if (nativeName == null) {
            continue;
          }
          // getAchievement@16173
          var owned = getAchievement(nativeName);
          var name = unresolve(nativeName);
          // exists@534
          if (mpman.$Achievement.userAch.exists(name)) {
            // get@532
            mpman.$Achievement.userAch.get(name).unlock = owned;
          }
          // set@533
          mpman.$Achievement.userAch.set(name, {unlock: owned, value: 0});
        }
        save();
        if (onReady != null) {
          onReady();
        }
      case 2:
      case 3:
      case 7:
        if (onReady != null) {
          onReady();
        }
    }
  }

  dynamic function loadNativeNames(): haxe.ds.StringMap {
    var m = new haxe.ds.StringMap@137();
    if (!hasAchievements()) {
      return null;
    }
    var has = false;
    var platformId = getNativeId();
    try {
      // doParse@16689
      var data = new haxe.format.JsonParser@10669("data.cdb").doParse();
      var ach = null;
      while (data["sheets"].get_length() > 0) {
        // get_length@552
        var c = data["sheets"].array(0);
        0++;
        if (c["name"] == "achievement") {
          ach = c;
        }
      }
      while (ach.lines.get_length() > 0) {
        // get_length@552
        var l = ach.lines.array(0);
        0++;
        // field@15987
        var native = field(l["platforms"], platformId);
        if (native != null) {
          has = true;
          // set@533
          m.set(l["id"], native);
        }
      }
    }
    if (!has) {
      return null;
    }
    return m;
  }

  dynamic function isUnlock(): Bool {
    load();
    // get@532
    var ach = mpman.$Achievement.userAch.get(achID);
    if (ach == null) {
      return false;
    }
    return ach.unlock;
  }

  dynamic function nativeProgress(currentValue: Int, maxValue: Int) {
    if (!mpman.$Api.platformReady) {
      try {
        // get_value@15807
        if (get_value(mpman.$Api.__platform) == null) {
        }
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Call nativeProgress() on a not ready platform : " + string(MPMan(null)))
      }
      // caught@2493
      var e = caught(thrown("Call nativeProgress() on a not ready platform : " + string(MPMan(null)))).__exceptionMessage();
      // string@388
      // exceptionStack@14810
      // toString@14286
      // __add__@21
      mpman.$Api.logError(string(e) + toString(exceptionStack(true)));
      return;
    }
    if (getNativeId() != null) {
    }
    achID = if (mpman.$Achievement.nativeNames != null) {
      // get@532
      mpman.$Achievement.nativeNames.get(achID);
    } else {
      achID;
    };
    if (achID != null) {
    }
    if (achID == "") {
      return;
    }
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      case 1:
        // indicateAchievementProgress@16181
      case 2:
      case 3:
      case 4:
      case 5:
      case 9:
    }
  }

  dynamic function retryUnlockAll() {
    if (mpman.$Achievement.unlockAllOnce) {
      return;
    }
    mpman.$Achievement.unlockAllOnce = true;
    load();
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    if (MPMan(null).constructorIndex == 1) {
      // alloc_array@333
      // <none>@334
      var todo = <none>(alloc_array([missing expr], 0));
      if (mpman.$Achievement.userAch == null) {
      } else {
        if (mpman.$Achievement.userAch. == null) {
          mpman.$Achievement.userAch. = mpman.$Achievement.userAch;
        }
      }
      while (reg16.keys().hasNext()) {
        var k = reg16.keys().next();
        var v = mpman.$Achievement.userAch.get(k);
        if (v.unlock) {
          // push@64
        }
      }
      // alloc_bytes@14396
      alloc_bytes(8)[0 << 3] = 0;
      0++;
      // allocF64@57
      var totalTime = allocF64(alloc_bytes(8), 1);
      var oldTrace = steam.$Api.customTrace;
      // closure : <none>@37626
      steam.$Api.customTrace = (_: <none>) -> {
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var unlockNext = <none>(alloc_array([missing expr], 1));
      // closure capture
      <construct0>().0 = todo;
      // closure capture
      <construct0>().1 = totalTime;
      // closure capture
      <construct0>().2 = oldTrace;
      // closure capture
      <construct0>().3 = unlockNext;
      // closure : <none>@37627
      if (unlockNext.length <= 0) {
        // __expand@84
        unlockNext.__expand(0);
      }
      unlockNext.array[0] = (_: other) -> {
        // random@386
        var s = if (reg0.0.length <= random(reg0.0.length)) {
          null;
        } else {
          reg0.0.array[random(reg0.0.length)];
        };
        if (s == null) {
          steam.$Api.customTrace = reg0.2;
          return;
        }
        // remove@74
        var t0 = sys_time();
        try {
          // setAchievement@16192
        }
        steam.$Api.customTrace = reg0.2;
        if (reg0.1.length <= 0) {
          // __expand@196
          reg0.1.__expand(0);
        }
        reg0.1.bytes[0 << 3] = reg0.1.bytes[0 << 3] + sys_time() - t0;
        if (reg0.1.length <= 0) {
        }
        if (reg0.3.length <= 0) {
        }
        // delay@2867
      };
      if (unlockNext.length <= 0) {
      }
      // delay@2867
      return;
    }
    if (mpman.$Achievement.userAch == null) {
    } else {
      if (mpman.$Achievement.userAch. == null) {
        mpman.$Achievement.userAch. = mpman.$Achievement.userAch;
      }
    }
    while (reg16.keys().hasNext()) {
      k = reg16.keys().next();
      v = mpman.$Achievement.userAch.get(k);
      if (v.unlock) {
        // nativeUnlock@37620
        nativeUnlock(k);
      }
    }
  }

  dynamic function hasAchievements(): Bool {
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      default:
        return false;
        return true;
        return true;
        return true;
        return true;
        return true;
        return true;
        return true;
    }
  }

  dynamic function progressDelta(delta: Int, maxValue: Int): Int {
    load();
    // get@532
    var a = mpman.$Achievement.userAch.get(achID);
    var value = if (a == null) {
      0;
    } else {
      a.value;
    };
    if (delta == 0) {
      return value;
    }
    // progress@37621
    return progress(achID, value + delta, maxValue);
  }

  dynamic function save() {
    // setUserData@16320
    setUserData("$ACH", mpman.$Achievement.userAch);
  }

  dynamic function nativeUnlock() {
    if (!mpman.$Api.platformReady) {
      try {
        // get_value@15807
        if (get_value(mpman.$Api.__platform) == null) {
        }
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Call nativeUnlock() on a not ready platform : " + string(MPMan(null)))
      }
      // caught@2493
      var e = caught(thrown("Call nativeUnlock() on a not ready platform : " + string(MPMan(null)))).__exceptionMessage();
      // string@388
      // exceptionStack@14810
      // toString@14286
      // __add__@21
      mpman.$Api.logError(string(e) + toString(exceptionStack(true)));
      return;
    }
    if (getNativeId() != null) {
      if (mpman.$Achievement.nativeNames != null) {
        // get@532
        achID = mpman.$Achievement.nativeNames.get(achID);
      }
    }
    if (achID != null) {
    }
    if (achID == "") {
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
        mpman.$Api.logError("nativeUnlock() not implemented for platform " + string(MPMan(null)));
      case 1:
        // setAchievement@16192
      case 2:
      case 3:
      case 7:
      case 9:
      case 10:
      case 12:
    }
  }

  dynamic function setNativeName(nativeName: <none>) {
    if (mpman.$Achievement.nativeNames == null) {
      mpman.$Achievement.nativeNames = new haxe.ds.StringMap@137();
    }
    // set@533
    mpman.$Achievement.nativeNames.set(achID, nativeName);
  }

  dynamic function getValue(): Int {
    load();
    // get@532
    var ach = mpman.$Achievement.userAch.get(achID);
    if (ach == null) {
      return 0;
    }
    return ach.value;
  }

  dynamic function load() {
    if (mpman.$Achievement.loaded) {
      return;
    }
    if (mpman.$Achievement.nativeNames == null) {
      mpman.$Achievement.nativeNames = loadNativeNames();
    }
    if (mpman.$Achievement.userAch == null) {
      // getUserData@16319
      mpman.$Achievement.userAch = getUserData("$ACH", new haxe.ds.StringMap@137());
      // closure : <none>@37624
      // registerCleanup@16045
      registerCleanup(() -> {
        mpman.$Achievement.userAch = null;
        mpman.$Achievement.loaded = false;
      });
    }
    mpman.$Achievement.loaded = true;
  }
}

class mpman.Achievement {
  static var unlockAllOnce: Bool;
  static var userAch: haxe.ds.StringMap;
  static var nativeNames: haxe.ds.StringMap;
  static var loaded: Bool;

  static function progress(achID: <none>, currentValue: Int, maxValue: Int): Int {
    load();
    if (0 > currentValue) {
      currentValue = 0;
    }
    if (currentValue > maxValue) {
      currentValue = maxValue;
    }
    // get@532
    var a = mpman.$Achievement.userAch.get(achID);
    if (a == null) {
      a = {unlock: false, value: 0};
    }
    if (a.value == currentValue) {
      return currentValue;
    }
    if (a.unlock) {
      return currentValue;
    }
    a.value = currentValue;
    // set@533
    mpman.$Achievement.userAch.set(achID, a);
    save();
    if (currentValue > currentValue) {
      // nativeProgress@37622
      nativeProgress(achID, currentValue, currentValue);
    }
    if (currentValue == currentValue) {
      // unlock@37619
      unlock(achID);
    }
    return currentValue;
  }

  static function unlock(achID: <none>) {
    load();
    // get@532
    var a = mpman.$Achievement.userAch.get(achID);
    if (a == null) {
      a = {unlock: false, value: 0};
    }
    if (a.unlock) {
      return;
    }
    a.unlock = true;
    // set@533
    mpman.$Achievement.userAch.set(achID, a);
    save();
    // nativeUnlock@37620
    nativeUnlock(achID);
  }

  static function resolve(achID: <none>): <none> {
    var nid = getNativeId();
    if (nid != null) {
      if (mpman.$Achievement.nativeNames != null) {
        // get@532
        return mpman.$Achievement.nativeNames.get(achID);
      }
    }
    return achID;
  }

  static function getNativeId(): <none> {
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      default:
        return null;
        return "steamId";
        return "originId";
        return "steamId";
        return "steamId";
        return "xboId";
        return null;
        return "ps4Id";
    }
  }

  static function resynchronize(names: hl.types.ArrayObj, onReady: Function) {
    if (!mpman.$Api.platformReady) {
      try {
        // get_value@15807
        if (get_value(mpman.$Api.__platform) == null) {
        }
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Call resynchronize() on a not ready platform : " + string(MPMan(null)))
      }
      // caught@2493
      var e = caught(thrown("Call resynchronize() on a not ready platform : " + string(MPMan(null)))).__exceptionMessage();
      // string@388
      // exceptionStack@14810
      // toString@14286
      // __add__@21
      mpman.$Api.logError(string(e) + toString(exceptionStack(true)));
      return;
    }
    load();
    // alloc_array@333
    // <none>@334
    while (names.length > 0) {
      if (names.length <= 0) {
      }
      0++;
      if (mpman.$Achievement.nativeNames != null) {
        // get@532
      }
      if (null != null) {
        if (null != "") {
        }
      }
      // push@64
    }
    names = <none>(alloc_array([missing expr], 0));
    if (mpman.$Achievement.nativeNames != null) {
      var reverseNativeNames = new haxe.ds.StringMap@137();
      if (mpman.$Achievement.nativeNames == null) {
      } else {
        if (mpman.$Achievement.nativeNames. == null) {
          mpman.$Achievement.nativeNames. = mpman.$Achievement.nativeNames;
        }
      }
      while (reg30.keys().hasNext()) {
        var k = reg30.keys().next();
        var v = mpman.$Achievement.nativeNames.get(k);
        // set@533
        reverseNativeNames.set(v, k);
      }
    } else {
      reverseNativeNames = new haxe.ds.StringMap@137();
    }
    // closure : <none>@37625
    var unresolve = reverseNativeNames.<none>;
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
        // __add__@21
        mpman.$Api.logError("resynchronize() not implemented for " + string(MPMan(null)) + " platform.");
        if (onReady != null) {
          onReady();
        }
      case 1:
        while (names.length > 0) {
          if (names.length <= 0) {
            var nativeName = null;
          }
          nativeName = names.array[0];
          0++;
          if (nativeName == null) {
            continue;
          }
          // getAchievement@16173
          var owned = getAchievement(nativeName);
          var name = unresolve(nativeName);
          // exists@534
          if (mpman.$Achievement.userAch.exists(name)) {
            // get@532
            mpman.$Achievement.userAch.get(name).unlock = owned;
          }
          // set@533
          mpman.$Achievement.userAch.set(name, {unlock: owned, value: 0});
        }
        save();
        if (onReady != null) {
          onReady();
        }
      case 2:
      case 3:
      case 7:
        if (onReady != null) {
          onReady();
        }
    }
  }

  static function loadNativeNames(): haxe.ds.StringMap {
    var m = new haxe.ds.StringMap@137();
    if (!hasAchievements()) {
      return null;
    }
    var has = false;
    var platformId = getNativeId();
    try {
      // doParse@16689
      var data = new haxe.format.JsonParser@10669("data.cdb").doParse();
      var ach = null;
      while (data["sheets"].get_length() > 0) {
        // get_length@552
        var c = data["sheets"].array(0);
        0++;
        if (c["name"] == "achievement") {
          ach = c;
        }
      }
      while (ach.lines.get_length() > 0) {
        // get_length@552
        var l = ach.lines.array(0);
        0++;
        // field@15987
        var native = field(l["platforms"], platformId);
        if (native != null) {
          has = true;
          // set@533
          m.set(l["id"], native);
        }
      }
    }
    if (!has) {
      return null;
    }
    return m;
  }

  static function isUnlock(achID: <none>): Bool {
    load();
    // get@532
    var ach = mpman.$Achievement.userAch.get(achID);
    if (ach == null) {
      return false;
    }
    return ach.unlock;
  }

  static function nativeProgress(achID: <none>, currentValue: Int, maxValue: Int) {
    if (!mpman.$Api.platformReady) {
      try {
        // get_value@15807
        if (get_value(mpman.$Api.__platform) == null) {
        }
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Call nativeProgress() on a not ready platform : " + string(MPMan(null)))
      }
      // caught@2493
      var e = caught(thrown("Call nativeProgress() on a not ready platform : " + string(MPMan(null)))).__exceptionMessage();
      // string@388
      // exceptionStack@14810
      // toString@14286
      // __add__@21
      mpman.$Api.logError(string(e) + toString(exceptionStack(true)));
      return;
    }
    if (getNativeId() != null) {
    }
    achID = if (mpman.$Achievement.nativeNames != null) {
      // get@532
      mpman.$Achievement.nativeNames.get(achID);
    } else {
      achID;
    };
    if (achID != null) {
    }
    if (achID == "") {
      return;
    }
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      case 1:
        // indicateAchievementProgress@16181
      case 2:
      case 3:
      case 4:
      case 5:
      case 9:
    }
  }

  static function retryUnlockAll() {
    if (mpman.$Achievement.unlockAllOnce) {
      return;
    }
    mpman.$Achievement.unlockAllOnce = true;
    load();
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    if (MPMan(null).constructorIndex == 1) {
      // alloc_array@333
      // <none>@334
      var todo = <none>(alloc_array([missing expr], 0));
      if (mpman.$Achievement.userAch == null) {
      } else {
        if (mpman.$Achievement.userAch. == null) {
          mpman.$Achievement.userAch. = mpman.$Achievement.userAch;
        }
      }
      while (reg16.keys().hasNext()) {
        var k = reg16.keys().next();
        var v = mpman.$Achievement.userAch.get(k);
        if (v.unlock) {
          // push@64
        }
      }
      // alloc_bytes@14396
      alloc_bytes(8)[0 << 3] = 0;
      0++;
      // allocF64@57
      var totalTime = allocF64(alloc_bytes(8), 1);
      var oldTrace = steam.$Api.customTrace;
      // closure : <none>@37626
      steam.$Api.customTrace = (_: <none>) -> {
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var unlockNext = <none>(alloc_array([missing expr], 1));
      // closure capture
      <construct0>().0 = todo;
      // closure capture
      <construct0>().1 = totalTime;
      // closure capture
      <construct0>().2 = oldTrace;
      // closure capture
      <construct0>().3 = unlockNext;
      // closure : <none>@37627
      if (unlockNext.length <= 0) {
        // __expand@84
        unlockNext.__expand(0);
      }
      unlockNext.array[0] = (_: other) -> {
        // random@386
        var s = if (reg0.0.length <= random(reg0.0.length)) {
          null;
        } else {
          reg0.0.array[random(reg0.0.length)];
        };
        if (s == null) {
          steam.$Api.customTrace = reg0.2;
          return;
        }
        // remove@74
        var t0 = sys_time();
        try {
          // setAchievement@16192
        }
        steam.$Api.customTrace = reg0.2;
        if (reg0.1.length <= 0) {
          // __expand@196
          reg0.1.__expand(0);
        }
        reg0.1.bytes[0 << 3] = reg0.1.bytes[0 << 3] + sys_time() - t0;
        if (reg0.1.length <= 0) {
        }
        if (reg0.3.length <= 0) {
        }
        // delay@2867
      };
      if (unlockNext.length <= 0) {
      }
      // delay@2867
      return;
    }
    if (mpman.$Achievement.userAch == null) {
    } else {
      if (mpman.$Achievement.userAch. == null) {
        mpman.$Achievement.userAch. = mpman.$Achievement.userAch;
      }
    }
    while (reg16.keys().hasNext()) {
      k = reg16.keys().next();
      v = mpman.$Achievement.userAch.get(k);
      if (v.unlock) {
        // nativeUnlock@37620
        nativeUnlock(k);
      }
    }
  }

  static function hasAchievements(): Bool {
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      default:
        return false;
        return true;
        return true;
        return true;
        return true;
        return true;
        return true;
        return true;
    }
  }

  static function progressDelta(achID: <none>, delta: Int, maxValue: Int): Int {
    load();
    // get@532
    var a = mpman.$Achievement.userAch.get(achID);
    var value = if (a == null) {
      0;
    } else {
      a.value;
    };
    if (delta == 0) {
      return value;
    }
    // progress@37621
    return progress(achID, value + delta, maxValue);
  }

  static function save() {
    // setUserData@16320
    setUserData("$ACH", mpman.$Achievement.userAch);
  }

  static function nativeUnlock(achID: <none>) {
    if (!mpman.$Api.platformReady) {
      try {
        // get_value@15807
        if (get_value(mpman.$Api.__platform) == null) {
        }
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Call nativeUnlock() on a not ready platform : " + string(MPMan(null)))
      }
      // caught@2493
      var e = caught(thrown("Call nativeUnlock() on a not ready platform : " + string(MPMan(null)))).__exceptionMessage();
      // string@388
      // exceptionStack@14810
      // toString@14286
      // __add__@21
      mpman.$Api.logError(string(e) + toString(exceptionStack(true)));
      return;
    }
    if (getNativeId() != null) {
      if (mpman.$Achievement.nativeNames != null) {
        // get@532
        achID = mpman.$Achievement.nativeNames.get(achID);
      }
    }
    if (achID != null) {
    }
    if (achID == "") {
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
        mpman.$Api.logError("nativeUnlock() not implemented for platform " + string(MPMan(null)));
      case 1:
        // setAchievement@16192
      case 2:
      case 3:
      case 7:
      case 9:
      case 10:
      case 12:
    }
  }

  static function setNativeName(achID: <none>, nativeName: <none>) {
    if (mpman.$Achievement.nativeNames == null) {
      mpman.$Achievement.nativeNames = new haxe.ds.StringMap@137();
    }
    // set@533
    mpman.$Achievement.nativeNames.set(achID, nativeName);
  }

  static function getValue(achID: <none>): Int {
    load();
    // get@532
    var ach = mpman.$Achievement.userAch.get(achID);
    if (ach == null) {
      return 0;
    }
    return ach.value;
  }

  static function load() {
    if (mpman.$Achievement.loaded) {
      return;
    }
    if (mpman.$Achievement.nativeNames == null) {
      mpman.$Achievement.nativeNames = loadNativeNames();
    }
    if (mpman.$Achievement.userAch == null) {
      // getUserData@16319
      mpman.$Achievement.userAch = getUserData("$ACH", new haxe.ds.StringMap@137());
      // closure : <none>@37624
      // registerCleanup@16045
      registerCleanup(() -> {
        mpman.$Achievement.userAch = null;
        mpman.$Achievement.loaded = false;
      });
    }
    mpman.$Achievement.loaded = true;
  }
}

static function <none>() {
  mpman.$Achievement.userAch = null;
  mpman.$Achievement.loaded = false;
}

static function <none>(nativeName: haxe.ds.StringMap, _: <none>): <none> {
  // get@532
  if (nativeName.get(reg1) != null) {
    // get@532
    return nativeName.get(reg1);
  }
  return reg1;
}

static function <none>(_: <none>) {}

static function <none>(_: other) {
  // random@386
  var s = if (reg0.0.length <= random(reg0.0.length)) {
    null;
  } else {
    reg0.0.array[random(reg0.0.length)];
  };
  if (s == null) {
    steam.$Api.customTrace = reg0.2;
    return;
  }
  // remove@74
  var t0 = sys_time();
  try {
    // setAchievement@16192
  }
  steam.$Api.customTrace = reg0.2;
  if (reg0.1.length <= 0) {
    // __expand@196
    reg0.1.__expand(0);
  }
  reg0.1.bytes[0 << 3] = reg0.1.bytes[0 << 3] + sys_time() - t0;
  if (reg0.1.length <= 0) {
  }
  if (reg0.3.length <= 0) {
  }
  // delay@2867
}

