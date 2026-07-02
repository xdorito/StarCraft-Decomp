// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.animgraph.$Resource extends hl.Class {
  var CACHE_VERSION: Int;

  dynamic function __constructor__(_: hxd.fs.FileEntry) {
    // __constructor__@4618
    __constructor__(this, entry);
  }
}

class hrt.animgraph.Resource extends hxd.res.Resource {
  var animGraph: hrt.animgraph.AnimGraph;
  var cacheVersion: Int;
  var isWatched: Bool;
  static var CACHE_VERSION: Int;

  static function __constructor__(entry: hrt.animgraph.Resource, _: hxd.fs.FileEntry) {
    // __constructor__@4618
    __constructor__(this, entry);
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
    // closure : <none>@31396
    // watch@4615
    this.watch((_: other) -> {
      if (reg0.1.animGraph != null) {
        try {
          // loadData@20407
          var data = reg0.1.loadData();
        }
        return;
        // reload@4774
        reg0.1.animGraph.reload(data);
      }
      reg0.0();
    });
  }

  function load(): hrt.animgraph.AnimGraph {
    if (this.animGraph != null) {
      if (this.cacheVersion == hrt.animgraph.$Resource.CACHE_VERSION) {
        return this.animGraph;
      }
    }
    // loadData@20407
    var data = this.loadData();
    if ([missing expr]) {
    }
    this.animGraph = null;
    this.cacheVersion = hrt.animgraph.$Resource.CACHE_VERSION;
    // closure : <none>@31397
    return this.animGraph;
  }

  function loadAnim(resolver: h3d.prim.ModelCache, _: Function): hrt.animgraph.AnimGraphInstance {
    // load@20409
    // getAnimation@20412
    return this.load().getAnimation(null, modelCache, resolver);
  }
}

static function <none>(_: other) {
  if (reg0.1.animGraph != null) {
    try {
      // loadData@20407
      var data = reg0.1.loadData();
    }
    return;
    // reload@4774
    reg0.1.animGraph.reload(data);
  }
  reg0.0();
}

static function <none>() {}

