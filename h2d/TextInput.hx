// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.$TextInput extends hl.Class {

  dynamic function __constructor__(parent: h2d.Font, _: h2d.Object) {
    if (this.isWordLimit == null) {
      // closure : isWordLimit@12316
      this.isWordLimit = this.isWordLimit;
    }
    if (this.onSubmit == null) {
      // closure : onSubmit@12346
      this.onSubmit = this.onSubmit;
    }
    if (this.onOut == null) {
      // closure : onOut@12347
      this.onOut = this.onOut;
    }
    if (this.onOver == null) {
      // closure : onOver@12348
      this.onOver = this.onOver;
    }
    if (this.onMove == null) {
      // closure : onMove@12349
      this.onMove = this.onMove;
    }
    if (this.onClick == null) {
      // closure : onClick@12350
      this.onClick = this.onClick;
    }
    if (this.onPush == null) {
      // closure : onPush@12351
      this.onPush = this.onPush;
    }
    if (this.onRelease == null) {
      // closure : onRelease@12352
      this.onRelease = this.onRelease;
    }
    if (this.onKeyDown == null) {
      // closure : onKeyDown@12353
      this.onKeyDown = this.onKeyDown;
    }
    if (this.onKeyUp == null) {
      // closure : onKeyUp@12354
      this.onKeyUp = this.onKeyUp;
    }
    if (this.onTextInput == null) {
      // closure : onTextInput@12355
      this.onTextInput = this.onTextInput;
    }
    if (this.onFocus == null) {
      // closure : onFocus@12356
      this.onFocus = this.onFocus;
    }
    if (this.onFocusLost == null) {
      // closure : onFocusLost@12357
      this.onFocusLost = this.onFocusLost;
    }
    if (this.onChange == null) {
      // closure : onChange@12358
      this.onChange = this.onChange;
    }
    this.maxHistorySize = 100;
    this.lastClick = 0;
    this.lastChange = 0;
    // alloc_array@333
    // <none>@334
    this.redo = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.undo = <none>(alloc_array([missing expr], 0));
    this.scrollX = 0;
    this.constraintHeight = -1;
    this.cursorBlink = 0;
    this.useSoftwareKeyboard = true;
    this.canEdit = true;
    this.multiline = false;
    this.cursorBlinkTime = 0.5;
    this.cursorIndex = -1;
    // __constructor__@8403
    __constructor__(this, font, parent);
    this.trimTrailingSpaces = false;
    this.interactive = new h2d.Interactive@1075(0, 0, null, null);
    // closure : <none>@24296
    this.interactive.onPush = this.<none>;
    // closure : <none>@24298
    this.interactive.onKeyDown = this.<none>;
    // closure : <none>@24299
    this.interactive.onTextInput = this.<none>;
    // closure : <none>@24300
    this.interactive.onFocus = this.<none>;
    // closure : <none>@24301
    this.interactive.onFocusLost = this.<none>;
    // closure : <none>@24302
    this.interactive.onClick = this.<none>;
    // closure : <none>@24303
    this.interactive.onKeyUp = this.<none>;
    // closure : <none>@24304
    this.interactive.onRelease = this.<none>;
    // closure : <none>@24305
    this.interactive.onKeyUp = this.<none>;
    // closure : <none>@24306
    this.interactive.onMove = this.<none>;
    // closure : <none>@24307
    this.interactive.onOver = this.<none>;
    // closure : <none>@24308
    this.interactive.onOut = this.<none>;
    // closure : <none>@24309
    this.interactive.onWheel = (e: hxd.Event) -> {
      e.propagate = true;
    };
    // set_cursor@3757
    // addChildAt@3104
    this.addChildAt(this.interactive, 0);
  }

  dynamic function hideSoftwareKeyboard() {}

  dynamic function showSoftwareKeyboard() {}
}

// <failed to decompile class h2d.TextInput>

static function <none>(e: other, _: hxd.Event) {
  e.2.x = reg1.relX;
  e.2.y = reg1.relY;
  // globalToLocal@3100
  // textPos@12336
  var index = e.0.textPos(e.2.x, e.2.y);
  if (index == e.1) {
    e.0.selectionRange = null;
  } else {
    if (e.1 > index) {
      e.0.selectionRange = {length: e.1 - index, start: index};
    } else {
      e.0.selectionRange = {length: index - e.1, start: e.1};
    }
  }
  e.0.cursorIndex = index;
  // onCursorChange@12343
  e.0.onCursorChange();
  if (reg1.kind != [unknown enum variant]) {
    // getScene@3101
  }
  if (e.0.getScene() != e.3) {
    // stopCapture@3188
    e.3.stopCapture();
  }
}

static function <none>(e: h2d.TextInput, _: hxd.Event) {
  e.onPush(reg1);
  if (!reg1.cancel) {
    if (reg1.button == 0) {
      // hasFocus@3766
      if (!e.interactive.hasFocus()) {
        reg1.kind = [unknown enum variant];
        e.onFocus(reg1);
        reg1.kind = [unknown enum variant];
        if (reg1.cancel) {
          return;
        }
        // focus@3763
        e.interactive.focus();
      }
      e.cursorBlink = 0;
      // textPos@12336
      var startIndex = e.textPos(reg1.relX, reg1.relY);
      if (e.cursorIndex == startIndex) {
      }
      if (e.selectionRange != null) {
        e.cursorIndex = startIndex;
        e.selectionRange = null;
        // onCursorChange@12343
        e.onCursorChange();
      }
      var pt = new h2d.col.PointImpl@447(0, 0);
      // getScene@3101
      var scene = e.getScene();
      if (scene == null) {
        return;
      }
      // closure capture
      <construct0>().0 = e;
      // closure capture
      <construct0>().1 = startIndex;
      // closure capture
      <construct0>().2 = pt;
      // closure capture
      <construct0>().3 = scene;
      // closure : <none>@24297
      // startCapture@3187
      scene.startCapture((e: other, _: hxd.Event) -> {
        e.2.x = reg1.relX;
        e.2.y = reg1.relY;
        // globalToLocal@3100
        // textPos@12336
        var index = e.0.textPos(e.2.x, e.2.y);
        if (index == e.1) {
          e.0.selectionRange = null;
        } else {
          if (e.1 > index) {
            e.0.selectionRange = {length: e.1 - index, start: index};
          } else {
            e.0.selectionRange = {length: index - e.1, start: e.1};
          }
        }
        e.0.cursorIndex = index;
        // onCursorChange@12343
        e.0.onCursorChange();
        if (reg1.kind != [unknown enum variant]) {
          // getScene@3101
        }
        if (e.0.getScene() != e.3) {
          // stopCapture@3188
          e.3.stopCapture();
        }
      }, null, null);
    }
  }
}

static function <none>(e: h2d.TextInput, _: hxd.Event) {
  e.onKeyDown(reg1);
  // handleKey@12310
  e.handleKey(reg1);
}

static function <none>(e: h2d.TextInput, _: hxd.Event) {
  e.onTextInput(reg1);
  // handleKey@12310
  e.handleKey(reg1);
}

static function <none>(e: h2d.TextInput, _: hxd.Event) {
  e.onFocus(reg1);
  if (e.useSoftwareKeyboard) {
    if (e.canEdit) {
      h2d.$TextInput.showSoftwareKeyboard(e);
    }
  }
}

static function <none>(e: h2d.TextInput, _: hxd.Event) {
  e.onFocusLost(reg1);
  if (!reg1.cancel) {
    // onBlur@12342
    e.onBlur();
  }
}

static function <none>(e: h2d.TextInput, _: hxd.Event) {
  e.onClick(reg1);
  if (reg1.cancel) {
    return;
  }
  var t = sys_time();
  // getTextLength@12325
  if (e.getTextLength() != 0) {
    // getWordStart@12318
    var start = e.getWordStart();
    // getWordStart@12318
    // getWordEnd@12317
    e.selectionRange = {length: e.getWordEnd() - start, start: e.getWordStart()};
    e.cursorIndex = e.selectionRange.start + e.selectionRange.length;
  }
  e.lastClick = t;
}

static function <none>(e: h2d.TextInput, _: hxd.Event) {
  e.onKeyUp(reg1);
}

static function <none>(e: h2d.TextInput, _: hxd.Event) {
  e.onRelease(reg1);
}

static function <none>(e: h2d.TextInput, _: hxd.Event) {
  e.onKeyUp(reg1);
}

static function <none>(e: h2d.TextInput, _: hxd.Event) {
  e.onMove(reg1);
}

static function <none>(e: h2d.TextInput, _: hxd.Event) {
  e.onOver(reg1);
}

static function <none>(e: h2d.TextInput, _: hxd.Event) {
  e.onOut(reg1);
}

static function <none>(e: hxd.Event) {
  e.propagate = true;
}

