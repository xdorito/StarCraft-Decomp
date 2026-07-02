// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.Console extends h2d.Console {
  var game: Game;
  var argAutoCompleters: haxe.ds.StringMap;

  static function __constructor__(_: ui.Console) {
    this.argAutoCompleters = new haxe.ds.StringMap@137();
    this.game = $Game._inst;
    // loadFont@13718
    // __constructor__@14166
    __constructor__(this, loadFont("monospace-debug"), null);
    // initCommands@14178
    this.initCommands();
    // add@3148
    this.game.s2d.add(this, 10, null);
  }

  function rebuildWindows() {
    // copy@78
    while (this.game.ui.windows.copy().length > 0) {
      if (this.game.ui.windows.copy().length <= 0) {
        var w = null;
      }
      w = this.game.ui.windows.copy().array[0];
      0++;
      w.lineHeight();
    }
  }

  function exists(_: <none>): Bool {
    // get@532
    if (this.commands.get(command) != null) {
    }
    return false;
  }

  function repeatLastCommand() {
    if (this.logs.length == 0) {
      return;
    }
    if (this.logs.length <= this.logs.length - 1) {
    }
    // runCommand@14150
    this.runCommand(this.logs.array[this.logs.length - 1]);
  }

  function show() {
    // show@14158
    this.show();
    // resetTarget@13514
    this.game.shipCtrl.resetTarget();
  }

  function lccontains(c: other, _: other): Bool {
    // indexOf@5
    if (a.toLowerCase().indexOf(c.toLowerCase(), null) != -1) {
    }
    return false;
  }

  function locateSector(_: <none>): st.Sector {
    if (name == null) {
      if (this.game.me.currentShip != null) {
      }
      if (this.game.me.persona.cinematicSystem != null) {
      }
      return this.game.me.persona.currentSystem.sector;
    }
    if (this.game.me.currentShip != null) {
    }
    if (this.game.me.persona.cinematicSystem != null) {
    }
    if (this.game.me.persona.currentSystem.sector.quadrant.sectors == null) {
    }
    while (this.game.me.persona.currentSystem.sector.quadrant.sectors.array.length > 0) {
      reg17++;
      if (this.game.me.persona.currentSystem.sector.quadrant.sectors.array.length <= 0) {
        var s = null;
      }
      s = this.game.me.persona.currentSystem.sector.quadrant.sectors.array.array[0];
      // get@1022
      if (get(s.id) != null) {
      }
      // toLowerCase@1
      // indexOf@5
      if (null.toLowerCase().indexOf(name.toLowerCase(), null) != -1) {
        return s;
      }
    }
    return null;
  }

  function locateSystem(_: <none>): ent.System {
    if (name == null) {
      if (this.game.me.currentShip != null) {
      }
      if (this.game.me.persona.cinematicSystem != null) {
        return this.game.me.persona.cinematicSystem;
      }
      return this.game.me.persona.currentSystem;
    }
    if (this.game.me.currentShip != null) {
    }
    if (this.game.me.persona.cinematicSystem != null) {
    }
    if (this.game.me.persona.currentSystem.sector.systems == null) {
    }
    while (this.game.me.persona.currentSystem.sector.systems.array.length > 0) {
      reg17++;
      if (this.game.me.persona.currentSystem.sector.systems.array.length <= 0) {
        var s = null;
      }
      s = this.game.me.persona.currentSystem.sector.systems.array.array[0];
      // toLowerCase@1
      // indexOf@5
      if (s.inf.name.toLowerCase().indexOf(name.toLowerCase(), null) != -1) {
        return s;
      }
    }
    if (this.game.me.currentShip != null) {
    }
    if (this.game.me.persona.cinematicSystem != null) {
    }
    if (this.game.me.persona.currentSystem.sector.quadrant.sectors == null) {
    }
    while (this.game.me.persona.currentSystem.sector.quadrant.sectors.array.length > 0) {
      reg17++;
      if (this.game.me.persona.currentSystem.sector.quadrant.sectors.array.length <= 0) {
        var sec = null;
      }
      sec = this.game.me.persona.currentSystem.sector.quadrant.sectors.array.array[0];
      if (sec.systems == null) {
      }
      while (sec.systems.array.length > 0) {
        reg18++;
        if (sec.systems.array.length <= 0) {
          s = null;
        }
        s = sec.systems.array.array[0];
        // toLowerCase@1
        // indexOf@5
        if (s.inf.name.toLowerCase().indexOf(name.toLowerCase(), null) != -1) {
          return s;
        }
      }
    }
    return null;
  }

  function locatePlanet(_: <none>): ent.Planet {
    if (name == null) {
      if (this.game.me.currentShip != null) {
        return this.game.me.currentShip.planet;
      }
      if (this.game.me.persona.location.constructorIndex == 2) {
        var p = this.game.me.persona.location.0;
        return p;
      }
      return null;
    }
    if (this.game.me.currentShip != null) {
    }
    if (this.game.me.persona.cinematicSystem != null) {
    }
    if (this.game.me.persona.currentSystem.planets == null) {
    }
    while (this.game.me.persona.currentSystem.planets.array.length > 0) {
      reg11++;
      if (this.game.me.persona.currentSystem.planets.array.length <= 0) {
        p = null;
      }
      p = this.game.me.persona.currentSystem.planets.array.array[0];
      // toLowerCase@1
      // indexOf@5
      if (p.<field86>().toLowerCase().indexOf(name.toLowerCase(), null) != -1) {
        return p;
      }
    }
    if (this.game.me.currentShip != null) {
    }
    if (this.game.me.persona.cinematicSystem != null) {
    }
    if (this.game.me.persona.currentSystem.sector.systems == null) {
    }
    while (this.game.me.persona.currentSystem.sector.systems.array.length > 0) {
      reg11++;
      if (this.game.me.persona.currentSystem.sector.systems.array.length <= 0) {
        var s = null;
      }
      s = this.game.me.persona.currentSystem.sector.systems.array.array[0];
      if (s.planets == null) {
      }
      while (s.planets.array.length > 0) {
        reg19++;
        if (s.planets.array.length <= 0) {
          p = null;
        }
        p = s.planets.array.array[0];
        // toLowerCase@1
        // indexOf@5
        if (p.<field86>().toLowerCase().indexOf(name.toLowerCase(), null) != -1) {
          return p;
        }
      }
    }
    if (this.game.me.currentShip != null) {
    }
    if (this.game.me.persona.cinematicSystem != null) {
    }
    if (this.game.me.persona.currentSystem.sector.quadrant.sectors == null) {
    }
    while (this.game.me.persona.currentSystem.sector.quadrant.sectors.array.length > 0) {
      reg11++;
      if (this.game.me.persona.currentSystem.sector.quadrant.sectors.array.length <= 0) {
        var sec = null;
      }
      sec = this.game.me.persona.currentSystem.sector.quadrant.sectors.array.array[0];
      if (sec.systems == null) {
      }
      while (sec.systems.array.length > 0) {
        reg19++;
        if (sec.systems.array.length <= 0) {
          s = null;
        }
        s = sec.systems.array.array[0];
        if (s.planets == null) {
        }
        while (s.planets.array.length > 0) {
          reg29++;
          if (s.planets.array.length <= 0) {
            p = null;
          }
          p = s.planets.array.array[0];
          // toLowerCase@1
          // indexOf@5
          if (p.<field86>().toLowerCase().indexOf(name.toLowerCase(), null) != -1) {
            return p;
          }
        }
      }
    }
    return null;
  }

  function locateBuilding(_: <none>): ent.Building {
    if (this.game.me.currentShip != null) {
    }
    if (this.game.me.persona.cinematicSystem != null) {
    }
    if (this.game.me.persona.currentSystem.buildings == null) {
    }
    while (this.game.me.persona.currentSystem.buildings.array.length > 0) {
      reg14++;
      if (this.game.me.persona.currentSystem.buildings.array.length <= 0) {
        var b = null;
      }
      b = this.game.me.persona.currentSystem.buildings.array.array[0];
      // toLowerCase@1
      // indexOf@5
      if (b.<field86>().toLowerCase().indexOf(name.toLowerCase(), null) != -1) {
        return b;
      }
    }
    if (this.game.me.currentShip != null) {
    }
    if (this.game.me.persona.cinematicSystem != null) {
    }
    if (this.game.me.persona.currentSystem.sector.systems == null) {
    }
    while (this.game.me.persona.currentSystem.sector.systems.array.length > 0) {
      reg14++;
      if (this.game.me.persona.currentSystem.sector.systems.array.length <= 0) {
        var s = null;
      }
      s = this.game.me.persona.currentSystem.sector.systems.array.array[0];
      if (s.buildings == null) {
      }
      while (s.buildings.array.length > 0) {
        reg15++;
        if (s.buildings.array.length <= 0) {
          b = null;
        }
        b = s.buildings.array.array[0];
        // toLowerCase@1
        // indexOf@5
        if (b.<field86>().toLowerCase().indexOf(name.toLowerCase(), null) != -1) {
          return b;
        }
      }
    }
    if (this.game.me.currentShip != null) {
    }
    if (this.game.me.persona.cinematicSystem != null) {
    }
    if (this.game.me.persona.currentSystem.sector.quadrant.sectors == null) {
    }
    while (this.game.me.persona.currentSystem.sector.quadrant.sectors.array.length > 0) {
      reg14++;
      if (this.game.me.persona.currentSystem.sector.quadrant.sectors.array.length <= 0) {
        var sec = null;
      }
      sec = this.game.me.persona.currentSystem.sector.quadrant.sectors.array.array[0];
      if (sec.systems == null) {
      }
      while (sec.systems.array.length > 0) {
        reg15++;
        if (sec.systems.array.length <= 0) {
          s = null;
        }
        s = sec.systems.array.array[0];
        if (s.buildings == null) {
        }
        while (s.buildings.array.length > 0) {
          reg28++;
          if (s.buildings.array.length <= 0) {
            b = null;
          }
          b = s.buildings.array.array[0];
          // toLowerCase@1
          // indexOf@5
          if (b.<field86>().toLowerCase().indexOf(name.toLowerCase(), null) != -1) {
            return b;
          }
        }
      }
    }
    return null;
  }

  function addArgAutoComplete(cb: <none>, _: Function) {
    // set@533
    this.argAutoCompleters.set(cmdName, cb);
  }

  function getCommandSuggestion(_: <none>): <none> {
    // getCommandSuggestion@14159
    var sugg = this.getCommandSuggestion(cmd);
    if (sugg != "") {
      return sugg;
    }
    // charAt@2
    if (cmd.charAt(cmd.length - 1) == " ") {
      return "";
    }
    // split@7
    var cmdParts = cmd.split(" ");
    if (cmdParts.length <= 1) {
      return "";
    }
    var cmdName = if (cmdParts.length <= 0) {
      null;
    } else {
      cmdParts.array[0];
    };
    // charCodeAt@3
    if (cmdName.charCodeAt(0) != null) {
      if (cmdName.charCodeAt(0) == this.shortKeyChar) {
        // substr@8
        cmdName = cmdName.substr(1, null);
      }
    }
    // get@532
    var aac = this.argAutoCompleters.get(cmdName);
    if (aac == null) {
      return "";
    }
    // slice@67
    var argSugg = aac(cmdParts.slice(1, null));
    if (argSugg == "") {
      return "";
    }
    var lastPart = if (cmdParts.length <= cmdParts.length - 1) {
      null;
    } else {
      cmdParts.array[cmdParts.length - 1];
    };
    if (argSugg.length > lastPart.length) {
      var a = "";
      while (lastPart.length > 0) {
        var i = 0;
        i++;
        // charAt@2
        var c1 = lastPart.charAt(i);
        // charAt@2
        var c2 = argSugg.charAt(i);
        if (c1 != c2) {
          // toLowerCase@1
          if (c2.toLowerCase() != c1) {
            // toUpperCase@0
          }
        }
        if (c2.toUpperCase() == c1) {
          // __add__@21
          a = a + c1;
        }
      }
      // substr@8
      // __add__@21
      a = a + argSugg.substr(a.length, null);
      argSugg = a;
    }
    if (cmdParts.length <= cmdParts.length - 1) {
      // __expand@84
      cmdParts.__expand(cmdParts.length - 1);
    }
    cmdParts.array[cmdParts.length - 1] = argSugg;
    // join@61
    sugg = cmdParts.join(" ");
    return sugg;
  }

  function initCommands() {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "pass", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42180
    // addCommand@14148
    addCommand(reg1, "admin", null, <none>(alloc_array([missing expr], 1)), reg1.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42182
    // addCommand@14148
    addCommand(reg1, "playtime", null, <none>(alloc_array([missing expr], 0)), reg1.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42183
    // addCommand@14148
    addCommand(reg1, "userid", null, <none>(alloc_array([missing expr], 0)), reg1.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42184
    // addCommand@14148
    addCommand(reg1, "serverinfo", null, <none>(alloc_array([missing expr], 0)), reg1.<none>);
    if (!get_isAdmin()) {
      return;
    }
    // fields@15986
    while (fields($Main.PREFS).length > 0) {
      if (fields($Main.PREFS).length <= 0) {
        var f = null;
      }
      f = fields($Main.PREFS).array[0];
      0++;
      // field@15987
      // isOfType@387
      if (isOfType(field($Main.PREFS, f), hl.BaseType)) {
        if (f == "admin") {
          continue;
        }
        // toLowerCase@1
        // alloc_array@333
        // <none>@334
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = f;
        // closure : <none>@42185
        // addCommand@14148
        addCommand(reg1, f.toLowerCase(), null, <none>(alloc_array([missing expr], 0)), (_: other) -> {
          // field@15987
          // setField@15989
          setField($Main.PREFS, reg0.1, !field($Main.PREFS, reg0.1));
          savePrefs();
          // __add__@21
          // field@15987
          // string@388
          // __add__@21
          // log@14164
          reg0.0.log(reg0.1 + " = " + string(field($Main.PREFS, reg0.1)), null);
          // onPrefsChange@4983
          reg0.0.game.onPrefsChange();
        });
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "text", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42186
    // addCommand@14148
    addCommand(reg1, "echo", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42187
    // addCommand@14148
    addCommand(reg1, "skipTuto", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42188
    // addCommand@14148
    addCommand(reg1, "lobby", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42190
    // addCommand@14148
    addCommand(reg1, "shipDebug", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42192
    // addCommand@14148
    addCommand(reg1, "custo", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "item", opt: false, t: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "count", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42193
    // addCommand@14148
    addCommand(reg1, "item", null, <none>(alloc_array([missing expr], 2)), this.<none>);
    // closure : <none>@42194
    // addArgAutoComplete@14176
    reg1.addArgAutoComplete("item", (args: hl.types.ArrayObj) -> {
      if (args.length != 1) {
        return "";
      }
      var arg = if (args.length <= 0) {
        null;
      } else {
        args.array[0];
      };
      // resolve@551
      var it = $Data.item.resolve(arg, true, true);
      if (it == null) {
        return "";
      }
      if (it.id == null) {
      }
      // __add__@21
      return "" + it.id;
    });
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "craft", opt: false, t: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "count", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42195
    // addCommand@14148
    addCommand(reg1, "blueprint", null, <none>(alloc_array([missing expr], 2)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "damage", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42196
    // addCommand@14148
    addCommand(reg1, "damageEquipment", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "damage", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42197
    // addCommand@14148
    addCommand(reg1, "damageShipEquipment", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "item", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42198
    // addCommand@14148
    addCommand(reg1, "equip", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "item", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42199
    // addCommand@14148
    addCommand(reg1, "unequip", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "count", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42200
    // addCommand@14148
    addCommand(reg1, "softMoney", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "count", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42201
    // addCommand@14148
    addCommand(reg1, "money", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "delta", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42202
    // addCommand@14148
    addCommand(reg1, "battery", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "load", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42203
    // addCommand@14148
    addCommand(reg1, "ftoil", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "t", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42204
    // addCommand@14148
    addCommand(reg1, "temperature", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "p", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42205
    // addCommand@14148
    addCommand(reg1, "pressure", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "act", opt: true, t: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "idx", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42206
    // addCommand@14148
    addCommand(reg1, "tanks", null, <none>(alloc_array([missing expr], 2)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "what", opt: true, t: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "percent", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42207
    // addCommand@14148
    addCommand(reg1, "fillCistern", null, <none>(alloc_array([missing expr], 2)), this.<none>);
    // addFlagCommands@37194
    addFlagCommands(reg1);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42210
    // addCommand@14148
    addCommand(reg1, "die", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "time", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42211
    // addCommand@14148
    addCommand(reg1, "servertime", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "val", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42213
    // addCommand@14148
    addCommand(reg1, "hull", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "d", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42214
    // addCommand@14148
    addCommand(reg1, "damage", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "d", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42215
    // addCommand@14148
    addCommand(reg1, "heal", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "cmd", opt: false, t: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "count", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42216
    // addCommand@14148
    addCommand(reg1, "prof", null, <none>(alloc_array([missing expr], 2)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "cmd", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42217
    // addCommand@14148
    addCommand(reg1, "memprof", null, <none>(alloc_array([missing expr], 1)), (cmd: <none>) -> {
      if (cmd != null) {
        if (cmd.length == 4) {
          // string_compare@2484
        }
      }
      if (string_compare(cmd.bytes, "dump", cmd.length) != 0) {
        if (cmd != null) {
          if (cmd.length == 5) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(cmd.bytes, "start", cmd.length) != 0) {
      } else {
        // set_globalBits@31231
        // dump@31232
        dump("memprofSize.dump", true, false);
        // dump@31232
        dump("memprofCount.dump", false, true);
        var tmp = get_globalBits();
        tmp = tmp || 1;
        // set_globalBits@31231
        track_reset();
      }
    });
    // alloc_array@333
    // <none>@334
    // closure : <none>@42218
    // addCommand@14148
    addCommand(reg1, "dumpmem", null, <none>(alloc_array([missing expr], 0)), () -> {
      gc_major();
      // dumpMemory@31221
      dumpMemory(null);
    });
    // alloc_array@333
    new dynobj@10325()["name"] = "seconds";
    new dynobj@10325()["t"] = [unknown enum variant];
    alloc_array([missing expr], 1)[0] = new dynobj@10325();
    // <none>@334
    // closure : <none>@42219
    // addCommand@14148
    addCommand(reg1, "easyprof", "Hl CPU profiler", <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "time", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42221
    // addCommand@14148
    addCommand(reg1, "sprof", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "cmd", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42222
    // addCommand@14148
    addCommand(reg1, "mprof", null, <none>(alloc_array([missing expr], 1)), (cmd: <none>) -> {
      if (cmd != null) {
        if (cmd.length == 4) {
          // string_compare@2484
        }
      }
      if (string_compare(cmd.bytes, "dump", cmd.length) != 0) {
        if (cmd != null) {
          if (cmd.length == 5) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(cmd.bytes, "start", cmd.length) != 0) {
      } else {
        // set_globalBits@31231
        // dump@31232
        dump(null, null, null);
        // from@19646
        // set_globalBits@31231
      }
    });
    // alloc_array@333
    // <none>@334
    // closure : <none>@42223
    // addCommand@14148
    addCommand(reg1, "occlusion", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "cmd", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42224
    // addCommand@14148
    addCommand(reg1, "renderGraph", null, <none>(alloc_array([missing expr], 1)), (cmd: <none>) -> {
    });
    // alloc_array@333
    // <none>@334
    // closure : <none>@42225
    // addCommand@14148
    addCommand(reg1, "depthPrepass", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42226
    // addCommand@14148
    addCommand(reg1, "wireframe", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "what", opt: false, t: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "name", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42227
    // addCommand@14148
    addCommand(reg1, "gotoPlanetWith", null, <none>(alloc_array([missing expr], 2)), this.<none>);
    // closure : <none>@42231
    // addArgAutoComplete@14176
    reg1.addArgAutoComplete("gotoPlanetWith", (args: hl.types.ArrayObj) -> {
      var len = args.length;
      if (len == 1) {
        var what = if (args.length <= 0) {
          null;
        } else {
          args.array[0];
        };
        // startsWith@15800
        if (startsWith(what, "r")) {
          return "res";
        }
        // startsWith@15800
        if (startsWith(what, "a")) {
          return "attr";
        }
      } else {
        if (len == 2) {
          if (args.length <= 0) {
          }
          // toLowerCase@1
          if (args.array[0].toLowerCase() != null) {
            if (args.array[0].toLowerCase().length == 4) {
              // string_compare@2484
            }
          }
          if (string_compare(args.array[0].toLowerCase().bytes, "attr", args.array[0].toLowerCase().length) != 0) {
            if (args.array[0].toLowerCase() != null) {
              if (args.array[0].toLowerCase().length == 3) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(args.array[0].toLowerCase().bytes, "res", args.array[0].toLowerCase().length) != 0) {
          } else {
            if (args.length <= 1) {
            }
            // resolve@551
            var attrInf = $Data.attribute.resolve(args.array[1], true, true);
            if (attrInf != null) {
              // startsWith@15800
              if (startsWith(attrInf.id, "Planet")) {
              }
            }
            if (attrInf.id == "PlanetNothing") {
              return "";
            }
            if (attrInf.id == null) {
            }
            // __add__@21
            return "" + attrInf.id;
            if (args.length <= 1) {
            }
            // resolve@551
            var resInf = $Data.resource.resolve(args.array[1], true, true);
            if (resInf == null) {
              return "";
            }
            if (resInf.id == null) {
            }
            // __add__@21
            return "" + resInf.id;
          }
        }
      }
      return "";
    });
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "name", opt: false, t: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "into", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42232
    // addCommand@14148
    addCommand(reg1, "teleport", null, <none>(alloc_array([missing expr], 2)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, t: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, t: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42237
    // addCommand@14148
    addCommand(reg1, "teleport_pos", null, <none>(alloc_array([missing expr], 3)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42238
    // addCommand@14148
    addCommand(reg1, "teleport_pole", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42239
    // addCommand@14148
    addCommand(reg1, "teleport_deposit", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42240
    // addCommand@14148
    addCommand(reg1, "savePos", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42241
    // addCommand@14148
    addCommand(reg1, "loadPos", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "arg", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42242
    // addCommand@14148
    addCommand(reg1, "autosave", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42244
    // addCommand@14148
    addCommand(reg1, "debug", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42245
    // addCommand@14148
    addCommand(reg1, "respawn", null, <none>(alloc_array([missing expr], 0)), () -> {
    });
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "b", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42246
    // addCommand@14148
    addCommand(reg1, "tps", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "s", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42247
    // addCommand@14148
    addCommand(reg1, "speed", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "fov", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42248
    // addCommand@14148
    addCommand(reg1, "fov", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "name", opt: false, t: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "value", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42249
    // addCommand@14148
    addCommand(reg1, "giveexp", null, <none>(alloc_array([missing expr], 2)), this.<none>);
    // closure : <none>@42250
    // addArgAutoComplete@14176
    reg1.addArgAutoComplete("giveexp", (args: hl.types.ArrayObj) -> {
      if (args.length != 1) {
        return "";
      }
      if (args.length <= 0) {
      }
      // resolve@551
      var inf = $Data.attribute.resolve(args.array[0], true, true);
      if (inf == null) {
        return "";
      }
      if (inf.id == null) {
      }
      // __add__@21
      return "" + inf.id;
    });
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "name", opt: false, t: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "level", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42251
    // addCommand@14148
    addCommand(reg1, "study", null, <none>(alloc_array([missing expr], 2)), this.<none>);
    // closure : <none>@42252
    // addArgAutoComplete@14176
    reg1.addArgAutoComplete("study", (args: hl.types.ArrayObj) -> {
      if (args.length != 1) {
        return "";
      }
      if (args.length <= 0) {
      }
      // __add__@21
      // resolve@551
      var c = $Data.craft.resolve("Study" + args.array[0], true, true);
      if (c == null) {
        return "all";
      }
      if (c.id == null) {
      }
      // __add__@21
      // substr@8
      return "" + c.id.substr(5, null);
    });
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "current", opt: false, t: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "claimed", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42253
    // addCommand@14148
    addCommand(reg1, "baseTechXP", null, <none>(alloc_array([missing expr], 2)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "v", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42256
    // addCommand@14148
    addCommand(reg1, "reserveMem", null, <none>(alloc_array([missing expr], 1)), (v: other) -> {
      $Main.PREFS.reservedMem = v;
      savePrefs();
    });
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "name", opt: false, t: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "value", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42257
    // addCommand@14148
    addCommand(reg1, "setlevel", null, <none>(alloc_array([missing expr], 2)), this.<none>);
    // addAlias@14149
    reg1.addAlias("unlock", "discover");
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "what", opt: true, t: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "name", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42258
    // addCommand@14148
    addCommand(reg1, "discover", null, <none>(alloc_array([missing expr], 2)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "what", opt: true, t: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "name", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42259
    // addCommand@14148
    addCommand(reg1, "explore", null, <none>(alloc_array([missing expr], 2)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "pName", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42260
    // addCommand@14148
    addCommand(reg1, "scanPlanet", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "name", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42262
    // addCommand@14148
    addCommand(reg1, "startMission", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // closure : <none>@42264
    // addArgAutoComplete@14176
    reg1.addArgAutoComplete("startMission", (args: hl.types.ArrayObj) -> {
      if (args.length != 1) {
        return "";
      }
      if (args.length <= 0) {
      }
      // resolve@551
      var m = $Data.mission.resolve(args.array[0], true, true);
      if (m == null) {
        return "";
      }
      if (m.id == null) {
      }
      // __add__@21
      return "" + m.id;
    });
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "name", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42265
    // addCommand@14148
    addCommand(reg1, "cancelMission", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "name", opt: true, t: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "success", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42267
    // addCommand@14148
    addCommand(reg1, "endMission", null, <none>(alloc_array([missing expr], 2)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42269
    // addCommand@14148
    addCommand(reg1, "missionVars", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "kind", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42270
    // addCommand@14148
    addCommand(reg1, "resetInstance", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "name", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42271
    // addCommand@14148
    addCommand(reg1, "event", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "v", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42272
    // addCommand@14148
    addCommand(reg1, "roll", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "v", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42273
    // addCommand@14148
    addCommand(reg1, "pitch", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42274
    // addCommand@14148
    addCommand(reg1, "resetCam", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "kind", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42275
    // addCommand@14148
    addCommand(reg1, "shake", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "b", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42276
    // addCommand@14148
    addCommand(reg1, "interact", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42278
    // addCommand@14148
    addCommand(reg1, "ui", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42279
    // addCommand@14148
    addCommand(reg1, "hide", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "name", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42280
    // addCommand@14148
    addCommand(reg1, "ship", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // closure : <none>@42282
    // addArgAutoComplete@14176
    reg1.addArgAutoComplete("ship", (args: hl.types.ArrayObj) -> {
      if (args.length != 1) {
        return "";
      }
      if (args.length <= 0) {
      }
      // resolve@551
      var m = $Data.shipModel.resolve(args.array[0], true, true);
      if (m == null) {
        return "";
      }
      if (m.id == null) {
      }
      // __add__@21
      return "" + m.id;
    });
    // alloc_array@333
    // <none>@334
    // closure : <none>@42283
    // addCommand@14148
    addCommand(reg1, "editor", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42285
    // addCommand@14148
    addCommand(reg1, "generic", null, <none>(alloc_array([missing expr], 0)), () -> {
    });
    // alloc_array@333
    // alloc_array@333
    // <none>@334
    alloc_array([missing expr], 1)[0] = <none>(alloc_array([missing expr], 0));
    // <none>@334
    var orbits = <none>(alloc_array([missing expr], 1));
    // closure : <none>@42286
    var createSphere = this.<none>;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "b", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = orbits;
    // closure capture
    <construct0>().2 = createSphere;
    // closure : <none>@42287
    // addCommand@14148
    addCommand(reg1, "dbgorbits", null, <none>(alloc_array([missing expr], 1)), (b: other, _: other) -> {
      b = if (reg1 == null) {
        true;
      } else {
        reg1;
      };
      while (null.array[0].length > 0) {
        if (b.1.length <= 0) {
        }
        if (b.1.length <= 0) {
        }
        if (null.array[0].length <= 0) {
          var o = null;
        }
        o = null.array[0].array[0];
        0++;
        if (o != null) {
          if (o.parent != null) {
            // removeChild@3915
            o.parent.removeChild(o);
          }
        }
      }
      // alloc_array@333
      // <none>@334
      if (b.1.length <= 0) {
        // __expand@84
        b.1.__expand(0);
      }
      b.1.array[0] = <none>(alloc_array([missing expr], 0));
      if (!b) {
        return;
      }
      if (b.0.game.me.currentShip.cinematicSystem != null) {
      }
      if (b.0.game.me.currentShip.currentSystem.planets == null) {
      }
      while (b.0.game.me.currentShip.currentSystem.planets.array.length > 0) {
        reg5++;
        if (b.0.game.me.currentShip.currentSystem.planets.array.length <= 0) {
          var p = null;
        }
        p = b.0.game.me.currentShip.currentSystem.planets.array.array[0];
        if (b.1.length <= 0) {
        }
        // getOrbitSize@7220
        // push@64
        if (b.1.length <= 0) {
        }
        // getOrbitSize@7220
        // push@64
      }
    });
    // alloc_array@333
    // <none>@334
    // closure : <none>@42288
    // addCommand@14148
    addCommand(reg1, "combats", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42289
    // addCommand@14148
    addCommand(reg1, "dockingPath", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "name", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42290
    // addCommand@14148
    addCommand(reg1, "positioning", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "kind", opt: false, t: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "msg", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42291
    // addCommand@14148
    addCommand(reg1, "alert", null, <none>(alloc_array([missing expr], 2)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42292
    // addCommand@14148
    addCommand(reg1, "envBaking", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42293
    // addCommand@14148
    addCommand(reg1, "dumpbatch", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "full", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42295
    // addCommand@14148
    addCommand(reg1, "dumpscene", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42297
    // addCommand@14148
    addCommand(reg1, "exportPlanet", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42298
    // addCommand@14148
    addCommand(reg1, "gpudump", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "sectorName", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42303
    // addCommand@14148
    addCommand(reg1, "resGenCsv", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42304
    // addCommand@14148
    addCommand(reg1, "forceLiquid", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "state", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42305
    // addCommand@14148
    addCommand(reg1, "stateinst", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "kind", opt: false, t: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "count", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42307
    // addCommand@14148
    addCommand(reg1, "genname", null, <none>(alloc_array([missing expr], 2)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42308
    // addCommand@14148
    addCommand(reg1, "planetgen", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42309
    // addCommand@14148
    addCommand(reg1, "planetresgen", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42310
    // addCommand@14148
    addCommand(reg1, "planetReplenishResources", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42311
    // addCommand@14148
    addCommand(reg1, "clearRecentlyMined", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42312
    // addCommand@14148
    addCommand(reg1, "normalGroundTruth", null, <none>(alloc_array([missing expr], 0)), () -> {
      // closure : <none>@42313
      // findAll@3898
      while ($Game._inst.s3d.findAll((o: h3d.scene.Object) -> {
        // check@14
        if (prefab.planet.$PlanetObject.check(o)) {
        }
        return null;
      }, null).length > 0) {
        if ($Game._inst.s3d.findAll((o: h3d.scene.Object) -> {
          // check@14
          if (prefab.planet.$PlanetObject.check(o)) {
          }
          return null;
        }, null).length <= 0) {
          var p = null;
        }
        p = $Game._inst.s3d.findAll((o: h3d.scene.Object) -> {
          // check@14
          if (prefab.planet.$PlanetObject.check(o)) {
          }
          return null;
        }, null).array[0];
        0++;
        p.planetShader.constModified = true;
        p.planetShader.NORMAL_GROUND_TRUTH__ = !p.planetShader.NORMAL_GROUND_TRUTH__;
      }
    });
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "s", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42314
    // addCommand@14148
    addCommand(reg1, "normalFactor", null, <none>(alloc_array([missing expr], 1)), (s: Float) -> {
      // closure : <none>@42315
      // findAll@3898
      while ($Game._inst.s3d.findAll((o: h3d.scene.Object) -> {
        // check@14
        if (prefab.planet.$PlanetObject.check(o)) {
        }
        return null;
      }, null).length > 0) {
        if ($Game._inst.s3d.findAll((o: h3d.scene.Object) -> {
          // check@14
          if (prefab.planet.$PlanetObject.check(o)) {
          }
          return null;
        }, null).length <= 0) {
          var p = null;
        }
        p = $Game._inst.s3d.findAll((o: h3d.scene.Object) -> {
          // check@14
          if (prefab.planet.$PlanetObject.check(o)) {
          }
          return null;
        }, null).array[0];
        0++;
        p.planetShader.normalStrength__ = p.planetPrefab.heightScaleRatio * 0.01 * s;
      }
    });
    // alloc_array@333
    // <none>@334
    // closure : <none>@42316
    // addCommand@14148
    addCommand(reg1, "serverSlowDown", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42317
    // addCommand@14148
    addCommand(reg1, "planetDump", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42318
    // addCommand@14148
    addCommand(reg1, "bumpOut", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // closure : <none>@42319
    var setVolume = (name: <none>, v: other) -> {
      if (v == null) {
        // field@15987
        if (field($Main.PREFS.volume, name) == 0) {
        }
        v = 0;
      }
      // setField@15989
      setField($Main.PREFS.volume, name, v);
      setVolumes();
      savePrefs();
    };
    // closure capture
    <construct0>().0 = setVolume;
    // closure capture
    <construct0>().1 = "global";
    // closure : <none>@42320
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "v", opt: true, t: [unknown enum variant]};
    // <none>@334
    // addCommand@14148
    addCommand(reg1, "volume", null, <none>(alloc_array([missing expr], 1)), (v: other, _: other) -> {
      v.0(v.1, reg1);
    });
    // closure capture
    <construct0>().0 = setVolume;
    // closure capture
    <construct0>().1 = "ambient";
    // closure : <none>@42321
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "v", opt: true, t: [unknown enum variant]};
    // <none>@334
    // addCommand@14148
    addCommand(reg1, "ambient", null, <none>(alloc_array([missing expr], 1)), (v: other, _: other) -> {
      v.0(v.1, reg1);
    });
    // closure capture
    <construct0>().0 = setVolume;
    // closure capture
    <construct0>().1 = "music";
    // closure : <none>@42322
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "v", opt: true, t: [unknown enum variant]};
    // <none>@334
    // addCommand@14148
    addCommand(reg1, "music", null, <none>(alloc_array([missing expr], 1)), (v: other, _: other) -> {
      v.0(v.1, reg1);
    });
    // closure capture
    <construct0>().0 = setVolume;
    // closure capture
    <construct0>().1 = "sfx";
    // closure : <none>@42323
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "v", opt: true, t: [unknown enum variant]};
    // <none>@334
    // addCommand@14148
    addCommand(reg1, "sfx", null, <none>(alloc_array([missing expr], 1)), (v: other, _: other) -> {
      v.0(v.1, reg1);
    });
    // closure capture
    <construct0>().0 = setVolume;
    // closure capture
    <construct0>().1 = "voice";
    // closure : <none>@42324
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "v", opt: true, t: [unknown enum variant]};
    // <none>@334
    // addCommand@14148
    addCommand(reg1, "voice", null, <none>(alloc_array([missing expr], 1)), (v: other, _: other) -> {
      v.0(v.1, reg1);
    });
    // alloc_array@333
    // <none>@334
    // closure : <none>@42325
    // addCommand@14148
    addCommand(reg1, "soundDebug", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42327
    // addCommand@14148
    addCommand(reg1, "soundPlayer", null, <none>(alloc_array([missing expr], 0)), () -> {
    });
    // alloc_array@333
    // <none>@334
    // closure : <none>@42328
    // addCommand@14148
    addCommand(reg1, "farmDebug", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "v", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42330
    // addCommand@14148
    addCommand(reg1, "farmSpeed", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42331
    // addCommand@14148
    addCommand(reg1, "shadowDebug", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42332
    // addCommand@14148
    addCommand(reg1, "atmosphereEnvDebug", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "damage", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42333
    // addCommand@14148
    addCommand(reg1, "asteroDamage", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "name", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42334
    // addCommand@14148
    addCommand(reg1, "addUser", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "name", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42336
    // addCommand@14148
    addCommand(reg1, "switchUser", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42337
    // addCommand@14148
    addCommand(reg1, "lootGenerator", null, <none>(alloc_array([missing expr], 0)), () -> {
    });
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "scale", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42338
    // addCommand@14148
    addCommand(reg1, "scaleUI", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "posLag", opt: true, t: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "rotLag", opt: true, t: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "sens", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42339
    // addCommand@14148
    addCommand(reg1, "freecam", null, <none>(alloc_array([missing expr], 3)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "speedX", opt: true, t: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "speedY", opt: true, t: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "speedZ", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42340
    // addCommand@14148
    addCommand(reg1, "freecamspeeds", null, <none>(alloc_array([missing expr], 3)), (speedX: other, speedY: other, speedZ: other) -> {
      if (speedX != null) {
      }
      $Main.PREFS.freeCamSpeedX = 1;
      if (speedY != null) {
      }
      $Main.PREFS.freeCamSpeedY = 1;
      if (speedZ != null) {
      }
      $Main.PREFS.freeCamSpeedZ = 1;
      savePrefs();
    });
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "pName", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42341
    // addCommand@14148
    addCommand(reg1, "setAmbiance", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "when", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42342
    // addCommand@14148
    addCommand(reg1, "crash", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42345
    // addCommand@14148
    addCommand(reg1, "solo", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42346
    // addCommand@14148
    addCommand(reg1, "eval", null, <none>(alloc_array([missing expr], 0)), () -> {
    });
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "uid", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42347
    // addCommand@14148
    addCommand(reg1, "takeover", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42348
    // addCommand@14148
    addCommand(reg1, "moveToSystemRim", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "id", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42349
    // addCommand@14148
    addCommand(reg1, "knowledge", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var recording = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "b", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = recording;
    // closure : <none>@42350
    // addCommand@14148
    addCommand(reg1, "networkStats", null, <none>(alloc_array([missing expr], 1)), (b: other, _: other) -> {
      if (reg1 == null) {
        if (b.1.length <= 0) {
        }
        b = b.1.array[0];
      }
      if (b) {
        // closure : <none>@42351
        // adminShowStats@12850
        b.0.game.state.adminShowStats((s: other, _: <none>) -> {
          // println@454
          println("[NETWORK STATS]
");
          // println@454
          println(reg1);
          // println@454
          println("[END NETWORK STATS]
");
          // log@14164
          s.0.log("Stats printed in console", null);
        });
        if (b.1.length <= 0) {
          // __expand@84
          b.1.__expand(0);
        }
        b.1.array[0] = false;
      } else {
        // adminRecordStats@12849
        b.0.game.state.adminRecordStats();
        if (b.1.length <= 0) {
          // __expand@84
          b.1.__expand(0);
        }
        b.1.array[0] = true;
      }
    });
    // alloc_array@333
    // <none>@334
    // closure : <none>@42352
    // addCommand@14148
    addCommand(reg1, "printShipWrecksInfo", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "id", opt: false, t: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "value", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42354
    // addCommand@14148
    addCommand(reg1, "corpo", null, <none>(alloc_array([missing expr], 2)), this.<none>);
    // closure : <none>@42356
    // addArgAutoComplete@14176
    reg1.addArgAutoComplete("corpo", (args: hl.types.ArrayObj) -> {
      if (args.length != 1) {
        return "";
      }
      var arg = if (args.length <= args.length - 1) {
        null;
      } else {
        args.array[args.length - 1];
      };
      // resolve@551
      var id = if ($Data.item.resolve(arg, true, true) != null) {
        $Data.item.resolve(arg, true, true).id;
      } else {
        null;
      };
      if (id == null) {
        return "";
      }
      if (id != "CorpoCredits") {
        if (id != "LicensePoints") {
        }
      }
      if (id == "CorpoReputation") {
        if (id == null) {
        }
        // __add__@21
        return "" + id;
      }
      return "";
    });
    // alloc_array@333
    // <none>@334
    // closure : <none>@42357
    // addCommand@14148
    addCommand(reg1, "printAllStates", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "className", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42358
    // addCommand@14148
    addCommand(reg1, "remove", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42359
    // addCommand@14148
    addCommand(reg1, "nextday", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "name", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42360
    // addCommand@14148
    addCommand(reg1, "spawn", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42361
    // addCommand@14148
    addCommand(reg1, "exportVO", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    // <none>@334
    // closure : <none>@42367
    // addCommand@14148
    addCommand(reg1, "exportRes", null, <none>(alloc_array([missing expr], 0)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "dt", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42369
    // addCommand@14148
    addCommand(reg1, "desyncTime", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "sdt", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42370
    // addCommand@14148
    addCommand(reg1, "offsetWorldTime", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "v", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42372
    // addCommand@14148
    addCommand(reg1, "lang", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "realm", opt: true, t: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "region", opt: true, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42373
    // addCommand@14148
    addCommand(reg1, "transfer", null, <none>(alloc_array([missing expr], 2)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "count", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42375
    // addCommand@14148
    addCommand(reg1, "dupbase", null, <none>(alloc_array([missing expr], 1)), this.<none>);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {name: "count", opt: false, t: [unknown enum variant]};
    // <none>@334
    // closure : <none>@42377
    // addCommand@14148
    addCommand(reg1, "genquadrants", null, <none>(alloc_array([missing expr], 1)), (count: Int) -> {
      // alloc_array@333
      // <none>@334
      var all = <none>(alloc_array([missing expr], 0));
      try {
        // getContent@15798
        // split@7
        while (getContent("quadrants.txt").split("
").length > 0) {
          if (getContent("quadrants.txt").split("
").length <= 0) {
            var f = null;
          }
          f = getContent("quadrants.txt").split("
").array[0];
          0++;
          // trim@15799
          f = trim(f);
          if (f.length > 0) {
            // push@64
          }
        }
      }
      var map = new haxe.ds.StringMap@137();
      while (all.length > 0) {
        if (all.length <= 0) {
          var a = null;
        }
        a = all.array[0];
        0++;
        // split@7
        if (a.split(" ").length <= 0) {
        }
        // set@533
        map.set(a.split(" ").array[0], true);
      }
      while (count > 0) {
        // generate@37153
        var name = generate("quadrant", null);
        if (name.length <= 8) {
          // exists@534
        }
        if (map.exists(name)) {
          continue;
        }
        // alloc_array@333
        alloc_array([missing expr], 5)[0] = "a";
        alloc_array([missing expr], 5)[1] = "i";
        alloc_array([missing expr], 5)[2] = "u";
        alloc_array([missing expr], 5)[3] = "e";
        alloc_array([missing expr], 5)[4] = "o";
        // <none>@334
        while (<none>(alloc_array([missing expr], 5)).length > 0) {
          if (<none>(alloc_array([missing expr], 5)).length <= 0) {
          }
          0++;
          // split@7
          if (3 <= name.split(<none>(alloc_array([missing expr], 5)).array[0]).length) {
            break;
          }
        }
        if (true) {
          continue;
        }
        while (all.length > 0) {
          if (all.length <= 0) {
          }
          0++;
          // startsWith@15800
          if (!startsWith(all.array[0], name)) {
            // startsWith@15800
          }
          if (startsWith(name, all.array[0])) {
            break;
          }
        }
        if (true) {
          continue;
        }
        // set@533
        map.set(name, true);
        // push@64
        count--;
      }
      // join@61
      // saveContent@15991
      saveContent("quadrants.txt", reg8.join("
"));
    });
  }
}

class ui.$Console extends hl.Class {

  dynamic function __constructor__() {
    this.argAutoCompleters = new haxe.ds.StringMap@137();
    this.game = $Game._inst;
    // loadFont@13718
    // __constructor__@14166
    __constructor__(this, loadFont("monospace-debug"), null);
    // initCommands@14178
    this.initCommands();
    // add@3148
    this.game.s2d.add(this, 10, null);
  }
}

static function <none>(b: ui.Console, _: Bool) {
  if (reg1) {
    if ($Main._LC == null) {
      // alloc_array@333
      // compilerDecrypt@395
      // __add__@21
      // encode@403
      alloc_array([missing expr], 1)[0] = encode(getUser().id + compilerDecrypt("UxNqaACoUEYRVozClACozQCzGwCRjhhMzAjoUhhMlxCINqCzxgXqGQCGPMToVQhPWMMqaazwlYYjnEhlgFCojYTmzgNoR"));
      // <none>@334
      $Main._LC = <none>(alloc_array([missing expr], 1));
    }
    if ($Main._LC.length <= 0) {
    }
  }
  $Main.PREFS.admin = null;
  savePrefs();
  // resetCommands@14147
  b.resetCommands();
  // initCommands@14178
  b.initCommands();
}

static function <none>(pass: ui.Console, _: <none>) {
  if (!get_isAdmin()) {
    // __add__@21
    // encode@403
    // compilerDecrypt@395
    if (encode(reg1 + "!sal1t!") != compilerDecrypt("jVaCRGMojwfCNUCRmRQhRFhwGlQCNGCTmBXCzUCjjEfqRxMFjBQjoaWMxgzwzhzjxgqwGQCGPMToVQhPzFoRUEQazECqnoWExEzoQhhzlgCjonhMzAMqoAQwlxzRGEzjxgCjGNN")) {
      return;
    }
  }
  if (!get_hasAdmin()) {
    // log@14164
    pass.log("Missing admin rights", null);
    return;
  }
  // closure : <none>@42181
  // setAdmin@7106
  pass.game.me.setAdmin(!get_isAdmin(), pass.<none>);
}

static function <none>(_: ui.Console) {
  // get_playTime@6896
  // formatDurationSummary@20776
  // __add__@21
  // log@14164
  reg0.log("Play time: " + formatDurationSummary(reg0.game.me.get_playTime()), null);
}

static function <none>(_: ui.Console) {
  if (reg0.game.me.uid == null) {
  }
  // __add__@21
  // log@14164
  reg0.log("" + reg0.game.me.uid, null);
}

static function <none>(_: ui.Console) {
  // __add__@21
  // __add__@21
  // __add__@21
  if (reg0.game.params.serverId == null) {
  }
  // __add__@21
  // __add__@21
  // log@14164
  reg0.log(reg0.game.params.sid + "@" + reg0.game.params.realmId + " (" + reg0.game.params.serverId + ")", null);
}

static function <none>(_: other) {
  // field@15987
  // setField@15989
  setField($Main.PREFS, reg0.1, !field($Main.PREFS, reg0.1));
  savePrefs();
  // __add__@21
  // field@15987
  // string@388
  // __add__@21
  // log@14164
  reg0.0.log(reg0.1 + " = " + string(field($Main.PREFS, reg0.1)), null);
  // onPrefsChange@4983
  reg0.0.game.onPrefsChange();
}

static function <none>(text: ui.Console, _: <none>) {
  // adminEchoBroadcast@12851
  text.game.state.adminEchoBroadcast(reg1);
}

static function <none>(_: ui.Console) {
  // adminSkipTuto@11541
  reg0.game.me.progress.adminSkipTuto();
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(_: ui.Console) {
  if (null == null) {
  } else {
    // closure : <none>@42189
  }
  // getWindow@13701
  var win = reg0.game.ui.getWindow(ui.win.debug.$DebugLobby, null.<none>);
  if (win == null) {
  }
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(_: ui.Console) {
  if (reg0.game.me.currentShip == null) {
    // log@14164
    reg0.log("No current ship", null);
    return;
  }
  if (null == null) {
  } else {
    // closure : <none>@42191
  }
  // getWindow@13701
  var win = reg0.game.ui.getWindow(ui.win.debug.$DebugShip, null.<none>);
  if (win == null) {
  }
}

static function <none>(_: ui.Console) {
  if (null == null) {
  } else {
    // closure : <none>@26759
  }
  // getWindow@13701
  var win = reg0.game.ui.getWindow(ui.win.debug.$DebugPersonaCusto, null.<none>);
  if (win == null) {
  }
}

static function <none>(item: ui.Console, count: <none>, _: other) {
  if (reg2 == null) {
  }
  // resolve@551
  item = $Data.item.resolve(count, false, true);
  if (item.id == null) {
  } else {
    // getCache@17608
  }
  // adminAddItem@7094
  item.game.me.adminAddItem(getCache(item.id), 1, null);
}

static function <none>(args: hl.types.ArrayObj): <none> {
  if (args.length != 1) {
    return "";
  }
  var arg = if (args.length <= 0) {
    null;
  } else {
    args.array[0];
  };
  // resolve@551
  var it = $Data.item.resolve(arg, true, true);
  if (it == null) {
    return "";
  }
  if (it.id == null) {
  }
  // __add__@21
  return "" + it.id;
}

static function <none>(craft: ui.Console, count: <none>, _: other) {
  if (reg2 == null) {
  }
  // resolve@551
  craft = $Data.craft.resolve(count, false, true);
  if (craft == null) {
    // log@14164
    craft.log("Craft not found", craft.errorColor);
    return;
  }
  var bp = new st.ItemBlueprint@14728([missing expr]);
  // adminAddItem@7094
  craft.game.me.adminAddItem(bp, 1, null);
}

static function <none>(damage: ui.Console, _: Float) {
  // adminDamageEquipment@7095
  damage.game.me.adminDamageEquipment(reg1);
}

static function <none>(damage: ui.Console, _: Float) {
  var ship = damage.game.me.currentShip;
  if (ship == null) {
    // log@14164
    damage.log("No current ship", null);
    return;
  }
  // adminDamageEquipment@8955
  ship.adminDamageEquipment(reg1);
}

static function <none>(item: ui.Console, _: <none>) {
  // resolve@551
  var inf = $Data.item.resolve(reg1, true, true);
  if (inf == null) {
    // __add__@21
    // __add__@21
    // log@14164
    item.log("item " + reg1 + " not found", null);
    return;
  }
  var it = if (inf.id == null) {
    null;
  } else {
    // getCache@17608
    getCache(inf.id);
  };
  // isType@6650
  if (!it.isType("PlayerItem")) {
    // __add__@21
    // __add__@21
    // log@14164
    item.log("item " + reg1 + " is not an equipment", null);
    return;
  }
  // rpcEquipItem@10191
  item.game.me.persona.rpcEquipItem(it, 0, null);
}

static function <none>(item: ui.Console, _: <none>) {
  // resolve@551
  var inf = $Data.item.resolve(reg1, true, true);
  if (inf == null) {
    // __add__@21
    // __add__@21
    // log@14164
    item.log("item " + reg1 + " not found", null);
    return;
  }
  var it = if (inf.id == null) {
    null;
  } else {
    // getCache@17608
    getCache(inf.id);
  };
  // isType@6650
  if (!it.isType("PlayerItem")) {
    // __add__@21
    // __add__@21
    // log@14164
    item.log("item " + reg1 + " is not an equipment", null);
    return;
  }
  // indexOfEquippedItem@10139
  var index = item.game.me.persona.indexOfEquippedItem(it);
  // rpcUnequipItem@10192
  item.game.me.persona.rpcUnequipItem(it, index, null);
}

static function <none>(count: ui.Console, _: Int) {
  // adminAddSoftMoney@11524
  count.game.me.progress.adminAddSoftMoney(reg1);
}

static function <none>(count: ui.Console, _: Float) {
  // adminAddMoney@6864
  count.game.me.selfCorpo.adminAddMoney(reg1);
}

static function <none>(delta: ui.Console, _: other) {
  if (reg1 == null) {
  }
  // adminOffsetBattery@7101
  delta.game.me.adminOffsetBattery(100);
}

static function <none>(load: ui.Console, _: other) {
  if (reg1 == null) {
  }
  // adminFillFTLPropellant@7098
  load.game.me.adminFillFTLPropellant(100);
}

static function <none>(t: ui.Console, _: other) {
  if (reg1 == null) {
    t = 0;
  }
  var sys = if (t.game.me.currentShip != null) {
    t.game.me.currentShip.systems;
  } else {
    null;
  };
  if (sys == null) {
    // log@14164
    t.log("Not in a ship", t.errorColor);
    return;
  }
  var heat = t * t.game.me.currentShip.stats.heatCapacity / $Const.HeatToTemperatureRatio;
  // set_heat@10603
}

static function <none>(p: ui.Console, _: other) {
  if (reg1 == null) {
    p = 0;
  }
  var sys = if (p.game.me.currentShip != null) {
    p.game.me.currentShip.systems;
  } else {
    null;
  };
  if (sys == null) {
    // log@14164
    p.log("Not in a ship", p.errorColor);
    return;
  }
  // adminSetCrushing@10642
  sys.adminSetCrushing(p);
}

static function <none>(act: ui.Console, idx: <none>, _: other) {
  if (idx == null) {
    // log@14164
    act.log("tanks `kind`|clear `idx` Ex. tanks Water 0", null);
    // log@14164
    act.log("If `idx` is not specified, will apply to all tanks", null);
    return;
  }
  if (act.game.me.currentShip.systems.tanks != null) {
  }
  if (act.game.me.currentShip.systems.tanks.array.length == 0) {
    // log@14164
    act.log("No fluid storage in ship", act.errorColor);
    return;
  }
  var len = act.game.me.currentShip.systems.tanks.array.length;
  if (reg2 != null) {
    if (reg2 != null) {
      if (len <= reg2) {
        if (reg2 == null) {
        } else {
          // string@388
        }
        // __add__@21
        // log@14164
        act.log("No tank at idx " + string(reg2), act.errorColor);
        return;
      }
    }
  }
  if (idx == null) {
    // resolve@551
    var inf = $Data.item.resolve(idx, true, true);
    if (inf != null) {
      // isItemOfType@20588
    }
    if (!isItemOfType(inf.id, "Fluid")) {
      // __add__@21
      // __add__@21
      // log@14164
      act.log("Fluid " + idx + " not found", act.errorColor);
      return;
    }
    while (len > 0) {
      var i = 0;
      i++;
      if (reg2 != null) {
        if (reg2 != null) {
        }
        if (reg2 != i) {
          continue;
        }
      }
      // adminFillFluidTank@10679
      act.game.me.currentShip.systems.adminFillFluidTank(i, inf.id, null);
    }
  } else {
    if (idx == "clear") {
      while (reg16 > 0) {
        i = 0;
        i++;
        if (reg2 != null) {
          if (reg2 != null) {
          }
          if (reg2 != i) {
            continue;
          }
        }
        // clearTank@10677
        act.game.me.currentShip.systems.clearTank(i, null);
      }
    } else {
      // resolve@551
      inf = $Data.item.resolve(idx, true, true);
      if (inf != null) {
        // isItemOfType@20588
      }
      if (!isItemOfType(inf.id, "Fluid")) {
        // __add__@21
        // __add__@21
        // log@14164
        act.log("Fluid " + idx + " not found", act.errorColor);
        return;
      }
      while (reg16 > 0) {
        i = 0;
        i++;
        if (reg2 != null) {
          if (reg2 != null) {
          }
          if (reg2 != i) {
            continue;
          }
        }
        // adminFillFluidTank@10679
        act.game.me.currentShip.systems.adminFillFluidTank(i, inf.id, null);
      }
    }
  }
}

static function <none>(_: ui.win.b.FTOilCisternView, _: Bool) {
  // rebuild@10243
  _.rebuild();
}

static function <none>(_: ui.win.b.CisternView, _: Bool) {
  // rebuild@10243
  _.rebuild();
}

static function <none>(what: ui.Console, percent: <none>, _: other) {
  if (null == null) {
  } else {
    // closure : <none>@28285
  }
  // getWindow@13701
  var win = what.game.ui.getWindow(ui.win.b.$FTOilCisternView, null.<none>);
  if (win != null) {
    if (percent != null) {
      // parseFloat@390
      percent = parseFloat(percent);
    }
    if (percent != null) {
    }
    // closure : <none>@42208
    // adminFillTank@23210
    win.building.adminFillTank(1, win.<none>);
    return;
  }
  if (null == null) {
  } else {
    // closure : <none>@28179
  }
  // getWindow@13701
  win = what.game.ui.getWindow(ui.win.b.$CisternView, null.<none>);
  if (win == null) {
    // log@14164
    what.log("Must be in cistern/ftoilcistern view", what.errorColor);
    return;
  }
  if (percent == null) {
    // log@14164
    what.log("Must specify a fluid", what.errorColor);
    // log@14164
    what.log("fillCistern `kind` Ex. fillCistern Water 0.5", null);
    return;
  }
  // resolve@551
  var inf = $Data.item.resolve(percent, true, true);
  if (inf != null) {
    // isItemOfType@20588
  }
  if (!isItemOfType(inf.id, "Fluid")) {
    // __add__@21
    // __add__@21
    // log@14164
    what.log("Fluid " + percent + " not found", what.errorColor);
    return;
  }
  if (percent == null) {
    percent = 1;
  }
  percent = percent;
  if (percent == null) {
  }
  // closure : <none>@42209
  // adminFillTank@20140
  win.building.adminFillTank(inf.id, percent, win.<none>);
}

static function <none>(_: ui.Console) {
  // adminDie@7100
  reg0.game.me.adminDie();
}

static function <none>(_: ui.Console) {
  // log@14164
  reg0.log("Change the current server time by a specific positive or negative duration, given in seconds (s), minutes (m), hours (h) or days (d). Ex: /servertime +7d", null);
}

static function <none>(time: ui.Console, _: <none>) {
  // closure : <none>@42212
  var usage = time.<none>;
  if (reg1 == null) {
    usage();
    return;
  }
  var reg = new EReg@256("^[+-]?(\d+)([smhd]?)$", "");
  // trim@15799
  // match@607
  if (!reg.match(trim(reg1))) {
    usage();
    return;
  }
  // matched@608
  // parseFloat@390
  var amount = parseFloat(reg.matched(1));
  // matched@608
  var scale = reg.matched(2);
  if (scale != null) {
    if (scale.length == 0) {
      // string_compare@2484
    }
  }
  if (string_compare(scale.bytes, "", scale.length) != 0) {
    if (scale != null) {
      if (scale.length == 1) {
        // string_compare@2484
      }
    }
    if (string_compare(scale.bytes, "s", scale.length) != 0) {
      if (scale != null) {
        if (scale.length == 1) {
          // string_compare@2484
        }
      }
    }
  }
  if (string_compare(scale.bytes, "d", scale.length) != 0) {
    if (scale != null) {
      if (scale.length == 1) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(scale.bytes, "h", scale.length) != 0) {
    if (scale != null) {
      if (scale.length == 1) {
        // string_compare@2484
      }
    }
  }
  var duration = if (string_compare(scale.bytes, "m", scale.length) != 0) {
    0;
  } else {
    duration = 1;
    duration = 86400;
    duration = 3600;
    60;
  };
  duration = duration * amount;
  // adminSetServerDeltaTime@12846
  time.game.state.adminSetServerDeltaTime(duration);
}

static function <none>(val: ui.Console, _: <none>) {
  var ship = val.game.me.currentShip;
  if (ship == null) {
    ship = val.game.me.lastShip;
    if (ship == null) {
      // log@14164
      val.log("not in a ship", null);
      return;
    }
  }
  var max = ship.stats.hull;
  var nval = if (reg1 == null) {
    1;
  } else {
    // charAt@2
    if (reg1.charAt(0) == "+") {
      // substr@8
      // parseFloat@390
      ship.hull / max + parseFloat(reg1.substr(1, null));
    } else {
      // charAt@2
      if (reg1.charAt(0) == "-") {
        // substr@8
        // parseFloat@390
        ship.hull / max - parseFloat(reg1.substr(1, null));
      } else {
        // parseFloat@390
        parseFloat(reg1) / 100;
      };
    };
  };
  // adminSetHull@7102
  val.game.me.adminSetHull(nval * max, ship);
}

static function <none>(d: ui.Console, _: other) {
  if (reg1 == null) {
  }
  // adminPersonaTakeDamage@7103
  d.game.me.adminPersonaTakeDamage(1);
}

static function <none>(d: ui.Console, _: other) {
  if (reg1 == null) {
  }
  // adminPersonaHealDamage@7104
  d.game.me.adminPersonaHealDamage(1);
}

static function <none>(cmd: ui.Console, count: <none>, _: other) {
  if (count != null) {
    if (count.length == 4) {
      // string_compare@2484
    }
  }
  if (string_compare(count.bytes, "dump", count.length) != 0) {
    if (count != null) {
      if (count.length == 5) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(count.bytes, "start", count.length) != 0) {
    if (count != null) {
      if (count.length == 4) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(count.bytes, "stop", count.length) != 0) {
  } else {
    // event@19336
    event(-6, null);
    // command@459
    var succeeded = if (command(".vscode\post_profile.bat", null) == 0) {
      true;
    } else {
      false;
    };
    // event@19336
    event(-4, null);
    // event@19336
    event(-3, null);
    if (!succeeded) {
      // thrown@23
      throw thrown("Could not post process profile dump : missing profiler.hl compilation?")
    }
    // log@14164
    cmd.log("Saved hlprofile.dump", null);
    if (reg2 == null) {
    } else {
      if (reg2 == null) {
      } else {
        // string@388
      }
      // __add__@21
    }
    // event@19336
    event(-7, "" + string(reg2));
    // event@19336
    event(-3, null);
    // event@19336
    event(-5, null);
    // event@19336
    event(-4, null);
  }
}

static function <none>(cmd: <none>) {
  if (cmd != null) {
    if (cmd.length == 4) {
      // string_compare@2484
    }
  }
  if (string_compare(cmd.bytes, "dump", cmd.length) != 0) {
    if (cmd != null) {
      if (cmd.length == 5) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(cmd.bytes, "start", cmd.length) != 0) {
  } else {
    // set_globalBits@31231
    // dump@31232
    dump("memprofSize.dump", true, false);
    // dump@31232
    dump("memprofCount.dump", false, true);
    var tmp = get_globalBits();
    tmp = tmp || 1;
    // set_globalBits@31231
    track_reset();
  }
}

static function <none>() {
  gc_major();
  // dumpMemory@31221
  dumpMemory(null);
}

static function <none>(_: ui.Console) {
  // event@19336
  event(-4, null);
  // event@19336
  event(-6, null);
  // gc_enable@31225
  gc_enable(true);
  // log@14164
  reg0.log("Saved hlprofile.dump", null);
}

static function <none>(time: ui.Console, _: Int) {
  // gc_enable@31225
  gc_enable(false);
  // event@19336
  event(-7, "1000");
  // event@19336
  event(-3, null);
  // event@19336
  event(-5, null);
  // closure : <none>@42220
  // math_round@16697
  // delay@2867
}

static function <none>(time: ui.Console, _: Float) {
  // log@14164
  time.log("Won't profile, compile with -D sceneprof", null);
}

static function <none>(cmd: <none>) {
  if (cmd != null) {
    if (cmd.length == 4) {
      // string_compare@2484
    }
  }
  if (string_compare(cmd.bytes, "dump", cmd.length) != 0) {
    if (cmd != null) {
      if (cmd.length == 5) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(cmd.bytes, "start", cmd.length) != 0) {
  } else {
    // set_globalBits@31231
    // dump@31232
    dump(null, null, null);
    // from@19646
    // set_globalBits@31231
  }
}

static function <none>(_: ui.Console) {
  // check@14
  var renderer = if (gfx.$Renderer.check(reg0.game.s3d.renderer)) {
    reg0.game.s3d.renderer;
  } else {
    null;
  };
  if (renderer != null) {
    renderer.debugOcclusion = !renderer.debugOcclusion;
    if (renderer.debugOcclusion) {
    }
    // __add__@21
    // log@14164
    reg0.log("Debug occlusion " + "OFF", null);
  }
}

static function <none>(cmd: <none>) {}

static function <none>(_: ui.Console) {
  // check@14
  var renderer = if (gfx.$Renderer.check(reg0.game.s3d.renderer)) {
    reg0.game.s3d.renderer;
  } else {
    null;
  };
  if (renderer != null) {
    renderer.depthPrepass = !renderer.depthPrepass;
    if (renderer.depthPrepass) {
    }
    // __add__@21
    // log@14164
    reg0.log("Depth prepass " + "OFF", null);
  }
}

static function <none>(_: ui.Console) {
  var engine = h3d.$Engine.CURRENT;
  if (engine.driver.shaderCache([unknown enum variant])) {
    gfx.$Renderer.WIREFRAME = !gfx.$Renderer.WIREFRAME;
    // getMaterials@3899
    while (reg0.game.s3d.getMaterials(null, null).length > 0) {
      if (reg0.game.s3d.getMaterials(null, null).length <= 0) {
        var m = null;
      }
      m = reg0.game.s3d.getMaterials(null, null).array[0];
      0++;
      // set_wireframe@3504
    }
  }
}

static function <none>(f: ui.Console, _: Function): ent.Planet {
  // alloc_array@333
  // <none>@334
  var candidates = <none>(alloc_array([missing expr], 0));
  if (f.game.me.currentShip != null) {
  }
  if (f.game.me.persona.cinematicSystem != null) {
  }
  if (f.game.me.persona.currentSystem.sector.quadrant.sectors == null) {
  }
  while (f.game.me.persona.currentSystem.sector.quadrant.sectors.array.length > 0) {
    reg20++;
    if (f.game.me.persona.currentSystem.sector.quadrant.sectors.array.length <= 0) {
      var sec = null;
    }
    sec = f.game.me.persona.currentSystem.sector.quadrant.sectors.array.array[0];
    if (sec.systems == null) {
    }
    while (sec.systems.array.length > 0) {
      reg21++;
      if (sec.systems.array.length <= 0) {
        var s = null;
      }
      s = sec.systems.array.array[0];
      if (s.planets == null) {
      }
      while (s.planets.array.length > 0) {
        reg26++;
        if (s.planets.array.length <= 0) {
          var p = null;
        }
        p = s.planets.array.array[0];
        if (reg1(p)) {
          // push@64
        }
      }
    }
  }
  if (null == null) {
    // random@386
  } else {
    null.seed = 36969 * null.seed && 65535 + null.seed >> 16;
    null.seed2 = 18000 * null.seed2 && 65535 + null.seed2 >> 16;
  }
  if (candidates.length <= null.seed << 16 + null.seed2 && 1073741823 % candidates.length) {
  }
  return candidates.array[null.seed << 16 + null.seed2 && 1073741823 % candidates.length];
}

static function <none>(p: other, _: ent.Planet): Bool {
  // hasAttribute@7213
  return reg1.hasAttribute(p.id);
}

static function <none>(p: other, _: ent.Planet): Bool {
  // getPlanetResourcesGroups@11219
  var gl = getPlanetResourcesGroups(reg1.inf, null, null);
  // getBaseResources@22892
  // indexOf@75
  if (0 <= getBaseResources(gl).indexOf(p.id, null)) {
  }
  return false;
}

static function <none>(what: ui.Console, name: <none>, _: <none>) {
  // closure : <none>@42228
  var iterPlanets = what.<none>;
  if (name == null) {
    what = "";
  }
  // toLowerCase@1
  if (what.toLowerCase() != null) {
    if (what.toLowerCase().length == 4) {
      // string_compare@2484
    }
  }
  if (string_compare(what.toLowerCase().bytes, "attr", what.toLowerCase().length) != 0) {
    if (what.toLowerCase() != null) {
      if (what.toLowerCase().length == 3) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(what.toLowerCase().bytes, "res", what.toLowerCase().length) != 0) {
    // log@14164
    what.log("gotoPlanetWith res|attr [name]", null);
  } else {
    // resolve@551
    var attrInf = $Data.attribute.resolve(reg2, true, true);
    if (attrInf != null) {
      // startsWith@15800
      if (startsWith(attrInf.id, "Planet")) {
      }
    }
    if (attrInf.id == "PlanetNothing") {
      // __add__@21
      // __add__@21
      // log@14164
      what.log("Attribute " + reg2 + " not found", what.errorColor);
      return;
    }
    // closure : <none>@42229
    var candidatePlanet = iterPlanets(attrInf.<none>);
    if (candidatePlanet == null) {
      // __add__@21
      // __add__@21
      // log@14164
      what.log("No planet with attribute " + reg2 + " found", what.errorColor);
      return;
    }
    // getService@12765
    // adminTeleport@16979
    adminTeleport(what.game.state.getService(st.service.$Teleport), candidatePlanet, false, null, null);
    // resolve@551
    var resInf = $Data.resource.resolve(reg2, true, true);
    if (resInf == null) {
      // __add__@21
      // __add__@21
      // log@14164
      what.log("Resource " + reg2 + " not found", what.errorColor);
      return;
    }
    // closure : <none>@42230
    candidatePlanet = iterPlanets(resInf.<none>);
    if (candidatePlanet == null) {
      // __add__@21
      // __add__@21
      // log@14164
      what.log("No planet with resource " + reg2 + " found", what.errorColor);
      return;
    }
    // getService@12765
    // adminTeleport@16979
    adminTeleport(what.game.state.getService(st.service.$Teleport), candidatePlanet, false, null, null);
  }
}

static function <none>(args: hl.types.ArrayObj): <none> {
  var len = args.length;
  if (len == 1) {
    var what = if (args.length <= 0) {
      null;
    } else {
      args.array[0];
    };
    // startsWith@15800
    if (startsWith(what, "r")) {
      return "res";
    }
    // startsWith@15800
    if (startsWith(what, "a")) {
      return "attr";
    }
  } else {
    if (len == 2) {
      if (args.length <= 0) {
      }
      // toLowerCase@1
      if (args.array[0].toLowerCase() != null) {
        if (args.array[0].toLowerCase().length == 4) {
          // string_compare@2484
        }
      }
      if (string_compare(args.array[0].toLowerCase().bytes, "attr", args.array[0].toLowerCase().length) != 0) {
        if (args.array[0].toLowerCase() != null) {
          if (args.array[0].toLowerCase().length == 3) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(args.array[0].toLowerCase().bytes, "res", args.array[0].toLowerCase().length) != 0) {
      } else {
        if (args.length <= 1) {
        }
        // resolve@551
        var attrInf = $Data.attribute.resolve(args.array[1], true, true);
        if (attrInf != null) {
          // startsWith@15800
          if (startsWith(attrInf.id, "Planet")) {
          }
        }
        if (attrInf.id == "PlanetNothing") {
          return "";
        }
        if (attrInf.id == null) {
        }
        // __add__@21
        return "" + attrInf.id;
        if (args.length <= 1) {
        }
        // resolve@551
        var resInf = $Data.resource.resolve(args.array[1], true, true);
        if (resInf == null) {
          return "";
        }
        if (resInf.id == null) {
        }
        // __add__@21
        return "" + resInf.id;
      }
    }
  }
  return "";
}

static function <none>(e: <none>, _: ent.SpaceObject): Bool {
  // toLowerCase@1
  // indexOf@5
  if (0 <= reg1.<field86>().toLowerCase().indexOf(e, null)) {
  }
  return false;
}

static function <none>(_: Function, _: ent.Entity): Bool {
  return reg0(reg1);
}

static function <none>(a: ui.Console, b: ent.SpaceObject, _: ent.SpaceObject): Int {
  if (a.game.me.currentShip != null) {
  }
  // rawDistance@5420
  if (a.game.me.currentShip != null) {
  }
  // rawDistance@5420
  return -1;
  return 1;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(name: ui.Console, into: <none>, _: Bool) {
  // toLowerCase@1
  name = into.toLowerCase();
  // alloc_array@333
  // <none>@334
  var matches = <none>(alloc_array([missing expr], 0));
  // closure : <none>@42233
  if (name.<none> == null) {
  } else {
    // closure : <none>@42234
  }
  // getEntities@4954
  while (name.game.getEntities(ent.$SpaceObject, name.<none>.<none>, true).length > 0) {
    if (name.game.getEntities(ent.$SpaceObject, name.<none>.<none>, true).length <= 0) {
      var e = null;
    }
    e = name.game.getEntities(ent.$SpaceObject, name.<none>.<none>, true).array[0];
    0++;
    // push@64
  }
  if (matches.length == 0) {
    // __add__@21
    // log@14164
    name.log("No match for " + name, null);
  }
  // closure : <none>@42235
  if (name.<none> == null) {
  } else {
    // closure : <none>@42236
  }
  // sort@68
  matches.sort(name.<none>.<none>);
  // getService@12765
  if (matches.length <= 0) {
  }
  // clientAdminTeleport@16971
  name.game.state.getService(st.service.$Teleport).clientAdminTeleport(matches.array[0], reg2);
}

static function <none>(x: ui.Console, y: Float, z: Float, _: Float) {
  // adminSetPosition@8812
  x.game.me.currentShip.adminSetPosition(new h3d.VectorImpl@664(y, z, reg3));
}

static function <none>(_: ui.Console) {
  if (reg0.game.me.currentShip != null) {
    var lat = if (reg0.game.me.currentShip.planet != null) {
      0;
    } else {
      3.141592653589793;
    };
    // getSize@7218
    var pos = new h3d.VectorImpl@664(reg0.game.me.currentShip.planet.x + reg0.game.me.currentShip.planet.getSize() + 1000 * [missing expr] * 0, reg0.game.me.currentShip.planet.y + reg0.game.me.currentShip.planet.getSize() + 1000 * [missing expr] * 0, reg0.game.me.currentShip.planet.z + reg0.game.me.currentShip.planet.getSize() + 1000 * [missing expr]);
    // adminSetPosition@8812
    reg0.game.me.currentShip.adminSetPosition(pos);
  }
}

static function <none>(_: ui.Console) {
  if (reg0.game.me.currentShip != null) {
    if (reg0.game.me.currentShip.planet != null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        // thrown@23
        throw thrown("Calling client-only API on server")
      }
      // alloc_array@333
      // <none>@334
      if (reg0.game.me.currentShip.planet.res.clientResources != null) {
      }
      if (reg0.game.me.currentShip.planet.res.resources == null) {
        // alloc_array@333
        // <none>@334
      }
      while (reg0.game.me.currentShip.planet.res.clientResources.length > 0) {
        if (reg0.game.me.currentShip.planet.res.clientResources.length <= 0) {
        }
        0++;
        // isType@8195
        if (reg0.game.me.currentShip.planet.res.clientResources.array[0].isType(3)) {
          // push@64
        }
      }
      if (null == null) {
        // random@386
      } else {
        null.seed = 36969 * null.seed && 65535 + null.seed >> 16;
        null.seed2 = 18000 * null.seed2 && 65535 + null.seed2 >> 16;
      }
      var deposit = if (<none>(alloc_array([missing expr], 0)).length <= null.seed << 16 + null.seed2 && 1073741823 % <none>(alloc_array([missing expr], 0)).length) {
        null;
      } else {
        <none>(alloc_array([missing expr], 0)).array[null.seed << 16 + null.seed2 && 1073741823 % <none>(alloc_array([missing expr], 0)).length];
      };
      if (deposit != null) {
        // getSnappedTerrainPositionFromPos@22218
        var pos = getSnappedTerrainPositionFromPos(new h3d.VectorImpl@664(deposit.x, deposit.y, deposit.z), reg0.game.me.currentShip.planet, 50);
        // adminSetPosition@8812
        reg0.game.me.currentShip.adminSetPosition(pos);
      }
    }
  }
}

static function <none>(_: ui.Console) {
  if (reg0.game.me.currentShip != null) {
  }
  reg0.game.savedPosOrient = {qw: new h3d.Quat@656(new h3d.VectorImpl@664(reg0.game.me.persona.rotateX, reg0.game.me.persona.rotateY, reg0.game.me.persona.rotateZ), new h3d.VectorImpl@664(reg0.game.me.persona.rotateUpX, reg0.game.me.persona.rotateUpY, reg0.game.me.persona.rotateUpZ)).w, qx: new h3d.Quat@656(new h3d.VectorImpl@664(reg0.game.me.persona.rotateX, reg0.game.me.persona.rotateY, reg0.game.me.persona.rotateZ), new h3d.VectorImpl@664(reg0.game.me.persona.rotateUpX, reg0.game.me.persona.rotateUpY, reg0.game.me.persona.rotateUpZ)).x, qy: new h3d.Quat@656(new h3d.VectorImpl@664(reg0.game.me.persona.rotateX, reg0.game.me.persona.rotateY, reg0.game.me.persona.rotateZ), new h3d.VectorImpl@664(reg0.game.me.persona.rotateUpX, reg0.game.me.persona.rotateUpY, reg0.game.me.persona.rotateUpZ)).y, qz: new h3d.Quat@656(new h3d.VectorImpl@664(reg0.game.me.persona.rotateX, reg0.game.me.persona.rotateY, reg0.game.me.persona.rotateZ), new h3d.VectorImpl@664(reg0.game.me.persona.rotateUpX, reg0.game.me.persona.rotateUpY, reg0.game.me.persona.rotateUpZ)).z, x: reg0.game.me.persona.x, y: reg0.game.me.persona.y, z: reg0.game.me.persona.z};
}

static function <none>(_: ui.Console) {
  if (reg0.game.savedPosOrient != null) {
    if (reg0.game.me.currentShip != null) {
    }
    // _setPosOrient@8809
    reg0.game.me.persona._setPosOrient(reg0.game.me.persona.locationId, reg0.game.savedPosOrient);
  }
}

static function <none>(_: ui.Console) {
  var timer = $Main.PREFS.serverDBUpdateTimer;
  if (timer == null) {
    // log@14164
    reg0.log("autosave: disabled", null);
  } else {
    // formatTime@20759
    // __add__@21
    // log@14164
    reg0.log("autosave: " + formatTime(timer, true, null, null), null);
  }
}

static function <none>(arg: ui.Console, _: <none>) {
  // closure : <none>@42243
  var logAutosave = arg.<none>;
  if (reg1 != "i") {
  }
  if (reg1 == "info") {
    logAutosave();
    return;
  }
  var timer = null;
  if (reg1 != null) {
    // parseFloat@390
    timer = parseFloat(reg1);
  }
  if (timer != null) {
  }
  if (timer != null) {
  }
  if (timer == $Math.NaN) {
    $Main.PREFS.serverDBUpdateTimer = null;
  } else {
    $Main.PREFS.serverDBUpdateTimer = timer * 60;
  }
  savePrefs();
  logAutosave();
}

static function <none>(_: ui.Console) {
  var renderer = reg0.game.s3d.renderer;
  if (renderer.displayMode == "Debug") {
  }
  renderer.displayMode = "Debug";
}

static function <none>() {}

static function <none>(b: ui.Console, _: other) {
  if (reg1 == null) {
    if (b.game.ctrl.currentInput.cameraFollowMode != [unknown enum variant]) {
    }
    b = false;
  }
  if (b) {
    b.game.ctrl.currentInput.cameraFollowMode = [unknown enum variant];
  } else {
    b.game.ctrl.currentInput.cameraFollowMode = [unknown enum variant];
  }
}

static function <none>(s: ui.Console, _: Float) {
  // adminSetSpeed@12847
  s.game.state.adminSetSpeed(reg1);
}

static function <none>(fov: ui.Console, _: other) {
  if (reg1 != null) {
  }
  // setFov@4972
  fov.game.setFov($Const.CameraFov);
}

static function <none>(name: ui.Console, value: <none>, _: Int) {
  // resolve@551
  var inf = $Data.attribute.resolve(value, true, true);
  if (inf == null) {
    // __add__@21
    // __add__@21
    // log@14164
    name.log("Unkown [" + value + "] Experience attribute", name.errorColor);
    return;
  }
  // adminGiveExp@11525
  name.game.me.progress.adminGiveExp(inf.id, reg2);
}

static function <none>(args: hl.types.ArrayObj): <none> {
  if (args.length != 1) {
    return "";
  }
  if (args.length <= 0) {
  }
  // resolve@551
  var inf = $Data.attribute.resolve(args.array[0], true, true);
  if (inf == null) {
    return "";
  }
  if (inf.id == null) {
  }
  // __add__@21
  return "" + inf.id;
}

static function <none>(name: ui.Console, level: <none>, _: other) {
  if (level == "all") {
    while ($Data.craft.all.length > 0) {
      reg11++;
      if ($Data.craft.all.length <= 0) {
        var c = null;
      }
      c = $Data.craft.all.array[0];
      if (c.unlockType != 4) {
        continue;
      }
      if (c.inputs.length <= 0) {
      }
      // adminStudyItem@11544
      name.game.me.progress.adminStudyItem(c.inputs.array[0].item, 2147483647);
    }
    return;
  }
  // __add__@21
  // resolve@551
  var inf = $Data.craft.resolve("Study" + level, true, true);
  if (inf != null) {
  }
  if (inf.unlockType != 4) {
    // __add__@21
    // __add__@21
    // log@14164
    name.log("Unkown [" + level + "] Study", name.errorColor);
    return;
  }
  if (inf.inputs.length <= 0) {
  }
  if (reg2 != null) {
  }
  // adminStudyItem@11544
  name.game.me.progress.adminStudyItem(inf.inputs.array[0].item, 1);
}

static function <none>(args: hl.types.ArrayObj): <none> {
  if (args.length != 1) {
    return "";
  }
  if (args.length <= 0) {
  }
  // __add__@21
  // resolve@551
  var c = $Data.craft.resolve("Study" + args.array[0], true, true);
  if (c == null) {
    return "all";
  }
  if (c.id == null) {
  }
  // __add__@21
  // substr@8
  return "" + c.id.substr(5, null);
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(_: ui.Console, _: Bool) {
  if (null == null) {
  } else {
    // closure : <none>@42255
  }
  // getWindow@13701
  if (_.game.ui.getWindow(ui.win.b.$TechnologyXp, null.<none>) != null) {
    // rebuild@10243
    _.game.ui.getWindow(ui.win.b.$TechnologyXp, null.<none>).rebuild();
  }
}

static function <none>(current: ui.Console, claimed: Int, _: other) {
  if (reg2 == null) {
  }
  if (current.game.me.currentShip != null) {
  } else {
    // getCurrentPlanet@10092
  }
  if (current.game.me.persona.getCurrentPlanet() == null) {
    // log@14164
    current.log("Not on planet", current.errorColor);
    return;
  }
  // getLocalBase@6910
  var base = current.game.me.getLocalBase();
  if (base == null) {
    // log@14164
    current.log("No base found", current.errorColor);
    return;
  }
  // getAttribute@17130
  if (base.getAttribute("MaxTechXP") == 0) {
    // log@14164
    current.log("Base can't handle Technology XP", current.errorColor);
    return;
  }
  // getAttribute@17130
  if (0 > claimed) {
    current = 0;
  } else {
    if (current > base.getAttribute("MaxTechXP")) {
      current = base.getAttribute("MaxTechXP");
    }
  }
  if (0 > 0) {
  } else {
    if (0 > current) {
    }
  }
  claimed = 0;
  // closure : <none>@42254
  // adminSetTechXP@17241
  base.adminSetTechXP(reg17, claimed, current.<none>);
}

static function <none>(v: other) {
  $Main.PREFS.reservedMem = v;
  savePrefs();
}

static function <none>(name: ui.Console, value: <none>, _: Int) {
  // resolve@551
  var inf = $Data.attribute.resolve(value, true, true);
  if (inf == null) {
    // __add__@21
    // __add__@21
    // log@14164
    name.log("Unkown [" + value + "] Level attribute", name.errorColor);
    return;
  }
  // adminSetAttributeLevel@11526
  name.game.me.progress.adminSetAttributeLevel(inf.id, reg2);
}

static function <none>(what: ui.Console, name: <none>, _: <none>) {
  if (name == null) {
    what = "";
  }
  // toLowerCase@1
  if (what.toLowerCase() != null) {
    if (what.toLowerCase().length == 3) {
      // string_compare@2484
    }
  }
  if (string_compare(what.toLowerCase().bytes, "all", what.toLowerCase().length) != 0) {
    if (what.toLowerCase() != null) {
      if (what.toLowerCase().length == 5) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(what.toLowerCase().bytes, "custo", what.toLowerCase().length) != 0) {
    if (what.toLowerCase() != null) {
      if (what.toLowerCase().length == 4) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(what.toLowerCase().bytes, "item", what.toLowerCase().length) != 0) {
    if (what.toLowerCase() != null) {
      if (what.toLowerCase().length == 7) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(what.toLowerCase().bytes, "nocusto", what.toLowerCase().length) != 0) {
    if (what.toLowerCase() != null) {
      if (what.toLowerCase().length == 6) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(what.toLowerCase().bytes, "noitem", what.toLowerCase().length) != 0) {
    if (what.toLowerCase() != null) {
      if (what.toLowerCase().length == 4) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(what.toLowerCase().bytes, "none", what.toLowerCase().length) != 0) {
    if (what.toLowerCase() != null) {
      if (what.toLowerCase().length == 8) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(what.toLowerCase().bytes, "nopermit", what.toLowerCase().length) != 0) {
    if (what.toLowerCase() != null) {
      if (what.toLowerCase().length == 7) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(what.toLowerCase().bytes, "noplant", what.toLowerCase().length) != 0) {
    if (what.toLowerCase() != null) {
      if (what.toLowerCase().length == 6) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(what.toLowerCase().bytes, "noscan", what.toLowerCase().length) != 0) {
    if (what.toLowerCase() != null) {
      if (what.toLowerCase().length == 7) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(what.toLowerCase().bytes, "nospace", what.toLowerCase().length) != 0) {
    if (what.toLowerCase() != null) {
      if (what.toLowerCase().length == 6) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(what.toLowerCase().bytes, "permit", what.toLowerCase().length) != 0) {
    if (what.toLowerCase() != null) {
      if (what.toLowerCase().length == 5) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(what.toLowerCase().bytes, "plant", what.toLowerCase().length) != 0) {
    if (what.toLowerCase() != null) {
      if (what.toLowerCase().length == 3) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(what.toLowerCase().bytes, "res", what.toLowerCase().length) != 0) {
    if (what.toLowerCase() != null) {
      if (what.toLowerCase().length == 4) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(what.toLowerCase().bytes, "scan", what.toLowerCase().length) != 0) {
    if (what.toLowerCase() != null) {
      if (what.toLowerCase().length == 5) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(what.toLowerCase().bytes, "space", what.toLowerCase().length) != 0) {
    // log@14164
    what.log("discover space|scan|permit|item|custo|plant|res|nospace|noscan|nopermit|noitem|nocusto|noplant|all|none [name]", null);
  } else {
    // adminDiscoverAll@11520
    what.game.me.progress.adminDiscoverAll(true);
    // adminScanAll@11534
    what.game.me.progress.adminScanAll(true);
    // adminPermitAll@11538
    what.game.me.progress.adminPermitAll(true);
    // adminItemAll@11535
    what.game.me.progress.adminItemAll(true);
    // adminUnlockCustoAll@11546
    what.game.me.progress.adminUnlockCustoAll(true);
    // adminPlantAll@11530
    what.game.me.progress.adminPlantAll(true);
    while ($Data.attribute.all.length > 0) {
      reg6++;
      if ($Data.attribute.all.length <= 0) {
        var a = null;
      }
      a = $Data.attribute.all.array[0];
      if (a.group == 12) {
        // adminGiveExp@11525
        what.game.me.progress.adminGiveExp(a.id, 100000);
      }
    }
    if (reg2 == null) {
      // adminUnlockCustoAll@11546
      what.game.me.progress.adminUnlockCustoAll(true);
    } else {
      // resolve@551
      var c = $Data.custo.resolve(reg2, false, true);
      if (c == null) {
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("No custo found with " + reg2 + " in id")
      }
      // adminUnlockCusto@11545
      what.game.me.progress.adminUnlockCusto(c.id, null);
    }
    if (reg2 == null) {
      // adminItemAll@11535
      what.game.me.progress.adminItemAll(true);
    } else {
      // resolve@551
      var it = $Data.item.resolve(reg2, false, true);
      if (it == null) {
        // __add__@21
        // thrown@23
        throw thrown("Unknown item " + reg2)
      }
      // adminDiscoverItem@11531
      what.game.me.progress.adminDiscoverItem(it.id);
    }
    // adminUnlockCustoAll@11546
    what.game.me.progress.adminUnlockCustoAll(false);
    // adminItemAll@11535
    what.game.me.progress.adminItemAll(false);
    // adminDiscoverAll@11520
    what.game.me.progress.adminDiscoverAll(false);
    // adminScanAll@11534
    what.game.me.progress.adminScanAll(false);
    // adminPermitAll@11538
    what.game.me.progress.adminPermitAll(false);
    // adminItemAll@11535
    what.game.me.progress.adminItemAll(false);
    // adminUnlockCustoAll@11546
    what.game.me.progress.adminUnlockCustoAll(false);
    // adminPlantAll@11530
    what.game.me.progress.adminPlantAll(false);
    // adminPermitAll@11538
    what.game.me.progress.adminPermitAll(false);
    // adminPlantAll@11530
    what.game.me.progress.adminPlantAll(false);
    // adminScanAll@11534
    what.game.me.progress.adminScanAll(false);
    // adminDiscoverAll@11520
    what.game.me.progress.adminDiscoverAll(false);
    if (reg2 == null) {
      // adminPermitAll@11538
      what.game.me.progress.adminPermitAll(true);
    } else {
      // resolve@551
      var permit = $Data.permit.resolve(reg2, false, true);
      if (permit == null) {
        // __add__@21
        // thrown@23
        throw thrown("Unknown permit " + reg2)
      }
      // adminUnlockPermit@11537
      what.game.me.progress.adminUnlockPermit(permit.id);
    }
    if (reg2 == null) {
      // adminPlantAll@11530
      what.game.me.progress.adminPlantAll(true);
    } else {
      // resolve@551
      var p = $Data.farm.resolve(reg2, false, true);
      if (p == null) {
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("No plant found with " + reg2 + " in id")
      }
      // adminDiscoverPlant@11529
      what.game.me.progress.adminDiscoverPlant(p.id);
    }
    // resolve@551
    var r = $Data.resource.resolve(reg2, false, true);
    if (r == null) {
      // __add__@21
      // thrown@23
      throw thrown("Unknown resource " + reg2)
    }
    // adminDiscoverResource@11532
    what.game.me.progress.adminDiscoverResource(r.id);
    if (reg2 == null) {
      // adminScanAll@11534
      what.game.me.progress.adminScanAll(true);
    } else {
      // resolve@551
      var res = $Data.resource.resolve(reg2, false, true);
      if (res == null) {
        // __add__@21
        // thrown@23
        throw thrown("Unknown ressource " + reg2)
      }
      // adminScan@11518
      what.game.me.progress.adminScan(res.id);
    }
    if (reg2 == null) {
      // adminDiscoverAll@11520
      what.game.me.progress.adminDiscoverAll(true);
    } else {
      // locateSystem@14173
      var sys = what.locateSystem(reg2);
      if (sys != null) {
        // adminDiscover@11519
        what.game.me.progress.adminDiscover(sys);
        return;
      }
      // locatePlanet@14174
      p = what.locatePlanet(reg2);
      if (p != null) {
        // adminDiscover@11519
        what.game.me.progress.adminDiscover(p);
        return;
      }
      // locateBuilding@14175
      var b = what.locateBuilding(reg2);
      if (b != null) {
        // adminDiscover@11519
        what.game.me.progress.adminDiscover(b);
        return;
      }
      // __add__@21
      // thrown@23
      throw thrown("Unknown body " + reg2)
    }
  }
}

static function <none>(what: ui.Console, name: <none>, _: <none>) {
  if (name == null) {
    what = "";
  }
  // toLowerCase@1
  if (what.toLowerCase() != null) {
    if (what.toLowerCase().length == 3) {
      // string_compare@2484
    }
  }
  if (string_compare(what.toLowerCase().bytes, "all", what.toLowerCase().length) != 0) {
    if (what.toLowerCase() != null) {
      if (what.toLowerCase().length == 6) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(what.toLowerCase().bytes, "planet", what.toLowerCase().length) != 0) {
    if (what.toLowerCase() != null) {
      if (what.toLowerCase().length == 6) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(what.toLowerCase().bytes, "sector", what.toLowerCase().length) != 0) {
    if (what.toLowerCase() != null) {
      if (what.toLowerCase().length == 6) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(what.toLowerCase().bytes, "system", what.toLowerCase().length) != 0) {
    // log@14164
    what.log("explore all|sector|system|planet [name]", null);
  } else {
    if (what.game.me.currentShip != null) {
    }
    if (what.game.me.persona.cinematicSystem != null) {
    }
    if (what.game.me.persona.currentSystem.sector.quadrant.sectors == null) {
    }
    while (what.game.me.persona.currentSystem.sector.quadrant.sectors.array.length > 0) {
      reg6++;
      if (what.game.me.persona.currentSystem.sector.quadrant.sectors.array.length <= 0) {
        var sec = null;
      }
      sec = what.game.me.persona.currentSystem.sector.quadrant.sectors.array.array[0];
      if (sec.systems == null) {
      }
      while (sec.systems.array.length > 0) {
        reg24++;
        if (sec.systems.array.length <= 0) {
          var sys = null;
        }
        sys = sec.systems.array.array[0];
        if (sys.planets == null) {
        }
        while (sys.planets.array.length > 0) {
          reg29++;
          if (sys.planets.array.length <= 0) {
            var p = null;
          }
          p = sys.planets.array.array[0];
          // adminExplorePlanet@11527
          what.game.me.progress.adminExplorePlanet(p);
        }
      }
    }
    // locatePlanet@14174
    var planet = what.locatePlanet(reg2);
    if (planet == null) {
      // log@14164
      what.log("Can't find the planet to explore", null);
      return;
    }
    // adminExplorePlanet@11527
    what.game.me.progress.adminExplorePlanet(planet);
    // locateSector@14172
    var sector = what.locateSector(reg2);
    if (sector == null) {
      // log@14164
      what.log("Can't find the sector to explore", null);
      return;
    }
    if (sector.systems == null) {
    }
    while (sector.systems.array.length > 0) {
      reg6++;
      if (sector.systems.array.length <= 0) {
        sys = null;
      }
      sys = sector.systems.array.array[0];
      if (sys.planets == null) {
      }
      while (sys.planets.array.length > 0) {
        reg24++;
        if (sys.planets.array.length <= 0) {
          p = null;
        }
        p = sys.planets.array.array[0];
        // adminExplorePlanet@11527
        what.game.me.progress.adminExplorePlanet(p);
      }
    }
    // locateSystem@14173
    var system = what.locateSystem(reg2);
    if (system == null) {
      // log@14164
      what.log("Can't find the system to explore", null);
      return;
    }
    if (system.planets == null) {
    }
    while (system.planets.array.length > 0) {
      reg6++;
      if (system.planets.array.length <= 0) {
        p = null;
      }
      p = system.planets.array.array[0];
      // adminExplorePlanet@11527
      what.game.me.progress.adminExplorePlanet(p);
    }
  }
}

static function <none>(name: ui.Console, _: <none>): ent.Planet {
  if (name.game.me.currentShip != null) {
  }
  if (name.game.me.persona.cinematicSystem != null) {
  }
  if (name.game.me.persona.currentSystem.sector.quadrant.sectors == null) {
  }
  while (name.game.me.persona.currentSystem.sector.quadrant.sectors.array.length > 0) {
    reg16++;
    if (name.game.me.persona.currentSystem.sector.quadrant.sectors.array.length <= 0) {
      var sec = null;
    }
    sec = name.game.me.persona.currentSystem.sector.quadrant.sectors.array.array[0];
    if (sec.systems == null) {
    }
    while (sec.systems.array.length > 0) {
      reg17++;
      if (sec.systems.array.length <= 0) {
        var sys = null;
      }
      sys = sec.systems.array.array[0];
      if (sys.planets == null) {
      }
      while (sys.planets.array.length > 0) {
        reg22++;
        if (sys.planets.array.length <= 0) {
          var p = null;
        }
        p = sys.planets.array.array[0];
        if (p.<field86>() == reg1) {
          return p;
        }
      }
    }
  }
  return null;
}

static function <none>(pName: ui.Console, _: <none>) {
  if (reg1 != null) {
    // closure : <none>@42261
    var findPlanet = pName.<none>;
    // toLowerCase@1
    if (reg1.toLowerCase() == "all") {
      if (pName.game.me.currentShip != null) {
      }
      if (pName.game.me.persona.cinematicSystem != null) {
      }
      if (pName.game.me.persona.currentSystem.sector.quadrant.sectors == null) {
      }
      while (pName.game.me.persona.currentSystem.sector.quadrant.sectors.array.length > 0) {
        reg21++;
        if (pName.game.me.persona.currentSystem.sector.quadrant.sectors.array.length <= 0) {
          var sec = null;
        }
        sec = pName.game.me.persona.currentSystem.sector.quadrant.sectors.array.array[0];
        if (sec.systems == null) {
        }
        while (sec.systems.array.length > 0) {
          reg22++;
          if (sec.systems.array.length <= 0) {
            var sys = null;
          }
          sys = sec.systems.array.array[0];
          if (sys.planets == null) {
          }
          while (sys.planets.array.length > 0) {
            reg27++;
            if (sys.planets.array.length <= 0) {
              var p = null;
            }
            p = sys.planets.array.array[0];
            // adminScanPlanet@11528
            pName.game.me.progress.adminScanPlanet(p);
          }
        }
      }
      return;
    }
    var planet = findPlanet(reg1);
    if (planet != null) {
      // adminScanPlanet@11528
      pName.game.me.progress.adminScanPlanet(planet);
    } else {
      // __add__@21
      // log@14164
      pName.log("Planet not found : " + reg1, null);
    }
    return;
  }
  if (pName.game.me.currentShip != null) {
  }
  if (pName.game.me.persona.planet == null) {
    // log@14164
    pName.log("Provide a planet name or be on one", null);
    return;
  }
  if (pName.game.me.currentShip != null) {
  }
  // adminScanPlanet@11528
  pName.game.me.progress.adminScanPlanet(pName.game.me.persona.planet);
}

static function <none>(_: Bool) {}

static function <none>(name: ui.Console, _: <none>) {
  // resolve@551
  var m = $Data.mission.resolve(reg1, true, true);
  if (m == null) {
    // __add__@21
    // __add__@21
    // log@14164
    name.log("No mission found with " + reg1 + " in id", null);
    return;
  }
  // closure : <none>@42263
  // adminAddMission@12906
  name.game.state.missionManager.adminAddMission(m.id, (_: Bool) -> {
  });
}

static function <none>(args: hl.types.ArrayObj): <none> {
  if (args.length != 1) {
    return "";
  }
  if (args.length <= 0) {
  }
  // resolve@551
  var m = $Data.mission.resolve(args.array[0], true, true);
  if (m == null) {
    return "";
  }
  if (m.id == null) {
  }
  // __add__@21
  return "" + m.id;
}

static function <none>(_: ui.Console, _: Bool) {
  // toggleWindow@13704
}

static function <none>(name: ui.Console, _: <none>) {
  if (name.game.me.pinnedMissions.array.length <= 0) {
  }
  var id = name.game.me.pinnedMissions.array.bytes[0 << 2];
  if (reg1 != null) {
    id = null;
    if (name.game.me.progress.staticMissions == null) {
    }
    while (name.game.me.progress.staticMissions.array.length > 0) {
      reg8++;
      if (name.game.me.progress.staticMissions.array.length <= 0) {
        var m = null;
      }
      m = name.game.me.progress.staticMissions.array.array[0];
      // get@1970
      if (get(m.guid) != null) {
      }
      if (null == reg1) {
        id = m.uid;
        break;
      }
    }
    if (id == null) {
      // hasCompletedMission@11403
      if (name.game.me.progress.hasCompletedMission(reg1)) {
        // adminRemoveMission@12908
        name.game.state.missionManager.adminRemoveMission(reg1);
        return;
      }
    }
  }
  if (id == null) {
    return;
  }
  // closure : <none>@42266
  // adminCancelMission@12907
  name.game.state.missionManager.adminCancelMission(id, name.<none>);
}

static function <none>(_: Bool) {}

static function <none>(name: ui.Console, success: <none>, _: other) {
  success = if (reg2 == null) {
    true;
  } else {
    reg2;
  };
  var id = null;
  if (name.game.me.pinnedMissions == null) {
  }
  while (name.game.me.pinnedMissions.array.length > 0) {
    reg12++;
    if (name.game.me.pinnedMissions.array.length <= 0) {
      var mid = 0;
    }
    mid = name.game.me.pinnedMissions.array.bytes[mid << 2];
    // resolveMissionId@11401
    var inf = name.game.me.progress.resolveMissionId(mid);
    if (inf.flags.value && 2 == 0) {
      id = mid;
      break;
    }
  }
  if (success != null) {
    if (name.game.me.progress.staticMissions == null) {
    }
    while (name.game.me.progress.staticMissions.array.length > 0) {
      reg12++;
      if (name.game.me.progress.staticMissions.array.length <= 0) {
        var m = null;
      }
      m = name.game.me.progress.staticMissions.array.array[0];
      // get@1970
      if (get(m.guid) != null) {
      }
      if (null == success) {
        id = m.uid;
        break;
      }
    }
  }
  if (success == "all") {
    // adminCompleteAllMissions@12909
    name.game.state.missionManager.adminCompleteAllMissions();
    return;
  }
  if (id == null) {
    return;
  }
  // closure : <none>@42268
  // adminCompleteMission@12910
  name.game.state.missionManager.adminCompleteMission(id, success, (_: Bool) -> {
  });
}

static function <none>(_: ui.Console) {
  if (reg0.game.me.pinnedMissions == null) {
  }
  while (reg0.game.me.pinnedMissions.array.length > 0) {
    reg8++;
    if (reg0.game.me.pinnedMissions.array.length <= 0) {
      var mid = 0;
    }
    mid = reg0.game.me.pinnedMissions.array.bytes[mid << 2];
    // resolveMissionId@11401
    var m = reg0.game.me.progress.resolveMissionId(mid);
    if (m != null) {
      // get_inf@12920
      if (m.get_inf().id == null) {
      }
      // __add__@21
      // print@16673
      // __add__@21
      // log@14164
      reg0.log(m.get_inf().id + " = " + print(m.vars, null, null), null);
    }
  }
}

static function <none>(kind: ui.Console, _: <none>) {
  // adminResetInstance@11539
  kind.game.me.progress.adminResetInstance(reg1);
}

static function <none>(name: ui.Console, _: <none>) {
  if (name.game.me.pinnedMissions.array.length <= 0) {
  }
  var m = name.game.me.pinnedMissions.array.bytes[0 << 2];
  if (m == null) {
    return;
  }
  // adminEventMission@12911
  name.game.state.missionManager.adminEventMission(m, reg1, null);
}

static function <none>(v: ui.Console, _: other) {
  if (v.game.me.currentShip.planet != null) {
  }
  if (v.game.me.currentShip.planet.<field92>()) {
    // log@14164
    v.log("Ship needs to be in planet", null);
    return;
  }
  if (reg1 == null) {
    v = 0;
  }
  var shipDir = new h3d.VectorImpl@664(v.game.me.currentShip.rotateX, v.game.me.currentShip.rotateY, v.game.me.currentShip.rotateZ);
  var rotQ = new h3d.Quat@656(null, null, null, null);
  rotQ = new h3d.Quat@656(shipDir, [missing expr]);
  // toMatrix@4363
  var rotM = rotQ.toMatrix(null);
  // rotateAxis@4160
  rotM.rotateAxis(shipDir, -v * 3.141592653589793 / 180);
  // math_sqrt@15808
  // math_sqrt@15808
  // isNearlyZero@17607
  if (isNearlyZero(rotM._11 * 1 / math_sqrt(0) - v.game.me.currentShip.rotateX, 0.0001)) {
    // isNearlyZero@17607
    if (isNearlyZero(rotM._12 * 1 / math_sqrt(0) - v.game.me.currentShip.rotateY, reg38)) {
      // isNearlyZero@17607
      if (isNearlyZero(rotM._13 * 1 / math_sqrt(0) - v.game.me.currentShip.rotateZ, reg39)) {
        // isNearlyZero@17607
        if (isNearlyZero(rotM._31 * 1 / math_sqrt(0) - v.game.me.currentShip.rotateUpX, reg40)) {
          // isNearlyZero@17607
          if (isNearlyZero(rotM._32 * 1 / math_sqrt(0) - v.game.me.currentShip.rotateUpY, reg41)) {
            // isNearlyZero@17607
            if (isNearlyZero(rotM._33 * 1 / math_sqrt(0) - v.game.me.currentShip.rotateUpZ, reg42)) {
              // isNearlyZero@17607
              if (isNearlyZero(0 - v.game.me.currentShip.tiltX, reg43)) {
                // isNearlyZero@17607
              }
            }
          }
        }
      }
    }
  }
  if (!isNearlyZero(0 - v.game.me.currentShip.tiltY, reg45)) {
    // _orientTo@8810
    _orientTo(v.game.me.currentShip, v.game.me.currentShip.locationId, rotM._11 * 1 / math_sqrt(0), rotM._12 * 1 / math_sqrt(0), rotM._13 * 1 / math_sqrt(0), rotM._31 * 1 / math_sqrt(0), rotM._32 * 1 / math_sqrt(0), rotM._33 * 1 / math_sqrt(0), 0, 0);
  }
}

static function <none>(v: ui.Console, _: other) {
  if (v.game.me.currentShip.planet != null) {
  }
  if (v.game.me.currentShip.planet.<field92>()) {
    // log@14164
    v.log("Ship needs to be in planet", null);
    return;
  }
  if (reg1 == null) {
    v = 0;
  }
  var shipUp.x = v.game.me.currentShip.rotateUpX;
  var shipUp.y = v.game.me.currentShip.rotateUpY;
  var shipUp.z = v.game.me.currentShip.rotateUpZ;
  var shipDir.x = v.game.me.currentShip.rotateX;
  var shipDir.y = v.game.me.currentShip.rotateY;
  var shipDir.z = v.game.me.currentShip.rotateZ;
  var rotQ = new h3d.Quat@656(null, null, null, null);
  rotQ = new h3d.Quat@656(null, [missing expr]);
  // toMatrix@4363
  var rotM = rotQ.toMatrix(null);
  // rotateAxis@4160
  rotM.rotateAxis(new h3d.VectorImpl@664(v.game.me.currentShip.rotateUpY * v.game.me.currentShip.rotateZ - v.game.me.currentShip.rotateUpZ * v.game.me.currentShip.rotateY, v.game.me.currentShip.rotateUpZ * v.game.me.currentShip.rotateX - v.game.me.currentShip.rotateUpX * v.game.me.currentShip.rotateZ, v.game.me.currentShip.rotateUpX * v.game.me.currentShip.rotateY - v.game.me.currentShip.rotateUpY * v.game.me.currentShip.rotateX), -v * 3.141592653589793 / 180);
  // math_sqrt@15808
  // math_sqrt@15808
  // isNearlyZero@17607
  if (isNearlyZero(rotM._11 * 1 / math_sqrt(0) - v.game.me.currentShip.rotateX, 0.0001)) {
    // isNearlyZero@17607
    if (isNearlyZero(rotM._12 * 1 / math_sqrt(0) - v.game.me.currentShip.rotateY, reg52)) {
      // isNearlyZero@17607
      if (isNearlyZero(rotM._13 * 1 / math_sqrt(0) - v.game.me.currentShip.rotateZ, reg53)) {
        // isNearlyZero@17607
        if (isNearlyZero(rotM._31 * 1 / math_sqrt(0) - v.game.me.currentShip.rotateUpX, reg54)) {
          // isNearlyZero@17607
          if (isNearlyZero(rotM._32 * 1 / math_sqrt(0) - v.game.me.currentShip.rotateUpY, reg55)) {
            // isNearlyZero@17607
            if (isNearlyZero(rotM._33 * 1 / math_sqrt(0) - v.game.me.currentShip.rotateUpZ, reg56)) {
              // isNearlyZero@17607
              if (isNearlyZero(0 - v.game.me.currentShip.tiltX, reg57)) {
                // isNearlyZero@17607
              }
            }
          }
        }
      }
    }
  }
  if (!isNearlyZero(0 - v.game.me.currentShip.tiltY, reg59)) {
    // _orientTo@8810
    _orientTo(v.game.me.currentShip, v.game.me.currentShip.locationId, rotM._11 * 1 / math_sqrt(0), rotM._12 * 1 / math_sqrt(0), rotM._13 * 1 / math_sqrt(0), rotM._31 * 1 / math_sqrt(0), rotM._32 * 1 / math_sqrt(0), rotM._33 * 1 / math_sqrt(0), 0, 0);
  }
}

static function <none>(_: ui.Console) {
  reg0.game.ctrl.currentOverEntity();
}

static function <none>(kind: ui.Console, _: <none>) {
  // resolve@551
  var inf = $Data.shake.resolve(reg1, false, true);
  // shakeImpulse@14187
  kind.game.shake.shakeImpulse(inf.id, null);
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(b: ui.Console, _: other) {
  if (reg1 == null) {
    if ($Game._inst.s3d.interactives.length > 0) {
      if ($Game._inst.s3d.interactives.length <= 0) {
      }
    }
    if ($Game._inst.s3d.interactives.array[0].debugObj == null) {
    }
    b = false;
  }
  while ($Game._inst.s3d.interactives.length > 0) {
    if ($Game._inst.s3d.interactives.length <= 0) {
      var i = null;
    }
    i = $Game._inst.s3d.interactives.array[0];
    0++;
    // set_showDebug@3986
  }
  if (null == null) {
  } else {
    // closure : <none>@42277
  }
  // getWindow@13701
  var galaxy = b.game.ui.getWindow(ui.win.menu.galaxy.$Galaxy, null.<none>);
  if (galaxy != null) {
    while (galaxy.scene.scene.s3d.interactives.length > 0) {
      if (galaxy.scene.scene.s3d.interactives.length <= 0) {
        i = null;
      }
      i = galaxy.scene.scene.s3d.interactives.array[0];
      0++;
      // set_showDebug@3986
    }
  }
}

static function <none>(_: ui.Console) {
  // set_visible@3102
  if ($Game._inst.s2d.visible) {
  }
  // __add__@21
  // log@14164
  reg0.log("UI " + "OFF", null);
}

static function <none>(_: ui.Console) {
  $Main.PREFS.hidePlayer = !$Main.PREFS.hidePlayer;
  if (reg0.game.me.lastShip.obj != null) {
    if (!$Main.PREFS.hidePlayer) {
      reg0.game.me.lastShip.obj.flags = reg0.game.me.lastShip.obj.flags || 2;
    } else {
      reg0.game.me.lastShip.obj.flags = reg0.game.me.lastShip.obj.flags && 2 ^ -1;
    }
  }
}

static function <none>(b: other, _: Bool) {
  if (b.0.game.me.currentShip == null) {
    return;
  }
  // set_ship@13599
  // refreshSkills@13868
  b.0.game.ui.skillBar.refreshSkills();
  // initObject@9091
  b.1.initObject();
  // initInteractive@5395
  b.1.initInteractive();
}

static function <none>(name: ui.Console, _: <none>) {
  // resolve@551
  var model = $Data.shipModel.resolve(reg1, false, true);
  if (model == null) {
    // __add__@21
    // log@14164
    name.log("Unknown ship model " + reg1, null);
    return;
  }
  var ship = if (name.game.me.currentShip != null) {
    name.game.me.currentShip;
  } else {
    name.game.me.lastShip;
  };
  if (ship == null) {
    // log@14164
    name.log("Can't find available ship", null);
    return;
  }
  // closure capture
  <construct0>().0 = name;
  // closure capture
  <construct0>().1 = ship;
  // closure : <none>@42281
  // adminSetCdbModel@8973
  ship.adminSetCdbModel(model.id, (b: other, _: Bool) -> {
    if (b.0.game.me.currentShip == null) {
      return;
    }
    // set_ship@13599
    // refreshSkills@13868
    b.0.game.ui.skillBar.refreshSkills();
    // initObject@9091
    b.1.initObject();
    // initInteractive@5395
    b.1.initInteractive();
  });
}

static function <none>(args: hl.types.ArrayObj): <none> {
  if (args.length != 1) {
    return "";
  }
  if (args.length <= 0) {
  }
  // resolve@551
  var m = $Data.shipModel.resolve(args.array[0], true, true);
  if (m == null) {
    return "";
  }
  if (m.id == null) {
  }
  // __add__@21
  return "" + m.id;
}

static function <none>(sector: st.Sector): ent.b.Station {
  if (sector.systems == null) {
  }
  while (sector.systems.array.length > 0) {
    reg6++;
    if (sector.systems.array.length <= 0) {
      var sys = null;
    }
    sys = sector.systems.array.array[0];
    if (sys.buildings == null) {
    }
    while (sys.buildings.array.length > 0) {
      reg7++;
      if (sys.buildings.array.length <= 0) {
        var b = null;
      }
      b = sys.buildings.array.array[0];
      // isOfType@387
      if (isOfType(b, ent.b.$Station)) {
        return b;
      }
    }
  }
  return null;
}

static function <none>(_: ui.Console) {
  // closure : <none>@42284
  var lookupStation = (sector: st.Sector) -> {
    if (sector.systems == null) {
    }
    while (sector.systems.array.length > 0) {
      reg6++;
      if (sector.systems.array.length <= 0) {
        var sys = null;
      }
      sys = sector.systems.array.array[0];
      if (sys.buildings == null) {
      }
      while (sys.buildings.array.length > 0) {
        reg7++;
        if (sys.buildings.array.length <= 0) {
          var b = null;
        }
        b = sys.buildings.array.array[0];
        // isOfType@387
        if (isOfType(b, ent.b.$Station)) {
          return b;
        }
      }
    }
    return null;
  };
  if (reg0.game.me.currentShip != null) {
  }
  if (reg0.game.me.persona.cinematicSystem != null) {
  }
  var station = lookupStation(reg0.game.me.persona.currentSystem.sector);
  if (station == null) {
    var sector = null;
    if (reg0.game.state.quadrant.sectors == null) {
    }
    while (reg0.game.state.quadrant.sectors.array.length > 0) {
      reg19++;
      if (reg0.game.state.quadrant.sectors.array.length <= 0) {
      }
      if (reg0.game.state.quadrant.sectors.array.array[0].inf.id == "Sec_Tuto") {
        sector = reg0.game.state.quadrant.sectors.array.array[0];
        break;
      }
    }
    station = lookupStation(sector);
    if (station == null) {
      // log@14164
      reg0.log("No station found", null);
      return;
    }
  }
  // getShipYardIndex@9484
  // _hx_new@17116
  var roomId = _hx_new(station.getShipYardIndex(null), null, null, null);
  // getService@12765
  // adminTeleportStation@16976
  reg0.game.state.getService(st.service.$Teleport).adminTeleportStation(station, roomId, null);
}

static function <none>() {}

static function <none>(p: ui.Console, size: ent.Entity, color: Float, _: Int): h3d.scene.Object {
  // loadCache@11798
  // loadPrefab@13681
  var sp = p.game.cache.loadPrefab(get_loader().loadCache("prefabs/proto/debugSphere.prefab", hrt.prefab.$Resource), null, null);
  // addChild@3909
  size.obj.addChild(sp);
  if (sp.scaleX != sp.scaleX * color) {
    if (true) {
      sp.flags = sp.flags || 1;
    } else {
      sp.flags = sp.flags && 1 ^ -1;
    }
    if (true) {
      if (sp.flags && 131072 != 0) {
        sp.flags = sp.flags || 262144;
      }
    }
  }
  sp.scaleX = sp.scaleX * color;
  if (sp.scaleY != sp.scaleY * color) {
    if (true) {
      sp.flags = sp.flags || 1;
    } else {
      sp.flags = sp.flags && 1 ^ -1;
    }
    if (true) {
      if (sp.flags && 131072 != 0) {
        sp.flags = sp.flags || 262144;
      }
    }
  }
  sp.scaleY = sp.scaleY * color;
  if (sp.scaleZ != sp.scaleZ * color) {
    if (true) {
      sp.flags = sp.flags || 1;
    } else {
      sp.flags = sp.flags && 1 ^ -1;
    }
    if (true) {
      if (sp.flags && 131072 != 0) {
        sp.flags = sp.flags || 262144;
      }
    }
  }
  sp.scaleZ = sp.scaleZ * color;
  if (true) {
    sp.flags = sp.flags || 1;
  } else {
    sp.flags = sp.flags && 1 ^ -1;
  }
  if (true) {
    if (sp.flags && 131072 != 0) {
      sp.flags = sp.flags || 262144;
    }
  }
  if (sp.children(null, null).length <= 0) {
  }
  // getShader@3478
  var fr = sp.children(null, null).array[0].passes.getShader(shaders.utils.$Fresnel);
  fr.color__.x = reg3 >> 16 && 255 / 255;
  fr.color__.y = reg3 >> 8 && 255 / 255;
  fr.color__.z = reg3 && 255 / 255;
  fr.power__ = 1 + color / 10000;
  return sp;
}

static function <none>(b: other, _: other) {
  b = if (reg1 == null) {
    true;
  } else {
    reg1;
  };
  while (null.array[0].length > 0) {
    if (b.1.length <= 0) {
    }
    if (b.1.length <= 0) {
    }
    if (null.array[0].length <= 0) {
      var o = null;
    }
    o = null.array[0].array[0];
    0++;
    if (o != null) {
      if (o.parent != null) {
        // removeChild@3915
        o.parent.removeChild(o);
      }
    }
  }
  // alloc_array@333
  // <none>@334
  if (b.1.length <= 0) {
    // __expand@84
    b.1.__expand(0);
  }
  b.1.array[0] = <none>(alloc_array([missing expr], 0));
  if (!b) {
    return;
  }
  if (b.0.game.me.currentShip.cinematicSystem != null) {
  }
  if (b.0.game.me.currentShip.currentSystem.planets == null) {
  }
  while (b.0.game.me.currentShip.currentSystem.planets.array.length > 0) {
    reg5++;
    if (b.0.game.me.currentShip.currentSystem.planets.array.length <= 0) {
      var p = null;
    }
    p = b.0.game.me.currentShip.currentSystem.planets.array.array[0];
    if (b.1.length <= 0) {
    }
    // getOrbitSize@7220
    // push@64
    if (b.1.length <= 0) {
    }
    // getOrbitSize@7220
    // push@64
  }
}

static function <none>(_: ui.Console) {
  // toggleWindow@13704
}

static function <none>(_: ui.Console) {
  // toggleWindow@13704
  var w = reg0.game.ui.toggleWindow(ui.win.debug.$DebugDockingPath, null);
  if (w != null) {
  }
  // setEnabled@22119
  setEnabled(1, false);
  savePrefs();
}

static function <none>(name: ui.Console, _: <none>) {
  if (name.game.me.currentShip != null) {
    if (name.game.me.currentShip.combat != null) {
    }
  }
  if (!null) {
    // log@14164
    name.log("Ship not in combat", null);
    return;
  }
  var pos = if (reg1 == null) {
    [unknown enum variant];
  } else {
    if (reg1 != null) {
      if (reg1.length == 3) {
        // string_compare@2484
      }
    }
    if (string_compare(reg1.bytes, "lrb", reg1.length) != 0) {
      if (reg1 != null) {
        if (reg1.length == 3) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(reg1.bytes, "lrf", reg1.length) != 0) {
      if (reg1 != null) {
        if (reg1.length == 4) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(reg1.bytes, "lrfl", reg1.length) != 0) {
      if (reg1 != null) {
        if (reg1.length == 3) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(reg1.bytes, "srb", reg1.length) != 0) {
      if (reg1 != null) {
        if (reg1.length == 3) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(reg1.bytes, "srf", reg1.length) != 0) {
      if (reg1 != null) {
        if (reg1.length == 4) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(reg1.bytes, "srfl", reg1.length) != 0) {
      [unknown enum variant];
    } else {
      pos = [unknown enum variant];
      pos = [unknown enum variant];
      pos = [unknown enum variant];
      pos = [unknown enum variant];
      pos = [unknown enum variant];
      [unknown enum variant];
    };
  };
  // adminPositioningOverride@8965
  name.game.me.currentShip.adminPositioningOverride(pos);
}

static function <none>(kind: ui.Console, msg: <none>, _: <none>) {
  // createEnum@16345
  // adminAlert@12841
  kind.game.state.adminAlert(reg2, createEnum(ui.win.$AlertKind, msg, null));
}

static function <none>(_: ui.Console) {
  $Main.PREFS.envBaking = !$Main.PREFS.envBaking;
  if ($Main.PREFS.envBaking) {
  }
  // __add__@21
  // log@14164
  reg0.log("Env baking " + "disabled", null);
}

static function <none>(o: hl.types.ArrayBytes_Int, _: h3d.scene.Object): Dynamic {
  // check@14
  var b = if (h3d.scene.$Batcher.check(reg1)) {
    reg1;
  } else {
    null;
  };
  if (b != null) {
    // __add__@21
    // __add__@21
    if (o.length <= 0) {
      // __expand@332
      o.__expand(0);
    }
    o.bytes[0 << 2]++;
    o.bytes[0 << 2] = o.bytes[0 << 2];
    // itos@24
    // __alloc__@16
    // __add__@21
    // dump@5841
    b.dump("batchers/" + b.name + " " + o.bytes[0 << 2]);
  }
  return null;
}

static function <none>(_: ui.Console) {
  // alloc_bytes@14396
  alloc_bytes(4)[0 << 2] = 0;
  0++;
  // allocI32@53
  var count = allocI32(alloc_bytes(4), 1);
  // exists@407
  if (!exists("batchers")) {
    // createDirectory@444
    createDirectory("batchers");
  }
  // closure : <none>@42294
  // findAll@3898
}

static function <none>(obj: other, pref: h3d.scene.Object, _: <none>) {
  if (pref.flags && 2 != 0) {
    if (pref.flags && 4 == 0) {
      if (pref.cullingCollider != null) {
      }
    }
  }
  var visible = if (pref.cullingCollider.<field2>(obj.2.frustum, null)) {
    true;
  } else {
    false;
  };
  if (!visible) {
  }
  if (obj.0) {
    // getClass@15771
    // getClassName@15770
    // __add__@21
    // add@377
    obj.1.add(reg2 + getClassName(getClass(pref)));
    // __add__@21
    // add@377
    obj.1.add(" " + pref.name);
    if (pref.cullingCollider != null) {
      // add@377
      obj.1.add(" no collider");
    }
    // check@14
    var mb = if (h3d.scene.$MeshBatch.check(pref)) {
      pref;
    } else {
      null;
    };
    if (mb != null) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // add@377
      obj.1.add(" " + mb.instanceCount + " instances");
    }
    // add@377
    obj.1.add("
");
    while (pref.children.length > 0) {
      var i = 0;
      i++;
      if (obj.3.length <= 0) {
      }
      if (pref.children.length <= i) {
      }
      // __add__@21
      obj.3.array[0](pref.children.array[i], reg2 + "  ");
    }
  }
}

static function <none>(full: ui.Console, _: Bool) {
  var sb = new StringBuf@3665();
  var camera = full.game.s3d.camera;
  // add@377
  sb.add("## Scene Objects
");
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = null;
  // <none>@334
  var rec = <none>(alloc_array([missing expr], 1));
  // closure capture
  <construct0>().0 = reg1;
  // closure capture
  <construct0>().1 = sb;
  // closure capture
  <construct0>().2 = camera;
  // closure capture
  <construct0>().3 = rec;
  // closure : <none>@42296
  if (rec.length <= 0) {
    // __expand@84
    rec.__expand(0);
  }
  rec.array[0] = (obj: other, pref: h3d.scene.Object, _: <none>) -> {
    if (pref.flags && 2 != 0) {
      if (pref.flags && 4 == 0) {
        if (pref.cullingCollider != null) {
        }
      }
    }
    var visible = if (pref.cullingCollider.<field2>(obj.2.frustum, null)) {
      true;
    } else {
      false;
    };
    if (!visible) {
    }
    if (obj.0) {
      // getClass@15771
      // getClassName@15770
      // __add__@21
      // add@377
      obj.1.add(reg2 + getClassName(getClass(pref)));
      // __add__@21
      // add@377
      obj.1.add(" " + pref.name);
      if (pref.cullingCollider != null) {
        // add@377
        obj.1.add(" no collider");
      }
      // check@14
      var mb = if (h3d.scene.$MeshBatch.check(pref)) {
        pref;
      } else {
        null;
      };
      if (mb != null) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // add@377
        obj.1.add(" " + mb.instanceCount + " instances");
      }
      // add@377
      obj.1.add("
");
      while (pref.children.length > 0) {
        var i = 0;
        i++;
        if (obj.3.length <= 0) {
        }
        if (pref.children.length <= i) {
        }
        // __add__@21
        obj.3.array[0](pref.children.array[i], reg2 + "  ");
      }
    }
  };
  if (rec.length <= 0) {
  }
  rec.array[0](full.game.s3d, "");
  // toString@380
  // saveContent@15991
  saveContent("scenedump.txt", sb.toString());
}

static function <none>(_: ui.Console) {
  var p = if (reg0.game.me.currentShip != null) {
    reg0.game.me.currentShip.planet;
  } else {
    null;
  };
  if (p == null) {
    // thrown@23
    throw thrown("Not orbiting a planet")
  }
  // serialize@4805
  var data = p.data().reloadedVersion().serialize();
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = data;
  // <none>@334
  // alloc@626
  // print@16673
  // saveContent@15991
  saveContent("res/exportPlanet.prefab", print({children: alloc(<none>(alloc_array([missing expr], 1)), true), type: "prefab"}, null, "	"));
}

static function <none>(s1: other, s2: other): Int {
  return -1;
  return 1;
}

static function <none>(s1: other, s2: other): Int {
  return -1;
  return 1;
}

static function <none>(s1: other, s2: other): Int {
  return -1;
  return 1;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: ui.Console) {
  var engine = h3d.$Engine.CURRENT;
  var sb = new StringBuf@3665();
  // allocStats@2688
  var stats = engine.mem.allocStats();
  // closure : <none>@42299
  if ((s1: other, s2: other) -> {
    return -1;
    return 1;
  } == null) {
  } else {
    // closure : <none>@29925
  }
  // sort@68
  stats.sort((s1: other, s2: other) -> {
    return -1;
    return 1;
  }.<none>);
  var total = 0;
  var textureSize = 0;
  var bufferSize = 0;
  // stats@2687
  var internalMem = engine.mem.stats(null).otherMemory;
  while (stats.length > 0) {
    if (stats.length <= 0) {
      var s = null;
    }
    s = stats.array[0];
    0++;
    var size = s.size;
    total = total + size;
    if (s.tex) {
      textureSize = textureSize + size;
    }
    bufferSize = bufferSize + size;
    if (s.tex) {
    }
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = "B";
    alloc_array([missing expr], 4)[1] = "KB";
    alloc_array([missing expr], 4)[2] = "MB";
    alloc_array([missing expr], 4)[3] = "GB";
    // <none>@334
    while (<none>(alloc_array([missing expr], 4)).length - 1 > 0) {
      0++;
    }
    // ftos@618
    // __alloc__@16
    // __add__@21
    if (<none>(alloc_array([missing expr], 4)).length <= 0) {
    }
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // add@377
    sb.add("Buffer " + "" + s.position + " #" + s.count + " " + "" + __alloc__(ftos(s.size / 1024 * 100 / 100, s.size / 1024 * 100), s.size / 1024 * 100) + <none>(alloc_array([missing expr], 4)).array[0] + "
");
  }
  total = total + internalMem;
  // alloc_array@333
  alloc_array([missing expr], 4)[0] = "B";
  alloc_array([missing expr], 4)[1] = "KB";
  alloc_array([missing expr], 4)[2] = "MB";
  alloc_array([missing expr], 4)[3] = "GB";
  // <none>@334
  while (<none>(alloc_array([missing expr], 4)).length - 1 > 0) {
    0++;
  }
  // ftos@618
  // __alloc__@16
  // __add__@21
  if (<none>(alloc_array([missing expr], 4)).length <= 0) {
  }
  // __add__@21
  // __add__@21
  // __add__@21
  // add@377
  sb.add("TOTAL: " + "" + __alloc__(ftos(total / 1024 * 100 / 100, total / 1024 * 100), total / 1024 * 100) + <none>(alloc_array([missing expr], 4)).array[0] + "
");
  // alloc_array@333
  alloc_array([missing expr], 4)[0] = "B";
  alloc_array([missing expr], 4)[1] = "KB";
  alloc_array([missing expr], 4)[2] = "MB";
  alloc_array([missing expr], 4)[3] = "GB";
  // <none>@334
  while (<none>(alloc_array([missing expr], 4)).length - 1 > 0) {
    0++;
  }
  // ftos@618
  // __alloc__@16
  // __add__@21
  if (<none>(alloc_array([missing expr], 4)).length <= 0) {
  }
  // __add__@21
  // __add__@21
  // __add__@21
  // add@377
  sb.add("TEXTURE TOTAL: " + "" + __alloc__(ftos(textureSize / 1024 * 100 / 100, textureSize / 1024 * 100), textureSize / 1024 * 100) + <none>(alloc_array([missing expr], 4)).array[0] + "
");
  // alloc_array@333
  alloc_array([missing expr], 4)[0] = "B";
  alloc_array([missing expr], 4)[1] = "KB";
  alloc_array([missing expr], 4)[2] = "MB";
  alloc_array([missing expr], 4)[3] = "GB";
  // <none>@334
  while (<none>(alloc_array([missing expr], 4)).length - 1 > 0) {
    0++;
  }
  // ftos@618
  // __alloc__@16
  // __add__@21
  if (<none>(alloc_array([missing expr], 4)).length <= 0) {
  }
  // __add__@21
  // __add__@21
  // __add__@21
  // add@377
  sb.add("BUFFER TOTAL: " + "" + __alloc__(ftos(bufferSize / 1024 * 100 / 100, bufferSize / 1024 * 100), bufferSize / 1024 * 100) + <none>(alloc_array([missing expr], 4)).array[0] + "
");
  // alloc_array@333
  alloc_array([missing expr], 4)[0] = "B";
  alloc_array([missing expr], 4)[1] = "KB";
  alloc_array([missing expr], 4)[2] = "MB";
  alloc_array([missing expr], 4)[3] = "GB";
  // <none>@334
  while (<none>(alloc_array([missing expr], 4)).length - 1 > 0) {
    0++;
  }
  // ftos@618
  // __alloc__@16
  // __add__@21
  if (<none>(alloc_array([missing expr], 4)).length <= 0) {
  }
  // __add__@21
  // __add__@21
  // __add__@21
  // add@377
  sb.add("DRIVER INTERNAL: " + "" + __alloc__(ftos(internalMem / 1024 * 100 / 100, internalMem / 1024 * 100), internalMem / 1024 * 100) + <none>(alloc_array([missing expr], 4)).array[0] + "
");
  // add@377
  sb.add("
DETAILS
");
  while (stats.length > 0) {
    if (stats.length <= 0) {
      s = null;
    }
    s = stats.array[0];
    0++;
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = "B";
    alloc_array([missing expr], 4)[1] = "KB";
    alloc_array([missing expr], 4)[2] = "MB";
    alloc_array([missing expr], 4)[3] = "GB";
    // <none>@334
    while (<none>(alloc_array([missing expr], 4)).length - 1 > 0) {
      0++;
    }
    // ftos@618
    // __alloc__@16
    // __add__@21
    if (<none>(alloc_array([missing expr], 4)).length <= 0) {
    }
    // __add__@21
    // __add__@21
    // __add__@21
    // add@377
    sb.add("" + s.position + " #" + s.count + " " + "" + __alloc__(ftos(s.size / 1024 * 100 / 100, s.size / 1024 * 100), s.size / 1024 * 100) + <none>(alloc_array([missing expr], 4)).array[0] + "
");
    // closure : <none>@42300
    if ((s1: other, s2: other) -> {
      return -1;
      return 1;
    } == null) {
    }
    // closure : <none>@31503
    // sort@68
    s.stacks.sort((s1: other, s2: other) -> {
      return -1;
      return 1;
    }.<none>);
    while (s.stacks.length > 0) {
      if (s.stacks.length <= 0) {
        var stack = null;
      }
      stack = s.stacks.array[0];
      0++;
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // alloc_array@333
      alloc_array([missing expr], 4)[0] = "B";
      alloc_array([missing expr], 4)[1] = "KB";
      alloc_array([missing expr], 4)[2] = "MB";
      alloc_array([missing expr], 4)[3] = "GB";
      // <none>@334
      while (<none>(alloc_array([missing expr], 4)).length - 1 > 0) {
        0++;
      }
      // ftos@618
      // __alloc__@16
      // __add__@21
      if (<none>(alloc_array([missing expr], 4)).length <= 0) {
      }
      // __add__@21
      // __add__@21
      // __add__@21
      // split@7
      // join@61
      // __add__@21
      // __add__@21
      // add@377
      sb.add("	#" + stack.count + " " + "" + __alloc__(ftos(stack.size / 1024 * 100 / 100, stack.size / 1024 * 100), stack.size / 1024 * 100) + <none>(alloc_array([missing expr], 4)).array[0] + " " + stack.stack.split("
").join("
		") + "
");
      // closure : <none>@42301
      if ((s1: other, s2: other) -> {
        return -1;
        return 1;
      } == null) {
      }
      // closure : <none>@42302
      // sort@68
      stack.stats.sort((s1: other, s2: other) -> {
        return -1;
        return 1;
      }.<none>);
      while (stack.stats.length > 0) {
        if (stack.stats.length <= 0) {
          s = null;
        }
        s = stack.stats.array[0];
        0++;
        // __add__@21
        // __add__@21
        // alloc_array@333
        alloc_array([missing expr], 4)[0] = "B";
        alloc_array([missing expr], 4)[1] = "KB";
        alloc_array([missing expr], 4)[2] = "MB";
        alloc_array([missing expr], 4)[3] = "GB";
        // <none>@334
        while (<none>(alloc_array([missing expr], 4)).length - 1 > 0) {
          0++;
        }
        // ftos@618
        // __alloc__@16
        // __add__@21
        if (<none>(alloc_array([missing expr], 4)).length <= 0) {
        }
        // __add__@21
        // __add__@21
        // __add__@21
        // add@377
        sb.add("		" + s.name + " " + "" + __alloc__(ftos(s.size / 1024 * 100 / 100, s.size / 1024 * 100), s.size / 1024 * 100) + <none>(alloc_array([missing expr], 4)).array[0] + "
");
      }
    }
  }
  // toString@380
  // saveContent@15991
  saveContent("gpudump.txt", sb.toString());
  // log@14164
  reg0.log("Gpu memory dump saved", null);
}

static function <none>(sectorName: ui.Console, _: <none>) {
  if (sectorName.game.me.currentShip != null) {
  }
  if (sectorName.game.me.persona.cinematicSystem != null) {
  }
  if (sectorName.game.me.persona.currentSystem.planets.array.length <= 0) {
  }
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = "System Test";
  // <none>@334
  // adminGenerateItemStats@8135
  sectorName.game.me.persona.currentSystem.planets.array.array[0].res.adminGenerateItemStats(reg1, <none>(alloc_array([missing expr], 1)));
}

static function <none>(_: ui.Console) {
  $Main.PREFS.forceLiquid = !$Main.PREFS.forceLiquid;
  savePrefs();
  if ($Main.PREFS.forceLiquid) {
  }
  // __add__@21
  // __add__@21
  // log@14164
  reg0.log("forceLiquid " + "DISABLED" + ". Delete SERVERDATA.DB and restart the game to see changes", null);
}

static function <none>(v: other, _: Bool) {
  // string@388
  // __add__@21
  // log@14164
  v.0.log("Instance switched to state " + string(v.1.state), null);
}

static function <none>(state: ui.Console, _: <none>) {
  // createEnum@16345
  var st = createEnum(ent.b.$InstanceState, reg1, null);
  if (st == null) {
    // __add__@21
    // log@14164
    state.log("Unknown instance state " + reg1, null);
  } else {
    if (state.game.me.persona.location.constructorIndex == 3) {
      var b = state.game.me.persona.location.0;
      // closure capture
      <construct0>().0 = state;
      // closure capture
      <construct0>().1 = b;
      // closure : <none>@42306
      // adminSwitchInstanceState@9634
      b.adminSwitchInstanceState(st, (v: other, _: Bool) -> {
        // string@388
        // __add__@21
        // log@14164
        v.0.log("Instance switched to state " + string(v.1.state), null);
      });
    } else {
      // log@14164
      state.log("Not in instance", null);
    }
  }
}

// <failed to decompile function <none>@42307>

static function <none>(_: ui.Console) {
  if (reg0.game.me.currentShip != null) {
  } else {
    // getCurrentPlanet@10092
  }
  if (reg0.game.me.persona.getCurrentPlanet() != null) {
    // adminForceRegen@7285
    reg0.game.me.persona.getCurrentPlanet().adminForceRegen(null, null);
  }
}

static function <none>(_: ui.Console) {
  if (reg0.game.me.currentShip != null) {
  } else {
    // getCurrentPlanet@10092
  }
  if (reg0.game.me.persona.getCurrentPlanet() != null) {
    // adminForceRegenResources@7286
    reg0.game.me.persona.getCurrentPlanet().adminForceRegenResources();
  }
}

static function <none>(_: ui.Console) {
  if (reg0.game.me.currentShip != null) {
  } else {
    // getCurrentPlanet@10092
  }
  if (reg0.game.me.persona.getCurrentPlanet() != null) {
    // adminReplenishResources@8136
    reg0.game.me.persona.getCurrentPlanet().res.adminReplenishResources();
  }
}

static function <none>(_: ui.Console) {
  // adminClearRecentlyMined@7117
  reg0.game.me.adminClearRecentlyMined();
}

static function <none>(o: h3d.scene.Object): prefab.planet.PlanetObject {
  // check@14
  if (prefab.planet.$PlanetObject.check(o)) {
  }
  return null;
}

static function <none>() {
  // closure : <none>@42313
  // findAll@3898
  while ($Game._inst.s3d.findAll((o: h3d.scene.Object) -> {
    // check@14
    if (prefab.planet.$PlanetObject.check(o)) {
    }
    return null;
  }, null).length > 0) {
    if ($Game._inst.s3d.findAll((o: h3d.scene.Object) -> {
      // check@14
      if (prefab.planet.$PlanetObject.check(o)) {
      }
      return null;
    }, null).length <= 0) {
      var p = null;
    }
    p = $Game._inst.s3d.findAll((o: h3d.scene.Object) -> {
      // check@14
      if (prefab.planet.$PlanetObject.check(o)) {
      }
      return null;
    }, null).array[0];
    0++;
    p.planetShader.constModified = true;
    p.planetShader.NORMAL_GROUND_TRUTH__ = !p.planetShader.NORMAL_GROUND_TRUTH__;
  }
}

static function <none>(o: h3d.scene.Object): prefab.planet.PlanetObject {
  // check@14
  if (prefab.planet.$PlanetObject.check(o)) {
  }
  return null;
}

static function <none>(s: Float) {
  // closure : <none>@42315
  // findAll@3898
  while ($Game._inst.s3d.findAll((o: h3d.scene.Object) -> {
    // check@14
    if (prefab.planet.$PlanetObject.check(o)) {
    }
    return null;
  }, null).length > 0) {
    if ($Game._inst.s3d.findAll((o: h3d.scene.Object) -> {
      // check@14
      if (prefab.planet.$PlanetObject.check(o)) {
      }
      return null;
    }, null).length <= 0) {
      var p = null;
    }
    p = $Game._inst.s3d.findAll((o: h3d.scene.Object) -> {
      // check@14
      if (prefab.planet.$PlanetObject.check(o)) {
      }
      return null;
    }, null).array[0];
    0++;
    p.planetShader.normalStrength__ = p.planetPrefab.heightScaleRatio * 0.01 * s;
  }
}

static function <none>(_: ui.Console) {
  // adminSlowDown@12848
  reg0.game.state.adminSlowDown(!reg0.game.state.slowDown);
}

static function <none>(_: ui.Console) {
  var p = if (reg0.game.me.currentShip != null) {
    reg0.game.me.currentShip.planet;
  } else {
    null;
  };
  if (p == null) {
    // thrown@23
    throw thrown("Not orbiting a planet")
  }
  // check@14
  var planetPrefab = if (prefab.planet.$Planet.check(p.data().reloadedVersion())) {
    p.data().reloadedVersion();
  } else {
    null;
  };
  if (planetPrefab == null) {
    // thrown@23
    throw thrown("Not a planet")
  }
  var content = "";
  // __add__@21
  // __add__@21
  // __add__@21
  content = content + "height map : " + planetPrefab.heightMap + "
";
  // __add__@21
  // __add__@21
  // __add__@21
  content = content + "global mask : " + planetPrefab.globalTexture + "
";
  if (null == null) {
  } else {
    // closure : <none>@37278
  }
  // find@4788
  var atmo = find(planetPrefab, prefab.planet.atmosphere.$Atmosphere, null.<none>, null, null);
  if (atmo != null) {
    // __add__@21
    // __add__@21
    // __add__@21
    content = content + "atmo : " + atmo.name + "
";
  }
  // __add__@21
  // __add__@21
  // __add__@21
  content = content + "gradient : " + planetPrefab.gradientName + "
";
  // serialize@4805
  // print@16673
  // __add__@21
  content = content + print(planetPrefab.serialize(), null, "	");
  var path = "planetDump.txt";
  // saveContent@15991
  saveContent(path, content);
  // __add__@21
  // log@14164
  reg0.log("Planet dumped in " + path, null);
}

static function <none>(_: ui.Console) {
  // toMatrix@4363
  var m = reg0.game.me.persona.prevPos().toMatrix(null);
  m._41 = reg0.game.me.persona.x;
  m._42 = reg0.game.me.persona.y;
  m._43 = reg0.game.me.persona.z;
  // bumpOut@5345
  var out = bumpOut(reg0.game.physics, reg0.game.me.persona.standBody, m, null, null);
  if (out == null) {
    // log@14164
    reg0.log("No position found", null);
  } else {
    // updatePosition@8709
  }
}

static function <none>(name: <none>, v: other) {
  if (v == null) {
    // field@15987
    if (field($Main.PREFS.volume, name) == 0) {
    }
    v = 0;
  }
  // setField@15989
  setField($Main.PREFS.volume, name, v);
  setVolumes();
  savePrefs();
}

static function <none>(v: other, _: other) {
  v.0(v.1, reg1);
}

static function <none>(v: other, _: other) {
  v.0(v.1, reg1);
}

static function <none>(v: other, _: other) {
  v.0(v.1, reg1);
}

static function <none>(v: other, _: other) {
  v.0(v.1, reg1);
}

static function <none>(v: other, _: other) {
  v.0(v.1, reg1);
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(_: ui.Console) {
  $Main.PREFS.soundDebug = !$Main.PREFS.soundDebug;
  savePrefs();
  if ($Main.PREFS.soundDebug) {
  } else {
    if (null == null) {
    } else {
      // closure : <none>@42326
    }
    // getWindow@13701
    if (reg0.game.ui.getWindow(ui.win.debug.$DebugSound, null.<none>) != null) {
      if (reg0.game.ui.getWindow(ui.win.debug.$DebugSound, null.<none>) != null) {
        if (reg0.game.ui.getWindow(ui.win.debug.$DebugSound, null.<none>).parent != null) {
          reg0.game.ui.getWindow(ui.win.debug.$DebugSound, null.<none>).parent.visible(reg0.game.ui.getWindow(ui.win.debug.$DebugSound, null.<none>));
        }
      }
    }
  }
  shiro.audio.$SoundObject.DEBUG = $Main.PREFS.soundDebug;
}

static function <none>() {}

static function <none>(_: Function, _: ent.b.BaseBuilding): Bool {
  return reg0(reg1);
}

static function <none>(_: ui.Console) {
  // getLocalBase@6910
  var base = reg0.game.me.getLocalBase();
  if (base == null) {
    // log@14164
    reg0.log("No base found", null);
    return;
  }
  if (null == null) {
  } else {
    // closure : <none>@42329
  }
  // getBuildings@17164
  var farms = base.getBuildings(ent.b.$Farm, null.<none>);
  var farm = null;
  while (farms.length > 0) {
    if (farms.length <= 0) {
    }
    0++;
    if (null != null) {
      if (!null(farms.array[0])) {
        continue;
      }
    }
    if (reg0.game.me.currentShip != null) {
    }
    // rawDistanceSq@5421
  }
  if (farms.array[0] == null) {
    // log@14164
    reg0.log("No farm found", null);
    return;
  }
}

static function <none>(v: ui.Console, _: other) {
  var speed = if (reg1 != null) {
    reg1;
  } else {
    1;
  };
  $Main.PREFS.debugFarmSpeed = speed;
  savePrefs();
  // ftos@618
  // __alloc__@16
  // __add__@21
  // log@14164
  v.log("Farm speed: x" + __alloc__(ftos(speed, [missing expr]), [missing expr]), null);
}

static function <none>(_: ui.Console) {
  // getMaterials@3899
  while (reg0.game.s3d.getMaterials(null, null).length > 0) {
    if (reg0.game.s3d.getMaterials(null, null).length <= 0) {
      var m = null;
    }
    m = reg0.game.s3d.getMaterials(null, null).array[0];
    0++;
    if (!m.staticShadows) {
      // getShader@3478
      var s = m.passes.getShader(shaders.$ShadowDebug);
      if (s == null) {
        s = new shaders.ShadowDebug@35017();
        s.prevDepthTest = m.passes.depthTest;
        s.prevPassName = m.passes.name;
        // addShader@3472
        // setPassName@3465
        m.passes.setPassName("overlay");
        // set_depthTest@3497
      }
      // removeShader@3476
      // setPassName@3465
      m.passes.setPassName(s.prevPassName);
      // set_depthTest@3497
    }
  }
}

static function <none>(_: ui.Console) {
  while (reg0.game.s3d.renderer.effects.length > 0) {
    if (reg0.game.s3d.renderer.effects.length <= 0) {
      var e = null;
    }
    e = reg0.game.s3d.renderer.effects.array[0];
    0++;
    // check@14
    if (prefab.planet.atmosphere.$AtmosphereRendering.check(e)) {
      var atmo = e;
    }
    atmo = null;
    if (atmo == null) {
      continue;
    }
    if (atmo.debugIndirect == "Atmosphere") {
    }
    atmo.debugIndirect = "Atmosphere";
  }
}

static function <none>(damage: ui.Console, _: other) {
  var ship = damage.game.me.currentShip;
  if (ship == null) {
    // log@14164
    damage.log("No current ship", null);
    return;
  }
  // adminServerTriggerAsteroidDamage@9206
  ship.adminServerTriggerAsteroidDamage(reg1);
}

static function <none>(p: ui.Console, _: st.Player) {
  // log@14164
  p.log("User created", null);
}

static function <none>(name: ui.Console, _: <none>) {
  if (reg1 != null) {
  }
  if (reg1 == "") {
    return;
  }
  // __add__@21
  // fromPlatform@16247
  // closure : <none>@42335
  // adminCreateUser@12844
  name.game.state.adminCreateUser(fromPlatform(Dev("#" + reg1)), reg1, name.<none>);
}

static function <none>(name: ui.Console, _: <none>) {
  if (reg1 == null) {
  } else {
    // __add__@21
  }
  // setPlatform@16033
  setPlatform(DevAuth("#" + reg1, null));
  // dispose@4943
  name.game.dispose();
  // autoConnect@14273
  $Main.CNX.autoConnect(null, null);
}

static function <none>() {}

static function <none>(scale: ui.Console, _: other) {
  if (reg1 != null) {
  }
  if (reg1 != null) {
    // log@14164
    scale.log("UI Scale set to default", null);
    $Main.PREFS.scaleUI = null;
    savePrefs();
  } else {
    scale = reg1;
    $Main.PREFS.scaleUI = scale;
    if ($Main.PREFS.scaleUI == null) {
    } else {
      // string@388
    }
    // __add__@21
    // log@14164
    scale.log("UI Scale set to" + string($Main.PREFS.scaleUI), null);
  }
  savePrefs();
  // onResize@4935
  scale.game.onResize();
}

static function <none>(posLag: ui.Console, rotLag: other, sens: other, _: other) {
  // check@14
  var freecamController = if (ui.input.$FreecamController.check(posLag.game.ctrl)) {
    posLag.game.ctrl;
  } else {
    null;
  };
  if (freecamController == null) {
    // setCustomController@4968
    posLag.game.setCustomController(new ui.input.FreecamController@10465());
  } else {
    if (rotLag == null) {
      if (sens == null) {
        if (reg3 == null) {
          // unsetCustomController@4969
          posLag.game.unsetCustomController(freecamController);
        }
      }
    }
  }
  if (rotLag != null) {
  }
  $Main.PREFS.freeCamPosLag = 0.25;
  if (sens != null) {
  }
  $Main.PREFS.freeCamRotLag = 0.25;
  if (reg3 != null) {
  }
  $Main.PREFS.freeCamSens = 0.15;
  savePrefs();
}

static function <none>(speedX: other, speedY: other, speedZ: other) {
  if (speedX != null) {
  }
  $Main.PREFS.freeCamSpeedX = 1;
  if (speedY != null) {
  }
  $Main.PREFS.freeCamSpeedY = 1;
  if (speedZ != null) {
  }
  $Main.PREFS.freeCamSpeedZ = 1;
  savePrefs();
}

static function <none>(pName: ui.Console, _: <none>) {
  if (reg1 != null) {
    if (reg1 == null) {
      // log@14164
      pName.log("Ambiance does't exist", null);
    } else {
      if (reg1 != null) {
        if (reg1.length == 8) {
          // string_compare@2484
        }
      }
      if (string_compare(reg1.bytes, "interior", reg1.length) != 0) {
        if (reg1 != null) {
          if (reg1.length == 5) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(reg1.bytes, "space", reg1.length) != 0) {
        // log@14164
        pName.log("Ambiance does't exist", null);
      } else {
        // loadCache@11798
        // setAmbiance@13121
        pName.game.ambiance.setAmbiance(get_loader().loadCache("prefabs/lighting/interior.prefab", hrt.prefab.$Resource), 3);
        // loadCache@11798
        // setAmbiance@13121
        pName.game.ambiance.setAmbiance(get_loader().loadCache("prefabs/lighting/space.prefab", hrt.prefab.$Resource), 3);
      }
    }
    return;
  }
  // log@14164
  pName.log("Provide an ambiance name", null);
}

static function <none>(_: <none>, _: Int) {
  if (_ == "rpcResult") {
    // thrown@23
    throw thrown("manual crash")
  }
}

static function <none>(_: <none>, _: Int) {
  if (_ == "rpcResult") {
    // thrown@23
    throw thrown("manual crash")
  }
}

static function <none>(when: ui.Console, _: <none>) {
  if (reg1 == null) {
    // log@14164
    when.log("Trigger an exception. Obviously, use it with caution. Subcommands are :", null);
    // log@14164
    when.log("- update : crash the client game state update", null);
    // log@14164
    when.log("- serverUpdate : crash the server game state update", null);
    // log@14164
    when.log("- rpc : crash a client rpc call", null);
    // log@14164
    when.log("- serverRPC : crash a server rpc call", null);
    // log@14164
    when.log("- rpcResult : crash the result callback of a rpc sent by the client", null);
    // log@14164
    when.log("- serverRpcResult : crash the result callback of a rpc sent by the server", null);
    return;
  }
  if (reg1 == null) {
    // closure : <none>@42343
    // adminCrash@7114
    when.game.me.adminCrash(reg1, reg1.<none>);
  } else {
    if (reg1 == "update") {
      when.game.state.crashUpdate = true;
    } else {
      // closure : <none>@42344
      // adminCrash@7114
      when.game.me.adminCrash(reg1, reg1.<none>);
    }
  }
}

static function <none>(_: ui.Console) {
  var s = !reg0.game.me.solo;
  // adminSetSolo@7118
  reg0.game.me.adminSetSolo(s);
  // string@388
  // __add__@21
  // log@14164
  reg0.log("Setting solo=" + string(s), null);
}

static function <none>() {}

static function <none>(uid: ui.Console, _: <none>) {
  // dispose@4943
  uid.game.dispose();
  // setTakeOver@14256
  $Main.CNX.setTakeOver(reg1);
  // autoConnect@14273
  $Main.CNX.autoConnect(null, null);
}

static function <none>(_: ui.Console) {
  var ship = reg0.game.me.currentShip;
  if (ship == null) {
    // log@14164
    reg0.log("Must be in ship for this command to work", null);
    return;
  }
  // getRotation@8738
  var dir.x = 1 - 2 * ship.getRotation().y * ship.getRotation().y + ship.getRotation().z * ship.getRotation().z;
  var dir.y = 2 * ship.getRotation().x * ship.getRotation().y + ship.getRotation().z * ship.getRotation().w;
  var dir.z = 2 * ship.getRotation().x * ship.getRotation().z - ship.getRotation().y * ship.getRotation().w;
  var p1 = new h3d.VectorImpl@664(ship.x, ship.y, ship.z);
  var jumpDistance = 10000;
  var found = false;
  var iteration = 0;
  while (10000 > iteration) {
    iteration++;
    var p2 = new h3d.VectorImpl@664(p1.x + dir.x * jumpDistance, p1.y + dir.y * jumpDistance, p1.z + dir.z * jumpDistance);
    if (ship.cinematicSystem != null) {
    }
    // detectSystemChangeByPosition@8821
    var nextSystem = detectSystemChangeByPosition(ship.currentSystem, p2, ship);
    if (nextSystem != null) {
      found = true;
      break;
      jumpDistance = jumpDistance * 0.5;
    }
    p1 = p2;
    jumpDistance = jumpDistance * 1.2;
  }
  if (found) {
    var po = {qw: new h3d.Quat@656(new h3d.VectorImpl@664(ship.rotateX, ship.rotateY, ship.rotateZ), new h3d.VectorImpl@664(ship.rotateUpX, ship.rotateUpY, ship.rotateUpZ)).w, qx: new h3d.Quat@656(new h3d.VectorImpl@664(ship.rotateX, ship.rotateY, ship.rotateZ), new h3d.VectorImpl@664(ship.rotateUpX, ship.rotateUpY, ship.rotateUpZ)).x, qy: new h3d.Quat@656(new h3d.VectorImpl@664(ship.rotateX, ship.rotateY, ship.rotateZ), new h3d.VectorImpl@664(ship.rotateUpX, ship.rotateUpY, ship.rotateUpZ)).y, qz: new h3d.Quat@656(new h3d.VectorImpl@664(ship.rotateX, ship.rotateY, ship.rotateZ), new h3d.VectorImpl@664(ship.rotateUpX, ship.rotateUpY, ship.rotateUpZ)).z, x: ship.x, y: ship.y, z: ship.z};
    po.x = p1.x;
    po.y = p1.y;
    po.z = p1.z;
    // _setPosOrient@8809
    ship._setPosOrient(ship.locationId, po);
  } else {
    // log@14164
    reg0.log("Rim not found", null);
  }
}

static function <none>(id: ui.Console, _: <none>) {
  // resolve@551
  var inf = $Data.item.resolve(reg1, false, true);
  // adminIncreaseKnowledge@11533
  id.game.me.progress.adminIncreaseKnowledge(inf.id);
}

static function <none>(s: other, _: <none>) {
  // println@454
  println("[NETWORK STATS]
");
  // println@454
  println(reg1);
  // println@454
  println("[END NETWORK STATS]
");
  // log@14164
  s.0.log("Stats printed in console", null);
}

static function <none>(b: other, _: other) {
  if (reg1 == null) {
    if (b.1.length <= 0) {
    }
    b = b.1.array[0];
  }
  if (b) {
    // closure : <none>@42351
    // adminShowStats@12850
    b.0.game.state.adminShowStats((s: other, _: <none>) -> {
      // println@454
      println("[NETWORK STATS]
");
      // println@454
      println(reg1);
      // println@454
      println("[END NETWORK STATS]
");
      // log@14164
      s.0.log("Stats printed in console", null);
    });
    if (b.1.length <= 0) {
      // __expand@84
      b.1.__expand(0);
    }
    b.1.array[0] = false;
  } else {
    // adminRecordStats@12849
    b.0.game.state.adminRecordStats();
    if (b.1.length <= 0) {
      // __expand@84
      b.1.__expand(0);
    }
    b.1.array[0] = true;
  }
}

static function <none>(s: ui.Console, _: <none>) {
  new dynobj@10325()["fileName"] = "src/ui/Console.hx";
  new dynobj@10325()["lineNumber"] = 1733;
  new dynobj@10325()["className"] = "ui.Console";
  new dynobj@10325()["methodName"] = "initCommands";
  trace(reg1);
  // log@14164
  s.log(reg1, null);
}

static function <none>(_: ui.Console) {
  var pla = if (reg0.game.me.currentShip != null) {
    reg0.game.me.currentShip.planet;
  } else {
    // getCurrentPlanet@10092
    reg0.game.me.persona.getCurrentPlanet();
  };
  if (pla != null) {
    // closure : <none>@42353
    // adminGetShipWrecksInfo@8137
    pla.res.adminGetShipWrecksInfo(reg0.<none>);
  }
}

static function <none>(ok: ui.Console, _: Bool) {
  // rebuildWindows@14167
  ok.rebuildWindows();
}

static function <none>(id: ui.Console, value: <none>, _: Int) {
  if (id.game.me.nameRef.corpo != null) {
    // resolve@551
    // closure : <none>@42355
    // adminAddValue@6874
    id.game.me.nameRef.corpo.adminAddValue($Data.item.resolve(value, false, true).id, reg2, id.<none>);
  }
}

static function <none>(args: hl.types.ArrayObj): <none> {
  if (args.length != 1) {
    return "";
  }
  var arg = if (args.length <= args.length - 1) {
    null;
  } else {
    args.array[args.length - 1];
  };
  // resolve@551
  var id = if ($Data.item.resolve(arg, true, true) != null) {
    $Data.item.resolve(arg, true, true).id;
  } else {
    null;
  };
  if (id == null) {
    return "";
  }
  if (id != "CorpoCredits") {
    if (id != "LicensePoints") {
    }
  }
  if (id == "CorpoReputation") {
    if (id == null) {
    }
    // __add__@21
    return "" + id;
  }
  return "";
}

static function <none>(_: ui.Console) {
  // debugGetAllStatesBreakdown@4963
  new dynobj@10325()["fileName"] = "src/ui/Console.hx";
  new dynobj@10325()["lineNumber"] = 1806;
  new dynobj@10325()["className"] = "ui.Console";
  new dynobj@10325()["methodName"] = "initCommands";
  trace(reg0.game.debugGetAllStatesBreakdown());
}

static function <none>(className: ui.Console, _: <none>) {
  // adminRemoveEntities@12853
  className.game.state.adminRemoveEntities(reg1);
}

static function <none>(_: ui.Console) {
  // adminSetServerDeltaTime@12846
  reg0.game.state.adminSetServerDeltaTime($Const.DAY);
}

static function <none>(name: ui.Console, _: <none>) {
  if (reg1 == null) {
    var minDist = 5;
    var elt = null;
    if (null == null) {
    } else {
      // closure : <none>@23630
    }
    // getEntities@4954
    while (name.game.getEntities(ent.$Element, null.<none>, null).length > 0) {
      if (name.game.getEntities(ent.$Element, null.<none>, null).length <= 0) {
        var e = null;
      }
      e = name.game.getEntities(ent.$Element, null.<none>, null).array[0];
      0++;
      // rawDistance@5420
      var d = e.rawDistance(name.game.me.persona);
      minDist = d;
      elt = e;
    }
    if (elt != null) {
      // remove@5078
      elt.remove();
    }
    return;
  }
  // get@532
  var npc = name.game.allNpcs.get(reg1);
  if (npc == null) {
    return;
  }
  // load@14468
  // toPrefab@11790
  // loadPrefab@13681
  var obj = name.game.cache.loadPrefab(load(npc.shared.currentPath).toPrefab(), npc, null);
  if (name.game.me.currentShip != null) {
  }
  // getGlobalPosition@5412
  var pos = name.game.me.persona.getGlobalPosition(null);
  if (name.game.me.currentShip != null) {
  }
  var orient.x = name.game.me.persona.rotateX;
  var orient.y = name.game.me.persona.rotateY;
  var orient.z = name.game.me.persona.rotateZ;
  if (obj.x != pos.x + orient.x * 2) {
    if (true) {
      obj.flags = obj.flags || 1;
    } else {
      obj.flags = obj.flags && 1 ^ -1;
    }
    if (true) {
      if (obj.flags && 131072 != 0) {
        obj.flags = obj.flags || 262144;
      }
    }
  }
  obj.x = pos.x + orient.x * 2;
  if (obj.y != pos.y + orient.y * 2) {
    if (true) {
      obj.flags = obj.flags || 1;
    } else {
      obj.flags = obj.flags && 1 ^ -1;
    }
    if (true) {
      if (obj.flags && 131072 != 0) {
        obj.flags = obj.flags || 262144;
      }
    }
  }
  obj.y = pos.y + orient.y * 2;
  if (obj.z != pos.z) {
    if (true) {
      obj.flags = obj.flags || 1;
    } else {
      obj.flags = obj.flags && 1 ^ -1;
    }
    if (true) {
      if (obj.flags && 131072 != 0) {
        obj.flags = obj.flags || 262144;
      }
    }
  }
  obj.z = pos.z;
  var q = new h3d.Quat@656(null, null, null, null);
  if (name.game.me.currentShip != null) {
  }
  q = new h3d.Quat@656(new h3d.VectorImpl@664(-orient.x, -orient.y, 0), new h3d.VectorImpl@664(name.game.me.persona.rotateUpX, name.game.me.persona.rotateUpY, name.game.me.persona.rotateUpZ));
  // setRotationQuat@3953
  obj.setRotationQuat(q);
  // addChild@3909
  name.game.s3d.addChild(obj);
  // getStation@10098
  var st = name.game.me.persona.getStation();
  // createClient@10544
  elt = createClient(npc, st);
  elt.<field98>(obj, npc);
}

static function <none>(npc: prefab.Npc): <none> {
  var einf = npc.props;
  var name = einf.props.name;
  if (name == null) {
    name = einf.props.job;
  } else {
    if (einf.props.job != null) {
      // __add__@21
      // __add__@21
      name = name + " - " + einf.props.job;
    }
  }
  if (name == null) {
    name = "???";
  }
  return name;
}

static function <none>(id: other, text: <none>, _: <none>) {
  if (id.2.props.womanSoundLines != null) {
    // __add__@21
    // __add__@21
    // push@64
  }
  if (id.2.props.manSoundLines != null) {
    // __add__@21
    // __add__@21
    // push@64
  }
  if (id.2.props.manSoundLines != null) {
  }
  if (id.2.props.womanSoundLines == null) {
    if (id.2.id == null) {
    }
    // __add__@21
    // __add__@21
    // push@64
  }
}

static function <none>(a: other, b: other): Int {
  // split@7
  // join@61
  // split@7
  // join@61
  // dyn_compare@16406
  return dyn_compare(a.id.split("_").join(" "), b.id.split("_").join(" "));
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(fields: StringBuf, _: hl.types.ArrayObj) {
  while (reg1.length > 0) {
    if (reg1.length <= 0) {
      var f = null;
    }
    f = reg1.array[0];
    var i = 0;
    i++;
    if (i > 0) {
      // addChar@379
      fields.addChar(59);
    }
    // addChar@379
    fields.addChar(34);
    // split@7
    // join@61
    // add@377
    fields.add(f.split(""").join("'"));
    // addChar@379
    fields.addChar(34);
  }
  // add@377
  fields.add("
");
}

static function <none>(_: ui.Console) {
  // alloc_array@333
  // <none>@334
  var all = <none>(alloc_array([missing expr], 0));
  // closure : <none>@42362
  var getNpcName = (npc: prefab.Npc) -> {
    var einf = npc.props;
    var name = einf.props.name;
    if (name == null) {
      name = einf.props.job;
    } else {
      if (einf.props.job != null) {
        // __add__@21
        // __add__@21
        name = name + " - " + einf.props.job;
      }
    }
    if (name == null) {
      name = "???";
    }
    return name;
  };
  // iterator@537
  var npc = reg0.game.allNpcs.iterator();
  while (npc.hasNext()) {
    npc = npc.next();
    var einf = npc.props;
    var where = npc.shared.prefabSource;
    var name = getNpcName(npc);
    // closure capture
    <construct0>().0 = all;
    // closure capture
    <construct0>().1 = npc;
    // closure capture
    <construct0>().2 = einf;
    // closure capture
    <construct0>().3 = where;
    // closure capture
    <construct0>().4 = name;
    // closure : <none>@42363
    var add = (id: other, text: <none>, _: <none>) -> {
      if (id.2.props.womanSoundLines != null) {
        // __add__@21
        // __add__@21
        // push@64
      }
      if (id.2.props.manSoundLines != null) {
        // __add__@21
        // __add__@21
        // push@64
      }
      if (id.2.props.manSoundLines != null) {
      }
      if (id.2.props.womanSoundLines == null) {
        if (id.2.id == null) {
        }
        // __add__@21
        // __add__@21
        // push@64
      }
    };
    while (einf.dialog.length > 0) {
      reg22++;
      if (einf.dialog.length <= 0) {
        var d = null;
      }
      d = einf.dialog.array[0];
      // trim@15799
      if (trim(d.text) == "") {
        continue;
      }
      if (d.props != null) {
        if (d.props.flags && 1 << 3 != 0) {
        }
      }
      if (null) {
        // trim@15799
        // split@7
        var lines = trim(d.text).split("
");
        while (lines.length > 0) {
          if (lines.length <= 0) {
            var line = null;
          }
          line = lines.array[0];
          var i = 0;
          i++;
          if (d.id == null) {
          }
          if (i == 0) {
          }
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // trim@15799
          add(d.id + "_" + i, trim(line));
        }
      }
      add(d.id, d.text);
    }
  }
  while ($Data.mission.all.length > 0) {
    reg22++;
    if ($Data.mission.all.length <= 0) {
      var m = null;
    }
    m = $Data.mission.all.array[0];
    while (m.intercom.length > 0) {
      reg23++;
      if (m.intercom.length <= 0) {
        i = null;
      }
      i = m.intercom.array[0];
      name = "???";
      var man = true;
      if (i.props.portrait != null) {
        // get@532
        npc = reg0.game.allNpcs.get(i.props.portrait);
        name = getNpcName(npc);
        man = !npc.woman;
      }
      // trim@15799
      // split@7
      while (trim(i.text).split("
").length > 0) {
        if (trim(i.text).split("
").length <= 0) {
          line = null;
        }
        line = trim(i.text).split("
").array[0];
        var k = 0;
        k++;
        if (m.id == null) {
        }
        // __add__@21
        // __add__@21
        if (i.id == null) {
        }
        // __add__@21
        if (k == 0) {
        }
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // __add__@21
        // push@64
      }
    }
  }
  // closure : <none>@42364
  if ((a: other, b: other) -> {
    // split@7
    // join@61
    // split@7
    // join@61
    // dyn_compare@16406
    return dyn_compare(a.id.split("_").join(" "), b.id.split("_").join(" "));
  } == null) {
  } else {
    // closure : <none>@42365
  }
  // sort@68
  all.sort((a: other, b: other) -> {
    // split@7
    // join@61
    // split@7
    // join@61
    // dyn_compare@16406
    return dyn_compare(a.id.split("_").join(" "), b.id.split("_").join(" "));
  }.<none>);
  // alloc_array@333
  alloc_array([missing expr], 5)[0] = "ID";
  alloc_array([missing expr], 5)[1] = "Where";
  alloc_array([missing expr], 5)[2] = "Name";
  alloc_array([missing expr], 5)[3] = "Man";
  alloc_array([missing expr], 5)[4] = "Text";
  // <none>@334
  var fields = <none>(alloc_array([missing expr], 5));
  var buf = new StringBuf@3665();
  // addChar@379
  buf.addChar(65279);
  // closure : <none>@42366
  var addLine = buf.<none>;
  addLine(fields);
  while (all.length > 0) {
    if (all.length <= 0) {
      var a = null;
    }
    a = all.array[0];
    0++;
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = a.id;
    alloc_array([missing expr], 5)[1] = a.where;
    alloc_array([missing expr], 5)[2] = a.name;
    if (a.man) {
    }
    alloc_array([missing expr], 5)[3] = "N";
    alloc_array([missing expr], 5)[4] = a.text;
    // <none>@334
    addLine(<none>(alloc_array([missing expr], 5)));
  }
  // toString@380
  // saveContent@15991
  saveContent("export_vo.csv", buf.toString());
}

static function <none>(bytes: haxe.io.Bytes) {
  new dynobj@10325()["defaultPath"] = "resources.csv";
  // saveAs@36290
  saveAs(bytes, new dynobj@10325());
}

static function <none>(_: ui.Console) {
  // closure : <none>@42368
  // adminExportResources@12855
  reg0.game.state.adminExportResources((bytes: haxe.io.Bytes) -> {
    new dynobj@10325()["defaultPath"] = "resources.csv";
    // saveAs@36290
    saveAs(bytes, new dynobj@10325());
  });
}

static function <none>(dt: ui.Console, _: Float) {
  dt.game.state.time = dt.game.state.time + reg1;
}

static function <none>(b: other, _: Bool) {
  // fromTime@431
  // string@388
  // __add__@21
  // __add__@21
  // fromTime@431
  // string@388
  // __add__@21
  var msg = "Time reference offset from " + string(fromTime(b.1)) + " to " + string(fromTime(b.0.game.state.worldTimeReference));
  // log@14164
  b.0.log(msg, null);
}

static function <none>(sdt: ui.Console, _: <none>) {
  // trim@15799
  sdt = trim(reg1);
  var dtMillis = 0;
  if (sdt.length > 0) {
    var lastIndex = sdt.length - 1;
    // charAt@2
    var u = sdt.charAt(lastIndex);
    var m = 1000;
    var hasSuffix = false;
    if (u != null) {
      if (u.length == 1) {
        // string_compare@2484
      }
    }
    if (string_compare(u.bytes, "d", u.length) != 0) {
      if (u != null) {
        if (u.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(u.bytes, "h", u.length) != 0) {
      if (u != null) {
        if (u.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(u.bytes, "m", u.length) != 0) {
      if (u != null) {
        if (u.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(u.bytes, "s", u.length) != 0) {
      if (u != null) {
        if (u.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(u.bytes, "w", u.length) != 0) {
      hasSuffix = false;
    } else {
      m = 86400000;
      m = 3600000;
      m = 60000;
      m = 604800000;
    }
    if (hasSuffix) {
      // substr@8
    }
    // parseFloat@390
    var n = parseFloat(sdt);
    // math_isnan@622
    if (math_isnan(n)) {
      // log@14164
      sdt.log("Invalid number", null);
      return;
    }
    dtMillis = n * m;
  } else {
    // log@14164
    sdt.log("Expected delta time", null);
    return;
  }
  var prevTime = sdt.game.state.worldTimeReference;
  // closure capture
  <construct0>().0 = sdt;
  // closure capture
  <construct0>().1 = prevTime;
  // closure : <none>@42371
  // adminOffsetWorldTime@12854
  sdt.game.state.adminOffsetWorldTime(-dtMillis, (b: other, _: Bool) -> {
    // fromTime@431
    // string@388
    // __add__@21
    // __add__@21
    // fromTime@431
    // string@388
    // __add__@21
    var msg = "Time reference offset from " + string(fromTime(b.1)) + " to " + string(fromTime(b.0.game.state.worldTimeReference));
    // log@14164
    b.0.log(msg, null);
  });
}

static function <none>(v: ui.Console, _: <none>) {
  if (reg1 == null) {
    // log@14164
    v.log(getLang(), null);
    return;
  }
  var found = false;
  while (getLangs().length > 0) {
    if (getLangs().length <= 0) {
      var l = null;
    }
    l = getLangs().array[0];
    0++;
    if (l.code == reg1) {
      found = true;
      break;
    }
  }
  if (!found) {
    // __add__@21
    // log@14164
    v.log(reg1 + " is not a valid lang", null);
    return;
  }
  $Main.PREFS.lang = reg1;
  // langInit@14211
  langInit(true);
  if ($Game._inst != null) {
    // onCdbReload@4936
    $Game._inst.onCdbReload();
  }
  savePrefs();
}

static function <none>(b: ui.Console, _: Bool) {
  if (reg1) {
  }
  // log@14164
  b.log("Fail", null);
}

static function <none>(realm: ui.Console, region: <none>, _: <none>) {
  // closure : <none>@42374
  // requestTransfer@7121
  realm.game.me.requestTransfer(region, reg2, realm.<none>);
}

static function <none>(b: ui.Console, _: Bool) {
  if (reg1) {
  }
  // log@14164
  b.log("Fail", null);
}

static function <none>(count: ui.Console, _: Int) {
  // getService@12765
  // closure : <none>@42376
  // adminDupBases@16941
  count.game.state.getService(st.service.$Deploy).adminDupBases(reg1, count.<none>);
}

static function <none>(count: Int) {
  // alloc_array@333
  // <none>@334
  var all = <none>(alloc_array([missing expr], 0));
  try {
    // getContent@15798
    // split@7
    while (getContent("quadrants.txt").split("
").length > 0) {
      if (getContent("quadrants.txt").split("
").length <= 0) {
        var f = null;
      }
      f = getContent("quadrants.txt").split("
").array[0];
      0++;
      // trim@15799
      f = trim(f);
      if (f.length > 0) {
        // push@64
      }
    }
  }
  var map = new haxe.ds.StringMap@137();
  while (all.length > 0) {
    if (all.length <= 0) {
      var a = null;
    }
    a = all.array[0];
    0++;
    // split@7
    if (a.split(" ").length <= 0) {
    }
    // set@533
    map.set(a.split(" ").array[0], true);
  }
  while (count > 0) {
    // generate@37153
    var name = generate("quadrant", null);
    if (name.length <= 8) {
      // exists@534
    }
    if (map.exists(name)) {
      continue;
    }
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = "a";
    alloc_array([missing expr], 5)[1] = "i";
    alloc_array([missing expr], 5)[2] = "u";
    alloc_array([missing expr], 5)[3] = "e";
    alloc_array([missing expr], 5)[4] = "o";
    // <none>@334
    while (<none>(alloc_array([missing expr], 5)).length > 0) {
      if (<none>(alloc_array([missing expr], 5)).length <= 0) {
      }
      0++;
      // split@7
      if (3 <= name.split(<none>(alloc_array([missing expr], 5)).array[0]).length) {
        break;
      }
    }
    if (true) {
      continue;
    }
    while (all.length > 0) {
      if (all.length <= 0) {
      }
      0++;
      // startsWith@15800
      if (!startsWith(all.array[0], name)) {
        // startsWith@15800
      }
      if (startsWith(name, all.array[0])) {
        break;
      }
    }
    if (true) {
      continue;
    }
    // set@533
    map.set(name, true);
    // push@64
    count--;
  }
  // join@61
  // saveContent@15991
  saveContent("quadrants.txt", reg8.join("
"));
}

