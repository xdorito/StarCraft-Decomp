// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.persona.$DeployBeacon extends hl.Class {

  dynamic function __constructor__(_: ui.SkillInfo) {
    // toItem@22681
    if (toItem("Beacon") == null) {
    } else {
      // getCache@17608
    }
    // __constructor__@42438
    __constructor__(this, inf, getCache(toItem("Beacon")), false, false);
  }
}

class ui.input.persona.DeployBeacon extends ui.input.persona.BuildingPlacement {

  static function __constructor__(inf: ui.input.persona.DeployBeacon, _: ui.SkillInfo) {
    // toItem@22681
    if (toItem("Beacon") == null) {
    } else {
      // getCache@17608
    }
    // __constructor__@42438
    __constructor__(this, inf, getCache(toItem("Beacon")), false, false);
  }

  function checkDeploy(): other {
    // checkCreateBeacon@6962
    var code = $Game._inst.me.checkCreateBeacon();
    if (code == null) {
      return null;
    }
    return {code: code, flags: ui.input.persona.$BuildingPlacement.WRONG_BUILDING};
  }

  function deployBuilding() {
    // createBeacon@7108
    $Game._inst.me.createBeacon(new h3d.VectorImpl@664(this.preview.x, this.preview.y, this.preview.z));
  }
}

