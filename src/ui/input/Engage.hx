// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.$FloatingLifeBar extends hl.Class {
  var ref: domkit.CompFloatingLifeBar;

  dynamic function __constructor__(parent: ent.Unit, _: h2d.Object) {
    this.unit = unit;
    // __constructor__@8366
    __constructor__(this, parent);
    this.lifeBar = null;
    this.unitName = null;
    this.tag = null;
    this.sight = null;
    this.lockCursor = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("floating-life-bar", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("floating-life-bar", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = unit;
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "lifeBar";
    new dynobj@10325()["id"] = "lifeBar";
    // createNew@3842
    tmp = createNew("life-bar", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.lifeBar = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "extra"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "unitName";
    new dynobj@10325()["id"] = "unitName";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.unitName = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "tag";
    new dynobj@10325()["id"] = "tag";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tag = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sightCont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "sight";
    new dynobj@10325()["id"] = "sight";
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.sight = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "lockCursor";
    new dynobj@10325()["id"] = "lockCursor";
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.lockCursor = tmp.obj;
    // check@14
    var e = if (ent.$Enemy.check(unit)) {
      unit;
    } else {
      null;
    };
    if (e != null) {
      // getName@8884
      // set_text@8414
      // closure : <none>@23350
      // getGroupMembers@23017
      var group = e.getGroupMembers(e.<none>, null);
      if (group.length > 1) {
      }
      // set_visible@3102
      if (this.tag.visible) {
        // indexOf@75
        // fromCharCode@15
        // set_text@8414
      }
    }
  }
}

class ui.input.$Engage extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.lifeBars = <none>(alloc_array([missing expr], 0));
    // __constructor__@13505
    __constructor__(this);
    this.overTargetRule = [unknown enum variant];
    this.autoStop = false;
    this.allowControl = true;
  }
}

class ui.input.FloatingLifeBar extends ui.comp.BaseElement {
  var unit: ent.Unit;
  var lifeBar: ui.comp.u.LifeBar;
  var unitName: ui.comp.FmtText;
  var tag: ui.comp.FmtText;
  var sight: h2d.Bitmap;
  var lockCursor: h2d.Bitmap;
  static var ref: domkit.CompFloatingLifeBar;

  static function __constructor__(unit: ui.input.FloatingLifeBar, parent: ent.Unit, _: h2d.Object) {
    this.unit = unit;
    // __constructor__@8366
    __constructor__(this, parent);
    this.lifeBar = null;
    this.unitName = null;
    this.tag = null;
    this.sight = null;
    this.lockCursor = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("floating-life-bar", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("floating-life-bar", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = unit;
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "lifeBar";
    new dynobj@10325()["id"] = "lifeBar";
    // createNew@3842
    tmp = createNew("life-bar", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.lifeBar = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "extra"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "unitName";
    new dynobj@10325()["id"] = "unitName";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.unitName = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "tag";
    new dynobj@10325()["id"] = "tag";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tag = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sightCont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "sight";
    new dynobj@10325()["id"] = "sight";
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.sight = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "lockCursor";
    new dynobj@10325()["id"] = "lockCursor";
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.lockCursor = tmp.obj;
    // check@14
    var e = if (ent.$Enemy.check(unit)) {
      unit;
    } else {
      null;
    };
    if (e != null) {
      // getName@8884
      // set_text@8414
      // closure : <none>@23350
      // getGroupMembers@23017
      var group = e.getGroupMembers(e.<none>, null);
      if (group.length > 1) {
      }
      // set_visible@3102
      if (this.tag.visible) {
        // indexOf@75
        // fromCharCode@15
        // set_text@8414
      }
    }
  }

  function needRemove(): Bool {
    if (this.unit != null) {
      if (this.unit.hull > 0) {
      }
    }
    if (this.unit.combat != null) {
    }
    return true;
  }

  function sync(_: h2d.RenderContext) {
    // check@14
    var e = if (ent.$Enemy.check(this.unit)) {
      this.unit;
    } else {
      null;
    };
    if (e != null) {
      // get_game@8357
      var isLock = if (this.get_game().me.currentShip._targetLock == e) {
        true;
      } else {
        false;
      };
      // toggleClass@3797
      this.lockCursor.dom.toggleClass("locked", isLock);
      // set_visible@3102
      if (!isLock) {
        // get_game@8357
      }
      if (this.get_game().ctrl.currentOverEntity == e) {
      }
      // set_visible@3102
    }
    // sync@8362
    this.sync(ctx);
  }
}

class ui.input.Engage extends ui.input.Input {
  var lifeBars: hl.types.ArrayObj;

  static function __constructor__(_: ui.input.Engage) {
    // alloc_array@333
    // <none>@334
    this.lifeBars = <none>(alloc_array([missing expr], 0));
    // __constructor__@13505
    __constructor__(this);
    this.overTargetRule = [unknown enum variant];
    this.autoStop = false;
    this.allowControl = true;
  }

  function onCdbReload() {
    // resize@83
    this.lifeBars.resize(0);
  }

  function init() {
    // init@13485
    this.init();
    // syncCombat@42472
    this.syncCombat();
    // refreshSkills@13868
    $Game._inst.ui.skillBar.refreshSkills();
    var target = $Game._inst.me.currentShip._targetLock;
    if (target != null) {
      if (target.hull > 0) {
        // setToolTarget@8914
        $Game._inst.me.currentShip.setToolTarget(TEntity(target.__uid, null, null, null));
      }
    }
  }

  function isOverEnabled(_: ent.Entity): Bool {
    // check@14
    var unit = if (ent.$Unit.check(e)) {
      e;
    } else {
      null;
    };
    if (unit != null) {
    }
    return false;
  }

  function tryCancel(): Bool {
    return false;
  }

  function syncCombat() {
    if ($Game._inst.me.currentShip.combat != null) {
      if ($Game._inst.me.currentShip.combat != null) {
      }
      if (null.participants == null) {
      }
      while (null.participants.array.length > 0) {
        reg12++;
        if (null.participants.array.length <= 0) {
          var p = null;
        }
        p = null.participants.array.array[0];
        if (p != $Game._inst.me.currentShip) {
          // hasLifeBar@42473
          if (!this.hasLifeBar(p)) {
            var lb = new ui.input.FloatingLifeBar@15132(p, null);
            // push@64
            p.model(lb);
          }
        }
      }
    }
  }

  function hasLifeBar(_: ent.Unit): Bool {
    while (this.lifeBars.length > 0) {
      if (this.lifeBars.length <= 0) {
        var lb = null;
      }
      lb = this.lifeBars.array[0];
      0++;
      if (lb.unit == u) {
        return true;
      }
    }
    return false;
  }

  function doRemove() {
    var i = this.lifeBars.length;
    while (i > 0) {
      reg4--;
      if (this.lifeBars.length <= reg4) {
        var lb = null;
      }
      lb = this.lifeBars.array[reg4];
      if (lb != null) {
        if (lb.parent != null) {
          lb.parent.visible(lb);
        }
      }
      if (lb.unit != null) {
        lb.unit.model(null);
      }
    }
    // rebuild@10243
    $Game._inst.ui.skillBar.rebuild();
    // setToolTarget@8914
    $Game._inst.me.currentShip.setToolTarget(null);
  }

  function update(_: Float) {
    // update@13504
    this.update(dt);
    if ($Game._inst.me.currentShip.combat == null) {
      // cancel@13499
      this.cancel();
      return;
    }
    var i = this.lifeBars.length;
    while (i > 0) {
      reg11--;
      if (this.lifeBars.length <= reg11) {
        var lifeBar = null;
      }
      lifeBar = this.lifeBars.array[reg11];
      // needRemove@23347
      if (lifeBar.needRemove()) {
        if (lifeBar != null) {
          if (lifeBar.parent != null) {
            lifeBar.parent.visible(lifeBar);
          }
        }
        // remove@74
      }
    }
    // syncCombat@42472
    this.syncCombat();
  }
}

static function <none>(m: ent.Enemy, _: ent.Enemy): Bool {
  if (reg1.model.kind == m.model.kind) {
  }
  return false;
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.input.FloatingLifeBar {
  return new ui.input.FloatingLifeBar@15132(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

