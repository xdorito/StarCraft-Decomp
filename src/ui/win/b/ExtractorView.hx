// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.b.$ExtractorView extends hl.Class {
  var ref: domkit.CompExtractorView;

  dynamic function __constructor__(_: ent.b.Extractor) {
    // __constructor__@23082
    __constructor__(this, e);
  }
}

class ui.win.b.$ExtractorAccess extends hl.Class {

  dynamic function __constructor__(inAllow: st.Storage, outAllow: other, b: other, storageId: ent.b.ProductionBuilding, isOutput: Int, _: Bool) {
    // __constructor__@23104
    __constructor__(this, st, inAllow, outAllow, b, storageId, isOutput);
  }
}

class ui.win.b.ExtractorView extends ui.win.b.ProductionBuildingView {
  var capacityInfo: ui.comp.FmtText;
  static var ref: domkit.CompExtractorView;

  static function __constructor__(e: ui.win.b.ExtractorView, _: ent.b.Extractor) {
    // __constructor__@23082
    __constructor__(this, e);
  }

  function get_extractor(): ent.b.Extractor {
    return this.building;
  }

  function init() {
    var e = this.building;
    // check@14
    var de = if (ent.b.$DepositExtractor.check(e)) {
      e;
    } else {
      null;
    };
    if (de != null) {
    }
    this.showOutputCap = false;
    // init@23084
    this.init();
    // getAttribute@5722
    var maxRouteCount = e.getAttribute("DroneRouteCount");
    // check@14
    if (ent.$SpaceBase.check(e.parentState)) {
    }
    // getItem@23130
    // getRoutes@17501
    var routes = null.droneSystem.getRoutes(e, null, e.getItem());
    this.capacityInfo = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("extractor-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("extractor-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "logistics"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "capacity-info";
    new dynobj@10325()["id"] = "capacity-info";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.capacityInfo = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    while (routes.length > 0) {
      if (routes.length <= 0) {
        var r = null;
      }
      r = routes.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = r.item;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // alloc_array@333
      alloc_array([missing expr], 4)[0] = r.from;
      alloc_array([missing expr], 4)[1] = r.to;
      alloc_array([missing expr], 4)[2] = r.item;
      alloc_array([missing expr], 4)[3] = true;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("drone-slot", tmp, alloc(<none>(alloc_array([missing expr], 4)), true), null);
      // closure : rebuild@10243
      tmp.obj.onRouteRemove = this.rebuild;
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // alloc_array@333
    // getItem@23130
    alloc_array([missing expr], 1)[0] = e.getItem();
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = e;
    alloc_array([missing expr], 4)[1] = null;
    // getItem@23130
    alloc_array([missing expr], 4)[2] = e.getItem();
    alloc_array([missing expr], 4)[3] = true;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("drone-slot", tmp, alloc(<none>(alloc_array([missing expr], 4)), true), null);
    if (this.capacityInfo != null) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // ftos@618
      // __alloc__@16
      // __add__@21
      // set_text@8414
    }
    if (de == null) {
      if (this.takeAllBtn != null) {
        if (this.takeAllBtn != null) {
          if (this.takeAllBtn.parent != null) {
            this.takeAllBtn.parent.visible(this.takeAllBtn);
          }
        }
      }
    }
  }

  function createOutputAccess(): ui.win.b.ProductionStorageAccess {
    var e = this.building;
    // check@14
    var de = if (ent.b.$DepositExtractor.check(e)) {
      e;
    } else {
      null;
    };
    var access = if (de != null) {
      // getStorageConfig@23156
      var conf = if (de.getStorageConfig().length <= 0) {
        null;
      } else {
        de.getStorageConfig().array[0];
      };
      new ui.win.b.ExtractorAccess@14965(conf.s, conf.allowInput, conf.allowOutput, e, 0, true);
    } else {
      new ui.win.b.ExtractorAccess@14965(null, null, null, e, 0, true);
    };
    return access;
  }

  function onTakeAll() {
    // check@14
    var de = if (ent.b.$DepositExtractor.check(this.building)) {
      this.building;
    } else {
      null;
    };
    if (de != null) {
      // takeAll@23172
      de.takeAll();
    }
  }
}

class ui.win.b.ExtractorAccess extends ui.win.b.ProductionStorageAccess {

  static function __constructor__(st: ui.win.b.ExtractorAccess, inAllow: st.Storage, outAllow: other, b: other, storageId: ent.b.ProductionBuilding, isOutput: Int, _: Bool) {
    // __constructor__@23104
    __constructor__(this, st, inAllow, outAllow, b, storageId, isOutput);
  }

  function getItems(): hl.types.ArrayObj {
    var e = this.building;
    // alloc_array@333
    // getItem@23130
    // getKind@6667
    alloc_array([missing expr], 1)[0] = {kind: e.getItem().getKind(), required: 0};
    // <none>@334
    return <none>(alloc_array([missing expr], 1));
  }
}

