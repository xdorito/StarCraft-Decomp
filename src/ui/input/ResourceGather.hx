// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.$ResourceGather extends hl.Class {

  dynamic function __constructor__(_: ui.SkillInfo) {
    // __constructor__@42517
    __constructor__(this, inf);
    this.repeatable = true;
  }
}

class ui.input.ResourceGather extends ui.input.MiningInput {
  var delay: Float;
  var activeTime: Float;
  var miningDt: Float;
  var miningCommand: other;
  var centerPos: h3d.VectorImpl;
  var targetPos: h3d.VectorImpl;
  var miningPos: h3d.VectorImpl;
  var beamUpdateCount: Int;
  var beamJumpDistance: Float;
  var delayedAlerts: hl.types.ArrayObj;

  static function __constructor__(inf: ui.input.ResourceGather, _: ui.SkillInfo) {
    // __constructor__@42517
    __constructor__(this, inf);
    this.repeatable = true;
  }

  function activate(): Bool {
    // activate@42513
    if (!reg1.activate()) {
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
    // set_targetLocked@13484
    try {
    }
    if (true) {
    } else {
      throw [missing expr]
    }
    // setSkill@8369
    null.resHud.setSkill(this.skill.kind);
    // setFiring@8969
    $Game._inst.me.currentShip.setFiring(true);
    this.delay = $Const.TurretFireDelay;
    this.miningDt = 0;
    var size = 0;
    try {
    }
    if (true) {
    } else {
      throw [missing expr]
    }
    // isType@8195
    if (!null.isType(5)) {
      try {
      }
      if (true) {
      } else {
        throw [missing expr]
      }
      // getBounds@5385
    }
    size = null.getBounds(null).xMax - null.getBounds(null).xMin;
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
    this.centerPos = new h3d.VectorImpl@664(null.x + null.soilNormal.x * size / 5, null.y + null.soilNormal.y * size / 5, null.z + null.soilNormal.z * size / 5);
    try {
    }
    if (true) {
    } else {
      throw [missing expr]
    }
    // get_miningProgress@8150
    try {
    }
    if (true) {
    } else {
      throw [missing expr]
    }
    // getMiningTime@8208
    // math_round@16697
    this.beamUpdateCount = math_round(null.get_miningProgress() / null.getMiningTime() / $Const.OreMiningProgressUpdateBeam);
    this.beamJumpDistance = size / 7;
    if (null != null) {
      null.seed = 36969 * null.seed && 65535 + null.seed >> 16;
      null.seed2 = 18000 * null.seed2 && 65535 + null.seed2 >> 16;
    } else {
      // srand@20919
    }
    if (null != null) {
      null.seed = 36969 * null.seed && 65535 + null.seed >> 16;
      null.seed2 = 18000 * null.seed2 && 65535 + null.seed2 >> 16;
    } else {
      // srand@20919
    }
    if (null != null) {
      null.seed = 36969 * null.seed && 65535 + null.seed >> 16;
      null.seed2 = 18000 * null.seed2 && 65535 + null.seed2 >> 16;
    } else {
      // srand@20919
    }
    this.miningPos = new h3d.VectorImpl@664(this.centerPos.x + srand(this.beamJumpDistance), this.centerPos.y + srand(reg55), this.centerPos.z + srand(reg56));
    this.targetPos = new h3d.VectorImpl@664(this.centerPos.x + srand(this.beamJumpDistance), this.centerPos.y + srand(reg55), this.centerPos.z + srand(reg56));
    // alloc_array@333
    // <none>@334
    this.delayedAlerts = <none>(alloc_array([missing expr], 0));
    // closure : <none>@42528
    // push@64
    // closure : <none>@42529
    // push@64
    // closure : <none>@42530
    // push@64
    // closure : <none>@42531
    // push@64
    // closure : <none>@42532
    // push@64
    // closure : <none>@42533
    // push@64
    while (this.delayedAlerts.length > 0) {
      if (this.delayedAlerts.length <= 0) {
        var a = null;
      }
      a = this.delayedAlerts.array[0];
      0++;
      if (a.cond()) {
        return true;
      }
    }
    if (this.miningCommand != null) {
      // stopCommand@4975
      $Game._inst.stopCommand(this.miningCommand);
    }
    // closure : <none>@42534
    // startCommand@4974
    this.miningCommand = $Game._inst.startCommand(this.<none>, null);
    return true;
  }

  function deactivate() {
    // deactivate@42519
    this.deactivate();
    if (this.miningCommand != null) {
      // stopCommand@4975
      $Game._inst.stopCommand(this.miningCommand);
      this.miningCommand = null;
    }
  }

  function update(_: Float) {
    // update@42514
    this.update(dt);
    if (this.planet != $Game._inst.ctrl.currentPlanet) {
      // init@42518
      this.init();
    }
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
      // isAtRange@8181
    }
    if (true) {
      // deactivate@42525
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
    // isEmpty@8191
    if (!null.isEmpty()) {
      if (this.miningPos == null) {
        // deactivate@42525
        this.deactivate();
        return;
      }
      var set = if ($Game._inst.me.currentShip.toolTarget == null) {
        true;
      } else {
        if ($Game._inst.me.currentShip.toolTarget.constructorIndex == 3) {
          var tid = $Game._inst.me.currentShip.toolTarget.0;
          var i = $Game._inst.me.currentShip.toolTarget.1;
          try {
          }
          if (true) {
          } else {
            throw [missing expr]
          }
          if (tid == null.planet.__uid) {
            try {
            }
            if (true) {
            } else {
              throw [missing expr]
            }
            if (i != null.index) {
              true;
            } else {
              false;
            };
          } else {
            true;
          };
        } else {
          true;
        };
      };
      if (set) {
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
        $Game._inst.me.currentShip.setToolTarget(TResource(null.planet.__uid, null.index, this.miningPos.x, this.miningPos.y, this.miningPos.z));
      } else {
        $Game._inst.me.currentShip.__host = null;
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
        $Game._inst.me.currentShip.setToolTarget(TResource(null.planet.__uid, null.index, this.miningPos.x, this.miningPos.y, this.miningPos.z));
        $Game._inst.me.currentShip.__host = $Game._inst.me.currentShip.__host;
      }
    }
    if (this.active) {
      this.activeTime = this.activeTime + dt;
    }
    this.delay = this.delay - dt;
    this.miningDt = this.miningDt + dt;
    try {
    }
    if (true) {
    } else {
      throw [missing expr]
    }
    // get_miningProgress@8150
    try {
    }
    if (true) {
    } else {
      throw [missing expr]
    }
    // getMiningTime@8208
    var ratio = null.get_miningProgress() / null.getMiningTime();
    if (ratio == 0) {
      this.beamUpdateCount = 0;
    }
    this.beamUpdateCount++;
    this.beamUpdateCount = this.beamUpdateCount;
    if (null != null) {
      null.seed = 36969 * null.seed && 65535 + null.seed >> 16;
      null.seed2 = 18000 * null.seed2 && 65535 + null.seed2 >> 16;
    } else {
      // srand@20919
    }
    if (null != null) {
      null.seed = 36969 * null.seed && 65535 + null.seed >> 16;
      null.seed2 = 18000 * null.seed2 && 65535 + null.seed2 >> 16;
    } else {
      // srand@20919
    }
    if (null != null) {
      null.seed = 36969 * null.seed && 65535 + null.seed >> 16;
      null.seed2 = 18000 * null.seed2 && 65535 + null.seed2 >> 16;
    } else {
      // srand@20919
    }
    this.targetPos = new h3d.VectorImpl@664(this.centerPos.x + srand(this.beamJumpDistance), this.centerPos.y + srand(reg47), this.centerPos.z + srand(reg48));
    // interpolate3D@22906
    this.miningPos = interpolate3D(this.miningPos, this.targetPos, $Const.OreMiningBeamMoveAdjust);
    // getAttribute@10723
    var heat = this.skill.module.getAttribute("ActiveHeatGeneration") * dt;
    try {
    }
    if (true) {
    } else {
      throw [missing expr]
    }
    // increaseHeat@8207
    null.increaseHeat(heat);
    var amp = 0;
    amp = 1;
    amp = $Const.MiningShakeStartAmplitude + this.activeTime / $Const.MiningShakeMaxTime;
    // constantShake@14188
    $Game._inst.shake.constantShake("MiningLaser", amp);
    while (this.delayedAlerts.length > 0) {
      if (this.delayedAlerts.length <= 0) {
        var a = null;
      }
      a = this.delayedAlerts.array[0];
      0++;
      // alert@42527
      if (this.alert(a)) {
        return;
      }
    }
  }

  function alert(_: other): Bool {
    var res = a.cond();
    if (res) {
      this.miningDt = 0;
      // formatError@19029
      // alertCustom@13737
    }
    return res;
  }
}

static function <none>(_: ui.input.ResourceGather): Bool {
  try {
  }
  if (true) {
  } else {
    throw [missing expr]
  }
  // isType@8195
  return null.isType(1);
}

static function <none>(_: ui.input.ResourceGather): Bool {
  try {
  }
  if (true) {
  } else {
    throw [missing expr]
  }
  // clientIsResourceScanned@11361
  return !$Game._inst.me.progress.clientIsResourceScanned(null);
}

static function <none>(_: ui.input.ResourceGather): Bool {
  try {
  }
  if (true) {
  } else {
    throw [missing expr]
  }
  // isType@8195
  return null.isType(4);
}

static function <none>(_: ui.input.ResourceGather): Bool {
  try {
  }
  if (true) {
  } else {
    throw [missing expr]
  }
  // isDeposit@8165
  return null.isDeposit();
}

static function <none>(_: ui.input.ResourceGather): Bool {
  try {
  }
  if (true) {
  } else {
    throw [missing expr]
  }
  // isType@8195
  return null.isType(5);
}

static function <none>(_: ui.input.ResourceGather): Bool {
  try {
  }
  if (true) {
  } else {
    throw [missing expr]
  }
  // getMiningSpeed@8209
  return false;
}

static function <none>(items: other, _: hl.types.ArrayObj) {
  if (reg1 != null) {
    // onNodeGathered@8217
    items.1.onNodeGathered();
    // getGlobalPosition@5412
    // to2DPos@20783
    var p = to2DPos(items.1.getGlobalPosition(null), null);
    var row = new haxe.iterators.ArrayIterator@8845(reg1);
    while (row.hasNext()) {
      row = row.next();
      // popItem@13733
      $Game._inst.ui.popItem(row, new h2d.col.PointImpl@447(p.x, p.y));
      // collectFx@9384
      $Game._inst.me.currentShip.fx.collectFx(items.1, row);
    }
    // resolveSfxCollectItemType@8169
    // set@533
    new haxe.ds.StringMap@137().set("Item_Type", items.1.resolveSfxCollectItemType());
    // playSfx@13683
  }
  items.0();
}

static function <none>(onEnd: ui.input.ResourceGather, _: Function) {
  try {
    var target = onEnd._target;
  }
  if (true) {
    target = null;
  } else {
    throw [missing expr]
  }
  var et = onEnd.miningDt;
  if (et == 0) {
    // wait@10277
    $Game._inst.globalEvents.wait(0.1, reg1);
    return;
  }
  onEnd.miningDt = 0;
  if (target == null) {
    return;
  }
  // closure capture
  <construct0>().0 = reg1;
  // closure capture
  <construct0>().1 = target;
  // closure : <none>@42535
  // mining@9192
  mining($Game._inst.me.currentShip, et, target.planet, target.index, onEnd.skill.kind, (items: other, _: hl.types.ArrayObj) -> {
    if (reg1 != null) {
      // onNodeGathered@8217
      items.1.onNodeGathered();
      // getGlobalPosition@5412
      // to2DPos@20783
      var p = to2DPos(items.1.getGlobalPosition(null), null);
      var row = new haxe.iterators.ArrayIterator@8845(reg1);
      while (row.hasNext()) {
        row = row.next();
        // popItem@13733
        $Game._inst.ui.popItem(row, new h2d.col.PointImpl@447(p.x, p.y));
        // collectFx@9384
        $Game._inst.me.currentShip.fx.collectFx(items.1, row);
      }
      // resolveSfxCollectItemType@8169
      // set@533
      new haxe.ds.StringMap@137().set("Item_Type", items.1.resolveSfxCollectItemType());
      // playSfx@13683
    }
    items.0();
  });
}

