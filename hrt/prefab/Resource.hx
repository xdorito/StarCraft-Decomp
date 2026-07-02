// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.$Resource extends hl.Class {
  var CACHE_VERSION: Int;

  dynamic function make(): hrt.prefab.Resource {
    if (p == null) {
      // thrown@23
      throw thrown("assert")
    }
    var r = new hrt.prefab.Resource@792(null);
    r.prefab = p;
    return r;
  }

  dynamic function __constructor__(_: hxd.fs.FileEntry) {
    this.reloadedVersion = 0;
    // __constructor__@4618
    __constructor__(this, entry);
  }

  dynamic function onPrefabLoaded() {}
}

class hrt.prefab.Resource extends hxd.res.Resource {
  var prefab: hrt.prefab.Prefab;
  var cacheVersion: Int;
  var reloadedVersion: Int;
  var isWatched: Bool;
  static var CACHE_VERSION: Int;

  static function make(p: hrt.prefab.Object3D): hrt.prefab.Resource {
    if (p == null) {
      // thrown@23
      throw thrown("assert")
    }
    var r = new hrt.prefab.Resource@792(null);
    r.prefab = p;
    return r;
  }

  static function __constructor__(entry: hrt.prefab.Resource, _: hxd.fs.FileEntry) {
    this.reloadedVersion = 0;
    // __constructor__@4618
    __constructor__(this, entry);
  }

  static function onPrefabLoaded(p: hrt.prefab.Prefab) {}

  function watch(_: Function) {
    if (this.entry == null) {
      return;
    }
    if (onChanged == null) {
      // watch@4615
      this.watch(null);
      this.isWatched = false;
      return;
    }
    this.isWatched = true;
    // closure capture
    <construct0>().0 = onChanged;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@25152
    // watch@4615
    this.watch((_: other) -> {
      if (reg0.1.prefab != null) {
        try {
          // loadData@4758
          var data = reg0.1.loadData();
        }
        return;
        reg0.1.prefab.shared(data);
        reg0.1.reloadedVersion++;
        reg0.1.reloadedVersion = reg0.1.reloadedVersion;
        hrt.prefab.$Resource.onPrefabLoaded(reg0.1.prefab);
      }
      reg0.0();
    });
  }

  function loadData(): Dynamic {
    // fetchBytes@3416
    // get@351
    var isBSON = if (this.entry.fetchBytes(0, 1).get(0) == 72) {
      true;
    } else {
      false;
    };
    if (isBSON) {
      // read@25153
      return new hxd.fmt.hbson.Reader@16744(this.entry.name(), false).read();
    }
    // doParse@16689
    return new haxe.format.JsonParser@10669([missing expr]).doParse();
  }

  function loadBypassCache(): hrt.prefab.Prefab {
    // loadData@4758
    var data = this.loadData();
    return null;
  }

  function load(): hrt.prefab.Prefab {
    if (this.prefab != null) {
      if (this.cacheVersion == hrt.prefab.$Resource.CACHE_VERSION) {
        return this.prefab;
      }
    }
    this.prefab = this.loadBypassCache();
    this.cacheVersion = hrt.prefab.$Resource.CACHE_VERSION;
    hrt.prefab.$Resource.onPrefabLoaded(this.prefab);
    if (!this.isWatched) {
      // closure : <none>@25156
      // watch@4757
      this.watch(() -> {
      });
    }
    return this.prefab;
  }
}

static function <none>(_: other) {
  if (reg0.1.prefab != null) {
    try {
      // loadData@4758
      var data = reg0.1.loadData();
    }
    return;
    reg0.1.prefab.shared(data);
    reg0.1.reloadedVersion++;
    reg0.1.reloadedVersion = reg0.1.reloadedVersion;
    hrt.prefab.$Resource.onPrefabLoaded(reg0.1.prefab);
  }
  reg0.0();
}

static function <none>() {}

