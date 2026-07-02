// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.b.$FTOilCisternView extends hl.Class {
  var ref: domkit.CompFTOilCisternView;

  dynamic function __constructor__(_: ent.b.FTOilCistern) {
    // alloc_array@333
    // <none>@334
    this.pendings = <none>(alloc_array([missing expr], 0));
    // __constructor__@19740
    __constructor__(this, cis);
  }
}

class ui.win.b.FTOilCisternView extends ui.win.b.BuildingWindow {
  var pendings: hl.types.ArrayObj;
  var tankView: ui.comp.FluidTankView;
  var ftoilItems: hl.types.ArrayObj;
  static var ref: domkit.CompFTOilCisternView;

  static function __constructor__(cis: ui.win.b.FTOilCisternView, _: ent.b.FTOilCistern) {
    // alloc_array@333
    // <none>@334
    this.pendings = <none>(alloc_array([missing expr], 0));
    // __constructor__@19740
    __constructor__(this, cis);
  }

  function get_cistern(): ent.b.FTOilCistern {
    return this.building;
  }

  function init() {
    // init@19741
    reg1.init();
    // check@14
    if (ent.$SpaceBase.check(this.building.parentState)) {
    }
    if (null == null) {
    } else {
      // closure : <none>@23220
    }
    // getBuildings@17164
    var cisterns = null.getBuildings(ent.b.$FTOilCistern, null.<none>);
    var qty = 0;
    var cap = 0;
    while (cisterns.length > 0) {
      if (cisterns.length <= 0) {
        var c = null;
      }
      c = cisterns.array[0];
      0++;
      qty = qty + c.tank.quantity;
      cap = cap + c.tank.capacity;
    }
    var tank = new st.FluidTank@4097(cap, qty, "FToiL");
    // alloc_array@333
    // <none>@334
    // check@14
    if (ent.$SpaceBase.check(this.building.parentState)) {
    }
    // getLandedShips@17177
    while (null.getLandedShips().length > 0) {
      if (null.getLandedShips().length <= 0) {
      }
      0++;
      if (null.getLandedShips().array[0].systems != null) {
        // push@64
      }
    }
    var ships = <none>(alloc_array([missing expr], 0));
    this.tankView = null;
    // alloc_array@333
    // <none>@334
    this.ftoilItems = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("f-t-oil-cistern-view", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("f-t-oil-cistern-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = tank;
    alloc_array([missing expr], 2)[1] = 0;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fluid-tank-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "tankView"});
    this.tankView = tmp.obj;
    if (ships.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    }
    while (ships.length > 0) {
      if (ships.length <= 0) {
        var s = null;
      }
      s = ships.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh4"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // getName@10768
      // set_text@8414
      // toItem@22681
      // alloc_array@333
      if (toItem("FToiL") == null) {
      }
      // getCache@17608
      alloc_array([missing expr], 3)[0] = getCache(toItem("FToiL"));
      alloc_array([missing expr], 3)[1] = s.systems.ftoil;
      new dynobj@10325()["max"] = s.stats.ftoilStorage;
      alloc_array([missing expr], 3)[2] = new dynobj@10325();
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("modifiable-item", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), {id: "ftoilItems"});
      // push@64
    }
    // alloc_array@333
    // <none>@334
    this.pendings = <none>(alloc_array([missing expr], 0));
    while (ships.length > 0) {
      if (ships.length <= 0) {
        s = null;
      }
      s = ships.array[0];
      var i = 0;
      i++;
      // push@64
      if (this.ftoilItems.length <= i) {
      }
      // closure capture
      <construct0>().0 = s;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@23221
      this.ftoilItems.array[i].canSetValue = (v: other, _: Int) -> {
        // canTransfer@23190
        return v.1.canTransfer(v.0, reg1);
      };
      if (this.ftoilItems.length <= i) {
      }
      // closure capture
      <construct0>().0 = s;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@23222
      this.ftoilItems.array[i].setValue = (v: other, prev: Int, _: Int) -> {
        // transfer@23191
        v.1.transfer(v.0, prev - reg2);
      };
      // closure capture
      <construct0>().0 = i;
      // closure capture
      <construct0>().1 = s;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@23223
      // registerBind@8360
      reg1.registerBind((_: other) -> {
        if (reg0.2.ftoilItems.length <= reg0.0) {
        }
        if (reg0.2.ftoilItems.array[reg0.0].customProps.qtyMode == [unknown enum variant]) {
        }
        if (reg0.2.ftoilItems.length <= reg0.0) {
        }
        if (reg0.1.stats.ftoilStorage > reg0.2.tankView.count + reg0.2.ftoilItems.array[reg0.0].number.value) {
        }
        // set_maxValue@19670
        if (reg0.2.ftoilItems.length <= reg0.0) {
        }
        if (reg0.2.ftoilItems.array[reg0.0].customProps.qtyMode == [unknown enum variant]) {
        }
        if (reg0.2.ftoilItems.length <= reg0.0) {
        }
        if (reg0.2.ftoilItems.array[reg0.0].number.value - reg0.2.tankView.max - reg0.2.tankView.count > 0) {
        }
        // set_minValue@19671
      });
    }
  }

  function onRemove() {
    // onRemove@19742
    this.onRemove();
    var needFlush = false;
    while (this.pendings.length > 0) {
      if (this.pendings.length <= 0) {
        var p = null;
      }
      p = this.pendings.array[0];
      0++;
      if (p.amount != 0) {
        needFlush = true;
        break;
      }
    }
    if (needFlush) {
      // transfer@23209
      this.building.transfer(this.pendings);
    }
  }

  function canTransfer(value: ent.Ship, _: Int): Bool {
    var cur = ship.systems.ftoil;
    while (this.pendings.length > 0) {
      if (this.pendings.length <= 0) {
      }
      0++;
      if (this.pendings.array[0].ship == ship) {
        break;
      }
    }
    var pending = this.pendings.array[0].amount;
    var diff = cur - value + pending;
    if (0 > diff) {
      if (this.tankView.count != null) {
      }
      if (-diff <= this.tankView.count) {
      }
      return false;
    }
    if (diff <= this.tankView.max - this.tankView.count) {
    }
    return false;
  }

  function transfer(value: ent.Ship, _: Int) {
    if (0 <= value) {
      if (this.tankView.count != null) {
      }
    }
    if (value > this.tankView.count) {
      value = this.tankView.count;
    } else {
      if (0 > value) {
        if (-value > this.tankView.max - this.tankView.count) {
          value = -this.tankView.max - this.tankView.count;
        }
      }
    }
    while (this.pendings.length > 0) {
      if (this.pendings.length <= 0) {
        var p = null;
      }
      p = this.pendings.array[0];
      0++;
      if (p.ship == ship) {
        p.amount = p.amount + value;
        break;
      }
    }
    // set_count@15889
  }
}

static function <none>(_: Function, _: ent.b.BaseBuilding): Bool {
  return reg0(reg1);
}

static function <none>(v: other, _: Int): Bool {
  // canTransfer@23190
  return v.1.canTransfer(v.0, reg1);
}

static function <none>(v: other, prev: Int, _: Int) {
  // transfer@23191
  v.1.transfer(v.0, prev - reg2);
}

static function <none>(_: other) {
  if (reg0.2.ftoilItems.length <= reg0.0) {
  }
  if (reg0.2.ftoilItems.array[reg0.0].customProps.qtyMode == [unknown enum variant]) {
  }
  if (reg0.2.ftoilItems.length <= reg0.0) {
  }
  if (reg0.1.stats.ftoilStorage > reg0.2.tankView.count + reg0.2.ftoilItems.array[reg0.0].number.value) {
  }
  // set_maxValue@19670
  if (reg0.2.ftoilItems.length <= reg0.0) {
  }
  if (reg0.2.ftoilItems.array[reg0.0].customProps.qtyMode == [unknown enum variant]) {
  }
  if (reg0.2.ftoilItems.length <= reg0.0) {
  }
  if (reg0.2.ftoilItems.array[reg0.0].number.value - reg0.2.tankView.max - reg0.2.tankView.count > 0) {
  }
  // set_minValue@19671
}

