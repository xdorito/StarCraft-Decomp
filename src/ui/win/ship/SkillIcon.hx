// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.$SkillIcon extends hl.Class {
  var ref: domkit.CompSkillIcon;

  dynamic function __constructor__(configMode: ui.SkillInfo, parent: other, _: h2d.Object) {
    if (configMode == null) {
    }
    if (this.onOver == null) {
      // closure : onOver@13901
      this.onOver = this.onOver;
    }
    if (this.onStopDrag == null) {
      // closure : onStopDrag@13902
      this.onStopDrag = this.onStopDrag;
    }
    if (this.getTipContent == null) {
      // closure : getTipContent@13908
      this.getTipContent = this.getTipContent;
    }
    this.rightClickActionText = null;
    this.displaySkill = skill;
    // __constructor__@8666
    __constructor__(this, parent);
    // getTile@13707
    var tile = ui.$BaseUI.current.getTile(skill.inf.icon);
    var attachedItem = skill.attachment;
    // get_game@8357
    // getCompatibleAttachments@20587
    var canHaveAttachment = if (getCompatibleAttachments(skill.inf, this.get_game().me).length > 0) {
      true;
    } else {
      false;
    };
    this.bgFill = null;
    this.toggledMark = null;
    this.durabilityIcon = null;
    this.bottomContainer = null;
    this.counterTxt = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("skill-icon", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("skill-icon", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "bg-fill";
    new dynobj@10325()["id"] = "bg-fill";
    // createNew@3842
    var tmp1 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.bgFill = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "bg-border"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "bg-dots"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "bg-overlay-back"});
    if (tile != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp1 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "skillIco"});
      // set_src@18779
      set_src(tmp1.obj, tile);
      // initStyle@3802
      tmp1.initStyle("src", tile);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "bg-overlay-front"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp6 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "arrow-tip"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "AutoCraft";
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "hidden";
    new dynobj@10325()["id"] = "toggledMark";
    // createNew@3842
    var tmp7 = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.toggledMark = tmp7.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "SkillIcon_Warning";
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "hidden";
    new dynobj@10325()["id"] = "durabilityIcon";
    // createNew@3842
    var tmp8 = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.durabilityIcon = tmp8.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp9 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "bottom-container"});
    this.bottomContainer = tmp9.obj;
    if (canHaveAttachment) {
      if (attachedItem != null) {
        if (attachedItem == null) {
        } else {
          // getCache@17608
        }
      } else {
        if ("EmptyAttachment" == null) {
        } else {
          // getCache@17608
        }
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = getCache("EmptyAttachment");
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp2 = createNew("item-icon", tmp9, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "attachment"});
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "counter-txt";
    new dynobj@10325()["id"] = "counter-txt";
    // createNew@3842
    var tmp10 = createNew("fmt-text", tmp9, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.counterTxt = tmp10.obj;
    // toLowerCase@1
    // addClass@3794
    this.dom.addClass(skill.kind.toLowerCase());
    if (skill.inf.props.isCombatSkill != null) {
    }
    if (skill.inf.props.isCombatSkill == true) {
    }
    // toggleClass@3797
    this.dom.toggleClass("combat-skill", false);
    if ([unknown enum variant] != [unknown enum variant]) {
    }
    if (skill.inf.props.flags && 1 << 5 != 0) {
    }
    // set_visible@3102
    // set_visible@3102
    // refresh@13909
    this.refresh();
  }
}

class ui.win.ship.SkillIcon extends ui.comp.Element {
  var displaySkill: ui.SkillInfo;
  var linkedWindow: ui.Window;
  var cooldown: Float;
  var cooldownStart: Float;
  var cooldownEnd: Float;
  var cooldownElement: h2d.Flow;
  var charge: Float;
  var chargeStart: Float;
  var chargeEnd: Float;
  var chargeElement: h2d.Flow;
  var progressElement: h2d.Flow;
  var startTime: Float;
  var endTime: Float;
  var toggled: Bool;
  var keyName: <none>;
  var reason: other;
  var rightClickActionText: <none>;
  var bgFill: h2d.Bitmap;
  var toggledMark: ui.comp.Icon;
  var durabilityIcon: ui.comp.Icon;
  var bottomContainer: h2d.Flow;
  var counterTxt: ui.comp.FmtText;
  static var ref: domkit.CompSkillIcon;

  dynamic function onStopDrag() {
    if (this.enable) {
      // playSfx@8643
      this.playSfx("UI_Skill_Click");
    }
  }

  dynamic function getTipContent(): h2d.Object {
    // get_skill@13891
    var skill = this.get_skill();
    if (skill.kind == "Empty") {
      return null;
    }
    var tip = new ui.win.ship.SkillTip@12940(skill, null, null);
    if (this.reason != null) {
      // addError@14181
      tip.addError(this.reason);
    }
    if (this.rightClickActionText != null) {
      // addAction@15400
      tip.addAction([unknown enum variant], this.rightClickActionText, null);
    }
    return tip;
  }

  dynamic function onOver() {
    if (this.enable) {
      // playSfx@8643
      this.playSfx("UI_Skill_Hover");
    }
  }

  static function __constructor__(skill: ui.win.ship.SkillIcon, configMode: ui.SkillInfo, parent: other, _: h2d.Object) {
    if (configMode == null) {
    }
    if (this.onOver == null) {
      // closure : onOver@13901
      this.onOver = this.onOver;
    }
    if (this.onStopDrag == null) {
      // closure : onStopDrag@13902
      this.onStopDrag = this.onStopDrag;
    }
    if (this.getTipContent == null) {
      // closure : getTipContent@13908
      this.getTipContent = this.getTipContent;
    }
    this.rightClickActionText = null;
    this.displaySkill = skill;
    // __constructor__@8666
    __constructor__(this, parent);
    // getTile@13707
    var tile = ui.$BaseUI.current.getTile(skill.inf.icon);
    var attachedItem = skill.attachment;
    // get_game@8357
    // getCompatibleAttachments@20587
    var canHaveAttachment = if (getCompatibleAttachments(skill.inf, this.get_game().me).length > 0) {
      true;
    } else {
      false;
    };
    this.bgFill = null;
    this.toggledMark = null;
    this.durabilityIcon = null;
    this.bottomContainer = null;
    this.counterTxt = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("skill-icon", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("skill-icon", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "bg-fill";
    new dynobj@10325()["id"] = "bg-fill";
    // createNew@3842
    var tmp1 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.bgFill = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "bg-border"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "bg-dots"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "bg-overlay-back"});
    if (tile != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp1 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "skillIco"});
      // set_src@18779
      set_src(tmp1.obj, tile);
      // initStyle@3802
      tmp1.initStyle("src", tile);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "bg-overlay-front"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp6 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "arrow-tip"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "AutoCraft";
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "hidden";
    new dynobj@10325()["id"] = "toggledMark";
    // createNew@3842
    var tmp7 = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.toggledMark = tmp7.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "SkillIcon_Warning";
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "hidden";
    new dynobj@10325()["id"] = "durabilityIcon";
    // createNew@3842
    var tmp8 = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.durabilityIcon = tmp8.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp9 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "bottom-container"});
    this.bottomContainer = tmp9.obj;
    if (canHaveAttachment) {
      if (attachedItem != null) {
        if (attachedItem == null) {
        } else {
          // getCache@17608
        }
      } else {
        if ("EmptyAttachment" == null) {
        } else {
          // getCache@17608
        }
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = getCache("EmptyAttachment");
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp2 = createNew("item-icon", tmp9, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "attachment"});
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "counter-txt";
    new dynobj@10325()["id"] = "counter-txt";
    // createNew@3842
    var tmp10 = createNew("fmt-text", tmp9, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.counterTxt = tmp10.obj;
    // toLowerCase@1
    // addClass@3794
    this.dom.addClass(skill.kind.toLowerCase());
    if (skill.inf.props.isCombatSkill != null) {
    }
    if (skill.inf.props.isCombatSkill == true) {
    }
    // toggleClass@3797
    this.dom.toggleClass("combat-skill", false);
    if ([unknown enum variant] != [unknown enum variant]) {
    }
    if (skill.inf.props.flags && 1 << 5 != 0) {
    }
    // set_visible@3102
    // set_visible@3102
    // refresh@13909
    this.refresh();
  }

  function get_skill(): ui.SkillInfo {
    if (this.displaySkill != null) {
      if (this.displaySkill.kind != "Empty") {
      }
    }
    if (this.displaySkill.kind == "EmptySlot") {
      return get_EMPTY();
    }
    return this.displaySkill;
  }

  function update(_: Float) {
    // get_game@8357
    var now = this.get_game().state.time;
    if (this.cooldownStart != 0) {
      var c = 1 - now - this.cooldownStart / this.cooldownEnd - this.cooldownStart;
      c = 0;
      this.cooldownEnd = 0;
      this.cooldownStart = 0;
      // set_cooldown@13904
    }
    if (this.chargeStart != 0) {
      c = 1 - now - this.chargeStart / this.chargeEnd - this.chargeStart;
      c = 0;
      this.chargeEnd = 0;
      this.chargeStart = 0;
      // set_charge@13905
    }
  }

  function isInProgress(): Bool {
    // get_game@8357
    var now = this.get_game().state.time;
    return false;
  }

  function set_keyName(_: <none>): <none> {
    if (name != null) {
      var tmp = this.dom;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "index"});
      // set_text@8414
    }
    this.keyName = name;
    return name;
  }

  function refreshCounter() {
    // fetchCounter@13896
    var v = this.fetchCounter();
    if (0 <= v) {
    }
    // set_visible@3102
    if (0 <= v) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      if (reg5 == 0) {
      }
      // toggleClass@3797
      this.counterTxt.dom.toggleClass("empty", false);
    }
  }

  function fetchCounter(): Int {
    // get_skill@13891
    if (this.get_skill().attachment != null) {
      var consumableCount = 0;
      // get_skill@13891
      // isItemOfType@20588
      consumableCount = if (isItemOfType(this.get_skill().attachment, "Fluid")) {
        // get_game@8357
        if (this.get_game().me.lastShip != null) {
        }
        if (null != null) {
          // get_skill@13891
          // consumableFluidCount@10620
        }
        if (null != null) {
          null;
        } else {
          0;
        };
      } else {
        // get_game@8357
        // get_skill@13891
        if (this.get_skill().attachment == null) {
        } else {
          // getCache@17608
        }
        // consumableCount@7141
        this.get_game().me.storage.consumableCount(getCache(this.get_skill().attachment));
      };
      // get_skill@13891
      if (this.get_skill().module != null) {
        // getAttribute@10723
      }
      var consumption = if (null != null) {
        null;
      } else {
        0;
      };
      return consumableCount / consumption;
      return consumableCount / consumption;
    }
    // get_skill@13891
    if (this.get_skill().kind == "Shield") {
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
        if (ship.shield != null) {
          if (!ship.shield.active) {
            if (ship.shield.currentCharge != ship.shield.maxCharge) {
              return ship.shield.currentCharge / ship.shield.maxCharge * 100;
            }
          }
        }
      }
    }
    return -1;
  }

  function setProgress(_: Float) {
    if (this.progressElement == null) {
      var mask = new h2d.filter.Mask@12933(this.bgFill, null, null);
      this.progressElement = new h2d.Flow@1073(this);
      // create@3841
      this.progressElement.dom = create("flow", this.progressElement, {class: "cooldown"});
      // set_filter@3095
    }
    this.progressElement.posChanged = true;
    this.progressElement.scaleY = p;
  }

  function hideProgress() {
    if (this.progressElement != null) {
      if (this.progressElement != null) {
        if (this.progressElement.parent != null) {
          this.progressElement.parent.visible(this.progressElement);
        }
      }
      this.progressElement = null;
    }
  }

  function set_reason(_: other): other {
    this.reason = r;
    if (r == null) {
    }
    // set_enable@8663
    // refreshTip@8650
    this.refreshTip();
    return this.reason;
  }

  function onRemove() {
    // isDragging@8639
    if (this.isDragging()) {
      // stopDrag@8640
      this.stopDrag();
    }
    // onRemove@3108
    this.onRemove();
  }

  function isSkill(_: ui.SkillInfo): Bool {
    if (s.kind == this.displaySkill.kind) {
    }
    if (s.module == this.displaySkill.module) {
    }
    return false;
  }

  function set_cooldown(_: Float): Float {
    this.cooldown = v;
    if (v == 0) {
      if (this.cooldownElement != null) {
        if (this.cooldownElement != null) {
          if (this.cooldownElement.parent != null) {
            this.cooldownElement.parent.visible(this.cooldownElement);
          }
        }
        this.cooldownElement = null;
      }
      return v;
    }
    if (this.cooldownElement == null) {
      var mask = new h2d.filter.Mask@12933(this.bgFill, null, null);
      this.cooldownElement = new h2d.Flow@1073(this);
      // create@3841
      this.cooldownElement.dom = create("flow", this.cooldownElement, {class: "cooldown"});
      // set_filter@3095
    }
    this.cooldownElement.posChanged = true;
    this.cooldownElement.scaleY = v;
    return v;
  }

  function set_charge(_: Float): Float {
    this.charge = v;
    if (v == 0) {
      if (this.chargeElement != null) {
        if (this.chargeElement != null) {
          if (this.chargeElement.parent != null) {
            this.chargeElement.parent.visible(this.chargeElement);
          }
        }
        this.chargeElement = null;
      }
      return v;
    }
    if (this.chargeElement == null) {
      this.chargeElement = new h2d.Flow@1073(this);
      // create@3841
      this.chargeElement.dom = create("flow", this.chargeElement, {class: "charge"});
    }
    this.chargeElement.posChanged = true;
    this.chargeElement.scaleY = v;
    return v;
  }

  function set_toggled(_: Bool): Bool {
    if (v == this.toggled) {
      return v;
    }
    this.toggled = v;
    // toggleClass@3797
    this.dom.toggleClass("toggled", this.toggled);
    return v;
  }

  function setRightClickAction(action: <none>, _: Function) {
    this.rightClickActionText = actionText;
    this.onRightClick = action;
  }

  function refresh() {
    // refreshCounter@13895
    this.refreshCounter();
    // get_skill@13891
    if (this.get_skill().module != null) {
      // get_skill@13891
      // allItemsDestroyed@10720
      if (this.get_skill().module.allItemsDestroyed()) {
        // addClass@3794
        this.dom.addClass("durability-destroyed");
      } else {
        // get_skill@13891
        // alloc_array@333
        // <none>@334
        var items = <none>(alloc_array([missing expr], 0));
        while (this.get_skill().module.itemEquipmentIds.length > 0) {
          if (this.get_skill().module.itemEquipmentIds.length <= 0) {
          }
          reg15++;
          // toItem@10728
          // push@64
        }
        while (items.length > 0) {
          if (items.length <= 0) {
            var item = null;
          }
          item = items.array[0];
          var i = 0;
          i++;
          // get_skill@13891
          // checkIndex@10715
          this.get_skill().module.checkIndex(i);
          if (this.get_skill().module.itemEquipmentIds.length <= i) {
          }
          var eq = this.get_skill().module.user.getEquippedItemState(this.get_skill().module.itemEquipmentIds.bytes[i << 2]);
          // get_skill@13891
          // get_game@8357
          // isSkillEnabled@10730
          if (eq.isSkillEnabled(this.get_skill().kind, this.get_game().me)) {
            // getDurability@6676
            var max = item.getDurability();
            if (max != -1) {
              var rem = item.<field7>();
              var ratio = rem / max;
              // addClass@3794
              this.dom.addClass("durability-critical");
              // addClass@3794
              this.dom.addClass("durability-warning");
            }
          }
        }
      }
    }
  }
}

class ui.win.ship.$SkillTip extends hl.Class {
  var ref: domkit.CompSkillTip;

  dynamic function getShip(): ent.Ship {
    var user = if (skill.module != null) {
      skill.module.user;
    } else {
      null;
    };
    if (user == null) {
      return null;
    }
    // check@14
    var ship = if (ent.$Ship.check(user)) {
      user;
    } else {
      null;
    };
    if (ship != null) {
      return ship;
    }
    // check@14
    var sm = if (ui.input.editor.$ShipModel.check(user)) {
      user;
    } else {
      null;
    };
    if (sm != null) {
      return sm.ship;
    }
    return null;
  }

  dynamic function __constructor__(fromItem: ui.SkillInfo, parent: st.ItemBase, _: h2d.Object) {
    // getTile@13707
    // __constructor__@15401
    __constructor__(this, ui.$BaseUI.current.getTile(skill.inf.icon), skill.inf.name, skill.inf.desc, parent);
    this.extraInfo = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("skill-tip", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("skill-tip", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = skill;
    alloc_array([missing expr], 2)[1] = fromItem;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("skill-attrib-list", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "extraInfo"});
    this.extraInfo = tmp.obj;
    if (skill.inf.props.isCombatSkill) {
      // addClass@3794
      this.dom.addClass("fight");
    }
    // getShip@20604
    var ship = getShip(skill);
    if (ship != null) {
    }
    if (skill.kind == "TeleportBack") {
      // set_visible@3102
      var target = ship.teleportBackLocation;
      if (target == null) {
        // set_text@8414
      } else {
        // getTargetDisplayName@27029
        // set_text@8414
      }
    } else {
      // set_visible@3102
    }
  }
}

class ui.win.ship.$SkillAttribList extends hl.Class {
  var ref: domkit.CompSkillAttribList;

  dynamic function __constructor__(fromItem: ui.SkillInfo, parent: st.ItemBase, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    // alloc_array@333
    // <none>@334
    var attribs = <none>(alloc_array([missing expr], 0));
    if (skill.inf.props.displayAttributes != null) {
      while (skill.inf.props.displayAttributes.length > 0) {
        reg14++;
        if (skill.inf.props.displayAttributes.length <= 0) {
          var a = null;
        }
        a = skill.inf.props.displayAttributes.array[0];
        var value = 0;
        var flags = 0;
        if (skill.module != null) {
          // getAttribute@10723
          value = skill.module.getAttribute(a.attr);
          // get_attr@1877
          if (get_attr(a).props.flags && 1 << 6 != 0) {
            value = value / skill.module.items.length;
          }
          // hasPatchedAttribute@10727
          if (skill.module.hasPatchedAttribute(a.attr)) {
            flags = flags || 2;
          }
          // get_attr@1877
          if (get_attr(a).props.flags && 1 << 12 != 0) {
            flags = flags || 8;
            value = value * 100;
          }
        }
        if (fromItem != null) {
          value = fromItem.<field8>(a.attr, skill.kind, $Math.NaN, null);
          // math_isnan@622
          if (!math_isnan(value)) {
            var baseValue = fromItem.<field8>(a.attr, skill.kind, null, true);
            if (value != baseValue) {
              flags = flags || 2;
            }
          }
        }
        // getAttribute@20617
        value = getAttribute(skill.inf, a.attr, $Math.NaN);
        // math_isnan@622
        if (math_isnan(value)) {
          continue;
        }
        // push@64
      }
    }
    // alloc_array@333
    // <none>@334
    this.attrComps = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("skill-attrib-list", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("skill-attrib-list", null);
    }
    if (attribs.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "attribs gbiglist"});
      while (attribs.length > 0) {
        if (attribs.length <= 0) {
          a = null;
        }
        a = attribs.array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 3)[0] = a.a;
        alloc_array([missing expr], 3)[1] = a.value;
        alloc_array([missing expr], 3)[2] = a.flags;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("attribute", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), {id: "attrComps"});
        // push@64
      }
    }
    while (this.attrComps.length > 0) {
      if (this.attrComps.length <= 0) {
        var comp = null;
      }
      comp = this.attrComps.array[0];
      0++;
      // get_kind@14122
      if (comp.get_kind() == "Damage") {
        var dmgs = {max: comp.value, min: comp.value};
        if (skill.module != null) {
          // getModuleDamageRange@20623
          dmgs = getModuleDamageRange(skill.module);
        }
        if (fromItem != null) {
          // getCombatAttribute@20621
          // getCombatAttribute@20621
          // getCombatAttribute@20621
          dmgs = {max: getCombatAttribute(fromItem, skill.kind, "Damage", skill.attachment, 0) * getCombatAttribute(fromItem, skill.kind, "BurstShotCount", skill.attachment, 1), min: getCombatAttribute(fromItem, skill.kind, "Damage", skill.attachment, 0) * getCombatAttribute(fromItem, skill.kind, "Reliability", skill.attachment, 1) * getCombatAttribute(fromItem, skill.kind, "BurstShotCount", skill.attachment, 1)};
        }
        // set_value@14125
        if (dmgs.max != dmgs.min) {
          // set_minValue@14126
        }
      }
      if (skill.module != null) {
        // allItemsDestroyed@10720
      }
      if (null) {
        // get_kind@14122
        if (comp.get_kind() == "MiningTier") {
          // set_value@14125
          // addClass@3794
          comp.dom.addClass("insufficient");
        }
        // get_kind@14122
        if (comp.get_kind() == "MiningPower") {
          // set_value@14125
          // addClass@3794
          comp.dom.addClass("insufficient");
        }
      }
    }
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.SkillAttribList {
  return new ui.win.ship.SkillAttribList@19006(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.SkillIcon {
  return new ui.win.ship.SkillIcon@2938(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.SkillTip {
  return new ui.win.ship.SkillTip@12940(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

