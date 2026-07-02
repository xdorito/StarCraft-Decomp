// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.$RespawnSelector extends hl.Class {
  var ref: domkit.CompRespawnSelector;

  dynamic function __constructor__(_: other) {
    force = if (force == null) {
      false;
    } else {
      force;
    };
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
    if (!force) {
      // set_visible@10235
      // get_game@8357
      // closure : <none>@26294
      // wait@10277
      this.get_game().globalEvents.wait($Const.RespawnPopupDelay, this.<none>);
    }
  }
}

class ui.win.$RespawnTimer extends hl.Class {
  var ref: domkit.CompRespawnTimer;

  dynamic function __constructor__(_: ent.b.Station) {
    this.remainingTime = 0;
    this.targetLocation = targetLocation;
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
    this.remainingTime = $Const.RespawnTowingDelay;
    if (get_isAdmin()) {
      this.remainingTime = 3;
    }
  }
}

class ui.win.RespawnSelector extends ui.Window {
  static var ref: domkit.CompRespawnSelector;

  static function __constructor__(force: ui.win.RespawnSelector, _: other) {
    force = if (force == null) {
      false;
    } else {
      force;
    };
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
    if (!force) {
      // set_visible@10235
      // get_game@8357
      // closure : <none>@26294
      // wait@10277
      this.get_game().globalEvents.wait($Const.RespawnPopupDelay, this.<none>);
    }
  }

  function init() {
    // init@10236
    this.init();
    // get_game@8357
    var ship = if (this.get_game().me.currentShip != null) {
      true;
    } else {
      false;
    };
    // get_game@8357
    // getService@12765
    // get_game@8357
    // getRespawnLocations@16995
    var locations = this.get_game().state.getService(st.service.$EnterLeave).getRespawnLocations(this.get_game().me);
    while (locations.length > 0) {
      if (locations.length <= 0) {
      }
      0++;
      if (locations.array[0].allowOverweight) {
        0++;
      }
    }
    var allowOverweightCount = 0;
    // get_game@8357
    // isOverweight@6930
    var isOverweight = this.get_game().me.isOverweight();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("respawn-selector", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("respawn-selector", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh1 gtitle"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    if (ship) {
    }
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    if (ship) {
    }
    // set_text@8414
    if (isOverweight) {
      if (reg13.length > allowOverweightCount) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // set_text@8414
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "locations gscroll"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glist"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    while (reg13.length > 0) {
      if (reg13.length <= 0) {
        var l = null;
      }
      l = reg13.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "location"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@10293
      if (isOverweight) {
        if (!l.allowOverweight) {
          var __attrib = false;
        }
      }
      __attrib = true;
      // initStyle@3802
      tmp.initStyle("enable", __attrib);
      // closure capture
      <construct0>().0 = l.target;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@26295
      tmp.obj.onClick = (_: other) -> {
        // goto@26291
        reg0.1.goto(reg0.0);
      };
      // closure capture
      <construct0>().0 = l;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@26296
      tmp.obj.confirmTextFun = (_: other) -> {
        // onConfirm@26290
        return reg0.1.onConfirm(reg0.0);
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = l.cost;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("cost", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
    if (isOverweight) {
      if (reg13.length > allowOverweightCount) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "location"});
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "InventoryDrop";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // closure : dropInventory@26292
        tmp.obj.onClick = this.dropInventory;
      }
    }
  }

  function onConfirm(_: other): <none> {
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
    return $Texts.ui_death_confirm({name: loc.target.<field86>()});
  }

  function goto(_: ent.SpaceObject) {
    // check@14
    var targetStation = if (ent.b.$Station.check(target)) {
      target;
    } else {
      null;
    };
    if (targetStation != null) {
      // get_game@8357
      var st = if (this.get_game().me.persona.location.constructorIndex == 1) {
        this.get_game().me.persona.location.0;
      } else {
        null;
      };
      if (currentStation != targetStation) {
        if (this.parent != null) {
          this.parent.visible(this);
        }
        return;
      }
    }
    // get_game@8357
    // getService@12765
    // closure : <none>@26302
    // respawn@17002
    this.get_game().state.getService(st.service.$EnterLeave).respawn(target, this.<none>);
  }

  function dropInventory() {
    // get_game@8357
    // openMenu@13728
    var win = this.get_game().ui.openMenu(ui.win.menu.$PlayerInventory, null);
    if (win != null) {
      // closure : rebuild@10243
      win.onClose = this.rebuild;
    }
  }
}

class ui.win.RespawnTimer extends ui.Window {
  var targetLocation: ent.b.Station;
  var remainingTime: Float;
  var timer: ui.comp.FmtText;
  static var ref: domkit.CompRespawnTimer;

  static function __constructor__(targetLocation: ui.win.RespawnTimer, _: ent.b.Station) {
    this.remainingTime = 0;
    this.targetLocation = targetLocation;
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
    this.remainingTime = $Const.RespawnTowingDelay;
    if (get_isAdmin()) {
      this.remainingTime = 3;
    }
  }

  function init() {
    // init@10236
    this.init();
    this.timer = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("respawn-timer", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("respawn-timer", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh1 gtitle"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup timer"});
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "timer"});
    this.timer = tmp.obj;
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    this.remainingTime = this.remainingTime - dt;
    // goto@26299
    this.goto();
    // math_ceil@621
    var seconds = math_ceil(this.remainingTime);
    // itos@24
    // __alloc__@16
    // __add__@21
    // set_text@8414
  }

  function goto() {
    // get_game@8357
    // getService@12765
    // closure : <none>@26305
    // respawn@17002
    this.get_game().state.getService(st.service.$EnterLeave).respawn(this.targetLocation, this.<none>);
  }
}

static function <none>(_: ui.win.RespawnSelector) {
  // set_visible@10235
}

static function <none>(_: other) {
  // goto@26291
  reg0.1.goto(reg0.0);
}

static function <none>(_: other): <none> {
  // onConfirm@26290
  return reg0.1.onConfirm(reg0.0);
}

static function <none>(success: ui.win.RespawnSelector, _: Bool) {
  if (!reg1) {
    // rebuild@10243
    success.rebuild();
    return;
  }
  if (success != null) {
    if (success.parent != null) {
      success.parent.visible(success);
    }
  }
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(success: ui.win.RespawnTimer, _: Bool) {
  if (success != null) {
    if (success.parent != null) {
      success.parent.visible(success);
    }
  }
  if (!reg1) {
    // get_game@8357
    if (null == null) {
    } else {
      // closure : <none>@26306
    }
    // getWindow@13701
    var resp = success.get_game().ui.getWindow(ui.win.$RespawnSelector, null.<none>);
    if (resp == null) {
    }
    return;
  }
}

