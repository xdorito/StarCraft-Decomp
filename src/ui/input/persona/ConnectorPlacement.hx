// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.persona.$ConnectorPlacement extends hl.Class {

  dynamic function __constructor__(_: ent.b.BaseBuilding) {
    // __constructor__@13505
    __constructor__(this);
    this.cameraFollowMode = [unknown enum variant];
    this.allowControl = true;
    this.cursor = [unknown enum variant];
    // toItem@22681
    if (toItem("B_Connector") == null) {
    } else {
      // getCache@17608
    }
    this.connector = getCache(toItem("B_Connector"));
    this.connectorPreview = new ent.b.ConnectorPreview@20579(this.connector);
    if (this.connectorPreview.obj != null) {
      this.connectorPreview.obj.flags = this.connectorPreview.obj.flags || 2;
    }
    this.interactionDistance = $Const.ConnectorMaxRange;
    var mePos = new h3d.VectorImpl@664($Game._inst.me.persona.x, $Game._inst.me.persona.y, $Game._inst.me.persona.z);
    // getClosestConnectionSlot@5728
    this.connectorStart = initialTarget.getClosestConnectionSlot(mePos);
    this.sbaseView = new ui.win.b.BaseRecapView@11682(null, initialTarget, this.connector);
  }
}

class ui.input.persona.ConnectorPlacement extends ui.input.Input {
  var currentTarget: ent.b.BaseBuilding;
  var lastTarget: ent.b.BaseBuilding;
  var connectorStart: other;
  var connectorPreview: ent.b.Connector;
  var connector: st.ItemBase;
  var hoverFx: gfx.FxHandler;
  var outOfRange: Bool;
  var sbaseView: ui.win.b.BaseRecapView;

  static function __constructor__(initialTarget: ui.input.persona.ConnectorPlacement, _: ent.b.BaseBuilding) {
    // __constructor__@13505
    __constructor__(this);
    this.cameraFollowMode = [unknown enum variant];
    this.allowControl = true;
    this.cursor = [unknown enum variant];
    // toItem@22681
    if (toItem("B_Connector") == null) {
    } else {
      // getCache@17608
    }
    this.connector = getCache(toItem("B_Connector"));
    this.connectorPreview = new ent.b.ConnectorPreview@20579(this.connector);
    if (this.connectorPreview.obj != null) {
      this.connectorPreview.obj.flags = this.connectorPreview.obj.flags || 2;
    }
    this.interactionDistance = $Const.ConnectorMaxRange;
    var mePos = new h3d.VectorImpl@664($Game._inst.me.persona.x, $Game._inst.me.persona.y, $Game._inst.me.persona.z);
    // getClosestConnectionSlot@5728
    this.connectorStart = initialTarget.getClosestConnectionSlot(mePos);
    this.sbaseView = new ui.win.b.BaseRecapView@11682(null, initialTarget, this.connector);
  }

  function isOverEnabled(_: ent.Entity): Bool {
    // check@14
    var connectable = if (ent.b.$BaseBuilding.check(e)) {
      e;
    } else {
      null;
    };
    if (connectable != null) {
      if (connectable.configFlags && 1 << 7 != 0) {
        return false;
      }
    }
    // check@14
    var element = if (ent.$Element.check(e)) {
      e;
    } else {
      null;
    };
    if (element != null) {
      // check@14
      if (ent.b.$BaseBuilding.check(element.parentState)) {
      }
      connectable = null;
    }
    if (connectable == null) {
      return false;
    }
    if (!connectable.<field120>()) {
      return false;
    }
    // isConnected@5758
    if (this.connectorStart.ent.isConnected(connectable)) {
      return false;
    }
    return true;
  }

  function setTarget(_: ent.Entity): Bool {
    // getBuildingTarget@37576
    var b = this.getBuildingTarget(e);
    if (this.currentTarget != b) {
      if (this.hoverFx != null) {
        // stop@6021
        this.hoverFx.stop();
        // canDelete@6024
        if (this.hoverFx.canDelete()) {
          // remove@6022
          this.hoverFx.remove(null);
        }
        if (this.currentTarget != null) {
          // unlockBatch@5738
          this.currentTarget.unlockBatch();
        }
      }
      this.currentTarget = b;
      if (this.currentTarget != null) {
        // lockBatch@5737
        this.currentTarget.lockBatch(false);
        // getAttribute@5722
        // getAttribute@5722
      }
      if (b.connectorsAmount != 1) {
      }
      if (this.outOfRange) {
        // loadCache@11798
        // fromPrefabRes@21634
        new dynobj@10325()["loop"] = true;
        // playFx@5432
        this.hoverFx = this.currentTarget.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/AppliedFX/AppliedFX_Hover_Error.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
      } else {
        // loadCache@11798
        // fromPrefabRes@21634
        new dynobj@10325()["loop"] = true;
        // playFx@5432
        this.hoverFx = this.currentTarget.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/AppliedFX/AppliedFX_Hover_Highlight.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
      }
      // connectTo@18981
      this.sbaseView.connectTo(b);
    }
    return true;
  }

  function getBuildingTarget(_: ent.Entity): ent.b.BaseBuilding {
    // check@14
    var building = if (ent.b.$BaseBuilding.check(e)) {
      e;
    } else {
      null;
    };
    if (building == null) {
      // check@14
      var element = if (ent.$Element.check(e)) {
        e;
      } else {
        null;
      };
      if (element != null) {
        // check@14
        if (ent.b.$BaseBuilding.check(element.parentState)) {
        }
        building = null;
      }
    }
    return building;
  }

  function allowInteract(_: ent.Entity): Bool {
    return false;
  }

  function activate(): Bool {
    if (this.currentTarget == null) {
      return false;
    }
    // getService@12765
    var deploy = $Game._inst.state.getService(st.service.$Deploy);
    // checkDeployConnector@16924
    var error = deploy.checkDeployConnector(this.connectorStart.ent, this.currentTarget, this.connector);
    if (error != null) {
      // notifyError@6920
      $Game._inst.me.notifyError(error);
      this.lastTarget = null;
    } else {
      this.lastTarget = this.currentTarget;
      // closure capture
      <construct0>().0 = deploy;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@42573
      // deployConnector@16936
      deployConnector(deploy, this.connectorStart.ent, this.currentTarget, this.connector, (b: other, _: Bool) -> {
        // getKind@6667
        // getRecipe@20637
        var craft = getRecipe(b.1.connector.getKind(), null, null);
        // getInputItems@20634
        var wire = if (getInputItems(craft).length <= 0) {
          null;
        } else {
          getInputItems(craft).array[0];
        };
        // checkHasItem@16923
        var error = b.0.checkHasItem($Game._inst.me, wire);
        if (error != null) {
          // cancel@13499
          b.1.cancel();
        } else {
          // playSfx@5433
        }
      });
      if (this.currentTarget.configFlags && 1 << 6 == 0) {
        // cancel@13499
        this.cancel();
      } else {
        // getClosestConnectionSlot@5728
        this.connectorStart = this.currentTarget.getClosestConnectionSlot(new h3d.VectorImpl@664($Game._inst.me.persona.x, $Game._inst.me.persona.y, $Game._inst.me.persona.z));
        if (this.connectorStart == null) {
          // cancel@13499
          this.cancel();
        }
      }
    }
    return false;
  }

  function update(_: Float) {
    // update@13504
    this.update(dt);
    var targetPos = null;
    var pair = if (this.currentTarget != null) {
      // getClosestConnectionSlotPair@5727
      this.connectorStart.ent.getClosestConnectionSlotPair(this.currentTarget, null);
    } else {
      null;
    };
    targetPos = if (pair != null) {
      this.connectorStart = pair.from;
      pair.to.pos;
    } else {
      var _this.x = $Game._inst.me.persona.x;
      var _this.y = $Game._inst.me.persona.y;
      var _this.z = $Game._inst.me.persona.z;
      // getCursorRay@13742
      var ray = $Game._inst.ui.getCursorRay(null, null, null);
      // math_sqrt@15808
      var dist = math_sqrt(this.connectorStart.pos.x - _this.x * this.connectorStart.pos.x - _this.x + this.connectorStart.pos.y - _this.y * this.connectorStart.pos.y - _this.y + this.connectorStart.pos.z - _this.z * this.connectorStart.pos.z - _this.z);
      new h3d.VectorImpl@664(ray.px + dist * ray.lx - $Game._inst.s3d.x, ray.py + dist * ray.ly - $Game._inst.s3d.y, ray.pz + dist * ray.lz - $Game._inst.s3d.z);
    };
    // math_sqrt@15808
    dist = math_sqrt(this.connectorStart.pos.x - targetPos.x * this.connectorStart.pos.x - targetPos.x + this.connectorStart.pos.y - targetPos.y * this.connectorStart.pos.y - targetPos.y + this.connectorStart.pos.z - targetPos.z * this.connectorStart.pos.z - targetPos.z);
    var maxDist = $Const.ConnectorMaxRange;
    if (!this.outOfRange) {
      this.outOfRange = true;
      // closure : <none>@42574
      // warnSkill@13740
    } else {
      this.outOfRange = false;
    }
    // drawTo@6622
    this.connectorPreview.drawTo(this.connectorStart.pos, targetPos, this.connectorStart.ent.planet);
  }

  function doRemove() {
    // doRemove@13501
    this.doRemove();
    if (this.hoverFx != null) {
      // stop@6021
      this.hoverFx.stop();
      // canDelete@6024
      if (this.hoverFx.canDelete()) {
        // remove@6022
        this.hoverFx.remove(null);
      }
      if (this.currentTarget != null) {
        // unlockBatch@5738
        this.currentTarget.unlockBatch();
      }
    }
    // remove@5078
    this.connectorPreview.remove();
    this.outOfRange = false;
    if (this.lastTarget != null) {
      // setHelpInfo@18980
      this.sbaseView.setHelpInfo("", null);
      // closure : <none>@42575
      // wait@10277
      $Game._inst.globalEvents.wait(2, this.<none>);
    } else {
      if (this.sbaseView != null) {
        if (this.sbaseView.parent != null) {
          this.sbaseView.parent.visible(this.sbaseView);
        }
      }
    }
  }
}

static function <none>(b: other, _: Bool) {
  // getKind@6667
  // getRecipe@20637
  var craft = getRecipe(b.1.connector.getKind(), null, null);
  // getInputItems@20634
  var wire = if (getInputItems(craft).length <= 0) {
    null;
  } else {
    getInputItems(craft).array[0];
  };
  // checkHasItem@16923
  var error = b.0.checkHasItem($Game._inst.me, wire);
  if (error != null) {
    // cancel@13499
    b.1.cancel();
  } else {
    // playSfx@5433
  }
}

static function <none>(_: ui.input.persona.ConnectorPlacement): Bool {
  return !reg0.outOfRange;
}

static function <none>(dt: ui.input.persona.ConnectorPlacement, _: Float): Bool {
  return false;
  if (dt.sbaseView != null) {
    if (dt.sbaseView.parent != null) {
      dt.sbaseView.parent.visible(dt.sbaseView);
    }
  }
  return true;
}

static function <none>(_: ui.input.persona.ConnectorPlacement) {
  // fadeOut@10255
  reg0.sbaseView.fadeOut();
  // closure : <none>@42576
  // waitUntil@10278
  $Game._inst.globalEvents.waitUntil(reg0.<none>);
}

