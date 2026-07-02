// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.$ShipView extends hl.Class {
  var ref: domkit.CompShipView;

  dynamic function __constructor__(_: ent.Ship) {
    this.ship = ship;
    if (ship != null) {
      // get_game@8357
      if (ship.lastUser != this.get_game().me) {
        if (ship.lastUser == null) {
          // getName@8993
        } else {
          // getName@6895
        }
        this.forcedTitle = $Texts.ship_player_name_ship({name: ship.lastUser.getName()});
      }
    }
    // __constructor__@15824
    __constructor__(this);
  }
}

class ui.win.menu.$ModuleList extends hl.Class {
  var ref: domkit.CompModuleList;

  dynamic function __constructor__(parent: hl.types.ArrayObj, _: h2d.Object) {
    // __constructor__@15871
    __constructor__(this, items, parent);
    // get@532
    // closure : <none>@25021
    if ((_: st.ItemAmount) -> {
      return true;
    } == null) {
    } else {
      // closure : <none>@21644
    }
    // addCustomCategory@15484
    this.addCustomCategory($Data.itemType.byId.get("Category_All"), (_: st.ItemAmount) -> {
      return true;
    }.<none>);
    // rebuild@15483
    this.rebuild();
  }
}

class ui.win.menu.$ShipModelView extends hl.Class {
  var ref: domkit.CompShipModelView;

  dynamic function __constructor__(_: h2d.Object) {
    this.engineAlpha = 0;
    this.engineActive = false;
    this.yaw = -0.7853981633974483;
    this.pitch = 0.6108652381980153;
    // __constructor__@8666
    __constructor__(this, parent);
    this.scene = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("ship-model-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("ship-model-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("scene", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "scene"});
    this.scene = tmp1.obj;
    this.scene.scene.s3d.ctx.useReverseDepth = $Main.PREFS.reverseDepth;
    // loadCache@11798
    // setLighting@15688
    this.scene.setLighting(get_loader().loadCache("prefabs/lighting/encyclopedia.prefab", hrt.prefab.$Resource));
    // set_draggable@8645
    // closure : onSceneUpdateDrag@23651
    this.scene.onUpdateDrag = this.onSceneUpdateDrag;
    var cam = this.scene.scene.s3d.camera;
    cam.zNear = 1;
    cam.zFar = 500;
    this.latePitch = this.pitch;
    this.lateYaw = this.yaw;
    this.minFov = cam.fovY / 2.5;
    this.maxFov = cam.fovY;
    this.targetFov = cam.fovY;
    // closure : <none>@26836
    this.scene.interactive.onWheel = this.<none>;
  }
}

class ui.win.menu.$TrailOptions extends hl.Class {
  var ref: domkit.CompTrailOptions;

  dynamic function __constructor__(_: h2d.Object) {
    if (this.onToggleEngine == null) {
      // closure : onToggleEngine@23649
      this.onToggleEngine = this.onToggleEngine;
    }
    if (this.onChangeTrail == null) {
      // closure : onChangeTrail@23650
      this.onChangeTrail = this.onChangeTrail;
    }
    // __constructor__@15474
    __constructor__(this, parent);
  }
}

class ui.win.menu.ShipView extends ui.win.menu.MenuWindow {
  var ship: ent.Ship;
  var lastKnownExplorationSkills: hl.types.ArrayObj;
  var lastKnownCombatSkills: hl.types.ArrayObj;
  var selectedTankIdx: other;
  var modelViewContainer: h2d.Flow;
  var shipModelView: ui.win.menu.ShipModelView;
  var changeShip: ui.comp.Select;
  var trailOptions: ui.win.menu.TrailOptions;
  var moduleList: ui.win.menu.ModuleList;
  var skillEditorsSubwin: h2d.Flow;
  var skillEditorExploration: ui.comp.SkillsEditor;
  var skillEditorCombat: ui.comp.SkillsEditor;
  var statsView: ui.comp.StatsView;
  static var ref: domkit.CompShipView;

  static function __constructor__(ship: ui.win.menu.ShipView, _: ent.Ship) {
    this.ship = ship;
    if (ship != null) {
      // get_game@8357
      if (ship.lastUser != this.get_game().me) {
        if (ship.lastUser == null) {
          // getName@8993
        } else {
          // getName@6895
        }
        this.forcedTitle = $Texts.ship_player_name_ship({name: ship.lastUser.getName()});
      }
    }
    // __constructor__@15824
    __constructor__(this);
  }

  function init() {
    // init@15827
    reg1.init();
    // get_game@8357
    // copy@22559
    var ships = copy(reg1.get_game().me.selfCorpo.ownedShips);
    if (this.ship == null) {
      // get_game@8357
      this.ship = reg1.get_game().me.currentShip;
    }
    if (this.ship == null) {
      // get_game@8357
      this.ship = reg1.get_game().me.lastShip;
    }
    if (this.ship != null) {
      // indexOf@75
      if (0 > ships.array.indexOf(this.ship, null)) {
        // push@64
        if (ships.obj != null) {
        }
      }
    } else {
      if (ships.array.length > 0) {
        if (ships.array.length <= 0) {
        }
        this.ship = ships.array.array[0];
      }
    }
    if (this.ship == null) {
      return;
    }
    var modules = _hx_new();
    // getParts@10769
    while (this.ship.model.getParts().length > 0) {
      if (this.ship.model.getParts().length <= 0) {
        var part = null;
      }
      part = this.ship.model.getParts().array[0];
      0++;
      // isType@6650
      if (part.item.isType("ShipPart")) {
        // isType@6650
        if (!part.item.isType("ShipEngine")) {
          // isType@6650
          if (!part.item.isType("ShipCockpit")) {
            continue;
          }
        }
      }
      // getEquippedItemState@8843
      var equipment = this.ship.getEquippedItemState(part.eid);
      // toItem@10728
      // add@20254
      add(modules, equipment.toItem(), null);
    }
    // get_game@8357
    var isMine = if (this.ship.lastUser == reg1.get_game().me) {
      true;
    } else {
      false;
    };
    this.modelViewContainer = null;
    this.shipModelView = null;
    this.changeShip = null;
    this.trailOptions = null;
    this.moduleList = null;
    this.skillEditorsSubwin = null;
    this.skillEditorExploration = null;
    this.skillEditorCombat = null;
    this.statsView = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("ship-view", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("ship-view", null);
    }
    if (this.ship != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ship-view-content"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "v-cont-1"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "h-cont-1"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "model-view-container";
      new dynobj@10325()["id"] = "model-view-container";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.modelViewContainer = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title gh2"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // getName@10768
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ship-points"});
      // getPointsValue@10813
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("ship-model-view", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "shipModelView"});
      this.shipModelView = tmp.obj;
      if (isMine) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        new dynobj@10325()["class"] = "changeShip";
        new dynobj@10325()["id"] = "changeShip";
        // createNew@3842
        tmp = createNew("select", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
        this.changeShip = tmp.obj;
        var __attrib = if (ships.array.length > 1) {
          true;
        } else {
          false;
        };
        // set_visible@18257
        set_visible(tmp.obj, __attrib);
        // initStyle@3802
        tmp.initStyle("visible", __attrib);
        if (ships == null) {
        }
        while (ships.array.length > 0) {
          reg12++;
          if (ships.array.length <= 0) {
            var s = null;
          }
          s = ships.array.array[0];
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ship"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // getName@10768
          // set_text@8414
        }
      }
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("trail-options", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "trailOptions"});
      this.trailOptions = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "modules gwindow"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title gh2"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "HelpModules";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = modules;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("module-list", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "moduleList"});
      this.moduleList = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "gwindow subwin";
      new dynobj@10325()["id"] = "skill-editors-subwin";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.skillEditorsSubwin = tmp.obj;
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
      if (isMine) {
      }
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "skill-editors"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("skills-editor", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "skillEditorExploration"});
      this.skillEditorExploration = tmp.obj;
      // initStyle@3802
      tmp.initStyle("enable", isMine);
      // get_game@8357
      // getAttribute@6927
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("skills-editor", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "skillEditorCombat"});
      this.skillEditorCombat = tmp.obj;
      // initStyle@3802
      tmp.initStyle("enable", isMine);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "attributes-pane gwindow"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2 title"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "HelpAttributes";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = 0;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("stats-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "statsView"});
      this.statsView = tmp.obj;
    }
    if (this.changeShip != null) {
      // indexOf@75
      // set_index@18921
      // closure capture
      <construct0>().0 = ships;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@26845
      this.changeShip.onChange = (_: other, _: Int) -> {
        if (_.0.array.length <= _.1.changeShip.index) {
        }
        _.1.ship = _.0.array.array[_.1.changeShip.index];
        // rebuild@10243
        _.1.rebuild();
      };
    }
    // updateSkillsFromShip@23637
    reg1.updateSkillsFromShip();
    // closure : <none>@26846
    this.skillEditorExploration.onModified = this.<none>;
    // closure : <none>@26847
    this.skillEditorExploration.onSkillItemToggled = this.<none>;
    if (this.skillEditorCombat != null) {
      // closure : <none>@26849
      this.skillEditorCombat.onModified = this.<none>;
    }
    if (this.skillEditorCombat != null) {
      // closure : <none>@26850
      this.skillEditorCombat.onSkillItemToggled = this.<none>;
    }
    // getDamageRatio@8903
    // get_game@8357
    // getShipTrail@6902
    // setShipFromModel@23652
    this.shipModelView.setShipFromModel(this.ship.model, this.ship.getDamageRatio(), reg1.get_game().me.getShipTrail());
    // get_game@8357
    // allowAccess@9059
    // set_visible@3102
    this.trailOptions.shipModelView = this.shipModelView;
    // closure : <none>@26852
    this.trailOptions.onToggleEngine = this.<none>;
    // closure : <none>@26853
    this.trailOptions.onChangeTrail = this.<none>;
    // closure capture
    <construct0>().0 = isMine;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@26854
    this.statsView.getAttribute = (kind: other, _: <none>) -> {
      if (kind.1.ship != null) {
        if (kind.0) {
          if (reg1 != null) {
            if (reg1.length == 22) {
              // string_compare@2484
            }
          }
          if (string_compare(reg1.bytes, "CurrentAgility_Display", reg1.length) != 0) {
            if (reg1 != null) {
              if (reg1.length == 19) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(reg1.bytes, "CurrentHull_Display", reg1.length) != 0) {
            if (reg1 != null) {
              if (reg1.length == 20) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(reg1.bytes, "CurrentPower_Display", reg1.length) != 0) {
            if (reg1 != null) {
              if (reg1.length == 27) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(reg1.bytes, "CurrentSolidStorage_Display", reg1.length) != 0) {
            if (reg1 != null) {
              if (reg1.length == 13) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(reg1.bytes, "Radioactivity", reg1.length) != 0) {
            if (reg1 != null) {
              if (reg1.length == 11) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(reg1.bytes, "Temperature", reg1.length) != 0) {
            // getAttribute@8863
            return kind.1.ship.getAttribute(reg1);
            // getAgility@8866
            return kind.1.ship.getAgility(false);
            return kind.1.ship.hull;
            return kind.1.ship.systems.power;
            // get_game@8357
            // getStorageAccess@6928
            return kind.1.get_game().me.getStorageAccess().getCapacities().current;
            // get_game@8357
            // getIncomingRadioactivity@10420
            return kind.1.get_game().me.persona.systems.getIncomingRadioactivity();
          }
          // convertTemperature@20781
          return convertTemperature($Const.HeatToTemperatureRatio * kind.1.ship.systems.heat / kind.1.ship.systems.ship.stats.heatCapacity);
        }
        // getAttribute@8863
        return kind.1.ship.getAttribute(reg1);
      }
      return 0;
    };
    if (isMine) {
      // closure : <none>@26855
      this.statsView.specialStats = this.<none>;
    }
    // refresh@15459
    this.statsView.refresh();
  }

  function toggleBatteryInfo() {
    // get_game@8357
    if (this.get_game().ui.batteryInfo == null) {
      // get_game@8357
      this.get_game().ui.batteryInfo = new ui.win.ship.BatteryInfo@2270();
    } else {
      // get_game@8357
      if (this.get_game().ui.batteryInfo != null) {
        if (this.get_game().ui.batteryInfo.parent != null) {
          this.get_game().ui.batteryInfo.parent.visible(this.get_game().ui.batteryInfo);
        }
      }
      // get_game@8357
      this.get_game().ui.batteryInfo = null;
    }
    // get_game@8357
    if (this.get_game().ui.batteryInfo != null) {
    }
    $Main.PREFS.batteryInfoActive = false;
    savePrefs();
  }

  function clearTank(_: Int) {
    var t = if (this.ship.systems.tanks.array.length <= idx) {
      null;
    } else {
      this.ship.systems.tanks.array.array[idx];
    };
    // get@1423
    // closure capture
    <construct0>().0 = idx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@26858
  }

  function startTransfer(_: other) {
    this.selectedTankIdx = idx;
    // refresh@15459
    this.statsView.refresh();
  }

  function endTransfer(_: Int) {
    // closure : <none>@26860
    // transferFluid@10678
    transferFluid(this.ship.systems, this.selectedTankIdx, idx, null, this.<none>);
    this.selectedTankIdx = null;
  }

  function updateSkillsFromShip() {
    // getAvailableSkills@10782
    var allAvailableSkills = this.ship.model.getAvailableSkills();
    // filterByContext@20194
    if (this.ship.explorationSkills == null) {
    }
    // setup@15387
    this.skillEditorExploration.setup(filterByContext(allAvailableSkills, [unknown enum variant]), this.ship.explorationSkills.array, this.ship.modules);
    if (this.skillEditorCombat != null) {
      // filterByContext@20194
      if (this.ship.combatSkills == null) {
      }
      // setup@15387
      this.skillEditorCombat.setup(filterByContext(allAvailableSkills, [unknown enum variant]), this.ship.combatSkills.array, this.ship.modules);
    }
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    var serverUpdated = false;
    if (this.ship.explorationSkills == null) {
    }
    if (this.lastKnownExplorationSkills != this.ship.explorationSkills.array) {
      if (this.ship.explorationSkills == null) {
      }
      this.lastKnownExplorationSkills = this.ship.explorationSkills.array;
      serverUpdated = true;
    }
    if (this.ship.combatSkills == null) {
    }
    if (this.lastKnownCombatSkills != this.ship.combatSkills.array) {
      if (this.ship.combatSkills == null) {
      }
      this.lastKnownCombatSkills = this.ship.combatSkills.array;
      serverUpdated = true;
    }
    if (serverUpdated) {
      // updateSkillsFromShip@23637
      this.updateSkillsFromShip();
      // get_game@8357
      // refreshSkills@13868
      this.get_game().ui.skillBar.refreshSkills();
      // refresh@15459
      this.statsView.refresh();
    }
  }

  function regularUpdate(_: Float) {
    // updateBindables@15465
    this.statsView.updateBindables();
  }
}

class ui.win.menu.ShipModelView extends ui.comp.Element {
  var obj: prefab.ShipObject;
  var pitch: Float;
  var yaw: Float;
  var latePitch: Float;
  var lateYaw: Float;
  var minFov: Float;
  var maxFov: Float;
  var targetFov: Float;
  var trails: hl.types.ArrayObj;
  var engineActive: Bool;
  var engineAlpha: Float;
  var scene: ui.comp.Scene;
  static var ref: domkit.CompShipModelView;

  static function __constructor__(parent: ui.win.menu.ShipModelView, _: h2d.Object) {
    this.engineAlpha = 0;
    this.engineActive = false;
    this.yaw = -0.7853981633974483;
    this.pitch = 0.6108652381980153;
    // __constructor__@8666
    __constructor__(this, parent);
    this.scene = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("ship-model-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("ship-model-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("scene", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "scene"});
    this.scene = tmp1.obj;
    this.scene.scene.s3d.ctx.useReverseDepth = $Main.PREFS.reverseDepth;
    // loadCache@11798
    // setLighting@15688
    this.scene.setLighting(get_loader().loadCache("prefabs/lighting/encyclopedia.prefab", hrt.prefab.$Resource));
    // set_draggable@8645
    // closure : onSceneUpdateDrag@23651
    this.scene.onUpdateDrag = this.onSceneUpdateDrag;
    var cam = this.scene.scene.s3d.camera;
    cam.zNear = 1;
    cam.zFar = 500;
    this.latePitch = this.pitch;
    this.lateYaw = this.yaw;
    this.minFov = cam.fovY / 2.5;
    this.maxFov = cam.fovY;
    this.targetFov = cam.fovY;
    // closure : <none>@26836
    this.scene.interactive.onWheel = this.<none>;
  }

  function onSceneUpdateDrag(globalPos: h2d.col.PointImpl, _: h2d.col.PointImpl) {
    var radPerPixel = $Const.SceneViewerDragRotationSpeed * 3.141592653589793 / 180;
    this.pitch = this.pitch + delta.y * radPerPixel;
    this.yaw = this.yaw - delta.x * radPerPixel;
    var minPitch = -1.5533430342749535;
    var maxPitch = 1.5533430342749535;
    this.pitch = this.pitch;
    this.yaw = this.yaw % 6.283185307179586 - 6.283185307179586 + 6.283185307179586;
  }

  function setShipFromModel(damage: st.dat.Ship, custoTrail: other, _: other) {
    if (damage == null) {
    }
    if (this.obj != null) {
      if (this.obj != null) {
        if (this.obj.parent != null) {
          // removeChild@3915
          this.obj.parent.removeChild(this.obj);
        }
      }
    }
    this.obj = new prefab.ShipObject@15186(model, null, null, null);
    if (0 != null) {
    }
    if (this.obj.x != 0) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.x = 0;
    if (this.obj.y != 0) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.y = 0;
    if (this.obj.z != 0) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.z = 0;
    // cleanPreviewObject@21617
    cleanPreviewObject(this.obj, null, true);
    // addChild@3909
    this.scene.scene.s3d.addChild(this.obj);
    // closure : <none>@26837
    // findAll@3898
    this.trails = this.obj.findAll((c: h3d.scene.Object) -> {
      // check@14
      if (hrt.prefab.l3d.$TrailObj.check(c)) {
      }
      return null;
    }, null);
    if (custoTrail != null) {
      // applyEngineColors@23653
      this.applyEngineColors(custoTrail);
    }
    // toggleEngine@23654
    this.toggleEngine(false);
    var cam = this.scene.scene.s3d.camera;
    cam.pos.x = 1;
    cam.pos.y = 0;
    cam.pos.z = 0;
    cam.target.x = 0;
    cam.target.y = 0;
    cam.target.z = 0;
    // getBounds@3903
    // fitToSphere@15701
    fitToSphere(cam, this.obj.getBounds(null, this.obj));
  }

  function applyEngineColors(_: other) {
    if (this.obj == null) {
      return;
    }
    // applyEngineColors@23382
    applyEngineColors(this.obj, c);
  }

  function toggleEngine(_: Bool) {
    this.engineActive = b;
  }

  function sync(_: h2d.RenderContext) {
    // sync@8661
    this.sync(ctx);
    var dt = ctx.elapsedTime;
    // math_pow@620
    var camRotationAlpha = 1 - math_pow($Const.CameraRotationLag, dt * hxd.$Timer.wantedFPS);
    this.lateYaw = this.lateYaw + reg7 + 6.283185307179586 * camRotationAlpha;
    this.latePitch = this.latePitch + reg10 + 6.283185307179586 * camRotationAlpha;
    var cam = this.scene.scene.s3d.camera;
    if (this.obj != null) {
      // setRotation@3948
      this.obj.setRotation(0, 0, this.lateYaw);
      // math_sqrt@15808
      var dist = math_sqrt(cam.target.x - cam.pos.x * cam.target.x - cam.pos.x + cam.target.y - cam.pos.y * cam.target.y - cam.pos.y + cam.target.z - cam.pos.z * cam.target.z - cam.pos.z);
      // math_cos@16700
      var px = math_cos(this.latePitch) * dist;
      // math_sin@16701
      var pz = math_sin(this.latePitch) * dist;
      cam.pos.x = cam.target.x + px;
      cam.pos.y = 0;
      cam.pos.z = cam.target.z + pz;
    }
    // math_pow@620
    cam.fovY = cam.fovY + 1 - math_pow($Const.CameraZoomLag, dt * hxd.$Timer.wantedFPS) * this.targetFov - cam.fovY;
    if (this.engineActive) {
    }
    this.engineAlpha = this.engineAlpha + dt * 2;
    this.engineAlpha = this.engineAlpha - dt * 2;
    while (this.obj.thrustersFX.length > 0) {
      if (this.obj.thrustersFX.length <= 0) {
        var fx = null;
      }
      fx = this.obj.thrustersFX.array[0];
      0++;
      // setParameter@6381
      fx.setParameter("thrust", this.engineAlpha);
    }
    while (this.trails.length > 0) {
      if (this.trails.length <= 0) {
        var t = null;
      }
      t = this.trails.array[0];
      0++;
      // getRotationQuat@3952
      var dir.x = 1 - 2 * this.obj.getRotationQuat().y * this.obj.getRotationQuat().y + this.obj.getRotationQuat().z * this.obj.getRotationQuat().z;
      var dir.y = 2 * this.obj.getRotationQuat().x * this.obj.getRotationQuat().y + this.obj.getRotationQuat().z * this.obj.getRotationQuat().w;
      var dir.z = 2 * this.obj.getRotationQuat().x * this.obj.getRotationQuat().z - this.obj.getRotationQuat().y * this.obj.getRotationQuat().w;
      var speed = -100 * this.engineAlpha * this.engineAlpha;
      // setConstantSpeed@6229
      t.setConstantSpeed(speed * dir.x, speed * dir.y, speed * dir.z);
      if (false) {
        t.flags = t.flags || 2;
      }
      t.flags = t.flags && 2 ^ -1;
    }
  }
}

class ui.win.menu.TrailOptions extends ui.comp.DynElement {
  var selectCusto: ui.win.menu.SelectCusto;
  var shipModelView: ui.win.menu.ShipModelView;
  var custoButton: ui.comp.CustoButton;
  static var ref: domkit.CompTrailOptions;

  dynamic function onChangeTrail(_: other) {}

  dynamic function onToggleEngine(_: Bool) {}

  static function __constructor__(parent: ui.win.menu.TrailOptions, _: h2d.Object) {
    if (this.onToggleEngine == null) {
      // closure : onToggleEngine@23649
      this.onToggleEngine = this.onToggleEngine;
    }
    if (this.onChangeTrail == null) {
      // closure : onChangeTrail@23650
      this.onChangeTrail = this.onChangeTrail;
    }
    // __constructor__@15474
    __constructor__(this, parent);
  }

  function get_currentCusto(): other {
    // get_game@8357
    // getShipTrail@6902
    return this.get_game().me.getShipTrail();
  }

  function init() {
    // init@15471
    this.init();
    this.custoButton = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("trail-options", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("trail-options", null);
    }
    // alloc_array@333
    // get_currentCusto@23645
    alloc_array([missing expr], 1)[0] = Kind(this.get_currentCusto().id);
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "trail";
    new dynobj@10325()["id"] = "custoButton";
    // createNew@3842
    tmp = createNew("custo-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.custoButton = tmp.obj;
    // closure : selectTrail@23647
    tmp.obj.onClick = this.selectTrail;
    // closure : <none>@27465
    this.custoButton.onOver = this.<none>;
    // closure : <none>@27466
    this.custoButton.onOut = this.<none>;
  }

  function selectTrail() {
    this.selectCusto = new ui.win.menu.SelectCusto@14015([missing expr]);
    // set_enableModal@10234
    // closure : <none>@27467
    this.selectCusto.onClose = this.<none>;
    // closure : <none>@27468
    this.selectCusto.onCustoOver = this.<none>;
    // closure : <none>@27469
    this.selectCusto.onCustoOut = this.<none>;
    // closure : <none>@27470
    this.selectCusto.onApplyCusto = this.<none>;
  }

  function onRemove() {
    // onRemove@3108
    this.onRemove();
    if (this.selectCusto != null) {
      if (this.selectCusto != null) {
        if (this.selectCusto.parent != null) {
          this.selectCusto.parent.visible(this.selectCusto);
        }
      }
    }
    this.selectCusto = null;
  }
}

class ui.win.menu.ModuleList extends ui.comp.ItemFilteredView {
  static var ref: domkit.CompModuleList;

  static function __constructor__(items: ui.win.menu.ModuleList, parent: hl.types.ArrayObj, _: h2d.Object) {
    // __constructor__@15871
    __constructor__(this, items, parent);
    // get@532
    // closure : <none>@25021
    if ((_: st.ItemAmount) -> {
      return true;
    } == null) {
    } else {
      // closure : <none>@21644
    }
    // addCustomCategory@15484
    this.addCustomCategory($Data.itemType.byId.get("Category_All"), (_: st.ItemAmount) -> {
      return true;
    }.<none>);
    // rebuild@15483
    this.rebuild();
  }

  function buildItem(_: Dynamic): ui.comp.Element {
    var it = _tmp_it;
    var itView = new ui.comp.ItemView@4323(it.it, it.count, null);
    itView.tipPosition = [unknown enum variant];
    return itView;
  }

  function getCategory(_: Dynamic): Dynamic {
    var item = _tmp_item;
    // get_type@1433
    // resolveCategory@21645
    return resolveCategory(get_type(item.it.inf), 3);
  }

  function init() {
    // init@15870
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("module-list", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("module-list", null);
    }
  }
}

static function <none>(_: st.ItemAmount): Bool {
  return true;
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.ModuleList {
  return new ui.win.menu.ModuleList@15426(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(event: ui.win.menu.ShipModelView, _: hxd.Event) {
  var k = 1.1;
  event.targetFov = event.targetFov * k;
  event.targetFov = event.targetFov / k;
  event.targetFov = event.targetFov;
}

static function <none>(c: h3d.scene.Object): hrt.prefab.l3d.TrailObj {
  // check@14
  if (hrt.prefab.l3d.$TrailObj.check(c)) {
  }
  return null;
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.ShipModelView {
  return new ui.win.menu.ShipModelView@15424(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other, _: Int) {
  if (_.0.array.length <= _.1.changeShip.index) {
  }
  _.1.ship = _.0.array.array[_.1.changeShip.index];
  // rebuild@10243
  _.1.rebuild();
}

static function <none>(_: ui.win.menu.ShipView) {
  // rpcSetExplorationSkills@9203
  reg0.ship.rpcSetExplorationSkills(reg0.skillEditorExploration.presetSetup, null);
}

static function <none>(success: other, _: Bool) {
  // refreshStats@10608
  success.0.ship.systems.refreshStats();
  success.1();
}

static function <none>(eid: ui.win.menu.ShipView, skill: Int, b: <none>, done: Bool, _: Function) {
  // closure capture
  <construct0>().0 = eid;
  // closure capture
  <construct0>().1 = reg4;
  // closure : <none>@26848
  // rpcSetSkillItemEnabled@9205
  rpcSetSkillItemEnabled(eid.ship, skill, b, done, (success: other, _: Bool) -> {
    // refreshStats@10608
    success.0.ship.systems.refreshStats();
    success.1();
  });
}

static function <none>(_: ui.win.menu.ShipView) {
  // rpcSetCombatSkills@9204
  reg0.ship.rpcSetCombatSkills(reg0.skillEditorCombat.presetSetup, null);
}

static function <none>(success: other, _: Bool) {
  // refreshStats@10608
  success.0.ship.systems.refreshStats();
  success.1();
}

static function <none>(eid: ui.win.menu.ShipView, skill: Int, b: <none>, done: Bool, _: Function) {
  // closure capture
  <construct0>().0 = eid;
  // closure capture
  <construct0>().1 = reg4;
  // closure : <none>@26851
  // rpcSetSkillItemEnabled@9205
  rpcSetSkillItemEnabled(eid.ship, skill, b, done, (success: other, _: Bool) -> {
    // refreshStats@10608
    success.0.ship.systems.refreshStats();
    success.1();
  });
}

static function <none>(b: ui.win.menu.ShipView, _: Bool) {
  // toggleEngine@23654
  b.shipModelView.toggleEngine(reg1);
}

static function <none>(c: ui.win.menu.ShipView, _: other) {
  // get_game@8357
  // setShipTrail@7082
  c.get_game().me.setShipTrail(reg1.id);
  // get_game@8357
  if (c.ship == c.get_game().me.currentShip) {
    // clientApplyEngineColors@9198
    c.ship.clientApplyEngineColors(reg1.id);
  }
}

static function <none>(kind: other, _: <none>): Float {
  if (kind.1.ship != null) {
    if (kind.0) {
      if (reg1 != null) {
        if (reg1.length == 22) {
          // string_compare@2484
        }
      }
      if (string_compare(reg1.bytes, "CurrentAgility_Display", reg1.length) != 0) {
        if (reg1 != null) {
          if (reg1.length == 19) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(reg1.bytes, "CurrentHull_Display", reg1.length) != 0) {
        if (reg1 != null) {
          if (reg1.length == 20) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(reg1.bytes, "CurrentPower_Display", reg1.length) != 0) {
        if (reg1 != null) {
          if (reg1.length == 27) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(reg1.bytes, "CurrentSolidStorage_Display", reg1.length) != 0) {
        if (reg1 != null) {
          if (reg1.length == 13) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(reg1.bytes, "Radioactivity", reg1.length) != 0) {
        if (reg1 != null) {
          if (reg1.length == 11) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(reg1.bytes, "Temperature", reg1.length) != 0) {
        // getAttribute@8863
        return kind.1.ship.getAttribute(reg1);
        // getAgility@8866
        return kind.1.ship.getAgility(false);
        return kind.1.ship.hull;
        return kind.1.ship.systems.power;
        // get_game@8357
        // getStorageAccess@6928
        return kind.1.get_game().me.getStorageAccess().getCapacities().current;
        // get_game@8357
        // getIncomingRadioactivity@10420
        return kind.1.get_game().me.persona.systems.getIncomingRadioactivity();
      }
      // convertTemperature@20781
      return convertTemperature($Const.HeatToTemperatureRatio * kind.1.ship.systems.heat / kind.1.ship.systems.ship.stats.heatCapacity);
    }
    // getAttribute@8863
    return kind.1.ship.getAttribute(reg1);
  }
  return 0;
}

static function <none>(_: other) {
  // get_game@8357
  if (reg0.0.get_game().ui.batteryInfo != null) {
  }
  // set_selected@10289
}

static function <none>(_: Function, _: Int) {
  reg0(reg1);
}

static function <none>(_: ui.win.menu.ShipView) {
  // getCategoryElement@15460
  var catContent = if (reg0.statsView.getCategoryElement("Power") != null) {
    reg0.statsView.getCategoryElement("Power").content;
  } else {
    null;
  };
  if (catContent != null) {
    var cont = new ui.comp.Element@1100(catContent);
    // addClass@3794
    cont.dom.addClass("hud-toggle-cont");
    var label = new ui.comp.FmtText@1123(cont);
    // addClass@3794
    label.dom.addClass("glabel");
    // set_text@8414
    var but = new ui.comp.Button@1105("Visible", null, null, cont);
    but = new ui.comp.Button@1105(true);
    // closure : toggleBatteryInfo@23633
    but.onClick = reg0.toggleBatteryInfo;
    // closure capture
    <construct0>().0 = reg0;
    // closure capture
    <construct0>().1 = but;
    // closure : <none>@26856
    // registerBind@8360
    but.registerBind((_: other) -> {
      // get_game@8357
      if (reg0.0.get_game().ui.batteryInfo != null) {
      }
      // set_selected@10289
    });
  }
  // getCategoryElement@15460
  catContent = if (reg0.statsView.getCategoryElement("Storages") != null) {
    reg0.statsView.getCategoryElement("Storages").content;
  } else {
    null;
  };
  if (catContent != null) {
    if (reg0.ship != null) {
    }
    if (null != null) {
    }
    if (null != null) {
    }
  }
  if (false) {
    if (reg0.ship.systems.tanks == null) {
    }
    while (reg0.ship.systems.tanks.array.length > 0) {
      if (reg0.ship.systems.tanks.array.length <= 0) {
        var t = null;
      }
      t = reg0.ship.systems.tanks.array.array[0];
      var i = 0;
      i++;
      var tankView = new ui.comp.FluidTankView@12578(t, i, catContent);
      // closure : clearTank@23634
      // closure : startTransfer@23635
      if (reg0.startTransfer == null) {
      }
      // closure : <none>@26857
      // closure : endTransfer@23636
      // addTransferActions@20097
      tankView.addTransferActions(reg0.clearTank, reg0.startTransfer.<none>, reg0.endTransfer);
      if (reg0.selectedTankIdx != null) {
        if (reg0.selectedTankIdx != null) {
        }
        if (reg0.selectedTankIdx != i) {
        }
      }
      // set_isTransferMode@20094
      if (tankView.transferFromBtn != null) {
        if (reg0.ship.systems.tanks.array.length > 1) {
        }
        // set_enable@8663
      }
    }
  }
}

static function <none>(_: other, _: Bool) {
  // refresh@15459
  _.1.statsView.refresh();
}

static function <none>(b: other, _: Bool) {
  if (reg1) {
    // closure : <none>@26859
    // clearTank@10677
    b.1.ship.systems.clearTank(b.0, (_: other, _: Bool) -> {
      // refresh@15459
      _.1.statsView.refresh();
    });
  }
}

static function <none>(_: ui.win.menu.ShipView, _: Bool) {
  // refresh@15459
  _.statsView.refresh();
}

static function <none>(_: ui.win.menu.TrailOptions) {
  reg0.onToggleEngine(true);
}

static function <none>(_: ui.win.menu.TrailOptions) {
  if (reg0.selectCusto != null) {
    return;
  }
  reg0.onToggleEngine(false);
}

static function <none>(_: ui.win.menu.TrailOptions) {
  reg0.selectCusto = null;
  reg0.onToggleEngine(false);
}

static function <none>(c: ui.win.menu.TrailOptions, _: other) {
  // applyEngineColors@23653
  c.shipModelView.applyEngineColors(reg1);
}

static function <none>(_: ui.win.menu.TrailOptions) {
  // get_currentCusto@23645
  // applyEngineColors@23653
  reg0.shipModelView.applyEngineColors(reg0.get_currentCusto());
}

static function <none>(c: ui.win.menu.TrailOptions, _: other) {
  // set_custo@13796
  c.onChangeTrail(reg1);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.TrailOptions {
  return new ui.win.menu.TrailOptions@15425(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

