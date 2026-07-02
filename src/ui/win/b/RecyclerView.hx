// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.b.$RecyclerView extends hl.Class {
  var ref: domkit.CompRecyclerView;

  dynamic function __constructor__(_: ent.b.Recycler) {
    // __constructor__@23082
    __constructor__(this, r);
  }
}

class ui.win.b.$ScrapsStorageAccess extends hl.Class {

  dynamic function __constructor__(inAllow: st.Storage, outAllow: other, b: other, storageId: ent.b.ProductionBuilding, isOutput: Int, _: Bool) {
    // __constructor__@23104
    __constructor__(this, st, inAllow, outAllow, b, storageId, isOutput);
  }
}

class ui.win.b.RecyclerView extends ui.win.b.ProductionBuildingView {
  static var ref: domkit.CompRecyclerView;

  static function __constructor__(r: ui.win.b.RecyclerView, _: ent.b.Recycler) {
    // __constructor__@23082
    __constructor__(this, r);
  }

  function get_recycler(): ent.b.Recycler {
    return this.building;
  }

  function init() {
    // init@23084
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("recycler-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("recycler-view", null);
    }
  }

  function createInputAccess(): ui.win.b.ProductionStorageAccess {
    var r = this.building;
    // getStorageConfig@26252
    var conf = if (r.getStorageConfig().length <= 0) {
      null;
    } else {
      r.getStorageConfig().array[0];
    };
    return new ui.win.b.ScrapsStorageAccess@18094(conf.s, conf.allowInput, conf.allowOutput, r, 0, false);
  }

  function createOutputAccess(): ui.win.b.ProductionStorageAccess {
    var r = this.building;
    // getStorageConfig@26252
    var conf = if (r.getStorageConfig().length <= 1) {
      null;
    } else {
      r.getStorageConfig().array[1];
    };
    return new ui.win.b.ProductionStorageAccess@14945(conf.s, conf.allowInput, conf.allowOutput, r, 1, true);
  }

  function onTakeAll() {
    // takeAll@21541
    this.building.takeAll();
  }

  function onAddAll() {
    // addScraps@26261
    this.building.addScraps();
  }
}

class ui.win.b.ScrapsStorageAccess extends ui.win.b.ProductionStorageAccess {

  static function __constructor__(st: ui.win.b.ScrapsStorageAccess, inAllow: st.Storage, outAllow: other, b: other, storageId: ent.b.ProductionBuilding, isOutput: Int, _: Bool) {
    // __constructor__@23104
    __constructor__(this, st, inAllow, outAllow, b, storageId, isOutput);
  }

  function getItems(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    this.items = <none>(alloc_array([missing expr], 0));
    while (get_possibleCrafts().length > 0) {
      if (get_possibleCrafts().length <= 0) {
        var c = null;
      }
      c = get_possibleCrafts().array[0];
      0++;
      // getInputItems@20634
      var inputs = getInputItems(c);
      var i = new haxe.iterators.ArrayIterator@8845(inputs);
      while (i.hasNext()) {
        i = i.next();
        // getKind@6667
        // push@64
      }
    }
    return this.items;
  }
}

