// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.OnBoardCrafter extends lib.GameAccess {
  var ship: ent.Ship;
  var currentCraft: <none>;
  var currentInputItem: <none>;
  var endTime: Float;
  var state: other;
  static var skillKind: <none>;

  static function getCraftDuration(craft: <none>): Float {
    // get@532
    var craftInf = $Data.craft.byId.get(craft);
    // getOnBoardTime@20630
    return getOnBoardTime(craftInf);
  }

  static function checkCraft(ship: ent.Ship, craft: <none>): other {
    if (ship.lastUser != null) {
    }
    var player = if (null == ship) {
      ship.lastUser;
    } else {
      null;
    };
    if (player == null) {
      return InvalidAction("GenericMessage", "UserNotFound", null);
    }
    // checkCraft@20638
    var error = checkCraft(player, craft, null, null);
    if (error != null) {
      return error;
    }
    return InvalidAction("GenericMessage", "NoPower", null);
    return null;
  }

  static function __constructor__(ship: logic.OnBoardCrafter, _: ent.Ship) {
    this.state = [unknown enum variant];
    this.ship = ship;
  }

  function update() {
    switch (this.state.constructorIndex) {
      case 0:
        // updateInactive@9218
        this.updateInactive();
      case 1:
        // updateCrafting@9219
        this.updateCrafting();
      case 2:
    }
  }

  function getProgress(): Float {
    if (this.state == [unknown enum variant]) {
      return -1;
    }
    var now = $Game._inst.state.time;
    // getCraftDuration@9221
    var d = getCraftDuration(this.currentCraft);
    return 0;
    return 1;
    return 1 - this.endTime - now / d;
  }

  function updateInactive() {
    // isSkillActive@13878
    if (!$Game._inst.ui.skillBar.isSkillActive(logic.$OnBoardCrafter.skillKind)) {
      return;
    }
    // getSkillIcon@13882
    var ic = $Game._inst.ui.skillBar.getSkillIcon(logic.$OnBoardCrafter.skillKind);
    // get_skill@13891
    var item = ic.get_skill().attachment;
    if (item != null) {
      // getSmeltingRecipe@20624
      var craft = getSmeltingRecipe(item);
      if (craft != null) {
        // checkCraft@9220
        if (checkCraft(this.ship, craft.id) == null) {
          this.state = [unknown enum variant];
          this.currentCraft = craft.id;
          this.currentInputItem = item;
          // getCraftDuration@9221
          this.endTime = $Game._inst.state.time + getCraftDuration(craft.id);
          return;
        }
      }
    }
    // cancelSkill@13880
    $Game._inst.ui.skillBar.cancelSkill(logic.$OnBoardCrafter.skillKind, null);
  }

  function updateCrafting() {
    // isSkillActive@13878
    if (!$Game._inst.ui.skillBar.isSkillActive(logic.$OnBoardCrafter.skillKind)) {
      this.state = [unknown enum variant];
      return;
    }
    // getSkillIcon@13882
    var ic = $Game._inst.ui.skillBar.getSkillIcon(logic.$OnBoardCrafter.skillKind);
    // get_skill@13891
    if (ic.get_skill().attachment != this.currentInputItem) {
      this.state = [unknown enum variant];
      return;
    }
    // checkCraft@9220
    if (checkCraft(this.ship, this.currentCraft) != null) {
      // cancelSkill@13880
      $Game._inst.ui.skillBar.cancelSkill(logic.$OnBoardCrafter.skillKind, false);
      this.state = [unknown enum variant];
      return;
    }
    var now = $Game._inst.state.time;
    this.state = [unknown enum variant];
    // closure : <none>@37253
    // finishOnBoardCraft@9208
    this.ship.finishOnBoardCraft(this.currentCraft, this.<none>);
  }
}

class logic.$OnBoardCrafter extends hl.Class {
  var skillKind: <none>;

  dynamic function getCraftDuration(): Float {
    // get@532
    var craftInf = $Data.craft.byId.get(craft);
    // getOnBoardTime@20630
    return getOnBoardTime(craftInf);
  }

  dynamic function checkCraft(craft: <none>): other {
    if (ship.lastUser != null) {
    }
    var player = if (null == ship) {
      ship.lastUser;
    } else {
      null;
    };
    if (player == null) {
      return InvalidAction("GenericMessage", "UserNotFound", null);
    }
    // checkCraft@20638
    var error = checkCraft(player, craft, null, null);
    if (error != null) {
      return error;
    }
    return InvalidAction("GenericMessage", "NoPower", null);
    return null;
  }

  dynamic function __constructor__(_: ent.Ship) {
    this.state = [unknown enum variant];
    this.ship = ship;
  }
}

static function <none>(success: logic.OnBoardCrafter, _: Bool) {
  if (reg1) {
    success.state = [unknown enum variant];
    // getCraftDuration@9221
    success.endTime = $Game._inst.state.time + getCraftDuration(success.currentCraft);
  } else {
    success.state = [unknown enum variant];
  }
}

