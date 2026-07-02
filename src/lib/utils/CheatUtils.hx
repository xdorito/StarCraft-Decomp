// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.utils.$CheatUtils extends hl.Class {

  dynamic function storageBypass(): Bool {
    // hasCheat@6951
    return p.hasCheat([unknown enum variant]);
  }

  dynamic function addFlagCommands() {
    // allEnums@16382
    while (allEnums(lib.utils.$PlayerCheatFlags).length > 0) {
      if (allEnums(lib.utils.$PlayerCheatFlags).length <= 0) {
        var a = null;
      }
      a = allEnums(lib.utils.$PlayerCheatFlags).array[0];
      0++;
      // enumConstructor@16378
      var flagName = enumConstructor(a);
      // toLowerCase@1
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = {name: "rawValue", opt: true, t: [unknown enum variant]};
      // <none>@334
      // closure capture
      <construct0>().0 = console;
      // closure capture
      <construct0>().1 = flagName;
      // closure : <none>@37195
      // addCommand@14148
      addCommand(console, flagName.toLowerCase(), null, <none>(alloc_array([missing expr], 1)), (rawValue: other, _: other) -> {
        // createEnum@16345
        var flagValue = createEnum(lib.utils.$PlayerCheatFlags, rawValue.1, null);
        var value = reg1;
        if (value == null) {
          if ($Game._inst != null) {
          }
          if (null != null) {
            // hasCheat@6951
          }
          value = !null;
        }
        if ($Game._inst != null) {
        }
        // setAdminFlag@15947
        var result = setAdminFlag(null, flagValue, value);
        if (result) {
          // __add__@21
          // __add__@21
          // string@388
          // __add__@21
          // log@14164
          rawValue.0.log("flag " + rawValue.1 + " set to " + string(value), null);
        }
      });
    }
  }

  dynamic function bypassSequence(): Bool {
    if (!get_isAdmin()) {
      return false;
    }
    if (keys == null) {
      // isPressed@15801
      return isPressed(32);
    }
    while (keys.length > 0) {
      if (keys.length <= 0) {
        var k = 0;
      }
      k = keys.bytes[0 << 2];
      0++;
      // isPressed@15801
      if (isPressed(k)) {
        return true;
      }
    }
    return false;
  }

  dynamic function setAdminFlag(flag: other, value: Bool): Bool {
    if (!get_isAdmin()) {
      return false;
    }
    if (player == null) {
      return false;
    }
    var currentFlags = player.cheatFlags;
    var newFlags = if (value) {
      currentFlags || 1 << flag.constructorIndex;
    } else {
      currentFlags && -1 - 1 << flag.constructorIndex;
    };
    player.cheatFlags = newFlags;
    // adminSetFlags@7099
    player.adminSetFlags(newFlags);
    return true;
  }
}

static function <none>(rawValue: other, _: other) {
  // createEnum@16345
  var flagValue = createEnum(lib.utils.$PlayerCheatFlags, rawValue.1, null);
  var value = reg1;
  if (value == null) {
    if ($Game._inst != null) {
    }
    if (null != null) {
      // hasCheat@6951
    }
    value = !null;
  }
  if ($Game._inst != null) {
  }
  // setAdminFlag@15947
  var result = setAdminFlag(null, flagValue, value);
  if (result) {
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // log@14164
    rawValue.0.log("flag " + rawValue.1 + " set to " + string(value), null);
  }
}

