// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.SkillTip extends ui.comp.tip.TitleTip {
  var extraInfo: ui.comp.FmtText;
  static var ref: domkit.CompSkillTip;

  static function getShip(skill: ui.SkillInfo): ent.Ship {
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

  static function __constructor__(skill: ui.win.ship.SkillTip, fromItem: ui.SkillInfo, parent: st.ItemBase, _: h2d.Object) {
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

