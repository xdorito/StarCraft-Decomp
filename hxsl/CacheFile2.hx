// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl._CacheFile2.$ShaderListInfo extends hl.Class {

  dynamic function __constructor__(p: <none>, constBits: Int, _: Int) {
    this.name = name;
    this.p = p;
    this.constBits = constBits;
  }
}

class hxsl.$CacheFile2Loader extends hl.Class {

  dynamic function __constructor__(_: hxsl.CacheFile2) {
    this.linkDone = false;
    this.bcListsReady = false;
    this.rtMapReady = false;
    this.event = null;
    this.rtMap = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.slistsCompute = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.slistsBatch = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.slistsDefault = <none>(alloc_array([missing expr], 0));
    this.ssMap = new haxe.ds.StringMap@137();
    this.bfMap = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.rtInfosCompute = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.rtInfosBatch = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.rtInfosDefault = <none>(alloc_array([missing expr], 0));
    this.bcMap = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.lkInfos = <none>(alloc_array([missing expr], 0));
    this.cache = cache;
  }
}

class hxsl.$CacheFile2 extends hl.Class {
  var DEBUG: Bool;
  var LOAD_TIME: Float;
  var VERSION: Int;

  dynamic function __constructor__(allowSave: <none>, outFile: Bool, _: <none>) {
    // alloc_array@333
    // <none>@334
    this.batchers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.linkers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.runtimesCompute = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.runtimesBatch = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.runtimesDefault = <none>(alloc_array([missing expr], 0));
    this.isDirty = false;
    this.isLoading = false;
    // __constructor__@3589
    __constructor__(this);
    this.file = file;
    if (outFile != null) {
    }
    this.outFile = file;
    this.allowSave = allowSave;
    this.rtMutex = _hx_new();
    // load@16591
    this.load();
  }

  dynamic function loadFile(file: <none>): Bool {
    // exists@407
    if (!exists(file)) {
      return false;
    }
    var f = new haxe.io.BytesInput@10629([missing expr], null, null);
    var magic = if (f.totlen > f.pos) {
      // readLine@14342
      f.readLine();
    } else {
      "";
    };
    // itos@24
    // __alloc__@16
    // __add__@21
    // startsWith@15800
    if (!startsWith(magic, "CF2-" + hxsl.$CacheFile2.VERSION)) {
      // close@14336
      f.close();
      return false;
    }
    while (true) {
      if (f.totlen > f.pos) {
        // readLine@14342
        var line = f.readLine();
      }
      line = "";
      if (line.length == 0) {
        break;
      }
      // split@7
      var lkinfo = line.split(";");
      if (2 > lkinfo.length) {
        continue;
      }
      if (lkinfo.length <= 0) {
        var name = null;
      }
      name = lkinfo.array[0];
      if (lkinfo.length <= 1) {
      }
      // run@15982
      var vars = run(lkinfo.array[1]);
      // push@64
    }
    while (true) {
      if (f.totlen > f.pos) {
        // readLine@14342
        line = f.readLine();
      }
      line = "";
      if (line.length == 0) {
        break;
      }
      // split@7
      var bcinfo = line.split(";");
      if (3 > bcinfo.length) {
        continue;
      }
      if (bcinfo.length <= 0) {
        name = null;
      }
      name = bcinfo.array[0];
      if (bcinfo.length <= 1) {
        var sign = null;
      }
      sign = bcinfo.array[1];
      // alloc_array@333
      // <none>@334
      var forced = <none>(alloc_array([missing expr], 0));
      if (bcinfo.length <= 2) {
      }
      // split@7
      while (bcinfo.array[2].split(":").length > 0) {
        if (bcinfo.array[2].split(":").length <= 0) {
          var s = null;
        }
        s = bcinfo.array[2].split(":").array[0];
        0++;
        if (s.length == 0) {
          break;
        }
        // split@7
        var v = s.split("=");
        if (v.length <= 0) {
        }
        if (v.length <= 1) {
        }
        // split@7
        // push@64
      }
      if (forced.length == 0) {
        var params = null;
      }
      params = new hxsl.BatchInstanceParams@2307(forced);
      // set@533
      loader.bcMap.set(name, {params: params, sign: sign});
    }
    var mode = [unknown enum variant];
    while (true) {
      if (f.totlen > f.pos) {
        // readLine@14342
        line = f.readLine();
      }
      line = "";
      if (line.length == 0) {
        switch (mode.constructorIndex) {
          case 0:
            mode = [unknown enum variant];
            continue;
            mode = [unknown enum variant];
            continue;
        }
        break;
      }
      // alloc_array@333
      // <none>@334
      var sl = <none>(alloc_array([missing expr], 0));
      // split@7
      var parts = line.split(";");
      if (parts.length <= 0) {
        sign = null;
      }
      sign = parts.array[0];
      if (parts.length <= 1) {
      }
      // split@7
      var slinfos = parts.array[1].split(":");
      while (slinfos.length > 0) {
        if (slinfos.length <= 0) {
          var part = null;
        }
        part = slinfos.array[0];
        0++;
        // split@7
        var slinfo = part.split(",");
        if (3 > slinfo.length) {
          continue;
        }
        if (slinfo.length <= 0) {
          name = null;
        }
        name = slinfo.array[0];
        if (slinfo.length <= 1) {
        }
        // parseInt@389
        var priority = parseInt(slinfo.array[1]);
        if (slinfo.length <= 2) {
        }
        // parseInt@389
        var constBits = parseInt(slinfo.array[2]);
        // push@64
      }
      if (sl.length != 0) {
        switch (mode.constructorIndex) {
          case 0:
            // push@64
          case 1:
            // push@64
          case 2:
            // push@64
        }
      }
    }
    while (true) {
      if (f.totlen > f.pos) {
        // readLine@14342
        line = f.readLine();
      }
      line = "";
      if (line.length == 0) {
        break;
      }
      // split@7
      var bfinfo = line.split(";");
      if (2 > bfinfo.length) {
        continue;
      }
      if (bfinfo.length <= 0) {
      }
      // parseInt@389
      var uid = parseInt(bfinfo.array[0]);
      // alloc_array@333
      // <none>@334
      var inputs = <none>(alloc_array([missing expr], 0));
      if (bfinfo.length <= 1) {
      }
      // split@7
      var inputInfos = bfinfo.array[1].split(":");
      while (inputInfos.length > 0) {
        if (inputInfos.length <= 0) {
          part = null;
        }
        part = inputInfos.array[0];
        0++;
        // split@7
        var iinfo = part.split(",");
        if (3 > iinfo.length) {
          continue;
        }
        if (iinfo.length <= 0) {
          name = null;
        }
        name = iinfo.array[0];
        if (iinfo.length <= 1) {
        }
        // parseInt@389
        var type = parseInt(iinfo.array[1]);
        if (iinfo.length <= 2) {
        }
        // parseInt@389
        var precision = parseInt(iinfo.array[2]);
        // push@64
      }
      // make@2726
      var format = make(inputs);
      // set@2579
      loader.bfMap.set(uid, format);
    }
    // close@14336
    f.close();
    return true;
  }
}

class hxsl.CacheFile2Loader {
  var cache: hxsl.CacheFile2;
  var lkInfos: hl.types.ArrayObj;
  var bcMap: haxe.ds.StringMap;
  var rtInfosDefault: hl.types.ArrayObj;
  var rtInfosBatch: hl.types.ArrayObj;
  var rtInfosCompute: hl.types.ArrayObj;
  var bfMap: haxe.ds.IntMap;
  var onDone: Function;
  var ssMap: haxe.ds.StringMap;
  var slistsDefault: hl.types.ArrayObj;
  var slistsBatch: hl.types.ArrayObj;
  var slistsCompute: hl.types.ArrayObj;
  var rtMap: haxe.ds.StringMap;
  var workThread: sys.thread.Thread;
  var event: haxe.Event;
  var rtMapReady: Bool;
  var bcListsReady: Bool;
  var linkDone: Bool;

  static function __constructor__(cache: hxsl.CacheFile2Loader, _: hxsl.CacheFile2) {
    this.linkDone = false;
    this.bcListsReady = false;
    this.rtMapReady = false;
    this.event = null;
    this.rtMap = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.slistsCompute = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.slistsBatch = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.slistsDefault = <none>(alloc_array([missing expr], 0));
    this.ssMap = new haxe.ds.StringMap@137();
    this.bfMap = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.rtInfosCompute = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.rtInfosBatch = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.rtInfosDefault = <none>(alloc_array([missing expr], 0));
    this.bcMap = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.lkInfos = <none>(alloc_array([missing expr], 0));
    this.cache = cache;
  }

  function run(_: Function) {
    this.onDone = onDone;
    var engine = h3d.$Engine.CURRENT;
    if (engine != null) {
    }
    if (null != null) {
      // runOnEngineReady@16598
      this.runOnEngineReady();
    } else {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var waitEvent = <none>(alloc_array([missing expr], 1));
      // closure capture
      <construct0>().0 = waitEvent;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@36836
      // add@16267
      if (waitEvent.length <= 0) {
        // __expand@84
        waitEvent.__expand(0);
      }
      waitEvent.array[0] = add((_: other) -> {
        var engine = h3d.$Engine.CURRENT;
        if (engine != null) {
        }
        if (null == null) {
          return;
        }
        if (reg0.0.length <= 0) {
        }
        // stop@2832
        reg0.0.array[0].stop();
        // runOnEngineReady@16598
        reg0.1.runOnEngineReady();
      }, null);
    }
  }

  function runOnEngineReady() {
    while (this.lkInfos.length > 0) {
      if (this.lkInfos.length <= 0) {
        var lk = null;
      }
      lk = this.lkInfos.array[0];
      0++;
      // getLinkShader@3572
      var shader = this.cache.getLinkShader(lk.vars, null);
      // set@533
      this.ssMap.set(lk.name, shader.shader);
    }
    while (this.rtInfosDefault.length > 0) {
      if (this.rtInfosDefault.length <= 0) {
        var rtInfo = null;
      }
      rtInfo = this.rtInfosDefault.array[0];
      0++;
      // makeShaderList@16602
      var sl = reg1.makeShaderList(rtInfo.sl, [unknown enum variant]);
      if (sl != null) {
        // push@64
      }
    }
    while (this.rtInfosCompute.length > 0) {
      if (this.rtInfosCompute.length <= 0) {
        rtInfo = null;
      }
      rtInfo = this.rtInfosCompute.array[0];
      0++;
      // makeShaderList@16602
      sl = reg1.makeShaderList(rtInfo.sl, [unknown enum variant]);
      if (sl != null) {
        // push@64
      }
    }
    // closure : threadLoop@16599
    // closure : <none>@36837
    // create@2856
    this.workThread = create(null, reg1.threadLoop, this.<none>);
    // set_name@2850
    // closure : update@16600
    // add@16267
    this.event = add(reg1.update, null);
  }

  function threadLoop() {
    while (this.slistsDefault.length > 0) {
      if (this.slistsDefault.length <= 0) {
        var l = null;
      }
      l = this.slistsDefault.array[0];
      0++;
      // link@3574
      var rts = this.cache.link(l.sl, [unknown enum variant]);
      // set@533
      this.rtMap.set(l.sign, {rt: rts, sl: l.sl});
    }
    while (this.slistsCompute.length > 0) {
      if (this.slistsCompute.length <= 0) {
        var sl = null;
      }
      sl = this.slistsCompute.array[0];
      0++;
      // link@3574
      rts = this.cache.link(sl, [unknown enum variant]);
    }
    this.rtMapReady = true;
    while (!this.bcListsReady) {
      // sys_sleep@486
      sys_sleep(0.1);
    }
    while (this.slistsBatch.length > 0) {
      if (this.slistsBatch.length <= 0) {
        sl = null;
      }
      sl = this.slistsBatch.array[0];
      0++;
      // link@3574
      rts = this.cache.link(sl, [unknown enum variant]);
    }
    this.linkDone = true;
  }

  function update() {
    if (!this.rtMapReady) {
      return;
    }
    if (!this.bcListsReady) {
      // buildBatchShaders@16601
      this.buildBatchShaders();
      this.bcListsReady = true;
      return;
    }
    if (this.linkDone) {
      if (this.onDone != null) {
        this.onDone();
      }
      // stop@2832
      this.event.stop();
      this.event = null;
    }
  }

  function buildBatchShaders() {
    while (this.rtInfosBatch.length > 0) {
      if (this.rtInfosBatch.length <= 0) {
        var rtInfo = null;
      }
      rtInfo = this.rtInfosBatch.array[0];
      0++;
      // makeShaderList@16602
      var sl = this.makeShaderList(rtInfo.sl, [unknown enum variant]);
      if (sl != null) {
        // push@64
      }
    }
  }

  function makeShaderList(mode: hl.types.ArrayObj, _: other): hxsl.ShaderList {
    var sl = null;
    var i = slinfos.length;
    while (i > 0) {
      i--;
      if (slinfos.length <= i) {
        var slinfo = null;
      }
      slinfo = slinfos.array[i];
      var name = slinfo.name;
      var priority = slinfo.p;
      var constBits = slinfo.constBits;
      // get@532
      var ssd = this.ssMap.get(name);
      if (ssd == null) {
        if (mode == [unknown enum variant]) {
          // get@532
          var bcinfo = this.bcMap.get(name);
          if (bcinfo != null) {
            // get@532
            var rts = this.rtMap.get(bcinfo.sign);
            if (rts == null) {
              if (hxsl.$CacheFile2.DEBUG) {
                // __add__@21
                // __add__@21
                // println@454
                println("[CacheFile2] " + "Base shader not found for " + name);
              }
              sl = null;
              break;
            }
            // makeBatchShader@3580
            var b = this.cache.makeBatchShader(rts.rt, rts.sl.next, bcinfo.params);
            ssd = b.shader;
          }
        }
      }
      if (ssd == null) {
        // resolveShader@16603
        var sd = this.resolveShader(name);
        if (sd == null) {
          if (hxsl.$CacheFile2.DEBUG) {
            // __add__@21
            // __add__@21
            // println@454
            println("[CacheFile2] " + "Missing shader " + name);
          }
          sl = null;
          break;
        }
        ssd = sd.shader;
        // set@533
        this.ssMap.set(name, ssd);
      }
      var remapFailed = false;
      var c = ssd.consts;
      while (c != null) {
        if (c.v.type.constructorIndex == 16) {
          var bits = constBits >> c.pos && 1 << c.bits - 1;
          // get@2580
          var fmt = this.bfMap.get(bits);
          if (fmt == null) {
            remapFailed = true;
            break;
          }
          constBits = constBits ^ bits << c.pos;
          constBits = constBits || fmt.uid << c.pos;
        }
        c = c.next;
      }
      if (remapFailed) {
        // __add__@21
        // __add__@21
        // hex@16273
        // __add__@21
        // __add__@21
        if (hxsl.$CacheFile2.DEBUG) {
          // __add__@21
          // println@454
          println("[CacheFile2] " + "Remap BufferFormat failed " + name + "(" + hex(constBits, null) + ")");
        }
        sl = null;
        break;
      }
      // createEmptyInstance@16346
      var s = createEmptyInstance(hxsl.$Shader);
      s.priority = priority;
      s.constBits = constBits;
      s.shader = ssd;
      try {
        if (ssd.lastBits == constBits) {
        }
        // get@2580
        if (ssd.instanceCache.get(constBits) == null) {
          // makeInstance@3405
        }
        ssd.lastInstance = ssd.makeInstance(constBits);
        ssd.lastBits = constBits;
        s.instance = ssd.makeInstance(constBits);
      }
      // caught@2493
      var e = caught(ssd.instanceCache.get(constBits));
      if (true) {
        // __add__@21
        // __add__@21
        // hex@16273
        // __add__@21
        // __add__@21
        // __add__@21
        if (hxsl.$CacheFile2.DEBUG) {
          // __add__@21
          // println@454
          println("[CacheFile2] " + "Can't instance shader " + name + "(" + hex(constBits, null) + "): " + e.__exceptionStack());
        }
        sl = null;
        break;
      }
      throw ssd.instanceCache.get(constBits)
      sl = new hxsl.ShaderList@433(s, sl);
    }
    return sl;
  }

  function resolveShader(_: <none>): hxsl.Shader {
    // endsWith@16270
    if (endsWith(name, ".shgraph")) {
      try {
        // load@11797
        // toPrefab@11790
        var shgraph = hxd.res.$Loader.currentInstance.load(name).toPrefab().reloadedVersion();
      }
      // caught@2493
      // isOfType@387
      if (isOfType(caught([missing expr]).__exceptionMessage(), hxd.fs.$NotFound)) {
        shgraph = null;
      } else {
        throw [missing expr]
      }
      if (shgraph == null) {
        return null;
      }
      // makeShaderInstance@25442
      return shgraph.makeShaderInstance();
    }
    // resolveClass@16335
    var cl = resolveClass(name);
    if (cl == null) {
      return null;
    }
    // createEmptyInstance@16346
    var shader = createEmptyInstance(cl);
    // initialize@3342
    shader.initialize();
    return shader;
  }
}

class hxsl.CacheFile2 extends hxsl.Cache {
  var file: <none>;
  var outFile: <none>;
  var allowSave: Bool;
  var isLoading: Bool;
  var isDirty: Bool;
  var runtimesDefault: hl.types.ArrayObj;
  var runtimesBatch: hl.types.ArrayObj;
  var runtimesCompute: hl.types.ArrayObj;
  var linkers: hl.types.ArrayObj;
  var batchers: hl.types.ArrayObj;
  var rtMutex: other;
  static var DEBUG: Bool;
  static var LOAD_TIME: Float;
  static var VERSION: Int;

  static function __constructor__(file: hxsl.CacheFile2, allowSave: <none>, outFile: Bool, _: <none>) {
    // alloc_array@333
    // <none>@334
    this.batchers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.linkers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.runtimesCompute = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.runtimesBatch = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.runtimesDefault = <none>(alloc_array([missing expr], 0));
    this.isDirty = false;
    this.isLoading = false;
    // __constructor__@3589
    __constructor__(this);
    this.file = file;
    if (outFile != null) {
    }
    this.outFile = file;
    this.allowSave = allowSave;
    this.rtMutex = _hx_new();
    // load@16591
    this.load();
  }

  static function loadFile(loader: hxsl.CacheFile2Loader, file: <none>): Bool {
    // exists@407
    if (!exists(file)) {
      return false;
    }
    var f = new haxe.io.BytesInput@10629([missing expr], null, null);
    var magic = if (f.totlen > f.pos) {
      // readLine@14342
      f.readLine();
    } else {
      "";
    };
    // itos@24
    // __alloc__@16
    // __add__@21
    // startsWith@15800
    if (!startsWith(magic, "CF2-" + hxsl.$CacheFile2.VERSION)) {
      // close@14336
      f.close();
      return false;
    }
    while (true) {
      if (f.totlen > f.pos) {
        // readLine@14342
        var line = f.readLine();
      }
      line = "";
      if (line.length == 0) {
        break;
      }
      // split@7
      var lkinfo = line.split(";");
      if (2 > lkinfo.length) {
        continue;
      }
      if (lkinfo.length <= 0) {
        var name = null;
      }
      name = lkinfo.array[0];
      if (lkinfo.length <= 1) {
      }
      // run@15982
      var vars = run(lkinfo.array[1]);
      // push@64
    }
    while (true) {
      if (f.totlen > f.pos) {
        // readLine@14342
        line = f.readLine();
      }
      line = "";
      if (line.length == 0) {
        break;
      }
      // split@7
      var bcinfo = line.split(";");
      if (3 > bcinfo.length) {
        continue;
      }
      if (bcinfo.length <= 0) {
        name = null;
      }
      name = bcinfo.array[0];
      if (bcinfo.length <= 1) {
        var sign = null;
      }
      sign = bcinfo.array[1];
      // alloc_array@333
      // <none>@334
      var forced = <none>(alloc_array([missing expr], 0));
      if (bcinfo.length <= 2) {
      }
      // split@7
      while (bcinfo.array[2].split(":").length > 0) {
        if (bcinfo.array[2].split(":").length <= 0) {
          var s = null;
        }
        s = bcinfo.array[2].split(":").array[0];
        0++;
        if (s.length == 0) {
          break;
        }
        // split@7
        var v = s.split("=");
        if (v.length <= 0) {
        }
        if (v.length <= 1) {
        }
        // split@7
        // push@64
      }
      if (forced.length == 0) {
        var params = null;
      }
      params = new hxsl.BatchInstanceParams@2307(forced);
      // set@533
      loader.bcMap.set(name, {params: params, sign: sign});
    }
    var mode = [unknown enum variant];
    while (true) {
      if (f.totlen > f.pos) {
        // readLine@14342
        line = f.readLine();
      }
      line = "";
      if (line.length == 0) {
        switch (mode.constructorIndex) {
          case 0:
            mode = [unknown enum variant];
            continue;
            mode = [unknown enum variant];
            continue;
        }
        break;
      }
      // alloc_array@333
      // <none>@334
      var sl = <none>(alloc_array([missing expr], 0));
      // split@7
      var parts = line.split(";");
      if (parts.length <= 0) {
        sign = null;
      }
      sign = parts.array[0];
      if (parts.length <= 1) {
      }
      // split@7
      var slinfos = parts.array[1].split(":");
      while (slinfos.length > 0) {
        if (slinfos.length <= 0) {
          var part = null;
        }
        part = slinfos.array[0];
        0++;
        // split@7
        var slinfo = part.split(",");
        if (3 > slinfo.length) {
          continue;
        }
        if (slinfo.length <= 0) {
          name = null;
        }
        name = slinfo.array[0];
        if (slinfo.length <= 1) {
        }
        // parseInt@389
        var priority = parseInt(slinfo.array[1]);
        if (slinfo.length <= 2) {
        }
        // parseInt@389
        var constBits = parseInt(slinfo.array[2]);
        // push@64
      }
      if (sl.length != 0) {
        switch (mode.constructorIndex) {
          case 0:
            // push@64
          case 1:
            // push@64
          case 2:
            // push@64
        }
      }
    }
    while (true) {
      if (f.totlen > f.pos) {
        // readLine@14342
        line = f.readLine();
      }
      line = "";
      if (line.length == 0) {
        break;
      }
      // split@7
      var bfinfo = line.split(";");
      if (2 > bfinfo.length) {
        continue;
      }
      if (bfinfo.length <= 0) {
      }
      // parseInt@389
      var uid = parseInt(bfinfo.array[0]);
      // alloc_array@333
      // <none>@334
      var inputs = <none>(alloc_array([missing expr], 0));
      if (bfinfo.length <= 1) {
      }
      // split@7
      var inputInfos = bfinfo.array[1].split(":");
      while (inputInfos.length > 0) {
        if (inputInfos.length <= 0) {
          part = null;
        }
        part = inputInfos.array[0];
        0++;
        // split@7
        var iinfo = part.split(",");
        if (3 > iinfo.length) {
          continue;
        }
        if (iinfo.length <= 0) {
          name = null;
        }
        name = iinfo.array[0];
        if (iinfo.length <= 1) {
        }
        // parseInt@389
        var type = parseInt(iinfo.array[1]);
        if (iinfo.length <= 2) {
        }
        // parseInt@389
        var precision = parseInt(iinfo.array[2]);
        // push@64
      }
      // make@2726
      var format = make(inputs);
      // set@2579
      loader.bfMap.set(uid, format);
    }
    // close@14336
    f.close();
    return true;
  }

  function set_isDirty(_: Bool): Bool {
    if (this.isLoading) {
      return this.isDirty;
    }
    if (this.allowSave) {
      if (!this.isDirty) {
        if (b) {
          // closure : saveIfModified@16592
          // delay@2867
        }
      }
    }
    this.isDirty = b;
    return b;
  }

  function createLinkShader(vars: <none>, vertexOutputName: hl.types.ArrayObj, _: <none>): hxsl.SharedShader {
    // createLinkShader@3573
    var shader = this.createLinkShader(key, vars, vertexOutputName);
    var name = shader.data.name;
    // copy@78
    // push@64
    return shader;
  }

  function createBatchShader(shaders: hxsl.RuntimeShader, params: hxsl.ShaderList, _: hxsl.BatchInstanceParams): other {
    // createBatchShader@3582
    var b = this.createBatchShader(rt, shaders, params);
    var name = b.shader.data.name;
    // push@64
    return b;
  }

  function compileRuntimeShader(mode: hxsl.ShaderList, _: other): hxsl.RuntimeShader {
    // compileRuntimeShader@3575
    var rt = this.compileRuntimeShader(shaders, mode);
    if (!this.isLoading) {
      // enumConstructor@16378
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // alloc_array@333
      // <none>@334
      while (rt.spec.instances.length > 0) {
        if (rt.spec.instances.length <= 0) {
          var inst = null;
        }
        inst = rt.spec.instances.array[0];
        0++;
        // push@64
      }
      // join@61
      // __add__@21
      if (hxsl.$CacheFile2.DEBUG) {
        // __add__@21
        // println@454
        println("[CacheFile2] " + "Compiled runtime shader (" + enumConstructor(mode) + "): " + rt.spec.signature + ":" + <none>(alloc_array([missing expr], 0)).join(":"));
      }
    }
    var acquired = false;
    if (this.isLoading) {
      // mutex_acquire@19305
      mutex_acquire(this.rtMutex);
      acquired = true;
    }
    switch (mode.constructorIndex) {
      case 0:
        // push@64
      case 1:
        // push@64
      case 2:
        // push@64
    }
    // set_isDirty@16586
    if (acquired) {
      // mutex_release@19306
      mutex_release(this.rtMutex);
    }
    return rt;
  }

  function log(_: <none>) {
    if (hxsl.$CacheFile2.DEBUG) {
      // __add__@21
      // println@454
      println("[CacheFile2] " + str);
    }
  }

  function load() {
    this.isLoading = true;
    var tLoadStart = sys_time();
    var loader = new hxsl.CacheFile2Loader@3397(this);
    // loadFile@16595
    if (this.outFile != this.file) {
      try {
        // loadFile@16595
      }
    }
    // closure capture
    <construct0>().0 = tLoadStart;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@36838
    // run@16597
    loader.run((_: other) -> {
      var tLoadEnd = sys_time();
      var dt = tLoadEnd - reg0.0;
      hxsl.$CacheFile2.LOAD_TIME = dt;
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // fmt@18094
      // ftos@618
      // __alloc__@16
      // __add__@21
      // __add__@21
      if (hxsl.$CacheFile2.DEBUG) {
        // __add__@21
        // println@454
        println("[CacheFile2] " + "" + reg0.1.runtimesDefault.length + reg0.1.runtimesBatch.length + " shaders loaded in " + __alloc__(ftos(fmt(dt), reg0.1.runtimesDefault.length + reg0.1.runtimesBatch.length), reg0.1.runtimesDefault.length + reg0.1.runtimesBatch.length) + "s");
      }
      reg0.1.isLoading = false;
    });
  }

  function saveIfModified() {
    if (this.isDirty) {
      // set_isDirty@16586
      // _save@16594
      this._save();
    }
  }

  function dump(withCode: <none>, _: other) {
    withCode = if (withCode == null) {
      false;
    } else {
      withCode;
    };
    // closure : <none>@36839
    var addChild = (parent: other, name: <none>) -> {
      while (parent.children.length > 0) {
        if (parent.children.length <= 0) {
          var child = null;
        }
        child = parent.children.array[0];
        0++;
        if (child.name == name) {
          child.count++;
          child.count = child.count;
          return child;
        }
      }
      // alloc_array@333
      // <none>@334
      child = {children: <none>(alloc_array([missing expr], 0)), count: 1, name: name};
      // push@64
      return child;
    };
    // alloc_array@333
    // <none>@334
    var root = {children: <none>(alloc_array([missing expr], 0)), count: 1, name: "shaders"};
    var stats = new haxe.ds.StringMap@137();
    var duplicates = new haxe.ds.StringMap@137();
    var variants = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    var allShaders = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var codedump = <none>(alloc_array([missing expr], 0));
    var printer = new hxsl.Printer@31346(null);
    // closure capture
    <construct0>().0 = withCode;
    // closure capture
    <construct0>().1 = addChild;
    // closure capture
    <construct0>().2 = root;
    // closure capture
    <construct0>().3 = stats;
    // closure capture
    <construct0>().4 = duplicates;
    // closure capture
    <construct0>().5 = variants;
    // closure capture
    <construct0>().6 = allShaders;
    // closure capture
    <construct0>().7 = codedump;
    // closure capture
    <construct0>().8 = printer;
    // closure : <none>@36853
    var collect = (label: other, list: <none>, _: hl.types.ArrayObj) -> {
      if (label.0) {
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // push@64
      }
      while (reg2.length > 0) {
        if (reg2.length <= 0) {
          var rt = null;
        }
        rt = reg2.array[0];
        0++;
        var n = label.2;
        // alloc_array@333
        // <none>@334
        var instNames = <none>(alloc_array([missing expr], 0));
        var count = rt.spec.instances.length;
        while (count > 0) {
          var i = 0;
          i++;
          if (rt.spec.instances.length <= reg22 - i - 1) {
            var inst = null;
          }
          inst = rt.spec.instances.array[reg22 - i - 1];
          var baseName = inst.shader.data.name;
          // indexOf@5
          if (baseName.indexOf("shaderLinker", null) == 0) {
            continue;
          }
          // exists@534
          if (!label.5.exists(baseName)) {
            // set@533
            label.5.set(baseName, new haxe.ds.IntMap@344());
          }
          // get@532
          // set@2579
          label.5.get(baseName).set(inst.bits, true);
          if (inst.bits != 0) {
            // __add__@21
            // itos@24
            // __alloc__@16
            // __add__@21
            var name = baseName + ":" + inst.bits;
          }
          name = baseName;
          // exists@534
          if (label.3.exists(name)) {
            // get@532
            var s = label.3.get(name);
            s.count++;
            s.count = s.count;
          }
          // set@533
          label.3.set(name, {count: 1, name: name});
          n = label.1(n, name);
          // push@64
        }
        if (instNames.length > 0) {
          // push@64
          var counts = new haxe.ds.StringMap@137();
          while (instNames.length > 0) {
            if (instNames.length <= 0) {
              n = null;
            }
            n = instNames.array[0];
            0++;
            // exists@534
            if (counts.exists(n)) {
              // get@532
            }
            // set@533
            counts.set(n, 0 + 1);
          }
          if (counts == null) {
          }
          if (counts. == null) {
            counts. = counts;
          }
          while (reg41.keys().hasNext()) {
            n = reg41.keys().next();
            var c = counts.get(n);
            if (c > 1) {
              // exists@534
              if (label.4.exists(n)) {
                // get@532
              }
              // set@533
              label.4.set(n, 0 + 1);
            }
          }
        }
        if (label.0) {
          // rpad@16272
          // push@64
          // push@64
          while (rt.spec.instances.length > 0) {
            if (rt.spec.instances.length <= 0) {
              inst = null;
            }
            inst = rt.spec.instances.array[0];
            0++;
            // __add__@21
            // __add__@21
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            // push@64
          }
          if (rt.vertex != null) {
            if (rt.vertex.data != null) {
              // push@64
              // shaderString@36841
              // push@64
              // push@64
            }
          }
          if (rt.fragment != null) {
            if (rt.fragment.data != null) {
              // push@64
              // shaderString@36841
              // push@64
              // push@64
            }
          }
          // push@64
        }
      }
    };
    collect("Default", this.runtimesDefault);
    collect("Batch", this.runtimesBatch);
    collect("Compute", this.runtimesCompute);
    // alloc_array@333
    // <none>@334
    var out = <none>(alloc_array([missing expr], 0));
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    if (stats == null) {
    } else {
      if (stats. == null) {
        stats. = stats;
      }
    }
    while (reg26.keys().hasNext()) {
      var k = reg26.keys().next();
      var v = stats.get(k);
      // push@64
    }
    var statLines = <none>(alloc_array([missing expr], 0));
    // closure : <none>@36854
    if ((s1: other, s2: other) -> {
      // dyn_compare@16406
      return dyn_compare(s2.count, s1.count);
    } == null) {
    } else {
      // closure : <none>@17591
    }
    // sort@68
    statLines.sort((s1: other, s2: other) -> {
      // dyn_compare@16406
      return dyn_compare(s2.count, s1.count);
    }.<none>);
    while (statLines.length > 0) {
      if (statLines.length <= 0) {
        var s = null;
      }
      s = statLines.array[0];
      0++;
      // string@388
      // rpad@16272
      // __add__@21
      // __add__@21
      // push@64
    }
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    if (duplicates == null) {
    } else {
      if (duplicates. == null) {
        duplicates. = duplicates;
      }
    }
    while (reg26.keys().hasNext()) {
      k = reg26.keys().next();
      v = duplicates.get(k);
      // push@64
    }
    var dupLines = <none>(alloc_array([missing expr], 0));
    // closure : <none>@36855
    if ((a: other, b: other) -> {
      // dyn_compare@16406
      return dyn_compare(b.count, a.count);
    } == null) {
    } else {
      // closure : <none>@17591
    }
    // sort@68
    dupLines.sort((a: other, b: other) -> {
      // dyn_compare@16406
      return dyn_compare(b.count, a.count);
    }.<none>);
    if (dupLines.length == 0) {
      // push@64
    } else {
      while (dupLines.length > 0) {
        if (dupLines.length <= 0) {
          var d = null;
        }
        d = dupLines.array[0];
        0++;
        // string@388
        // rpad@16272
        // __add__@21
        // __add__@21
        // push@64
      }
    }
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    var variantLines = <none>(alloc_array([missing expr], 0));
    if (variants == null) {
    } else {
      if (variants. == null) {
        variants. = variants;
      }
    }
    while (reg26.keys().hasNext()) {
      v = variants.get(reg26.keys().next());
      k = reg26.keys().next();
      // alloc_bytes@14396
      // allocI32@53
      // keys@2583
      var b = v.keys();
      while (b.hasNext()) {
        b = b.next();
        // push@302
      }
      // push@64
    }
    // alloc_array@333
    // <none>@334
    while (variantLines.length > 0) {
      if (variantLines.length <= 0) {
      }
      0++;
      if (variantLines.array[0].bits.length > 1) {
        // push@64
      }
    }
    variantLines = <none>(alloc_array([missing expr], 0));
    // closure : <none>@36856
    if ((a: other, b: other) -> {
      // dyn_compare@16406
      return dyn_compare(b.bits.length, a.bits.length);
    } == null) {
    } else {
      // closure : <none>@36857
    }
    // sort@68
    variantLines.sort((a: other, b: other) -> {
      // dyn_compare@16406
      return dyn_compare(b.bits.length, a.bits.length);
    }.<none>);
    if (variantLines.length == 0) {
      // push@64
    } else {
      while (variantLines.length > 0) {
        if (variantLines.length <= 0) {
          v = null;
        }
        v = variantLines.array[0];
        0++;
        // closure : dyn_compare@16406
        if ([Unresolved closure function] == null) {
        }
        // closure : <none>@31257
        // sort@307
        v.bits.sort([Unresolved closure function].<none>);
        // push@64
        while (v.bits.length > 0) {
          if (v.bits.length <= 0) {
            b = 0;
          }
          b = v.bits.bytes[0 << 2];
          0++;
          // itos@24
          // __alloc__@16
          // __add__@21
          // push@64
        }
      }
    }
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var dumpRec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = out;
    // closure capture
    <construct0>().1 = dumpRec;
    // closure : <none>@36858
    if (dumpRec.length <= 0) {
      // __expand@84
      dumpRec.__expand(0);
    }
    dumpRec.array[0] = (node: other, indent: other, _: <none>) -> {
      // __add__@21
      // push@64
      while (indent.children.length > 0) {
        if (indent.children.length <= 0) {
          var child = null;
        }
        child = indent.children.array[0];
        0++;
        if (node.1.length <= 0) {
        }
        // __add__@21
        node.1.array[0](child, reg2 + "    ");
      }
    };
    while (root.children.length > 0) {
      if (root.children.length <= 0) {
        var child = null;
      }
      child = root.children.array[0];
      0++;
      if (dumpRec.length <= 0) {
      }
      dumpRec.array[0](child, "");
    }
    // push@64
    if (withCode) {
      // push@64
      // push@64
      // join@61
      // push@64
    }
    // join@61
    // saveContent@15991
    saveContent(path, out.join("
"));
  }

  function _save() {
    var out = new haxe.io.BytesOutput@6880();
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // writeString@476
    out.writeString("CF2-" + hxsl.$CacheFile2.VERSION + "
", [unknown enum variant]);
    // closure : <none>@36859
    if ((l1: other, l2: other) -> {
      // dyn_compare@16406
      return dyn_compare(l1.name, l2.name);
    } == null) {
    } else {
      // closure : <none>@36860
    }
    // sort@68
    this.linkers.sort((l1: other, l2: other) -> {
      // dyn_compare@16406
      return dyn_compare(l1.name, l2.name);
    }.<none>);
    while (this.linkers.length > 0) {
      if (this.linkers.length <= 0) {
        var lk = null;
      }
      lk = this.linkers.array[0];
      0++;
      var serializer = new haxe.Serializer@10563();
      serializer.useCache = true;
      serializer.useEnumIndex = true;
      // serialize@16328
      serializer.serialize(lk.vars);
      // __add__@21
      // __add__@21
      // toString@16324
      // __add__@21
      // __add__@21
      // writeString@476
      out.writeString("" + lk.name + ";" + serializer.toString() + "
", null);
    }
    // writeString@476
    out.writeString("
", null);
    // closure : <none>@36861
    if ((b1: other, b2: other) -> {
      // dyn_compare@16406
      return dyn_compare(b1.name, b2.name);
    } == null) {
    } else {
      // closure : <none>@36862
    }
    // sort@68
    this.batchers.sort((b1: other, b2: other) -> {
      // dyn_compare@16406
      return dyn_compare(b1.name, b2.name);
    }.<none>);
    while (this.batchers.length > 0) {
      if (this.batchers.length <= 0) {
        var bc = null;
      }
      bc = this.batchers.array[0];
      0++;
      var name = bc.name;
      var slsign = bc.rt.spec.signature;
      if (bc.params == null) {
        // alloc_array@333
        // <none>@334
        var params = <none>(alloc_array([missing expr], 0));
        break;
      }
      // alloc_array@333
      // <none>@334
      params = <none>(alloc_array([missing expr], 0));
      while (bc.params.forcedPerInstance.length > 0) {
        if (bc.params.forcedPerInstance.length <= 0) {
          var s = null;
        }
        s = bc.params.forcedPerInstance.array[0];
        0++;
        // __add__@21
        // join@61
        // __add__@21
        // push@64
      }
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // join@61
      // __add__@21
      // __add__@21
      // writeString@476
      out.writeString("" + name + ";" + slsign + ";" + params.join(":") + "
", null);
    }
    // writeString@476
    out.writeString("
", null);
    // closure : <none>@36863
    if ((rt1: hxsl.RuntimeShader, rt2: hxsl.RuntimeShader) -> {
      // dyn_compare@16406
      return dyn_compare(rt1.spec.signature, rt2.spec.signature);
    } == null) {
    } else {
      // closure : <none>@36864
    }
    // sort@68
    this.runtimesDefault.sort((rt1: hxsl.RuntimeShader, rt2: hxsl.RuntimeShader) -> {
      // dyn_compare@16406
      return dyn_compare(rt1.spec.signature, rt2.spec.signature);
    }.<none>);
    // closure : <none>@36865
    if ((rt1: hxsl.RuntimeShader, rt2: hxsl.RuntimeShader) -> {
      // dyn_compare@16406
      return dyn_compare(rt1.spec.signature, rt2.spec.signature);
    } == null) {
    } else {
      // closure : <none>@36864
    }
    // sort@68
    this.runtimesBatch.sort((rt1: hxsl.RuntimeShader, rt2: hxsl.RuntimeShader) -> {
      // dyn_compare@16406
      return dyn_compare(rt1.spec.signature, rt2.spec.signature);
    }.<none>);
    // closure : <none>@36866
    if ((rt1: hxsl.RuntimeShader, rt2: hxsl.RuntimeShader) -> {
      // dyn_compare@16406
      return dyn_compare(rt1.spec.signature, rt2.spec.signature);
    } == null) {
    } else {
      // closure : <none>@36864
    }
    // sort@68
    this.runtimesCompute.sort((rt1: hxsl.RuntimeShader, rt2: hxsl.RuntimeShader) -> {
      // dyn_compare@16406
      return dyn_compare(rt1.spec.signature, rt2.spec.signature);
    }.<none>);
    var formatRemap = new haxe.ds.IntMap@344();
    // closure : <none>@36867
    var collectRemapConstBits = formatRemap.<none>;
    // closure capture
    <construct0>().0 = out;
    // closure capture
    <construct0>().1 = collectRemapConstBits;
    // closure : <none>@36868
    var writeRtArr = (rtArr: other, _: hl.types.ArrayObj) -> {
      while (reg1.length > 0) {
        if (reg1.length <= 0) {
          var rt = null;
        }
        rt = reg1.array[0];
        0++;
        if (rt.spec.instances.length == 0) {
          continue;
        }
        // __add__@21
        // writeString@476
        rtArr.0.writeString(rt.spec.signature + ";", null);
        while (rt.spec.instances.length > 0) {
          if (rt.spec.instances.length <= 0) {
            var inst = null;
          }
          inst = rt.spec.instances.array[0];
          0++;
          var name = inst.shader.data.name;
          var priority = inst.index;
          var constBits = inst.bits;
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // writeString@476
          rtArr.0.writeString("" + name + "," + priority + "," + constBits + ":", null);
        }
        // writeString@476
        rtArr.0.writeString("
", null);
      }
      // writeString@476
      rtArr.0.writeString("
", null);
    };
    writeRtArr(this.runtimesDefault);
    writeRtArr(this.runtimesBatch);
    writeRtArr(this.runtimesCompute);
    // alloc_array@333
    // <none>@334
    if (formatRemap == null) {
    } else {
      if (formatRemap. == null) {
        formatRemap. = formatRemap;
      }
    }
    while (reg45.keys().hasNext()) {
      var v = formatRemap.get(reg45.keys().next());
      var uid = reg45.keys().next();
      // alloc_array@333
      // <none>@334
      var i = new haxe.iterators.ArrayIterator@8845(v.inputs);
      while (i.hasNext()) {
        i = i.next();
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // push@64
      }
      // join@61
      // push@64
    }
    var formats = <none>(alloc_array([missing expr], 0));
    // closure : <none>@36869
    if ((f1: other, f2: other) -> {
      // dyn_compare@16406
      return dyn_compare(f1.format, f2.format);
    } == null) {
    } else {
      // closure : <none>@36870
    }
    // sort@68
    formats.sort((f1: other, f2: other) -> {
      // dyn_compare@16406
      return dyn_compare(f1.format, f2.format);
    }.<none>);
    while (formats.length > 0) {
      if (formats.length <= 0) {
        var f = null;
      }
      f = formats.array[0];
      0++;
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // writeString@476
      out.writeString("" + f.uid + ";" + f.format + "
", null);
    }
    // writeString@476
    out.writeString("
", null);
    // getBytes@16676
    // saveBytes@15995
    saveBytes(this.outFile, out.getBytes());
    if (hxsl.$CacheFile2.DEBUG) {
      // __add__@21
      // __add__@21
      // println@454
      println("[CacheFile2] " + "Cache file saved to " + this.outFile);
    }
  }
}

static function <none>(_: other) {
  var engine = h3d.$Engine.CURRENT;
  if (engine != null) {
  }
  if (null == null) {
    return;
  }
  if (reg0.0.length <= 0) {
  }
  // stop@2832
  reg0.0.array[0].stop();
  // runOnEngineReady@16598
  reg0.1.runOnEngineReady();
}

static function <none>(e: hxsl.CacheFile2Loader, _: haxe.Exception) {
  e.linkDone = true;
}

static function <none>(_: other) {
  var tLoadEnd = sys_time();
  var dt = tLoadEnd - reg0.0;
  hxsl.$CacheFile2.LOAD_TIME = dt;
  // itos@24
  // __alloc__@16
  // __add__@21
  // __add__@21
  // fmt@18094
  // ftos@618
  // __alloc__@16
  // __add__@21
  // __add__@21
  if (hxsl.$CacheFile2.DEBUG) {
    // __add__@21
    // println@454
    println("[CacheFile2] " + "" + reg0.1.runtimesDefault.length + reg0.1.runtimesBatch.length + " shaders loaded in " + __alloc__(ftos(fmt(dt), reg0.1.runtimesDefault.length + reg0.1.runtimesBatch.length), reg0.1.runtimesDefault.length + reg0.1.runtimesBatch.length) + "s");
  }
  reg0.1.isLoading = false;
}

static function <none>(parent: other, name: <none>): other {
  while (parent.children.length > 0) {
    if (parent.children.length <= 0) {
      var child = null;
    }
    child = parent.children.array[0];
    0++;
    if (child.name == name) {
      child.count++;
      child.count = child.count;
      return child;
    }
  }
  // alloc_array@333
  // <none>@334
  child = {children: <none>(alloc_array([missing expr], 0)), count: 1, name: name};
  // push@64
  return child;
}

static function <none>(label: other, list: <none>, _: hl.types.ArrayObj) {
  if (label.0) {
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // push@64
  }
  while (reg2.length > 0) {
    if (reg2.length <= 0) {
      var rt = null;
    }
    rt = reg2.array[0];
    0++;
    var n = label.2;
    // alloc_array@333
    // <none>@334
    var instNames = <none>(alloc_array([missing expr], 0));
    var count = rt.spec.instances.length;
    while (count > 0) {
      var i = 0;
      i++;
      if (rt.spec.instances.length <= reg22 - i - 1) {
        var inst = null;
      }
      inst = rt.spec.instances.array[reg22 - i - 1];
      var baseName = inst.shader.data.name;
      // indexOf@5
      if (baseName.indexOf("shaderLinker", null) == 0) {
        continue;
      }
      // exists@534
      if (!label.5.exists(baseName)) {
        // set@533
        label.5.set(baseName, new haxe.ds.IntMap@344());
      }
      // get@532
      // set@2579
      label.5.get(baseName).set(inst.bits, true);
      if (inst.bits != 0) {
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        var name = baseName + ":" + inst.bits;
      }
      name = baseName;
      // exists@534
      if (label.3.exists(name)) {
        // get@532
        var s = label.3.get(name);
        s.count++;
        s.count = s.count;
      }
      // set@533
      label.3.set(name, {count: 1, name: name});
      n = label.1(n, name);
      // push@64
    }
    if (instNames.length > 0) {
      // push@64
      var counts = new haxe.ds.StringMap@137();
      while (instNames.length > 0) {
        if (instNames.length <= 0) {
          n = null;
        }
        n = instNames.array[0];
        0++;
        // exists@534
        if (counts.exists(n)) {
          // get@532
        }
        // set@533
        counts.set(n, 0 + 1);
      }
      if (counts == null) {
      }
      if (counts. == null) {
        counts. = counts;
      }
      while (reg41.keys().hasNext()) {
        n = reg41.keys().next();
        var c = counts.get(n);
        if (c > 1) {
          // exists@534
          if (label.4.exists(n)) {
            // get@532
          }
          // set@533
          label.4.set(n, 0 + 1);
        }
      }
    }
    if (label.0) {
      // rpad@16272
      // push@64
      // push@64
      while (rt.spec.instances.length > 0) {
        if (rt.spec.instances.length <= 0) {
          inst = null;
        }
        inst = rt.spec.instances.array[0];
        0++;
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // push@64
      }
      if (rt.vertex != null) {
        if (rt.vertex.data != null) {
          // push@64
          // shaderString@36841
          // push@64
          // push@64
        }
      }
      if (rt.fragment != null) {
        if (rt.fragment.data != null) {
          // push@64
          // shaderString@36841
          // push@64
          // push@64
        }
      }
      // push@64
    }
  }
}

static function <none>(s1: other, s2: other): Int {
  // dyn_compare@16406
  return dyn_compare(s2.count, s1.count);
}

static function <none>(a: other, b: other): Int {
  // dyn_compare@16406
  return dyn_compare(b.count, a.count);
}

static function <none>(a: other, b: other): Int {
  // dyn_compare@16406
  return dyn_compare(b.bits.length, a.bits.length);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(node: other, indent: other, _: <none>) {
  // __add__@21
  // push@64
  while (indent.children.length > 0) {
    if (indent.children.length <= 0) {
      var child = null;
    }
    child = indent.children.array[0];
    0++;
    if (node.1.length <= 0) {
    }
    // __add__@21
    node.1.array[0](child, reg2 + "    ");
  }
}

static function <none>(l1: other, l2: other): Int {
  // dyn_compare@16406
  return dyn_compare(l1.name, l2.name);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(b1: other, b2: other): Int {
  // dyn_compare@16406
  return dyn_compare(b1.name, b2.name);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(rt1: hxsl.RuntimeShader, rt2: hxsl.RuntimeShader): Int {
  // dyn_compare@16406
  return dyn_compare(rt1.spec.signature, rt2.spec.signature);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(rt1: hxsl.RuntimeShader, rt2: hxsl.RuntimeShader): Int {
  // dyn_compare@16406
  return dyn_compare(rt1.spec.signature, rt2.spec.signature);
}

static function <none>(rt1: hxsl.RuntimeShader, rt2: hxsl.RuntimeShader): Int {
  // dyn_compare@16406
  return dyn_compare(rt1.spec.signature, rt2.spec.signature);
}

static function <none>(ssd: haxe.ds.IntMap, constBits: hxsl.SharedShader, _: Int): Int {
  var c = constBits.consts;
  while (c != null) {
    if (c.v.type.constructorIndex == 16) {
      var bits = reg2 >> c.pos && 1 << c.bits - 1;
      // fromID@2725
      var fmt = fromID(bits);
      // set@2579
      ssd.set(bits, fmt);
    }
    c = c.next;
  }
  return reg2;
}

static function <none>(rtArr: other, _: hl.types.ArrayObj) {
  while (reg1.length > 0) {
    if (reg1.length <= 0) {
      var rt = null;
    }
    rt = reg1.array[0];
    0++;
    if (rt.spec.instances.length == 0) {
      continue;
    }
    // __add__@21
    // writeString@476
    rtArr.0.writeString(rt.spec.signature + ";", null);
    while (rt.spec.instances.length > 0) {
      if (rt.spec.instances.length <= 0) {
        var inst = null;
      }
      inst = rt.spec.instances.array[0];
      0++;
      var name = inst.shader.data.name;
      var priority = inst.index;
      var constBits = inst.bits;
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // writeString@476
      rtArr.0.writeString("" + name + "," + priority + "," + constBits + ":", null);
    }
    // writeString@476
    rtArr.0.writeString("
", null);
  }
  // writeString@476
  rtArr.0.writeString("
", null);
}

static function <none>(f1: other, f2: other): Int {
  // dyn_compare@16406
  return dyn_compare(f1.format, f2.format);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

