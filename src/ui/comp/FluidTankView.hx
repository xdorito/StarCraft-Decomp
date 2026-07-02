// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$FluidTankView extends hl.Class {
  var ref: domkit.CompFluidTankView;

  dynamic function __constructor__(idx: st.FluidTank, parent: Int, _: h2d.Object) {
    if (tank.content == 0) {
    } else {
      // get@1423
      if (get(tank.content) != null) {
      }
    }
    // toItem@22681
    var it = toItem(null);
    if (it == null) {
    } else {
      // getCache@17608
    }
    // __constructor__@15901
    __constructor__(this, getCache(it), tank.quantity, parent);
    this.actions = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("fluid-tank-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("fluid-tank-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "actions";
    new dynobj@10325()["id"] = "actions";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.actions = tmp.obj;
    // setTank@20096
    this.setTank(tank, idx);
    // set_isTransferMode@20094
    // get@532
    // __add__@21
    // set_suffix@15896
  }
}

class ui.comp.FluidTankView extends ui.comp.ItemView {
  var isTransferMode: Bool;
  var tank: st.FluidTank;
  var tankIdx: Int;
  var clearBtn: ui.comp.Button;
  var transferFromBtn: ui.comp.Button;
  var transferToBtn: ui.comp.Button;
  var actions: h2d.Flow;
  static var ref: domkit.CompFluidTankView;

  static function __constructor__(tank: ui.comp.FluidTankView, idx: st.FluidTank, parent: Int, _: h2d.Object) {
    if (tank.content == 0) {
    } else {
      // get@1423
      if (get(tank.content) != null) {
      }
    }
    // toItem@22681
    var it = toItem(null);
    if (it == null) {
    } else {
      // getCache@17608
    }
    // __constructor__@15901
    __constructor__(this, getCache(it), tank.quantity, parent);
    this.actions = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("fluid-tank-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("fluid-tank-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "actions";
    new dynobj@10325()["id"] = "actions";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.actions = tmp.obj;
    // setTank@20096
    this.setTank(tank, idx);
    // set_isTransferMode@20094
    // get@532
    // __add__@21
    // set_suffix@15896
  }

  function set_isTransferMode(_: Bool): Bool {
    if (this.tank.content != 0) {
    }
    var canAct = if (!value) {
      true;
    } else {
      false;
    };
    if (this.clearBtn != null) {
      // set_visible@3102
    }
    if (this.transferFromBtn != null) {
      // set_visible@3102
    }
    if (this.transferToBtn != null) {
      // set_visible@3102
    }
    if (this.actions.children.length > 0) {
      if (this.tank.content == 0) {
      }
    }
    if (!value) {
    }
    // toggleClass@3797
    this.dom.toggleClass("no-actions", false);
    this.isTransferMode = value;
    return value;
  }

  function refresh() {
    var empty = if (this.tank.content == 0) {
      true;
    } else {
      false;
    };
    var fluid = if (!empty) {
      // get@1423
      if (get(this.tank.content) != null) {
        get(this.tank.content).id;
      } else {
        null;
      };
    } else {
      "EmptyInventory";
    };
    // toItem@22681
    var it = toItem(fluid);
    if (it == null) {
    } else {
      // getCache@17608
    }
    // set_it@15885
    if (this.clearBtn != null) {
      // set_visible@3102
    }
    if (this.transferFromBtn != null) {
      if (!empty) {
      }
      if (!this.isTransferMode) {
      }
      // set_visible@3102
    }
    this.showTip = !empty;
    // set_count@15889
    // set_max@15891
  }

  function setTank(idx: st.FluidTank, _: Int) {
    this.tank = tank;
    this.tankIdx = idx;
    // refresh@20095
    this.refresh();
  }

  function addTransferActions(onTransferFrom: Function, onTransferTo: Function, _: Function) {
    if (onTransferFrom != null) {
      var tmp = this.actions.dom;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "TankTransferFrom";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = onTransferFrom;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@23488
      tmp.obj.onClick = (_: other) -> {
        reg0.0(reg0.1.tankIdx);
      };
      this.transferFromBtn = tmp.obj;
    }
    if (onTransferTo != null) {
      tmp = this.actions.dom;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "TankTransferTo";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = onTransferTo;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@23489
      tmp.obj.onClick = (_: other) -> {
        reg0.0(reg0.1.tankIdx);
      };
      this.transferToBtn = tmp.obj;
    }
    if (onClear != null) {
      tmp = this.actions.dom;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "TankClear";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = onClear;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@23490
      tmp.obj.onClick = (_: other) -> {
        reg0.0(reg0.1.tankIdx);
      };
      this.clearBtn = tmp.obj;
    }
    // set_isTransferMode@20094
  }
}

static function <none>(_: other) {
  reg0.0(reg0.1.tankIdx);
}

static function <none>(_: other) {
  reg0.0(reg0.1.tankIdx);
}

static function <none>(_: other) {
  reg0.0(reg0.1.tankIdx);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.FluidTankView {
  return new ui.comp.FluidTankView@12578(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

