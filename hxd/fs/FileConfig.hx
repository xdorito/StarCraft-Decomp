// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fs.$FileConfig extends hl.Class {

  dynamic function __constructor__(fileName: <none>, def: <none>, _: Dynamic) {
    if (baseDir == null) {
    }
    if (fileName == null) {
    }
    if (this.loadConfig == null) {
      // closure : loadConfig@25549
      this.loadConfig = this.loadConfig;
    }
    this.baseDir = "";
    this.fileName = "props.json";
    this.def = def;
    this.cache = new haxe.ds.StringMap@137();
  }
}

class hxd.fs.FileConfig {
  var baseDir: <none>;
  var fileName: <none>;
  var cache: haxe.ds.StringMap;
  var def: Dynamic;

  dynamic function loadConfig(obj: Dynamic, _: Dynamic): Dynamic {
    // mergeRec@25548
    return this.mergeRec(parent, obj);
  }

  static function __constructor__(baseDir: hxd.fs.FileConfig, fileName: <none>, def: <none>, _: Dynamic) {
    if (baseDir == null) {
    }
    if (fileName == null) {
    }
    if (this.loadConfig == null) {
      // closure : loadConfig@25549
      this.loadConfig = this.loadConfig;
    }
    this.baseDir = "";
    this.fileName = "props.json";
    this.def = def;
    this.cache = new haxe.ds.StringMap@137();
  }

  function getConfig(_: <none>): Dynamic {
    var loader = hxd.res.$Loader.currentInstance;
    // get@532
    var c = this.cache.get(dir);
    if (c != null) {
      return c;
    }
    // lastIndexOf@6
    var dirPos = dir.lastIndexOf("/", null);
    var parent = if (dir == "") {
      this.def;
    } else {
      if (0 > dirPos) {
      } else {
        // substr@8
      }
      // getConfig@25547
      this.getConfig(dir.substr(0, dirPos));
    };
    if (dir == "") {
    } else {
      // __add__@21
      // __add__@21
    }
    // __add__@21
    var propsFile = this.baseDir + dir + "/" + this.fileName;
    // exists@11796
    c = if (!loader.exists(propsFile)) {
      parent;
    } else {
      // load@11797
      // toText@11787
      var content = loader.load(propsFile).toText();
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
      this.loadConfig(c, obj);
    };
    // set@533
    this.cache.set(dir, c);
    return c;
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
            // mergeRec@25548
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
}

