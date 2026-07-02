// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.$FlightRadarEntry extends hl.Class {
  var ref: domkit.CompFlightRadarEntry;

  dynamic function __constructor__(discovered: ent.Unit, parent: other, _: h2d.Object) {
    if (discovered == null) {
    }
    this.skillStates = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.skillIcons = <none>(alloc_array([missing expr], 0));
    this.unit = unit;
    if (false) {
      this.discoveryProgress = 1;
    }
    // __constructor__@8666
    __constructor__(this, parent);
    this.unitName = null;
    this.tag = null;
    this.posIcon = null;
    this.value = null;
    this.nextPosIcon = null;
    this.scanProgress = null;
    this.hullBar = null;
    this.hull = null;
    this.skills = null;
    this.lockIcon = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("flight-radar-entry", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("flight-radar-entry", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "first-row"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "unitName";
    new dynobj@10325()["id"] = "unitName";
    // createNew@3842
    var tmp3 = createNew("fmt-text", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.unitName = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "tag";
    new dynobj@10325()["id"] = "tag";
    // createNew@3842
    var tmp4 = createNew("fmt-text", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tag = tmp4.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("icon", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "posIcon"});
    this.posIcon = tmp5.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "value";
    new dynobj@10325()["id"] = "value";
    // createNew@3842
    var tmp6 = createNew("fmt-text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.value = tmp6.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp7 = createNew("icon", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "nextPosIcon"});
    this.nextPosIcon = tmp7.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "scan-progress";
    new dynobj@10325()["id"] = "scan-progress";
    // createNew@3842
    var tmp8 = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.scanProgress = tmp8.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp9 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "second-row"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = unit;
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "hull-bar";
    new dynobj@10325()["id"] = "hull-bar";
    // createNew@3842
    var tmp10 = createNew("life-bar", tmp9, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.hullBar = tmp10.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "hull";
    new dynobj@10325()["id"] = "hull";
    // createNew@3842
    var tmp11 = createNew("fmt-text", tmp9, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.hull = tmp11.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "skills";
    new dynobj@10325()["id"] = "skills";
    // createNew@3842
    var tmp12 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.skills = tmp12.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "LockWarning";
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp13 = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "lockIcon"});
    this.lockIcon = tmp13.obj;
    // updateContent@23300
    this.updateContent();
  }
}

class ui.win.ship.$FlightRadar extends hl.Class {
  var ref: domkit.CompFlightRadar;

  dynamic function __constructor__() {
    if (this.onRebuild == null) {
      // closure : onRebuild@23287
      this.onRebuild = this.onRebuild;
    }
    // alloc_array@333
    // <none>@334
    this.entries = <none>(alloc_array([missing expr], 0));
    // __constructor__@10257
    __constructor__(this);
    // set_text@8414
  }
}

class ui.win.ship.$FlightRadarUnitHud extends hl.Class {
  var ref: domkit.CompFlightRadarUnitHud;

  dynamic function __constructor__(parent: ent.Unit, _: h2d.Object) {
    this.unit = unit;
    // get_game@8357
    if (unit.<field106>().faction != null) {
    }
    // get@532
    // getTile@13707
    this.factionTile = this.get_game().ui.getTile($Data.faction.byId.get("Players").icon);
    // __constructor__@19691
    __constructor__(this, this.factionTile, unit.shieldGfx(), unit, 0, parent);
    this.sight = null;
    this.lockCursor = null;
    this.highlightOver = null;
    this.highlightKey = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("flight-radar-unit-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("flight-radar-unit-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sight-cont"});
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
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "highlight-over";
    new dynobj@10325()["id"] = "highlight-over";
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.highlightOver = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "highlight-key";
    new dynobj@10325()["id"] = "highlight-key";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.highlightKey = tmp.obj;
    // set_text@8414
    // enableArrow@19693
    this.enableArrow();
  }
}

class ui.win.ship.$FlightRadarGroupHud extends hl.Class {
  var ref: domkit.CompFlightRadarGroupHud;

  dynamic function __constructor__(parent: ent.Enemy, _: h2d.Object) {
    // __constructor__@23306
    __constructor__(this, leader, parent);
    this.count = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("flight-radar-group-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("flight-radar-group-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "count";
    new dynobj@10325()["id"] = "count";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.count = tmp.obj;
    // getGroupMembers@23017
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // set_text@8414
  }
}

class ui.win.ship.$FlightRadarArrowInfo extends hl.Class {
  var ref: domkit.CompFlightRadarArrowInfo;

  dynamic function __constructor__(iconTile: ent.Unit, parent: h2d.Tile, _: h2d.Object) {
    this.unit = unit;
    // __constructor__@8366
    __constructor__(this, parent);
    this.distance = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("flight-radar-arrow-info", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("flight-radar-arrow-info", null);
    }
    if (iconTile != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "icon"});
      // set_src@18779
      set_src(tmp.obj, iconTile);
      // initStyle@3802
      tmp.initStyle("src", iconTile);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "distance";
    new dynobj@10325()["id"] = "distance";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.distance = tmp.obj;
  }
}

class ui.win.ship.FlightRadar extends ui.Window {
  var highlight: ent.Unit;
  var pingSystem: ent.System;
  var pingPoint: h3d.VectorImpl;
  var entries: hl.types.ArrayObj;
  var radarIcon: ui.comp.Icon;
  var fightIcon: ui.comp.Icon;
  var entryCont: h2d.Flow;
  var lockText: ui.comp.FmtText;
  static var ref: domkit.CompFlightRadar;

  dynamic function onRebuild() {
    while (this.entries.length > 0) {
      if (this.entries.length <= 0) {
        var e = null;
      }
      e = this.entries.array[0];
      0++;
      // addChild@3103
      this.entryCont.addChild(e);
    }
  }

  static function __constructor__(_: ui.win.ship.FlightRadar) {
    if (this.onRebuild == null) {
      // closure : onRebuild@23287
      this.onRebuild = this.onRebuild;
    }
    // alloc_array@333
    // <none>@334
    this.entries = <none>(alloc_array([missing expr], 0));
    // __constructor__@10257
    __constructor__(this);
    // set_text@8414
  }

  function get_entryCount(): Int {
    return this.entries.length;
  }

  function init() {
    // init@10236
    this.init();
    this.radarIcon = null;
    this.fightIcon = null;
    this.entryCont = null;
    this.lockText = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("flight-radar", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("flight-radar", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "header"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "RadarList";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "radarIcon"});
    this.radarIcon = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "FightList";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "fightIcon"});
    this.fightIcon = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "entry-cont";
    new dynobj@10325()["id"] = "entry-cont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.entryCont = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "lock-text";
    new dynobj@10325()["id"] = "lock-text";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.lockText = tmp.obj;
  }

  function regularUpdate(_: Float) {
    // regularUpdate@10252
    this.regularUpdate(dt);
    // getUnitsToPing@23295
    // pingUnits@23296
    this.pingUnits(this.getUnitsToPing($Const.ShipAutoDetectDistance, null), true);
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
      // get_game@8357
    }
    if (this.parent != null) {
      this.parent.visible(this);
    }
    if (this.pingSystem != null) {
      // get_game@8357
      if (this.get_game().me.currentShip.cinematicSystem != null) {
      }
      if (this.get_game().me.currentShip.currentSystem != this.pingSystem) {
      }
    }
    if (false) {
      if (this.parent != null) {
        this.parent.visible(this);
      }
      return;
    }
    // get_game@8357
    if (this.get_game().me.currentShip.combat == null) {
    }
    // set_visible@3102
    // set_visible@3102
    // get_game@8357
    if (this.get_game().me.currentShip.combat != null) {
    }
    // toggleClass@3797
    this.dom.toggleClass("engaged", false);
    if (this.entries != null) {
      var i = this.entries.length;
      while (i > 0) {
        reg23--;
        if (this.entries.length <= reg23) {
          var e = null;
        }
        e = this.entries.array[reg23];
        // needRemove@23299
        if (e.needRemove()) {
          // clearUnit@23292
          this.clearUnit(e.unit);
          continue;
        }
        // update@23298
        e.update(dt);
      }
      while (this.entries.length > 0) {
        if (this.entries.length <= 0) {
          var entry = null;
        }
        entry = this.entries.array[0];
        0++;
        var u = entry.unit;
        // check@14
        if (ent.$Enemy.check(u)) {
          e = u;
        }
        e = null;
        if (e == null) {
          if (u.hud != null) {
            // getHud@5399
          }
          if (u.getHud(ui.win.ship.$FlightRadarUnitHud) == null) {
            u.model(new ui.win.ship.FlightRadarUnitHud@15051(u, null));
          }
          break;
        }
        if (e != null) {
          if (e.group == e) {
          }
        }
        if (null) {
          // get_game@8357
          // rawDistance@5420
          var dist = e.rawDistance(this.get_game().me.currentShip);
          if (e.hud != null) {
            // getHud@5399
          }
          if (e.getHud(ui.win.ship.$FlightRadarGroupHud) != null) {
            // getGroupMembers@23017
            var members = e.getGroupMembers(null, null);
            while (members.length > 0) {
              if (members.length <= 0) {
                var m = null;
              }
              m = members.array[0];
              0++;
              // initHud@23008
              m.initHud(new ui.win.ship.FlightRadarUnitHud@15051(m, null));
            }
          }
          break;
          if (e.hud != null) {
            // getHud@5399
          }
          if (e.getHud(ui.win.ship.$FlightRadarGroupHud) == null) {
            // initHud@23008
            e.initHud(new ui.win.ship.FlightRadarGroupHud@15052(e, null));
            // getGroupMembers@23017
            members = e.getGroupMembers(null, false);
            while (members.length > 0) {
              if (members.length <= 0) {
                m = null;
              }
              m = members.array[0];
              0++;
              // removeHud@5401
              m.removeHud();
            }
          }
        }
        // get_game@8357
        if (this.get_game().me.currentShip.combat != null) {
          if (e != null) {
            if (e.combat != null) {
            }
          }
          // get_game@8357
          if (this.get_game().me.currentShip.combat != null) {
          }
          if (null == null) {
          }
        }
        // set_visible@3102
      }
    }
    // alloc_array@333
    // <none>@334
    while (this.entries.length > 0) {
      if (this.entries.length <= 0) {
      }
      0++;
      if (this.entries.array[0].visible) {
        // push@64
      }
    }
    var selectable = <none>(alloc_array([missing expr], 0));
    if (selectable.length > 1) {
      var dx = 0;
      // isPressed@15801
      if (isPressed(34)) {
        dx = 1;
      }
      // isPressed@15801
      if (isPressed(33)) {
        dx = -1;
      }
      if (dx != 0) {
        var currIndex = -1;
        while (selectable.length > 0) {
          if (selectable.length <= 0) {
            e = null;
          }
          e = selectable.array[0];
          i = 0;
          i++;
          // get_game@8357
          if (e.unit == this.get_game().me.currentShip._targetLock) {
            currIndex = i;
            break;
          }
        }
        currIndex = if (currIndex == -1) {
          0;
        } else {
          currIndex + dx;
        };
        if (0 > currIndex) {
          currIndex = selectable.length - 1;
        }
        currIndex = currIndex % selectable.length;
        if (selectable.length <= currIndex) {
        }
        // targetChange@23290
        this.targetChange(selectable.array[currIndex].unit);
      }
    }
    // get_game@8357
    // getFocus@3074
    if (this.get_game().sevents.getFocus() == null) {
      // get_game@8357
      // isPressed@4950
      if (this.get_game().isPressed("Action", null)) {
        // get_game@8357
        if (this.get_game().me.currentShip != null) {
        }
        var target = if (null == this.highlight) {
          null;
        } else {
          this.highlight;
        };
        // get_game@8357
        if (this.get_game().me.currentShip != null) {
          if (this.get_game().me.currentShip.combat != null) {
          }
        }
        if (null) {
        }
        if (target != null) {
          if (target.combat != null) {
            if (target != null) {
            }
            if (null == null) {
              // check@14
              e = if (ent.$Enemy.check(target)) {
                target;
              } else {
                null;
              };
              if (e != null) {
                if (e.group != e) {
                }
              }
              if (null) {
                target = e.group;
              }
            }
            // targetChange@23290
            this.targetChange(target);
          }
        }
      }
      // get_game@8357
      // isPressed@4950
      if (this.get_game().isPressed("TargetChange", null)) {
        dist = 1000000000;
        var t = null;
        while (selectable.length > 0) {
          if (selectable.length <= 0) {
            e = null;
          }
          e = selectable.array[0];
          0++;
          // get_game@8357
          // rawDistance@5420
          var d = e.unit.rawDistance(this.get_game().me.currentShip);
          dist = d;
          t = e.unit;
        }
        if (t != null) {
          // get_game@8357
          if (this.get_game().me.currentShip != null) {
          }
          if (t != null) {
          }
        }
        if (false) {
          // targetChange@23290
          this.targetChange(t);
        }
      }
    }
    if (selectable != null) {
    }
    if (null != null) {
    }
    if (null > 0) {
    }
    // set_visible@10235
  }

  function targetChange(_: ent.Unit) {
    // get_game@8357
    if (target != null) {
    }
    // setTargetLock@8956
    this.get_game().me.currentShip.setTargetLock(null);
  }

  function onRemove() {
    // onRemove@10245
    this.onRemove();
    // clearUnits@23293
    this.clearUnits();
  }

  function clearUnit(_: ent.Unit) {
    // removeHud@5401
    u.removeHud();
    // removeEntry@23294
    this.removeEntry(u);
  }

  function clearUnits() {
    // copy@78
    while (this.entries.copy().length > 0) {
      if (this.entries.copy().length <= 0) {
        var e = null;
      }
      e = this.entries.copy().array[0];
      0++;
      // clearUnit@23292
      this.clearUnit(e.unit);
    }
  }

  function removeEntry(_: ent.Unit) {
    var i = this.entries.length;
    while (i > 0) {
      reg5--;
      if (this.entries.length <= reg5) {
        var entry = null;
      }
      entry = this.entries.array[reg5];
      if (entry != null) {
        if (entry.unit == u) {
          if (entry != null) {
            if (entry.parent != null) {
              entry.parent.visible(entry);
            }
          }
          // remove@74
          return;
        }
      }
    }
  }

  function getUnitsToPing(filter: other, _: Function): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var result = <none>(alloc_array([missing expr], 0));
    var game = $Game._inst;
    if (game.me.currentShip == null) {
      return result;
    }
    var dmin = if (distance != null) {
      distance;
    } else {
      $Const.ShipRadarDetectDistance;
    };
    if (game.me.currentShip != null) {
    }
    if (game.me.persona.cinematicSystem != null) {
    }
    // getAllUnits@5545
    if (game.me.persona.currentSystem.getAllUnits() == null) {
    }
    while (game.me.persona.currentSystem.getAllUnits().array.length > 0) {
      reg23++;
      if (game.me.persona.currentSystem.getAllUnits().array.length <= 0) {
        var u = null;
      }
      u = game.me.persona.currentSystem.getAllUnits().array.array[0];
      if (u == game.me.currentShip) {
        continue;
      }
      if (filter != null) {
        if (!filter(u)) {
          continue;
        }
      }
      // rawDistance@5420
      var d = u.rawDistance(game.me.currentShip);
      // check@14
      if (ent.$Enemy.check(u)) {
        var e = u;
      }
      e = null;
      if (e != null) {
        // getGroupMembers@23017
        var members = e.getGroupMembers(null, null);
        while (members.length > 0) {
          if (members.length <= 0) {
            var m = null;
          }
          m = members.array[0];
          0++;
          // indexOf@75
          if (0 > result.indexOf(m, null)) {
            // push@64
          }
        }
      }
      // indexOf@75
      if (0 > result.indexOf(u, null)) {
        // push@64
      }
    }
    return result;
  }

  function pingUnits(discovered: hl.types.ArrayObj, _: other) {
    if (discovered == null) {
    }
    if (units == null) {
      return;
    }
    while (units.length > 0) {
      if (units.length <= 0) {
        var u = null;
      }
      u = units.array[0];
      0++;
      while (this.entries.length > 0) {
        if (this.entries.length <= 0) {
        }
        0++;
        if (this.entries.array[0].unit == u) {
          break;
        }
      }
      if (true) {
        continue;
      }
      // push@64
    }
  }

  function ping(filter: other, _: Function) {
    if (showFx == null) {
    }
    if (true) {
      // get_game@8357
      // radarFx@9385
      this.get_game().me.currentShip.fx.radarFx(null);
    }
    // getUnitsToPing@23295
    var units = this.getUnitsToPing(null, filter);
    if (units.length == 0) {
      return;
    }
    // get_game@8357
    if (this.get_game().me.currentShip.cinematicSystem != null) {
    }
    this.pingSystem = this.get_game().me.currentShip.currentSystem;
    // get_game@8357
    this.pingPoint = new h3d.VectorImpl@664(this.get_game().me.currentShip.x, this.get_game().me.currentShip.y, this.get_game().me.currentShip.z);
    // pingUnits@23296
    this.pingUnits(units, null);
  }
}

class ui.win.ship.FlightRadarEntry extends ui.comp.Element {
  var unit: ent.Unit;
  var discoveryProgress: Float;
  var skillIcons: hl.types.ArrayObj;
  var skillStates: haxe.ds.StringMap;
  var unitName: ui.comp.FmtText;
  var tag: ui.comp.FmtText;
  var posIcon: ui.comp.Icon;
  var value: ui.comp.FmtText;
  var nextPosIcon: ui.comp.Icon;
  var scanProgress: ui.comp.ProgressBar;
  var hullBar: ui.comp.u.LifeBar;
  var hull: ui.comp.FmtText;
  var skills: h2d.Flow;
  var lockIcon: ui.comp.Icon;
  static var ref: domkit.CompFlightRadarEntry;

  static function __constructor__(unit: ui.win.ship.FlightRadarEntry, discovered: ent.Unit, parent: other, _: h2d.Object) {
    if (discovered == null) {
    }
    this.skillStates = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.skillIcons = <none>(alloc_array([missing expr], 0));
    this.unit = unit;
    if (false) {
      this.discoveryProgress = 1;
    }
    // __constructor__@8666
    __constructor__(this, parent);
    this.unitName = null;
    this.tag = null;
    this.posIcon = null;
    this.value = null;
    this.nextPosIcon = null;
    this.scanProgress = null;
    this.hullBar = null;
    this.hull = null;
    this.skills = null;
    this.lockIcon = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("flight-radar-entry", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("flight-radar-entry", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "first-row"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "unitName";
    new dynobj@10325()["id"] = "unitName";
    // createNew@3842
    var tmp3 = createNew("fmt-text", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.unitName = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "tag";
    new dynobj@10325()["id"] = "tag";
    // createNew@3842
    var tmp4 = createNew("fmt-text", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tag = tmp4.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("icon", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "posIcon"});
    this.posIcon = tmp5.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "value";
    new dynobj@10325()["id"] = "value";
    // createNew@3842
    var tmp6 = createNew("fmt-text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.value = tmp6.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp7 = createNew("icon", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "nextPosIcon"});
    this.nextPosIcon = tmp7.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "scan-progress";
    new dynobj@10325()["id"] = "scan-progress";
    // createNew@3842
    var tmp8 = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.scanProgress = tmp8.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp9 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "second-row"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = unit;
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "hull-bar";
    new dynobj@10325()["id"] = "hull-bar";
    // createNew@3842
    var tmp10 = createNew("life-bar", tmp9, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.hullBar = tmp10.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "hull";
    new dynobj@10325()["id"] = "hull";
    // createNew@3842
    var tmp11 = createNew("fmt-text", tmp9, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.hull = tmp11.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "skills";
    new dynobj@10325()["id"] = "skills";
    // createNew@3842
    var tmp12 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.skills = tmp12.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "LockWarning";
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp13 = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "lockIcon"});
    this.lockIcon = tmp13.obj;
    // updateContent@23300
    this.updateContent();
  }

  function update(_: Float) {
    if (this.unit != null) {
    }
    if (this.parent != null) {
      this.parent.visible(this);
    }
    // get_game@8357
    // isKnownTarget@12251
    if (!this.get_game().discovery.isKnownTarget(this.unit)) {
      // get_game@8357
      // get_game@8357
      // getDiscoveryTime@12253
      this.discoveryProgress = this.discoveryProgress + dt * this.get_game().state.gameSpeed / this.get_game().discovery.getDiscoveryTime(this.unit);
      // set_visible@3102
      // set_value@8689
      // get_game@8357
      // setKnownTarget@12252
      this.get_game().discovery.setKnownTarget(this.unit);
      // updateContent@23300
      this.updateContent();
    }
    if (this.skillIcons.length == 0) {
      if (this.unit.combat != null) {
        while (this.unit.combat.skillInfos.length > 0) {
          if (this.unit.combat.skillInfos.length <= 0) {
            var s = null;
          }
          s = this.unit.combat.skillInfos.array[0];
          0++;
          var info = new ui.SkillInfo@2532(s.kind, null, null);
          var icon = new ui.win.ship.SkillIcon@2938(info, [unknown enum variant], this.skills);
          icon.disableOver = true;
          // addClass@3794
          icon.dom.addClass("combat-skill");
          // push@64
          // set@533
          this.skillStates.set(s.kind, s.state);
        }
      }
    }
  }

  function needRemove(): Bool {
    // get_game@8357
    if (this.unit.<field122>(this.get_game().me.currentShip)) {
    }
    if (this.unit.hull > 0) {
    }
    return true;
  }

  function updateContent() {
    // check@14
    var e = if (ent.$Enemy.check(this.unit)) {
      this.unit;
    } else {
      null;
    };
    if (e != null) {
      // closure : <none>@23320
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
    // get_game@8357
    // isKnownTarget@12251
    var discovered = this.get_game().discovery.isKnownTarget(this.unit);
    if (discovered) {
    }
    // set_text@8414
    if (!discovered) {
    }
    // set_visible@3102
    // setClasses@3804
    this.dom.setClasses(null, {discovered: discovered});
  }

  function onRemove() {
    // onRemove@3108
    this.onRemove();
    this.unit.model(null);
  }

  function sync(_: h2d.RenderContext) {
    // get_game@8357
    var isTarget = if (this.get_game().me.currentShip._targetLock == this.unit) {
      true;
    } else {
      false;
    };
    // toggleClass@3797
    this.dom.toggleClass("locked", isTarget);
    if (this.hull.visible) {
      // fmt@504
      // set_text@8414
    }
    if (this.unit.combat == null) {
      // get_game@8357
    }
    if (this.unit._targetLock == this.get_game().me.currentShip) {
    }
    // set_visible@3102
    if (this.unit.combat != null) {
      // get_game@8357
      // isKnownTarget@12251
      if (this.get_game().discovery.isKnownTarget(this.unit)) {
      }
    }
    if (isTarget) {
    }
    if (this.skills.visible) {
      while (this.skillIcons.length > 0) {
        if (this.skillIcons.length <= 0) {
          var si = null;
        }
        si = this.skillIcons.array[0];
        0++;
        // update@13892
        si.update(ctx.elapsedTime);
        if (this.unit.combat != null) {
        }
        // get_skill@13891
        // checkSkill@10999
        // set_reason@13899
        // get_skill@13891
        var cur = null;
        while (this.unit.combat.skillInfos.length > 0) {
          if (this.unit.combat.skillInfos.length <= 0) {
          }
          0++;
          if (this.unit.combat.skillInfos.array[0].kind == si.get_skill().kind) {
            cur = this.unit.combat.skillInfos.array[0];
            break;
          }
        }
        // get@532
        if (cur.state == this.skillStates.get(cur.kind)) {
          continue;
        }
        // set@533
        this.skillStates.set(cur.kind, cur.state);
        if (cur.state == [unknown enum variant]) {
          // get_game@8357
          si.cooldownStart = this.get_game().state.time;
          si.cooldownEnd = cur.endTime;
        }
        if (cur.state == [unknown enum variant]) {
          // get_game@8357
          si.chargeStart = this.get_game().state.time;
          si.chargeEnd = cur.endTime;
        }
      }
    }
    // closure : <none>@23321
    var toIcon = (pos: other) -> {
      switch (pos.constructorIndex) {
        default:
          return "CombatApproaching";
          return "CombatApproaching";
          return "CombatLongRangeFront";
          return "CombatLongRangeFlank";
          return "CombatLongRangeBack";
          return "CombatShortRangeFront";
          return "CombatShortRangeFlank";
          return "CombatShortRangeBack";
      }
    };
    if (this.unit.combat != null) {
      // set@10261
      this.posIcon.set(toIcon(this.unit.combat.positioning));
      // set_visible@3102
      var nextPhaseVisible = false;
      if (isTarget) {
        if (this.unit.combat.phaseKind == [unknown enum variant]) {
          // getPhaseRemainingTime@10938
          var remaining = this.unit.combat.getPhaseRemainingTime();
          nextPhaseVisible = true;
          // fmt@504
          // __add__@21
          // set_text@8414
          var max = null;
          if (this.unit.combat.exitPositionings == null) {
          }
          while (this.unit.combat.exitPositionings.array.length > 0) {
            reg26++;
            if (this.unit.combat.exitPositionings.array.length <= 0) {
            }
            if (null != null) {
              if (!null(this.unit.combat.exitPositionings.array.array[0])) {
                continue;
              }
            }
          }
          // set@10261
          this.nextPosIcon.set(toIcon(this.unit.combat.exitPositionings.array.array[0].pos));
        }
      }
      // set_visible@3102
      // set_visible@3102
    } else {
      // set_visible@3102
      // set_visible@3102
      // set_visible@3102
    }
    // sync@8661
    this.sync(ctx);
  }
}

class ui.win.ship.FlightRadarUnitHud extends ui.comp.hud.SpaceObjectHud {
  var unit: ent.Unit;
  var factionTile: h2d.Tile;
  var sight: h2d.Bitmap;
  var lockCursor: h2d.Bitmap;
  var highlightOver: h2d.Bitmap;
  var highlightKey: ui.comp.FmtText;
  static var ref: domkit.CompFlightRadarUnitHud;

  static function __constructor__(unit: ui.win.ship.FlightRadarUnitHud, parent: ent.Unit, _: h2d.Object) {
    this.unit = unit;
    // get_game@8357
    if (unit.<field106>().faction != null) {
    }
    // get@532
    // getTile@13707
    this.factionTile = this.get_game().ui.getTile($Data.faction.byId.get("Players").icon);
    // __constructor__@19691
    __constructor__(this, this.factionTile, unit.shieldGfx(), unit, 0, parent);
    this.sight = null;
    this.lockCursor = null;
    this.highlightOver = null;
    this.highlightKey = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("flight-radar-unit-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("flight-radar-unit-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sight-cont"});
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
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "highlight-over";
    new dynobj@10325()["id"] = "highlight-over";
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.highlightOver = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "highlight-key";
    new dynobj@10325()["id"] = "highlight-key";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.highlightKey = tmp.obj;
    // set_text@8414
    // enableArrow@19693
    this.enableArrow();
  }

  function hasDiscovered(): Bool {
    // get_game@8357
    // isKnownTarget@12251
    return this.get_game().discovery.isKnownTarget(this.unit);
  }

  function getArrowInfos(): h2d.Object {
    return new ui.win.ship.FlightRadarArrowInfo@15063(this.unit, this.factionTile, null);
  }

  function sync(_: h2d.RenderContext) {
    // get_game@8357
    if (null == null) {
    } else {
      // closure : <none>@23339
    }
    // getWindow@13701
    var target = if (this.get_game().ui.getWindow(ui.win.ship.$FlightRadar, null.<none>) != null) {
      this.get_game().ui.getWindow(ui.win.ship.$FlightRadar, null.<none>).highlight;
    } else {
      null;
    };
    if (target != null) {
    }
    if (null == null) {
      // check@14
      var e = if (ent.$Enemy.check(target)) {
        target;
      } else {
        null;
      };
      if (e != null) {
        if (e.group != e) {
        }
      }
      if (null) {
        target = e.group;
      }
    }
    if (target == this.unit) {
      // get_game@8357
      if (this.get_game().me.currentShip._targetLock != target) {
        // get_game@8357
        if (this.get_game().me.currentShip.combat != null) {
        }
      }
    }
    if (target.combat != null) {
    }
    // set_visible@3102
    if (target == this.unit) {
    }
    // toggleClass@3797
    this.dom.toggleClass("highlighted", false);
    // get_game@8357
    if (this.unit._targetLock == this.get_game().me.currentShip) {
    }
    // toggleClass@3797
    this.sight.dom.toggleClass("targeted", false);
    if (this.unit.combat != null) {
      if (this.unit.combat != null) {
      }
      // get_game@8357
      // contains@10991
    }
    // toggleClass@3797
    this.sight.dom.toggleClass("aggro", false);
    // get_game@8357
    if (this.get_game().me.currentShip._targetLock == this.unit) {
    }
    // toggleClass@3797
    this.lockCursor.dom.toggleClass("locked", false);
    // sync@19703
    this.sync(ctx);
  }
}

class ui.win.ship.FlightRadarArrowInfo extends ui.comp.BaseElement {
  var unit: ent.Unit;
  var distance: ui.comp.FmtText;
  static var ref: domkit.CompFlightRadarArrowInfo;

  static function __constructor__(unit: ui.win.ship.FlightRadarArrowInfo, iconTile: ent.Unit, parent: h2d.Tile, _: h2d.Object) {
    this.unit = unit;
    // __constructor__@8366
    __constructor__(this, parent);
    this.distance = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("flight-radar-arrow-info", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("flight-radar-arrow-info", null);
    }
    if (iconTile != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "icon"});
      // set_src@18779
      set_src(tmp.obj, iconTile);
      // initStyle@3802
      tmp.initStyle("src", iconTile);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "distance";
    new dynobj@10325()["id"] = "distance";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.distance = tmp.obj;
  }

  function sync(_: h2d.RenderContext) {
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
    // rawDistance@5420
    var dist = $Const.DISTANCE_TO_NANOPARSEC * this.unit.rawDistance(this.get_game().me.persona);
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
    // check@14
    var ship = if (ent.$Ship.check(this.get_game().me.persona)) {
      this.get_game().me.persona;
    } else {
      null;
    };
    if (ship != null) {
      // getEngageDist@8889
    }
    dist = dist - ship.getEngageDist() * $Const.DISTANCE_TO_NANOPARSEC;
    // fmtDistance@514
    // set_text@8414
    // get_game@8357
    // isKnownTarget@12251
    // toggleClass@3797
    this.dom.toggleClass("discovered", this.get_game().discovery.isKnownTarget(this.unit));
    // sync@8362
    this.sync(ctx);
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.FlightRadarArrowInfo {
  return new ui.win.ship.FlightRadarArrowInfo@15063(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(m: ent.Enemy, _: ent.Enemy): Bool {
  if (reg1.model.kind == m.model.kind) {
  }
  return false;
}

static function <none>(pos: other): <none> {
  switch (pos.constructorIndex) {
    default:
      return "CombatApproaching";
      return "CombatApproaching";
      return "CombatLongRangeFront";
      return "CombatLongRangeFlank";
      return "CombatLongRangeBack";
      return "CombatShortRangeFront";
      return "CombatShortRangeFlank";
      return "CombatShortRangeBack";
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.FlightRadarEntry {
  return new ui.win.ship.FlightRadarEntry@15047(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.FlightRadarUnitHud {
  return new ui.win.ship.FlightRadarUnitHud@15051(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.FlightRadarGroupHud {
  return new ui.win.ship.FlightRadarGroupHud@15052(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

