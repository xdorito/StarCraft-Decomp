// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.roaming.$Behavior extends hl.Class {

  dynamic function create(): ent.roaming.Behavior {
    if (roaming.kind == "Critter") {
      return new ent.roaming.CritterBehavior@21150(roaming);
    }
    return new ent.roaming.DefaultBehavior@20426(roaming);
  }

  dynamic function __constructor__(_: ent.Roaming) {
    this.pendingAnimSync = false;
    this.jobKind = [unknown enum variant];
    this.roaming = roaming;
  }
}

class ent.roaming.Behavior extends lib.GameAccess {
  var roaming: ent.Roaming;
  var building: ent.b.InstanceBuilding;
  var jobKind: other;
  var pendingAnimSync: Bool;

  static function create(roaming: ent.Roaming): ent.roaming.Behavior {
    if (roaming.kind == "Critter") {
      return new ent.roaming.CritterBehavior@21150(roaming);
    }
    return new ent.roaming.DefaultBehavior@20426(roaming);
  }

  static function __constructor__(roaming: ent.roaming.Behavior, _: ent.Roaming) {
    this.pendingAnimSync = false;
    this.jobKind = [unknown enum variant];
    this.roaming = roaming;
  }

  function set_jobKind(_: other): other {
    if (this.jobKind == k) {
      return k;
    }
    this.jobKind = k;
    this.pendingAnimSync = true;
    return k;
  }

  function syncAnim() {}

  function syncFx() {}

  function onAnimEvent(_: <none>) {}

  function update(_: Float) {
    this.updateJob(dt);
    if (this.pendingAnimSync) {
      this.syncAnim();
      this.syncFx();
      this.pendingAnimSync = false;
    }
  }

  function updateJob(_: Float) {}
}

