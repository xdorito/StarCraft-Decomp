// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.InputMap {

  static function getIconKeyCode(ik: <none>): Int {
    // getIconInput@15758
    // getKeyCode@14394
    return getKeyCode(getIconInput(ik), null);
  }

  static function isPressed(act: <none>): Bool {
    // getKeyCode@14394
    // isPressed@15801
    return isPressed(getKeyCode(act, null));
  }

  static function getKeyInput(key: Int): <none> {
    var data = $Main.PREFS.inputMap;
    if (data != null) {
      if (data.keys == null) {
      } else {
        if (data.keys. == null) {
        }
      }
      while (new haxe.iterators.MapKeyValueIterator@12961(data.keys).hasNext()) {
        var ik = new haxe.iterators.MapKeyValueIterator@12961(data.keys).next().key;
        var k = new haxe.iterators.MapKeyValueIterator@12961(data.keys).next().value;
        if (k == key) {
          return ik;
        }
      }
    }
    // positionalRemapFromAzerty@15948
    key = positionalRemapFromAzerty(key);
    // getKeyName@14395
    var keyName = getKeyName(key);
    while ($Data.input.all.length > 0) {
      reg13++;
      if ($Data.input.all.length <= 0) {
        var i = null;
      }
      i = $Data.input.all.array[0];
      if (i.defaultKey == keyName) {
        return i.id;
      }
    }
    return null;
  }

  static function getIconInput(ik: <none>): <none> {
    // get@532
    // get_shortcut@1146
    return get_shortcut($Data.icon.byId.get(ik).props).id;
  }

  static function getKeyCode(inputKind: <none>, defaultOnly: other): Int {
    defaultOnly = if (defaultOnly == null) {
      false;
    } else {
      defaultOnly;
    };
    if (!defaultOnly) {
      var data = $Main.PREFS.inputMap;
      if (data != null) {
        // get@532
        var customKey = data.keys.get(inputKind);
        if (customKey != null) {
          return customKey;
        }
      }
    }
    // getDefaultKeyCode@42508
    var k = getDefaultKeyCode(inputKind);
    // isDefaultPositional@42509
    if (isDefaultPositional(inputKind)) {
      // positionalRemapFromAzerty@15948
      k = positionalRemapFromAzerty(k);
    }
    return k;
  }

  static function isDown(act: <none>): Bool {
    // getKeyCode@14394
    // isDown@15802
    return isDown(getKeyCode(act, null));
  }

  static function positionalRemapFromAzerty(key: Int): Int {
    var layout = getKeyboardLayout();
    switch (layout.constructorIndex) {
      case 0:
        switch (key) {
          case 65:
            return 81;
            return 65;
            return 90;
            return 87;
            return 9999;
            return 192;
        }
      case 1:
      case 2:
        switch (key) {
          case 65:
            return 81;
            return 65;
            return 89;
            return 90;
            return 87;
        }
      case 3:
        switch (key) {
          case 65:
            return 81;
            return 65;
        }
      case 4:
    }
    return key;
  }

  static function save() {
    savePrefs();
  }

  static function isKeySet(inputKind: <none>): Bool {
    var data = $Main.PREFS.inputMap;
    if (data != null) {
      // exists@534
    }
    if (data.keys.exists(inputKind)) {
    }
    return false;
  }

  static function isDefaultPositional(k: <none>): Bool {
    if (k != "Left") {
      if (k != "Right") {
        if (k != "Forward") {
          if (k != "Backward") {
          }
        }
      }
    }
    if (k != "MouseRelease") {
    }
    return true;
  }

  static function getDefaultKeyCode(inputKind: <none>): Int {
    // get@532
    var keyId = $Data.input.byId.get(inputKind);
    if (keyId == null) {
      if (inputKind == null) {
      }
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Invalid key " + inputKind);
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
      logError("spacecraft", getVersion(), "Invalid key " + inputKind, false, new dynobj@10325(), null, null);
      return -1;
    }
    var keyName = keyId.defaultKey;
    if (keyName == null) {
      return -1;
    }
    if (keyName.length == 1) {
      // charCodeAt@3
      return keyName.charCodeAt(0);
    }
    if (keyName == "Esc") {
      return 27;
    }
    // charCodeAt@3
    if (keyName.charCodeAt(0) != null) {
      if (keyName.charCodeAt(0) == 35) {
        // substr@8
        // parseInt@389
        return parseInt(keyName.substr(1, null));
      }
    }
    // toUpperCase@0
    // field@15987
    var f = field(hxd.$Key, keyName.toUpperCase());
    if (f != null) {
      return f;
    }
    // __add__@21
    // thrown@23
    throw thrown("Unknown key : " + keyName)
  }

  static function isReleased(act: <none>): Bool {
    // getKeyCode@14394
    // isReleased@15804
    return isReleased(getKeyCode(act, null));
  }

  static function setKeyCode(inputKind: <none>, k: Int) {
    var data = $Main.PREFS.inputMap;
    if (data == null) {
      data = {keys: new haxe.ds.StringMap@137()};
      $Main.PREFS.inputMap = data;
    }
    if (k != -1) {
      // set@533
      data.keys.set(inputKind, k);
    } else {
      // remove@535
    }
  }
}

