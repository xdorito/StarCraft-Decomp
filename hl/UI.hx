// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hl.$WinLog extends hl.Class {

  dynamic function __constructor__(width: <none>, height: Int, _: Int) {
    // ui_winlog_new@19275
    this.h = ui_winlog_new(title.bytes, width, height);
  }
}

class hl.$Button extends hl.Class {

  dynamic function __constructor__(text: hl.Window, _: <none>) {
    if (this.onClick == null) {
      // closure : onClick@19281
      this.onClick = this.onClick;
    }
    // closure : <none>@19282
    // ui_button_new@19279
    this.h = ui_button_new(parent.h, text.bytes, this.<none>);
  }
}

class hl.$UI extends hl.Class {

  dynamic function dialog(text: <none>, flags: Int): Bool {
    // ui_dialog@19284
    if (ui_dialog(title.bytes, text.bytes, flags) != 0) {
    }
    return false;
  }

  dynamic function loadFile(): <none> {
    // chooseFile@19289
    return chooseFile(false, opts);
  }

  dynamic function getClipboardText(): <none> {
    var t = ui_get_clipboard_text();
    if (t == null) {
      return null;
    }
    // fromUTF8@19
    return fromUTF8(t);
  }

  dynamic function chooseFile(opts: other): <none> {
    var out = new dynobj@10325();
    if (opts.fileName != null) {
      // absolutePath@438
      var file = absolutePath(opts.fileName);
      if (systemName() == "Windows") {
        // split@7
        // join@61
        file = file.split("/").join("\");
      }
      var dir = null;
      // isDirectory@442
      file = if (isDirectory(file)) {
        dir = file;
        null;
      } else {
        var path = new haxe.io.Path@10522(dir);
        dir = path.dir;
        if (path.ext == null) {
        } else {
          // __add__@21
        }
        // __add__@21
        path.file + "." + path.ext;
      };
      if (file != null) {
        out["fileName"] = file.bytes;
      }
      if (dir != null) {
        out["directory"] = dir.bytes;
      }
    }
    if (opts.title != null) {
      out["title"] = opts.title.bytes;
    }
    if (opts.filters != null) {
      // alloc_array@333
      var filters = alloc_array([missing expr], opts.filters.length * 2);
      var i = 0;
      while (opts.filters.length > 0) {
        if (opts.filters.length <= 0) {
          var f = null;
        }
        f = opts.filters.array[0];
        0++;
        reg21++;
        filters[i] = f.name.bytes;
        reg21++;
        // alloc_array@333
        // <none>@334
        while (f.exts.length > 0) {
          if (f.exts.length <= 0) {
            var e = null;
          }
          e = f.exts.array[0];
          0++;
          // __add__@21
          // push@64
        }
        // join@61
        filters[reg21] = <none>(alloc_array([missing expr], 0)).join(";").bytes;
      }
      out["filters"] = filters;
      out["filterIndex"] = opts.filterIndex;
    }
    if (opts.window != null) {
      out["window"] = opts.window.h;
    }
    // ui_choose_file@19291
    var str = ui_choose_file(save, out);
    if (str == null) {
      return null;
    }
    return null;
  }

  dynamic function setClipboardText(): Bool {
    if (text == null) {
      return false;
    }
    // toUtf8@11
    // ui_set_clipboard_text@19293
    return ui_set_clipboard_text(text.toUtf8());
  }

  dynamic function saveFile(): <none> {
    // chooseFile@19289
    return chooseFile(true, opts);
  }
}

class hl.Window {
  var h: other;

  function destroy() {
    // ui_win_destroy@19273
    ui_win_destroy(this.h);
  }
}

class hl._UI.$Sentinel_Impl_ extends hl.Class {

  dynamic function tick() {
    // ui_sentinel_tick@19303
    ui_sentinel_tick(this);
  }

  dynamic function set_pause(p: Bool): Bool {
    // ui_sentinel_pause@19301
    ui_sentinel_pause(this, p);
    return p;
  }

  dynamic function get_pause(): Bool {
    // ui_sentinel_is_paused@19299
    return ui_sentinel_is_paused(this);
  }

  dynamic function _hx_new(callback: Function): other {
    // ui_start_sentinel@19297
    return ui_start_sentinel(timeout, callback);
  }
}

class hl.WinLog extends hl.Window {

  static function __constructor__(title: hl.WinLog, width: <none>, height: Int, _: Int) {
    // ui_winlog_new@19275
    this.h = ui_winlog_new(title.bytes, width, height);
  }

  function setTextContent(autoScroll: <none>, _: other) {
    autoScroll = if (autoScroll == null) {
      false;
    } else {
      autoScroll;
    };
    // ui_winlog_set_text@19276
    ui_winlog_set_text(this.h, text.bytes, autoScroll);
  }
}

class hl.Button extends hl.Window {

  dynamic function onClick() {}

  static function __constructor__(parent: hl.Button, text: hl.Window, _: <none>) {
    if (this.onClick == null) {
      // closure : onClick@19281
      this.onClick = this.onClick;
    }
    // closure : <none>@19282
    // ui_button_new@19279
    this.h = ui_button_new(parent.h, text.bytes, this.<none>);
  }
}

class hl.UI {

  static function dialog(title: <none>, text: <none>, flags: Int): Bool {
    // ui_dialog@19284
    if (ui_dialog(title.bytes, text.bytes, flags) != 0) {
    }
    return false;
  }

  static function loadFile(opts: other): <none> {
    // chooseFile@19289
    return chooseFile(false, opts);
  }

  static function getClipboardText(): <none> {
    var t = ui_get_clipboard_text();
    if (t == null) {
      return null;
    }
    // fromUTF8@19
    return fromUTF8(t);
  }

  static function chooseFile(save: Bool, opts: other): <none> {
    var out = new dynobj@10325();
    if (opts.fileName != null) {
      // absolutePath@438
      var file = absolutePath(opts.fileName);
      if (systemName() == "Windows") {
        // split@7
        // join@61
        file = file.split("/").join("\");
      }
      var dir = null;
      // isDirectory@442
      file = if (isDirectory(file)) {
        dir = file;
        null;
      } else {
        var path = new haxe.io.Path@10522(dir);
        dir = path.dir;
        if (path.ext == null) {
        } else {
          // __add__@21
        }
        // __add__@21
        path.file + "." + path.ext;
      };
      if (file != null) {
        out["fileName"] = file.bytes;
      }
      if (dir != null) {
        out["directory"] = dir.bytes;
      }
    }
    if (opts.title != null) {
      out["title"] = opts.title.bytes;
    }
    if (opts.filters != null) {
      // alloc_array@333
      var filters = alloc_array([missing expr], opts.filters.length * 2);
      var i = 0;
      while (opts.filters.length > 0) {
        if (opts.filters.length <= 0) {
          var f = null;
        }
        f = opts.filters.array[0];
        0++;
        reg21++;
        filters[i] = f.name.bytes;
        reg21++;
        // alloc_array@333
        // <none>@334
        while (f.exts.length > 0) {
          if (f.exts.length <= 0) {
            var e = null;
          }
          e = f.exts.array[0];
          0++;
          // __add__@21
          // push@64
        }
        // join@61
        filters[reg21] = <none>(alloc_array([missing expr], 0)).join(";").bytes;
      }
      out["filters"] = filters;
      out["filterIndex"] = opts.filterIndex;
    }
    if (opts.window != null) {
      out["window"] = opts.window.h;
    }
    // ui_choose_file@19291
    var str = ui_choose_file(save, out);
    if (str == null) {
      return null;
    }
    return null;
  }

  static function setClipboardText(text: <none>): Bool {
    if (text == null) {
      return false;
    }
    // toUtf8@11
    // ui_set_clipboard_text@19293
    return ui_set_clipboard_text(text.toUtf8());
  }

  static function saveFile(opts: other): <none> {
    // chooseFile@19289
    return chooseFile(true, opts);
  }
}

static function <none>(_: hl.Button) {
  reg0.onClick();
}

