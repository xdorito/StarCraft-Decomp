// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.hud.ResourceHud extends ui.comp.BaseElement {
  var res: ent.PlanetResource;
  var hud: ui.comp.Hud;
  var skill: <none>;
  var icon: ui.comp.BeaconIcon;
  var label: ui.comp.FmtText;
  var progress: ui.comp.ProgressBar;
  var info: ui.comp.FmtText;
  static var ref: domkit.CompResourceHud;

  static function __constructor__(r: ui.comp.hud.ResourceHud, parent: ent.PlanetResource, _: h2d.Object) {
    this.skill = "Empty";
    // __constructor__@8366
    __constructor__(this, parent);
    // set_enableInteractive@8338
    // set_visible@3102
    this.icon = null;
    this.label = null;
    this.progress = null;
    this.info = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("resource-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("resource-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "icon";
    new dynobj@10325()["id"] = "icon";
    // createNew@3842
    var tmp1 = createNew("beacon-icon", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.icon = tmp1.obj;
    // set_large@8703
    // set_discovered@8704
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("bitmap", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "deco a"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("bitmap", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "deco b"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("bitmap", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "deco c"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("bitmap", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "deco d"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "label";
    new dynobj@10325()["id"] = "label";
    // createNew@3842
    var tmp6 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.label = tmp6.obj;
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = null;
    alloc_array([missing expr], 3)[1] = 0;
    alloc_array([missing expr], 3)[2] = 1;
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "progress";
    new dynobj@10325()["id"] = "progress";
    // createNew@3842
    var tmp7 = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), new dynobj@10325());
    this.progress = tmp7.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "info";
    new dynobj@10325()["id"] = "info";
    // createNew@3842
    var tmp8 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.info = tmp8.obj;
    // setResource@8368
    this.setResource(r);
    // setSkill@8369
    this.setSkill("Mine");
  }

  function sync(_: h2d.RenderContext) {
    if (this.hud == null) {
      // check@14
      if (ui.comp.$Hud.check(this.parent)) {
      }
      this.hud = null;
    }
    if (this.res != null) {
      if (this.res.obj != null) {
        if (this.res.obj.flags && 4 != 0) {
        }
      }
    }
    if (!true) {
      // isAtRange@8181
    }
    if (!this.res.isAtRange(null, $Const.DisplayResHudShipRangeScale)) {
      if (this.hud != null) {
      }
      if (null) {
        this.hud.alpha = 0;
        this.hud.alphaTarget = 0;
        // set_visible@3102
      }
      return;
    }
    // sync@8362
    this.sync(ctx);
    if (this.hud != null) {
      // isVisible@8371
      var show = this.isVisible();
      if (show) {
        // set_visible@3102
      }
      if (show) {
      }
      this.hud.alphaTarget = 0;
      // get_game@8357
      // isOfType@387
      if (isOfType(this.get_game().persoCtrl.currentInput, ui.input.$ExtractorPlacement)) {
      }
      if (this.hud.isGalaxy) {
        this.hud.offsetX = -30;
      } else {
        this.hud.offsetZ = 30;
      }
    }
    // onVisible@8372
    this.onVisible();
  }

  function setResource(_: ent.PlanetResource) {
    // set_visible@3102
    this.res = r;
    if (r != null) {
      // set_visible@3102
      // set_kind@8701
      // isType@8195
      if (r.isType(1)) {
        // set_visible@3102
        // set_text@8414
      }
      // set_visible@3102
      // onVisible@8372
      this.onVisible();
    } else {
      // set_visible@3102
      // set_kind@8701
      // set_visible@3102
    }
  }

  function setSkill(_: <none>) {
    if (this.skill == k) {
      return;
    }
    this.skill = k;
    if (k != null) {
      if (k.length == 11) {
        // string_compare@2484
      }
    }
    if (string_compare(k.bytes, "FluidGather", k.length) != 0) {
      if (k != null) {
        if (k.length == 4) {
          // string_compare@2484
        }
      }
      if (string_compare(k.bytes, "Mine", k.length) != 0) {
        if (k != null) {
          if (k.length == 13) {
            // string_compare@2484
          }
        }
        if (string_compare(k.bytes, "MiningMissile", k.length) != 0) {
          if (k != null) {
            if (k.length == 4) {
              // string_compare@2484
            }
          }
        }
      }
    }
    if (string_compare(k.bytes, "Scan", k.length) != 0) {
      // setClassKind@3806
      this.dom.setClassKind("skill", null);
    } else {
      // setClassKind@3806
      this.dom.setClassKind("skill", "mine");
      // setClassKind@3806
      this.dom.setClassKind("skill", "scan");
    }
  }

  function updateProgress(_: Float) {
    if (this.visible) {
      value = 1;
      // set_value@8689
    }
    // toggleClass@3797
    this.dom.toggleClass("progress", false);
  }

  function isVisible(): Bool {
    if (this.res == null) {
      return false;
    }
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
      // isMeTargeted@8182
    }
    if (!this.res.isMeTargeted()) {
      // get_game@8357
      // isOfType@387
    }
    if (!isOfType(this.get_game().persoCtrl.currentInput, ui.input.$ExtractorPlacement)) {
    }
    return true;
  }

  function onVisible() {
    if (this.res == null) {
      return;
    }
    // getName@8177
    // set_text@8414
    // updateMiningTierStyle@8373
    this.updateMiningTierStyle();
    if (this.skill != "Mine") {
    }
    if (this.skill == "MiningMissile") {
      // get_miningProgress@8150
      // getMiningTime@8208
      // updateProgress@8370
      this.updateProgress(this.res.get_miningProgress() / this.res.getMiningTime());
    }
  }

  function updateMiningTierStyle() {
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
      // get_game@8357
      // clientIsResourceScanned@11361
      if (this.get_game().me.progress.clientIsResourceScanned(this.res)) {
        // isDeposit@8165
        if (!this.res.isDeposit()) {
          // get_game@8357
          // getMiningTier@8864
          var tier = this.get_game().me.currentShip.getMiningTier();
          // getTierStatus@8203
          var status = this.res.getTierStatus(tier);
          // enumConstructor@16378
          // toLowerCase@1
          // setClassKind@3806
          this.dom.setClassKind("mining-tier-style", enumConstructor(status).toLowerCase());
        }
      }
    }
  }

  function isPlacingExtractor(): Bool {
    // get_game@8357
    // isOfType@387
    return isOfType(this.get_game().persoCtrl.currentInput, ui.input.$ExtractorPlacement);
  }
}

class ui.comp.hud.$ResourceHud extends hl.Class {
  var ref: domkit.CompResourceHud;

  dynamic function __constructor__(parent: ent.PlanetResource, _: h2d.Object) {
    this.skill = "Empty";
    // __constructor__@8366
    __constructor__(this, parent);
    // set_enableInteractive@8338
    // set_visible@3102
    this.icon = null;
    this.label = null;
    this.progress = null;
    this.info = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("resource-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("resource-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "icon";
    new dynobj@10325()["id"] = "icon";
    // createNew@3842
    var tmp1 = createNew("beacon-icon", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.icon = tmp1.obj;
    // set_large@8703
    // set_discovered@8704
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("bitmap", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "deco a"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("bitmap", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "deco b"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("bitmap", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "deco c"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("bitmap", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "deco d"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "label";
    new dynobj@10325()["id"] = "label";
    // createNew@3842
    var tmp6 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.label = tmp6.obj;
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = null;
    alloc_array([missing expr], 3)[1] = 0;
    alloc_array([missing expr], 3)[2] = 1;
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "progress";
    new dynobj@10325()["id"] = "progress";
    // createNew@3842
    var tmp7 = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), new dynobj@10325());
    this.progress = tmp7.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "info";
    new dynobj@10325()["id"] = "info";
    // createNew@3842
    var tmp8 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.info = tmp8.obj;
    // setResource@8368
    this.setResource(r);
    // setSkill@8369
    this.setSkill("Mine");
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.hud.ResourceHud {
  return new ui.comp.hud.ResourceHud@1769(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

