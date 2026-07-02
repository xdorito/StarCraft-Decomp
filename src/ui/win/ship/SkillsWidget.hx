// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.SkillsWidget extends ui.comp.Element {
  var skills: hl.types.ArrayObj;
  var skillsCont: h2d.Flow;
  static var ref: domkit.CompSkillsWidget;

  static function __constructor__(parent: ui.win.ship.SkillsWidget, _: h2d.Object) {
    // alloc_array@333
    // <none>@334
    this.skills = <none>(alloc_array([missing expr], 0));
    // __constructor__@8666
    __constructor__(this, parent);
    this.skillsCont = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("skills-widget", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("skills-widget", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "skills";
    new dynobj@10325()["id"] = "skills-cont";
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.skillsCont = tmp1.obj;
  }

  function setSkills(slotAmount: Int, currentSkills: Int, skillsToKeepState: hl.types.ArrayObj, emptySkill: hl.types.ArrayObj, configMode: ui.SkillInfo, _: other) {
    // removeChildren@8328
    this.skillsCont.removeChildren();
    // resize@83
    this.skills.resize(0);
    if (emptySkill != null) {
    }
    emptySkill = get_EMPTY();
    while (reg10 + slotAmount > initialSlot) {
      var i = initialSlot;
      i++;
      if (currentSkills.length <= i) {
      }
      if (currentSkills.array[i] != null) {
        var sk = currentSkills.array[i];
      }
      sk = emptySkill;
      var icon = new ui.win.ship.SkillIcon@2938(sk, configMode, this.skillsCont);
      // itos@24
      // __alloc__@16
      // __add__@21
      // resolve@551
      var input = $Data.input.resolve("Skill" + i + 1, false, null);
      // getKeyCode@14394
      // getKeyName@14395
      // set_keyName@13894
      // push@64
    }
    if (this.skills.length != 0) {
      if (slotAmount > 0) {
        if (this.skills.length <= 0) {
        }
        // addClass@3794
        this.skills.array[0].dom.addClass("first");
        if (this.skills.length <= slotAmount - 1) {
        }
        // addClass@3794
        this.skills.array[slotAmount - 1].dom.addClass("last");
      }
    }
    if (skillsToKeepState != null) {
      while (this.skills.length > 0) {
        if (this.skills.length <= 0) {
          var si = null;
        }
        si = this.skills.array[0];
        0++;
        var samePrev = null;
        while (skillsToKeepState.length > 0) {
          if (skillsToKeepState.length <= 0) {
          }
          0++;
          // get_skill@13891
          // get_skill@13891
          if (skillsToKeepState.array[0].get_skill().kind == si.get_skill().kind) {
            samePrev = skillsToKeepState.array[0];
            break;
          }
        }
        if (samePrev != null) {
          si.startTime = samePrev.startTime;
          si.endTime = samePrev.endTime;
          si.cooldownStart = samePrev.cooldownStart;
          si.cooldownEnd = samePrev.cooldownEnd;
          // set_cooldown@13904
          si.chargeStart = samePrev.chargeStart;
          si.chargeEnd = samePrev.chargeEnd;
          // set_charge@13905
          // set_toggled@13906
        }
      }
    }
  }
}

class ui.win.ship.$SkillsWidget extends hl.Class {
  var ref: domkit.CompSkillsWidget;

  dynamic function __constructor__(_: h2d.Object) {
    // alloc_array@333
    // <none>@334
    this.skills = <none>(alloc_array([missing expr], 0));
    // __constructor__@8666
    __constructor__(this, parent);
    this.skillsCont = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("skills-widget", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("skills-widget", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "skills";
    new dynobj@10325()["id"] = "skills-cont";
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.skillsCont = tmp1.obj;
  }
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.SkillsWidget {
  return new ui.win.ship.SkillsWidget@2261(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

