// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.utils.SkillUtils {
  static var ATTACH_CACHE: haxe.ds.StringMap;

  static function initNewSkills(skillsSetup: hl.types.ArrayObj, newSkills: hl.types.ArrayObj): Bool {
    var modified = false;
    if (st.dat._SkillPresets.$SkillPresets_Fields_.LENGTH > skillsSetup.length) {
      // resize@83
      skillsSetup.resize(st.dat._SkillPresets.$SkillPresets_Fields_.LENGTH);
    }
    while (newSkills.length > 0) {
      if (newSkills.length <= 0) {
        var newSkill = null;
      }
      newSkill = newSkills.array[0];
      0++;
      // presetContainsSkillKind@20610
      if (presetContainsSkillKind(skillsSetup, newSkill)) {
        continue;
      }
      // indexOf@75
      var index = skillsSetup.indexOf(null, null);
      if (index == -1) {
        continue;
      }
      if (skillsSetup.length <= index) {
        // __expand@84
        skillsSetup.__expand(index);
      }
      skillsSetup.array[index] = new st.dat.Skill@1038(newSkill, null);
      modified = true;
    }
    return modified;
  }

  static function getModuleDamageRange(m: logic.Module): other {
    // getSkill@10716
    var skill = m.getSkill();
    var min = 0;
    var max = 0;
    // alloc_array@333
    // <none>@334
    while (m.itemEquipmentIds.length > 0) {
      if (m.itemEquipmentIds.length <= 0) {
      }
      reg13++;
      // checkIndex@10715
      m.checkIndex(0);
      if (m.user == null) {
      }
      if (m.itemEquipmentIds.length <= 0) {
      }
      if (m.user.isItemSkillEnabled(m.itemEquipmentIds.bytes[0 << 2], m.kind)) {
        // toItem@10728
        // push@64
      }
    }
    while (<none>(alloc_array([missing expr], 0)).length > 0) {
      if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        var item = null;
      }
      item = <none>(alloc_array([missing expr], 0)).array[0];
      0++;
      // get@1423
      if (get(skill.attachmentId) != null) {
      }
      // getCombatAttribute@20621
      // getCombatAttribute@20621
      // getCombatAttribute@20621
      var d.min = getCombatAttribute(item, skill.kind, "Damage", null, 0) * getCombatAttribute(item, skill.kind, "Reliability", null, 1) * getCombatAttribute(item, skill.kind, "BurstShotCount", null, 1);
      var d.max = getCombatAttribute(item, skill.kind, "Damage", null, 0) * getCombatAttribute(item, skill.kind, "BurstShotCount", null, 1);
      min = min + d.min;
      max = max + d.max;
    }
    return {max: max, min: min};
  }

  static function getCombatAttribute(item: st.ItemBase, skillKind: <none>, attrib: <none>, attachment: <none>, defaultValue: other): Float {
    defaultValue = if (defaultValue == null) {
      0;
    } else {
      defaultValue;
    };
    var value = item.<field8>(attrib, skillKind, defaultValue, null);
    if (attachment != null) {
      // get@532
      // getItemSkillAttribute@20625
      value = value + getItemSkillAttribute($Data.item.byId.get(attachment), skillKind, attrib, null);
    }
    return value;
  }

  static function presetIndexOfSkillKind(preset: hl.types.ArrayObj, kind: <none>): Int {
    while (preset.length > 0) {
      if (preset.length <= 0) {
      }
      reg5++;
      if (preset.array[0] != null) {
        if (preset.array[0].kind == kind) {
          break;
        }
      }
    }
    return 0;
  }

  static function getSkillsForContext(skillUser: other, context: other): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while (skillUser.getAvailableSkills().length > 0) {
      if (skillUser.getAvailableSkills().length <= 0) {
      }
      0++;
      // isSkillAllowedInContext@20611
      if (isSkillAllowedInContext(skillUser.getAvailableSkills().array[0], context)) {
        // push@64
      }
    }
    return <none>(alloc_array([missing expr], 0));
  }

  static function filterByContext(skills: hl.types.ArrayObj, context: other): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while (skills.length > 0) {
      if (skills.length <= 0) {
      }
      0++;
      // isSkillAllowedInContext@20611
      if (isSkillAllowedInContext(skills.array[0], context)) {
        // push@64
      }
    }
    return <none>(alloc_array([missing expr], 0));
  }

  static function isSamePreset(pa: hl.types.ArrayObj, pb: hl.types.ArrayObj): Bool {
    var len = if (pb.length > pa.length) {
      pb.length;
    } else {
      pa.length;
    };
    while (len > 0) {
      var i = 0;
      i++;
      if (pa.length <= i) {
        var a = null;
      }
      a = pa.array[i];
      if (pb.length <= i) {
        var b = null;
      }
      b = pb.array[i];
      if (a == b) {
        continue;
      }
      if (a != null) {
      }
      if (b == null) {
        return false;
      }
      // equals@10213
      if (!a.equals(b)) {
        return false;
      }
    }
    return true;
  }

  static function getWeaponDamageRange(item: st.ItemBase, skKind: <none>, attachment: <none>): other {
    // getCombatAttribute@20621
    var count = getCombatAttribute(item, skKind, "BurstShotCount", attachment, 1);
    // getCombatAttribute@20621
    var max = getCombatAttribute(item, skKind, "Damage", attachment, 0);
    // getCombatAttribute@20621
    var reliability = getCombatAttribute(item, skKind, "Reliability", attachment, 1);
    var min = max * reliability;
    return {max: max * count, min: min * count};
  }

  static function hasEnoughPowerToActivate(ship: ent.Ship, m: logic.Module, durationAttr: <none>): Bool {
    var power = if (m != null) {
      // getAttribute@10723
      m.getAttribute("PowerUsage");
    } else {
      null;
    };
    if (power != null) {
      if (power == 0) {
        return true;
      }
    }
    var duration = $Const.MinModuleConsumptionDuration;
    if (durationAttr != null) {
      if (m != null) {
        // getAttribute@10723
        duration = m.getAttribute(durationAttr);
      }
    }
    return false;
  }

  static function getAttribute(skillInf: other, attribKind: <none>, defaultValue: other): Float {
    defaultValue = if (defaultValue == null) {
      0;
    } else {
      defaultValue;
    };
    while (skillInf.attributes.length > 0) {
      reg6++;
      if (skillInf.attributes.length <= 0) {
        var a = null;
      }
      a = skillInf.attributes.array[0];
      // get_attr@1909
      if (get_attr(a).id == attribKind) {
        return a.value;
      }
    }
    return defaultValue;
  }

  static function presetContainsSkillKind(preset: hl.types.ArrayObj, skillKind: <none>): Bool {
    while (preset.length > 0) {
      if (preset.length <= 0) {
      }
      0++;
      if (preset.array[0] != null) {
        if (preset.array[0].kind == skillKind) {
          break;
        }
      }
    }
    if (preset.array[0] != null) {
    }
    return false;
  }

  static function checkPreset(preset: hl.types.ArrayObj, availableSkills: hl.types.ArrayObj) {
    // removeDuplicatesFromPreset@20614
    removeDuplicatesFromPreset(preset);
    while (preset.length > 0) {
      if (preset.length <= 0) {
        var s = null;
      }
      s = preset.array[0];
      var i = 0;
      i++;
      if (s != null) {
        // contains@73
        if (!availableSkills.contains(s.kind)) {
          if (reg3.length <= i) {
            // __expand@84
            reg3.__expand(i);
          }
          reg3.array[i] = null;
        }
      }
    }
  }

  static function onCdbReload() {
    lib.utils.$SkillUtils.ATTACH_CACHE = new haxe.ds.StringMap@137();
  }

  static function getSkillsFromItemKind(itemKind: <none>, uniqueSkills: hl.types.ArrayObj): hl.types.ArrayObj {
    if (uniqueSkills == null) {
      // alloc_array@333
      // <none>@334
      uniqueSkills = <none>(alloc_array([missing expr], 0));
    }
    // get@532
    var itemInf = $Data.item.byId.get(itemKind);
    if (itemInf.props.skills != null) {
      while (itemInf.props.skills.length > 0) {
        reg14++;
        if (itemInf.props.skills.length <= 0) {
          var skillLine = null;
        }
        skillLine = itemInf.props.skills.array[0];
        if (skillLine.skill == "Empty") {
          continue;
        }
        // indexOf@75
        if (0 > uniqueSkills.indexOf(skillLine.skill, null)) {
          // push@64
        }
      }
    }
    return uniqueSkills;
  }

  static function rangeContains(a: hl.types.ArrayDyn, v: Dynamic, from: Int, to: Int, eq: Function): Bool {
    var ret = false;
    while (to > from) {
      var i = from;
      i++;
      if (eq(a.array(i), v)) {
        ret = true;
        break;
      }
    }
    return ret;
  }

  static function removeUnavailableSkills(preset: hl.types.ArrayObj, available: hl.types.ArrayObj) {
    while (preset.length > 0) {
      if (preset.length <= 0) {
        var s = null;
      }
      s = preset.array[0];
      var i = 0;
      i++;
      if (s != null) {
        // contains@73
        if (!available.contains(s.kind)) {
          if (reg4.length <= i) {
            // __expand@84
            reg4.__expand(i);
          }
          reg4.array[i] = null;
        }
      }
    }
  }

  static function findIndexOf(a: hl.types.ArrayDyn, f: Function): Int {
    var ret = -1;
    while (a.get_length() > 0) {
      // get_length@552
      var e = a.array(0);
      var i = 0;
      i++;
      if (f(e)) {
        ret = i;
        break;
      }
    }
    return ret;
  }

  static function deepCopy(preset: hl.types.ArrayObj): hl.types.ArrayObj {
    // copy@78
    var d = preset.copy();
    while (d.length > 0) {
      if (d.length <= 0) {
        var s = null;
      }
      s = d.array[0];
      var i = 0;
      i++;
      if (s != null) {
        // clone@10215
        if (reg4.length <= i) {
          // __expand@84
          reg4.__expand(i);
        }
        reg4.array[i] = s.clone();
      }
    }
    return reg4;
  }

  static function hasTag(skillInf: other, tag: <none>): Bool {
    if (skillInf.props.tags != null) {
      while (skillInf.props.tags.length > 0) {
        reg5++;
        if (skillInf.props.tags.length <= 0) {
          var ti = null;
        }
        ti = skillInf.props.tags.array[0];
        if (ti.tag == tag) {
          return true;
        }
      }
    }
    if (skillInf.props.tag == tag) {
    }
    return false;
  }

  static function isSkillAllowedInContext(skillKind: <none>, context: other): Bool {
    // get@532
    var skillInf = $Data.skill.byId.get(skillKind);
    if (skillInf.props.flags && 1 << 2 != 0) {
      return false;
    }
    if (skillInf.props.context == null) {
      return false;
    }
    switch (context.constructorIndex) {
      case 0:
        if (skillInf.props.context && 1 << 0 != 0) {
        }
        return false;
        if (skillInf.props.context && 1 << 1 != 0) {
        }
        return false;
        if (skillInf.props.context && 1 << 2 != 0) {
        }
        return false;
    }
    return false;
  }

  static function checkPresetWithContext(preset: hl.types.ArrayObj, availableSkills: hl.types.ArrayObj, context: other) {
    // filterByContext@20194
    // checkPreset@20613
    checkPreset(preset, filterByContext(availableSkills, context));
  }

  static function getPreset(skillUser: other, context: other): hl.types.ArrayObj {
    var setup = skillUser.getSkillPreset(context);
    if (setup.length == 0) {
      // getSkillsForContext@20187
      var availableSkills = getSkillsForContext(skillUser, context);
      // initNewSkills@20195
    }
    return setup;
  }

  static function getCompatibleAttachments(skill: other, player: st.Player): hl.types.ArrayObj {
    // get@532
    var items = lib.utils.$SkillUtils.ATTACH_CACHE.get(skill.id);
    if (items == null) {
      // alloc_array@333
      // <none>@334
      items = <none>(alloc_array([missing expr], 0));
      while ($Data.item.all.length > 0) {
        reg16++;
        if ($Data.item.all.length <= 0) {
          var i = null;
        }
        i = $Data.item.all.array[0];
        if (i.props.compatibleSkills != null) {
          while (i.props.compatibleSkills.length > 0) {
            reg17++;
            if (i.props.compatibleSkills.length <= 0) {
              var s = null;
            }
            s = i.props.compatibleSkills.array[0];
            if (s.skill == skill.id) {
              // push@64
              break;
            }
          }
        }
      }
      // set@533
      lib.utils.$SkillUtils.ATTACH_CACHE.set(skill.id, items);
    }
    if (items.length > 0) {
      if (skill.id == "OnBoardSmelter") {
        // copy@78
        items = items.copy();
        while (items.length > 0) {
          reg16--;
          if (items.length <= reg16) {
          }
          // getSmeltingRecipe@20624
          if (getSmeltingRecipe(items.array[reg16]) != null) {
            // isKnownCraft@11381
          }
          if (!player.progress.isKnownCraft(getSmeltingRecipe(items.array[reg16]).id, null)) {
            // remove@74
          }
        }
      }
    }
    return items;
  }

  static function removeDuplicatesFromPreset(skillsSetup: hl.types.ArrayObj) {
    while (skillsSetup.length > 0) {
      var i = 0;
      i++;
      var ri = i - skillsSetup.length - 1;
      if (skillsSetup.length <= ri) {
        var skill = null;
      }
      skill = skillsSetup.array[ri];
      while (ri > 0) {
        reg12++;
        if (skillsSetup.length <= 0) {
        }
        // equals@10213
        if (skillsSetup.array[0].equals(skill)) {
          break;
        }
      }
      if (true) {
        if (skillsSetup.length <= reg7) {
          // __expand@84
          skillsSetup.__expand(reg7);
        }
        skillsSetup.array[reg7] = null;
      }
    }
  }
}

