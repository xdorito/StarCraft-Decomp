// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.$ShellBombing extends hl.Class {

  dynamic function __constructor__(_: ui.SkillInfo) {
    // __constructor__@42517
    __constructor__(this, inf);
  }
}

class ui.input.ShellBombing extends ui.input.MiningInput {

  static function __constructor__(inf: ui.input.ShellBombing, _: ui.SkillInfo) {
    // __constructor__@42517
    __constructor__(this, inf);
  }

  function checkCanUse(): other {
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
    if (!$Game._inst.me.storage.hasAmmo(this.skill.attachment, ammoConsumption)) {
      return InvalidAction("GenericMessage", "NoAmmo", null);
    }
    // checkCanUse@20563
    var error = this.checkCanUse();
    if (error != null) {
      return error;
    }
    return null;
  }

  function activate(): Bool {
    // activate@42513
    if (!this.activate()) {
      return false;
    }
    this.alwaysActive = false;
    this.repeatable = false;
    var ship = $Game._inst.me.currentShip;
    try {
      var target = this._target;
    }
    if (true) {
      target = null;
    } else {
      throw [missing expr]
    }
    var onHit = null;
    if (target != null) {
      // set_targetLocked@13484
      // setSkill@8369
      target.resHud.setSkill(this.skill.kind);
      // getImpactPos@42544
      var impactPos = this.getImpactPos();
      // setToolTarget@8914
      ship.setToolTarget(TResource(target.planet.__uid, target.index, impactPos.x, impactPos.y, impactPos.z));
      // closure capture
      <construct0>().0 = ship;
      // closure capture
      <construct0>().1 = target;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@42546
      onHit = (_: other) -> {
        // closure : <none>@42547
        // alert@42545
        if (reg0.2.alert((_: other) -> {
          // isType@8195
          return !reg0.1.isType(4);
        }, InvalidAction("MiningMissile", "UnvalidTarget", null))) {
          return;
        }
        // closure : <none>@42548
        // alert@42545
        if (reg0.2.alert((_: other) -> {
          // clientIsResourceScanned@11361
          return !$Game._inst.me.progress.clientIsResourceScanned(reg0.1);
        }, InvalidAction("Mine", "Unscanned", null))) {
          return;
        }
        // closure : <none>@42549
        // shellBomb@9195
        reg0.0.shellBomb(reg0.1.planet, reg0.1.index, (items: other, _: hl.types.ArrayObj) -> {
          if (reg1 != null) {
            // popItems@13734
            $Game._inst.ui.popItems(reg1, null);
            // resolveSfxCollectItemType@8169
            // set@533
            new haxe.ds.StringMap@137().set("Item_Type", items.1.resolveSfxCollectItemType());
            // playSfx@13683
            var it = new haxe.iterators.ArrayIterator@8845(reg1);
            while (it.hasNext()) {
              it = it.next();
              // collectFx@9384
              items.0.fx.collectFx(items.1, it);
            }
            // onShellDestroyed@8216
            items.1.onShellDestroyed();
          }
        });
      };
    } else {
      var pos.x = ship.x;
      var pos.y = ship.y;
      var pos.z = ship.z;
      var r = new h3d.col.Ray@1406();
      r.px = pos.x;
      r.py = pos.y;
      r.pz = pos.z;
      r.lx = ship.rotateX;
      r.ly = ship.rotateY;
      r.lz = ship.rotateZ;
      // normalize@7425
      r.normalize();
      var minD = $Const.MissileMinDistance;
      if (null == null) {
      } else {
        // closure : <none>@42550
      }
      // rayIntersectionEx@5347
      var d = rayIntersectionEx($Game._inst.physics, r, minD, null, null.<none>);
      if (d == -1) {
        d = minD;
      }
      var p.x = pos.x + r.lx * d;
      var p.y = pos.y + r.ly * d;
      var p.z = pos.z + r.lz * d;
      // setToolTarget@8914
      ship.setToolTarget(TPoint(p.x, p.y, p.z));
    }
    // setFiring@8969
    ship.setFiring(true);
    // playSkillEffect@8971
    ship.playSkillEffect(this.skill.kind);
    if (onHit != null) {
      // closure : <none>@42551
      // registerMissileHit@8919
    }
    if (this.skill.attachment != null) {
      if (this.skill.module != null) {
        // getAttribute@10723
      }
      if (null != null) {
      }
      // consumeAmmo@9196
      ship.consumeAmmo(this.skill.attachment, 0);
    }
    // cancel@13499
    this.cancel();
    return true;
  }

  function getImpactPos(): h3d.VectorImpl {
    if ($Game._inst.me.currentShip != null) {
    }
    var ctrlPos.x = $Game._inst.me.persona.x;
    var ctrlPos.y = $Game._inst.me.persona.y;
    var ctrlPos.z = $Game._inst.me.persona.z;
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
    var targetPos.x = null.x + null.soilNormal.x * 20;
    var targetPos.y = null.y + null.soilNormal.y * 20;
    var targetPos.z = null.z + null.soilNormal.z * 20;
    // math_sqrt@15808
    var dir.x = ctrlPos.x - targetPos.x * 1 / math_sqrt(0);
    var dir.y = ctrlPos.y - targetPos.y * 1 / math_sqrt(0);
    var dir.z = ctrlPos.z - targetPos.z * 1 / math_sqrt(0);
    return new h3d.VectorImpl@664(targetPos.x + dir.x * 30, targetPos.y + dir.y * 30, targetPos.z + dir.z * 30);
  }

  function alert(e: Function, _: other): Bool {
    var res = cond();
    if (res) {
      // formatError@19029
      // alertCustom@13737
    }
    return res;
  }
}

static function <none>(_: other): Bool {
  // isType@8195
  return !reg0.1.isType(4);
}

static function <none>(_: other): Bool {
  // clientIsResourceScanned@11361
  return !$Game._inst.me.progress.clientIsResourceScanned(reg0.1);
}

static function <none>(items: other, _: hl.types.ArrayObj) {
  if (reg1 != null) {
    // popItems@13734
    $Game._inst.ui.popItems(reg1, null);
    // resolveSfxCollectItemType@8169
    // set@533
    new haxe.ds.StringMap@137().set("Item_Type", items.1.resolveSfxCollectItemType());
    // playSfx@13683
    var it = new haxe.iterators.ArrayIterator@8845(reg1);
    while (it.hasNext()) {
      it = it.next();
      // collectFx@9384
      items.0.fx.collectFx(items.1, it);
    }
    // onShellDestroyed@8216
    items.1.onShellDestroyed();
  }
}

static function <none>(_: other) {
  // closure : <none>@42547
  // alert@42545
  if (reg0.2.alert((_: other) -> {
    // isType@8195
    return !reg0.1.isType(4);
  }, InvalidAction("MiningMissile", "UnvalidTarget", null))) {
    return;
  }
  // closure : <none>@42548
  // alert@42545
  if (reg0.2.alert((_: other) -> {
    // clientIsResourceScanned@11361
    return !$Game._inst.me.progress.clientIsResourceScanned(reg0.1);
  }, InvalidAction("Mine", "Unscanned", null))) {
    return;
  }
  // closure : <none>@42549
  // shellBomb@9195
  reg0.0.shellBomb(reg0.1.planet, reg0.1.index, (items: other, _: hl.types.ArrayObj) -> {
    if (reg1 != null) {
      // popItems@13734
      $Game._inst.ui.popItems(reg1, null);
      // resolveSfxCollectItemType@8169
      // set@533
      new haxe.ds.StringMap@137().set("Item_Type", items.1.resolveSfxCollectItemType());
      // playSfx@13683
      var it = new haxe.iterators.ArrayIterator@8845(reg1);
      while (it.hasNext()) {
        it = it.next();
        // collectFx@9384
        items.0.fx.collectFx(items.1, it);
      }
      // onShellDestroyed@8216
      items.1.onShellDestroyed();
    }
  });
}

static function <none>(d: Function, e: Float, o: ent.Entity, _: h3d.scene.Object): Bool {
  return d(e, o);
}

static function <none>(_: Function, _: Bool) {
  _();
}

