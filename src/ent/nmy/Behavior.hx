// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.nmy.$Behavior extends hl.Class {

  dynamic function __constructor__(_: ent.Enemy) {
    this.unit = unit;
    // set_currJob@23054
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // thrown@23
      throw thrown("Behavior must be server side.")
    }
  }
}

class ent.nmy.Behavior extends lib.GameAccess {
  var unit: ent.Enemy;

  static function __constructor__(unit: ent.nmy.Behavior, _: ent.Enemy) {
    this.unit = unit;
    // set_currJob@23054
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // thrown@23
      throw thrown("Behavior must be server side.")
    }
  }

  function get_region(): ent.b.Region {
    return this.unit.region;
  }

  function get_leader(): ent.Enemy {
    return this.unit.group;
  }

  function chooseJob() {}

  function setJob(func: other, _: Function) {
    if (this.unit.currJob == kind) {
      return;
    }
    // set_currJob@23054
    this.unit.updateFunc = func;
  }
}

