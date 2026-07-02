// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.$UnitTargetPositioning extends hl.Class {
  var ref: domkit.CompUnitTargetPositioning;

  dynamic function __constructor__(parent: ent.Unit, _: h2d.Object) {
    this.unit = u;
    // __constructor__@8366
    __constructor__(reg3, parent);
    this.targetName = null;
    this.positioning = null;
    this.phase = null;
    // alloc_array@333
    // <none>@334
    this.cont = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.exitPos = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.affinity = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.coeff = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.score = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.cumulated = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.cumulatedNorm = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("unit-target-positioning", reg3, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("unit-target-positioning", null);
    }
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "target-name"});
    this.targetName = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "positioning"});
    this.positioning = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "phase"});
    this.phase = tmp.obj;
    var i = 0;
    while (3 > i) {
      i++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "exit";
      new dynobj@10325()["id"] = "cont";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "exitPos"});
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "affinity"});
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "coeff"});
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "score"});
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "cumulated"});
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "cumulatedNorm"});
      // push@64
    }
    // closure capture
    <construct0>().0 = u;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@27489
    // registerBind@8360
    reg3.registerBind((_: other) -> {
      var c = reg0.0.combat;
      if (c != null) {
      }
      if (reg0.0._targetLock != null) {
        // __add__@21
        // set_text@8414
        if (c.positioningOverride != [unknown enum variant]) {
        }
        // fmtPositioning@20546
        // __add__@21
        // set_text@8414
        // string@388
        // __add__@21
        // __add__@21
        // fmt@504
        // __add__@21
        // __add__@21
        // fmt@504
        // __add__@21
        // set_text@8414
        var isTransition = if (c.phaseKind == [unknown enum variant]) {
          true;
        } else {
          false;
        };
        while (reg0.1.cont.length > 0) {
          if (reg0.1.cont.length <= 0) {
            var comp = null;
          }
          comp = reg0.1.cont.array[0];
          0++;
        }
        if (isTransition) {
          if (c.exitPositionings == null) {
          }
          while (c.exitPositionings.array.length > 0) {
            if (c.exitPositionings.array.length <= 0) {
              var exit = null;
            }
            exit = c.exitPositionings.array.array[0];
            var i = 0;
            i++;
            if (reg0.1.exitPos.length <= i) {
            }
            // fmtPositioning@20546
            // set_text@8414
            if (reg0.1.affinity.length <= reg33) {
            }
            // ftos@618
            // __alloc__@16
            // __add__@21
            // set_text@8414
            if (reg0.1.coeff.length <= reg33) {
            }
            // fmt@504
            // __add__@21
            // set_text@8414
            if (reg0.1.score.length <= reg33) {
            }
            // fmt@504
            // __add__@21
            // set_text@8414
            if (reg0.1.cumulated.length <= reg33) {
            }
            // fmt@504
            // __add__@21
            // set_text@8414
            if (reg0.1.cumulatedNorm.length <= reg33) {
            }
            // fmt@504
            // __add__@21
            // set_text@8414
          }
        }
      } else {
        // set_text@8414
        // set_text@8414
        // set_text@8414
      }
    });
  }
}

class ui.win.ship.$ShipElement extends hl.Class {
  var ref: domkit.CompShipElement;

  dynamic function __constructor__(parent: ent.Unit, _: h2d.Object) {
    this.t = 0;
    this.unit = unit;
    // __constructor__@8366
    __constructor__(this, parent);
    this.title = null;
    this.tfAgility = null;
    this.tfCM = null;
    this.stanceSelect = null;
    this.tfWantSpeed = null;
    this.tfCurrSpeed = null;
    this.tfMaxSpeed = null;
    this.content = null;
    this.bg = null;
    this.wantSpeed = null;
    this.currSpeed = null;
    this.sepLeft = null;
    this.sepMiddle = null;
    this.sepRight = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("ship-element", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("ship-element", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "title";
    new dynobj@10325()["id"] = "title";
    // createNew@3842
    var tmp1 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.title = tmp1.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "stat";
    new dynobj@10325()["id"] = "tf-agility";
    // createNew@3842
    var tmp2 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tfAgility = tmp2.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "stat";
    new dynobj@10325()["id"] = "tf-CM";
    // createNew@3842
    var tmp3 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tfCM = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("select", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "stanceSelect"});
    this.stanceSelect = tmp4.obj;
    // closure : onStanceChange@20549
    tmp4.obj.onChange = this.onStanceChange;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "speed";
    new dynobj@10325()["id"] = "tf-want-speed";
    // createNew@3842
    var tmp5 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tfWantSpeed = tmp5.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "speed";
    new dynobj@10325()["id"] = "tf-curr-speed";
    // createNew@3842
    var tmp6 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tfCurrSpeed = tmp6.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "speed";
    new dynobj@10325()["id"] = "tf-max-speed";
    // createNew@3842
    var tmp7 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tfMaxSpeed = tmp7.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "content";
    new dynobj@10325()["id"] = "content";
    // createNew@3842
    var tmp8 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.content = tmp8.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "sep";
    new dynobj@10325()["id"] = "bg";
    // createNew@3842
    var tmp9 = createNew("bitmap", tmp8, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.bg = tmp9.obj;
    // fromColor@8485
    // set_tile@10266
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "sep";
    new dynobj@10325()["id"] = "want-speed";
    // createNew@3842
    var tmp10 = createNew("bitmap", tmp8, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.wantSpeed = tmp10.obj;
    // fromColor@8485
    // set_tile@10266
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "sep";
    new dynobj@10325()["id"] = "curr-speed";
    // createNew@3842
    var tmp11 = createNew("bitmap", tmp8, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.currSpeed = tmp11.obj;
    // fromColor@8485
    // set_tile@10266
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "sep";
    new dynobj@10325()["id"] = "sep-left";
    // createNew@3842
    var tmp12 = createNew("bitmap", tmp8, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.sepLeft = tmp12.obj;
    // fromColor@8485
    // set_tile@10266
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "sep";
    new dynobj@10325()["id"] = "sep-middle";
    // createNew@3842
    var tmp13 = createNew("bitmap", tmp8, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.sepMiddle = tmp13.obj;
    // fromColor@8485
    // set_tile@10266
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "sep";
    new dynobj@10325()["id"] = "sep-right";
    // createNew@3842
    var tmp14 = createNew("bitmap", tmp8, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.sepRight = tmp14.obj;
    // fromColor@8485
    // set_tile@10266
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = unit;
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp15 = createNew("combat-timeline", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    var count = 0;
    var selected = -1;
    while ($Data.skill.all.length > 0) {
      reg35++;
      if ($Data.skill.all.length <= 0) {
        var s = null;
      }
      s = $Data.skill.all.array[0];
      if (s.props.flags && 1 << 9 == 0) {
        continue;
      }
      var text = new ui.comp.FmtText@1123(null);
      if (s.id == null) {
      }
      // __add__@21
      // set_text@8414
      // add@18917
      this.stanceSelect.add(text);
      if (unit.combat != null) {
      }
      if (null == s.id) {
        selected = count;
      }
      selected++;
    }
    // set_index@18921
  }
}

class ui.win.ship.$CombatDebug extends hl.Class {
  var ref: domkit.CompCombatDebug;

  dynamic function __constructor__(_: ent.Ship) {
    // alloc_array@333
    // <none>@334
    this.positioningElements = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.elements = <none>(alloc_array([missing expr], 0));
    this.ship = ship;
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.ship.$CombatTimeline extends hl.Class {
  var ref: domkit.CompCombatTimeline;

  dynamic function __constructor__(parent: ent.Unit, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("combat-timeline", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("combat-timeline", null);
    }
    // closure capture
    <construct0>().0 = u;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@20560
    // registerBind@8360
    this.registerBind((_: other) -> {
      if (reg0.0.combat == null) {
        return;
      }
      if (reg0.1.skillStateTextMap == null) {
        reg0.1.skillStateTextMap = new haxe.ds.StringMap@137();
        while (reg0.0.combat.skillInfos.length > 0) {
          if (reg0.0.combat.skillInfos.length <= 0) {
            var s = null;
          }
          s = reg0.0.combat.skillInfos.array[0];
          0++;
          var info = new ui.SkillInfo@2532(s.kind, null, null);
          var icon = new ui.win.ship.SkillIcon@2938(info, [unknown enum variant], reg0.1);
          icon.disableOver = true;
          // addClass@3794
          icon.dom.addClass("combat-skill");
          var txt = new ui.comp.FmtText@1123(icon);
          // set@533
          reg0.1.skillStateTextMap.set(s.kind, txt);
        }
      }
      while (reg0.0.combat.skillInfos.length > 0) {
        if (reg0.0.combat.skillInfos.length <= 0) {
          s = null;
        }
        s = reg0.0.combat.skillInfos.array[0];
        0++;
        // get@532
        txt = reg0.1.skillStateTextMap.get(s.kind);
        if (txt == null) {
          continue;
        }
        // getSkillState@10928
        var state = reg0.0.combat.getSkillState(s.kind);
        // isSkillInSustain@10926
        var hasSustain = reg0.0.combat.isSkillInSustain(s.kind);
        // fmtCombatSkillState@20558
        // set_text@8414
      }
    });
  }
}

class ui.win.ship.CombatDebug extends ui.Window {
  var ship: ent.Ship;
  var elements: hl.types.ArrayObj;
  var positioningElements: hl.types.ArrayObj;
  var shipElementCont: h2d.Flow;
  var positioning: h2d.Flow;
  var targetingMe: h2d.Flow;
  static var ref: domkit.CompCombatDebug;

  static function __constructor__(ship: ui.win.ship.CombatDebug, _: ent.Ship) {
    // alloc_array@333
    // <none>@334
    this.positioningElements = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.elements = <none>(alloc_array([missing expr], 0));
    this.ship = ship;
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    // init@10236
    this.init();
    this.shipElementCont = null;
    this.positioning = null;
    this.targetingMe = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("combat-debug", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("combat-debug", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "shipElementCont"});
    this.shipElementCont = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "positioning";
    new dynobj@10325()["id"] = "positioning";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.positioning = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gscroll";
    new dynobj@10325()["id"] = "targeting-me";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.targetingMe = tmp.obj;
    // resize@83
    this.elements.resize(0);
    // push@64
    // resize@83
    this.positioningElements.resize(0);
    var p = new ui.win.ship.UnitTargetPositioning@12901(this.ship, null);
    // addChildAt@8323
    this.positioning.addChildAt(p, 0);
    // push@64
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    // get_game@8357
    if (this.get_game().varWatcherView != null) {
    }
    if ($Main.PREFS.debugCombat) {
    }
    // set_visible@10235
    var maxSpeed = 0;
    while (this.elements.length > 0) {
      if (this.elements.length <= 0) {
        var e = null;
      }
      e = this.elements.array[0];
      0++;
      maxSpeed = e.unit.<field118>();
    }
    while (this.elements.length > 0) {
      if (this.elements.length <= 0) {
        e = null;
      }
      e = this.elements.array[0];
      0++;
      // redraw@20550
      e.redraw(maxSpeed, dt);
    }
  }

  function regularUpdate(_: Float) {
    // regularUpdate@10252
    this.regularUpdate(dt);
    // getUnits@20545
    var units = this.getUnits();
    while (units.length > 0) {
      if (units.length <= 0) {
        var u = null;
      }
      u = units.array[0];
      0++;
      while (this.elements.length > 0) {
        if (this.elements.length <= 0) {
        }
        0++;
        if (this.elements.array[0].unit == u) {
          break;
        }
      }
      if (!true) {
        // push@64
      }
      while (this.positioningElements.length > 0) {
        if (this.positioningElements.length <= 0) {
        }
        0++;
        if (this.positioningElements.array[0].unit == u) {
          break;
        }
      }
      if (!true) {
        // push@64
      }
    }
    while (this.elements.length > 0) {
      if (this.elements.length <= 0) {
        var e = null;
      }
      e = this.elements.array[0];
      0++;
      if (e.unit == this.ship) {
        continue;
      }
      while (units.length > 0) {
        if (units.length <= 0) {
        }
        0++;
        if (units.array[0] == e.unit) {
          break;
        }
      }
      if (!true) {
        if (e != null) {
          if (e.parent != null) {
            e.parent.visible(e);
          }
        }
        // remove@74
      }
    }
    while (this.positioningElements.length > 0) {
      if (this.positioningElements.length <= 0) {
        e = null;
      }
      e = this.positioningElements.array[0];
      0++;
      if (e.unit == this.ship) {
        continue;
      }
      while (reg13.length > 0) {
        if (reg13.length <= 0) {
        }
        0++;
        if (reg13.array[0] == e.unit) {
          break;
        }
      }
      if (!true) {
        if (e != null) {
          if (e.parent != null) {
            e.parent.visible(e);
          }
        }
        // remove@74
      }
    }
  }

  function getUnits(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var result = <none>(alloc_array([missing expr], 0));
    var dmin = $Const.ShipRadarDetectDistance;
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
    if (this.get_game().me.persona.cinematicSystem != null) {
    }
    // getAllUnits@5545
    if (this.get_game().me.persona.currentSystem.getAllUnits() == null) {
    }
    while (this.get_game().me.persona.currentSystem.getAllUnits().array.length > 0) {
      reg18++;
      if (this.get_game().me.persona.currentSystem.getAllUnits().array.length <= 0) {
        var u = null;
      }
      u = this.get_game().me.persona.currentSystem.getAllUnits().array.array[0];
      if (u == this.ship) {
        continue;
      }
      if (u._targetLock == null) {
        if (this.ship._targetLock != u) {
          continue;
        }
      }
      // rawDistanceSq@5421
      // indexOf@75
      if (0 > result.indexOf(u, null)) {
        // push@64
      }
    }
    return result;
  }
}

class ui.win.ship.UnitTargetPositioning extends ui.comp.BaseElement {
  var unit: ent.Unit;
  var targetName: ui.comp.FmtText;
  var positioning: ui.comp.FmtText;
  var phase: ui.comp.FmtText;
  var cont: hl.types.ArrayObj;
  var exitPos: hl.types.ArrayObj;
  var affinity: hl.types.ArrayObj;
  var coeff: hl.types.ArrayObj;
  var score: hl.types.ArrayObj;
  var cumulated: hl.types.ArrayObj;
  var cumulatedNorm: hl.types.ArrayObj;
  static var ref: domkit.CompUnitTargetPositioning;

  static function __constructor__(u: ui.win.ship.UnitTargetPositioning, parent: ent.Unit, _: h2d.Object) {
    this.unit = u;
    // __constructor__@8366
    __constructor__(reg3, parent);
    this.targetName = null;
    this.positioning = null;
    this.phase = null;
    // alloc_array@333
    // <none>@334
    this.cont = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.exitPos = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.affinity = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.coeff = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.score = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.cumulated = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.cumulatedNorm = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("unit-target-positioning", reg3, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("unit-target-positioning", null);
    }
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "target-name"});
    this.targetName = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "positioning"});
    this.positioning = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "phase"});
    this.phase = tmp.obj;
    var i = 0;
    while (3 > i) {
      i++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "exit";
      new dynobj@10325()["id"] = "cont";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "exitPos"});
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "affinity"});
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "coeff"});
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "score"});
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "cumulated"});
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "cumulatedNorm"});
      // push@64
    }
    // closure capture
    <construct0>().0 = u;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@27489
    // registerBind@8360
    reg3.registerBind((_: other) -> {
      var c = reg0.0.combat;
      if (c != null) {
      }
      if (reg0.0._targetLock != null) {
        // __add__@21
        // set_text@8414
        if (c.positioningOverride != [unknown enum variant]) {
        }
        // fmtPositioning@20546
        // __add__@21
        // set_text@8414
        // string@388
        // __add__@21
        // __add__@21
        // fmt@504
        // __add__@21
        // __add__@21
        // fmt@504
        // __add__@21
        // set_text@8414
        var isTransition = if (c.phaseKind == [unknown enum variant]) {
          true;
        } else {
          false;
        };
        while (reg0.1.cont.length > 0) {
          if (reg0.1.cont.length <= 0) {
            var comp = null;
          }
          comp = reg0.1.cont.array[0];
          0++;
        }
        if (isTransition) {
          if (c.exitPositionings == null) {
          }
          while (c.exitPositionings.array.length > 0) {
            if (c.exitPositionings.array.length <= 0) {
              var exit = null;
            }
            exit = c.exitPositionings.array.array[0];
            var i = 0;
            i++;
            if (reg0.1.exitPos.length <= i) {
            }
            // fmtPositioning@20546
            // set_text@8414
            if (reg0.1.affinity.length <= reg33) {
            }
            // ftos@618
            // __alloc__@16
            // __add__@21
            // set_text@8414
            if (reg0.1.coeff.length <= reg33) {
            }
            // fmt@504
            // __add__@21
            // set_text@8414
            if (reg0.1.score.length <= reg33) {
            }
            // fmt@504
            // __add__@21
            // set_text@8414
            if (reg0.1.cumulated.length <= reg33) {
            }
            // fmt@504
            // __add__@21
            // set_text@8414
            if (reg0.1.cumulatedNorm.length <= reg33) {
            }
            // fmt@504
            // __add__@21
            // set_text@8414
          }
        }
      } else {
        // set_text@8414
        // set_text@8414
        // set_text@8414
      }
    });
  }

  function fmtPositioning(addOverride: other, _: other): <none> {
    addOverride = if (addOverride == null) {
      false;
    } else {
      addOverride;
    };
    // enumConstructor@16378
    var str = enumConstructor(pos);
    if (addOverride) {
      // __add__@21
      str = str + " (Override)";
    }
    return str;
  }
}

class ui.win.ship.ShipElement extends ui.comp.BaseElement {
  var unit: ent.Unit;
  var t: Float;
  var title: ui.comp.FmtText;
  var tfAgility: ui.comp.FmtText;
  var tfCM: ui.comp.FmtText;
  var stanceSelect: ui.comp.Select;
  var tfWantSpeed: ui.comp.FmtText;
  var tfCurrSpeed: ui.comp.FmtText;
  var tfMaxSpeed: ui.comp.FmtText;
  var content: h2d.Flow;
  var bg: h2d.Bitmap;
  var wantSpeed: h2d.Bitmap;
  var currSpeed: h2d.Bitmap;
  var sepLeft: h2d.Bitmap;
  var sepMiddle: h2d.Bitmap;
  var sepRight: h2d.Bitmap;
  static var ref: domkit.CompShipElement;

  static function __constructor__(unit: ui.win.ship.ShipElement, parent: ent.Unit, _: h2d.Object) {
    this.t = 0;
    this.unit = unit;
    // __constructor__@8366
    __constructor__(this, parent);
    this.title = null;
    this.tfAgility = null;
    this.tfCM = null;
    this.stanceSelect = null;
    this.tfWantSpeed = null;
    this.tfCurrSpeed = null;
    this.tfMaxSpeed = null;
    this.content = null;
    this.bg = null;
    this.wantSpeed = null;
    this.currSpeed = null;
    this.sepLeft = null;
    this.sepMiddle = null;
    this.sepRight = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("ship-element", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("ship-element", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "title";
    new dynobj@10325()["id"] = "title";
    // createNew@3842
    var tmp1 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.title = tmp1.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "stat";
    new dynobj@10325()["id"] = "tf-agility";
    // createNew@3842
    var tmp2 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tfAgility = tmp2.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "stat";
    new dynobj@10325()["id"] = "tf-CM";
    // createNew@3842
    var tmp3 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tfCM = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("select", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "stanceSelect"});
    this.stanceSelect = tmp4.obj;
    // closure : onStanceChange@20549
    tmp4.obj.onChange = this.onStanceChange;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "speed";
    new dynobj@10325()["id"] = "tf-want-speed";
    // createNew@3842
    var tmp5 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tfWantSpeed = tmp5.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "speed";
    new dynobj@10325()["id"] = "tf-curr-speed";
    // createNew@3842
    var tmp6 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tfCurrSpeed = tmp6.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "speed";
    new dynobj@10325()["id"] = "tf-max-speed";
    // createNew@3842
    var tmp7 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tfMaxSpeed = tmp7.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "content";
    new dynobj@10325()["id"] = "content";
    // createNew@3842
    var tmp8 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.content = tmp8.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "sep";
    new dynobj@10325()["id"] = "bg";
    // createNew@3842
    var tmp9 = createNew("bitmap", tmp8, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.bg = tmp9.obj;
    // fromColor@8485
    // set_tile@10266
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "sep";
    new dynobj@10325()["id"] = "want-speed";
    // createNew@3842
    var tmp10 = createNew("bitmap", tmp8, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.wantSpeed = tmp10.obj;
    // fromColor@8485
    // set_tile@10266
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "sep";
    new dynobj@10325()["id"] = "curr-speed";
    // createNew@3842
    var tmp11 = createNew("bitmap", tmp8, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.currSpeed = tmp11.obj;
    // fromColor@8485
    // set_tile@10266
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "sep";
    new dynobj@10325()["id"] = "sep-left";
    // createNew@3842
    var tmp12 = createNew("bitmap", tmp8, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.sepLeft = tmp12.obj;
    // fromColor@8485
    // set_tile@10266
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "sep";
    new dynobj@10325()["id"] = "sep-middle";
    // createNew@3842
    var tmp13 = createNew("bitmap", tmp8, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.sepMiddle = tmp13.obj;
    // fromColor@8485
    // set_tile@10266
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "sep";
    new dynobj@10325()["id"] = "sep-right";
    // createNew@3842
    var tmp14 = createNew("bitmap", tmp8, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.sepRight = tmp14.obj;
    // fromColor@8485
    // set_tile@10266
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = unit;
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp15 = createNew("combat-timeline", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    var count = 0;
    var selected = -1;
    while ($Data.skill.all.length > 0) {
      reg35++;
      if ($Data.skill.all.length <= 0) {
        var s = null;
      }
      s = $Data.skill.all.array[0];
      if (s.props.flags && 1 << 9 == 0) {
        continue;
      }
      var text = new ui.comp.FmtText@1123(null);
      if (s.id == null) {
      }
      // __add__@21
      // set_text@8414
      // add@18917
      this.stanceSelect.add(text);
      if (unit.combat != null) {
      }
      if (null == s.id) {
        selected = count;
      }
      selected++;
    }
    // set_index@18921
  }

  function onStanceChange(_: Int) {
    // getObject@18918
    var text = this.stanceSelect.getObject(index);
    // setCombatStance@8957
    this.unit.setCombatStance(text.text);
  }

  function redraw(dt: Float, _: Float) {
    var xMax = 400;
    var scale = xMax / maxSpeed;
    var unitMaxSpeed = this.unit.<field118>();
    if (this.unit._targetLock != null) {
    }
    var sp = unitMaxSpeed;
    sp = null;
    if (this.unit.combat != null) {
      var cst = $Const.Combat_EquilibriumSpeed_Ratio;
      // getCombatMinSpeed@8890
      sp = sp * cst + 1 - cst * this.unit.getCombatMinSpeed();
    }
    this.bg.posChanged = true;
    this.bg.scaleX = sp * scale;
    this.wantSpeed.posChanged = true;
    this.wantSpeed.scaleX = sp * scale;
    this.currSpeed.posChanged = true;
    this.currSpeed.scaleX = sp * scale;
    // getCombatMinSpeed@8890
    this.sepMiddle.posChanged = true;
    this.sepMiddle.x = this.unit.getCombatMinSpeed() * scale;
    this.sepRight.posChanged = true;
    this.sepRight.x = reg16 * scale;
    // check@14
    if (ui.win.ship.$CombatDebug.check(this.parent)) {
    }
    if (null != null) {
    }
    if (null == this.unit) {
    }
    // toggleClass@3797
    this.dom.toggleClass("targeted", false);
    this.t = this.t - dt;
    this.t = 0.15;
    // getAgility@8866
    // fmt@504
    // split@7
    if (fmt(this.unit.getAgility(null), 3 + 1, null, null, null).split(".").length <= 1) {
    }
    while (3 - fmt(this.unit.getAgility(null), 3 + 1, null, null, null).split(".").array[1].length > 0) {
      0++;
      // __add__@21
    }
    // __add__@21
    // set_text@8414
    // getCombatManeuvering@8867
    // fmt@504
    // split@7
    if (fmt(this.unit.getCombatManeuvering(), 3 + 1, null, null, null).split(".").length <= 1) {
    }
    while (3 - fmt(this.unit.getCombatManeuvering(), 3 + 1, null, null, null).split(".").array[1].length > 0) {
      0++;
      // __add__@21
    }
    // __add__@21
    // set_text@8414
    // fmt@504
    // split@7
    if (fmt(sp, 3 + 1, null, null, null).split(".").length <= 1) {
    }
    while (3 - fmt(sp, 3 + 1, null, null, null).split(".").array[1].length > 0) {
      0++;
      // __add__@21
    }
    // set_text@8414
    // fmt@504
    // split@7
    if (fmt(this.unit.maxSpeed * this.unit.thrust, 3 + 1, null, null, null).split(".").length <= 1) {
    }
    while (3 - fmt(this.unit.maxSpeed * this.unit.thrust, 3 + 1, null, null, null).split(".").array[1].length > 0) {
      0++;
      // __add__@21
    }
    // set_text@8414
    // fmt@504
    // split@7
    if (fmt(reg16, 3 + 1, null, null, null).split(".").length <= 1) {
    }
    while (3 - fmt(reg16, 3 + 1, null, null, null).split(".").array[1].length > 0) {
      0++;
      // __add__@21
    }
    // set_text@8414
  }

  function fmtSpeed(_: Float): <none> {
    var digits = 3;
    // fmt@504
    var str = fmt(v, digits + 1, null, null, null);
    // split@7
    if (str.split(".").length <= 1) {
    }
    var len = str.split(".").array[1].length;
    var i = 0;
    while (digits - len > i) {
      i++;
      // __add__@21
      str = str + "0";
    }
    return str;
  }
}

class ui.win.ship.CombatTimeline extends ui.comp.BaseElement {
  var skillStateTextMap: haxe.ds.StringMap;
  static var ref: domkit.CompCombatTimeline;

  static function __constructor__(u: ui.win.ship.CombatTimeline, parent: ent.Unit, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("combat-timeline", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("combat-timeline", null);
    }
    // closure capture
    <construct0>().0 = u;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@20560
    // registerBind@8360
    this.registerBind((_: other) -> {
      if (reg0.0.combat == null) {
        return;
      }
      if (reg0.1.skillStateTextMap == null) {
        reg0.1.skillStateTextMap = new haxe.ds.StringMap@137();
        while (reg0.0.combat.skillInfos.length > 0) {
          if (reg0.0.combat.skillInfos.length <= 0) {
            var s = null;
          }
          s = reg0.0.combat.skillInfos.array[0];
          0++;
          var info = new ui.SkillInfo@2532(s.kind, null, null);
          var icon = new ui.win.ship.SkillIcon@2938(info, [unknown enum variant], reg0.1);
          icon.disableOver = true;
          // addClass@3794
          icon.dom.addClass("combat-skill");
          var txt = new ui.comp.FmtText@1123(icon);
          // set@533
          reg0.1.skillStateTextMap.set(s.kind, txt);
        }
      }
      while (reg0.0.combat.skillInfos.length > 0) {
        if (reg0.0.combat.skillInfos.length <= 0) {
          s = null;
        }
        s = reg0.0.combat.skillInfos.array[0];
        0++;
        // get@532
        txt = reg0.1.skillStateTextMap.get(s.kind);
        if (txt == null) {
          continue;
        }
        // getSkillState@10928
        var state = reg0.0.combat.getSkillState(s.kind);
        // isSkillInSustain@10926
        var hasSustain = reg0.0.combat.isSkillInSustain(s.kind);
        // fmtCombatSkillState@20558
        // set_text@8414
      }
    });
  }

  function fmtCombatSkillState(hasSustain: other, _: Bool): <none> {
    if (state == null) {
      return "";
    }
    switch (state.constructorIndex) {
      case 0:
        var str = "Cd";
      case 1:
        str = "R";
      case 2:
        str = "C";
      case 3:
        str = "B";
    }
    if (hasSustain) {
      // __add__@21
      str = str + " S";
    }
    return str;
  }
}

static function <none>(_: other) {
  if (reg0.0.combat == null) {
    return;
  }
  if (reg0.1.skillStateTextMap == null) {
    reg0.1.skillStateTextMap = new haxe.ds.StringMap@137();
    while (reg0.0.combat.skillInfos.length > 0) {
      if (reg0.0.combat.skillInfos.length <= 0) {
        var s = null;
      }
      s = reg0.0.combat.skillInfos.array[0];
      0++;
      var info = new ui.SkillInfo@2532(s.kind, null, null);
      var icon = new ui.win.ship.SkillIcon@2938(info, [unknown enum variant], reg0.1);
      icon.disableOver = true;
      // addClass@3794
      icon.dom.addClass("combat-skill");
      var txt = new ui.comp.FmtText@1123(icon);
      // set@533
      reg0.1.skillStateTextMap.set(s.kind, txt);
    }
  }
  while (reg0.0.combat.skillInfos.length > 0) {
    if (reg0.0.combat.skillInfos.length <= 0) {
      s = null;
    }
    s = reg0.0.combat.skillInfos.array[0];
    0++;
    // get@532
    txt = reg0.1.skillStateTextMap.get(s.kind);
    if (txt == null) {
      continue;
    }
    // getSkillState@10928
    var state = reg0.0.combat.getSkillState(s.kind);
    // isSkillInSustain@10926
    var hasSustain = reg0.0.combat.isSkillInSustain(s.kind);
    // fmtCombatSkillState@20558
    // set_text@8414
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.CombatTimeline {
  return new ui.win.ship.CombatTimeline@12912(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.ShipElement {
  return new ui.win.ship.ShipElement@12902(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  var c = reg0.0.combat;
  if (c != null) {
  }
  if (reg0.0._targetLock != null) {
    // __add__@21
    // set_text@8414
    if (c.positioningOverride != [unknown enum variant]) {
    }
    // fmtPositioning@20546
    // __add__@21
    // set_text@8414
    // string@388
    // __add__@21
    // __add__@21
    // fmt@504
    // __add__@21
    // __add__@21
    // fmt@504
    // __add__@21
    // set_text@8414
    var isTransition = if (c.phaseKind == [unknown enum variant]) {
      true;
    } else {
      false;
    };
    while (reg0.1.cont.length > 0) {
      if (reg0.1.cont.length <= 0) {
        var comp = null;
      }
      comp = reg0.1.cont.array[0];
      0++;
    }
    if (isTransition) {
      if (c.exitPositionings == null) {
      }
      while (c.exitPositionings.array.length > 0) {
        if (c.exitPositionings.array.length <= 0) {
          var exit = null;
        }
        exit = c.exitPositionings.array.array[0];
        var i = 0;
        i++;
        if (reg0.1.exitPos.length <= i) {
        }
        // fmtPositioning@20546
        // set_text@8414
        if (reg0.1.affinity.length <= reg33) {
        }
        // ftos@618
        // __alloc__@16
        // __add__@21
        // set_text@8414
        if (reg0.1.coeff.length <= reg33) {
        }
        // fmt@504
        // __add__@21
        // set_text@8414
        if (reg0.1.score.length <= reg33) {
        }
        // fmt@504
        // __add__@21
        // set_text@8414
        if (reg0.1.cumulated.length <= reg33) {
        }
        // fmt@504
        // __add__@21
        // set_text@8414
        if (reg0.1.cumulatedNorm.length <= reg33) {
        }
        // fmt@504
        // __add__@21
        // set_text@8414
      }
    }
  } else {
    // set_text@8414
    // set_text@8414
    // set_text@8414
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.UnitTargetPositioning {
  return new ui.win.ship.UnitTargetPositioning@12901(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

