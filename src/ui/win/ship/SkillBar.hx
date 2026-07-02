// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.SkillBar extends ui.Window {
  var tmpArray: hl.types.ArrayObj;
  var currentCtrl: ent.MovingObject;
  var lastInput: ui.input.Input;
  var miningTime: Float;
  var bg: h2d.Bitmap;
  var skillsLeft: ui.win.ship.SkillsWidget;
  var status: ui.win.ship.StatusWidget;
  var skillsRight: ui.win.ship.SkillsWidget;
  static var ref: domkit.CompSkillBar;

  dynamic function onRebuild() {
    // get_game@8357
    if (this.get_game().ui.batteryInfo != null) {
      // get_game@8357
      // rebuild@10243
      this.get_game().ui.batteryInfo.rebuild();
    }
  }

  static function __constructor__(_: ui.win.ship.SkillBar) {
    if (this.onRebuild == null) {
      // closure : onRebuild@13871
      this.onRebuild = this.onRebuild;
    }
    this.miningTime = 0;
    // alloc_array@333
    // <none>@334
    this.tmpArray = <none>(alloc_array([missing expr], 0));
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    if ($Game._inst.me.currentShip != null) {
    }
    this.currentCtrl = $Game._inst.me.persona;
    // init@10236
    this.init();
    this.bg = null;
    this.skillsLeft = null;
    this.status = null;
    this.skillsRight = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("skill-bar", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("skill-bar", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "background";
    new dynobj@10325()["id"] = "bg";
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.bg = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "content"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("skills-widget", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "skillsLeft"});
    this.skillsLeft = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("status-widget", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "status"});
    this.status = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("skills-widget", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "skillsRight"});
    this.skillsRight = tmp.obj;
    // refreshSkills@13868
    this.refreshSkills();
    // closure : <none>@27006
    // registerCheckRebuild@10254
  }

  function refreshSkills() {
    // getCurrentSkills@13876
    var currentSkills = this.getCurrentSkills();
    // copy@78
    // concat@60
    var previousSkills = this.skillsLeft.skills.copy().concat(this.skillsRight.skills);
    // setSkills@13890
    setSkills(this.skillsLeft, 0, st.dat._SkillPresets.$SkillPresets_Fields_.LEFT_COUNT, currentSkills, previousSkills, null, null);
    // setSkills@13890
    setSkills(this.skillsRight, st.dat._SkillPresets.$SkillPresets_Fields_.LEFT_COUNT, st.dat._SkillPresets.$SkillPresets_Fields_.RIGHT_COUNT, currentSkills, previousSkills, null, null);
    // refreshPersistentCooldowns@13869
    this.refreshPersistentCooldowns();
  }

  function refreshPersistentCooldowns() {
    // check@14
    var ship = if (ent.$Ship.check(this.currentCtrl)) {
      this.currentCtrl;
    } else {
      null;
    };
    if (ship != null) {
      if (ship.skillLastUseTime != null) {
        // get_skillIcons@13872
        while (this.get_skillIcons().length > 0) {
          if (this.get_skillIcons().length <= 0) {
            var ico = null;
          }
          ico = this.get_skillIcons().array[0];
          0++;
          // get_skill@13891
          var skill = ico.get_skill();
          if (skill.kind == "Shield") {
            if (ship.shield != null) {
            }
            // set_toggled@13906
          }
          // get@532
          var lastUseTime = ship.skillLastUseTime.map.get(skill.kind);
          if (lastUseTime == null) {
            continue;
          }
          if (skill.module != null) {
            // getAttribute@10723
            var cooldown = skill.module.getAttribute("Cooldown");
          }
          cooldown = null;
          if (cooldown != null) {
            var hasCooldown = true;
          }
          hasCooldown = false;
          if (hasCooldown) {
            ico.cooldownStart = lastUseTime;
            ico.cooldownEnd = lastUseTime + cooldown;
          }
        }
      }
    }
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
    if (this.currentCtrl != this.get_game().me.persona) {
      // rebuild@10243
      this.rebuild();
      return;
    }
    // update@13920
    this.status.update(dt);
    // get_game@8357
    var game = this.get_game();
    if (game.ctrl != null) {
    }
    switch (null.skillsVisibility.constructorIndex) {
      case 0:
        // set_visible@3102
        // set_visible@3102
        // toggleClass@3797
        this.skillsLeft.dom.toggleClass("disable", false);
        // toggleClass@3797
        this.skillsRight.dom.toggleClass("disable", false);
      case 1:
        // set_visible@3102
        // set_visible@3102
        // toggleClass@3797
        this.skillsLeft.dom.toggleClass("disable", true);
        // toggleClass@3797
        this.skillsRight.dom.toggleClass("disable", true);
      case 2:
        // set_visible@3102
        // set_visible@3102
    }
    var ship = game.me.currentShip;
    if (ship != null) {
    }
    // set_visible@3102
    if (this.status.visible) {
      if (this.skillsLeft.visible) {
      }
    }
    if (this.skillsRight.visible) {
    }
    // toggleClass@3797
    this.bg.dom.toggleClass("visible", false);
    // updateSkills@13889
    this.updateSkills(dt);
  }

  function get_skillIcons(): hl.types.ArrayObj {
    // resize@83
    this.tmpArray.resize(0);
    while (this.skillsLeft.skills.length > 0) {
      if (this.skillsLeft.skills.length <= 0) {
      }
      0++;
      // push@64
    }
    while (this.skillsRight.skills.length > 0) {
      if (this.skillsRight.skills.length <= 0) {
      }
      0++;
      // push@64
    }
    return this.tmpArray;
  }

  function getInput(_: <none>): <none> {
    // getCurrentSkills@13876
    while (this.getCurrentSkills().length > 0) {
      if (this.getCurrentSkills().length <= 0) {
        var s = null;
      }
      s = this.getCurrentSkills().array[0];
      var i = 0;
      i++;
      if (s != null) {
        if (s.kind == sk) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // resolve@551
          var inf = $Data.input.resolve("Skill" + i + 1, false, null);
          if (inf != null) {
            return inf.id;
          }
        }
      }
    }
    return null;
  }

  function getSkillKeyName(_: <none>): <none> {
    // getInput@13873
    var input = this.getInput(sk);
    if (input != null) {
      // getKeyNameFromInputKind@4914
      return getKeyNameFromInputKind(input);
    }
    return null;
  }

  function hasSkill(_: <none>): Bool {
    // get_skillIcons@13872
    while (this.get_skillIcons().length > 0) {
      if (this.get_skillIcons().length <= 0) {
        var s = null;
      }
      s = this.get_skillIcons().array[0];
      0++;
      if (s != null) {
        // get_skill@13891
        if (s.get_skill().kind == sk) {
          return true;
        }
      }
    }
    return false;
  }

  function getCurrentSkills(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var sk = <none>(alloc_array([missing expr], 0));
    // check@14
    var ship = if (ent.$Ship.check(this.currentCtrl)) {
      this.currentCtrl;
    } else {
      null;
    };
    if (ship != null) {
      if (ship != null) {
        if (ship.combat != null) {
        }
      }
      var context = if (null) {
        [unknown enum variant];
      } else {
        [unknown enum variant];
      };
      // getPreset@20188
      var slotsSetup = getPreset(ship, context);
      while (slotsSetup.length > 0) {
        if (slotsSetup.length <= 0) {
          var skill = null;
        }
        skill = slotsSetup.array[0];
        var i = 0;
        i++;
        if (skill == null) {
          continue;
        }
        // get@1423
        if (get(skill.attachmentId) != null) {
        }
        if (sk.length <= i) {
          // __expand@84
          sk.__expand(i);
        }
        sk.array[i] = new ui.SkillInfo@2532(skill.kind, null, [missing expr]);
      }
    }
    // check@14
    var persona = if (ent.$Persona.check(this.currentCtrl)) {
      this.currentCtrl;
    } else {
      null;
    };
    if (persona != null) {
      if (persona == null) {
      } else {
        if (persona. == null) {
          persona. = persona;
        }
      }
      // getPreset@20188
      slotsSetup = getPreset(persona, [unknown enum variant]);
      while (slotsSetup.length > 0) {
        if (slotsSetup.length <= 0) {
          skill = null;
        }
        skill = slotsSetup.array[0];
        i = 0;
        i++;
        if (skill == null) {
        }
        // get@1423
        if (get(skill.attachmentId) != null) {
        }
        if (sk.length <= i) {
          // __expand@84
          sk.__expand(i);
        }
        sk.array[i] = new ui.SkillInfo@2532(skill.kind, null, null);
      }
    }
    if (sk.length <= 9) {
    }
    if (sk.length <= 9) {
      // __expand@84
      sk.__expand(9);
    }
    sk.array[9] = sk.array[9];
    return sk;
  }

  function isSkillInProgress(_: <none>): Bool {
    // get_skillIcons@13872
    while (this.get_skillIcons().length > 0) {
      if (this.get_skillIcons().length <= 0) {
        var ico = null;
      }
      ico = this.get_skillIcons().array[0];
      0++;
      // get_skill@13891
      if (ico.get_skill().kind == kind) {
        // isInProgress@13893
        if (ico.isInProgress()) {
          return true;
        }
      }
    }
    return false;
  }

  function isSkillActive(_: <none>): Bool {
    // get_game@8357
    // isUsingSkill@13206
    if (this.get_game().ctrl.isUsingSkill(kind, null)) {
      // get_game@8357
      return this.get_game().ctrl.currentInput.active;
    }
    // get_skillIcons@13872
    while (this.get_skillIcons().length > 0) {
      if (this.get_skillIcons().length <= 0) {
        var ico = null;
      }
      ico = this.get_skillIcons().array[0];
      0++;
      // get_skill@13891
      if (ico.get_skill().kind == kind) {
        // isInProgress@13893
        if (ico.isInProgress()) {
          return true;
        }
        if (ico.toggled) {
          return true;
        }
      }
    }
    return false;
  }

  function toggleSkill(withNotifiation: ui.win.ship.SkillIcon, _: other) {
    withNotifiation = if (withNotifiation == null) {
      true;
    } else {
      withNotifiation;
    };
    // get_game@8357
    if (this.get_game().ctrl.currentInput != null) {
      // get_game@8357
      if (this.get_game().ctrl.currentInput.skillsVisibility.constructorIndex != 0) {
        return;
      }
    }
    if (s.cooldown != 0) {
      return;
    }
    // isInProgress@13893
    if (s.isInProgress()) {
      // get_skill@13891
      if (s.get_skill().inf.props.flags && 1 << 13 == 0) {
        return;
      }
      s.endTime = 0;
      s.startTime = 0;
    }
    // get_skill@13891
    if (s.get_skill().inf.props.flags && 1 << 5 != 0) {
      // set_toggled@13906
      // get_skill@13891
      if (s.get_skill().inf.props.flags && 1 << 6 != 0) {
        return;
      }
    }
    // cancelSkillIcon@13881
    if (this.cancelSkillIcon(s)) {
      return;
    }
    if (s.reason != null) {
      if (withNotifiation) {
        // get_game@8357
        // formatError@19029
        // alertCustom@13737
      }
      return;
    }
    // get_skill@13891
    if (s.get_skill().inf.props.flags && 1 << 9 != 0) {
      // get_skillIcons@13872
      while (this.get_skillIcons().length > 0) {
        if (this.get_skillIcons().length <= 0) {
          var ic = null;
        }
        ic = this.get_skillIcons().array[0];
        0++;
        if (ic != s) {
          // get_skill@13891
          if (ic.get_skill().inf.props.flags && 1 << 9 != 0) {
            // set_toggled@13906
          }
        }
      }
      // set_toggled@13906
    }
    // get_skill@13891
    // executeSkill@13884
    this.executeSkill(s.get_skill(), s, withNotifiation);
  }

  function cancelSkill(withNotification: <none>, _: other) {
    withNotification = if (withNotification == null) {
      true;
    } else {
      withNotification;
    };
    // get_skillIcons@13872
    while (this.get_skillIcons().length > 0) {
      if (this.get_skillIcons().length <= 0) {
        var si = null;
      }
      si = this.get_skillIcons().array[0];
      0++;
      // get_skill@13891
      if (si.get_skill().kind == kind) {
        if (si.toggled) {
          // toggleSkill@13879
          this.toggleSkill(si, withNotification);
        }
        // cancelSkillIcon@13881
        break;
      }
    }
  }

  function cancelSkillIcon(_: ui.win.ship.SkillIcon): Bool {
    // get_game@8357
    // check@14
    var current = if (ui.input.$SkillInput.check(this.get_game().ctrl.currentInput)) {
      this.get_game().ctrl.currentInput;
    } else {
      null;
    };
    if (current != null) {
      // isSkill@13903
      if (s.isSkill(current.skill)) {
        // get_game@8357
        this.get_game().ctrl.debugBox(null);
        return true;
      }
    }
    if (s.linkedWindow != null) {
      if (s.linkedWindow != null) {
        if (s.linkedWindow.parent != null) {
          s.linkedWindow.parent.visible(s.linkedWindow);
        }
      }
      s.linkedWindow = null;
      return true;
    }
    return false;
  }

  function getSkillIcon(_: <none>): ui.win.ship.SkillIcon {
    // get_skillIcons@13872
    while (this.get_skillIcons().length > 0) {
      if (this.get_skillIcons().length <= 0) {
        var ico = null;
      }
      ico = this.get_skillIcons().array[0];
      0++;
      // get_skill@13891
      if (ico.get_skill().kind == kind) {
        return ico;
      }
    }
    return null;
  }

  function getActionName(_: other): <none> {
    if (skillInf.props.action != null) {
      return skillInf.props.action;
    }
    return skillInf.id;
  }

  function executeSkill(ico: ui.SkillInfo, withNotification: ui.win.ship.SkillIcon, _: other) {
    withNotification = if (withNotification == null) {
      true;
    } else {
      withNotification;
    };
    var sinf = s.inf;
    // getActionName@13883
    var act = this.getActionName(sinf);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var doneCalled = <none>(alloc_array([missing expr], 1));
    // closure : <none>@27007
    var onDone = doneCalled.<none>;
    // __add__@21
    // resolveClass@16335
    var input = resolveClass("ui.input." + act);
    if (input == null) {
      // __add__@21
      // resolveClass@16335
      input = resolveClass("ui.input.persona." + act);
    }
    // get_game@8357
    var now = this.get_game().state.time;
    ico.startTime = now;
    if (input != null) {
      // __add__@21
      // resolve@551
      if ($Data.sound.resolve("Skill_" + sinf.id, true, null) != null) {
        // get_game@8357
        if (this.get_game().me.currentShip != null) {
        }
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = s;
      // <none>@334
      // alloc@626
      // createInstance@16368
      input = createInstance(input, alloc(<none>(alloc_array([missing expr], 1)), true));
      // checkActiveInput@13887
      this.checkActiveInput(input);
      // get_game@8357
      this.get_game().ctrl.debugBox(input);
      input.onRemoved = onDone;
      if (s.module != null) {
        // getAttribute@10723
      }
      var charge = if (null != null) {
        null;
      } else {
        0;
      };
      if (s.module != null) {
        // getAttribute@10723
      }
      var warmup = if (null != null) {
        null;
      } else {
        0;
      };
      ico.endTime = now + charge;
      if (charge == 0) {
        if (warmup == 0) {
          // triggerCooldown@13886
          if (!this.triggerCooldown(s, ico)) {
            // toggleClass@3797
            ico.dom.toggleClass("active", true);
          }
        }
      }
      // notifyConsumeInstantSkillDurability@13885
      this.notifyConsumeInstantSkillDurability(s);
      return;
    }
    // __add__@21
    // resolveClass@16335
    var win = resolveClass("ui.win." + act);
    if (win != null) {
      // get_game@8357
      // getWindow@13701
      var w = this.get_game().ui.getWindow(win, null);
      if (w == null) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = s;
        // <none>@334
        // alloc@626
        var params = alloc(<none>(alloc_array([missing expr], 1)), true);
        // createInstance@16368
        w = createInstance(win, params);
        // get_enableModal@10233
        if (w.get_enableModal()) {
          // get_game@8357
          this.get_game().ctrl.cameraTransition();
        }
      }
      ico.linkedWindow = w;
      w.onClose = onDone;
      // __add__@21
      // resolve@551
      if ($Data.sound.resolve("Skill_" + sinf.id, true, null) != null) {
        // get_game@8357
        if (this.get_game().me.currentShip != null) {
        }
      }
      // notifyConsumeInstantSkillDurability@13885
      this.notifyConsumeInstantSkillDurability(s);
      return;
    }
    var skillsImpl = new logic.SkillImpl@12922(s, onDone);
    if (sinf.props.isCombatSkill) {
      // useCombatSkill@20570
      skillsImpl.useCombatSkill();
      // __add__@21
      // resolve@551
      if ($Data.sound.resolve("Skill_" + sinf.id, true, null) != null) {
        // get_game@8357
        if (this.get_game().me.currentShip != null) {
        }
      }
      // notifyConsumeInstantSkillDurability@13885
      this.notifyConsumeInstantSkillDurability(s);
      return;
    }
    if (sinf.props.flags && 1 << 9 != 0) {
      // setCombatStance@20571
      skillsImpl.setCombatStance(s.kind);
      // __add__@21
      // resolve@551
      if ($Data.sound.resolve("Skill_" + sinf.id, true, null) != null) {
        // get_game@8357
        if (this.get_game().me.currentShip != null) {
        }
      }
      return;
    }
    // __add__@21
    // field@15987
    var callb = field(skillsImpl, "act" + act);
    if (callb != null) {
      // __add__@21
      // field@15987
      var check = field(skillsImpl, "check" + act);
      if (check != null) {
        var error = check();
        if (error != null) {
          if (withNotification) {
            // get_game@8357
            // formatError@19029
            // alertCustom@13737
          }
          return;
        }
      }
      // __add__@21
      // field@15987
      var getDuration = field(skillsImpl, "getDuration" + act);
      if (getDuration != null) {
        ico.endTime = now + getDuration();
      } else {
        if (s.module != null) {
          // getAttribute@10723
        }
        charge = if (null != null) {
          null;
        } else {
          0;
        };
        ico.endTime = now + charge;
      }
      // __add__@21
      // resolve@551
      if ($Data.sound.resolve("Skill_" + sinf.id, true, null) != null) {
        // get_game@8357
        if (this.get_game().me.currentShip != null) {
        }
      }
      callb();
      if (ico.endTime == 0) {
        // triggerCooldown@13886
      }
      // notifyConsumeInstantSkillDurability@13885
      this.notifyConsumeInstantSkillDurability(s);
      return;
    }
    onDone();
    // __add__@21
    if (s.kind == null) {
    }
    // __add__@21
    // __add__@21
    // thrown@23
    throw thrown(act + " is not a valid input/window/callback (skill " + s.kind + ")")
  }

  function notifyConsumeInstantSkillDurability(_: ui.SkillInfo) {
    if (s.module == null) {
      return;
    }
    // check@14
    var ship = if (ent.$Ship.check(this.currentCtrl)) {
      this.currentCtrl;
    } else {
      null;
    };
    if (ship == null) {
      return;
    }
    // getAttribute@20617
    var cost = getAttribute(s.module.inf, "SkillDurabilityCostInstant", null);
    // rpcConsumeInstantSkillDurability@10681
    ship.systems.rpcConsumeInstantSkillDurability(s.kind);
  }

  function triggerCooldown(ico: ui.SkillInfo, _: ui.win.ship.SkillIcon): Bool {
    var cooldown = if (s.module != null) {
      // getAttribute@10723
      s.module.getAttribute("Cooldown");
    } else {
      null;
    };
    var hasCooldown = if (cooldown != null) {
      true;
    } else {
      false;
    };
    if (hasCooldown) {
      // get_game@8357
      ico.cooldownStart = this.get_game().state.time;
      // get_game@8357
      ico.cooldownEnd = this.get_game().state.time + cooldown;
    }
    return hasCooldown;
  }

  function checkActiveInput(_: ui.input.Input) {
    // getClass@15771
    // getClass@15771
    if (getClass(this.lastInput) == getClass(current)) {
      return;
    }
    this.lastInput = current;
    // check@14
    var currentSkillInput = if (ui.input.$SkillInput.check(current)) {
      current;
    } else {
      null;
    };
    // get_skillIcons@13872
    while (this.get_skillIcons().length > 0) {
      if (this.get_skillIcons().length <= 0) {
        var s = null;
      }
      s = this.get_skillIcons().array[0];
      0++;
      if (currentSkillInput != null) {
        // get_skill@13891
        // isSkill@20561
        if (currentSkillInput.isSkill(s.get_skill().kind)) {
        }
      }
      // toggleClass@3797
      s.dom.toggleClass("active", false);
    }
  }

  function onGlobalKey(_: hxd.Event): Bool {
    // get_game@8357
    if (!this.get_game().ctrl.currentOverEntities()) {
      return false;
    }
    // getKeyInput@27008
    var input = getKeyInput(e.keyCode);
    if (input == null) {
      return false;
    }
    // isKeySet@24403
    if (isKeySet(input)) {
      // getKeyCode@14394
      if (e.keyCode == getKeyCode(input, true)) {
        return false;
      }
    }
    // get@532
    var inf = $Data.input.byId.get(input);
    if (inf != null) {
    }
    if (inf.category != 4) {
      return false;
    }
    var s = inf.id;
    // charAt@2
    // parseInt@389
    var index = parseInt(s.charAt(s.length - 1)) - 1;
    if (0 <= index) {
    }
    if (index > 9) {
      return false;
    }
    // get_skillIcons@13872
    var sk = if (this.get_skillIcons().length <= index) {
      null;
    } else {
      this.get_skillIcons().array[index];
    };
    if (sk != null) {
      // get_skill@13891
      if (sk.get_skill().kind != "Empty") {
        // get_game@8357
        // getInput@13171
        if (this.get_game().ctrl.getInput(ui.input.$SkillInput) != null) {
          // get_skill@13891
          // isSkill@20561
        }
        if (!null) {
          if (sk.reason != null) {
            if (sk.reason.constructorIndex == 0) {
              if (sk.reason.0 == "Travel") {
              }
            }
            if (sk.reason.1 == "Overweight") {
            }
          }
          // toggleSkill@13879
          this.toggleSkill(sk, false);
        }
        return true;
      }
    }
    return false;
  }

  function updateSkills(_: Float) {
    // get_game@8357
    // getInput@13171
    var current = this.get_game().ctrl.getInput(ui.input.$SkillInput);
    // checkActiveInput@13887
    this.checkActiveInput(current);
    if (current == null) {
      this.miningTime = 0;
      // isPressed@15801
      if (isPressed(0)) {
        // get_skillIcons@13872
        while (this.get_skillIcons().length > 0) {
          var i = 0;
          i++;
          // get_skillIcons@13872
          if (this.get_skillIcons().length <= i) {
            var s = null;
          }
          s = this.get_skillIcons().array[i];
          // get_skill@13891
          if (s.get_skill().kind == "Mine") {
            var ev = new hxd.Event@329([unknown enum variant], null, null);
            // itos@24
            // __alloc__@16
            // __add__@21
            // resolve@551
            var inf = $Data.input.resolve("Skill" + i + 1, false, null);
            if (inf != null) {
              // getKeyCode@14394
              ev.keyCode = getKeyCode(inf.id, null);
              // onGlobalKey@13888
            }
            break;
          }
        }
      }
    }
    // get_skillIcons@13872
    while (this.get_skillIcons().length > 0) {
      i = 0;
      i++;
      // get_skillIcons@13872
      if (this.get_skillIcons().length <= i) {
        s = null;
      }
      s = this.get_skillIcons().array[i];
      // get_skill@13891
      if (s.get_skill().kind == "Empty") {
        continue;
      }
      // get_skill@13891
      // checkCanUse@13913
      // set_reason@13899
      // refresh@13909
      s.refresh();
      // get_skill@13891
      if (s.get_skill().kind == "Mine") {
        if (current != null) {
        }
        if (s.reason != null) {
          // set_toggled@13906
        }
      }
      if (s.reason != null) {
        if (s.reason.constructorIndex == 0) {
          var t = s.reason.1;
          if (t == "AllItemsDisabled") {
            // cancelSkillIcon@13881
          }
          if (t == "NoAmmo") {
            // get_skill@13891
            // cancelSkill@13880
            this.cancelSkill(s.get_skill().kind, null);
          }
        }
      }
      if (s.toggled) {
        var skillsImpl = new logic.SkillImpl@12922(s.get_skill(), null);
        // get_skill@13891
        // getActionName@13883
        var act = this.getActionName(s.get_skill().inf);
        // isInProgress@13893
        if (!s.isInProgress()) {
          // get_skill@13891
          if (s.get_skill().inf.props.isCombatSkill) {
            // get_skill@13891
            // executeSkill@13884
            this.executeSkill(s.get_skill(), s, null);
          }
          // __add__@21
          // field@15987
          var callb = field(skillsImpl, "mayAutoActivate" + act);
          if (callb != null) {
            if (callb()) {
              // get_skill@13891
              // executeSkill@13884
              this.executeSkill(s.get_skill(), s, null);
            }
            // set_toggled@13906
          }
        }
        // __add__@21
        // field@15987
        var progressGetter = field(skillsImpl, "getActiveProgress" + act);
        if (progressGetter != null) {
          var p = progressGetter();
          // hideProgress@13898
          s.hideProgress();
          // setProgress@13897
          s.setProgress(p);
        }
      }
      // hideProgress@13898
      s.hideProgress();
      // update@13892
      s.update(dt);
      // isInProgress@13893
      var inProgress = s.isInProgress();
      // hasClass@3791
      var wasInProgress = s.dom.hasClass("in-progress");
      // toggleClass@3797
      s.dom.toggleClass("in-progress", inProgress);
      if (wasInProgress) {
        if (!inProgress) {
          // get_skill@13891
          if (!s.get_skill().inf.props.isCombatSkill) {
            // get_skill@13891
            // triggerCooldown@13886
          }
        }
      }
      if (current != null) {
        // get_skill@13891
        // isSkill@20561
        if (current.isSkill(s.get_skill().kind)) {
          // get_skill@13891
          if (s.get_skill().inf.props.flags && 1 << 4 != 0) {
            // itos@24
            // __alloc__@16
            // __add__@21
            // resolve@551
            inf = $Data.input.resolve("Skill" + i + 1, false, null);
            if (inf != null) {
              // getKeyCode@14394
              var key = getKeyCode(inf.id, null);
              // get_skill@13891
              if (s.get_skill().kind == "Mine") {
                var alt_key = 0;
              }
              alt_key = -1;
              // isDown@15802
              if (!isDown(key)) {
                if (0 <= alt_key) {
                  // isDown@15802
                }
                if (!isDown(alt_key)) {
                }
              }
              var stopSkill = !true;
              // get_skill@13891
              if (s.get_skill().kind == "Mine") {
                // check@14
                if (ent.$Ship.check(this.currentCtrl)) {
                }
                if (null != null) {
                  // hasTag@9015
                }
              }
              if (false) {
                this.miningTime = this.miningTime + dt;
                if (s.toggled) {
                  if (stopSkill) {
                    // get_game@8357
                    if (this.get_game().ctrl.currentOverEntity != null) {
                      // get_game@8357
                    }
                  }
                  if (!current.allowRotate(this.get_game().ctrl.currentOverEntity)) {
                    // set_toggled@13906
                    stopSkill = true;
                    this.miningTime = 0;
                  }
                }
                if (!s.toggled) {
                  if (stopSkill) {
                    // set_toggled@13906
                  }
                }
                if (s.toggled) {
                  stopSkill = false;
                }
              }
              this.miningTime = 0;
              if (stopSkill) {
                // toggleSkill@13879
                this.toggleSkill(s, null);
              }
            }
          }
        }
      }
    }
  }
}

class ui.win.ship.$SkillBar extends hl.Class {
  var ref: domkit.CompSkillBar;

  dynamic function __constructor__() {
    if (this.onRebuild == null) {
      // closure : onRebuild@13871
      this.onRebuild = this.onRebuild;
    }
    this.miningTime = 0;
    // alloc_array@333
    // <none>@334
    this.tmpArray = <none>(alloc_array([missing expr], 0));
    // __constructor__@10257
    __constructor__(this);
  }
}

static function <none>(_: ui.win.ship.SkillBar): hl.types.ArrayObj {
  // check@14
  if (ent.$Unit.check(reg0.currentCtrl)) {
  }
  if (null != null) {
  }
  if (null != null) {
    return null._modules;
  }
  return null;
}

static function <none>(_: hl.types.ArrayObj) {
  if (reg0.length <= 0) {
  }
  if (reg0.array[0]) {
    // thrown@23
    throw thrown("Duplicate onDone() !")
  }
  if (reg0.length <= 0) {
    // __expand@84
    reg0.__expand(0);
  }
  reg0.array[0] = true;
}

