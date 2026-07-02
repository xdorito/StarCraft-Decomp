// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.persona.$PersonaSkillInput extends hl.Class {

  dynamic function __constructor__(_: ui.SkillInfo) {
    // __constructor__@20568
    __constructor__(this, inf);
    if ($Game._inst.me.currentShip != null) {
    } else {
      // getCurrentPlanet@10092
    }
    this.planet = $Game._inst.me.persona.getCurrentPlanet();
    this.persona = $Game._inst.me.persona;
    this.allowControl = true;
    this.cursor = [unknown enum variant];
    this.cameraFollowMode = [unknown enum variant];
    this.interactionDistance = $Const.PersonaSkillDefaultInteractDistance;
    if (this.skill.inf.props.flags && 1 << 8 == 0) {
      // getItemWithSkill@10143
      var tool = this.persona.getItemWithSkill(this.skill.kind);
      if (tool != null) {
        // setInHandItem@10109
        this.persona.setInHandItem(Tool(tool));
        // syncInHandItem@10189
        this.persona.syncInHandItem(Tool(tool));
      }
    }
  }
}

class ui.input.persona.PersonaSkillInput extends ui.input.SkillInput {
  var planet: ent.Planet;
  var persona: ent.Persona;

  static function __constructor__(inf: ui.input.persona.PersonaSkillInput, _: ui.SkillInfo) {
    // __constructor__@20568
    __constructor__(this, inf);
    if ($Game._inst.me.currentShip != null) {
    } else {
      // getCurrentPlanet@10092
    }
    this.planet = $Game._inst.me.persona.getCurrentPlanet();
    this.persona = $Game._inst.me.persona;
    this.allowControl = true;
    this.cursor = [unknown enum variant];
    this.cameraFollowMode = [unknown enum variant];
    this.interactionDistance = $Const.PersonaSkillDefaultInteractDistance;
    if (this.skill.inf.props.flags && 1 << 8 == 0) {
      // getItemWithSkill@10143
      var tool = this.persona.getItemWithSkill(this.skill.kind);
      if (tool != null) {
        // setInHandItem@10109
        this.persona.setInHandItem(Tool(tool));
        // syncInHandItem@10189
        this.persona.syncInHandItem(Tool(tool));
      }
    }
  }

  function allowInteract(_: ent.Entity): Bool {
    return false;
  }

  function doRemove() {
    // doRemove@20566
    this.doRemove();
    // setInHandItem@10109
    this.persona.setInHandItem(null);
    // syncInHandItem@10189
    this.persona.syncInHandItem(null);
  }
}

