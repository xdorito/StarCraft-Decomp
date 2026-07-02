// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.SkillAttribList extends ui.comp.Element {
  var attrComps: hl.types.ArrayObj;
  static var ref: domkit.CompSkillAttribList;

  static function __constructor__(skill: ui.win.ship.SkillAttribList, fromItem: ui.SkillInfo, parent: st.ItemBase, _: h2d.Object) {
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

