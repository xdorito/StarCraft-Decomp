// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.$Scan extends hl.Class {
  var currentScan: other;

  dynamic function __constructor__(_: ui.SkillInfo) {
    // __constructor__@42517
    __constructor__(this, inf);
    this.repeatable = true;
  }
}

class ui.input.Scan extends ui.input.MiningInput {
  var scanTime: Float;
  var scanFx: gfx.FxHandler;
  static var currentScan: other;

  static function __constructor__(inf: ui.input.Scan, _: ui.SkillInfo) {
    // __constructor__@42517
    __constructor__(this, inf);
    this.repeatable = true;
  }

  function activate(): Bool {
    // activate@42513
    if (!this.activate()) {
      return false;
    }
    try {
    }
    if (true) {
    } else {
      throw [missing expr]
    }
    if (null == null) {
      return false;
    }
    try {
    }
    if (true) {
    } else {
      throw [missing expr]
    }
    // clientIsResourceScanned@11361
    if ($Game._inst.me.progress.clientIsResourceScanned(null)) {
      return false;
    }
    // getAttribute@10723
    var tier = this.skill.module.getAttribute("MaxScanningTier");
    try {
    }
    if (true) {
    } else {
      throw [missing expr]
    }
    if (null.inf.tier != null) {
      // warnSkill@13740
      return false;
    }
    // set_targetLocked@13484
    try {
    }
    if (true) {
    } else {
      throw null
    }
    // setSkill@8369
    null.resHud.setSkill(this.skill.kind);
    try {
    }
    if (true) {
    } else {
      throw [missing expr]
    }
    // loadCache@11798
    // fromPrefabRes@21634
    new dynobj@10325()["loop"] = true;
    // playFx@5432
    this.scanFx = null.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/AppliedFX/AppliedFX_ScanedMesh.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
    if (ui.input.$Scan.currentScan != null) {
      try {
      }
      if (true) {
      } else {
        throw [missing expr]
      }
      if (ui.input.$Scan.currentScan.res != null.__uid) {
      }
    }
    if (true) {
      try {
      }
      if (true) {
      } else {
        throw [missing expr]
      }
      ui.input.$Scan.currentScan = {progress: 0, res: null.__uid};
    }
    return true;
  }

  function deactivate() {
    // deactivate@42519
    this.deactivate();
    if (this.scanFx != null) {
      // remove@6022
      this.scanFx.remove(null);
      this.scanFx = null;
    }
    try {
    }
    if (true) {
    } else {
      throw [missing expr]
    }
    if (null != null) {
      // updateProgress@8370
      null.resHud.updateProgress(0);
    }
  }

  function update(_: Float) {
    // update@42514
    this.update(dt);
    try {
    }
    if (true) {
    } else {
      throw [missing expr]
    }
    if (null != null) {
      try {
      }
      if (true) {
      } else {
        throw [missing expr]
      }
      // isEmpty@8191
    }
    if (!true) {
      try {
      }
      if (true) {
      } else {
        throw [missing expr]
      }
      // clientIsResourceScanned@11361
    }
    if (!true) {
      try {
      }
      if (true) {
      } else {
        throw [missing expr]
      }
      // isAtRange@8181
    }
    if (true) {
      // deactivate@42538
      this.deactivate();
      // setTarget@42515
      return;
    }
    try {
    }
    if (true) {
    } else {
      throw [missing expr]
    }
    try {
    }
    if (true) {
    } else {
      throw [missing expr]
    }
    // setToolTarget@8914
    $Game._inst.me.currentShip.setToolTarget(TResource(null.planet.__uid, null.index, null, null, null));
    if ($Game._inst.me.currentShip.firing != this.active) {
      // setFiring@8969
      $Game._inst.me.currentShip.setFiring(this.active);
    }
    if (this.active) {
      this.scanTime = this.scanTime + dt;
      // getAttribute@10723
      var power = this.skill.module.getAttribute("ResourceScanningPower");
      // getSpeedFactor@515
      var speed = getSpeedFactor(1, power);
      // getSpeedFactor@515
      try {
      }
      if (true) {
      } else {
        throw [missing expr]
      }
      // getScanTime@8202
      var progress = this.scanTime * getSpeedFactor(speed, power) / null.getScanTime();
      ui.input.$Scan.currentScan.progress = progress;
      try {
      }
      if (true) {
      } else {
        throw [missing expr]
      }
      // updateProgress@8370
      null.resHud.updateProgress(progress);
      // deactivate@42538
      this.deactivate();
      return;
      try {
        var target = this._target;
      }
      if (true) {
        target = null;
      } else {
        throw [missing expr]
      }
      // closure : <none>@42540
      // scanResource@9197
      $Game._inst.me.currentShip.scanResource(target.planet, target.index, target.<none>);
      // cancel@13499
      this.cancel();
    }
  }
}

static function <none>(_: ent.PlanetResource, _: Bool) {
  // syncGradient@8189
  _.syncGradient();
}

