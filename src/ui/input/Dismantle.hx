// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.$Dismantle extends hl.Class {

  dynamic function __constructor__(_: ui.SkillInfo) {
    this.dismantleCountdown = 0;
    // __constructor__@22685
    __constructor__(this, inf);
    this.allowControl = true;
    this.repeatable = true;
    this.interactionDistance = $Const.PersonaSkillDismantleInteractDistance;
    if ($Game._inst.me.currentShip != null) {
    } else {
      // getCurrentPlanet@10092
    }
    this.planet = $Game._inst.me.persona.getCurrentPlanet();
    // alert@13736
    this.info = alert($Game._inst.ui, this.skill.kind, "ChooseTarget", null, null, [unknown enum variant]);
    // keep@13808
    this.info.keep();
    // loadCache@11798
    // loadPrefab@13681
    // toFx@22563
    var fx = toFx($Game._inst.cache.loadPrefab(get_loader().loadCache("assets/fx/Effect/Dismantle/LaserDismantle.fx", hrt.prefab.$Resource), null, null));
    this.laser = new ent.ux.tool.LaserObject@21206(fx);
    // set_visible@28469
  }
}

class ui.input.Dismantle extends ui.input.persona.PersonaSkillInput {
  var currentTarget: ent.Entity;
  var dismantleCountdown: Float;
  var hoverFx: gfx.FxHandler;
  var info: ui.win.OverlayAlert;
  var laser: ent.ux.tool.LaserObject;
  var muzzle: h3d.scene.Object;
  var dismantleSfx: shiro.audio.SoundObject;

  static function __constructor__(inf: ui.input.Dismantle, _: ui.SkillInfo) {
    this.dismantleCountdown = 0;
    // __constructor__@22685
    __constructor__(this, inf);
    this.allowControl = true;
    this.repeatable = true;
    this.interactionDistance = $Const.PersonaSkillDismantleInteractDistance;
    if ($Game._inst.me.currentShip != null) {
    } else {
      // getCurrentPlanet@10092
    }
    this.planet = $Game._inst.me.persona.getCurrentPlanet();
    // alert@13736
    this.info = alert($Game._inst.ui, this.skill.kind, "ChooseTarget", null, null, [unknown enum variant]);
    // keep@13808
    this.info.keep();
    // loadCache@11798
    // loadPrefab@13681
    // toFx@22563
    var fx = toFx($Game._inst.cache.loadPrefab(get_loader().loadCache("assets/fx/Effect/Dismantle/LaserDismantle.fx", hrt.prefab.$Resource), null, null));
    this.laser = new ent.ux.tool.LaserObject@21206(fx);
    // set_visible@28469
  }

  function get_currentBuilding(): ent.b.BaseBuilding {
    // check@14
    if (ent.b.$BaseBuilding.check(this.currentTarget)) {
    }
    return null;
  }

  function get_currentShipWreck(): ent.PlanetResource {
    // check@14
    if (ent.$PlanetResource.check(this.currentTarget)) {
    }
    return null;
  }

  function allowInteract(_: ent.Entity): Bool {
    return false;
  }

  function isOverEnabled(_: ent.Entity): Bool {
    // check@14
    var b = if (ent.b.$BaseBuilding.check(e)) {
      e;
    } else {
      null;
    };
    if (b != null) {
      return true;
    }
    // check@14
    var r = if (ent.$PlanetResource.check(e)) {
      e;
    } else {
      null;
    };
    if (r != null) {
      // allowDismantle@8204
      if (r.allowDismantle($Game._inst.me)) {
        return true;
      }
    }
    return false;
  }

  function setTarget(_: ent.Entity): Bool {
    if (this.currentTarget != e) {
      if (this.hoverFx != null) {
        // stop@6021
        this.hoverFx.stop();
        // canDelete@6024
        if (this.hoverFx.canDelete()) {
          // remove@6022
          this.hoverFx.remove(null);
        }
        // check@14
        if (ent.b.$BaseBuilding.check(this.currentTarget)) {
        }
        if (null != null) {
          // unlockBatch@5738
          null.unlockBatch();
        }
      }
      this.currentTarget = e;
      // check@14
      if (ent.b.$BaseBuilding.check(this.currentTarget)) {
      }
      if (null != null) {
        // check@14
        if (ent.b.$BaseBuilding.check(this.currentTarget)) {
        }
        // lockBatch@5737
        null.lockBatch(false);
        // check@14
        if (ent.b.$BaseBuilding.check(this.currentTarget)) {
        }
        // loadCache@11798
        // fromPrefabRes@21634
        new dynobj@10325()["loop"] = true;
        // playFx@5432
        this.hoverFx = null.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/AppliedFX/AppliedFX_Hover_Error.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
        // check@14
        if (ent.b.$BaseBuilding.check(this.currentTarget)) {
        }
        var err = null.<field123>($Game._inst.me);
        if (err != null) {
          // formatError@19029
          // set_text@8414
        } else {
          // check@14
          if (ent.b.$BaseBuilding.check(this.currentTarget)) {
          }
          // getName@5656
          // formatError@19029
          // set_text@8414
        }
      } else {
        // check@14
        if (ent.$PlanetResource.check(this.currentTarget)) {
        }
        if (null != null) {
          // check@14
          if (ent.$PlanetResource.check(this.currentTarget)) {
          }
          // loadCache@11798
          // fromPrefabRes@21634
          new dynobj@10325()["loop"] = true;
          // playFx@5432
          this.hoverFx = null.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/AppliedFX/AppliedFX_Hover_Error.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
          // check@14
          if (ent.$PlanetResource.check(this.currentTarget)) {
          }
          // getName@8177
          // formatError@19029
          // set_text@8414
        } else {
          // formatError@19029
          // set_text@8414
        }
      }
    }
    this.dismantleCountdown = 0;
    // setInteractProgress@14025
    $Game._inst.ui.huds.setInteractProgress(0);
    return true;
  }

  function activate(): Bool {
    // activate@20564
    if (this.currentTarget == null) {
      return false;
    }
    // check@14
    if (ent.b.$BaseBuilding.check(this.currentTarget)) {
    }
    if (null != null) {
      // check@14
      if (ent.b.$BaseBuilding.check(this.currentTarget)) {
      }
      if (null.<field123>($Game._inst.me) != null) {
        return false;
      }
    }
    // check@14
    if (ent.$PlanetResource.check(this.currentTarget)) {
    }
    if (null != null) {
      // check@14
      if (ent.$PlanetResource.check(this.currentTarget)) {
      }
      // allowDismantle@8204
      if (!null.allowDismantle($Game._inst.me)) {
        return false;
      }
    }
    // getDuration@42459
    this.dismantleCountdown = this.getDuration();
    // set_visible@28469
    // set@533
    new haxe.ds.StringMap@137().set("Progress", 0);
    this.dismantleSfx = this.currentTarget.<field80>("BuildingDismantle", null, new haxe.ds.StringMap@137());
    return true;
  }

  function getDuration(): Float {
    var d = $Const.DismantleDuration;
    // isOfType@387
    if (isOfType(this.currentTarget, ent.b.$MainBaseBuilding)) {
      d = d * 2;
    }
    return d;
  }

  function deactivate() {
    // deactivate@13494
    this.deactivate();
    this.dismantleCountdown = 0;
    // set_visible@28469
    // setInteractProgress@14025
    $Game._inst.ui.huds.setInteractProgress(0);
    // remove@8245
    this.dismantleSfx.remove();
  }

  function update(_: Float) {
    // update@13504
    this.update(dt);
    if (this.muzzle == null) {
      var toolObj = this.persona.inHandObj;
      if (toolObj != null) {
        this.muzzle = toolObj.cullingCollider("Muzzle");
      }
      if (this.muzzle == null) {
        // cancel@13499
        this.cancel();
        return;
      }
    }
    if (this.currentTarget != null) {
      // isRemoved@5414
      if (this.currentTarget.isRemoved()) {
        // cancel@13499
        this.cancel();
        return;
      }
    }
    if (!this.active) {
      return;
    }
    // updateLaser@42464
    this.updateLaser();
    // constantShake@14188
    $Game._inst.shake.constantShake("DismantleLaser", null);
    this.dismantleCountdown = this.dismantleCountdown - dt;
    // check@14
    if (ent.b.$BaseBuilding.check(this.currentTarget)) {
    }
    if (null != null) {
      var dismantableTarget = null;
      // check@14
      var fnd = if (ent.b.$Foundation.check(this.currentTarget)) {
        this.currentTarget;
      } else {
        null;
      };
      if (fnd != null) {
        // check@14
        if (ent.$SpaceBase.check(fnd.parentState)) {
        }
        if (null.buildings == null) {
        }
        while (null.buildings.array.length > 0) {
          reg27++;
          if (null.buildings.array.length <= 0) {
            var b = null;
          }
          b = null.buildings.array.array[0];
          if (b.fnds.length <= 0) {
            continue;
          }
          dismantableTarget = b;
          if (dismantableTarget.fnds != null) {
            while (dismantableTarget.fnds.length > 0) {
              if (dismantableTarget.fnds.length <= 0) {
                var f = null;
              }
              f = dismantableTarget.fnds.array[0];
              0++;
              if (f.lat == fnd.lat) {
              }
              if (f.lon != fnd.lon) {
                dismantableTarget = null;
                break;
              }
            }
          }
          if (dismantableTarget != null) {
            break;
          }
        }
      } else {
        // check@14
        if (ent.b.$BaseBuilding.check(this.currentTarget)) {
        }
        dismantableTarget = null;
      }
      if (dismantableTarget == null) {
        return;
      }
      // getService@12765
      // closure : <none>@42465
      // dismantle@16940
      $Game._inst.state.getService(st.service.$Deploy).dismantle(dismantableTarget, (r: hl.types.ArrayObj) -> {
        if (r != null) {
          // popItems@13734
          $Game._inst.ui.popItems(r, null);
          // playSfx@13683
        }
      });
    } else {
      // check@14
      if (ent.$PlanetResource.check(this.currentTarget)) {
      }
      if (null != null) {
        // check@14
        if (ent.$PlanetResource.check(this.currentTarget)) {
        }
        // dismantle@8205
        null.dismantle();
      }
    }
    // setInteractProgress@14025
    $Game._inst.ui.huds.setInteractProgress(0);
    // setParam@8254
    this.dismantleSfx.setParam("Done", true);
    // getDismantleSfxType@42463
    // setParam@8254
    this.dismantleSfx.setParam("Type", this.getDismantleSfxType());
    // release@8228
    this.dismantleSfx.release();
    // getDuration@42459
    var progress = 1 - this.dismantleCountdown / this.getDuration();
    // setInteractProgress@14025
    $Game._inst.ui.huds.setInteractProgress(progress);
    // setParam@8254
    this.dismantleSfx.setParam("Progress", progress);
  }

  function doRemove() {
    // doRemove@22684
    this.doRemove();
    if (this.laser != null) {
      // remove@28471
      this.laser.remove();
    }
    if (this.hoverFx != null) {
      // remove@6022
      this.hoverFx.remove(null);
      // check@14
      if (ent.b.$BaseBuilding.check(this.currentTarget)) {
      }
      if (null != null) {
        // unlockBatch@5738
        null.unlockBatch();
      }
    }
    // stop@13809
    this.info.stop();
  }

  function getDismantleSfxType(): <none> {
    // check@14
    if (ent.$PlanetResource.check(this.currentTarget)) {
    }
    if (null != null) {
      return "ShipWreck";
    }
    // check@14
    if (ent.b.$BaseBuilding.check(this.currentTarget)) {
    }
    if (null != null) {
      // check@14
      if (ent.b.$BaseBuilding.check(this.currentTarget)) {
      }
      // hasTag@5654
      if (null.hasTag("MainBaseBuilding")) {
        return "Base";
      }
      // check@14
      if (ent.b.$BaseBuilding.check(this.currentTarget)) {
      }
      // isOfType@387
      if (isOfType(null, ent.b.$Pylon)) {
        return "Pylon";
      }
      return "Building";
    }
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Invalid dismantle sfx type");
    if (null != null) {
    }
    if (null != null) {
    }
    // toString@14286
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 102;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace(toString(callStack()));
    shiro.online.$Log.maxErrorCount = 10;
    if (null == null) {
    }
    // fillExtra@14389
    fillExtra(new dynobj@10325());
    // aggregate@14390
    aggregate("stats.errors.sum", 1);
    // logError@14303
    logError("spacecraft", getVersion(), "Invalid dismantle sfx type", false, new dynobj@10325(), null, null);
    return "Building";
  }

  function updateLaser() {
    // getCursorRay@13742
    var r = $Game._inst.ui.getCursorRay(null, null, true);
    if (null == null) {
    } else {
      // closure : <none>@42466
    }
    // rayIntersectionEx@5347
    var d = rayIntersectionEx($Game._inst.physics, r, $Const.PersonaDismantleMaxDistance, null, null.<none>);
    // getAbsPos@3919
    // setPositions@28470
    this.laser.setPositions(new h3d.VectorImpl@664(this.muzzle.getAbsPos()._41 - $Game._inst.s3d.x, this.muzzle.getAbsPos()._42 - $Game._inst.s3d.y, this.muzzle.getAbsPos()._43 - $Game._inst.s3d.z), new h3d.VectorImpl@664(r.px + d * r.lx, r.py + d * r.ly, r.pz + d * r.lz));
  }
}

static function <none>(r: hl.types.ArrayObj) {
  if (r != null) {
    // popItems@13734
    $Game._inst.ui.popItems(r, null);
    // playSfx@13683
  }
}

static function <none>(d: Function, e: Float, o: ent.Entity, _: h3d.scene.Object): Bool {
  return d(e, o);
}

