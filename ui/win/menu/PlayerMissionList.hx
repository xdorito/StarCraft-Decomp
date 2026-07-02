// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.PlayerMissionList extends ui.comp.Dropdown {
  static var ref: domkit.CompPlayerMissionList;

  static function __constructor__(pm: ui.win.menu.PlayerMissionList, title: ui.win.menu.PlayerMissions, missions: <none>, parent: hl.types.ArrayObj, _: h2d.Object) {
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

