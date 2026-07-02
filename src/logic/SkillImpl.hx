// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.$SkillImpl extends hl.Class {

  dynamic function __constructor__(onDone: ui.SkillInfo, _: Function) {
    this.game = $Game._inst;
    this.skill = skill;
    this.onDone = onDone;
  }
}

class logic.SkillImpl {
  var game: Game;
  var skill: ui.SkillInfo;
  var onDone: Function;

  static function __constructor__(skill: logic.SkillImpl, onDone: ui.SkillInfo, _: Function) {
    this.game = $Game._inst;
    this.skill = skill;
    this.onDone = onDone;
  }

  function checkCombatSkill(): other {
    var ship = this.game.me.currentShip;
    var target = if (ship != null) {
      ship._targetLock;
    } else {
      null;
    };
    if (ship != null) {
    }
    if (ship.combat == null) {
      return InvalidAction("GenericMessage", "OperationFailed", null);
    }
    if (ship.combat != null) {
    }
    // checkSkill@10999
    var error = null.checkSkill(ship, target, this.skill.kind);
    if (error != null) {
      return error;
    }
    // getCompatibleAttachments@20587
    if (getCompatibleAttachments(this.skill.inf, this.game.me).length > 0) {
      if (this.skill.attachment == null) {
        return InvalidAction("GenericMessage", "NoAmmoSelected", null);
      }
      if (this.skill.module != null) {
        // getAttribute@10723
      }
      if (null != null) {
      }
      var ammoConsumption = 0;
      // hasAmmo@11291
      if (!this.game.me.storage.hasAmmo(this.skill.attachment, ammoConsumption)) {
        return InvalidAction("GenericMessage", "NoAmmo", null);
      }
    }
    // hasEnoughPowerToActivate@20615
    if (!hasEnoughPowerToActivate(ship, this.skill.module, "ChargeDuration")) {
      return InvalidAction("Ship", "NoPower", null);
    }
    // hasSkillOverheatFailure@10634
    if (ship.systems.hasSkillOverheatFailure(this.skill.kind)) {
      return InvalidAction("Ship", "Overheat", null);
    }
    // hasSkillFreezeFailure@10635
    if (ship.systems.hasSkillFreezeFailure()) {
      return InvalidAction("Ship", "Freeze", null);
    }
    return null;
  }

  function useCombatSkill() {
    // activateSkill@10976
    this.game.me.currentShip.combat.activateSkill(this.skill.kind);
    this.onDone();
  }

  function setCombatStance(_: <none>) {
    if (this.game.me.currentShip.combat.stance == s) {
      // setCombatStance@8957
      this.game.me.currentShip.setCombatStance("StandGround");
    } else {
      // setCombatStance@8957
      this.game.me.currentShip.setCombatStance(s);
    }
  }

  function checkRadarPing(): other {
    var ship = this.game.me.currentShip;
    // hasEnoughPowerToActivate@20615
    if (!hasEnoughPowerToActivate(ship, this.skill.module, "ChargeDuration")) {
      return InvalidAction("Ship", "NoPower", null);
    }
    // hasSkillFreezeFailure@10635
    if (ship.systems.hasSkillFreezeFailure()) {
      return InvalidAction("Ship", "Freeze", null);
    }
    return null;
  }

  function actRadarPing() {
    var ship = this.game.me.currentShip;
    var planet = this.game.me.currentShip.planet;
    if (planet != null) {
      if (null == null) {
      } else {
        // closure : <none>@25149
      }
      // getWindow@13701
      var win = this.game.ui.getWindow(ui.win.ship.$ResourceRadar, null.<none>);
      if (win != null) {
        win.skill = this.skill;
      }
      var _this.x = ship.x - planet.x;
      var _this.y = ship.y - planet.y;
      var _this.z = ship.z - planet.z;
      // math_sqrt@15808
      // getSize@7218
      var altitude = math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z) - planet.getSize();
      // getMaxAltitude@25146
      if (win == null) {
        // warnSkill@13740
      }
    } else {
      if (win == null) {
      } else {
        // ping@25040
        win.ping(null);
      }
    }
  }

  function checkRadarDetectItem(): other {
    if (this.skill.attachment == null) {
      return InvalidAction("DetectItem", "NoAttachment", null);
    }
    // checkRadarPing@20572
    var error = this.checkRadarPing();
    if (error != null) {
      return error;
    }
    return null;
  }

  function actRadarDetectItem() {
    // actRadarPing@20573
    this.actRadarPing();
  }

  function actTeleportToShip() {
    if (this.game.me.lastShip != null) {
      // activate@9090
      this.game.me.lastShip.activate();
    }
  }

  function actPersonaAttack() {
    var persona = this.game.persoCtrl.persona;
    if (this.skill.inf.props.flags && 1 << 8 == 0) {
      // getItemWithSkill@10143
      var tool = Tool(persona.getItemWithSkill(this.skill.kind));
      // setInHandItem@10109
      persona.setInHandItem(tool);
    }
    // isOfType@387
    if (!isOfType(this.game.persoCtrl.currentInput, ui.input.$PersonaInput)) {
      // setInput@13203
      this.game.persoCtrl.setInput(new ui.input.PersonaInput@31939());
    }
    // playAttack@13240
    this.game.persoCtrl.playAttack();
  }

  function actShield() {
    var shield = this.game.me.currentShip.shield;
    // setActive@10892
    shield.setActive(!shield.active);
  }

  function getDurationFuelGenerator(): Float {
    // getAttribute@10723
    var fuelConsumption = this.skill.module.getAttribute("FuelConsumption");
    // getAttribute@10723
    var ammoConsumption = this.skill.module.getAttribute("AmmoConsumption");
    // getAttribute@10723
    var fuelValue = this.skill.module.getAttribute("FuelConversion");
    var duration = ammoConsumption * fuelValue / fuelConsumption;
    return duration;
  }

  function mayAutoActivateFuelGenerator(): Bool {
    if (this.game.me.currentShip.systems.ship.stats.powerStorage == 0) {
    }
    return false;
  }

  function checkFuelGenerator(): other {
    if (this.skill.attachment == null) {
      return InvalidAction("GenericMessage", "NoAmmoSelected", null);
    }
    if (this.skill.module != null) {
      // getAttribute@10723
    }
    if (null != null) {
    }
    var ammoConsumption = 0;
    // isItemOfType@20588
    if (isItemOfType(this.skill.attachment, "Fluid")) {
      if (this.game.me.lastShip != null) {
      }
      if (null != null) {
        // consumableFluidCount@10620
      }
      var count = if (null != null) {
        null;
      } else {
        0;
      };
      if (ammoConsumption > count) {
        return InvalidAction("GenericMessage", "NoAmmo", null);
      }
    } else {
      // hasAmmo@11291
      if (!this.game.me.storage.hasAmmo(this.skill.attachment, ammoConsumption)) {
        return InvalidAction("GenericMessage", "NoAmmo", null);
      }
    }
    // hasSkillOverheatFailure@10634
    if (this.game.me.currentShip.systems.hasSkillOverheatFailure(this.skill.kind)) {
      return InvalidAction("Ship", "Overheat", null);
    }
    // hasSkillFreezeFailure@10635
    if (this.game.me.currentShip.systems.hasSkillFreezeFailure()) {
      return InvalidAction("Ship", "Freeze", null);
    }
    if (this.game.me.currentShip.systems.ship.stats.powerStorage == 0) {
    }
    return InvalidAction(this.skill.kind, "FullPower", null);
    return null;
  }

  function actFuelGenerator() {
    // checkFuelGenerator@20581
    var error = this.checkFuelGenerator();
    if (error != null) {
      // formatError@19029
      // alertCustom@13737
      return;
    }
    if (this.skill.module != null) {
      // getAttribute@10723
    }
    if (null != null) {
    }
    // consumeAmmo@9196
    this.game.me.currentShip.consumeAmmo(this.skill.attachment, 0);
  }

  function checkOnBoardSmelter(): other {
    if (this.skill.attachment == null) {
      return InvalidAction("GenericMessage", "NoItemSelected", null);
    }
    // getSmeltingRecipe@20624
    var craft = getSmeltingRecipe(this.skill.attachment);
    if (craft == null) {
      return InvalidAction("GenericMessage", "InvalidData", null);
    }
    // checkCraft@9220
    return checkCraft(this.game.me.currentShip, craft.id);
  }

  function actOnBoardSmelter() {}

  function getActiveProgressOnBoardSmelter(): Float {
    if (this.game.me.currentShip == null) {
      return -1;
    }
    // getOnBoardSmelterProgress@9113
    return 1 - this.game.me.currentShip.getOnBoardSmelterProgress();
  }
}

