// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.debug.$ProfileInfo extends hl.Class {
  var ref: domkit.CompProfileInfo;

  dynamic function __constructor__() {
    this.lastAllocs = 0;
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.debug.ProfileInfo extends ui.Window {
  var lastAllocs: Int;
  var fpsGraph: shiro.debug.FpsGraph;
  var profileLog: ui.comp.FmtText;
  static var ref: domkit.CompProfileInfo;

  static function __constructor__(_: ui.win.debug.ProfileInfo) {
    this.lastAllocs = 0;
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    // init@10236
    this.init();
    this.profileLog = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("profile-info", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("profile-info", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "profileLog"});
    this.profileLog = tmp.obj;
    // isDown@15802
    if (!isDown(17)) {
      this.fpsGraph = new shiro.debug.FpsGraph@10402(this);
      this.fpsGraph.root.posChanged = true;
      this.fpsGraph.root.x = 250 - this.fpsGraph.width;
      this.fpsGraph.root.posChanged = true;
      this.fpsGraph.root.y = 150;
    }
  }

  function onRemove() {
    // onRemove@10245
    this.onRemove();
    if (this.fpsGraph != null) {
      // dispose@14744
      this.fpsGraph.dispose();
    }
    this.fpsGraph = null;
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    if (this.fpsGraph != null) {
      // update@14743
      this.fpsGraph.update(dt);
    }
  }

  function regularUpdate(_: Float) {
    // regularUpdate@10252
    this.regularUpdate(dt);
    // alloc_array@333
    // <none>@334
    var text = <none>(alloc_array([missing expr], 0));
    // get_game@8357
    var engine = this.get_game().engine;
    var gc = stats();
    // stats@2687
    var mem = engine.mem.stats(null);
    var duration = 1000 / engine.realFps;
    // __add__@21
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // string@388
    // __add__@21
    // push@64
    // __add__@21
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // string@388
    // __add__@21
    // push@64
    // __add__@21
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // string@388
    // __add__@21
    // push@64
    // __add__@21
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // string@388
    // __add__@21
    // push@64
    // __add__@21
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // string@388
    // __add__@21
    // push@64
    // __add__@21
    // string@388
    // __add__@21
    // push@64
    // __add__@21
    // get_game@8357
    // getObjectsCount@3894
    // string@388
    // __add__@21
    // push@64
    // __add__@21
    // string@388
    // __add__@21
    // push@64
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // string@388
    // __add__@21
    // push@64
    // __add__@21
    // string@388
    // __add__@21
    // push@64
    // __add__@21
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // string@388
    // __add__@21
    // push@64
    // __add__@21
    // string@388
    // __add__@21
    // push@64
    // __add__@21
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // string@388
    // __add__@21
    // push@64
    // join@61
    // set_text@8414
    this.lastAllocs = gc.allocationCount;
  }
}

