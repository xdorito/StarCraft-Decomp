// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.tip.$FtlTip extends hl.Class {
  var ref: domkit.CompFtlTip;

  dynamic function __constructor__(nameStr: ent.System, isPathway: <none>, parent: other, _: h2d.Object) {
    isPathway = if (isPathway == null) {
      false;
    } else {
      isPathway;
    };
    this.knownFtoilUsage = -1;
    this.system = system;
    // __constructor__@14182
    __constructor__(this, null, parent);
    var discovered = if (isPathway) {
      true;
    } else {
      // get_game@8357
      // isDiscovered@11312
      this.get_game().me.progress.isDiscovered(system);
    };
    var destinationName1 = if (nameStr != null) {
      nameStr;
    } else {
      if (discovered) {
        system.inf.name;
      } else {
        $Texts.tips_unknown_system;
      };
    };
    // getIdentifier@5549
    var systemId = system.getIdentifier();
    // getName@11646
    var sectorName = system.sector.getName();
    // get_game@8357
    var ship = this.get_game().me.lastShip;
    var error = null;
    // checkPlayerTravelTo@11039
    error = checkPlayerTravelTo(ship, system, isPathway);
    this.hullGauge = null;
    this.ftoilCost = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("ftl-tip", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("ftl-tip", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "rect"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("fmt-text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("fmt-text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sub-title"});
    // __add__@21
    // __add__@21
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("progress-widget", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "hullGauge"});
    this.hullGauge = tmp5.obj;
    if (error != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "errors"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp2 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "error"});
      // formatError@22551
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp6 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ftoil-cost-container"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp7 = createNew("bitmap", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "icon"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp8 = createNew("fmt-text", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "ftoilCost"});
    this.ftoilCost = tmp8.obj;
    var ftlAvailable = true;
    if (error != null) {
      if (error.constructorIndex == 0) {
        if (error.1 != null) {
          if (error.1.length == 11) {
            // string_compare@2484
          }
        }
        if (string_compare(error.1.bytes, "NoFTLActive", error.1.length) != 0) {
          if (error.1 != null) {
            if (error.1.length == 11) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(error.1.bytes, "NoFTLEngine", error.1.length) != 0) {
        } else {
          ftlAvailable = false;
        }
      }
    }
    if (error == null) {
    }
    this.canTravel = false;
    // toggleClass@3797
    this.dom.toggleClass("cant-travel", !this.canTravel);
    // toggleClass@3797
    this.dom.toggleClass("no-ftl", !ftlAvailable);
    // toggleClass@3797
    this.dom.toggleClass("discovered", discovered);
    // toggleClass@3797
    this.dom.toggleClass("unknown", !discovered);
    if (ship.cinematicSystem != null) {
    }
    // get_game@8357
    // isFTLKnown@11315
    if (!this.get_game().me.progress.isFTLKnown(ship.currentSystem, system)) {
    }
    if (!reg15) {
    }
    // toggleClass@3797
    this.dom.toggleClass("unknown-path", false);
    // pollInfo@22554
    this.pollInfo();
  }
}

class ui.comp.tip.FtlTip extends ui.comp.tip.TipContent {
  var system: ent.System;
  var nameStr: <none>;
  var ftoilSound: shiro.audio.SoundObject;
  var knownFtoilUsage: Float;
  var canTravel: Bool;
  var hullGauge: ui.comp.ProgressWidget;
  var ftoilCost: ui.comp.FmtText;
  static var ref: domkit.CompFtlTip;

  static function __constructor__(system: ui.comp.tip.FtlTip, nameStr: ent.System, isPathway: <none>, parent: other, _: h2d.Object) {
    isPathway = if (isPathway == null) {
      false;
    } else {
      isPathway;
    };
    this.knownFtoilUsage = -1;
    this.system = system;
    // __constructor__@14182
    __constructor__(this, null, parent);
    var discovered = if (isPathway) {
      true;
    } else {
      // get_game@8357
      // isDiscovered@11312
      this.get_game().me.progress.isDiscovered(system);
    };
    var destinationName1 = if (nameStr != null) {
      nameStr;
    } else {
      if (discovered) {
        system.inf.name;
      } else {
        $Texts.tips_unknown_system;
      };
    };
    // getIdentifier@5549
    var systemId = system.getIdentifier();
    // getName@11646
    var sectorName = system.sector.getName();
    // get_game@8357
    var ship = this.get_game().me.lastShip;
    var error = null;
    // checkPlayerTravelTo@11039
    error = checkPlayerTravelTo(ship, system, isPathway);
    this.hullGauge = null;
    this.ftoilCost = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("ftl-tip", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("ftl-tip", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "rect"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("fmt-text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("fmt-text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sub-title"});
    // __add__@21
    // __add__@21
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("progress-widget", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "hullGauge"});
    this.hullGauge = tmp5.obj;
    if (error != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "errors"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp2 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "error"});
      // formatError@22551
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp6 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ftoil-cost-container"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp7 = createNew("bitmap", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "icon"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp8 = createNew("fmt-text", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "ftoilCost"});
    this.ftoilCost = tmp8.obj;
    var ftlAvailable = true;
    if (error != null) {
      if (error.constructorIndex == 0) {
        if (error.1 != null) {
          if (error.1.length == 11) {
            // string_compare@2484
          }
        }
        if (string_compare(error.1.bytes, "NoFTLActive", error.1.length) != 0) {
          if (error.1 != null) {
            if (error.1.length == 11) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(error.1.bytes, "NoFTLEngine", error.1.length) != 0) {
        } else {
          ftlAvailable = false;
        }
      }
    }
    if (error == null) {
    }
    this.canTravel = false;
    // toggleClass@3797
    this.dom.toggleClass("cant-travel", !this.canTravel);
    // toggleClass@3797
    this.dom.toggleClass("no-ftl", !ftlAvailable);
    // toggleClass@3797
    this.dom.toggleClass("discovered", discovered);
    // toggleClass@3797
    this.dom.toggleClass("unknown", !discovered);
    if (ship.cinematicSystem != null) {
    }
    // get_game@8357
    // isFTLKnown@11315
    if (!this.get_game().me.progress.isFTLKnown(ship.currentSystem, system)) {
    }
    if (!reg15) {
    }
    // toggleClass@3797
    this.dom.toggleClass("unknown-path", false);
    // pollInfo@22554
    this.pollInfo();
  }

  function formatError(_: other): <none> {
    switch (error.constructorIndex) {
      default:
        // formatError@19029
        return formatError(error);
        var att = error.0;
        var level = error.1;
        // get@532
        return $Texts.tips_ftl_required_attribute_error({level: level, name: $Data.attribute.byId.get(att).name});
        var permit = error.0;
        // get@532
        // formatPermit@20772
        return $Texts.tips_ftl_requires({name: formatPermit($Data.permit.byId.get(permit))});
    }
  }

  function playSound() {
    // get_game@8357
    var ship = this.get_game().me.lastShip;
    // get_game@8357
    // playSfx@13683
    this.ftoilSound = this.get_game().ui.playSfx("UI_FTOilUsage", null);
    // setParam@8254
    this.ftoilSound.setParam("Value", ship.systems.ftoilAdjust);
  }

  function sync(_: h2d.RenderContext) {
    // sync@14180
    this.sync(ctx);
    // pollInfo@22554
    this.pollInfo();
  }

  function pollInfo() {
    // get_game@8357
    var ship = this.get_game().me.lastShip;
    var adjust = ship.systems.ftoilAdjust;
    var displayedHull = if (adjust != this.knownFtoilUsage) {
      this.knownFtoilUsage = adjust;
      // playSound@22552
      this.playSound();
      if (ship.cinematicSystem != null) {
      }
      // getTravelCost@9101
      var cost = ship.getTravelCost(ship.currentSystem, this.system);
      // math_ceil@621
      var used = if (math_ceil(cost * adjust) > ship.systems.ftoil) {
        ship.systems.ftoil;
      } else {
        math_ceil(cost * adjust);
      };
      if (ship.cinematicSystem != null) {
      }
      // calcFTLMaxDamages@9084
      var dmg = ship.calcFTLMaxDamages(ship.currentSystem, this.system);
      // getDelayedClientHullDamage@9029
      var hull = ship.hull + ship.getDelayedClientHullDamage();
      var minDamage = dmg.lowMin * cost * $Const.FTLDamageFactor;
      0;
    } else {
      hull - minDamage;
    };
    // set_progress@13928
    this.hullGauge.delayState = [unknown enum variant];
    this.hullGauge.fromProgress = hull / ship.stats.hull;
    var damageDiff = dmg.highMax - dmg.lowMin * cost * $Const.FTLDamageFactor;
    displayedHull = 0;
    displayedHull = hull - damageDiff;
    // set_overProgress@13929
    if (this.canTravel) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
    }
    // toggleClass@3797
    this.ftoilCost.dom.toggleClass("ftoil-cost-partial", false);
    // itos@24
    // __alloc__@16
    // __add__@21
    // set_text@8414
    // removeClass@3796
    this.ftoilCost.dom.removeClass("ftoil-cost-partial");
  }

  function onRemove() {
    // onRemove@3108
    this.onRemove();
    if (this.ftoilSound != null) {
      // release@8228
      this.ftoilSound.release();
      this.ftoilSound = null;
    }
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.tip.FtlTip {
  return new ui.comp.tip.FtlTip@14393(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

