// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.debug.$DebugHelp extends hl.Class {
  var ref: domkit.CompDebugHelp;

  dynamic function __constructor__() {
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.debug.DebugHelp extends ui.Window {
  static var ref: domkit.CompDebugHelp;

  static function __constructor__(_: ui.win.debug.DebugHelp) {
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    // init@10236
    reg1.init();
    try {
      // getContent@15798
      var file = getContent("debugCommands.txt");
    }
    if (true) {
      file = "";
    } else {
      throw [missing expr]
    }
    // alloc_array@333
    // <none>@334
    // split@7
    while (file.split("
").length > 0) {
      if (file.split("
").length <= 0) {
      }
      0++;
      // trim@15799
      // push@64
    }
    var debugCommands = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-help", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-help", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "buttons"});
    // closure : <none>@21996
    // registerCheckRebuild@10254
    while (reg1.registerCheckRebuild(this.<none>).length > 0) {
      if (reg1.registerCheckRebuild(this.<none>).length <= 0) {
        var batch = null;
      }
      batch = reg1.registerCheckRebuild(this.<none>).array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@10293
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = batch;
      // closure : <none>@21997
      tmp.obj.onClick = (_: other) -> {
        // runBatch@15919
        reg0.0.runBatch(reg0.1);
      };
    }
    if (debugCommands.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    }
    while (debugCommands.length > 0) {
      if (debugCommands.length <= 0) {
        var command = null;
      }
      command = debugCommands.array[0];
      0++;
      // split@7
      var c = command.split(" ");
      var hotkey = null;
      if (c.length <= c.length - 1) {
      }
      // startsWith@15800
      if (startsWith(c.array[c.length - 1], "[")) {
        // pop@63
        hotkey = c.pop();
        // join@61
        command = c.join(" ");
      }
      // get_game@8357
      if (c.length <= 0) {
      }
      // exists@14168
      if (reg1.get_game().ui.console.exists(c.array[0])) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "entry"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // set_text@10293
        // get_game@8357
        // closure capture
        <construct0>().0 = command;
        // closure capture
        <construct0>().1 = reg1.get_game().ui.console;
        // closure : <none>@21998
        tmp.obj.onClick = (_: other) -> {
          // runCommand@14150
          reg0.1.runCommand(reg0.0);
        };
        if (hotkey != null) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
  }

  function getBatchs(): hl.types.ArrayObj {
    // exists@407
    if (exists("batch")) {
      // readDirectory@451
      return readDirectory("batch");
    }
    // alloc_array@333
    // <none>@334
    return <none>(alloc_array([missing expr], 0));
  }

  function runBatch(_: <none>) {
    // __add__@21
    // getContent@15798
    // split@7
    while (getContent("batch/" + batch).split("
").length > 0) {
      if (getContent("batch/" + batch).split("
").length <= 0) {
        var l = null;
      }
      l = getContent("batch/" + batch).split("
").array[0];
      0++;
      // trim@15799
      l = trim(l);
      // charAt@2
      if (l.charAt(0) == "#") {
        continue;
      }
      // get_game@8357
      // runCommand@14150
      this.get_game().ui.console.runCommand(l);
    }
  }

  function getSomeHelp(): <none> {
    return "Admin Hotkeys :
		----------------
		F1 - Help + Console shortcuts
		F2 - Toggle Performances
		F3 - Toggle teleport menu
		F4 - Toggle debug vars
		F5 - Toggle save menu
		F6 - Toggle cpu/gpu benchmark
		F7 - Toggle 3D scene view
		F10 - Toggle UI display
		Alt(hold) - Speed up
		Shift + Esc - Reload DB
		Ctrl + Shift + S - Local save
		Ctrl + F - Toggle fullscreen
		Ctrl + T - Focus camera on target (Combat)
		Ctrl + O - Debug Options
		Ctrl + I - Debug Items
		Ctrl + K - Debug Players
		Ctrl + P - Debug Planet
		Ctrl + B - Bots management";
  }
}

static function <none>(_: ui.win.debug.DebugHelp): hl.types.ArrayObj {
  // getBatchs@15918
  return reg0.getBatchs();
}

static function <none>(_: other) {
  // runBatch@15919
  reg0.0.runBatch(reg0.1);
}

static function <none>(_: other) {
  // runCommand@14150
  reg0.1.runCommand(reg0.0);
}

