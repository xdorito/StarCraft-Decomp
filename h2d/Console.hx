// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class h2d.Console>

class h2d.$Console extends hl.Class {
  var HIDE_LOG_TIMEOUT: Float;

  dynamic function __constructor__(parent: h2d.Font, _: h2d.Object) {
    this.autoComplete = true;
    this.shortKeyChar = 47;
    this.errorColor = 12582912;
    this.logDY = 0;
    // __constructor__@3146
    __constructor__(this, parent);
    this.logTxt = new h2d.HtmlText@1117(font, this);
    // math_ceil@621
    this.height = math_ceil(this.logTxt.font.lineHeight) + 2;
    this.logTxt.posChanged = true;
    this.logTxt.x = 2;
    this.logTxt.dropShadow = {alpha: 0.5, color: 0, dx: 0, dy: 1};
    // set_visible@3102
    // alloc_array@333
    // <none>@334
    this.logs = <none>(alloc_array([missing expr], 0));
    this.logIndex = -1;
    this.bg = new h2d.Bitmap@1107([missing expr], this);
    // set_visible@3102
    this.hintTxt = new h2d.Text@1108(font, this.bg);
    this.hintTxt.posChanged = true;
    this.hintTxt.x = 2;
    this.hintTxt.posChanged = true;
    this.hintTxt.y = 1;
    this.hintTxt.alpha = 0.5;
    this.tf = new h2d.TextInput@2054(font, this.bg);
    // closure : handleKey@14160
    this.tf.onKeyDown = this.handleKey;
    // closure : handleCmdChange@14161
    this.tf.onChange = this.handleCmdChange;
    // closure : <none>@29182
    this.tf.onFocusLost = this.<none>;
    this.tf.posChanged = true;
    this.tf.x = 2;
    this.tf.posChanged = true;
    this.tf.y = 1;
    // set_textColor@8399
    // resetCommands@14147
    this.resetCommands();
  }
}

class h2d.$ConsoleArg extends hl.Enum {
  var ABool: other;
  var AFloat: other;
  var AInt: other;
  var AString: other;

  dynamic function AArray(): other {
    return AArray(reg0);
  }

  dynamic function AEnum(): other {
    return AEnum(reg0);
  }
}

static function <none>(_: h2d.Console, _: hxd.Event) {
  // hide@14157
  _.hide();
}

static function <none>(_: h2d.Console) {
  // alloc_array@333
  // <none>@334
  reg0.logs = <none>(alloc_array([missing expr], 0));
  // set_text@8414
}

static function <none>(_: h2d.Console): other {
  // keys@536
  return reg0.commands.keys();
}

static function <none>(endChar: other, _: <none>): <none> {
  var string = "";
  while (endChar.0.length > endChar.2.bytes[0 << 2]) {
    if (endChar.2.length <= 0) {
    }
    if (endChar.2.length <= 0) {
      // __expand@332
      endChar.2.__expand(0);
    }
    endChar.2.bytes[0 << 2]++;
    endChar.2.bytes[0 << 2] = endChar.2.bytes[0 << 2];
    // charAt@2
    if (endChar.1.length <= 0) {
      // __expand@84
      endChar.1.__expand(0);
    }
    endChar.1.array[0] = endChar.0.charAt(endChar.2.bytes[0 << 2]);
    if (endChar.1.length <= 0) {
    }
    if (endChar.1.array[0] == reg1) {
      if (endChar.2.length <= 0) {
        // __expand@332
        endChar.2.__expand(0);
      }
      endChar.2.bytes[0 << 2]++;
      endChar.2.bytes[0 << 2] = endChar.2.bytes[0 << 2];
      return string;
    }
    if (endChar.1.length <= 0) {
    }
    // __add__@21
    string = string + endChar.1.array[0];
  }
  return null;
}

static function <none>(v: other, t: <none>, name: other, loneArg: <none>, _: other): Dynamic {
  loneArg = if (reg4 == null) {
    false;
  } else {
    reg4;
  };
  switch (name.constructorIndex) {
    case 0:
      // parseInt@389
      var i = parseInt(t);
      if (i == null) {
        // __add__@21
        // __add__@21
        // __add__@21
        // log@14164
        v.2.log("" + t + " should be Int for argument " + loneArg, v.2.errorColor);
        return null;
      }
      return i;
      // parseFloat@390
      var f = parseFloat(t);
      // math_isnan@622
      if (math_isnan(f)) {
        // __add__@21
        // __add__@21
        // __add__@21
        // log@14164
        v.2.log("" + t + " should be Float for argument " + loneArg, v.2.errorColor);
        return null;
      }
      return f;
      if (loneArg) {
        if (v.1.length <= 0) {
        }
        // substr@8
        // trim@15799
        return trim(v.0.substr(v.1.array[0].length, null));
      }
      return t;
      if (t != null) {
        if (t.length == 1) {
          // string_compare@2484
        }
      }
      if (string_compare(t.bytes, "0", t.length) != 0) {
        if (t != null) {
          if (t.length == 5) {
            // string_compare@2484
          }
        }
        if (string_compare(t.bytes, "false", t.length) != 0) {
          if (t != null) {
            if (t.length == 1) {
              // string_compare@2484
            }
          }
        }
      }
      if (string_compare(t.bytes, "1", t.length) != 0) {
        if (t != null) {
          if (t.length == 4) {
            // string_compare@2484
          }
        }
        if (string_compare(t.bytes, "true", t.length) != 0) {
          // __add__@21
          // __add__@21
          // __add__@21
          // log@14164
          v.2.log("" + t + " should be Bool for argument " + loneArg, v.2.errorColor);
          return null;
          return false;
        }
      }
      return true;
      var values = name.0;
      var found = false;
      while (values.length > 0) {
        if (values.length <= 0) {
          var v2 = null;
        }
        v2 = values.array[0];
        0++;
        if (t == v2) {
          return v2;
        }
      }
      // __add__@21
      // __add__@21
      // join@61
      // __add__@21
      // __add__@21
      // __add__@21
      // log@14164
      v.2.log("" + t + " should be [" + values.join("|") + "] for argument " + loneArg, v.2.errorColor);
      return null;
      t = name.0;
      // __add__@21
      // log@14164
      v.2.log("Cannot have nested arrays for argument " + loneArg, null);
      return null;
  }
  return null;
}

