// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.b.$CisternView extends hl.Class {
  var ref: domkit.CompCisternView;

  dynamic function __constructor__(_: ent.b.Cistern) {
    this.transferMode = [unknown enum variant];
    // check@14
    if (ent.$SpaceBase.check(cis.parentState)) {
    }
    // closure : <none>@20151
    if (cis.<none> == null) {
    } else {
      // closure : <none>@20152
    }
    // getBuildings@17164
    this.cisterns = null.getBuildings(ent.b.$Cistern, cis.<none>.<none>);
    // alloc_array@333
    // <none>@334
    // check@14
    if (ent.$SpaceBase.check(cis.parentState)) {
    }
    // getLandedShips@17177
    while (null.getLandedShips().length > 0) {
      if (null.getLandedShips().length <= 0) {
      }
      0++;
      if (null.getLandedShips().array[0].systems != null) {
      }
      if (null != null) {
      }
      if (null != null) {
        if (null > 0) {
          // push@64
        }
      }
    }
    this.ships = <none>(alloc_array([missing expr], 0));
    // __constructor__@19740
    __constructor__(this, cis);
  }
}

class ui.win.b.CisternView extends ui.win.b.BuildingWindow {
  var transferMode: other;
  var cisterns: hl.types.ArrayObj;
  var ships: hl.types.ArrayObj;
  var progress: ui.comp.ProgressBar;
  var fillBtn: ui.comp.Button;
  var drainBtn: ui.comp.Button;
  var clearBtn: ui.comp.Button;
  var tanksViews: hl.types.ArrayObj;
  static var ref: domkit.CompCisternView;

  static function __constructor__(cis: ui.win.b.CisternView, _: ent.b.Cistern) {
    this.transferMode = [unknown enum variant];
    // check@14
    if (ent.$SpaceBase.check(cis.parentState)) {
    }
    // closure : <none>@20151
    if (cis.<none> == null) {
    } else {
      // closure : <none>@20152
    }
    // getBuildings@17164
    this.cisterns = null.getBuildings(ent.b.$Cistern, cis.<none>.<none>);
    // alloc_array@333
    // <none>@334
    // check@14
    if (ent.$SpaceBase.check(cis.parentState)) {
    }
    // getLandedShips@17177
    while (null.getLandedShips().length > 0) {
      if (null.getLandedShips().length <= 0) {
      }
      0++;
      if (null.getLandedShips().array[0].systems != null) {
      }
      if (null != null) {
      }
      if (null != null) {
        if (null > 0) {
          // push@64
        }
      }
    }
    this.ships = <none>(alloc_array([missing expr], 0));
    // __constructor__@19740
    __constructor__(this, cis);
  }

  function get_cistern(): ent.b.Cistern {
    return this.building;
  }

  function init() {
    // init@19741
    this.init();
    this.progress = null;
    this.fillBtn = null;
    this.drainBtn = null;
    this.clearBtn = null;
    // alloc_array@333
    // <none>@334
    this.tanksViews = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("cistern-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("cistern-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "big"});
    if (this.building.tank.content == 0) {
      if ("EmptyInventory" == null) {
      } else {
        // getCache@17608
      }
    } else {
      // get@1423
      if (get(this.building.tank.content) != null) {
      }
      if (null == null) {
      } else {
        // getCache@17608
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = getCache(null);
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    alloc_array([missing expr], 3)[1] = this.building.tank.quantity;
    alloc_array([missing expr], 3)[2] = this.building.tank.capacity;
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "progress";
    new dynobj@10325()["id"] = "progress";
    // createNew@3842
    tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), new dynobj@10325());
    this.progress = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "actions"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "TankTransferTo";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "fillBtn"});
    this.fillBtn = tmp.obj;
    // closure : fillTank@20086
    tmp.obj.onClick = this.fillTank;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "TankTransferFrom";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "drainBtn"});
    this.drainBtn = tmp.obj;
    // closure : drainTank@20088
    tmp.obj.onClick = this.drainTank;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "TankClear";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "clearBtn"});
    this.clearBtn = tmp.obj;
    // closure : clearTank@20085
    tmp.obj.onClick = this.clearTank;
    if (this.cisterns.length > 0) {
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
    }
    while (this.cisterns.length > 0) {
      if (this.cisterns.length <= 0) {
        var c = null;
      }
      c = this.cisterns.array[0];
      var i = 0;
      i++;
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = c.tank;
      alloc_array([missing expr], 2)[1] = i;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fluid-tank-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "tanksViews"});
      // push@64
    }
    if (this.ships.length > 0) {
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
    }
    var count = 0;
    while (this.ships.length > 0) {
      if (this.ships.length <= 0) {
        var s = null;
      }
      s = this.ships.array[0];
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
      if (s.systems.tanks == null) {
      }
      while (s.systems.tanks.array.length > 0) {
        reg39++;
        if (s.systems.tanks.array.length <= 0) {
          var t = null;
        }
        t = s.systems.tanks.array.array[0];
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = t;
        reg46++;
        alloc_array([missing expr], 2)[1] = this.cisterns.length + count;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fluid-tank-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "tanksViews"});
        // push@64
      }
    }
    // get@532
    // __add__@21
    // set_suffix@8680
    // set_value@8689
    this.transferMode = [unknown enum variant];
    // refresh@20083
    this.refresh();
  }

  function refresh() {
    while (this.tanksViews.length > 0) {
      if (this.tanksViews.length <= 0) {
        var t = null;
      }
      t = this.tanksViews.array[0];
      var i = 0;
      i++;
      // findTank@20093
      var other = reg1.findTank(i);
      if (other != null) {
        // isSame@20101
      }
      if (t.tank.isSame(other)) {
        continue;
      }
      // setTank@20096
      t.setTank(other, i);
    }
    switch (this.transferMode.constructorIndex) {
      case 0:
        var anyFillTarget = false;
        while (this.tanksViews.length > 0) {
          if (this.tanksViews.length <= 0) {
            t = null;
          }
          t = this.tanksViews.array[0];
          i = 0;
          i++;
          // findTank@20093
          other = reg1.findTank(i);
          if (this.building.tank.content != 0) {
            if (this.building.tank.content == other.content) {
              anyFillTarget = true;
            }
          }
          if (this.building.tank.content == 0) {
            if (other.content != 0) {
              anyFillTarget = true;
            }
          }
          // removeClass@3796
          t.dom.removeClass("highlight");
        }
        if (this.building.tank.capacity - this.building.tank.quantity > 0) {
        }
        if (anyFillTarget) {
        }
        // set_enable@8663
        if (this.building.tank.content != 0) {
        }
        // set_enable@8663
        if (this.building.tank.content != 0) {
        }
        // set_enable@8663
      case 1:
        // set_enable@8663
        // set_enable@8663
        // set_enable@8663
        while (this.tanksViews.length > 0) {
          if (this.tanksViews.length <= 0) {
            t = null;
          }
          t = this.tanksViews.array[0];
          i = 0;
          i++;
          // findTank@20093
          other = reg1.findTank(i);
          if (other.content != 0) {
            if (this.building.tank.content != 0) {
            }
            if (this.building.tank.content == other.content) {
              // set_enable@8663
              // addClass@3794
              t.dom.addClass("highlight");
              // closure capture
              <construct0>().0 = this;
              // closure capture
              <construct0>().1 = i;
              // closure : <none>@20153
              t.onClick = (_: other) -> {
                // validateFill@20087
                reg0.0.validateFill(reg0.1);
              };
            }
          }
          // set_enable@8663
        }
      case 2:
        // set_enable@8663
        // set_enable@8663
        // set_enable@8663
        while (this.tanksViews.length > 0) {
          if (this.tanksViews.length <= 0) {
            t = null;
          }
          t = this.tanksViews.array[0];
          i = 0;
          i++;
          // findTank@20093
          other = reg1.findTank(i);
          if (other.content != 0) {
          }
          if (this.building.tank.content == other.content) {
            if (other.capacity > other.quantity) {
              // set_enable@8663
              // addClass@3794
              t.dom.addClass("highlight");
              // closure capture
              <construct0>().0 = this;
              // closure capture
              <construct0>().1 = i;
              // closure : <none>@20154
              t.onClick = (_: other) -> {
                // validateDrain@20089
                reg0.0.validateDrain(reg0.1);
              };
            }
          }
          // set_enable@8663
        }
    }
  }

  function animateProgress() {
    // progressTo@8696
    this.progress.progressTo(this.building.tank.quantity, this.building.tank.quantity - this.progress.value / 10, null);
  }

  function clearTank() {
    // get@1423
    // closure : <none>@20155
  }

  function fillTank() {
    if (this.transferMode == [unknown enum variant]) {
    }
    this.transferMode = [unknown enum variant];
    // refresh@20083
    this.refresh();
  }

  function validateFill(_: Int) {
    if (this.cisterns.length > tankIdx) {
      var from = if (this.cisterns.length <= tankIdx) {
        null;
      } else {
        this.cisterns.array[tankIdx];
      };
      if (from != null) {
        // closure : <none>@20157
        // transferCistern@20138
        this.building.transferCistern(from, false, this.<none>);
      }
    } else {
      if (this.cisterns.length <= tankIdx) {
        // findShipAndTank@20092
        var s = this.findShipAndTank(tankIdx);
        if (s != null) {
          // closure : <none>@20158
          // transferShip@20139
          transferShip(this.building, s.ship, s.tankIdx, false, this.<none>);
        }
      }
    }
  }

  function drainTank() {
    if (this.transferMode == [unknown enum variant]) {
    }
    this.transferMode = [unknown enum variant];
    // refresh@20083
    this.refresh();
  }

  function validateDrain(_: Int) {
    if (this.cisterns.length > tankIdx) {
      var to = if (this.cisterns.length <= tankIdx) {
        null;
      } else {
        this.cisterns.array[tankIdx];
      };
      if (to != null) {
        // closure : <none>@20159
        // transferCistern@20138
        this.building.transferCistern(to, true, this.<none>);
      }
    } else {
      if (this.cisterns.length <= tankIdx) {
        // findShipAndTank@20092
        var s = this.findShipAndTank(tankIdx);
        if (s != null) {
          // closure : <none>@20160
          // transferShip@20139
          transferShip(this.building, s.ship, s.tankIdx, true, this.<none>);
        }
      }
    }
  }

  function isCisternIdx(_: Int): Bool {
    if (this.cisterns.length > idx) {
    }
    return false;
  }

  function isShipTankIdx(_: Int): Bool {
    if (this.cisterns.length <= idx) {
    }
    return false;
  }

  function findShipAndTank(_: Int): other {
    var curIdx = this.cisterns.length;
    while (this.ships.length > 0) {
      if (this.ships.length <= 0) {
        var s = null;
      }
      s = this.ships.array[0];
      0++;
      if (s.systems.tanks == null) {
      }
      while (s.systems.tanks.array.length > 0) {
        if (s.systems.tanks.array.length <= 0) {
          var t = null;
        }
        t = s.systems.tanks.array.array[0];
        var i = 0;
        i++;
        if (curIdx == idx) {
          return {ship: s, tankIdx: i};
        }
        curIdx++;
      }
    }
    return null;
  }

  function findTank(_: Int): st.FluidTank {
    if (this.cisterns.length > idx) {
      var c = if (this.cisterns.length <= idx) {
        null;
      } else {
        this.cisterns.array[idx];
      };
      if (c != null) {
        return c.tank;
      }
    } else {
      if (this.cisterns.length <= idx) {
        // findShipAndTank@20092
        var s = this.findShipAndTank(idx);
        if (s != null) {
          if (s.ship.systems.tanks.array.length <= s.tankIdx) {
          }
          return s.ship.systems.tanks.array.array[s.tankIdx];
        }
      }
    }
    return null;
  }
}

static function <none>(c: ent.b.Cistern, _: ent.b.Cistern): Bool {
  if (reg1 != c) {
  }
  return false;
}

static function <none>(_: Function, _: ent.b.BaseBuilding): Bool {
  return reg0(reg1);
}

static function <none>(_: other) {
  // validateFill@20087
  reg0.0.validateFill(reg0.1);
}

static function <none>(_: other) {
  // validateDrain@20089
  reg0.0.validateDrain(reg0.1);
}

static function <none>(_: ui.win.b.CisternView, _: Bool) {
  // refresh@20083
  _.refresh();
  // animateProgress@20084
  _.animateProgress();
}

static function <none>(b: ui.win.b.CisternView, _: Bool) {
  if (reg1) {
    // closure : <none>@20156
    // clearTank@20137
    b.building.clearTank(b.<none>);
  }
}

static function <none>(b: ui.win.b.CisternView, _: Bool) {
  if (reg1) {
    b.transferMode = [unknown enum variant];
    // refresh@20083
    b.refresh();
    // animateProgress@20084
    b.animateProgress();
  }
}

static function <none>(b: ui.win.b.CisternView, _: Bool) {
  if (reg1) {
    b.transferMode = [unknown enum variant];
    // refresh@20083
    b.refresh();
    // animateProgress@20084
    b.animateProgress();
  }
}

static function <none>(b: ui.win.b.CisternView, _: Bool) {
  if (reg1) {
    b.transferMode = [unknown enum variant];
    // refresh@20083
    b.refresh();
    // animateProgress@20084
    b.animateProgress();
  }
}

static function <none>(b: ui.win.b.CisternView, _: Bool) {
  if (reg1) {
    b.transferMode = [unknown enum variant];
    // refresh@20083
    b.refresh();
    // animateProgress@20084
    b.animateProgress();
  }
}

