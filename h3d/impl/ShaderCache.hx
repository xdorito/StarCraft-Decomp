// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.impl.ShaderCache {
  var file: <none>;
  var outputFile: <none>;
  var data: haxe.ds.StringMap;
  var sources: haxe.ds.StringMap;
  var sourceFile: <none>;
  var keepSource: Bool;
  var mode: Int;
  var dirty: Bool;
  var allowSave: Bool;
  var saveTimer: haxe.Timer;
  static var VERSION_KEY_WORD: <none>;
  static var VERSION: Int;
  static var MODE_KEY_WORD: <none>;

  static function __constructor__(file: h3d.impl.ShaderCache, outputFile: <none>, mode: <none>, _: other) {
    mode = if (mode == null) {
      0;
    } else {
      mode;
    };
    this.allowSave = true;
    this.dirty = true;
    this.file = file;
    if (outputFile != null) {
    }
    this.outputFile = file;
    this.mode = mode;
    // __add__@21
    this.sourceFile = reg7 + ".source";
  }

  function disableSave() {
    this.allowSave = false;
  }

  function initEmpty() {
    this.data = new haxe.ds.StringMap@137();
    this.sources = new haxe.ds.StringMap@137();
  }

  function load() {
    this.data = new haxe.ds.StringMap@137();
    try {
      // loadFile@2819
      this.loadFile(this.file);
    }
    if (this.outputFile != this.file) {
      try {
        // loadFile@2819
        this.loadFile(this.outputFile);
      }
    }
    if (this.keepSource) {
      try {
        // loadSources@2822
        this.loadSources();
      }
    }
  }

  function loadFile(_: <none>) {
    // exists@407
    if (!exists(file)) {
      return;
    }
    var cache = new haxe.io.BytesInput@10629([missing expr], null, null);
    // readString@14349
    var hasVersion = if (cache.readString(h3d.impl.$ShaderCache.VERSION_KEY_WORD.length, null) == h3d.impl.$ShaderCache.VERSION_KEY_WORD) {
      true;
    } else {
      false;
    };
    var curPos = cache.pos;
    if (!hasVersion) {
      curPos = 0;
      // set_position@16664
    } else {
      // readInt32@14348
      var version = cache.readInt32();
      if (version != h3d.impl.$ShaderCache.VERSION) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        new dynobj@10325()["fileName"] = "h3d/impl/ShaderCache.hx";
        new dynobj@10325()["lineNumber"] = 63;
        new dynobj@10325()["className"] = "h3d.impl.ShaderCache";
        new dynobj@10325()["methodName"] = "loadFile";
        trace("Shader cache version " + version + ", expected " + h3d.impl.$ShaderCache.VERSION + ", skipping");
        return;
      }
    }
    // readString@14349
    var hasMode = if (cache.readString(h3d.impl.$ShaderCache.MODE_KEY_WORD.length, null) == h3d.impl.$ShaderCache.MODE_KEY_WORD) {
      true;
    } else {
      false;
    };
    var mode = 0;
    if (hasMode) {
      // readInt32@14348
      mode = cache.readInt32();
    } else {
      // set_position@16664
    }
    switch (mode) {
      case 0:
        // loadCache@2820
        this.loadCache(cache);
      case 1:
        // loadBinaryCache@2821
        this.loadBinaryCache(cache);
    }
  }

  function loadCache(_: haxe.io.BytesInput) {
    while (cache.totlen > cache.pos) {
      // readInt32@14348
      var len = cache.readInt32();
      if (0 <= len) {
      }
      if (len > 4194304) {
        break;
      }
      // readString@14349
      var key = cache.readString(len, null);
      if (key == "") {
        break;
      }
      // readInt32@14348
      len = cache.readInt32();
      if (0 <= len) {
      }
      if (len > 4194304) {
        break;
      }
      // readString@14349
      var str = cache.readString(len, null);
      // decode@17822
      // set@533
      this.data.set(key, decode(str, null));
      // readByte@16665
    }
  }

  function loadBinaryCache(_: haxe.io.BytesInput) {
    while (cache.totlen > cache.pos) {
      // readInt32@14348
      var len = cache.readInt32();
      if (0 <= len) {
      }
      if (len > 4194304) {
        break;
      }
      // readString@14349
      var key = cache.readString(len, null);
      if (key == "") {
        break;
      }
      // readInt32@14348
      len = cache.readInt32();
      if (0 <= len) {
      }
      if (len > 4194304) {
        break;
      }
      // read@14340
      var buf = cache.read(len);
      // set@533
      this.data.set(key, buf);
    }
  }

  function loadSources() {
    this.sources = new haxe.ds.StringMap@137();
    // exists@407
    if (!exists(this.sourceFile)) {
      return;
    }
    var cache = new haxe.io.BytesInput@10629([missing expr], null, null);
    while (cache.totlen > cache.pos) {
      // readInt32@14348
      var len = cache.readInt32();
      if (0 <= len) {
      }
      if (len > 4194304) {
        break;
      }
      // readString@14349
      var key = cache.readString(len, null);
      if (key == "") {
        break;
      }
      // readInt32@14348
      len = cache.readInt32();
      if (0 <= len) {
      }
      if (len > 4194304) {
        break;
      }
      // readString@14349
      var str = cache.readString(len, null);
      // set@533
      this.sources.set(key, str);
      // readByte@16665
      // readByte@16665
    }
  }

  function resolveShaderBinary(configurationKey: <none>, _: <none>): haxe.io.Bytes {
    if (configurationKey == null) {
    }
    if (this.data == null) {
      // load@2818
      this.load();
    }
    // encode@403
    var encodedSource = encode(source);
    // __add__@21
    var key = "" + encodedSource;
    // get@532
    var bytes = this.data.get(key);
    // __add__@21
    // get@532
    return this.data.get("" + encodedSource);
  }

  function saveCompiledShader(bytes: <none>, configurationKey: haxe.io.Bytes, saveToFile: <none>, _: other) {
    if (configurationKey == null) {
    }
    if (saveToFile == null) {
    }
    this.dirty = true;
    if (!this.allowSave) {
      return;
    }
    if (this.data == null) {
      // load@2818
      this.load();
    }
    // encode@403
    // __add__@21
    var key = "" + encode(source);
    // get@532
    if (this.data.get(key) == bytes) {
      if (this.keepSource) {
        // get@532
      }
      if (this.sources.get(key) == source) {
        return;
      }
    }
    // set@533
    this.data.set(key, bytes);
    if (this.keepSource) {
      // set@533
      this.sources.set(key, source);
    }
    if (this.saveTimer != null) {
      // stop@2829
      this.saveTimer.stop();
    }
    // closure capture
    <construct0>().0 = true;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@29928
    // delay@2867
    this.saveTimer = delay((_: other) -> {
      if (reg0.0) {
        // save@2825
        reg0.1.save();
      }
      if (reg0.1.keepSource) {
        // saveSources@2828
        reg0.1.saveSources();
      }
      reg0.1.saveTimer = null;
    }, 100);
  }

  function save() {
    if (!this.dirty) {
      return;
    }
    this.dirty = false;
    var out = new haxe.io.BytesOutput@6880();
    // closure : <none>@29929
    new dynobj@10325()["iterator"] = this.data.<none>;
    // array@15952
    var keys = array(new dynobj@10325());
    // closure : dyn_compare@16406
    // sort@68
    keys.sort([Unresolved closure function]);
    // writeString@476
    out.writeString(h3d.impl.$ShaderCache.VERSION_KEY_WORD, null);
    // writeInt32@473
    out.writeInt32(h3d.impl.$ShaderCache.VERSION);
    // writeString@476
    out.writeString(h3d.impl.$ShaderCache.MODE_KEY_WORD, null);
    // writeInt32@473
    out.writeInt32(this.mode);
    switch (this.mode) {
      case 0:
        // writeCache@2826
        this.writeCache(keys, out);
      case 1:
        // writeBinaryCache@2827
        this.writeBinaryCache(keys, out);
    }
    try {
      // getBytes@16676
      // saveBytes@15995
      saveBytes(this.outputFile, out.getBytes());
    }
    new dynobj@10325()["fileName"] = "h3d/impl/ShaderCache.hx";
    new dynobj@10325()["lineNumber"] = 184;
    new dynobj@10325()["className"] = "h3d.impl.ShaderCache";
    new dynobj@10325()["methodName"] = "save";
    trace("Something went wrong");
  }

  function writeCache(out: hl.types.ArrayObj, _: haxe.io.BytesOutput) {
    while (keys.length > 0) {
      if (keys.length <= 0) {
        var key = null;
      }
      key = keys.array[0];
      0++;
      // writeInt32@473
      out.writeInt32(key.length);
      // writeString@476
      out.writeString(key, null);
      // get@532
      // encode@17828
      var b64 = encode(this.data.get(key), null);
      // writeInt32@473
      out.writeInt32(b64.length);
      // writeString@476
      out.writeString(b64, null);
      // writeByte@16674
      out.writeByte(10);
    }
  }

  function writeBinaryCache(out: hl.types.ArrayObj, _: haxe.io.BytesOutput) {
    while (keys.length > 0) {
      if (keys.length <= 0) {
        var key = null;
      }
      key = keys.array[0];
      0++;
      // writeInt32@473
      out.writeInt32(key.length);
      // writeString@476
      out.writeString(key, null);
      // get@532
      var bytes = this.data.get(key);
      // writeInt32@473
      out.writeInt32(bytes.length);
      // writeBytes@16675
    }
  }

  function saveSources() {
    var out = new haxe.io.BytesOutput@6880();
    // closure : <none>@29930
    new dynobj@10325()["iterator"] = this.sources.<none>;
    // array@15952
    var keys = array(new dynobj@10325());
    // closure : dyn_compare@16406
    // sort@68
    keys.sort([Unresolved closure function]);
    while (keys.length > 0) {
      if (keys.length <= 0) {
        var key = null;
      }
      key = keys.array[0];
      0++;
      // writeInt32@473
      out.writeInt32(key.length);
      // writeString@476
      out.writeString(key, null);
      // get@532
      var src = this.sources.get(key);
      // writeInt32@473
      out.writeInt32(src.length);
      // writeString@476
      out.writeString(src, null);
      // writeByte@16674
      out.writeByte(10);
      // writeByte@16674
      out.writeByte(10);
    }
    try {
      // getBytes@16676
      // saveBytes@15995
      saveBytes(this.sourceFile, out.getBytes());
    }
  }
}

class h3d.impl.$ShaderCache extends hl.Class {
  var VERSION_KEY_WORD: <none>;
  var VERSION: Int;
  var MODE_KEY_WORD: <none>;

  dynamic function __constructor__(outputFile: <none>, mode: <none>, _: other) {
    mode = if (mode == null) {
      0;
    } else {
      mode;
    };
    this.allowSave = true;
    this.dirty = true;
    this.file = file;
    if (outputFile != null) {
    }
    this.outputFile = file;
    this.mode = mode;
    // __add__@21
    this.sourceFile = reg7 + ".source";
  }
}

static function <none>(_: other) {
  if (reg0.0) {
    // save@2825
    reg0.1.save();
  }
  if (reg0.1.keepSource) {
    // saveSources@2828
    reg0.1.saveSources();
  }
  reg0.1.saveTimer = null;
}

static function <none>(_: haxe.ds.StringMap): other {
  // keys@536
  return reg0.keys();
}

static function <none>(_: haxe.ds.StringMap): other {
  // keys@536
  return reg0.keys();
}

