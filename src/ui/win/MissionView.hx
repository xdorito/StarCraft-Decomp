// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.MissionView extends ui.Window {
  var current: hl.types.ArrayObj;
  var missions: hl.types.ArrayObj;
  static var ref: domkit.CompMissionView;

  static function __constructor__(_: ui.win.MissionView) {
    // alloc_array@333
    // <none>@334
    this.current = <none>(alloc_array([missing expr], 0));
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    // init@10236
    this.init();
    // getPinnedList@14006
    var missions = this.getPinnedList();
    this.current = missions;
    // alloc_array@333
    // <none>@334
    this.missions = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("mission-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("mission-view", null);
    }
    while (missions.length > 0) {
      if (missions.length <= 0) {
        var m = null;
      }
      m = missions.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = m;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("mission-view-item", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "missions"});
      // push@64
    }
    if (missions.length == 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "empty"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // get_game@8357
      // getKeyCode@4949
      // set_text@8414
    }
  }

  function getPinnedList(): hl.types.ArrayObj {
    // get_game@8357
    // getMissions@6966
    while (this.get_game().me.getMissions(null).length > 0) {
      if (this.get_game().me.getMissions(null).length <= 0) {
        var m = null;
      }
      m = this.get_game().me.getMissions(null).array[0];
      0++;
      // set@2579
      new haxe.ds.IntMap@344().set(m.uid, m);
    }
    var allMissions = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    // get_game@8357
    if (this.get_game().me.pinnedMissions == null) {
    }
    while (this.get_game().me.pinnedMissions.array.length > 0) {
      reg8++;
      if (this.get_game().me.pinnedMissions.array.length <= 0) {
        var mid = 0;
      }
      mid = this.get_game().me.pinnedMissions.array.bytes[mid << 2];
      // get@2580
      // push@64
    }
    var pinned = <none>(alloc_array([missing expr], 0));
    // get_game@8357
    while (this.get_game().state.missionManager.tempPinned.length > 0) {
      if (this.get_game().state.missionManager.tempPinned.length <= 0) {
        m = null;
      }
      m = this.get_game().state.missionManager.tempPinned.array[0];
      0++;
      // get_game@8357
      // get@2580
      m = allMissions.get(m.mid);
      if (m != null) {
        // indexOf@75
        if (0 > pinned.indexOf(m, null)) {
          // push@64
        }
      }
    }
    while (pinned.length > 0) {
      reg8--;
      if (pinned.length <= reg8) {
      }
      if (pinned.array[reg8].flags.value && 2 != 0) {
        // remove@74
      }
    }
    return pinned;
  }

  function needRefresh(): Bool {
    // getPinnedList@14006
    var pinned = this.getPinnedList();
    if (pinned.length != this.current.length) {
      return true;
    }
    while (this.current.length > 0) {
      if (this.current.length <= 0) {
        var m = null;
      }
      m = this.current.array[0];
      var i = 0;
      i++;
      if (pinned.length <= i) {
      }
      if (m.uid != pinned.array[i].uid) {
        return true;
      }
    }
    return false;
  }

  function regularUpdate(_: Float) {
    // regularUpdate@10252
    this.regularUpdate(dt);
    // get_game@8357
    // hasLockedSequence@4967
    if (this.get_game().hasLockedSequence()) {
      return;
    }
    // needRefresh@14007
    if (this.needRefresh()) {
      // get_game@8357
      // clearCache@12887
      this.get_game().state.missionManager.clearCache();
      // rebuild@10243
      this.rebuild();
    }
    while (this.missions.length > 0) {
      if (this.missions.length <= 0) {
        var m = null;
      }
      m = this.missions.array[0];
      0++;
      // regularUpdate@14012
      m.regularUpdate(dt);
    }
  }
}

class ui.win.$MissionViewItem extends hl.Class {
  var ref: domkit.CompMissionViewItem;

  dynamic function __constructor__(parent: st.dat.MissionInfo, _: h2d.Object) {
    this.first = true;
    this.validMap = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.validated = <none>(alloc_array([missing expr], 0));
    this.mission = mission;
    // __constructor__@8666
    __constructor__(this, parent);
    // get_inf@12920
    var title = mission.get_inf().title;
    this.goal = null;
    this.progress = null;
    this.stepMessages = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("mission-view-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("mission-view-item", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("fmt-text", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "goal"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("fmt-text", tmp4, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "goal"});
    this.goal = tmp5.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp6 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "bottom"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp7 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "progress"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp8 = createNew("progress-bar", tmp7, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "progress"});
    this.progress = tmp8.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "stepMessages glist";
    new dynobj@10325()["id"] = "stepMessages";
    // createNew@3842
    var tmp9 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.stepMessages = tmp9.obj;
    // set_visible@3102
    if (mission.flags.value && 1 != 0) {
      // addClass@3794
      this.dom.addClass("auto");
    }
  }
}

class ui.win.$MissionView extends hl.Class {
  var ref: domkit.CompMissionView;

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.current = <none>(alloc_array([missing expr], 0));
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.MissionViewItem extends ui.comp.Element {
  var mission: st.dat.MissionInfo;
  var validated: hl.types.ArrayObj;
  var validMap: haxe.ds.IntMap;
  var first: Bool;
  var goal: ui.comp.FmtText;
  var progress: ui.comp.ProgressBar;
  var stepMessages: h2d.Flow;
  static var ref: domkit.CompMissionViewItem;

  static function __constructor__(mission: ui.win.MissionViewItem, parent: st.dat.MissionInfo, _: h2d.Object) {
    this.first = true;
    this.validMap = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.validated = <none>(alloc_array([missing expr], 0));
    this.mission = mission;
    // __constructor__@8666
    __constructor__(this, parent);
    // get_inf@12920
    var title = mission.get_inf().title;
    this.goal = null;
    this.progress = null;
    this.stepMessages = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("mission-view-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("mission-view-item", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("fmt-text", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "goal"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("fmt-text", tmp4, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "goal"});
    this.goal = tmp5.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp6 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "bottom"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp7 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "progress"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp8 = createNew("progress-bar", tmp7, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "progress"});
    this.progress = tmp8.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "stepMessages glist";
    new dynobj@10325()["id"] = "stepMessages";
    // createNew@3842
    var tmp9 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.stepMessages = tmp9.obj;
    // set_visible@3102
    if (mission.flags.value && 1 != 0) {
      // addClass@3794
      this.dom.addClass("auto");
    }
  }

  function showMessages(errors: hl.types.ArrayObj, _: hl.types.ArrayObj) {
    // removeChildren@8328
    this.stepMessages.removeChildren();
    if (errors != null) {
    }
    if (steps.length + null > 0) {
    }
    while (steps.length > 0) {
      if (steps.length <= 0) {
        var s = null;
      }
      s = steps.array[0];
      0++;
      // get_game@8357
      // formatText@12900
      var msg = this.get_game().state.missionManager.formatText(this.mission, s.text, s);
      var done = false;
      if (s.props.end != null) {
        // hasEvent@12924
        if (this.mission.hasEvent(s.props.end)) {
          done = true;
        }
      }
      var tmp = this.stepMessages.dom;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // appendClasses@3805
      tmp.appendClasses(null, {done: done, step: true, sub: s.props.subGoal});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (done) {
      }
      // __add__@21
      // set_text@8414
    }
    if (errors != null) {
      while (errors.length > 0) {
        if (errors.length <= 0) {
          var e = null;
        }
        e = errors.array[0];
        0++;
        tmp = this.stepMessages.dom;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "step error"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // htmlEscape@16268
        // __add__@21
        // __add__@21
        // set_text@8414
      }
    }
  }

  function syncStepMessages() {
    // get_game@8357
    // get_game@8357
    // getActiveSteps@12881
    var info = this.get_game().state.missionManager.getActiveSteps(this.mission, this.get_game().me);
    // alloc_array@333
    // <none>@334
    var steps = <none>(alloc_array([missing expr], 0));
    // get_inf@12920
    while (this.mission.get_inf().steps.length > 0) {
      if (this.mission.get_inf().steps.length <= 0) {
        var s = null;
      }
      s = this.mission.get_inf().steps.array[0];
      reg15++;
      var i = 0;
      if (s.props.end == null) {
        continue;
      }
      // hasEvent@12924
      if (!this.mission.hasEvent(s.props.end)) {
        // remove@2582
        if (this.validMap.remove(i)) {
          while (this.validated.length > 0) {
            if (this.validated.length <= 0) {
              var vl = null;
            }
            vl = this.validated.array[0];
            0++;
            if (vl != null) {
              while (vl.length > 0) {
                if (vl.length <= 0) {
                  var v = null;
                }
                v = vl.array[0];
                0++;
                if (v.index == i) {
                  // remove@74
                }
              }
            }
          }
        }
        continue;
      }
      // exists@2581
      if (this.validMap.exists(i)) {
        continue;
      }
      // set@2579
      this.validMap.set(i, true);
      if (!this.first) {
        if (s.group != null) {
          var gid = s.group;
        }
        gid = 0;
        if (this.validated.length <= gid) {
        }
        if (this.validated.array[gid] == null) {
          // alloc_array@333
          // <none>@334
          if (this.validated.length <= gid) {
            // __expand@84
            this.validated.__expand(gid);
          }
          this.validated.array[gid] = <none>(alloc_array([missing expr], 0));
          vl = <none>(alloc_array([missing expr], 0));
        }
        vl = this.validated.array[gid];
        // get_game@8357
        // push@64
      }
    }
    this.first = false;
    if (this.validated.length > info.groups.length) {
    }
    while (info.groups.length > 0) {
      gid = 0;
      gid++;
      if (info.groups.length <= gid) {
        var current = 0;
      }
      current = info.groups.bytes[gid << 2];
      if (this.validated.length <= gid) {
        vl = null;
      }
      vl = vl.array[gid];
      if (vl != null) {
        while (vl.length > 0) {
          if (vl.length <= 0) {
            v = null;
          }
          v = vl.array[0];
          0++;
          // get_game@8357
          // get_inf@12920
          if (this.mission.get_inf().steps.length <= v.index) {
          }
          // indexOf@75
          if (0 > steps.indexOf(this.mission.get_inf().steps.array[v.index], null)) {
            // push@64
          }
        }
      }
      if (0 <= current) {
        // get_inf@12920
        if (this.mission.get_inf().steps.length <= current) {
        }
        // indexOf@75
        if (0 > steps.indexOf(this.mission.get_inf().steps.array[current], null)) {
          // push@64
        }
      }
    }
    // showMessages@14009
    this.showMessages(steps, info.errors);
  }

  function syncGoal() {
    // get_game@8357
    // get_inf@12920
    // formatText@12900
    // __add__@21
    // set_text@8414
  }

  function regularUpdate(_: Float) {
    if (this.mission == null) {
      if (this.parent != null) {
        this.parent.visible(this);
      }
      return;
    }
    var prev = this.mission;
    // get_game@8357
    // resolveMissionId@11401
    this.mission = this.get_game().me.progress.resolveMissionId(prev.uid);
    if (this.mission == null) {
      if (this.parent != null) {
        this.parent.visible(this);
      }
      return;
    }
    if (dt == 0) {
      return;
    }
    // set_visible@3102
    // getProgress@12922
    // set_value@8689
    // syncStepMessages@14010
    this.syncStepMessages();
    // syncGoal@14011
    this.syncGoal();
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.MissionViewItem {
  return new ui.win.MissionViewItem@16684(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

