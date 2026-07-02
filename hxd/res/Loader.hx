// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.res.$Loader extends hl.Class {
  var currentInstance: hxd.res.Loader;

  dynamic function __constructor__(_: other) {
    this.fs = fs;
    this.cache = new haxe.ds.StringMap@137();
  }
}

class hxd.res.Loader {
  var fs: other;
  var cache: haxe.ds.StringMap;
  static var currentInstance: hxd.res.Loader;

  static function __constructor__(fs: hxd.res.Loader, _: other) {
    this.fs = fs;
    this.cache = new haxe.ds.StringMap@137();
  }

  function cleanCache() {
    // mutex_acquire@19305
    mutex_acquire(hxd.fs.$Exclusive.e_lock);
    try {
      this.cache = new haxe.ds.StringMap@137();
    }
    // caught@2493
    if (true) {
      // mutex_release@19306
      mutex_release(hxd.fs.$Exclusive.e_lock);
      // thrown@23
      throw thrown(caught([missing expr]))
    }
    throw [missing expr]
    // mutex_release@19306
    mutex_release(hxd.fs.$Exclusive.e_lock);
  }

  function dir(_: <none>): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var r = <none>(alloc_array([missing expr], 0));
    var entries = this.fs.dir(path);
    while (entries.length > 0) {
      if (entries.length <= 0) {
        var e = null;
      }
      e = entries.array[0];
      0++;
      // push@64
    }
    return r;
  }

  function exists(_: <none>): Bool {
    return this.fs.exists(path);
  }

  function load(_: <none>): hxd.res.Any {
    return new hxd.res.Any@1875(this, this.fs.get(path));
  }

  function loadCache(c: <none>, _: hl.Class): hxd.res.Resource {
    // mutex_acquire@19305
    mutex_acquire(hxd.fs.$Exclusive.e_lock);
    try {
      // get@532
      if (this.cache.get(path) == null) {
        hxd.res.$Loader.currentInstance = this;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = this.fs.get(path);
        // <none>@334
        // alloc@626
        // createInstance@16368
        hxd.res.$Loader.currentInstance = hxd.res.$Loader.currentInstance;
        // set@533
        this.cache.set(path, reg10);
      } else {
        // check@14
        if (c.check(createInstance(c, alloc(<none>(alloc_array([missing expr], 1)), true)))) {
        }
        if (null == null) {
          // __add__@21
          // getClass@15771
          // string@388
          // __add__@21
          // __add__@21
          // string@388
          // __add__@21
          // thrown@23
          throw thrown(path + " has been reintrepreted from " + string(getClass(reg23)) + " to " + string(c))
        }
      }
    }
    // caught@2493
    if (true) {
      // mutex_release@19306
      mutex_release(hxd.fs.$Exclusive.e_lock);
      // thrown@23
      throw thrown(caught(thrown(path + " has been reintrepreted from " + string(getClass(reg23)) + " to " + string(c))))
    }
    throw thrown(path + " has been reintrepreted from " + string(getClass(reg23)) + " to " + string(c))
    // mutex_release@19306
    mutex_release(hxd.fs.$Exclusive.e_lock);
    return reg23;
  }

  function delete(_: <none>): Bool {
    // remove@535
    return this.fs.delete(path);
  }

  function dispose() {
    // cleanCache@11794
    this.cleanCache();
  }
}

