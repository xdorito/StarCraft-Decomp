// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.TargetLock extends ui.Window {
  var target: ent.Unit;
  var discovered: Bool;
  var engaged: Bool;
  var pressedTime: Float;
  var model: ui.comp.FmtText;
  var hullBar: ui.comp.u.LifeBar;
  var engageDist: ui.comp.FmtText;
  var unlockContent: h2d.Flow;
  var unlockText: ui.comp.FmtText;
  var engageContent: h2d.Flow;
  var engageBmp: h2d.Bitmap;
  var engageText: ui.comp.FmtText;
  static var ref: domkit.CompTargetLock;

  static function __constructor__(target: ui.win.ship.TargetLock, _: ent.Unit) {
    this.engaged = false;
    this.discovered = false;
    this.target = target;
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    // init@10236
    this.init();
    this.model = null;
    this.hullBar = null;
    this.engageDist = null;
    this.unlockContent = null;
    this.unlockText = null;
    this.engageContent = null;
    this.engageBmp = null;
    this.engageText = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("target-lock", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("target-lock", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "model";
    new dynobj@10325()["id"] = "model";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.model = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this.target;
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "hull-bar";
    new dynobj@10325()["id"] = "hull-bar";
    // createNew@3842
    tmp = createNew("life-bar", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.hullBar = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "engage-dist";
    new dynobj@10325()["id"] = "engage-dist";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.engageDist = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "key-info-bg";
    new dynobj@10325()["id"] = "unlockContent";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.unlockContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "unlock-text";
    new dynobj@10325()["id"] = "unlock-text";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.unlockText = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "key-info-bg";
    new dynobj@10325()["id"] = "engageContent";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.engageContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "engageBmp"});
    this.engageBmp = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "engage-text";
    new dynobj@10325()["id"] = "engage-text";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.engageText = tmp.obj;
    // set_text@8414
    // get_game@8357
    // getKeyCode@4949
    // get@532
    // set_text@8414
    // get_game@8357
    // getKeyCode@4949
    // set_text@8414
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    if (!this.discovered) {
      // get_game@8357
      // isKnownTarget@12251
      if (this.get_game().discovery.isKnownTarget(this.target)) {
        // set_text@8414
        this.discovered = true;
      }
    }
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
      // rawDistance@5420
    }
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
      // getEngageDist@8889
    }
    var dist = 0;
    dist = null - null * $Const.DISTANCE_TO_NANOPARSEC;
    // fmtDistance@514
    // set_text@8414
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
      if (this.get_game().me.currentShip.combat != null) {
      }
    }
    if (null != null) {
    }
    if (null != this.engaged) {
      // get_game@8357
      if (this.get_game().me.currentShip != null) {
        if (this.get_game().me.currentShip.combat != null) {
        }
      }
      this.engaged = null;
    }
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
      // canAggro@9099
    }
    if (null) {
    }
    var canAggro = if (!this.engaged) {
      true;
    } else {
      false;
    };
    if (canAggro) {
    }
    // set_visible@3102
    if (canAggro) {
    }
    if (dist == 0) {
    }
    if (this.engageContent.visible) {
      if (!this.engaged) {
        // get_game@8357
        // isDown@4951
        if (this.get_game().isDown("Engage")) {
          // get_game@8357
          // getFocus@3074
        }
      }
    }
    if (this.get_game().sevents.getFocus() == null) {
      this.pressedTime = this.pressedTime + dt;
      // get_game@8357
      if (this.get_game().me.currentShip != null) {
        // engageWith@8966
        this.get_game().me.currentShip.engageWith(this.target);
      }
    } else {
      this.pressedTime = 0;
    }
    this.engageBmp.posChanged = true;
    this.engageBmp.scaleX = this.pressedTime;
  }
}

class ui.win.ship.$TargetLock extends hl.Class {
  var ref: domkit.CompTargetLock;

  dynamic function __constructor__(_: ent.Unit) {
    this.engaged = false;
    this.discovered = false;
    this.target = target;
    // __constructor__@10257
    __constructor__(this);
  }
}

