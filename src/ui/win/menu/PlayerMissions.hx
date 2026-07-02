// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.$PlayerMissions extends hl.Class {
  var ref: domkit.CompPlayerMissions;

  dynamic function isMainQuest(): other {
    if (m.props.flags && 1 << 3 != 0) {
      return true;
    }
    if (m.props.flags && 1 << 4 != 0) {
      return false;
    }
    while (m.requires.length > 0) {
      reg5++;
      if (m.requires.length <= 0) {
        var r = null;
      }
      r = m.requires.array[0];
      // get_mission@1990
      // isMainQuest@16561
      var v = isMainQuest(get_mission(r));
      if (v != null) {
        return v;
      }
    }
    return null;
  }

  dynamic function __constructor__() {
    this.keptScrollPosY = null;
    // get_game@8357
    this.player = this.get_game().me;
    // __constructor__@15824
    __constructor__(this);
  }
}

class ui.win.menu.$LootDetails extends hl.Class {
  var ref: domkit.CompLootDetails;

  dynamic function __constructor__(parent: other, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("loot-details", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("loot-details", null);
    }
    while (loot.items.length > 0) {
      reg12++;
      if (loot.items.length <= 0) {
        var item = null;
      }
      item = loot.items.array[0];
      // get_item@2207
      if (get_item(item).id == null) {
      }
    }
    // hasRandomContents@22084
    if (hasRandomContents(loot)) {
      // toItem@22681
      if (toItem("RandomLoot") == null) {
      }
    }
  }
}

class ui.win.menu.$PlayerMissionDetails extends hl.Class {
  var ref: domkit.CompPlayerMissionDetails;

  dynamic function __constructor__(mission: ui.win.menu.PlayerMissions, parent: st.dat.MissionInfo, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.mission = mission;
    // get_inf@12920
    var m = mission.get_inf();
    // alloc_array@333
    // <none>@334
    var steps = <none>(alloc_array([missing expr], 0));
    while (m.steps.length > 0) {
      reg13++;
      if (m.steps.length <= 0) {
        var s = null;
      }
      s = m.steps.array[0];
      // isStepDone@25947
      if (this.isStepDone(s)) {
      }
      if (mission.completed) {
        if (s.props.showCompleted != null) {
          if (s.props.showCompleted == false) {
          }
        }
      }
      if (mission.completed) {
        if (s.props.showCompleted) {
          // push@64
        }
      }
    }
    if (!mission.completed) {
      // get_game@8357
      // get_game@8357
      // getActiveSteps@12881
      var groups = this.get_game().state.missionManager.getActiveSteps(mission, this.get_game().me).groups;
      while (groups.length > 0) {
        if (groups.length <= 0) {
          var sid = 0;
        }
        sid = groups.bytes[0 << 2];
        var gid = 0;
        gid++;
        if (0 > sid) {
          continue;
        }
        if (m.steps.length <= sid) {
          s = null;
        }
        s = m.steps.array[sid];
        // push@64
      }
    }
    // get_category@1976
    var cat = get_category(m);
    if (m.values.reward != null) {
    }
    if (m.values.reward <= 0) {
      if (m.values.rewardAttr == null) {
        // get_loot@2016
        if (get_loot(m.values) == null) {
          // get_rewardCusto@2018
          if (get_rewardCusto(m.values) == null) {
            if (m.values.rewardNXT != null) {
            }
          }
        }
      }
    }
    var hasReward = if (m.values.rewardNXT <= 0) {
      false;
    } else {
      true;
    };
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("player-mission-details", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("player-mission-details", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3 title"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    if (cat != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cat"});
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "screenshot"});
    if (m.props.screenshot != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // load@14468
      // toTile@11786
      var __attrib = load(m.props.screenshot).toTile();
      // set_src@18779
      set_src(tmp.obj, __attrib);
      // initStyle@3802
      tmp.initStyle("src", __attrib);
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
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist goals"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "mainGoal"});
    if (mission.completed) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "ChoiceChecked";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // fmt@25946
    // set_text@8414
    while (steps.length > 0) {
      if (steps.length <= 0) {
        s = null;
      }
      s = steps.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "step"});
      // alloc_array@333
      // isStepDone@25947
      if (this.isStepDone(s)) {
      }
      alloc_array([missing expr], 1)[0] = "ChoiceUnchecked";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // isStepDone@25947
      if (this.isStepDone(s)) {
        if (s.props.endText != null) {
        }
      }
      // fmt@25946
      // set_text@8414
    }
    if (hasReward) {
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
    if (hasReward) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "reward"});
      if (m.values.reward != null) {
        if (m.values.reward > 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "money"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          if (m.values.reward == null) {
          } else {
            // string@388
          }
          // __add__@21
          // __add__@21
          // set_text@8414
        }
      }
      if (m.values.rewardAttr != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "xp"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "attr"});
        // get_rewardAttr@2013
        // set_text@8414
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "val"});
        if (m.values.rewardXP == null) {
        } else {
          // string@388
        }
        // __add__@21
        // set_text@8414
      }
      if (m.values.rewardNXT != null) {
        if (m.values.rewardNXT > 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "soft"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "val"});
          if (m.values.rewardNXT == null) {
          } else {
            // string@388
          }
          // __add__@21
          // __add__@21
          // set_text@8414
        }
      }
      // get_loot@2016
      if (get_loot(m.values) != null) {
        // alloc_array@333
        // get_loot@2016
        alloc_array([missing expr], 1)[0] = get_loot(m.values);
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("loot-details", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      }
      // get_rewardCusto@2018
      if (get_rewardCusto(m.values) != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "custo"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "attr"});
        // get_rewardCusto@2018
        // set_text@8414
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = Kind(m.values.rewardCusto);
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("custo-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "val"});
        __attrib = false;
        // initStyle@3802
        tmp.initStyle("enable", __attrib);
      }
    }
    if (!mission.completed) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "actions"});
      // alloc_array@333
      // get@2580
      if (pm.pinned.get(mission.uid)) {
      }
      alloc_array([missing expr], 1)[0] = "MissionPin";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = mission;
      // closure capture
      <construct0>().1 = pm;
      // closure : <none>@25952
      tmp.obj.onClick = (_: other) -> {
        // togglePinMission@25950
        reg0.1.togglePinMission(reg0.0);
      };
    }
    if (mission.completed) {
      // addClass@3794
      this.dom.addClass("completed");
    }
  }
}

class ui.win.menu.$PlayerMissionList extends hl.Class {
  var ref: domkit.CompPlayerMissionList;

  dynamic function __constructor__(title: ui.win.menu.PlayerMissions, missions: <none>, parent: hl.types.ArrayObj, _: h2d.Object) {
    // __constructor__@20223
    __constructor__(this, title, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("player-mission-list", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("player-mission-list", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    while (missions.length > 0) {
      if (missions.length <= 0) {
        var m = null;
      }
      m = missions.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "mission"});
      // closure capture
      <construct0>().0 = m;
      // closure capture
      <construct0>().1 = pm;
      // closure : <none>@25957
      tmp.obj.onClick = (_: other) -> {
        // selectMission@25951
        reg0.1.selectMission(reg0.0);
      };
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // get_inf@12920
      // set_text@8414
      // get_inf@12920
      // get_category@1976
      if (get_category(m.get_inf()) != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cat"});
        // get_inf@12920
        // get_category@1976
        // set_text@8414
      }
      if (!m.completed) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "RadioSelect";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // get@2580
        // set_selected@10289
        // closure capture
        <construct0>().0 = m;
        // closure capture
        <construct0>().1 = pm;
        // closure : <none>@25958
        tmp.obj.onClick = (_: other) -> {
          // togglePinMission@25950
          reg0.1.togglePinMission(reg0.0);
        };
        // set_tipText@8648
      }
    }
  }
}

class ui.win.menu.PlayerMissions extends ui.win.menu.MenuWindow {
  var player: st.Player;
  var selectedMission: st.dat.MissionInfo;
  var pinned: haxe.ds.IntMap;
  var keptScrollPosY: other;
  var missionsList: h2d.Flow;
  var selectedView: ui.win.menu.PlayerMissionDetails;
  static var ref: domkit.CompPlayerMissions;

  static function isMainQuest(m: other): other {
    if (m.props.flags && 1 << 3 != 0) {
      return true;
    }
    if (m.props.flags && 1 << 4 != 0) {
      return false;
    }
    while (m.requires.length > 0) {
      reg5++;
      if (m.requires.length <= 0) {
        var r = null;
      }
      r = m.requires.array[0];
      // get_mission@1990
      // isMainQuest@16561
      var v = isMainQuest(get_mission(r));
      if (v != null) {
        return v;
      }
    }
    return null;
  }

  static function __constructor__(_: ui.win.menu.PlayerMissions) {
    this.keptScrollPosY = null;
    // get_game@8357
    this.player = this.get_game().me;
    // __constructor__@15824
    __constructor__(this);
  }

  function init() {
    // init@15827
    reg1.init();
    // get_game@8357
    // getMissions@6966
    // copy@78
    var missions = reg1.get_game().me.getMissions(null).copy();
    while (missions.length > 0) {
      reg9--;
      if (missions.length <= reg9) {
      }
      if (missions.array[reg9].flags.value && 2 != 0) {
        // remove@74
      }
    }
    // alloc_array@333
    // <none>@334
    var completed = <none>(alloc_array([missing expr], 0));
    // get_game@8357
    // syncWorldData@4940
    reg1.get_game().syncWorldData();
    // get_game@8357
    if (reg1.get_game().me.progress.completedMissions == null) {
    }
    while (reg1.get_game().me.progress.completedMissions.array.length > 0) {
      if (reg1.get_game().me.progress.completedMissions.array.length <= 0) {
        var mguid = 0;
      }
      mguid = reg1.get_game().me.progress.completedMissions.array.bytes[0 << 3];
      var i = 0;
      i++;
      // get@1970
      if (get(mguid) != null) {
      }
      // get_inf@12920
      if (new st.dat.MissionInfo@3486(null).get_inf().props.flags && 1 << 5 != 0) {
        continue;
      }
      new st.dat.MissionInfo@3486(null).completed = true;
      // get_game@8357
      if (reg1.get_game().me.progress.completedMissionsFlags.array.length <= i) {
      }
      if (new st.dat.MissionInfo@3486(null).obj != null) {
      }
      new st.dat.MissionInfo@3486(null).eventsFlags = reg1.get_game().me.progress.completedMissionsFlags.array.bytes[i << 2];
      // get_game@8357
      // get_game@8357
      // initMissionTargets@12879
      reg1.get_game().state.missionManager.initMissionTargets(new st.dat.MissionInfo@3486(null), reg1.get_game().world, false);
      // push@64
    }
    // reverse@65
    completed.reverse();
    // concat@60
    missions = missions.concat(completed);
    // get_game@8357
    if (reg1.get_game().me.pinnedMissions == null) {
    }
    while (reg1.get_game().me.pinnedMissions.array.length > 0) {
      reg9++;
      if (reg1.get_game().me.pinnedMissions.array.length <= 0) {
        var uid = 0;
      }
      uid = reg1.get_game().me.pinnedMissions.array.bytes[uid << 2];
      // set@2579
      new haxe.ds.IntMap@344().set(uid, true);
    }
    this.pinned = new haxe.ds.IntMap@344();
    if (this.selectedMission == null) {
      while (missions.length > 0) {
        if (missions.length <= 0) {
          var m = null;
        }
        m = missions.array[0];
        0++;
        // get@2580
        if (this.pinned.get(m.uid)) {
          this.selectedMission = m;
          break;
        }
      }
    }
    if (this.selectedMission == null) {
      if (missions.length <= 0) {
      }
      this.selectedMission = missions.array[0];
    }
    this.missionsList = null;
    this.selectedView = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("player-missions", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("player-missions", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "missions-select"});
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
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "missions-cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "missions-list gscroll";
    new dynobj@10325()["id"] = "missions-list";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.missionsList = tmp.obj;
    // alloc_array@333
    // <none>@334
    while (missions.length > 0) {
      if (missions.length <= 0) {
      }
      0++;
      if (!missions.array[0].completed) {
        // get_inf@12920
        // isMainQuest@16561
        if (isMainQuest(missions.array[0].get_inf())) {
          // push@64
        }
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = reg1;
    alloc_array([missing expr], 3)[1] = $Texts.mission_title_main;
    alloc_array([missing expr], 3)[2] = <none>(alloc_array([missing expr], 0));
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("player-mission-list", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), null);
    // alloc_array@333
    // <none>@334
    while (reg39.length > 0) {
      if (reg39.length <= 0) {
      }
      0++;
      if (!reg39.array[0].completed) {
        // get_inf@12920
        // isMainQuest@16561
        if (!isMainQuest(reg39.array[0].get_inf())) {
          // push@64
        }
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = reg1;
    alloc_array([missing expr], 3)[1] = $Texts.mission_title_active;
    alloc_array([missing expr], 3)[2] = <none>(alloc_array([missing expr], 0));
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("player-mission-list", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), null);
    // alloc_array@333
    // <none>@334
    while (reg59.length > 0) {
      if (reg59.length <= 0) {
      }
      0++;
      if (reg59.array[0].completed) {
        // push@64
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = reg1;
    alloc_array([missing expr], 3)[1] = $Texts.mission_title_complete;
    alloc_array([missing expr], 3)[2] = <none>(alloc_array([missing expr], 0));
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("player-mission-list", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "mission-desc"});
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
    if (this.selectedMission != null) {
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = reg1;
      alloc_array([missing expr], 2)[1] = this.selectedMission;
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "selectedView gscroll";
      new dynobj@10325()["id"] = "selectedView";
      // createNew@3842
      tmp = createNew("player-mission-details", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), new dynobj@10325());
      this.selectedView = tmp.obj;
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "achieve-titles"});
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
    // closure : <none>@25961
    this.onAfterReflow = this.<none>;
  }

  function togglePinMission(_: st.dat.MissionInfo) {
    // get_game@8357
    // indexOf@314
    var set = if (0 > this.get_game().me.pinnedMissions.array.indexOf(m.uid, null)) {
      true;
    } else {
      false;
    };
    // get_game@8357
    // closure capture
    <construct0>().0 = m;
    // closure capture
    <construct0>().1 = set;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@25962
    // pinMission@7090
    this.get_game().me.pinMission(m.uid, set, (_: other, _: Bool) -> {
      if (!_.1) {
        // get_game@8357
        while (_.2.get_game().state.missionManager.tempPinned.length > 0) {
          if (_.2.get_game().state.missionManager.tempPinned.length <= 0) {
            var tm = null;
          }
          tm = _.2.get_game().state.missionManager.tempPinned.array[0];
          0++;
          if (tm.mid == _.0.uid) {
            // get_game@8357
            // remove@74
          }
        }
      }
      // rebuild@10243
      _.2.rebuild();
      // get_game@8357
      // regularUpdate@14008
      _.2.get_game().ui.missionView.regularUpdate(0.1);
    });
  }

  function selectMission(_: st.dat.MissionInfo) {
    this.selectedMission = m;
    this.keptScrollPosY = this.missionsList.scrollPosY;
    // rebuild@10243
    this.rebuild();
  }
}

class ui.win.menu.PlayerMissionDetails extends ui.comp.Element {
  var mission: st.dat.MissionInfo;
  static var ref: domkit.CompPlayerMissionDetails;

  static function __constructor__(pm: ui.win.menu.PlayerMissionDetails, mission: ui.win.menu.PlayerMissions, parent: st.dat.MissionInfo, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.mission = mission;
    // get_inf@12920
    var m = mission.get_inf();
    // alloc_array@333
    // <none>@334
    var steps = <none>(alloc_array([missing expr], 0));
    while (m.steps.length > 0) {
      reg13++;
      if (m.steps.length <= 0) {
        var s = null;
      }
      s = m.steps.array[0];
      // isStepDone@25947
      if (this.isStepDone(s)) {
      }
      if (mission.completed) {
        if (s.props.showCompleted != null) {
          if (s.props.showCompleted == false) {
          }
        }
      }
      if (mission.completed) {
        if (s.props.showCompleted) {
          // push@64
        }
      }
    }
    if (!mission.completed) {
      // get_game@8357
      // get_game@8357
      // getActiveSteps@12881
      var groups = this.get_game().state.missionManager.getActiveSteps(mission, this.get_game().me).groups;
      while (groups.length > 0) {
        if (groups.length <= 0) {
          var sid = 0;
        }
        sid = groups.bytes[0 << 2];
        var gid = 0;
        gid++;
        if (0 > sid) {
          continue;
        }
        if (m.steps.length <= sid) {
          s = null;
        }
        s = m.steps.array[sid];
        // push@64
      }
    }
    // get_category@1976
    var cat = get_category(m);
    if (m.values.reward != null) {
    }
    if (m.values.reward <= 0) {
      if (m.values.rewardAttr == null) {
        // get_loot@2016
        if (get_loot(m.values) == null) {
          // get_rewardCusto@2018
          if (get_rewardCusto(m.values) == null) {
            if (m.values.rewardNXT != null) {
            }
          }
        }
      }
    }
    var hasReward = if (m.values.rewardNXT <= 0) {
      false;
    } else {
      true;
    };
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("player-mission-details", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("player-mission-details", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3 title"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    if (cat != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cat"});
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "screenshot"});
    if (m.props.screenshot != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // load@14468
      // toTile@11786
      var __attrib = load(m.props.screenshot).toTile();
      // set_src@18779
      set_src(tmp.obj, __attrib);
      // initStyle@3802
      tmp.initStyle("src", __attrib);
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
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist goals"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "mainGoal"});
    if (mission.completed) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "ChoiceChecked";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // fmt@25946
    // set_text@8414
    while (steps.length > 0) {
      if (steps.length <= 0) {
        s = null;
      }
      s = steps.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "step"});
      // alloc_array@333
      // isStepDone@25947
      if (this.isStepDone(s)) {
      }
      alloc_array([missing expr], 1)[0] = "ChoiceUnchecked";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // isStepDone@25947
      if (this.isStepDone(s)) {
        if (s.props.endText != null) {
        }
      }
      // fmt@25946
      // set_text@8414
    }
    if (hasReward) {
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
    if (hasReward) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "reward"});
      if (m.values.reward != null) {
        if (m.values.reward > 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "money"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          if (m.values.reward == null) {
          } else {
            // string@388
          }
          // __add__@21
          // __add__@21
          // set_text@8414
        }
      }
      if (m.values.rewardAttr != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "xp"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "attr"});
        // get_rewardAttr@2013
        // set_text@8414
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "val"});
        if (m.values.rewardXP == null) {
        } else {
          // string@388
        }
        // __add__@21
        // set_text@8414
      }
      if (m.values.rewardNXT != null) {
        if (m.values.rewardNXT > 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "soft"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "val"});
          if (m.values.rewardNXT == null) {
          } else {
            // string@388
          }
          // __add__@21
          // __add__@21
          // set_text@8414
        }
      }
      // get_loot@2016
      if (get_loot(m.values) != null) {
        // alloc_array@333
        // get_loot@2016
        alloc_array([missing expr], 1)[0] = get_loot(m.values);
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("loot-details", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      }
      // get_rewardCusto@2018
      if (get_rewardCusto(m.values) != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "custo"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "attr"});
        // get_rewardCusto@2018
        // set_text@8414
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = Kind(m.values.rewardCusto);
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("custo-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "val"});
        __attrib = false;
        // initStyle@3802
        tmp.initStyle("enable", __attrib);
      }
    }
    if (!mission.completed) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "actions"});
      // alloc_array@333
      // get@2580
      if (pm.pinned.get(mission.uid)) {
      }
      alloc_array([missing expr], 1)[0] = "MissionPin";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = mission;
      // closure capture
      <construct0>().1 = pm;
      // closure : <none>@25952
      tmp.obj.onClick = (_: other) -> {
        // togglePinMission@25950
        reg0.1.togglePinMission(reg0.0);
      };
    }
    if (mission.completed) {
      // addClass@3794
      this.dom.addClass("completed");
    }
  }

  function fmt(step: <none>, _: other): <none> {
    // get_game@8357
    // formatText@12900
    return this.get_game().state.missionManager.formatText(this.mission, text, step);
  }

  function isStepDone(_: other): Bool {
    if (s.props.end != null) {
      // hasEvent@12924
    }
    if (!this.mission.hasEvent(s.props.end)) {
      if (this.mission.completed) {
      }
    }
    if (!s.props.showCompleted) {
    }
    return true;
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.LootDetails {
  return new ui.win.menu.LootDetails@16237(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  // togglePinMission@25950
  reg0.1.togglePinMission(reg0.0);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.PlayerMissionDetails {
  return new ui.win.menu.PlayerMissionDetails@17695(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  // selectMission@25951
  reg0.1.selectMission(reg0.0);
}

static function <none>(_: other) {
  // togglePinMission@25950
  reg0.1.togglePinMission(reg0.0);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.PlayerMissionList {
  return new ui.win.menu.PlayerMissionList@17703(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: ui.win.menu.PlayerMissions) {
  if (reg0.keptScrollPosY != null) {
    // set_scrollPosY@8302
    reg0.keptScrollPosY = null;
  }
}

static function <none>(_: other, _: Bool) {
  if (!_.1) {
    // get_game@8357
    while (_.2.get_game().state.missionManager.tempPinned.length > 0) {
      if (_.2.get_game().state.missionManager.tempPinned.length <= 0) {
        var tm = null;
      }
      tm = _.2.get_game().state.missionManager.tempPinned.array[0];
      0++;
      if (tm.mid == _.0.uid) {
        // get_game@8357
        // remove@74
      }
    }
  }
  // rebuild@10243
  _.2.rebuild();
  // get_game@8357
  // regularUpdate@14008
  _.2.get_game().ui.missionView.regularUpdate(0.1);
}

