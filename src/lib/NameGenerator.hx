// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.$NameGenerator extends hl.Class {
  var curSex: Bool;
  var curCount: Int;
  var inst: lib.NameGenerator;

  dynamic function randomSex(): Bool {
    if (rnd != null) {
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
      if (rnd.seed << 16 + rnd.seed2 && 1073741823 % 3 == 0) {
      }
      return false;
    }
    // random@386
    var w = if (random(3) == 0) {
      true;
    } else {
      false;
    };
    if (w == lib.$NameGenerator.curSex) {
      lib.$NameGenerator.curCount++;
      lib.$NameGenerator.curCount = lib.$NameGenerator.curCount;
      if (lib.$NameGenerator.curCount > 5) {
        w = !w;
        lib.$NameGenerator.curSex = w;
        lib.$NameGenerator.curCount = 0;
      }
    } else {
      lib.$NameGenerator.curSex = w;
      lib.$NameGenerator.curCount = 0;
    }
    return w;
  }

  dynamic function __constructor__() {
    // loadCache@11798
    var r = get_loader().loadCache("content/names.yml", hxd.res.$Resource);
    // getText@3419
    // load@37155
    this.load(r.entry.getText());
    // closure capture
    <construct0>().0 = r;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@37162
    r.entry((_: other) -> {
      // getText@3419
      // load@37155
      reg0.1.load(reg0.0.entry.getText());
    });
  }

  dynamic function generate(rnd: hxd.Rand): <none> {
    if (rnd == null) {
      rnd = create();
    }
    if (lib.$NameGenerator.inst == null) {
      lib.$NameGenerator.inst = new lib.NameGenerator@7049();
    }
    // gen@37159
    return lib.$NameGenerator.inst.gen(entry, rnd);
  }
}

class lib.NameGenerator {
  var entries: haxe.ds.StringMap;
  var rnd: hxd.Rand;
  static var curSex: Bool;
  static var curCount: Int;
  static var inst: lib.NameGenerator;

  static function randomSex(rnd: hxd.Rand): Bool {
    if (rnd != null) {
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
      if (rnd.seed << 16 + rnd.seed2 && 1073741823 % 3 == 0) {
      }
      return false;
    }
    // random@386
    var w = if (random(3) == 0) {
      true;
    } else {
      false;
    };
    if (w == lib.$NameGenerator.curSex) {
      lib.$NameGenerator.curCount++;
      lib.$NameGenerator.curCount = lib.$NameGenerator.curCount;
      if (lib.$NameGenerator.curCount > 5) {
        w = !w;
        lib.$NameGenerator.curSex = w;
        lib.$NameGenerator.curCount = 0;
      }
    } else {
      lib.$NameGenerator.curSex = w;
      lib.$NameGenerator.curCount = 0;
    }
    return w;
  }

  static function __constructor__(_: lib.NameGenerator) {
    // loadCache@11798
    var r = get_loader().loadCache("content/names.yml", hxd.res.$Resource);
    // getText@3419
    // load@37155
    this.load(r.entry.getText());
    // closure capture
    <construct0>().0 = r;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@37162
    r.entry((_: other) -> {
      // getText@3419
      // load@37155
      reg0.1.load(reg0.0.entry.getText());
    });
  }

  static function generate(entry: <none>, rnd: hxd.Rand): <none> {
    if (rnd == null) {
      rnd = create();
    }
    if (lib.$NameGenerator.inst == null) {
      lib.$NameGenerator.inst = new lib.NameGenerator@7049();
    }
    // gen@37159
    return lib.$NameGenerator.inst.gen(entry, rnd);
  }

  function load(_: <none>) {
    this.entries = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    // split@7
    while (text.split("
").length > 0) {
      if (text.split("
").length <= 0) {
        var l = null;
      }
      l = text.split("
").array[0];
      0++;
      // charCodeAt@3
      if (l.charCodeAt(0) != null) {
      }
      if (l.charCodeAt(0) != 35) {
        // push@64
      }
    }
    var lines = <none>(alloc_array([missing expr], 0));
    var r_entry = new EReg@256("^([A-Za-z0-9_]+):$", "");
    while (lines.length > 0) {
      // shift@66
      // trim@15799
      var line = trim(lines.shift());
      if (line == "") {
        continue;
      }
      // match@607
      if (!r_entry.match(line)) {
        // __add__@21
        // thrown@23
        throw thrown("Invalid rule start " + line)
      }
      // matched@608
      var name = r_entry.matched(1);
      // exists@534
      if (this.entries.exists(name)) {
        // __add__@21
        // thrown@23
        throw thrown("Duplicate rule " + name)
      }
      new dynobj@10325()["name"] = name;
      new dynobj@10325()["total"] = 0;
      new dynobj@10325()["weight"] = 0;
      // alloc_array@333
      // <none>@334
      new dynobj@10325()["subs"] = <none>(alloc_array([missing expr], 0));
      // alloc_array@333
      // <none>@334
      new dynobj@10325()["lines"] = <none>(alloc_array([missing expr], 0));
      var e = new dynobj@10325();
      // set@533
      this.entries.set(name, e);
      while (lines.length > 0) {
        // shift@66
        line = lines.shift();
        if (line != "") {
          // charCodeAt@3
          if (line.charCodeAt(0) != null) {
          }
        }
        if (line.charCodeAt(0) != 9) {
          // unshift@71
          lines.unshift(line);
          break;
        }
        // trim@15799
        line = trim(line);
        if (line != "") {
          // push@64
        }
      }
    }
    var r_proba = new EReg@256("\[([0-9\.]+)\]$", "");
    var r_prev = new EReg@256("^\[\^?([A-Za-z0-9_]+)\]$", "");
    // iterator@537
    e = this.entries.iterator();
    while (e.hasNext()) {
      e = e.next();
      lines = e.lines;
      e.lines = null;
      while (lines.length > 0) {
        if (lines.length <= 0) {
          l = null;
        }
        l = lines.array[0];
        0++;
        var p = 1;
        // match@607
        if (r_proba.match(l)) {
          // matched@608
          // parseFloat@390
          p = parseFloat(r_proba.matched(1));
          // matchedLeft@609
          l = r_proba.matchedLeft();
        }
        if (l == "!proba_absolute") {
          e.absoluteProbas = true;
          continue;
        }
        var rule = null;
        // split@7
        while (l.split("+").length > 0) {
          if (l.split("+").length <= 0) {
            p = null;
          }
          p = l.split("+").array[0];
          0++;
          if (p == "€") {
            p = "";
          }
          if (p == "[S]") {
            p = " ";
          }
          // match@607
          if (r_prev.match(p)) {
            // matched@608
            var ename = r_prev.matched(1);
            // get@532
            var ent = this.entries.get(ename);
            if (ent == null) {
              // split@7
              var r = Choice(ename.split(""));
            }
            // charCodeAt@3
            if (p.charCodeAt(1) != null) {
              if (p.charCodeAt(1) == 94) {
              }
            }
            r = Previous(ent, false);
          }
          // get@532
          ent = this.entries.get(p);
          if (ent == null) {
          }
          r = Entry(ent);
          if (rule == null) {
            rule = r;
          }
          rule = Concat(rule, rule);
        }
        e.total = e.total + p;
        // push@64
      }
    }
    // iterator@537
    e = this.entries.iterator();
    while (e.hasNext()) {
      e = e.next();
      // calcWeight@37156
    }
  }

  function calcWeight(_: other): Float {
    if (e.weight != 0) {
      return e.weight;
    }
    var w = 0;
    var tw = 0;
    while (e.subs.length > 0) {
      if (e.subs.length <= 0) {
        var s = null;
      }
      s = e.subs.array[0];
      0++;
      // getRuleWeight@37157
      var rw = this.getRuleWeight(s.r);
      w = w + rw * s.p / e.total;
      if (!e.absoluteProbas) {
        // math_sqrt@15808
        var sp = math_sqrt(rw);
        s.p = sp;
      }
      tw = tw + s.p;
    }
    e.weight = w * e.subs.length;
    e.total = tw;
    return e.weight;
  }

  function getRuleWeight(_: other): Float {
    switch (r.constructorIndex) {
      case 0:
        var a = r.0;
        var b = r.1;
        // getRuleWeight@37157
        // getRuleWeight@37157
        return this.getRuleWeight(a) * this.getRuleWeight(b);
        var w = r.0;
        return 1;
        var e = r.0;
        // calcWeight@37156
        return this.calcWeight(e);
        e = r.0;
        var not = r.1;
        return 1;
        var cont = r.0;
        // math_sqrt@15808
        return math_sqrt(cont.length);
    }
    return 0;
  }

  function retry() {
    // thrown@23
    throw thrown([unknown enum variant])
  }

  function gen(rnd: <none>, _: hxd.Rand): <none> {
    // get@532
    var e = this.entries.get(name);
    if (e == null) {
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Unknown name entry '" + name + "'")
    }
    this.rnd = rnd;
    while (true) {
      try {
        // alloc_array@333
        // <none>@334
        var c = <none>(alloc_array([missing expr], 0));
        // genRec@37160
        this.genRec(e, c);
        this.rnd = null;
        // join@61
        return c.join("");
      }
      // caught@2493
      // isOfType@387
      if (!isOfType(caught(thrown("Unknown name entry '" + name + "'")).__exceptionMessage(), lib._NameGenerator.$Retry)) {
        throw thrown("Unknown name entry '" + name + "'")
      }
    }
    return null;
  }

  function genRec(cur: other, _: hl.types.ArrayObj) {
    var m = random() * e.total;
    while (e.subs.length > 0) {
      if (e.subs.length <= 0) {
        var s = null;
      }
      s = e.subs.array[0];
      0++;
      m = m - s.p;
      // genRule@37161
      this.genRule(s.r, cur);
      return;
    }
    // thrown@23
    throw thrown("assert")
  }

  function genRule(cur: other, _: hl.types.ArrayObj) {
    switch (r.constructorIndex) {
      case 0:
        var a = r.0;
        var b = r.1;
        // genRule@37161
        this.genRule(a, cur);
        // genRule@37161
        this.genRule(b, cur);
      case 1:
        var w = r.0;
        // push@64
      case 2:
        var e = r.0;
        // genRec@37160
        this.genRec(e, cur);
      case 3:
        e = r.0;
        var not = r.1;
        var last = if (cur.length <= cur.length - 1) {
          null;
        } else {
          cur.array[cur.length - 1];
        };
        if (last == null) {
          // retry@37158
          this.retry();
        }
        // toLowerCase@1
        last = last.toLowerCase();
        var found = false;
        while (e.subs.length > 0) {
          if (e.subs.length <= 0) {
            var s = null;
          }
          s = e.subs.array[0];
          0++;
          if (s.r.constructorIndex == 1) {
            w = s.r.0;
            // endsWith@16270
            if (endsWith(last, w)) {
              if (not) {
                // retry@37158
                this.retry();
              }
              found = true;
              break;
            }
          }
        }
        if (!not) {
          if (!found) {
            // retry@37158
            this.retry();
          }
        }
      case 4:
        var c = r.0;
        this.rnd.seed = 36969 * this.rnd.seed && 65535 + this.rnd.seed >> 16;
        this.rnd.seed2 = 18000 * this.rnd.seed2 && 65535 + this.rnd.seed2 >> 16;
        if (c.length <= this.rnd.seed << 16 + this.rnd.seed2 && 1073741823 % c.length) {
        }
        // push@64
    }
  }
}

class lib._NameGenerator.$Rule extends hl.Enum {

  dynamic function Previous(_: Bool): other {
    return Previous(reg0, reg1);
  }

  dynamic function Choice(): other {
    return Choice(reg0);
  }

  dynamic function Entry(): other {
    return Entry(reg0);
  }

  dynamic function Word(): other {
    return Word(reg0);
  }

  dynamic function Concat(_: other): other {
    return Concat(reg0, reg1);
  }
}

static function <none>(_: other) {
  // getText@3419
  // load@37155
  reg0.1.load(reg0.0.entry.getText());
}

