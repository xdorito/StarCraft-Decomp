// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.elt.$StationElevator extends hl.Class {
  var ref: domkit.CompStationElevator;

  dynamic function __constructor__(config: ent.Element, _: other) {
    // alloc_array@333
    // <none>@334
    this.docks = <none>(alloc_array([missing expr], 0));
    if (config != null) {
    } else {
      // alloc_array@333
      // <none>@334
      // alloc_array@333
      // <none>@334
    }
    this.config = {disabled: <none>(alloc_array([missing expr], 0)), hidden: <none>(alloc_array([missing expr], 0))};
    // check@14
    var floor = if (ent.b.$StationFloor.check(elt.parentState)) {
      elt.parentState;
    } else {
      null;
    };
    if (floor != null) {
      this.station = floor.station;
    }
    if (this.station == null) {
      // check@14
      if (ent.b.$Station.check(elt.parentState)) {
      }
      this.station = null;
    }
    if (this.station == null) {
      // thrown@23
      throw thrown("not a station")
    }
    // __constructor__@10257
    __constructor__(this);
    // set_visible@10235
    // closure : <none>@27371
    // retreiveDocks@27368
    this.retreiveDocks(this.<none>);
  }
}

class ui.win.elt.StationElevator extends ui.Window {
  var station: ent.b.Station;
  var config: other;
  var currentRoom: other;
  var docks: hl.types.ArrayObj;
  static var ref: domkit.CompStationElevator;

  static function __constructor__(elt: ui.win.elt.StationElevator, config: ent.Element, _: other) {
    // alloc_array@333
    // <none>@334
    this.docks = <none>(alloc_array([missing expr], 0));
    if (config != null) {
    } else {
      // alloc_array@333
      // <none>@334
      // alloc_array@333
      // <none>@334
    }
    this.config = {disabled: <none>(alloc_array([missing expr], 0)), hidden: <none>(alloc_array([missing expr], 0))};
    // check@14
    var floor = if (ent.b.$StationFloor.check(elt.parentState)) {
      elt.parentState;
    } else {
      null;
    };
    if (floor != null) {
      this.station = floor.station;
    }
    if (this.station == null) {
      // check@14
      if (ent.b.$Station.check(elt.parentState)) {
      }
      this.station = null;
    }
    if (this.station == null) {
      // thrown@23
      throw thrown("not a station")
    }
    // __constructor__@10257
    __constructor__(this);
    // set_visible@10235
    // closure : <none>@27371
    // retreiveDocks@27368
    this.retreiveDocks(this.<none>);
  }

  function init() {
    // init@10236
    reg1.init();
    // get_game@8357
    if (reg1.get_game().me.persona.location.constructorIndex == 1) {
      var st = reg1.get_game().me.persona.location.0;
      var room = reg1.get_game().me.persona.location.1;
      if (st == this.station) {
      }
    }
    this.currentRoom = null;
    var title = $Texts.ui_elevator.level_control;
    var services_title = $Texts.ui_elevator.services;
    var docks_title = $Texts.ui_elevator.docks;
    var no_services = $Texts.ui_elevator.no_services;
    var no_docks = $Texts.ui_elevator.no_docks;
    // getServices@27367
    var services = reg1.getServices();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("station-elevator", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("station-elevator", null);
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "services buttons"});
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
    if (services.length == 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "no-available"});
      // set_text@8414
    }
    if (services.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glist cont"});
      while (services.length > 0) {
        if (services.length <= 0) {
          var d = null;
        }
        d = services.array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = d.icon;
        alloc_array([missing expr], 2)[1] = d.name;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
        var __attrib = d.enable;
        // initStyle@3802
        tmp.initStyle("enable", __attrib);
        // set_tipText@8648
        // closure capture
        <construct0>().0 = d;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@27372
        tmp.obj.onClick = (_: other) -> {
          // goto@27369
          reg0.1.goto(reg0.0);
        };
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "docks buttons"});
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
    if (this.docks.length == 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "no-available"});
      // set_text@8414
    }
    if (this.docks.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glist cont"});
      while (this.docks.length > 0) {
        if (this.docks.length <= 0) {
          d = null;
        }
        d = this.docks.array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = d.icon;
        alloc_array([missing expr], 2)[1] = d.name;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
        __attrib = d.enable;
        // initStyle@3802
        tmp.initStyle("enable", __attrib);
        // set_tipText@8648
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = d;
        // closure : <none>@27373
        tmp.obj.onClick = (_: other) -> {
          // goto@27369
          reg0.0.goto(reg0.1);
        };
      }
    }
    // set_enableModal@10234
    // set_enableClose@10232
  }

  function getServices(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var services = <none>(alloc_array([missing expr], 0));
    while (this.station.soInf.props.floors.length > 0) {
      if (this.station.soInf.props.floors.length <= 0) {
        var f = null;
      }
      f = this.station.soInf.props.floors.array[0];
      var i = 0;
      i++;
      // get_instance@781
      var inst = get_instance(f);
      if (inst.props.flags && 1 << 0 != 0) {
        continue;
      }
      if (inst.type == 1) {
        // get_game@8357
        // isInstanceComplete@11397
        if (this.get_game().me.progress.isInstanceComplete(inst.id)) {
          // get_finishedInstance@838
          if (get_finishedInstance(inst.props) == null) {
            continue;
          }
        }
      }
      // indexOf@75
      if (0 <= this.config.hidden.indexOf(inst.id, null)) {
        continue;
      }
      // _hx_new@17116
      var room = _hx_new(i, null, null, null);
      var enabled = true;
      if (f.props.mission != null) {
        var show = false;
        if (f.props.showEvent != null) {
          // get_game@8357
          // hasMissionEvent@11404
        }
        if (this.get_game().me.progress.hasMissionEvent(f.props.mission, f.props.showEvent)) {
          if (f.props.hideEvent != null) {
            // get_game@8357
            // hasMissionEvent@11404
          }
          if (!this.get_game().me.progress.hasMissionEvent(f.props.mission, f.props.hideEvent)) {
            show = true;
          }
        }
        if (!show) {
          enabled = false;
        }
      }
      if (this.currentRoom != null) {
        if (this.currentRoom == room) {
          enabled = false;
        }
      }
      // indexOf@75
      if (0 <= this.config.disabled.indexOf(inst.id, null)) {
        enabled = false;
      }
      if (f.props.forceHide) {
        if (!enabled) {
          continue;
        }
      }
      new dynobj@10325()["instance"] = inst;
      new dynobj@10325()["room"] = room;
      new dynobj@10325()["name"] = inst.name;
      new dynobj@10325()["enable"] = enabled;
      // push@64
    }
    return services;
  }

  function retreiveDocks(_: Function) {
    // closure : <none>@27374
    var pushRoomData = this.<none>;
    // closure capture
    <construct0>().0 = cb;
    // closure capture
    <construct0>().1 = pushRoomData;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@27376
    // getDocksInfo@9522
    this.station.getDocksInfo((datas: other, _: hl.types.ArrayObj) -> {
      // alloc_array@333
      // <none>@334
      var docks = <none>(alloc_array([missing expr], 0));
      while (reg1.length > 0) {
        if (reg1.length <= 0) {
          var d = null;
        }
        d = reg1.array[0];
        0++;
        datas.1(docks, d.room, d.accessShips);
      }
      if (docks.length == 0) {
        // getDockIndex@9483
        // _hx_new@17116
        // alloc_array@333
        // <none>@334
        datas.1(docks, _hx_new(datas.2.station.getDockIndex(null), null, null, null), <none>(alloc_array([missing expr], 0)));
      }
      datas.0(docks);
    });
  }

  function goto(_: other) {
    // get_game@8357
    // useStationElevator@13238
    if (this.get_game().persoCtrl.useStationElevator(this.currentRoom, d.room)) {
      if (this.parent != null) {
        this.parent.visible(this);
      }
    }
  }
}

static function <none>(d: ui.win.elt.StationElevator, _: hl.types.ArrayObj) {
  // set_visible@10235
  d.docks = reg1;
  // rebuild@10243
  d.rebuild();
}

static function <none>(_: other) {
  // goto@27369
  reg0.1.goto(reg0.0);
}

static function <none>(_: other) {
  // goto@27369
  reg0.0.goto(reg0.1);
}

static function <none>(docks: ui.win.elt.StationElevator, roomId: other, accessShips: Int, _: hl.types.ArrayObj) {
  if (docks.station.soInf.props != null) {
    if (docks.station.soInf.props.floors.length <= accessShips && 63) {
    }
  }
  var inst = if (null != null) {
    // get_instance@781
    get_instance(null);
  } else {
    null;
  };
  var icon = null;
  var tip = null;
  if (reg3.length > 0) {
    // alloc_array@333
    // <none>@334
    while (reg3.length > 0) {
      if (reg3.length <= 0) {
        var s = null;
      }
      s = reg3.array[0];
      0++;
      // getName@10768
      // __add__@21
      // push@64
    }
    // join@61
    // __add__@21
    tip = $Texts.ui_elevator.ships_docked + <none>(alloc_array([missing expr], 0)).join("");
    icon = "DockAccessShip";
  }
  if (docks.currentRoom != null) {
  }
  if (docks.currentRoom != accessShips) {
  }
  // __add__@21
  // toDockName@27375
  // __add__@21
  if (reg3.length > 0) {
    roomId.unshift({enable: false, icon: icon, instance: inst, name: inst.name + " " + toDockName(accessShips, docks.station), room: accessShips, tip: tip});
  }
}

static function <none>(datas: other, _: hl.types.ArrayObj) {
  // alloc_array@333
  // <none>@334
  var docks = <none>(alloc_array([missing expr], 0));
  while (reg1.length > 0) {
    if (reg1.length <= 0) {
      var d = null;
    }
    d = reg1.array[0];
    0++;
    datas.1(docks, d.room, d.accessShips);
  }
  if (docks.length == 0) {
    // getDockIndex@9483
    // _hx_new@17116
    // alloc_array@333
    // <none>@334
    datas.1(docks, _hx_new(datas.2.station.getDockIndex(null), null, null, null), <none>(alloc_array([missing expr], 0)));
  }
  datas.0(docks);
}

