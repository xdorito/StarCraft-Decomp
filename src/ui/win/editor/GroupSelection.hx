// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.editor.GroupSelection extends ui.win.editor.UIElement {
  var flipped: hl.types.ArrayObj;
  var pieces: hl.types.ArrayObj;
  var content: h2d.Flow;
  var title: ui.comp.FmtText;
  var btGroup: ui.comp.Button;
  var topContent: h2d.Flow;
  var leftContent: h2d.Flow;
  var flips: h2d.Flow;
  var flipContainer: h2d.Flow;
  var btFlip: hl.types.ArrayObj;
  var scene: ui.comp.ItemSceneViewer;
  static var ref: domkit.CompGroupSelection;

  static function __constructor__(pieces: ui.win.editor.GroupSelection, parent: hl.types.ArrayObj, _: h2d.Object) {
    // alloc_array@333
    // <none>@334
    this.flipped = <none>(alloc_array([missing expr], 0));
    this.pieces = pieces;
    // __constructor__@15450
    __constructor__(this, parent);
    this.content = null;
    this.title = null;
    this.btGroup = null;
    this.topContent = null;
    this.leftContent = null;
    this.flips = null;
    this.flipContainer = null;
    // alloc_array@333
    // <none>@334
    this.btFlip = <none>(alloc_array([missing expr], 0));
    this.scene = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("group-selection", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("group-selection", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gwindow subwin";
    new dynobj@10325()["id"] = "content";
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.content = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "title";
    new dynobj@10325()["id"] = "title";
    // createNew@3842
    var tmp3 = createNew("fmt-text", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.title = tmp3.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "GroupUnlocked";
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("button", tmp2, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "bt-group"});
    this.btGroup = tmp4.obj;
    // closure : toggleGroupLock@15663
    tmp4.obj.onClick = this.toggleGroupLock;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "top-content"});
    this.topContent = tmp5.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp6 = createNew("flow", tmp5, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "left-content"});
    this.leftContent = tmp6.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "flips";
    new dynobj@10325()["id"] = "flips";
    // createNew@3842
    var tmp7 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.flips = tmp7.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "container";
    new dynobj@10325()["id"] = "flip-container";
    // createNew@3842
    var tmp8 = createNew("flow", tmp7, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.flipContainer = tmp8.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = 0;
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp9 = createNew("flip-button", tmp8, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "btFlip"});
    // push@64
    // closure capture
    <construct0>().0 = 0;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@24255
    tmp9.obj.onClick = (_: other) -> {
      // flipGroup@15662
      reg0.1.flipGroup(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = 1;
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp11 = createNew("flip-button", tmp8, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "btFlip"});
    // push@64
    // closure capture
    <construct0>().0 = 1;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@24256
    tmp11.obj.onClick = (_: other) -> {
      // flipGroup@15662
      reg0.1.flipGroup(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = 2;
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp13 = createNew("flip-button", tmp8, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "btFlip"});
    // push@64
    // closure capture
    <construct0>().0 = 2;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@24257
    tmp13.obj.onClick = (_: other) -> {
      // flipGroup@15662
      reg0.1.flipGroup(reg0.0);
    };
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp15 = createNew("item-scene-viewer", tmp5, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "scene"});
    this.scene = tmp15.obj;
    // syncGroup@15666
    this.syncGroup();
    // syncItemViewer@15664
    this.syncItemViewer();
  }

  function flipGroup(_: Int) {
    if (this.flipped.length <= axis) {
    }
    if (this.flipped.length <= axis) {
      // __expand@84
      this.flipped.__expand(axis);
    }
    this.flipped.array[axis] = !this.flipped.array[axis];
    // get_game@8357
    // playSfx@13683
    // get_editor@15445
    // get_currGroup@15446
    // flipGroup@14869
    this.get_editor().flipGroup(this.get_currGroup(), axis);
    // get_editor@15445
    // update@15168
    this.get_editor().history.update();
    // syncGroup@15666
    this.syncGroup();
    // syncItemViewer@15664
    this.syncItemViewer();
  }

  function toggleGroupLock() {
    // get_currGroup@15446
    if (this.get_currGroup().id == null) {
      // get_editor@15445
      // get_currGroup@15446
      // makeGroup@14845
      this.get_editor().makeGroup(this.get_currGroup());
    } else {
      // get_editor@15445
      // get_currGroup@15446
      // breakGroup@14846
      this.get_editor().breakGroup(this.get_currGroup());
    }
    // syncGroup@15666
    this.syncGroup();
  }

  function syncItemViewer() {
    var obj = new h3d.scene.Object@653(null);
    while (this.pieces.length > 0) {
      if (this.pieces.length <= 0) {
        var p = null;
      }
      p = this.pieces.array[0];
      0++;
      // clone@15448
      // addChild@3909
      obj.addChild(this.clone(p));
    }
    // getBounds@3903
    var c.x = obj.getBounds(null, null).xMin + obj.getBounds(null, null).xMax * 0.5;
    var c.y = obj.getBounds(null, null).yMin + obj.getBounds(null, null).yMax * 0.5;
    var c.z = obj.getBounds(null, null).zMin + obj.getBounds(null, null).zMax * 0.5;
    while (obj.children.length > 0) {
      if (obj.children.length <= 0) {
        var o = null;
      }
      o = obj.children.array[0];
      0++;
      if (o.x != o.x - c.x) {
        if (true) {
          o.flags = o.flags || 1;
        }
        o.flags = o.flags && 1 ^ -1;
        if (true) {
          if (o.flags && 131072 != 0) {
            o.flags = o.flags || 262144;
          }
        }
      }
      o.x = o.x - c.x;
      if (o.y != o.y - c.y) {
        if (true) {
          o.flags = o.flags || 1;
        }
        o.flags = o.flags && 1 ^ -1;
        if (true) {
          if (o.flags && 131072 != 0) {
            o.flags = o.flags || 262144;
          }
        }
      }
      o.y = o.y - c.y;
      if (o.z != o.z - c.z) {
        if (true) {
          o.flags = o.flags || 1;
        }
        o.flags = o.flags && 1 ^ -1;
        if (true) {
          if (o.flags && 131072 != 0) {
            o.flags = o.flags || 262144;
          }
        }
      }
      o.z = o.z - c.z;
    }
    // setObject@15676
    this.scene.setObject(obj);
  }

  function updateFlipButtons(arrows: hl.types.ArrayObj, _: hl.types.ArrayObj) {
    while (this.btFlip.length > 0) {
      var i = 0;
      i++;
      if (this.btFlip.length <= i) {
        var bt = null;
      }
      bt = this.btFlip.array[i];
      if (this.flipped.length <= i) {
      }
      bt.flipped = this.flipped.array[i];
      // redrawIcon@15704
      bt.redrawIcon(corners, arrows);
    }
  }

  function syncGroup() {
    while (this.btFlip.length > 0) {
      var i = 0;
      i++;
      // alloc_array@333
      // <none>@334
      var names = <none>(alloc_array([missing expr], 0));
      while (this.pieces.length > 0) {
        if (this.pieces.length <= 0) {
          var p = null;
        }
        p = this.pieces.array[0];
        0++;
        // canFlip@15000
        if (!p.canFlip(i)) {
          // get_inf@14944
          // push@64
        }
      }
      if (this.btFlip.length <= i) {
      }
      if (names.length == 0) {
      }
      // set_enable@8663
      if (names.length > 0) {
        if (this.btFlip.length <= i) {
        }
        // closure : <none>@24258
        this.btFlip.array[i].getTipContent = () -> {
          return null;
        };
        if (this.btFlip.length <= i) {
        }
        this.btFlip.array[i].tipPosition = [unknown enum variant];
      }
    }
    // get_currGroup@15446
    if (this.get_currGroup().id == null) {
    }
    // set_icon@10286
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // set_text@8414
  }

  function groupHasChanged(): Bool {
    // get_currGroup@15446
    if (this.pieces.length == reg1.get_currGroup().pieces.length) {
      while (this.pieces.length > 0) {
        if (this.pieces.length <= 0) {
        }
        0++;
        // get_currGroup@15446
        while (this.get_currGroup().pieces.length > 0) {
          if (this.get_currGroup().pieces.length <= 0) {
          }
          0++;
          if (this.get_currGroup().pieces.array[0].id == this.pieces.array[0].id) {
            break;
          }
        }
        if (!true) {
          break;
        }
      }
      return true;
    }
    return true;
  }
}

class ui.win.editor.$GroupSelection extends hl.Class {
  var ref: domkit.CompGroupSelection;

  dynamic function __constructor__(parent: hl.types.ArrayObj, _: h2d.Object) {
    // alloc_array@333
    // <none>@334
    this.flipped = <none>(alloc_array([missing expr], 0));
    this.pieces = pieces;
    // __constructor__@15450
    __constructor__(this, parent);
    this.content = null;
    this.title = null;
    this.btGroup = null;
    this.topContent = null;
    this.leftContent = null;
    this.flips = null;
    this.flipContainer = null;
    // alloc_array@333
    // <none>@334
    this.btFlip = <none>(alloc_array([missing expr], 0));
    this.scene = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("group-selection", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("group-selection", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gwindow subwin";
    new dynobj@10325()["id"] = "content";
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.content = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "title";
    new dynobj@10325()["id"] = "title";
    // createNew@3842
    var tmp3 = createNew("fmt-text", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.title = tmp3.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "GroupUnlocked";
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("button", tmp2, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "bt-group"});
    this.btGroup = tmp4.obj;
    // closure : toggleGroupLock@15663
    tmp4.obj.onClick = this.toggleGroupLock;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "top-content"});
    this.topContent = tmp5.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp6 = createNew("flow", tmp5, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "left-content"});
    this.leftContent = tmp6.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "flips";
    new dynobj@10325()["id"] = "flips";
    // createNew@3842
    var tmp7 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.flips = tmp7.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "container";
    new dynobj@10325()["id"] = "flip-container";
    // createNew@3842
    var tmp8 = createNew("flow", tmp7, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.flipContainer = tmp8.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = 0;
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp9 = createNew("flip-button", tmp8, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "btFlip"});
    // push@64
    // closure capture
    <construct0>().0 = 0;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@24255
    tmp9.obj.onClick = (_: other) -> {
      // flipGroup@15662
      reg0.1.flipGroup(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = 1;
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp11 = createNew("flip-button", tmp8, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "btFlip"});
    // push@64
    // closure capture
    <construct0>().0 = 1;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@24256
    tmp11.obj.onClick = (_: other) -> {
      // flipGroup@15662
      reg0.1.flipGroup(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = 2;
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp13 = createNew("flip-button", tmp8, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "btFlip"});
    // push@64
    // closure capture
    <construct0>().0 = 2;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@24257
    tmp13.obj.onClick = (_: other) -> {
      // flipGroup@15662
      reg0.1.flipGroup(reg0.0);
    };
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp15 = createNew("item-scene-viewer", tmp5, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "scene"});
    this.scene = tmp15.obj;
    // syncGroup@15666
    this.syncGroup();
    // syncItemViewer@15664
    this.syncItemViewer();
  }
}

static function <none>(_: other) {
  // flipGroup@15662
  reg0.1.flipGroup(reg0.0);
}

static function <none>(_: other) {
  // flipGroup@15662
  reg0.1.flipGroup(reg0.0);
}

static function <none>(_: other) {
  // flipGroup@15662
  reg0.1.flipGroup(reg0.0);
}

static function <none>(): h2d.Object {
  return null;
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.editor.GroupSelection {
  return new ui.win.editor.GroupSelection@2919(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

