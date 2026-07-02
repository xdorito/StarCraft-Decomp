// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class sys.io.$Process extends hl.Class {
  var isWin: Bool;

  dynamic function __constructor__(args: <none>, detached: hl.types.ArrayObj, _: other) {
    var runCmd = cmd;
    if (sys.io.$Process.isWin) {
      var b = new StringBuf@3665();
      if (args == null) {
        // getEnv@457
        var exe = getEnv("COMSPEC");
        if (exe == null) {
          exe = "cmd.exe";
        }
        // add@377
        b.add(""");
        // add@377
        b.add(exe);
        // add@377
        b.add("" /C "");
        // add@377
        b.add(runCmd);
        // addChar@379
        b.addChar(34);
      } else {
        // addChar@379
        b.addChar(34);
        // add@377
        b.add(runCmd);
        // addChar@379
        b.addChar(34);
        while (args.length > 0) {
          if (args.length <= 0) {
            var a = null;
          }
          a = args.array[0];
          0++;
          // add@377
          b.add(" "");
          var bsCount = 0;
          while (a.length > 0) {
            var i = 0;
            i++;
            switch (i << 1) {
              default:
                var c = i << 1;
                i = 0;
                while (bsCount > i) {
                  i++;
                  // addChar@379
                  b.addChar(92);
                }
                bsCount = 0;
                // addChar@379
                b.addChar(c);
              case 34:
                i = 0;
                while (bsCount * 2 > i) {
                  i++;
                  // addChar@379
                  b.addChar(92);
                }
                bsCount = 0;
                // add@377
                b.add("\"");
              case 92:
                bsCount++;
            }
          }
          i = 0;
          while (bsCount * 2 > i) {
            i++;
            // addChar@379
            b.addChar(92);
          }
          // addChar@379
          b.addChar(34);
        }
        args = null;
      }
      // toString@380
      runCmd = b.toString();
    }
    var aargs = null;
    if (args != null) {
      // alloc_array@333
      aargs = alloc_array([missing expr], args.length);
      while (args.length > 0) {
        i = 0;
        i++;
        if (args.length <= i) {
        }
        // getPath@409
        aargs[i] = getPath(args.array[i]);
      }
    }
    // getPath@409
    // process_run@42142
    this.p = process_run(getPath(runCmd), aargs, detached);
    if (this.p == null) {
      // thrown@23
      throw thrown(new SysError@10314("Process creation failure : "))
    }
    this.stdin = new sys.io._Process.Stdin@38064(this.p);
    this.stdout = new sys.io._Process.Stdout@38069(this.p, true);
    this.stderr = new sys.io._Process.Stdout@38069(this.p, false);
  }
}

class sys.io._Process.$Stdin extends hl.Class {

  dynamic function __constructor__(_: Dynamic) {
    this.p = p;
    // alloc@350
    this.buf = alloc(1);
  }
}

class sys.io._Process.$Stdout extends hl.Class {

  dynamic function __constructor__(out: other, _: Bool) {
    this.p = p;
    this.out = out;
    // alloc@350
    this.buf = alloc(1);
  }
}

class sys.io.Process {
  var p: other;
  var stdout: haxe.io.Input;
  var stderr: haxe.io.Input;
  var stdin: haxe.io.Output;
  static var isWin: Bool;

  static function __constructor__(cmd: sys.io.Process, args: <none>, detached: hl.types.ArrayObj, _: other) {
    var runCmd = cmd;
    if (sys.io.$Process.isWin) {
      var b = new StringBuf@3665();
      if (args == null) {
        // getEnv@457
        var exe = getEnv("COMSPEC");
        if (exe == null) {
          exe = "cmd.exe";
        }
        // add@377
        b.add(""");
        // add@377
        b.add(exe);
        // add@377
        b.add("" /C "");
        // add@377
        b.add(runCmd);
        // addChar@379
        b.addChar(34);
      } else {
        // addChar@379
        b.addChar(34);
        // add@377
        b.add(runCmd);
        // addChar@379
        b.addChar(34);
        while (args.length > 0) {
          if (args.length <= 0) {
            var a = null;
          }
          a = args.array[0];
          0++;
          // add@377
          b.add(" "");
          var bsCount = 0;
          while (a.length > 0) {
            var i = 0;
            i++;
            switch (i << 1) {
              default:
                var c = i << 1;
                i = 0;
                while (bsCount > i) {
                  i++;
                  // addChar@379
                  b.addChar(92);
                }
                bsCount = 0;
                // addChar@379
                b.addChar(c);
              case 34:
                i = 0;
                while (bsCount * 2 > i) {
                  i++;
                  // addChar@379
                  b.addChar(92);
                }
                bsCount = 0;
                // add@377
                b.add("\"");
              case 92:
                bsCount++;
            }
          }
          i = 0;
          while (bsCount * 2 > i) {
            i++;
            // addChar@379
            b.addChar(92);
          }
          // addChar@379
          b.addChar(34);
        }
        args = null;
      }
      // toString@380
      runCmd = b.toString();
    }
    var aargs = null;
    if (args != null) {
      // alloc_array@333
      aargs = alloc_array([missing expr], args.length);
      while (args.length > 0) {
        i = 0;
        i++;
        if (args.length <= i) {
        }
        // getPath@409
        aargs[i] = getPath(args.array[i]);
      }
    }
    // getPath@409
    // process_run@42142
    this.p = process_run(getPath(runCmd), aargs, detached);
    if (this.p == null) {
      // thrown@23
      throw thrown(new SysError@10314("Process creation failure : "))
    }
    this.stdin = new sys.io._Process.Stdin@38064(this.p);
    this.stdout = new sys.io._Process.Stdout@38069(this.p, true);
    this.stderr = new sys.io._Process.Stdout@38069(this.p, false);
  }

  function exitCode(_: other): other {
    block = if (block == null) {
      true;
    } else {
      block;
    };
    var running = false;
    if (block == false) {
    }
    // process_exit@42143
    var code = process_exit(this.p, null);
    if (block == false) {
      if (running) {
        return null;
      }
      return code;
    }
    return code;
  }
}

class sys.io._Process.Stdin extends haxe.io.Output {
  var p: Dynamic;
  var buf: haxe.io.Bytes;

  static function __constructor__(p: sys.io._Process.Stdin, _: Dynamic) {
    this.p = p;
    // alloc@350
    this.buf = alloc(1);
  }

  function close() {
    // close@464
    this.close();
    // process_stdin_close@42132
  }

  function writeByte(_: Int) {
    // set@352
    this.buf.set(0, c);
    // writeBytes@42136
  }

  function writeBytes(pos: haxe.io.Bytes, len: Int, _: Int): Int {
    // process_stdin_write@42131
    var v = process_stdin_write(this.p, new haxe.io.BytesDataImpl@54(buf.b, buf.length).bytes, pos, len);
    if (0 > v) {
      // thrown@23
      throw thrown(new haxe.io.Eof@10537())
    }
    return v;
  }
}

class sys.io._Process.Stdout extends haxe.io.Input {
  var p: other;
  var out: Bool;
  var buf: haxe.io.Bytes;

  static function __constructor__(p: sys.io._Process.Stdout, out: other, _: Bool) {
    this.p = p;
    this.out = out;
    // alloc@350
    this.buf = alloc(1);
  }

  function readByte(): Int {
    // readBytes@42141
    if (this.readBytes(this.buf, 0, 1) == 0) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    // get@351
    return this.buf.get(0);
  }

  function readBytes(pos: haxe.io.Bytes, len: Int, _: Int): Int {
    var v = if (this.out) {
      // process_stdout_read@42137
      process_stdout_read(this.p, new haxe.io.BytesDataImpl@54(str.b, str.length).bytes, pos, len);
    } else {
      // process_stderr_read@42138
      process_stderr_read(this.p, new haxe.io.BytesDataImpl@54(str.b, str.length).bytes, pos, len);
    };
    if (0 > v) {
      // thrown@23
      throw thrown(new haxe.io.Eof@10537())
    }
    return v;
  }
}

