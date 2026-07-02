// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fs.$ConvertPattern extends hl.Enum {
  var Wildcard: other;

  dynamic function Ext(): other {
    return Ext(reg0);
  }

  dynamic function Exts(): other {
    return Exts(reg0);
  }

  dynamic function Filename(): other {
    return Filename(reg0);
  }

  dynamic function Regexp(): other {
    return Regexp(reg0);
  }
}

class hxd.fs.$FileConverter extends hl.Class {
  var FILE_TIME_PRECISION: Int;
  var extraConfigs: hl.types.ArrayDyn;

  dynamic function addConfig(): Dynamic {
    // push@559
    return conf;
  }

  dynamic function sortByRulePiority(r2: other): Int {
    if (r1.priority != r2.priority) {
      return r2.priority - r1.priority;
    }
    return r1.pt.constructorIndex - r2.pt.constructorIndex;
  }

  dynamic function __constructor__(configuration: <none>, _: <none>) {
    if (this.onConvert == null) {
      // closure : onConvert@25592
      this.onConvert = this.onConvert;
    }
    if (this.executeConvert == null) {
      // closure : executeConvert@25605
      this.executeConvert = this.executeConvert;
    }
    this.configs = new haxe.ds.StringMap@137();
    this.baseDir = baseDir;
    this.configuration = configuration;
    this.tmpDir = ".tmp/";
    var defaultCfg = {fs.convert: {fbx: {convert: "hmd", priority: -1}, fnt: {convert: "bfnt", priority: -1}, svg: {convert: "png", priority: -1}}};
    while (hxd.fs.$FileConverter.extraConfigs.get_length() > 0) {
      // get_length@552
      var conf = hxd.fs.$FileConverter.extraConfigs.array(0);
      0++;
      // mergeRec@25597
      defaultCfg = this.mergeRec(defaultCfg, conf);
    }
    // makeConfig@25593
    this.defaultConfig = this.makeConfig(defaultCfg);
  }
}

class hxd.fs.FileConverter {
  var configuration: <none>;
  var baseDir: <none>;
  var tmpDir: <none>;
  var configs: haxe.ds.StringMap;
  var defaultConfig: other;
  var cache: haxe.ds.StringMap;
  var cacheTime: Float;
  static var FILE_TIME_PRECISION: Int;
  static var extraConfigs: hl.types.ArrayDyn;

  dynamic function executeConvert(_: hxd.fs.Convert) {
    var prev = get_allowTimeout();
    // set_allowTimeout@16256
    conv.destExt();
    if (prev) {
      timeoutTick();
    }
    // set_allowTimeout@16256
  }

  dynamic function onConvert(_: hxd.fs.Convert) {}

  static function addConfig(conf: Dynamic): Dynamic {
    // push@559
    return conf;
  }

  static function sortByRulePiority(r1: other, r2: other): Int {
    if (r1.priority != r2.priority) {
      return r2.priority - r1.priority;
    }
    return r1.pt.constructorIndex - r2.pt.constructorIndex;
  }

  static function __constructor__(baseDir: hxd.fs.FileConverter, configuration: <none>, _: <none>) {
    if (this.onConvert == null) {
      // closure : onConvert@25592
      this.onConvert = this.onConvert;
    }
    if (this.executeConvert == null) {
      // closure : executeConvert@25605
      this.executeConvert = this.executeConvert;
    }
    this.configs = new haxe.ds.StringMap@137();
    this.baseDir = baseDir;
    this.configuration = configuration;
    this.tmpDir = ".tmp/";
    var defaultCfg = {fs.convert: {fbx: {convert: "hmd", priority: -1}, fnt: {convert: "bfnt", priority: -1}, svg: {convert: "png", priority: -1}}};
    while (hxd.fs.$FileConverter.extraConfigs.get_length() > 0) {
      // get_length@552
      var conf = hxd.fs.$FileConverter.extraConfigs.array(0);
      0++;
      // mergeRec@25597
      defaultCfg = this.mergeRec(defaultCfg, conf);
    }
    // makeConfig@25593
    this.defaultConfig = this.makeConfig(defaultCfg);
  }

  function makeConfig(_: Dynamic): other {
    // alloc_array@333
    // <none>@334
    var cfg = {obj: obj, rules: <none>(alloc_array([missing expr], 0))};
    // field@15987
    var def = field(obj, "fs.convert");
    // __add__@21
    // field@15987
    var conf = field(obj, "fs.convert." + this.configuration);
    // mergeRec@25597
    var merge = this.mergeRec(def, conf);
    // fields@15986
    while (fields(merge).length > 0) {
      if (fields(merge).length <= 0) {
        var f = null;
      }
      f = fields(merge).array[0];
      0++;
      // field@15987
      // makeCommmand@25595
      var cmd = this.makeCommmand(field(merge, f));
      // charCodeAt@3
      if (f.charCodeAt(0) != null) {
        if (f.charCodeAt(0) == 94) {
          // split@7
          // join@61
          // split@7
          // join@61
          f = f.split("\/").join("/").split("/").join("\/");
          var pt = Regexp(new EReg@256(f, "i"));
        }
      }
      // match@607
      if (new EReg@256("^[a-zA-Z0-9,]+$", "").match(f)) {
        // toLowerCase@1
        // split@7
        var el = f.toLowerCase().split(",");
        if (el.length == 1) {
          if (el.length <= 0) {
          }
          pt = Ext(el.array[0]);
        }
        pt = Exts(el);
      }
      if (f == "*") {
        pt = [unknown enum variant];
      }
      pt = Filename(f);
      // push@64
    }
    // closure : sortByRulePiority@25622
    if ((r1: other, r2: other) -> {
      if (r1.priority != r2.priority) {
        return r2.priority - r1.priority;
      }
      return r1.pt.constructorIndex - r2.pt.constructorIndex;
    } == null) {
    } else {
      // closure : <none>@36634
    }
    // sort@68
    cfg.rules.sort((r1: other, r2: other) -> {
      if (r1.priority != r2.priority) {
        return r2.priority - r1.priority;
      }
      return r1.pt.constructorIndex - r2.pt.constructorIndex;
    }.<none>);
    return cfg;
  }

  function loadConvert(_: <none>): hl.types.ArrayObj {
    if (name == "none") {
      return null;
    }
    // get@532
    var c = hxd.fs.$Convert.converts.get(name);
    if (c == null) {
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("No convert has been registered with name/extension '" + name + "'")
    }
    return c;
  }

  function makeCommmand(_: Dynamic): other {
    // isOfType@387
    if (isOfType(obj, $String)) {
      // loadConvert@25594
      new dynobj@10325()["conv"] = this.loadConvert(obj);
      return {cmd: new dynobj@10325(), priority: 0};
    }
    if (obj["convert"] == null) {
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("Missing 'convert' in " + string(obj))
    }
    // loadConvert@25594
    new dynobj@10325()["conv"] = this.loadConvert(obj["convert"]);
    var cmd = new dynobj@10325();
    var priority = 0;
    // fields@15986
    while (fields(obj).length > 0) {
      if (fields(obj).length <= 0) {
        var f = null;
      }
      f = fields(obj).array[0];
      0++;
      // field@15987
      var value = field(obj, f);
      if (f != null) {
        if (f.length == 7) {
          // string_compare@2484
        }
      }
      if (string_compare(f.bytes, "convert", f.length) != 0) {
        if (f != null) {
          if (f.length == 8) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(f.bytes, "priority", f.length) != 0) {
        if (f != null) {
          if (f.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(f.bytes, "then", f.length) != 0) {
        if (cmd.params == null) {
          cmd.params = new dynobj@10325();
        }
        // setField@15989
        setField(cmd.params, f, value);
        priority = value;
      }
      // makeCommmand@25595
      cmd.then = this.makeCommmand(value).cmd;
    }
    if (cmd.params != null) {
      // formatValue@25596
      cmd.paramsStr = this.formatValue(cmd.params);
    }
    return {cmd: cmd, priority: priority};
  }

  function formatValue(_: Dynamic): <none> {
    // isObject@16408
    if (!isObject(v)) {
      // string@388
      return string(v);
    }
    // isOfType@387
    if (isOfType(v, $String)) {
      return v;
    }
    // isOfType@387
    if (isOfType(v, hl.types.$ArrayBase)) {
      var a = v;
      // alloc_array@333
      // <none>@334
      while (a.get_length() > 0) {
        // get_length@552
        v = a.array(0);
        0++;
        // formatValue@25596
        // push@64
      }
      // toString@70
      return <none>(alloc_array([missing expr], 0)).toString();
    }
    // isOfType@387
    if (isOfType(v, haxe.ds.$StringMap)) {
      var m = v;
      // alloc_array@333
      // <none>@334
      if (m == null) {
      } else {
        if (m. == null) {
          m. = m;
        }
      }
      while (reg20.keys().hasNext()) {
        var k = reg20.keys().next();
        v = m.get(k);
        // formatValue@25596
        // __add__@21
        // formatValue@25596
        // __add__@21
        // push@64
      }
      // toString@70
      return <none>(alloc_array([missing expr], 0)).toString();
    }
    // fields@15986
    var fl = fields(v);
    // closure : dyn_compare@16406
    // sort@68
    fl.sort([Unresolved closure function]);
    // alloc_array@333
    // <none>@334
    while (fl.length > 0) {
      if (fl.length <= 0) {
        var f = null;
      }
      f = fl.array[0];
      0++;
      // __add__@21
      // field@15987
      // formatValue@25596
      // __add__@21
      // push@64
    }
    // join@61
    return <none>(alloc_array([missing expr], 0)).join("_");
  }

  function mergeRec(b: Dynamic, _: Dynamic): Dynamic {
    if (b == null) {
      return a;
    }
    if (a == null) {
      return b;
    }
    var cp = new dynobj@10325();
    // fields@15986
    while (fields(a).length > 0) {
      if (fields(a).length <= 0) {
        var f = null;
      }
      f = fields(a).array[0];
      0++;
      // field@15987
      var va = field(a, f);
      // hasField@15988
      if (hasField(b, f)) {
        // field@15987
        var vb = field(b, f);
        // typeof@15985
        if (typeof(vb) == [unknown enum variant]) {
          // typeof@15985
          if (typeof(va) == [unknown enum variant]) {
            // mergeRec@25597
            vb = this.mergeRec(va, vb);
          }
        }
        // setField@15989
        setField(cp, f, vb);
        continue;
      }
      // setField@15989
      setField(cp, f, va);
    }
    // fields@15986
    while (fields(b).length > 0) {
      if (fields(b).length <= 0) {
        f = null;
      }
      f = fields(b).array[0];
      0++;
      // hasField@15988
      if (!hasField(cp, f)) {
        // field@15987
        // setField@15989
        setField(cp, f, field(b, f));
      }
    }
    return cp;
  }

  function getFileTime(_: <none>): Float {
    // stat@417
    // getTime@418
    return stat(filePath).mtime.getTime();
  }

  function loadConfig(_: <none>): other {
    // closure : <none>@36635
    if (this.<none> == null) {
    } else {
      // closure : <none>@36636
    }
    // getConfig@25600
    return getConfig(this, this.configs, this.defaultConfig, dir, this.<none>.<none>, null);
  }

  function getConfig(defaultConfig: haxe.ds.StringMap, dir: Dynamic, loadConfig: <none>, configName: Function, _: <none>): Dynamic {
    if (configName == null) {
    }
    // get@532
    var c = cachedConfigs.get(dir);
    if (c != null) {
      return c;
    }
    // lastIndexOf@6
    var dirPos = dir.lastIndexOf("/", null);
    var parent = if (dir == "") {
      defaultConfig;
    } else {
      if (0 > dirPos) {
      } else {
        // substr@8
      }
      // getConfig@25600
      getConfig(this, cachedConfigs, parent, dir.substr(0, dirPos), loadConfig, "props.json");
    };
    if (dir == "") {
    } else {
      // __add__@21
      // __add__@21
    }
    // __add__@21
    var propsFile = this.baseDir + dir + "/" + "props.json";
    // exists@407
    c = if (!exists(propsFile)) {
      parent;
    } else {
      // getContent@15798
      var content = getContent(propsFile);
      try {
        // doParse@16689
        var obj = new haxe.format.JsonParser@10669(content).doParse();
      }
      // caught@2493
      var e = caught(obj).__exceptionMessage();
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Failed to parse " + propsFile + "(" + string(e) + ")")
      loadConfig(c, obj);
    };
    // set@533
    cachedConfigs.set(dir, c);
    return c;
  }

  function getConvertRule(_: <none>): other {
    // lastIndexOf@6
    var dirPos = path.lastIndexOf("/", null);
    if (0 > dirPos) {
    } else {
      // substr@8
    }
    // loadConfig@25599
    var cfg = this.loadConfig(path.substr(0, dirPos));
    var name = if (0 > dirPos) {
      path;
    } else {
      // substr@8
      name.substr(dirPos + 1, null);
    };
    // split@7
    // pop@63
    // toLowerCase@1
    var ext = name.split(".").pop().toLowerCase();
    while (cfg.rules.length > 0) {
      if (cfg.rules.length <= 0) {
        var r = null;
      }
      r = cfg.rules.array[0];
      0++;
      switch (r.pt.constructorIndex) {
        case 0:
          var f = r.pt.0;
          if (name != f) {
          }
          if (name == f) {
            return r;
          }
        case 1:
          var reg = r.pt.0;
          // match@607
          if (!reg.match(name)) {
            // match@607
          }
          if (reg.match(name)) {
            return r;
          }
        case 2:
          var e = r.pt.0;
          if (ext == e) {
            return r;
          }
        case 3:
          var el = r.pt.0;
          // indexOf@75
          if (0 <= el.indexOf(ext, null)) {
            return r;
          }
        case 4:
          return r;
      }
    }
    return null;
  }

  function run(_: hxd.fs.LocalEntry) {
    // get_path@27217
    // getConvertRule@25601
    var rule = this.getConvertRule(e.get_path());
    if (e.originalFile == null) {
      e.originalFile = e.file;
    } else {
      e.file = e.originalFile;
    }
    if (rule != null) {
    }
    if (rule.cmd.conv == null) {
      return;
    }
    // substr@8
    e.file = e.file.substr(this.baseDir.length, null);
    if (rule.pt.constructorIndex == 2) {
    }
    // runConvert@25603
    this.runConvert(e, rule.cmd, false);
  }

  function runConvert(cmd: hxd.fs.LocalEntry, replaceExt: other, _: other) {
    replaceExt = if (replaceExt == null) {
      false;
    } else {
      replaceExt;
    };
    var outFile = this.tmpDir;
    // get_extension@3432
    var ext = e.get_extension();
    if (replaceExt) {
      if (cmd.paramsStr == null) {
      }
    }
    outFile = if (cmd.then == null) {
      // get_path@27217
      // substr@8
      // __add__@21
      outFile + e.get_path().substr(0, -ext.length + 1);
    } else {
      // get_path@27217
      // __add__@21
      outFile + e.get_path();
    };
    if (cmd.paramsStr != null) {
      var paramsStr = cmd.paramsStr;
      if (paramsStr.length > 40) {
        // ofString@368
        // make@16331
        // toHex@366
        paramsStr = make(ofString(paramsStr, null)).toHex();
      }
      // __add__@21
      // __add__@21
      outFile = outFile + "." + paramsStr;
    }
    var conv = null;
    while (cmd.conv.length > 0) {
      if (cmd.conv.length <= 0) {
        var c = null;
      }
      c = cmd.conv.array[0];
      0++;
      if (c.sourceExts != null) {
        // indexOf@75
      }
      if (0 <= c.sourceExts.indexOf(ext, null)) {
        conv = c;
        break;
      }
    }
    if (conv == null) {
      // get_path@27217
      // __add__@21
      // __add__@21
      if (cmd.conv.length <= 0) {
      }
      // __add__@21
      // thrown@23
      throw thrown("No converter is registered that can convert " + e.get_path() + " to " + cmd.conv.array[0].destExt)
    }
    if (conv.destExt == "dummy") {
      // __add__@21
      // __add__@21
      e.file = this.baseDir + this.tmpDir + ".dummy";
      // exists@407
      if (!exists(e.file)) {
        // saveContent@15991
        saveContent(e.file, "");
      }
      return;
    }
    if (conv.destExt == "remove") {
      e.file = null;
      return;
    }
    // __add__@21
    // __add__@21
    outFile = outFile + "." + conv.destExt;
    // convertAndCache@25604
    convertAndCache(this, e, outFile, conv, cmd.params);
    if (cmd.then != null) {
      e.file = outFile;
      // runConvert@25603
      this.runConvert(e, cmd.then, null);
    }
    // __add__@21
    e.file = this.baseDir + outFile;
  }

  function convertAndCache(outFile: hxd.fs.LocalEntry, conv: <none>, params: hxd.fs.Convert, _: Dynamic) {
    // __add__@21
    // __add__@21
    var cacheFile = this.baseDir + this.tmpDir + "cache.dat";
    try {
      // stat@417
      // getTime@418
      var time = stat(cacheFile).mtime.getTime();
    }
    time = 0;
    if (this.cache != null) {
    }
    try {
      // getContent@15798
      // run@15982
    }
    if (this.cache == null) {
    }
    this.cache = this.cache;
    this.cacheTime = time;
    // get@532
    var entry = this.cache.get(e.file);
    var needInsert = false;
    if (entry == null) {
      // alloc_array@333
      // <none>@334
      entry = <none>(alloc_array([missing expr], 0));
      needInsert = true;
    }
    // closure capture
    <construct0>().0 = e;
    // closure capture
    <construct0>().1 = entry;
    // closure capture
    <construct0>().2 = needInsert;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@36637
    var saveCache = (_: other) -> {
      if (reg0.2) {
        // set@533
        reg0.3.cache.set(reg0.0.file, reg0.1);
      }
      // __add__@21
      // createDirectory@444
      createDirectory(reg0.3.baseDir + reg0.3.tmpDir);
      // __add__@21
      // __add__@21
      // run@15990
      // saveContent@15991
      saveContent(reg0.3.baseDir + reg0.3.tmpDir + "cache.dat", run(reg0.3.cache));
      // getTime@418
      reg0.3.cacheTime = now().getTime();
    };
    var match = null;
    while (entry.length > 0) {
      if (entry.length <= 0) {
        e = null;
      }
      e = entry.array[0];
      0++;
      if (e.out == outFile) {
        match = e;
        if (match.ver == null) {
          match.ver = 0;
        }
        break;
      }
    }
    if (match == null) {
      match = {hash: "", localContextJson: null, localParamsHash: null, milliseconds: null, out: outFile, time: 0, ver: conv.version};
      // push@64
    }
    // __add__@21
    var fullPath = this.baseDir + e.file;
    // __add__@21
    var fullOutPath = this.baseDir + outFile;
    // exists@407
    if (!exists(fullPath)) {
      // __add__@21
      // thrown@23
      throw thrown("Missing " + fullPath)
    }
    // getFileTime@25598
    var fileTime = this.getFileTime(fullPath);
    // math_floor@619
    time = math_floor(fileTime / hxd.fs.$FileConverter.FILE_TIME_PRECISION);
    var milliseconds = null;
    // exists@407
    if (exists(fullOutPath)) {
      if (match.ver != null) {
      }
    }
    var alreadyGen = if (match.ver == conv.version) {
      true;
    } else {
      false;
    };
    conv.params = params;
    conv.srcPath = fullPath;
    conv.dstPath = fullOutPath;
    conv.baseDir = this.baseDir;
    conv.originalFilename = e.name;
    var hasLocalParams = conv.version();
    if (alreadyGen) {
      if (!hasLocalParams) {
        if (match.localParamsHash == null) {
          if (match.time == time) {
            conv.sourceExts();
            return;
          }
        }
      }
    }
    // getBytes@33737
    var content = getBytes(fullPath);
    var hash = if (match.time == time) {
      match.hash;
    } else {
      // make@16331
      // toHex@366
      make(content).toHex();
    };
    conv.srcBytes = content;
    conv.hash = hash;
    var localContext = null;
    if (match.ver != null) {
      if (match.ver == conv.version) {
        if (match.hash == hash) {
          if (match.localContextJson != null) {
            try {
              // doParse@16689
              localContext = new haxe.format.JsonParser@10669(match.localContextJson).doParse();
            }
            if (true) {
              localContext = null;
            } else {
              throw localContext
            }
          }
        }
      }
    }
    var localParams = if (hasLocalParams) {
      conv.localParams(localContext);
    } else {
      null;
    };
    conv.localParams = localParams;
    var localParamsHash = if (localParams == null) {
      null;
    } else {
      // formatValue@25596
      // ofString@368
      // make@16331
      // toHex@366
      make(ofString(this.formatValue(localParams), null)).toHex();
    };
    localContext = conv.params();
    var localContextJson = if (localContext == null) {
      null;
    } else {
      // print@16673
      print(localContext, null, null);
    };
    if (alreadyGen) {
      if (match.hash == hash) {
        if (match.localParamsHash == localParamsHash) {
          conv.sourceExts();
          if (match.time == time) {
            if (match.milliseconds == milliseconds) {
            }
          }
          if (match.localContextJson != localContextJson) {
            match.time = time;
            match.milliseconds = milliseconds;
            match.localContextJson = localContextJson;
            saveCache();
          }
          return;
        }
      }
    }
    // lastIndexOf@6
    // substr@8
    // createDirectory@444
    createDirectory(fullOutPath.substr(0, fullOutPath.lastIndexOf("/", null)));
    this.onConvert(conv);
    this.executeConvert(conv);
    conv.sourceExts();
    // exists@407
    if (!exists(fullOutPath)) {
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Converted output file " + fullOutPath + " was not created")
    }
    match.ver = conv.version;
    match.time = time;
    match.milliseconds = milliseconds;
    match.hash = hash;
    match.localParamsHash = localParamsHash;
    match.localContextJson = localContextJson;
    saveCache();
  }
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(parent: hxd.fs.FileConverter, obj: other, _: Dynamic): other {
  // mergeRec@25597
  var fullObj = parent.mergeRec(obj.obj, reg2);
  // makeConfig@25593
  return parent.makeConfig(fullObj);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  if (reg0.2) {
    // set@533
    reg0.3.cache.set(reg0.0.file, reg0.1);
  }
  // __add__@21
  // createDirectory@444
  createDirectory(reg0.3.baseDir + reg0.3.tmpDir);
  // __add__@21
  // __add__@21
  // run@15990
  // saveContent@15991
  saveContent(reg0.3.baseDir + reg0.3.tmpDir + "cache.dat", run(reg0.3.cache));
  // getTime@418
  reg0.3.cacheTime = now().getTime();
}

