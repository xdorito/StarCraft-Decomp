// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.$Preload extends hl.Class {

  dynamic function __constructor__() {
    this.loadedCount = 0;
    this.totalTime = 0;
    this.log = false;
    this.added = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.todo = <none>(alloc_array([missing expr], 0));
  }
}

class lib.Preload {
  var todo: hl.types.ArrayObj;
  var added: haxe.ds.StringMap;
  var log: Bool;
  var loadEvent: haxe.Event;
  var totalTime: Float;
  var loadedCount: Int;
  var useBatcher: Bool;

  static function __constructor__(_: lib.Preload) {
    this.loadedCount = 0;
    this.totalTime = 0;
    this.log = false;
    this.added = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.todo = <none>(alloc_array([missing expr], 0));
  }

  function run(when: hl.types.ArrayObj, _: other) {
    while (entities.length > 0) {
      if (entities.length <= 0) {
        var e = null;
      }
      e = entities.array[0];
      0++;
      // check@14
      if (ent.$Building.check(e)) {
        var b = e;
      }
      b = null;
      if (b != null) {
        if (b.<field92>()) {
        }
      }
      this.useBatcher = false;
      var arr = e.<field50>(when);
      while (arr.length > 0) {
        if (arr.length <= 0) {
          var v = null;
        }
        v = arr.array[0];
        0++;
        // add@15781
        this.add(v);
      }
    }
    if (this.todo.length != 0) {
    }
    if (this.loadEvent != null) {
      return;
    }
    if (this.log) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // println@454
      println("Starting preload of " + this.todo.length + " resources");
    }
    // closure : preloadSome@15778
    // add@16267
    this.loadEvent = add(this.preloadSome, null);
  }

  function preloadSome() {
    var t0 = sys_time();
    var engine = h3d.$Engine.CURRENT;
    while (this.todo.length > 0) {
      // stats@2687
      var st = engine.mem.stats(null);
      // alloc_array@333
      // <none>@334
      this.todo = <none>(alloc_array([missing expr], 0));
      break;
      // pop@63
      var r = this.todo.pop();
      this.loadedCount++;
      this.loadedCount = this.loadedCount;
      if (this.log) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // __add__@21
        // println@454
        println("  [" + this.loadedCount + "/" + this.loadedCount + this.todo.length + "] " + r.res.entry.<field10>());
      }
      // preload@15779
      this.preload(r);
    }
    this.totalTime = this.totalTime + sys_time() - t0;
    if (this.todo.length == 0) {
      // stop@2832
      this.loadEvent.stop();
      this.loadEvent = null;
      // fmt@18094
      // ftos@618
      // __alloc__@16
      // __add__@21
      // __add__@21
      // println@454
      println("Preload complete in " + __alloc__(ftos(fmt(this.totalTime), this.todo.length), this.todo.length) + "s");
      this.totalTime = 0;
      this.loadedCount = 0;
    }
  }

  function preload(_: other) {
    var r = elt.res;
    // get_extension@3432
    if (r.entry.get_extension() != null) {
      if (r.entry.get_extension().length == 3) {
        // string_compare@2484
      }
    }
    if (string_compare(r.entry.get_extension().bytes, "dds", r.entry.get_extension().length) != 0) {
      if (r.entry.get_extension() != null) {
        if (r.entry.get_extension().length == 3) {
          // string_compare@2484
        }
      }
      if (string_compare(r.entry.get_extension().bytes, "jpg", r.entry.get_extension().length) != 0) {
        if (r.entry.get_extension() != null) {
          if (r.entry.get_extension().length == 3) {
            // string_compare@2484
          }
        }
        if (string_compare(r.entry.get_extension().bytes, "png", r.entry.get_extension().length) != 0) {
          if (r.entry.get_extension() != null) {
            if (r.entry.get_extension().length == 3) {
              // string_compare@2484
            }
          }
        }
      }
    }
    if (string_compare(r.entry.get_extension().bytes, "fbx", r.entry.get_extension().length) != 0) {
      return;
      // toTexture@7802
    } else {
      try {
        // loadModel@13674
        var o = $Game._inst.cache.loadModel(r.<field1>(hxd.res.$Model));
      }
      if (true) {
        o = null;
      } else {
        throw [missing expr]
      }
      if (o == null) {
        return;
      }
      if (!elt.batch) {
        // getMeshes@3905
        while (o.getMeshes(null).length > 0) {
          if (o.getMeshes(null).length <= 0) {
            var m = null;
          }
          m = o.getMeshes(null).array[0];
          0++;
          // check@14
          if (h3d.prim.$HMDModel.check(m.primitive)) {
            var prim = m.primitive;
          }
          prim = null;
          if (prim != null) {
            if (prim.indexes == null) {
              // alloc@4697
              prim.alloc(h3d.$Engine.CURRENT);
            }
          }
        }
      }
    }
  }

  function addPrefab(p: hrt.prefab.Resource, _: hrt.prefab.Prefab) {
    while (p.<field16>().length > 0) {
      if (p.<field16>().length <= 0) {
        var r = null;
      }
      r = p.<field16>().array[0];
      0++;
      try {
        // load@14468
        // add@15781
        this.add(load(r));
      }
      // caught@2493
      // isOfType@387
      if (!isOfType(caught(p.<field16>().array[0]).__exceptionMessage(), hxd.fs.$NotFound)) {
        throw p.<field16>().array[0]
      }
    }
    if (p._children != null) {
    }
    if (hrt.prefab.$Prefab.NULL_CHILDREN != null) {
      if (p._children != null) {
      }
    }
    var c = new haxe.iterators.ArrayIterator@8845(reg19);
    while (c.hasNext()) {
      c = c.next();
      // addPrefab@15780
      this.addPrefab(res, c);
    }
    // isOfType@387
    if (isOfType(p, prefab.$Npc)) {
      // loadPrefab@13681
    }
  }

  function add(_: hxd.res.Resource) {
    var path = r.entry.<field10>();
    // exists@534
    if (this.added.exists(path)) {
      return;
    }
    // set@533
    this.added.set(path, true);
    // get_extension@3432
    if (r.entry.get_extension() != null) {
      if (r.entry.get_extension().length == 2) {
        // string_compare@2484
      }
    }
    if (string_compare(r.entry.get_extension().bytes, "fx", r.entry.get_extension().length) != 0) {
      if (r.entry.get_extension() != null) {
        if (r.entry.get_extension().length == 6) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(r.entry.get_extension().bytes, "prefab", r.entry.get_extension().length) != 0) {
    } else {
      // load@14468
      // toPrefab@11790
      var pr = load(path).toPrefab();
      // addPrefab@15780
      this.addPrefab(pr, pr.reloadedVersion());
      return;
    }
    // push@64
  }
}

