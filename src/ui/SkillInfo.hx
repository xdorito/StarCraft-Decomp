// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.$SkillInfo extends hl.Class {
  var EMPTY: ui.SkillInfo;

  dynamic function __constructor__(attachment: <none>, module: <none>, _: logic.Module) {
    this.check = null;
    this.kind = kind;
    this.attachment = attachment;
    // get@532
    this.inf = $Data.skill.byId.get(kind);
    this.module = module;
    // retrieveCheck@13912
    this.check = this.retrieveCheck();
  }

  dynamic function get_EMPTY(): ui.SkillInfo {
    if (ui.$SkillInfo.EMPTY == null) {
      ui.$SkillInfo.EMPTY = new ui.SkillInfo@2532("Empty", null, null);
    }
    return ui.$SkillInfo.EMPTY;
  }
}

class ui.SkillInfo {
  var kind: <none>;
  var attachment: <none>;
  var inf: other;
  var module: logic.Module;
  var check: Function;
  static var EMPTY: ui.SkillInfo;

  static function __constructor__(kind: ui.SkillInfo, attachment: <none>, module: <none>, _: logic.Module) {
    this.check = null;
    this.kind = kind;
    this.attachment = attachment;
    // get@532
    this.inf = $Data.skill.byId.get(kind);
    this.module = module;
    // retrieveCheck@13912
    this.check = this.retrieveCheck();
  }

  static function get_EMPTY(): ui.SkillInfo {
    if (ui.$SkillInfo.EMPTY == null) {
      ui.$SkillInfo.EMPTY = new ui.SkillInfo@2532("Empty", null, null);
    }
    return ui.$SkillInfo.EMPTY;
  }

  function clone(): ui.SkillInfo {
    return new ui.SkillInfo@2532(this.kind, this.attachment, this.module);
  }

  function getAttribute(_: <none>): Float {
    if (this.module != null) {
      // getAttribute@10723
    }
    if (null != null) {
      return null;
    }
    return 0;
  }

  function retrieveCheck(): Function {
    var act = this.inf.props.action;
    if (act == null) {
      act = this.kind;
    }
    // __add__@21
    // resolveClass@16335
    var type = resolveClass("ui.input." + act);
    if (type == null) {
      // __add__@21
      // resolveClass@16335
      type = resolveClass("ui.input.persona." + act);
    }
    if (type != null) {
      // createEmptyInstance@16346
      var input = createEmptyInstance(type);
      // check@14
      var si = if (ui.input.$SkillInput.check(input)) {
        input;
      } else {
        null;
      };
      if (si != null) {
        si.skill = this;
        return [missing expr];
      }
    }
    var skillsImpl = new logic.SkillImpl@12922(this, null);
    // __add__@21
    // field@15987
    var checkAct = field(skillsImpl, "check" + act);
    if (checkAct != null) {
      return checkAct;
    }
    if (this.inf.props.isCombatSkill) {
      // closure : checkCombatSkill@20569
      return skillsImpl.checkCombatSkill;
    }
    return null;
  }

  function checkCanUse(): other {
    if (this.module != null) {
      // anyItemEnabled@10714
      if (!this.module.anyItemEnabled()) {
        if (this.module.kind == "Mine") {
          // allItemsDestroyed@10720
        }
        if (!this.module.allItemsDestroyed()) {
          return InvalidAction("Ship", "AllItemsDisabled", null);
        }
      }
    }
    if (this.check != null) {
      return this.check();
    }
    return null;
  }
}

