// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class $SysError extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    this.msg = msg;
  }
}

class $Sys extends hl.Class {
  var utf8Path: Bool;
  var sys_program_path: <none>;

  dynamic function println() {
    // string@388
    // sys_print@477
    sys_print(string(v).bytes);
    // sys_print@477
    sys_print("
".bytes);
  }

  dynamic function stderr(): haxe.io.Output {
    return new sys.io.FileOutput@8691(file_stderr());
  }

  dynamic function getEnv(): <none> {
    // getPath@409
    // sys_get_env@485
    var v = sys_get_env(getPath(s));
    if (v == null) {
      return null;
    }
    // makePath@436
    return makePath(v);
  }

  dynamic function getCwd(): <none> {
    // makePath@436
    return makePath(sys_get_cwd());
  }

  dynamic function command(args: hl.types.ArrayObj): Int {
    var code = 0;
    code = if (args == null) {
      // getPath@409
      // sys_command@489
      sys_command(getPath(cmd));
    } else {
      if (systemName() == "Windows") {
        // alloc_array@333
        // <none>@334
        // alloc_array@333
        // replace@490
        alloc_array([missing expr], 1)[0] = replace(cmd, "/", "\");
        // <none>@334
        // concat@60
        while (<none>(alloc_array([missing expr], 1)).concat(args).length > 0) {
          if (<none>(alloc_array([missing expr], 1)).concat(args).length <= 0) {
            var a = null;
          }
          a = <none>(alloc_array([missing expr], 1)).concat(args).array[0];
          0++;
          // quoteWinArg@491
          // push@64
        }
        // join@61
        cmd = <none>(alloc_array([missing expr], 0)).join(" ");
        // getPath@409
        // sys_command@489
        sys_command(getPath(cmd));
      } else {
        // closure : quoteUnixArg@492
        // alloc_array@333
        // <none>@334
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = cmd;
        // <none>@334
        // concat@60
        while (<none>(alloc_array([missing expr], 1)).concat(args).length > 0) {
          if (<none>(alloc_array([missing expr], 1)).concat(args).length <= 0) {
          }
          0++;
          // push@64
        }
        // join@61
        cmd = <none>(alloc_array([missing expr], 0)).join(" ");
        // getPath@409
        // sys_command@489
        sys_command(getPath(cmd));
      };
    };
    return code;
  }

  dynamic function getPath(): hl.Bytes {
    if ($Sys.utf8Path) {
      // utf16_to_utf8@335
      return utf16_to_utf8(s.bytes, 0, null);
    }
    return s.bytes;
  }

  dynamic function systemName(): <none> {
    return [missing expr];
  }

  dynamic function programPath(): <none> {
    return $Sys.sys_program_path;
  }

  dynamic function makePath(): <none> {
    if (b == null) {
      return null;
    }
    if ($Sys.utf8Path) {
      // fromUTF8@19
      return fromUTF8(b);
    }
    return fromUTF8(b);
  }

  dynamic function print() {
    // string@388
    // sys_print@477
    sys_print(string(v).bytes);
  }

  dynamic function args(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while (sys_args().length > 0) {
      var a = sys_args()[0];
      0++;
      // makePath@436
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }
}

class SysError {
  var msg: <none>;

  static function __constructor__(msg: SysError, _: <none>) {
    this.msg = msg;
  }

  function toString(): <none> {
    // __add__@21
    // __add__@21
    return "SysError(" + this.msg + ")";
  }

  function __string(): hl.Bytes {
    // toString@414
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class Sys {
  static var utf8Path: Bool;
  static var sys_program_path: <none>;

  static function println(v: Dynamic) {
    // string@388
    // sys_print@477
    sys_print(string(v).bytes);
    // sys_print@477
    sys_print("
".bytes);
  }

  static function stderr(): haxe.io.Output {
    return new sys.io.FileOutput@8691(file_stderr());
  }

  static function getEnv(s: <none>): <none> {
    // getPath@409
    // sys_get_env@485
    var v = sys_get_env(getPath(s));
    if (v == null) {
      return null;
    }
    // makePath@436
    return makePath(v);
  }

  static function getCwd(): <none> {
    // makePath@436
    return makePath(sys_get_cwd());
  }

  static function command(cmd: <none>, args: hl.types.ArrayObj): Int {
    var code = 0;
    code = if (args == null) {
      // getPath@409
      // sys_command@489
      sys_command(getPath(cmd));
    } else {
      if (systemName() == "Windows") {
        // alloc_array@333
        // <none>@334
        // alloc_array@333
        // replace@490
        alloc_array([missing expr], 1)[0] = replace(cmd, "/", "\");
        // <none>@334
        // concat@60
        while (<none>(alloc_array([missing expr], 1)).concat(args).length > 0) {
          if (<none>(alloc_array([missing expr], 1)).concat(args).length <= 0) {
            var a = null;
          }
          a = <none>(alloc_array([missing expr], 1)).concat(args).array[0];
          0++;
          // quoteWinArg@491
          // push@64
        }
        // join@61
        cmd = <none>(alloc_array([missing expr], 0)).join(" ");
        // getPath@409
        // sys_command@489
        sys_command(getPath(cmd));
      } else {
        // closure : quoteUnixArg@492
        // alloc_array@333
        // <none>@334
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = cmd;
        // <none>@334
        // concat@60
        while (<none>(alloc_array([missing expr], 1)).concat(args).length > 0) {
          if (<none>(alloc_array([missing expr], 1)).concat(args).length <= 0) {
          }
          0++;
          // push@64
        }
        // join@61
        cmd = <none>(alloc_array([missing expr], 0)).join(" ");
        // getPath@409
        // sys_command@489
        sys_command(getPath(cmd));
      };
    };
    return code;
  }

  static function getPath(s: <none>): hl.Bytes {
    if ($Sys.utf8Path) {
      // utf16_to_utf8@335
      return utf16_to_utf8(s.bytes, 0, null);
    }
    return s.bytes;
  }

  static function systemName(): <none> {
    return [missing expr];
  }

  static function programPath(): <none> {
    return $Sys.sys_program_path;
  }

  static function makePath(b: hl.Bytes): <none> {
    if (b == null) {
      return null;
    }
    if ($Sys.utf8Path) {
      // fromUTF8@19
      return fromUTF8(b);
    }
    return fromUTF8(b);
  }

  static function print(v: Dynamic) {
    // string@388
    // sys_print@477
    sys_print(string(v).bytes);
  }

  static function args(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while (sys_args().length > 0) {
      var a = sys_args()[0];
      0++;
      // makePath@436
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }
}

static function <none>(): <none> {
  var hlFile = sys_hl_file();
  if (hlFile == null) {
    // makePath@436
    return makePath(sys_exe_path());
  }
  // makePath@436
  // fullPath@435
  return fullPath(makePath(hlFile));
}

