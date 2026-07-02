// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.SkillsEditor extends ui.comp.Element {
  var presetSetup: hl.types.ArrayObj;
  var availableSkills: hl.types.ArrayObj;
  var skillDrag: ui.win.ship.SkillIcon;
  var dragFromIndex: Int;
  var selectTargetIndex: Int;
  var modules: logic.UnitModules;
  var skillConfigPopup: ui.comp.SkillItemConfigPopup;
  var selector: ui.comp.SkillSelector;
  var widget: ui.win.ship.SkillsWidget;
  static var ref: domkit.CompSkillsEditor;

  dynamic function onModified() {}

  dynamic function onSkillItemToggled(skill: Int, e: <none>, done: Bool, _: Function) {}

  static function getSkillInfos(skillsSetup: hl.types.ArrayObj, modules: logic.UnitModules): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var results = <none>(alloc_array([missing expr], 0));
    while (skillsSetup.length > 0) {
      if (skillsSetup.length <= 0) {
        var skill = null;
      }
      skill = skillsSetup.array[0];
      0++;
      if (skill != null) {
        if (modules != null) {
          // getModule@10905
        }
        if (null != null) {
          var mod = null;
        }
        mod = null;
        // get@1423
        if (get(skill.attachmentId) != null) {
        }
        // push@64
      }
      // push@64
    }
    return results;
  }

  static function __constructor__(parent: ui.comp.SkillsEditor, _: h2d.Object) {
    if (this.onModified == null) {
      // closure : onModified@15385
      this.onModified = this.onModified;
    }
    if (this.onSkillItemToggled == null) {
      // closure : onSkillItemToggled@15386
      this.onSkillItemToggled = this.onSkillItemToggled;
    }
    this.selectTargetIndex = -1;
    this.dragFromIndex = -1;
    // alloc_array@333
    // <none>@334
    this.availableSkills = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.presetSetup = <none>(alloc_array([missing expr], 0));
    // __constructor__@8666
    __constructor__(this, parent);
    this.selector = null;
    this.widget = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("skills-editor", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("skills-editor", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("skill-selector", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "selector"});
    this.selector = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "preset-bar"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("skills-widget", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "widget"});
    this.widget = tmp3.obj;
  }

  function setup(currentPreset: hl.types.ArrayObj, modules: hl.types.ArrayObj, _: logic.UnitModules) {
    this.availableSkills = availableSkills;
    // deepCopy@20608
    this.presetSetup = deepCopy(currentPreset);
    this.modules = modules;
    // refreshSkills@15392
    this.refreshSkills();
  }

  function setSlot(skillKind: Int, _: <none>) {
    if (skillKind != null) {
    }
    if (skillKind == "Empty") {
      var prev = if (this.presetSetup.length <= slotIndex) {
        null;
      } else {
        this.presetSetup.array[slotIndex];
      };
      if (prev != null) {
        // canUnslot@15395
      }
      if (this.canUnslot(prev.kind)) {
        if (this.presetSetup.length <= slotIndex) {
          // __expand@84
          this.presetSetup.__expand(slotIndex);
        }
        this.presetSetup.array[slotIndex] = null;
      }
    } else {
      // presetIndexOfSkillKind@20609
      var existingIndex = presetIndexOfSkillKind(this.presetSetup, skillKind);
      if (existingIndex != -1) {
        if (this.presetSetup.length <= slotIndex) {
        }
        if (this.presetSetup.array[slotIndex] != null) {
          prev = if (this.presetSetup.length <= existingIndex) {
            null;
          } else {
            this.presetSetup.array[existingIndex];
          };
          if (this.presetSetup.length <= slotIndex) {
          }
          if (this.presetSetup.length <= existingIndex) {
            // __expand@84
            this.presetSetup.__expand(existingIndex);
          }
          this.presetSetup.array[existingIndex] = this.presetSetup.array[slotIndex];
          if (this.presetSetup.length <= slotIndex) {
            // __expand@84
            this.presetSetup.__expand(slotIndex);
          }
          this.presetSetup.array[slotIndex] = prev;
        } else {
          if (this.presetSetup.length <= existingIndex) {
          }
          if (this.presetSetup.length <= slotIndex) {
            // __expand@84
            this.presetSetup.__expand(slotIndex);
          }
          this.presetSetup.array[slotIndex] = this.presetSetup.array[existingIndex];
          if (this.presetSetup.length <= existingIndex) {
            // __expand@84
            this.presetSetup.__expand(existingIndex);
          }
          this.presetSetup.array[existingIndex] = null;
        }
      } else {
        prev = if (this.presetSetup.length <= slotIndex) {
          null;
        } else {
          this.presetSetup.array[slotIndex];
        };
        if (prev != null) {
          // canUnslot@15395
        }
        if (this.canUnslot(prev.kind)) {
          if (this.presetSetup.length <= slotIndex) {
            // __expand@84
            this.presetSetup.__expand(slotIndex);
          }
          this.presetSetup.array[slotIndex] = new st.dat.Skill@1038(skillKind, null);
        }
      }
    }
    // refreshSkills@15392
    this.refreshSkills();
    this.onModified();
  }

  function getHoveredIndex(): Int {
    var slotIndex = -1;
    while (this.widget.skills.length > 0) {
      if (this.widget.skills.length <= 0) {
        var s = null;
      }
      s = this.widget.skills.array[0];
      var i = 0;
      i++;
      // isOver@3765
      if (s.interactive.isOver()) {
        slotIndex = i;
        break;
      }
    }
    return slotIndex;
  }

  function toggleSelector(_: Int) {
    if (this.selector.visible) {
      // close@15405
      this.selector.close();
    } else {
      this.selectTargetIndex = skillIndex;
      // updateSelector@15391
      this.updateSelector();
      // open@15406
      this.selector.open();
    }
  }

  function updateSelector() {
    // alloc_array@333
    // <none>@334
    var remainingSkills = <none>(alloc_array([missing expr], 0));
    while (this.availableSkills.length > 0) {
      if (this.availableSkills.length <= 0) {
      }
      0++;
      // presetContainsSkillKind@20610
      if (!presetContainsSkillKind(this.presetSetup, this.availableSkills.array[0])) {
        // push@64
      }
    }
    // closure : <none>@27041
    // setSkills@15407
    this.selector.setSkills(remainingSkills, this.modules, this.<none>);
    if (remainingSkills.length == 0) {
      // close@15405
      this.selector.close();
    }
  }

  function refreshSkills() {
    // getSkillInfos@15440
    // setSkills@13890
    setSkills(this.widget, 0, st.dat._SkillPresets.$SkillPresets_Fields_.LENGTH, getSkillInfos(this.presetSetup, this.modules), null, new ui.SkillInfo@2532("EmptySlot", null, null), [unknown enum variant]);
    // updateSelector@15391
    reg1.updateSelector();
    if (this.skillConfigPopup != null) {
      // getScene@3101
      if (this.skillConfigPopup.getScene() == null) {
        this.skillConfigPopup = null;
      }
    }
    while (this.widget.skills.length > 0) {
      if (this.widget.skills.length <= 0) {
        var skillIcon = null;
      }
      skillIcon = this.widget.skills.array[0];
      var index = 0;
      index++;
      if (this.enable) {
        // get_skill@13891
        var skill = skillIcon.get_skill();
        if (skill.kind == "Empty") {
          // hasSkills@15408
          if (this.selector.hasSkills()) {
            // closure capture
            <construct0>().0 = index;
            // closure capture
            <construct0>().1 = reg1;
            // closure : <none>@27042
            skillIcon.onClick = (_: other) -> {
              // toggleSelector@15390
              reg0.1.toggleSelector(reg0.0);
            };
          }
          // addClass@3794
          skillIcon.dom.addClass("disabled");
          continue;
        }
        // configureDrag@15397
        reg1.configureDrag(skillIcon, index);
        // refresh@13909
        skillIcon.refresh();
        if (skill.module != null) {
          // closure capture
          <construct0>().0 = reg24;
          // closure capture
          <construct0>().1 = skillIcon;
          // closure capture
          <construct0>().2 = this;
          // closure : <none>@27043
          // setRightClickAction@13907
          skillIcon.setRightClickAction($Texts.ship_editor_skill_settings, (_: other) -> {
            // removeTip@8649
            reg0.1.removeTip();
            // removeSkillConfigPopup@15394
            reg0.2.removeSkillConfigPopup();
            // createSkillConfigPopup@15393
            reg0.2.skillConfigPopup = reg0.2.createSkillConfigPopup(reg0.1, reg0.0);
          });
          if (this.skillConfigPopup != null) {
            // get_skill@13891
            if (this.skillConfigPopup.skill.kind == skillIcon.get_skill().kind) {
              // createSkillConfigPopup@15393
              this.skillConfigPopup = reg1.createSkillConfigPopup(skillIcon, reg24);
            }
          }
        }
      }
    }
  }

  function createSkillConfigPopup(index: ui.win.ship.SkillIcon, _: Int): ui.comp.SkillItemConfigPopup {
    var popup = new ui.comp.SkillItemConfigPopup@2940([missing expr], skillIcon);
    // closure : <none>@27044
    popup.onItemToggled = this.<none>;
    // closure capture
    <construct0>().0 = index;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@27045
    popup.onAttachmentSelected = (selectedItem: other, _: st.ItemBase) -> {
      var skill = if (selectedItem.1.presetSetup.length <= selectedItem.0) {
        null;
      } else {
        selectedItem.1.presetSetup.array[selectedItem.0];
      };
      if (skill != null) {
        // getKind@6667
        // fromKind@1425
        if (skill.obj != null) {
        }
        skill.attachmentId = fromKind(reg1.getKind());
        selectedItem.1.onModified();
      }
    };
    return popup;
  }

  function removeSkillConfigPopup() {
    if (this.skillConfigPopup != null) {
      if (this.skillConfigPopup != null) {
        if (this.skillConfigPopup.parent != null) {
          this.skillConfigPopup.parent.visible(this.skillConfigPopup);
        }
      }
      this.skillConfigPopup = null;
    }
  }

  function canUnslot(_: <none>): Bool {
    // get@532
    var inf = $Data.skill.byId.get(skillKind);
    if (inf.props.isCombatSkill) {
      // get_game@8357
      var combat = if (this.get_game().me.currentShip != null) {
        this.get_game().me.currentShip.combat;
      } else {
        null;
      };
      if (combat == null) {
        return true;
      }
      // getSkillState@10928
      if (combat.getSkillState(skillKind) != [unknown enum variant]) {
        // isSkillInSustain@10926
      }
      if (!combat.isSkillInSustain(skillKind)) {
      }
      return false;
    }
    // get_game@8357
    // isSkillActive@13878
    return !this.get_game().ui.skillBar.isSkillActive(skillKind);
  }

  function configureSelect(_: ui.win.ship.SkillIcon) {
    // closure capture
    <construct0>().0 = skillIcon;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@27046
    skillIcon.onClick = (_: other) -> {
      // close@15405
      reg0.1.selector.close();
      // get_skill@13891
      // setSlot@15388
      reg0.1.setSlot(reg0.1.selectTargetIndex, reg0.0.get_skill().kind);
    };
  }

  function configureDrag(indexInPreset: ui.win.ship.SkillIcon, _: other) {
    indexInPreset = if (indexInPreset == null) {
      -1;
    } else {
      indexInPreset;
    };
    // set_draggable@8645
    // closure capture
    <construct0>().0 = icon;
    // closure capture
    <construct0>().1 = indexInPreset;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@27047
    icon.onStartDrag = (_: other) -> {
      // get_game@8357
      // closure : <none>@27048
      // wait@10277
      reg0.2.get_game().globalEvents.wait(0.15, (_: other) -> {
        // isDragging@8639
        if (reg0.0.isDragging()) {
          // get_skill@13891
          // clone@13910
          reg0.2.skillDrag = new ui.win.ship.SkillIcon@2938(reg0.0.get_skill().clone(), null, reg0.2);
          // addClass@3794
          reg0.2.skillDrag.dom.addClass("dragging");
          // set_enableInteractive@8338
          if (0 <= reg0.1) {
            // close@15405
            reg0.2.selector.close();
            reg0.2.dragFromIndex = reg0.1;
          }
        }
      });
    };
    // closure : <none>@27049
    icon.onUpdateDrag = this.<none>;
    var onStopDrag = icon.onStopDrag;
    // closure capture
    <construct0>().0 = icon;
    // closure capture
    <construct0>().1 = this;
    // closure capture
    <construct0>().2 = onStopDrag;
    // closure : <none>@27050
    icon.onStopDrag = (_: other) -> {
      if (reg0.1.skillDrag != null) {
        // preventClick@3753
        reg0.0.interactive.preventClick();
        // getHoveredIndex@15389
        var slotIndex = reg0.1.getHoveredIndex();
        if (slotIndex != -1) {
          // get_skill@13891
          // setSlot@15388
          reg0.1.setSlot(slotIndex, reg0.0.get_skill().kind);
        } else {
          if (reg0.1.dragFromIndex != -1) {
            // setSlot@15388
            reg0.1.setSlot(reg0.1.dragFromIndex, null);
          }
        }
        if (reg0.1.skillDrag != null) {
          if (reg0.1.skillDrag.parent != null) {
            reg0.1.skillDrag.parent.visible(reg0.1.skillDrag);
          }
        }
        reg0.1.skillDrag = null;
        reg0.1.dragFromIndex = -1;
      }
      reg0.2();
    };
  }
}

class ui.comp.PopupMenu extends ui.Window {
  var follow: h2d.Object;
  var firstDisplay: Bool;
  static var ref: domkit.CompPopupMenu;

  static function __constructor__(follow: ui.comp.PopupMenu, _: h2d.Object) {
    this.firstDisplay = true;
    // __constructor__@10257
    __constructor__(this);
    this.follow = follow;
    // set_group@10242
  }

  function syncPosition() {
    var pos = this.follow.parentContainer(null, null);
    // getBounds@3089
    var meBounds = this.getBounds(null, null);
    var alignX = 0;
    this.posChanged = true;
    this.x = pos.xMin + alignX * pos.xMax - meBounds.xMax - meBounds.xMin - pos.xMin;
    this.posChanged = true;
    this.y = pos.yMin - meBounds.yMax - meBounds.yMin;
  }

  function sync(_: h2d.RenderContext) {
    if (this.firstDisplay) {
      // syncPosition@15412
      this.syncPosition();
      // getBounds@3089
      var b = this.getBounds(null, null);
      // getScene@3101
      var width = this.getScene().width;
      this.posChanged = true;
      this.x = width - b.xMax - this.x;
      this.posChanged = true;
      this.x = 0;
      this.firstDisplay = false;
    }
    // sync@8362
    this.sync(ctx);
  }

  function init() {
    // init@10236
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("popup-menu", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("popup-menu", null);
    }
  }

  function onAdd() {
    // onAdd@3107
    this.onAdd();
    if (!$Main.PREFS.keepTips) {
      // closure : onEvent@15418
      // addEventTarget@2960
      getInstance().addEventTarget(this.onEvent);
    }
  }

  function onRemove() {
    // onRemove@10245
    this.onRemove();
    // closure : onEvent@15418
    // removeEventTarget@2961
    getInstance().removeEventTarget(this.onEvent);
  }

  function isMouseOver(): Bool {
    // getScene@3101
    var scene = this.getScene();
    // getBounds@3089
    var b = this.getBounds(null, null);
    // get_mouseX@3177
    // get_mouseY@3178
    return false;
  }

  function onEvent(_: hxd.Event) {
    if (this.visible) {
      if (event.kind == [unknown enum variant]) {
        if (!this.isMouseOver()) {
          // close@15419
          this.close();
        }
      }
    }
  }

  function close() {
    if (this.parent != null) {
      this.parent.visible(this);
    }
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    if (this.follow != null) {
      if (!this.follow.allocated) {
        if (this.parent != null) {
          this.parent.visible(this);
        }
      }
    }
  }
}

class ui.comp.SkillItemConfigPopup extends ui.comp.PopupMenu {
  var skill: ui.SkillInfo;
  var selectDialog: ui.win.SelectItem;
  var skillLabel: ui.comp.FmtText;
  var skillDesc: ui.comp.FmtText;
  var itemContainer: h2d.Flow;
  var attachmentButton: ui.comp.Button;
  static var ref: domkit.CompSkillItemConfigPopup;

  dynamic function onAttachmentSelected(_: st.ItemBase) {}

  dynamic function onItemToggled(skillKind: Int, enabled: <none>, done: Bool, _: Function) {}

  static function __constructor__(skill: ui.comp.SkillItemConfigPopup, follow: ui.SkillInfo, _: h2d.Object) {
    if (this.onItemToggled == null) {
      // closure : onItemToggled@15430
      this.onItemToggled = this.onItemToggled;
    }
    if (this.onAttachmentSelected == null) {
      // closure : onAttachmentSelected@15431
      this.onAttachmentSelected = this.onAttachmentSelected;
    }
    this.skill = skill;
    // __constructor__@15421
    __constructor__(this, follow);
  }

  function updateSkill(_: ui.SkillInfo) {
    this.skill = skill;
    // rebuild@10243
    this.rebuild();
  }

  function init() {
    // init@15414
    this.init();
    // get_game@8357
    // getCompatibleAttachments@20587
    var compatibleAttachments = getCompatibleAttachments(this.skill.inf, this.get_game().me);
    var attachmentTypeName = if (this.skill.inf.props != null) {
      this.skill.inf.props.attachmentTypeText;
    } else {
      null;
    };
    var attachmentTypeTitle = if (attachmentTypeName != null) {
      $Texts.ui_skill_selected_attachment({type: attachmentTypeName});
    } else {
      $Texts.ship_editor_ammo_selection;
    };
    var mayHaveAttachment = if (compatibleAttachments.length > 0) {
      true;
    } else {
      false;
    };
    // getTile@13707
    var ico = ui.$BaseUI.current.getTile(this.skill.inf.icon);
    this.skillLabel = null;
    this.skillDesc = null;
    this.itemContainer = null;
    this.attachmentButton = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("skill-item-config-popup", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("skill-item-config-popup", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh1 gtitle"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "skill-label"});
    this.skillLabel = tmp.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "skill-ico"});
    // set_src@18779
    set_src(tmp.obj, ico);
    // initStyle@3802
    tmp.initStyle("src", ico);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "skill-desc"});
    this.skillDesc = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this.skill;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("skill-attrib-list", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title gh3"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "item-container gbiglist";
    new dynobj@10325()["id"] = "item-container";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.itemContainer = tmp.obj;
    if (mayHaveAttachment) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    }
    if (mayHaveAttachment) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "attachment-cont"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "big";
      new dynobj@10325()["id"] = "attachmentButton";
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.attachmentButton = tmp.obj;
      // alloc_array@333
      // getAttachmentItem@15427
      alloc_array([missing expr], 2)[0] = this.getAttachmentItem();
      // getAttachmentCount@15428
      alloc_array([missing expr], 2)[1] = this.getAttachmentCount();
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {class: "item"});
    }
    // set_text@8414
    // set_text@8414
    // updateItems@15429
    this.updateItems();
    if (this.skill.inf.props.isCombatSkill) {
      // addClass@3794
      this.dom.addClass("fight");
    }
    // set_enableInteractive@8338
    // set_enableClose@10232
    // addClass@3794
    this.dom.addClass("select-window");
    if (mayHaveAttachment) {
      // closure capture
      <construct0>().0 = compatibleAttachments;
      // closure capture
      <construct0>().1 = attachmentTypeTitle;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@27019
      this.attachmentButton.onClick = (_: other) -> {
        // get_game@8357
        if (null == null) {
        } else {
          // closure : <none>@27020
        }
        // getWindow@13701
        var dialog = reg0.2.get_game().ui.getWindow(ui.win.$SelectItem, null.<none>);
        dialog = if (dialog == null) {
          // closure : <none>@27021
          // closure : <none>@27022
          new dynobj@10325()["filter"] = (i: other, _: st.ItemBase) -> {
            // getKind@6667
            // contains@73
            return i.0.contains(reg1.getKind());
          };
          new dynobj@10325()["access"] = [missing expr];
          new ui.win.SelectItem@2941((selectedItem: other, _: st.ItemBase) -> {
            selectedItem.2.onAttachmentSelected(reg1);
            // split@7
            // shift@66
            var label = selectedItem.1.split(" ").shift();
            // get_game@8357
            // set@533
            new haxe.ds.StringMap@137().set("Label", label);
            // playSfx@13683
          }, new dynobj@10325());
        } else {
          if (dialog != null) {
            if (dialog.parent != null) {
              dialog.parent.visible(dialog);
            }
          }
          null;
        };
        reg0.2.selectDialog = dialog;
      };
    }
  }

  function onRemove() {
    // onRemove@15416
    this.onRemove();
    // get_game@8357
    if (null == null) {
    } else {
      // closure : <none>@27020
    }
    // getWindow@13701
    if (this.get_game().ui.getWindow(ui.win.$SelectItem, null.<none>) != null) {
      if (this.get_game().ui.getWindow(ui.win.$SelectItem, null.<none>) != null) {
        if (this.get_game().ui.getWindow(ui.win.$SelectItem, null.<none>).parent != null) {
          this.get_game().ui.getWindow(ui.win.$SelectItem, null.<none>).parent.visible(this.get_game().ui.getWindow(ui.win.$SelectItem, null.<none>));
        }
      }
    }
  }

  function getContentAccess(): other {
    // get_game@8357
    var ship = this.get_game().me.lastShip;
    var access = new st.Temporary@12344([unknown enum variant], null);
    if (access == null) {
    } else {
      if (access. == null) {
        access. = access;
      }
    }
    // getContent@7134
    // storeAll@22109
    if (access == null) {
    } else {
      if (access. == null) {
        access. = access;
      }
    }
    // get_game@8357
    // getContent@7134
    // storeAll@22109
    if (ship.systems != null) {
    }
    if (null != null) {
      if (ship.systems.tanks == null) {
      }
      while (ship.systems.tanks.array.length > 0) {
        reg18++;
        if (ship.systems.tanks.array.length <= 0) {
          var t = null;
        }
        t = ship.systems.tanks.array.array[0];
        if (t.content != 0) {
          // get@1423
          if (get(t.content) != null) {
          }
          if (null == null) {
          }
          // getCache@17608
          // store@7144
          access.store(getCache(null), t.quantity);
        }
      }
    }
    if (access == null) {
    } else {
      if (access. == null) {
        access. = access;
      }
    }
    return access;
  }

  function isMouseOver(): Bool {
    if (this.selectDialog != null) {
      // getScene@3101
      if (this.selectDialog.getScene() == null) {
      }
      if (this.selectDialog.removedFrame == hxd.$Timer.frameCount) {
        return true;
      }
      this.selectDialog = null;
    }
    // isMouseOver@15417
    return this.isMouseOver();
  }

  function getAttachmentItem(): st.ItemBase {
    var k = if (this.skill.attachment != null) {
      this.skill.attachment;
    } else {
      "EmptySlot";
    };
    if (k == null) {
    } else {
      // getCache@17608
    }
    return getCache(k);
  }

  function getAttachmentCount(): other {
    if (this.skill.attachment == null) {
      return null;
    }
    // isItemOfType@20588
    if (isItemOfType(this.skill.attachment, "Fluid")) {
      // get_game@8357
      if (this.get_game().me.lastShip != null) {
      }
      if (null != null) {
        // consumableFluidCount@10620
      }
      if (null != null) {
        return null;
      }
      return 0;
    }
    // get_game@8357
    if (this.skill.attachment == null) {
    } else {
      // getCache@17608
    }
    // consumableCount@7141
    return this.get_game().me.storage.consumableCount(getCache(this.skill.attachment));
  }

  function updateItems() {
    if (this.skill.module == null) {
      return;
    }
    // alloc_array@333
    // <none>@334
    var items = <none>(alloc_array([missing expr], 0));
    while (this.skill.module.itemEquipmentIds.length > 0) {
      if (this.skill.module.itemEquipmentIds.length <= 0) {
      }
      reg14++;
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
      // checkIndex@10715
      this.skill.module.checkIndex(i);
      if (this.skill.module.itemEquipmentIds.length <= i) {
      }
      var eq = this.skill.module.user.getEquippedItemState(this.skill.module.itemEquipmentIds.bytes[i << 2]);
      var line = new ui.comp.SkillItemConfigLine@19037(this.skill, item, eq, this.itemContainer);
      // closure capture
      <construct0>().0 = i;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@27023
    }
  }
}

class ui.comp.SkillSelector extends ui.comp.tip.TitleTip {
  var skillsIcons: hl.types.ArrayObj;
  var registeredToGlobalEvents: Bool;
  var skillsCont: h2d.Flow;
  static var ref: domkit.CompSkillSelector;

  static function __constructor__(parent: ui.comp.SkillSelector, _: h2d.Object) {
    // alloc_array@333
    // <none>@334
    this.skillsIcons = <none>(alloc_array([missing expr], 0));
    // __constructor__@15401
    __constructor__(this, null, $Texts.ship_editor_skills_selector, null, parent);
    this.skillsCont = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("skill-selector", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("skill-selector", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "skills-cont";
    new dynobj@10325()["id"] = "skills-cont";
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.skillsCont = tmp1.obj;
    // set_enableInteractive@8338
    if (!$Main.PREFS.keepTips) {
      // closure : onEvent@15404
      // addEventTarget@2960
      getInstance().addEventTarget(this.onEvent);
      this.registeredToGlobalEvents = true;
    }
  }

  function isMouseOver(): Bool {
    // isOver@3765
    if (this.interactive.isOver()) {
      return true;
    }
    while (this.skillsIcons.length > 0) {
      if (this.skillsIcons.length <= 0) {
        var si = null;
      }
      si = this.skillsIcons.array[0];
      0++;
      // isOver@3765
      if (si.interactive.isOver()) {
        return true;
      }
    }
    return false;
  }

  function onRemove() {
    // onRemove@3108
    this.onRemove();
    if (this.registeredToGlobalEvents) {
      // closure : onEvent@15404
      // removeEventTarget@2961
      getInstance().removeEventTarget(this.onEvent);
    }
  }

  function onEvent(_: hxd.Event) {
    if (this.visible) {
      if (event.kind == [unknown enum variant]) {
        // isMouseOver@15402
        if (!this.isMouseOver()) {
          // close@15405
          this.close();
        }
      }
    }
  }

  function close() {
    // toggleClass@3797
    this.dom.toggleClass("opened", false);
  }

  function open() {
    // toggleClass@3797
    this.dom.toggleClass("opened", true);
  }

  function setSkills(modules: hl.types.ArrayObj, configure: logic.UnitModules, _: Function) {
    // removeChildren@8328
    this.skillsCont.removeChildren();
    // resize@83
    this.skillsIcons.resize(0);
    while (skills.length > 0) {
      if (skills.length <= 0) {
        var s = null;
      }
      s = skills.array[0];
      0++;
      if (modules != null) {
        // getModule@10905
      }
      if (null != null) {
        var mod = null;
      }
      mod = null;
      var skillIcon = new ui.win.ship.SkillIcon@2938(new ui.SkillInfo@2532(s, null, mod), [unknown enum variant], this.skillsCont);
      // push@64
      configure(skillIcon);
    }
  }

  function hasSkills(): Bool {
    if (this.skillsIcons.length > 0) {
    }
    return false;
  }
}

class ui.comp.$SkillSelector extends hl.Class {
  var ref: domkit.CompSkillSelector;

  dynamic function __constructor__(_: h2d.Object) {
    // alloc_array@333
    // <none>@334
    this.skillsIcons = <none>(alloc_array([missing expr], 0));
    // __constructor__@15401
    __constructor__(this, null, $Texts.ship_editor_skills_selector, null, parent);
    this.skillsCont = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("skill-selector", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("skill-selector", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "skills-cont";
    new dynobj@10325()["id"] = "skills-cont";
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.skillsCont = tmp1.obj;
    // set_enableInteractive@8338
    if (!$Main.PREFS.keepTips) {
      // closure : onEvent@15404
      // addEventTarget@2960
      getInstance().addEventTarget(this.onEvent);
      this.registeredToGlobalEvents = true;
    }
  }
}

class ui.comp.$PopupMenu extends hl.Class {
  var ref: domkit.CompPopupMenu;

  dynamic function __constructor__(_: h2d.Object) {
    this.firstDisplay = true;
    // __constructor__@10257
    __constructor__(this);
    this.follow = follow;
    // set_group@10242
  }
}

class ui.comp.$SkillItemConfigPopup extends hl.Class {
  var ref: domkit.CompSkillItemConfigPopup;

  dynamic function __constructor__(follow: ui.SkillInfo, _: h2d.Object) {
    if (this.onItemToggled == null) {
      // closure : onItemToggled@15430
      this.onItemToggled = this.onItemToggled;
    }
    if (this.onAttachmentSelected == null) {
      // closure : onAttachmentSelected@15431
      this.onAttachmentSelected = this.onAttachmentSelected;
    }
    this.skill = skill;
    // __constructor__@15421
    __constructor__(this, follow);
  }
}

class ui.comp.$SkillsEditor extends hl.Class {
  var ref: domkit.CompSkillsEditor;

  dynamic function getSkillInfos(modules: logic.UnitModules): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var results = <none>(alloc_array([missing expr], 0));
    while (skillsSetup.length > 0) {
      if (skillsSetup.length <= 0) {
        var skill = null;
      }
      skill = skillsSetup.array[0];
      0++;
      if (skill != null) {
        if (modules != null) {
          // getModule@10905
        }
        if (null != null) {
          var mod = null;
        }
        mod = null;
        // get@1423
        if (get(skill.attachmentId) != null) {
        }
        // push@64
      }
      // push@64
    }
    return results;
  }

  dynamic function __constructor__(_: h2d.Object) {
    if (this.onModified == null) {
      // closure : onModified@15385
      this.onModified = this.onModified;
    }
    if (this.onSkillItemToggled == null) {
      // closure : onSkillItemToggled@15386
      this.onSkillItemToggled = this.onSkillItemToggled;
    }
    this.selectTargetIndex = -1;
    this.dragFromIndex = -1;
    // alloc_array@333
    // <none>@334
    this.availableSkills = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.presetSetup = <none>(alloc_array([missing expr], 0));
    // __constructor__@8666
    __constructor__(this, parent);
    this.selector = null;
    this.widget = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("skills-editor", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("skills-editor", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("skill-selector", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "selector"});
    this.selector = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "preset-bar"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("skills-widget", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "widget"});
    this.widget = tmp3.obj;
  }
}

class ui.comp.$SkillItemConfigLine extends hl.Class {
  var ref: domkit.CompSkillItemConfigLine;

  dynamic function __constructor__(item: ui.SkillInfo, state: st.ItemBase, parent: st.dat.EquippedShipItem, _: h2d.Object) {
    if (this.onToggle == null) {
      // closure : onToggle@27014
      this.onToggle = this.onToggle;
    }
    // __constructor__@8666
    __constructor__(this, parent);
    var text = item.<field6>();
    // getDurability@6676
    var md = item.getDurability();
    var rd = item.<field7>();
    var pc = 100 * rd / md;
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // __add__@21
    text = text + " " + pc + "%";
    // get_game@8357
    // getAvailability@10731
    var availability = state.getAvailability(this.get_game().me);
    // get_game@8357
    // isSkillEnabled@10730
    var enabled = state.isSkillEnabled(skill.kind, this.get_game().me);
    this.checkbox = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("skill-item-config-line", this, {class: "item"});
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("skill-item-config-line", null);
      // initAttributes@3803
      tmp.initAttributes({class: "item"});
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = item;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = text;
    alloc_array([missing expr], 2)[1] = enabled;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("checkbox", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "checkbox"});
    this.checkbox = tmp.obj;
    // closure : <none>@27016
    tmp.obj.onChange = this.<none>;
    if (availability != [unknown enum variant]) {
      // set_enable@8663
      // addClass@3794
      this.dom.addClass("destroyed");
      switch (availability.constructorIndex) {
        case 0:
        case 1:
          // set_tipText@8648
        case 2:
          // set_tipText@8648
      }
    }
  }
}

class ui.comp.SkillItemConfigLine extends ui.comp.Element {
  var checkbox: ui.comp.Checkbox;
  static var ref: domkit.CompSkillItemConfigLine;

  dynamic function onToggle(_: Bool) {}

  static function __constructor__(skill: ui.comp.SkillItemConfigLine, item: ui.SkillInfo, state: st.ItemBase, parent: st.dat.EquippedShipItem, _: h2d.Object) {
    if (this.onToggle == null) {
      // closure : onToggle@27014
      this.onToggle = this.onToggle;
    }
    // __constructor__@8666
    __constructor__(this, parent);
    var text = item.<field6>();
    // getDurability@6676
    var md = item.getDurability();
    var rd = item.<field7>();
    var pc = 100 * rd / md;
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // __add__@21
    text = text + " " + pc + "%";
    // get_game@8357
    // getAvailability@10731
    var availability = state.getAvailability(this.get_game().me);
    // get_game@8357
    // isSkillEnabled@10730
    var enabled = state.isSkillEnabled(skill.kind, this.get_game().me);
    this.checkbox = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("skill-item-config-line", this, {class: "item"});
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("skill-item-config-line", null);
      // initAttributes@3803
      tmp.initAttributes({class: "item"});
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = item;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = text;
    alloc_array([missing expr], 2)[1] = enabled;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("checkbox", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "checkbox"});
    this.checkbox = tmp.obj;
    // closure : <none>@27016
    tmp.obj.onChange = this.<none>;
    if (availability != [unknown enum variant]) {
      // set_enable@8663
      // addClass@3794
      this.dom.addClass("destroyed");
      switch (availability.constructorIndex) {
        case 0:
        case 1:
          // set_tipText@8648
        case 2:
          // set_tipText@8648
      }
    }
  }
}

static function <none>(b: ui.comp.SkillItemConfigLine, _: Bool) {
  b.onToggle(reg1);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.SkillItemConfigLine {
  return new ui.comp.SkillItemConfigLine@19037(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(selectedItem: other, _: st.ItemBase) {
  selectedItem.2.onAttachmentSelected(reg1);
  // split@7
  // shift@66
  var label = selectedItem.1.split(" ").shift();
  // get_game@8357
  // set@533
  new haxe.ds.StringMap@137().set("Label", label);
  // playSfx@13683
}

static function <none>(i: other, _: st.ItemBase): Bool {
  // getKind@6667
  // contains@73
  return i.0.contains(reg1.getKind());
}

static function <none>(_: other) {
  // get_game@8357
  if (null == null) {
  } else {
    // closure : <none>@27020
  }
  // getWindow@13701
  var dialog = reg0.2.get_game().ui.getWindow(ui.win.$SelectItem, null.<none>);
  dialog = if (dialog == null) {
    // closure : <none>@27021
    // closure : <none>@27022
    new dynobj@10325()["filter"] = (i: other, _: st.ItemBase) -> {
      // getKind@6667
      // contains@73
      return i.0.contains(reg1.getKind());
    };
    new dynobj@10325()["access"] = [missing expr];
    new ui.win.SelectItem@2941((selectedItem: other, _: st.ItemBase) -> {
      selectedItem.2.onAttachmentSelected(reg1);
      // split@7
      // shift@66
      var label = selectedItem.1.split(" ").shift();
      // get_game@8357
      // set@533
      new haxe.ds.StringMap@137().set("Label", label);
      // playSfx@13683
    }, new dynobj@10325());
  } else {
    if (dialog != null) {
      if (dialog.parent != null) {
        dialog.parent.visible(dialog);
      }
    }
    null;
  };
  reg0.2.selectDialog = dialog;
}

static function <none>(_: other) {
  // rebuild@10243
  reg0.1.rebuild();
}

static function <none>(b: other, _: Bool) {
  // get_game@8357
  if (reg1) {
  }
  // playSfx@13683
  // checkIndex@10715
  b.1.skill.module.checkIndex(b.0);
  var eid = if (b.1.skill.module.itemEquipmentIds.length <= b.0) {
    0;
  } else {
    b.1.skill.module.itemEquipmentIds.bytes[eid << 2];
  };
  // closure : <none>@27024
  b.1.onItemToggled(eid, b.1.skill.kind, reg1, (_: other) -> {
    // rebuild@10243
    reg0.1.rebuild();
  });
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.SkillSelector {
  return new ui.comp.SkillSelector@2946(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(s: ui.comp.SkillsEditor, _: ui.win.ship.SkillIcon) {
  // configureSelect@15396
  s.configureSelect(reg1);
}

static function <none>(_: other) {
  // toggleSelector@15390
  reg0.1.toggleSelector(reg0.0);
}

static function <none>(_: other) {
  // removeTip@8649
  reg0.1.removeTip();
  // removeSkillConfigPopup@15394
  reg0.2.removeSkillConfigPopup();
  // createSkillConfigPopup@15393
  reg0.2.skillConfigPopup = reg0.2.createSkillConfigPopup(reg0.1, reg0.0);
}

static function <none>(eid: ui.comp.SkillsEditor, s: Int, e: <none>, done: Bool, _: Function) {
  eid.onSkillItemToggled(s, e, done, reg4);
}

static function <none>(selectedItem: other, _: st.ItemBase) {
  var skill = if (selectedItem.1.presetSetup.length <= selectedItem.0) {
    null;
  } else {
    selectedItem.1.presetSetup.array[selectedItem.0];
  };
  if (skill != null) {
    // getKind@6667
    // fromKind@1425
    if (skill.obj != null) {
    }
    skill.attachmentId = fromKind(reg1.getKind());
    selectedItem.1.onModified();
  }
}

static function <none>(_: other) {
  // close@15405
  reg0.1.selector.close();
  // get_skill@13891
  // setSlot@15388
  reg0.1.setSlot(reg0.1.selectTargetIndex, reg0.0.get_skill().kind);
}

static function <none>(_: other) {
  // isDragging@8639
  if (reg0.0.isDragging()) {
    // get_skill@13891
    // clone@13910
    reg0.2.skillDrag = new ui.win.ship.SkillIcon@2938(reg0.0.get_skill().clone(), null, reg0.2);
    // addClass@3794
    reg0.2.skillDrag.dom.addClass("dragging");
    // set_enableInteractive@8338
    if (0 <= reg0.1) {
      // close@15405
      reg0.2.selector.close();
      reg0.2.dragFromIndex = reg0.1;
    }
  }
}

static function <none>(_: other) {
  // get_game@8357
  // closure : <none>@27048
  // wait@10277
  reg0.2.get_game().globalEvents.wait(0.15, (_: other) -> {
    // isDragging@8639
    if (reg0.0.isDragging()) {
      // get_skill@13891
      // clone@13910
      reg0.2.skillDrag = new ui.win.ship.SkillIcon@2938(reg0.0.get_skill().clone(), null, reg0.2);
      // addClass@3794
      reg0.2.skillDrag.dom.addClass("dragging");
      // set_enableInteractive@8338
      if (0 <= reg0.1) {
        // close@15405
        reg0.2.selector.close();
        reg0.2.dragFromIndex = reg0.1;
      }
    }
  });
}

static function <none>(delta: ui.comp.SkillsEditor, globalPos: h2d.col.PointImpl, _: h2d.col.PointImpl) {
  if (delta.skillDrag != null) {
    // globalToLocal@3100
    var dt = delta.globalToLocal(new h2d.col.PointImpl@447(reg2.x, reg2.y));
    delta.skillDrag.posChanged = true;
    delta.skillDrag.x = dt.x;
    delta.skillDrag.posChanged = true;
    delta.skillDrag.y = dt.y;
  }
}

static function <none>(_: other) {
  if (reg0.1.skillDrag != null) {
    // preventClick@3753
    reg0.0.interactive.preventClick();
    // getHoveredIndex@15389
    var slotIndex = reg0.1.getHoveredIndex();
    if (slotIndex != -1) {
      // get_skill@13891
      // setSlot@15388
      reg0.1.setSlot(slotIndex, reg0.0.get_skill().kind);
    } else {
      if (reg0.1.dragFromIndex != -1) {
        // setSlot@15388
        reg0.1.setSlot(reg0.1.dragFromIndex, null);
      }
    }
    if (reg0.1.skillDrag != null) {
      if (reg0.1.skillDrag.parent != null) {
        reg0.1.skillDrag.parent.visible(reg0.1.skillDrag);
      }
    }
    reg0.1.skillDrag = null;
    reg0.1.dragFromIndex = -1;
  }
  reg0.2();
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.SkillsEditor {
  return new ui.comp.SkillsEditor@2937(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

