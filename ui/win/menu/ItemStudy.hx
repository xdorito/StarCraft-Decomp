// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.ItemStudy extends ui.comp.Element {
  static var ref: domkit.CompItemStudy;

  static function __constructor__(item: ui.win.menu.ItemStudy, study: st.ItemBase, parent: other, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(reg4, parent);
    // get_game@8357
    // getAttribute@11331
    // isZero@18879
    var hasScience = !reg4.get_game().me.progress.getAttribute("Science", null).isZero();
    // alloc_array@333
    // <none>@334
    var levels = <none>(alloc_array([missing expr], 0));
    // get_game@8357
    // getKind@6667
    // getScienceItemLevel@11407
    var currentLevel = reg4.get_game().me.progress.getScienceItemLevel(item.getKind(), null);
    // get_game@8357
    // getKind@6667
    // getScienceItemLevel@11407
    var processLevel = reg4.get_game().me.progress.getScienceItemLevel(item.getKind(), true);
    while (study.props.scienceLevels.length > 0) {
      if (study.props.scienceLevels.length <= 0) {
        var l = null;
      }
      l = study.props.scienceLevels.array[0];
      var i = 0;
      i++;
      // get_game@8357
      // getKind@6667
      // getSciencePermit@11415
      if (currentLevel > i) {
      }
      if (processLevel > i) {
      }
      if (i > processLevel) {
      }
      if ({locked: false, need: l.count, permit: reg4.get_game().me.progress.getSciencePermit(item.getKind(), i), status: [unknown enum variant]}.permit == null) {
        break;
      }
      // push@64
    }
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("item-study", reg4, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("item-study", null);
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    if (!hasScience) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
    while (levels.length > 0) {
      if (levels.length <= 0) {
        var lvl = null;
      }
      lvl = levels.array[0];
      0++;
      if (hasScience) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // enumConstructor@16378
        // toLowerCase@1
        // __add__@21
        if (lvl.locked) {
        }
        // __add__@21
        // appendClasses@3805
        tmp.appendClasses("level-entry " + enumConstructor(lvl.status).toLowerCase() + "", null);
        // closure capture
        <construct0>().0 = lvl;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@24384
        tmp.obj.onClick = (_: other) -> {
          if (!reg0.0.locked) {
            // get_game@8357
            // openPermit@13730
            reg0.1.get_game().ui.openPermit(reg0.0.permit.id);
          }
        };
        if (lvl.permit.requires.length <= 0) {
        }
        if (lvl.permit.requires.array[0] != null) {
        }
        // alloc_array@333
        if (null == null) {
        }
        // getCache@17608
        alloc_array([missing expr], 1)[0] = getCache(null);
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "pname"});
        // formatPermit@20772
        // set_text@8414
        if (lvl.status == [unknown enum variant]) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "needs"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
        if (lvl.status == [unknown enum variant]) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "progress"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
      }
    }
  }
}

