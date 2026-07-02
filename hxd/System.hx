// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.System {
  static var platform: other;
  static var setCursor: Function;
  static var loopFunc: Function;
  static var dismissErrors: Bool;
  static var sentinel: other;
  static var mainThread: sys.thread.Thread;
  static var currentNativeCursor: other;
  static var currentCustomCursor: hxd.CustomCursor;
  static var cursorVisible: Bool;
  static var allowLCID: Bool;
  static var lcidMapping: haxe.ds.StringMap;
  static var _lang: <none>;
  static var _loc: <none>;
  static var _: Bool;

  static function updateCursor() {
    if (hxd.$System.currentCustomCursor != null) {
      // update@3081
      var change = hxd.$System.currentCustomCursor.update(hxd.$Timer.elapsedTime);
      if (change != -1) {
        if (hxd.$System.currentCustomCursor.alloc.length <= change) {
        }
        // set@19331
        set(hxd.$System.currentCustomCursor.alloc.array[change]);
      }
    }
  }

  static function get_allowTimeout(): Bool {
    // get_pause@19298
    return !get_pause(hxd.$System.sentinel);
  }

  static function start(init: Function) {
    timeoutTick();
    hxd.$Window.inst = hxd.$System.createWindow();
    init();
    timeoutTick();
    // closure : runMainLoop@16493
    // delay@2867
  }

  static function get_screenDPI(): Int {
    return 72;
  }

  static function getCurrentLoop(): Function {
    return hxd.$System.loopFunc;
  }

  static function timeoutTick() {
    // tick@19302
    tick(hxd.$System.sentinel);
  }

  static function setNativeCursor(c: other) {
    // type_enum_eq@16377
    if (type_enum_eq(c, hxd.$System.currentNativeCursor)) {
      return;
    }
    hxd.$System.currentNativeCursor = c;
    hxd.$System.currentCustomCursor = null;
    if (c == [unknown enum variant]) {
      hxd.$System.cursorVisible = false;
      // show_cursor@19333
      show_cursor(false);
      return;
    }
    switch (c.constructorIndex) {
      case 0:
        // load_cursor@19327
        var cur = load_cursor(32512);
      case 1:
        // load_cursor@19327
        cur = load_cursor(32649);
      case 2:
        // load_cursor@19327
        cur = load_cursor(32646);
      case 3:
        // load_cursor@19327
        cur = load_cursor(32513);
      case 4:
        // thrown@23
        throw thrown("assert")
        // load_cursor@19327
        cur = load_cursor(32645);
      case 6:
        // load_cursor@19327
        cur = load_cursor(32644);
      case 7:
        // load_cursor@19327
        cur = load_cursor(32642);
      case 8:
        // load_cursor@19327
        cur = load_cursor(32643);
      case 9:
        c = c.0;
        if (c.alloc == null) {
          c.alloc = new hl.types.ArrayObj@45();
          while (c.frames.length > 0) {
            if (c.frames.length <= 0) {
              var frame = null;
            }
            frame = c.frames.array[0];
            0++;
            // getPixels@2946
            var pixels = frame.getPixels();
            // convert@2911
            pixels.convert([unknown enum variant]);
            // create_cursor@19328
            // push@64
            // dispose@2916
            pixels.dispose();
          }
        }
        if (c.frames.length > 1) {
          hxd.$System.currentCustomCursor = c;
          // reset@3080
          c.reset();
        }
        if (c.alloc.length <= c.frameIndex) {
        }
        cur = c.alloc.array[c.frameIndex];
      case 10:
        // thrown@23
        throw thrown("assert")
    }
    // set@19331
    set(cur);
    if (!hxd.$System.cursorVisible) {
      hxd.$System.cursorVisible = true;
      // show_cursor@19333
      show_cursor(true);
    }
  }

  static function getClipboardText(): <none> {
    return getClipboardText();
  }

  static function getDeviceName(): <none> {
    // __add__@21
    return "PC/" + getDeviceName();
  }

  static function getLocale(): <none> {
    if (hxd.$System._loc == null) {
      // makePath@436
      var str = makePath(sys_locale());
      if (str == null) {
        str = "en";
      }
      // split@613
      if (new EReg@256("[.@]", "g").split(str).length <= 0) {
      }
      hxd.$System._loc = new EReg@256("[.@]", "g").split(str).array[0];
      // replace@614
      hxd.$System._loc = new EReg@256("_", "g").replace(hxd.$System._loc, "-");
    }
    return hxd.$System._loc;
  }

  static function get_width(): Int {
    return get_screen_width();
  }

  static function get_platform(): other {
    return [unknown enum variant];
  }

  static function getKeyboardLayout(): other {
    var layoutStr = null;
    layoutStr = detectKeyboardLayout();
    if (layoutStr == null) {
      return [unknown enum variant];
    }
    if (layoutStr != null) {
      if (layoutStr.length == 6) {
        // string_compare@2484
      }
    }
    if (string_compare(layoutStr.bytes, "azerty", layoutStr.length) != 0) {
      if (layoutStr != null) {
        if (layoutStr.length == 6) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(layoutStr.bytes, "qwerty", layoutStr.length) != 0) {
      if (layoutStr != null) {
        if (layoutStr.length == 6) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(layoutStr.bytes, "qwertz", layoutStr.length) != 0) {
      if (layoutStr != null) {
        if (layoutStr.length == 6) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(layoutStr.bytes, "qzerty", layoutStr.length) != 0) {
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
    }
    return [unknown enum variant];
  }

  static function exit() {
    try {
      // sys_exit@402
      sys_exit(0);
    }
    exit();
  }

  static function getValue(s: other): Bool {
    switch (s.constructorIndex) {
      case 0:
        if (get_platform() != [unknown enum variant]) {
        }
        if (get_platform() != [unknown enum variant]) {
        }
        return true;
        if (get_platform() == [unknown enum variant]) {
        }
        return false;
        if (get_platform() != [unknown enum variant]) {
        }
        if (get_platform() != [unknown enum variant]) {
        }
        return true;
    }
    return false;
  }

  static function openURL(url: <none>) {
    if (systemName() != null) {
      if (systemName().length == 5) {
        // string_compare@2484
      }
    }
    if (string_compare(systemName().bytes, "Linux", systemName().length) != 0) {
      if (systemName() != null) {
        if (systemName().length == 3) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(systemName().bytes, "Mac", systemName().length) != 0) {
      if (systemName() != null) {
        if (systemName().length == 7) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(systemName().bytes, "Windows", systemName().length) != 0) {
      if (systemName() != null) {
        if (systemName().length == 7) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(systemName().bytes, "Android", systemName().length) != 0) {
      if (systemName() != null) {
        if (systemName().length == 3) {
          // string_compare@2484
        }
      }
      if (string_compare(systemName().bytes, "iOS", systemName().length) != 0) {
        if (systemName() != null) {
          if (systemName().length == 4) {
            // string_compare@2484
          }
        }
        if (string_compare(systemName().bytes, "tvOS", systemName().length) != 0) {
        } else {
          // __add__@21
          // command@459
          // __add__@21
          // command@459
          // __add__@21
          // command@459
        }
      }
    }
  }

  static function runMainLoop() {
    // closure : <none>@19337
    var reportError = (e: Dynamic) -> {
      // isOfType@387
      if (isOfType(e, haxe.$Exception)) {
      }
      hxd.$System.reportError(new haxe.Exception@262([missing expr], null, reg4));
    };
    while (isAlive()) {
      try {
        // set_error_handler@16392
        set_error_handler(reportError);
        // loopOnce@2841
        hxd.$System.mainThread.events.loopOnce(null);
        mainLoop();
      }
      // set_error_handler@16392
      set_error_handler(null);
    }
    // sys_exit@402
    sys_exit(0);
  }

  static function get_lang(): <none> {
    if (hxd.$System._lang == null) {
      var loc = getLocale();
      if (hxd.$System.allowLCID) {
        // exists@534
      }
      if (hxd.$System.lcidMapping.exists(loc)) {
        // get@532
        hxd.$System._lang = hxd.$System.lcidMapping.get(loc);
      } else {
        // split@7
        if (loc.split("-").length <= 0) {
        }
        hxd.$System._lang = loc.split("-").array[0];
      }
    }
    return hxd.$System._lang;
  }

  static function getDefaultFrameRate(): Float {
    return 60;
  }

  static function set_allowTimeout(b: Bool): Bool {
    // set_pause@19300
    return set_pause(hxd.$System.sentinel, !b);
  }

  static function setClipboardText(text: <none>): Bool {
    // setClipboardText@19292
    return setClipboardText(text);
  }

  static function setLoop(f: Function) {
    hxd.$System.loopFunc = f;
  }

  static function createWindow(): hxd.Window {
    var width = 800;
    var height = 600;
    var size = "1360x768";
    var title = "SpaceCraft";
    var fixed = false;
    if (title == null) {
      title = "";
    }
    if (size != null) {
      // split@7
      var p = size.split("x");
      if (p.length <= 0) {
      }
      // parseInt@389
      width = parseInt(p.array[0]);
      if (p.length <= 1) {
      }
      // parseInt@389
      height = parseInt(p.array[1]);
    }
    new dynobj@10325()["fixed"] = fixed;
    return new hxd.Window@324(title, width, height, new dynobj@10325());
  }

  static function onKeyboardLayoutChange() {}

  static function get_height(): Int {
    return get_screen_height();
  }

  static function mainLoop() {
    // closure : dispatchEvent@3055
    // processEvents@19335
    timeoutTick();
    if (hxd.$System.loopFunc != null) {
      hxd.$System.loopFunc();
    }
    var cur = h3d.$Engine.CURRENT;
    if (cur != null) {
      if (cur.ready) {
        // event@19336
        event(-1, null);
        cur.driver.<field31>();
        // event@19336
        event(0, null);
        // event@19336
        event(-2, null);
      }
    }
  }

  static function isAlive(): Bool {
    return hasWindow();
  }

  static function reportError(e: Dynamic) {
    // check@14
    var exc = if (haxe.$Exception.check(e)) {
      e;
    } else {
      null;
    };
    if (exc != null) {
      // get_stack@2491
    } else {
      // exceptionStack@14810
    }
    // toString@14286
    var stack = toString(exceptionStack(null));
    try {
      // string@388
      var err = string(e);
    }
    err = "????";
    try {
      // __add__@21
      // __add__@21
      // writeString@476
      stderr().writeString(err + stack + "
", null);
    }
    if (systemName() != "Windows") {
      return;
    }
    if (hxd.$System.dismissErrors) {
      return;
    }
    var f = new hl.WinLog@11940("Uncaught Exception", 500, 400);
    // __add__@21
    // __add__@21
    // setTextContent@19278
    f.setTextContent(err + "
" + stack, null);
    var but = new hl.Button@11943(f, "Continue");
    // closure : <none>@19338
    but.onClick = () -> {
      ui_stop_loop();
    };
    but = new hl.Button@11943(f, "Dismiss all");
    // closure : <none>@19339
    but.onClick = () -> {
      hxd.$System.dismissErrors = true;
      ui_stop_loop();
    };
    but = new hl.Button@11943(f, "Exit");
    // closure : <none>@19340
    but.onClick = () -> {
      // sys_exit@402
      sys_exit(0);
    };
    while (ui_loop(true) != 2) {
      // ui_loop@19286
      timeoutTick();
    }
    // destroy@19274
    f.destroy();
  }

  static function onReload() {}
}

