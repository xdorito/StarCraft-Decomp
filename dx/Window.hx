// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class dx.Window {
  var win: other;
  var id: Int;
  var title: <none>;
  var displayMode: Int;
  var visible: Bool;
  var displaySetting: other;
  var selectedMonitor: <none>;
  var vsync: Bool;
  var dragAndDropEnabled: Bool;
  var icon: other;
  static var windows: hl.types.ArrayObj;
  static var CW_USEDEFAULT: Int;
  static var HIDDEN: Int;
  static var RESIZABLE: Int;
  static var _UID: Int;

  static function getCurrentDisplaySetting(monitor: <none>, registry: other): other {
    registry = if (registry == null) {
      false;
    } else {
      registry;
    };
    if (monitor != null) {
    }
    // win_get_current_display_setting@27888
    return win_get_current_display_setting(null, registry);
  }

  static function detectKeyboardLayout(): <none> {
    // fromUTF8@19
    return fromUTF8(detect_keyboard_layout());
  }

  static function setCursorPositionGlobal(x: Int, y: Int): Bool {
    // set_cursor_pos@27883
    return set_cursor_pos(x, y);
  }

  static function __constructor__(title: dx.Window, width: <none>, height: Int, x: Int, y: other, windowFlags: other, _: other) {
    x = if (x == null) {
      -2147483648;
    } else {
      x;
    };
    y = if (y == null) {
      -2147483648;
    } else {
      y;
    };
    windowFlags = if (windowFlags == null) {
      2;
    } else {
      windowFlags;
    };
    this.icon = null;
    this.visible = true;
    // win_create_ex@27892
    this.win = win_create_ex(x, y, width, height, windowFlags);
    // set_title@3002
    // push@64
    this.vsync = true;
    dx.$Window._UID++;
    dx.$Window._UID = dx.$Window._UID;
    this.id = dx.$Window._UID;
  }

  static function getMonitors(): hl.types.ArrayObj {
    var last = null;
    // alloc_array@333
    // <none>@334
    while (win_get_monitors().length > 0) {
      var m = win_get_monitors()[0];
      0++;
    }
    return <none>(alloc_array([missing expr], 0));
  }

  static function getDisplaySettings(monitor: <none>): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var a = <none>(alloc_array([missing expr], 0));
    if (monitor != null) {
    }
    // win_get_display_settings@27884
    while (win_get_display_settings(null).length > 0) {
      var s = win_get_display_settings(null)[0];
      0++;
      // push@64
    }
    // closure : <none>@27885
    if ((a: other, b: other) -> {
      if (b.width > a.width) {
        return 1;
      }
      if (a.width > b.width) {
        return -1;
      }
      if (b.height > a.height) {
        return 1;
      }
      if (a.height > b.height) {
        return -1;
      }
      if (b.framerate > a.framerate) {
        return 1;
      }
      if (a.framerate > b.framerate) {
        return -1;
      }
      return 0;
    } == null) {
    } else {
      // closure : <none>@27886
    }
    // sort@68
    a.sort((a: other, b: other) -> {
      if (b.width > a.width) {
        return 1;
      }
      if (a.width > b.width) {
        return -1;
      }
      if (b.height > a.height) {
        return 1;
      }
      if (a.height > b.height) {
        return -1;
      }
      if (b.framerate > a.framerate) {
        return 1;
      }
      if (a.framerate > b.framerate) {
        return -1;
      }
      return 0;
    }.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var last = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    // <none>@334
    while (a.length > 0) {
      if (a.length <= 0) {
      }
      0++;
      // closure : <none>@27887
      if (last.<none>(a.array[0])) {
        // push@64
      }
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function set_title(_: <none>): <none> {
    // win_set_title@27894
    win_set_title(this.win, name.bytes);
    this.title = name;
    return name;
  }

  function set_displayMode(_: Int): Int {
    this.displayMode = mode;
    if (mode == 0) {
      if (this.selectedMonitor != null) {
      }
      // win_change_display_setting@27890
      // win_set_fullscreen@27895
      win_set_fullscreen(this.win, false);
    } else {
      if (mode == 2) {
        if (this.selectedMonitor != null) {
        }
        // win_change_display_setting@27890
        // win_set_fullscreen@27895
        win_set_fullscreen(this.win, true);
      } else {
        if (this.selectedMonitor != null) {
        }
        // win_change_display_setting@27890
        var r = win_change_display_setting(null, this.displaySetting);
        // win_set_fullscreen@27895
        win_set_fullscreen(this.win, true);
      }
    }
    return mode;
  }

  function set_visible(_: Bool): Bool {
    if (this.visible == b) {
      return b;
    }
    if (b) {
    }
    // win_resize@27901
    win_resize(this.win, 3);
    this.visible = b;
    return b;
  }

  function resize(height: Int, _: Int) {
    // win_set_size@27896
    win_set_size(this.win, width, height);
  }

  function setMinSize(height: Int, _: Int) {
    // win_set_min_size@27897
    win_set_min_size(this.win, width, height);
  }

  function setMaxSize(height: Int, _: Int) {
    // win_set_max_size@27898
    win_set_max_size(this.win, width, height);
  }

  function setPosition(y: Int, _: Int) {
    // win_set_position@27899
    win_set_position(this.win, x, y);
  }

  function setCursorPosition(y: Int, _: Int): Bool {
    // win_set_cursor_pos@27913
    return win_set_cursor_pos(this.win, x, y);
  }

  function setRelativeMouseMode(_: Bool): Bool {
    // win_set_relative_mouse_mode@27914
    return win_set_relative_mouse_mode(this.win, enabled);
  }

  function getRelativeMouseMode(): Bool {
    return win_get_relative_mouse_mode();
  }

  function captureMouseEvents(_: Bool) {
    if (enable) {
      // win_set_capture@27916
      win_set_capture(this.win);
    } else {
      win_release_capture();
    }
  }

  function center(_: other) {
    centerPrimary = if (centerPrimary == null) {
      true;
    } else {
      centerPrimary;
    };
    // win_center@27900
    win_center(this.win, centerPrimary);
  }

  function destroy() {
    // win_destroy@27909
    win_destroy(this.win);
    this.win = null;
    if (this.icon != null) {
      // destroy@27880
      destroy(this.icon);
      this.icon = null;
    }
    // remove@74
  }

  function maximize() {
    // win_resize@27901
    win_resize(this.win, 0);
  }

  function minimize() {
    // win_resize@27901
    win_resize(this.win, 1);
  }

  function restore() {
    // win_resize@27901
    win_resize(this.win, 2);
  }

  function focus() {
    // win_set_focus@27906
    win_set_focus(this.win);
  }

  function setIcon(height: Int, pixels: Int, _: hl.Bytes) {
    // create_icon@27879
    var newIcon = create_icon(width, height, pixels);
    if (newIcon == null) {
      return;
    }
    // win_set_icon@27920
    win_set_icon(this.win, newIcon);
    if (this.icon != null) {
      // destroy@27880
      destroy(this.icon);
    }
    this.icon = newIcon;
  }

  function getNextEvent(_: dx.Event): Bool {
    // win_get_next_event@27911
    return win_get_next_event(this.win, e);
  }

  function clipCursor(_: Bool) {
    // win_clip_cursor@27912
    win_clip_cursor(this.win, enable);
  }

  function setDarkMode(_: Bool) {
    // win_set_dark_mode@27910
    win_set_dark_mode(this.win, enable);
  }

  function getCurrentMonitor(): <none> {
    // win_get_monitor_from_window@27891
    return [missing expr];
  }

  function get_width(): Int {
    var w = 0;
    // win_get_size@27902
    win_get_size(this.win, w, null);
    return w;
  }

  function get_height(): Int {
    var h = 0;
    // win_get_size@27902
    win_get_size(this.win, null, h);
    return h;
  }

  function get_minWidth(): Int {
    var w = 0;
    // win_get_min_size@27903
    win_get_min_size(this.win, w, null);
    return w;
  }

  function get_minHeight(): Int {
    var h = 0;
    // win_get_min_size@27903
    win_get_min_size(this.win, null, h);
    return h;
  }

  function get_maxWidth(): Int {
    var w = 0;
    // win_get_max_size@27904
    win_get_max_size(this.win, w, null);
    return w;
  }

  function get_maxHeight(): Int {
    var h = 0;
    // win_get_max_size@27904
    win_get_max_size(this.win, null, h);
    return h;
  }

  function get_x(): Int {
    var x = 0;
    // win_get_position@27905
    win_get_position(this.win, x, null);
    return x;
  }

  function get_y(): Int {
    var y = 0;
    // win_get_position@27905
    win_get_position(this.win, null, y);
    return y;
  }

  function get_opacity(): Float {
    // win_get_opacity@27907
    return win_get_opacity(this.win);
  }

  function set_opacity(_: Float): Float {
    // win_set_opacity@27908
    return v;
  }

  function set_dragAndDropEnabled(_: Bool): Bool {
    // win_set_drag_accept_files@27918
    win_set_drag_accept_files(this.win, v);
    this.dragAndDropEnabled = v;
    return v;
  }
}

class dx.$Window extends hl.Class {
  var windows: hl.types.ArrayObj;
  var CW_USEDEFAULT: Int;
  var HIDDEN: Int;
  var RESIZABLE: Int;
  var _UID: Int;

  dynamic function getCurrentDisplaySetting(registry: other): other {
    registry = if (registry == null) {
      false;
    } else {
      registry;
    };
    if (monitor != null) {
    }
    // win_get_current_display_setting@27888
    return win_get_current_display_setting(null, registry);
  }

  dynamic function detectKeyboardLayout(): <none> {
    // fromUTF8@19
    return fromUTF8(detect_keyboard_layout());
  }

  dynamic function setCursorPositionGlobal(y: Int): Bool {
    // set_cursor_pos@27883
    return set_cursor_pos(x, y);
  }

  dynamic function __constructor__(width: <none>, height: Int, x: Int, y: other, windowFlags: other, _: other) {
    x = if (x == null) {
      -2147483648;
    } else {
      x;
    };
    y = if (y == null) {
      -2147483648;
    } else {
      y;
    };
    windowFlags = if (windowFlags == null) {
      2;
    } else {
      windowFlags;
    };
    this.icon = null;
    this.visible = true;
    // win_create_ex@27892
    this.win = win_create_ex(x, y, width, height, windowFlags);
    // set_title@3002
    // push@64
    this.vsync = true;
    dx.$Window._UID++;
    dx.$Window._UID = dx.$Window._UID;
    this.id = dx.$Window._UID;
  }

  dynamic function getMonitors(): hl.types.ArrayObj {
    var last = null;
    // alloc_array@333
    // <none>@334
    while (win_get_monitors().length > 0) {
      var m = win_get_monitors()[0];
      0++;
    }
    return <none>(alloc_array([missing expr], 0));
  }

  dynamic function getDisplaySettings(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var a = <none>(alloc_array([missing expr], 0));
    if (monitor != null) {
    }
    // win_get_display_settings@27884
    while (win_get_display_settings(null).length > 0) {
      var s = win_get_display_settings(null)[0];
      0++;
      // push@64
    }
    // closure : <none>@27885
    if ((a: other, b: other) -> {
      if (b.width > a.width) {
        return 1;
      }
      if (a.width > b.width) {
        return -1;
      }
      if (b.height > a.height) {
        return 1;
      }
      if (a.height > b.height) {
        return -1;
      }
      if (b.framerate > a.framerate) {
        return 1;
      }
      if (a.framerate > b.framerate) {
        return -1;
      }
      return 0;
    } == null) {
    } else {
      // closure : <none>@27886
    }
    // sort@68
    a.sort((a: other, b: other) -> {
      if (b.width > a.width) {
        return 1;
      }
      if (a.width > b.width) {
        return -1;
      }
      if (b.height > a.height) {
        return 1;
      }
      if (a.height > b.height) {
        return -1;
      }
      if (b.framerate > a.framerate) {
        return 1;
      }
      if (a.framerate > b.framerate) {
        return -1;
      }
      return 0;
    }.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var last = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    // <none>@334
    while (a.length > 0) {
      if (a.length <= 0) {
      }
      0++;
      // closure : <none>@27887
      if (last.<none>(a.array[0])) {
        // push@64
      }
    }
    return <none>(alloc_array([missing expr], 0));
  }
}

static function <none>(a: other, b: other): Int {
  if (b.width > a.width) {
    return 1;
  }
  if (a.width > b.width) {
    return -1;
  }
  if (b.height > a.height) {
    return 1;
  }
  if (a.height > b.height) {
    return -1;
  }
  if (b.framerate > a.framerate) {
    return 1;
  }
  if (a.framerate > b.framerate) {
    return -1;
  }
  return 0;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(e: hl.types.ArrayObj, _: other): Bool {
  if (e.length <= 0) {
  }
  if (e.array[0] == null) {
    if (e.length <= 0) {
      // __expand@84
      e.__expand(0);
    }
    e.array[0] = reg1;
    return true;
  }
  if (e.length <= 0) {
  }
  if (e.array[0].width == reg1.width) {
    if (e.length <= 0) {
    }
    if (e.array[0].height == reg1.height) {
      if (e.length <= 0) {
      }
      if (e.array[0].framerate == reg1.framerate) {
        return false;
      }
    }
  }
  if (e.length <= 0) {
    // __expand@84
    e.__expand(0);
  }
  e.array[0] = reg1;
  return true;
}

