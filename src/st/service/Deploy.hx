// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.service.$Deploy extends hl.Class {
  var getOBBInGrid_defaultBounds: h3d.col.Bounds;
  var __clid: Int;

  dynamic function getOBBInGrid(pos: h3d.VectorImpl, rotate: Float, margin: Float, obb: h3d.col.OrientedBounds): h3d.col.OrientedBounds {
    var bounds = if (setup.collider != null) {
      setup.collider;
    } else {
      st.service.$Deploy.getOBBInGrid_defaultBounds;
    };
    var mat = new h3d.MatrixImpl@649();
    // initRotationZ@4152
    mat.initRotationZ(rotate);
    mat._41 = pos.x;
    mat._42 = pos.y;
    mat._43 = pos.z;
    // obbFromBoundsMatrix@22934
    obb = obbFromBoundsMatrix(bounds, mat, obb);
    var fw = $Const.FoundationWidth;
    var s = 1 / fw;
    var hm = margin * 0.5 * s;
    obb.hx = obb.hx + hm;
    obb.hy = obb.hy + hm;
    obb.hz = obb.hz + hm;
    obb.hx = obb.hx * s;
    obb.hy = obb.hy * s;
    obb.hz = obb.hz * s;
    return obb;
  }

  dynamic function __constructor__() {
    // __constructor__@12875
    __constructor__(this);
    // getClass@15771
    if (getClass(this) == st.service.$Deploy) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class st.service.$MoveResult extends hl.Enum {
  var Fail: other;

  dynamic function Success(): other {
    return Success(reg0);
  }
}

class st.service.Deploy extends st.GameService {
  static var getOBBInGrid_defaultBounds: h3d.col.Bounds;
  static var __clid: Int;

  static function getOBBInGrid(setup: ent.EntitySetup, pos: h3d.VectorImpl, rotate: Float, margin: Float, obb: h3d.col.OrientedBounds): h3d.col.OrientedBounds {
    var bounds = if (setup.collider != null) {
      setup.collider;
    } else {
      st.service.$Deploy.getOBBInGrid_defaultBounds;
    };
    var mat = new h3d.MatrixImpl@649();
    // initRotationZ@4152
    mat.initRotationZ(rotate);
    mat._41 = pos.x;
    mat._42 = pos.y;
    mat._43 = pos.z;
    // obbFromBoundsMatrix@22934
    obb = obbFromBoundsMatrix(bounds, mat, obb);
    var fw = $Const.FoundationWidth;
    var s = 1 / fw;
    var hm = margin * 0.5 * s;
    obb.hx = obb.hx + hm;
    obb.hy = obb.hy + hm;
    obb.hz = obb.hz + hm;
    obb.hx = obb.hx * s;
    obb.hy = obb.hy * s;
    obb.hz = obb.hz * s;
    return obb;
  }

  static function __constructor__(_: st.service.Deploy) {
    // __constructor__@12875
    __constructor__(this);
    // getClass@15771
    if (getClass(this) == st.service.$Deploy) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function checkBaseCount(corpo: st.Player, _: st.Corpo): other {
    // getAttribute@6720
    if (!$Main.PREFS.debugBuilding) {
      if (corpo.singlePlayer != null) {
      }
      return InvalidAction("Deploy", "MaximumBasesReachedCorpo", null);
    }
    return null;
  }

  function checkAbandonBase(p: ent.SpaceBase, _: st.Player): other {
    // get_owner@17122
    var corpo = sb.get_owner();
    // hasRight@6717
    if (!hasRight(corpo, p, "CorpoCanManageBases", null, true)) {
      return InvalidAction("BaseBuilding", "AbandonNotAllowed", null);
    }
    return null;
  }

  function checkDeployBuilding(b: st.Player, inf: st.ItemBase, movedBuilding: other, _: ent.b.BaseBuilding): other {
    if (b == null) {
      return InvalidAction("GenericMessage", "OperationFailed", null);
    }
    if (inf == null) {
      return InvalidAction("GenericMessage", "OperationFailed", null);
    }
    if (inf.planet != null) {
    }
    if (inf.pos == null) {
      return InvalidAction("GenericMessage", "OperationFailed", null);
    }
    // isType@6650
    if (!b.isType("BaseBuilding")) {
      return InvalidAction("GenericMessage", "OperationFailed", null);
    }
    // get_system@5483
    if (inf.planet.get_system().inf != null) {
      if (inf.planet.get_system().inf.props.flags && 1 << 0 != 0) {
      }
    }
    if (null) {
      if (!p.isAdmin) {
        return InvalidAction("GenericMessage", "OperationFailed", null);
      }
    }
    if (movedBuilding == null) {
      // hasTag@6651
      if (b.hasTag("MainBaseBuilding")) {
        if (inf.forCorpo) {
        }
        // checkBaseCount@16917
        var e = this.checkBaseCount(p, p.selfCorpo);
        if (e != null) {
          return e;
        }
      }
    }
    if (movedBuilding == null) {
      // storageBypass@20237
      if (!storageBypass(p)) {
        // getKind@6667
        // getRecipe@20637
        var craft = getRecipe(b.getKind(), null, null);
        // checkCraft@20638
        var craftError = checkCraft(p, craft.id, null, null);
        if (craftError != null) {
          return craftError;
        }
      }
    }
    var sysPos = new h3d.VectorImpl@664(inf.planet.x + inf.pos.dist * [missing expr] * [missing expr], inf.planet.y + inf.pos.dist * [missing expr] * [missing expr], inf.planet.z + inf.pos.dist * [missing expr]);
    // findNearestSpaceBaseOfPos@7222
    var sbase = inf.planet.findNearestSpaceBaseOfPos(sysPos, null);
    if (movedBuilding == null) {
      // hasTag@6651
      if (b.hasTag("MainBaseBuilding")) {
        if (sbase != null) {
          if (sbase.abandonedTime <= 0) {
            // math_sqrt@15808
            // getEffectiveRadius@17155
          }
        }
        if (false) {
          return InvalidAction("Deploy", "NearSpaceBase", null);
        }
        sbase = null;
      }
    }
    var insts = inf.planet.instances;
    if (insts != null) {
      if (insts == null) {
      }
      while (insts.array.length > 0) {
        reg19++;
        if (insts.array.length <= 0) {
          var i = 0;
        }
        i = insts.array.bytes[0 << 3];
        // get@809
        if (get(i) != null) {
        }
        // getInstanceEntrance@7211
        e = inf.planet.getInstanceEntrance(null, null);
        if (e != null) {
          // math_sqrt@15808
        }
        if (false) {
          return InvalidAction("Deploy", "NearInstance", null);
        }
      }
    }
    if (sbase != null) {
      // closure : <none>@41905
      // findNearestSpaceBaseOfPos@7222
      sbase = inf.planet.findNearestSpaceBaseOfPos(sysPos, (s: ent.SpaceBase) -> {
        return !false;
      });
    }
    if (sbase != null) {
      // math_sqrt@15808
      // getEffectiveRadius@17155
    }
    if (false) {
      sbase = null;
    }
    if (movedBuilding != null) {
      // getKind@6667
      if (b.getKind() != movedBuilding.inf.id) {
        return InvalidAction("GenericMessage", "OperationFailed", null);
      }
      if (movedBuilding.planet != inf.planet) {
        return InvalidAction("GenericMessage", "OperationFailed", null);
      }
      // check@14
      if (ent.$SpaceBase.check(movedBuilding.parentState)) {
      }
      if (null != sbase) {
        return InvalidAction("GenericMessage", "OperationFailed", null);
      }
    }
    // hasTag@6651
    if (!b.hasTag("MainBaseBuilding")) {
      if (sbase == null) {
        return InvalidAction("Deploy", "NoNearSpaceBase", null);
      }
      // hasAccess@17156
      if (!sbase.hasAccess(p)) {
        return InvalidAction("Deploy", "NoNearOwnedSpaceBase", null);
      }
    }
    // hasTag@6651
    if (!b.hasTag("DepositExtractor")) {
      // hasTag@6651
    }
    if (b.hasTag("LiquidExtractor")) {
      if (inf.resId != null) {
      }
      if (inf.resId != null) {
        if (0 > inf.resId) {
          return InvalidAction("Deploy", "NeedResource", null);
        }
      }
      // isResourceScanned@11362
      if (!p.progress.isResourceScanned(inf.planet, inf.resId)) {
        return InvalidAction("Deploy", "NeedScanResource", null);
      }
      if (inf.planet.res.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= inf.resId) {
      }
      if (inf.planet.res.resources.count <= inf.resId) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + inf.resId + "; count: " + inf.planet.res.resources.count)
      }
      if (inf.planet.res.resources.staticChunks.array.length <= reg20 >> 7) {
      }
      if (0 <= reg20 && 127) {
      }
      if (128 <= reg20 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      if (inf.planet.res.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg20) {
      }
      if (inf.planet.res.resources.count <= reg20) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg20 + "; count: " + inf.planet.res.resources.count)
      }
      if (inf.planet.res.resources.dynamicChunks.array.length <= reg71 >> 7) {
      }
      if (0 <= reg71 && 127) {
      }
      if (128 <= reg71 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      // _getExtractor@23591
      var extractor = _getExtractor(inf.planet.res, reg71);
      if (extractor != null) {
        if (extractor != movedBuilding) {
          return InvalidAction("Deploy", "ResourceOccupied", null);
        }
      }
    }
    // hasTag@6651
    if (b.hasTag("SolarPanel")) {
      return InvalidAction("Deploy", "NotExposedToLight", null);
    }
    // getInfo@6670
    var model = b.getInfo().visual.model;
    if (model == null) {
      return InvalidAction("GenericMessage", "OperationFailed", null);
    }
    // load@14468
    // toPrefab@11790
    var res = load(model).toPrefab();
    if (res == null) {
      return InvalidAction("GenericMessage", "OperationFailed", null);
    }
    if (sbase != null) {
      if (movedBuilding == null) {
        // getInfo@6670
        // getBaseAttribute@20668
        var bCost = getBaseAttribute(b.getInfo(), "BuildPointsCost", null);
        // getAttribute@17130
        // getMaxBuildPoints@17169
      }
    }
    if (false) {
      return InvalidAction("Deploy", "NotEnoughBuildPoints", null);
    }
    var dCost = b.<field9>("DecoPointsCost", null, null);
    // getAttribute@17130
    // getAttribute@17130
    if (false) {
      return InvalidAction("Deploy", "NotEnoughDecoPoints", null);
    }
    // hasBuildingFlag@6659
    if (b.hasBuildingFlag(14)) {
      // get_owner@17122
      if (sbase.get_owner().singlePlayer != null) {
        return InvalidAction("GenericMessage", "OperationFailed", null);
      }
    }
    // hasBuildingFlag@6659
    if (b.hasBuildingFlag(15)) {
      // get_owner@17122
      if (sbase.get_owner().ownedBases == null) {
      }
      while (sbase.get_owner().ownedBases.array.length > 0) {
        reg19++;
        if (sbase.get_owner().ownedBases.array.length <= 0) {
          var sb2 = null;
        }
        sb2 = sbase.get_owner().ownedBases.array.array[0];
        if (sb2.buildings == null) {
        }
        while (sb2.buildings.array.length > 0) {
          reg20++;
          if (sb2.buildings.array.length <= 0) {
            var be = null;
          }
          be = sb2.buildings.array.array[0];
          // getKind@6667
          if (be.inf.id == b.getKind()) {
            return InvalidAction("GenericMessage", "OperationFailed", null);
          }
        }
      }
    }
    // fromPrefab@11752
    var setup = fromPrefab(res);
    if (setup.collider == null) {
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("Missing "Collide" for " + string(setup.prefab))
    }
    // hasBuildingFlag@6659
    if (!b.hasBuildingFlag(4)) {
      // getFoundationsGridRect@17286
      var gridRect = getFoundationsGridRect(setup, sysPos, inf.rotation, sbase);
      // closure capture
      <construct0>().0 = inf;
      // closure capture
      <construct0>().1 = sbase;
      // closure : <none>@41906
      var hasFunds = (x: other, y: Int, _: Int) -> {
        if (x.0.foundations != null) {
          while (x.0.foundations.length > 0) {
            if (x.0.foundations.length <= 0) {
              var f = null;
            }
            f = x.0.foundations.array[0];
            0++;
            if (f.lat == y) {
              if (f.lon == reg2) {
                return true;
              }
            }
          }
        }
        if (x.1.buildings == null) {
        }
        while (x.1.buildings.array.length > 0) {
          reg6++;
          if (x.1.buildings.array.length <= 0) {
            var b = null;
          }
          b = x.1.buildings.array.array[0];
          if (b.fnds != null) {
            while (b.fnds.length > 0) {
              if (b.fnds.length <= 0) {
                f = null;
              }
              f = b.fnds.array[0];
              0++;
              if (f.lat == y) {
                if (f.lon == reg2) {
                  return true;
                }
              }
            }
          }
        }
        return false;
      };
      while (gridRect.minX + gridRect.sizeX > gridRect.minX) {
        i = gridRect.minX;
        i++;
        while (gridRect.minY + gridRect.sizeY > gridRect.minY) {
          var j = gridRect.minY;
          j++;
          if (!hasFunds(i, j)) {
            return InvalidAction("Deploy", "OutsideFoundation", null);
          }
        }
      }
    }
    // positionToGrid@17283
    var pGrid = positionToGrid(sysPos, sbase);
    // getOBBInGrid@16949
    var obb1 = getOBBInGrid(setup, pGrid, inf.rotation, -0.1, null);
    var obb2 = null;
    var spaceBetween = $Const.BuildingMinSpaceBetween;
    if (sbase.buildings == null) {
    }
    while (sbase.buildings.array.length > 0) {
      reg19++;
      if (sbase.buildings.array.length <= 0) {
        b = null;
      }
      b = sbase.buildings.array.array[0];
      if (b.inf.props.building != null) {
        if (b.inf.props.building.flags && 1 << 10 != 0) {
        }
      }
      if (null) {
        continue;
      }
      if (b == movedBuilding) {
        continue;
      }
      // positionToGrid@17283
      var bp2d = positionToGrid(new h3d.VectorImpl@664(b.x, b.y, b.z), sbase);
      if (b.setup == null) {
        // initPrefab@5375
      }
      // getOBBInGrid@16949
      obb2 = getOBBInGrid(b.setup, bp2d, b.rotation, spaceBetween, obb2);
      // collideOrientedBounds@16954
      if (obb1.collideOrientedBounds(obb2)) {
        return InvalidAction("Deploy", "TooCloseBuilding", null);
      }
    }
    return null;
  }

  function moveBuilding__impl(inf: ent.b.BaseBuilding, _: other): other {
    // getPlayer@5073
    var p = this.getPlayer();
    if (building.inf.id == null) {
    } else {
      // getCache@17608
    }
    // checkDeployBuilding@16919
    var error = checkDeployBuilding(this, p, getCache(building.inf.id), inf, building);
    if (error != null) {
      // notifyError@6920
      p.notifyError(error);
      return [unknown enum variant];
    }
    if (inf.foundations != null) {
      // alloc_array@333
      // <none>@334
      // set_fnds@5787
      while (inf.foundations.length > 0) {
        if (inf.foundations.length <= 0) {
          var f = null;
        }
        f = inf.foundations.array[0];
        0++;
        // push@64
      }
    }
    building.<field107>(inf);
    // dismantleConnectors@5771
    var items = building.dismantleConnectors(p, inf.toDisconnect);
    // onMoved@5791
    building.onMoved();
    return Success(items);
  }

  function deployBuilding__impl(inf: st.ItemBase, __return: other, _: Function) {
    // getPlayer@5073
    var p = this.getPlayer();
    // checkDeployBuilding@16919
    var error = checkDeployBuilding(this, p, b, inf, null);
    if (error != null) {
      // notifyError@6920
      p.notifyError(error);
      __return(null);
      return;
    }
    // hasTag@6651
    if (b.hasTag("MainBaseBuilding")) {
      var corpo = p.selfCorpo;
      if (inf.forCorpo) {
        corpo = p.nameRef.corpo;
        if (corpo != null) {
          // hasRight@6717
        }
        if (!hasRight(corpo, p, "CorpoCanManageBases", null, null)) {
          __return(null);
          return;
        }
      }
      // closure capture
      <construct0>().0 = b;
      // closure capture
      <construct0>().1 = inf;
      // closure capture
      <construct0>().2 = __return;
      // closure capture
      <construct0>().3 = p;
      // closure capture
      <construct0>().4 = corpo;
      // closure capture
      <construct0>().5 = this;
      // closure : <none>@41907
      // transaction@5082
      corpo.transaction((_: other) -> {
        // checkBaseCount@16917
        if (reg0.5.checkBaseCount(reg0.3, reg0.4) != null) {
          reg0.2(null);
          return;
        }
        var pos = new h3d.VectorImpl@664(reg0.1.planet.x + reg0.1.pos.dist * [missing expr] * [missing expr], reg0.1.planet.y + reg0.1.pos.dist * [missing expr] * [missing expr], reg0.1.planet.z + reg0.1.pos.dist * [missing expr]);
        var spaceBase = new ent.SpaceBase@3507(reg0.1.planet, reg0.4, reg0.1.rotation);
        // setPosition@5423
        spaceBase.setPosition(pos);
        reg0.1.rotation = 0;
        // push@64
        if (reg0.1.planet.spaceBases.obj != null) {
        }
        // broadcastSync@5035
        reg0.1.planet.broadcastSync();
        // createBuilding@16922
        var b = createBuilding(reg0.5, spaceBase, reg0.3, reg0.0, reg0.1, null);
        if (b != null) {
          // fillExploitableDeposits@17193
          spaceBase.fillExploitableDeposits();
        }
        reg0.2(b);
      }, null);
      return;
    }
    // findNearestSpaceBaseOfPos@7222
    var sbase = inf.planet.findNearestSpaceBaseOfPos(new h3d.VectorImpl@664(inf.planet.x + inf.pos.dist * [missing expr] * [missing expr], inf.planet.y + inf.pos.dist * [missing expr] * [missing expr], inf.planet.z + inf.pos.dist * [missing expr]), null);
    if (sbase == null) {
      __return(null);
      return;
    }
    // createBuilding@16922
    __return(createBuilding(this, sbase, p, b, inf, null));
  }

  function createBuilding(p: ent.SpaceBase, b: st.Player, inf: st.ItemBase, force: other, _: other): ent.b.BaseBuilding {
    force = if (force == null) {
      false;
    } else {
      force;
    };
    // storageBypass@20237
    if (!storageBypass(p)) {
      // getKind@6667
      // getRecipe@20637
      var craft = getRecipe(b.getKind(), null, null);
      // getInputItems@20634
      var items = getInputItems(craft);
      if (p.storage == null) {
      } else {
        if (p.storage. == null) {
          p.storage. = p.storage;
        }
      }
      // consumeAll@23667
      if (!consumeAll(p.storage, items)) {
        if (!force) {
          return null;
        }
      }
    }
    // create@5699
    var building = create(base, b, null, null);
    if (inf.foundations != null) {
      // alloc_array@333
      // <none>@334
      // set_fnds@5787
      while (inf.foundations.length > 0) {
        if (inf.foundations.length <= 0) {
          var f = null;
        }
        f = inf.foundations.array[0];
        0++;
        // push@64
      }
    }
    building.<field107>(inf);
    // addBuilding@17162
    base.addBuilding(building);
    // event@6967
    p.event(DeployBuilding(building));
    return building;
  }

  function checkHasItem(it: st.Player, _: st.ItemAmount): other {
    // storageBypass@20237
    if (!storageBypass(p)) {
      if (p.storage == null) {
      } else {
        if (p.storage. == null) {
          p.storage. = p.storage;
        }
      }
      // contains@27573
      if (!contains(p.storage, it.it, it.count)) {
        // formatItem@20770
        return InvalidAction("GenericMessage", "NotEnoughItem", {item: formatItem(it.it)});
      }
    }
    return null;
  }

  function checkDeployConnector(to: ent.b.BaseBuilding, connector: ent.b.BaseBuilding, _: st.ItemBase): other {
    if (connector == null) {
      return InvalidAction("GenericMessage", "OperationFailed", null);
    }
    if (from != null) {
    }
    if (!from.<field120>()) {
      return InvalidAction("GenericMessage", "OperationFailed", null);
    }
    if (to != null) {
    }
    if (!to.<field120>()) {
      return InvalidAction("GenericMessage", "OperationFailed", null);
    }
    // getAttribute@5722
    // getAttribute@5722
    if (from.connectorsAmount == 1) {
      return InvalidAction("BaseBuilding", "MaxConnectorAmount", null);
    }
    // getAttribute@5722
    // getAttribute@5722
    if (to.connectorsAmount == 1) {
      return InvalidAction("BaseBuilding", "MaxConnectorAmount", null);
    }
    // check@14
    if (ent.$SpaceBase.check(from.parentState)) {
    }
    // check@14
    if (ent.$SpaceBase.check(to.parentState)) {
    }
    if (null != null) {
      return InvalidAction("GenericMessage", "OperationFailed", null);
    }
    var maxValidRange = $Const.ConnectorMaxRange;
    // isConnected@5758
    if (from.isConnected(to)) {
      return InvalidAction("GenericMessage", "OperationFailed", null);
    }
    // rawDistance@5420
    return InvalidAction("BaseBuilding", "ConnectorOutOfRange", null);
    return null;
  }

  function deployConnector__impl(to: ent.b.BaseBuilding, connector: ent.b.BaseBuilding, _: st.ItemBase): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    // checkDeployConnector@16924
    var error = this.checkDeployConnector(from, to, connector);
    if (error != null) {
      // notifyError@6920
      p.notifyError(error);
      return false;
    }
    // getKind@6667
    // getRecipe@20637
    var craft = getRecipe(connector.getKind(), null, null);
    // getInputItems@20634
    var wire = if (getInputItems(craft).length <= 0) {
      null;
    } else {
      getInputItems(craft).array[0];
    };
    // checkHasItem@16923
    error = this.checkHasItem(p, wire);
    if (error != null) {
      // notifyError@6920
      p.notifyError(error);
      return false;
    }
    // doConnect@16926
    this.doConnect(from, to, connector);
    // storageBypass@20237
    if (!storageBypass(p)) {
      // consume@7145
      p.storage.consume(wire.it, wire.count);
    }
    return true;
  }

  function doConnect(to: ent.b.BaseBuilding, connector: ent.b.BaseBuilding, _: st.ItemBase) {
    var prevCanWorkStates = new haxe.ds.ObjectMap@347();
    if (from.network != null) {
    }
    if (null != null) {
    } else {
      // alloc_array@333
      // <none>@334
    }
    while (<none>(alloc_array([missing expr], 0)).length > 0) {
      if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        var b = null;
      }
      b = <none>(alloc_array([missing expr], 0)).array[0];
      0++;
      // set@2567
      prevCanWorkStates.set(b, b.<field117>());
    }
    var c = new ent.b.Connector@1378(from, to, connector);
    // check@14
    if (ent.$SpaceBase.check(from.parentState)) {
    }
    // addConnector@17161
    null.addConnector(c);
    if (from.network != null) {
    }
    if (null != null) {
    } else {
      // alloc_array@333
      // <none>@334
    }
    while (<none>(alloc_array([missing expr], 0)).length > 0) {
      if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        b = null;
      }
      b = <none>(alloc_array([missing expr], 0)).array[0];
      0++;
      // get@2568
      if (!prevCanWorkStates.get(b)) {
        if (b.<field117>()) {
          if (b.enabled) {
            // setEnabled@5730
            b.setEnabled(false);
            // setEnabled@5730
            b.setEnabled(true);
          }
        }
      }
    }
  }

  function checkAddDroneRoute(to: ent.b.BaseBuilding, item: ent.b.BaseBuilding, _: st.ItemBase): other {
    if (from != null) {
      if (to != null) {
      }
    }
    if (item == null) {
      return InvalidAction("GenericMessage", "OperationFailed", null);
    }
    // getPlayer@5073
    var p = this.getPlayer();
    // allowConfig@5712
    if (from.allowConfig(p)) {
      // allowConfig@5712
    }
    if (!to.allowConfig(p)) {
      return InvalidAction("DroneRouteSetup", "InvalidTarget", null);
    }
    // check@14
    if (ent.$SpaceBase.check(from.parentState)) {
    }
    // check@14
    if (ent.$SpaceBase.check(to.parentState)) {
    }
    if (null != null) {
      return InvalidAction("DroneRouteSetup", "InvalidTarget", null);
    }
    // check@14
    if (ent.$SpaceBase.check(from.parentState)) {
    }
    // get_owner@17122
    // check@14
    if (ent.$SpaceBase.check(to.parentState)) {
    }
    // get_owner@17122
    if (null.get_owner() != null.get_owner()) {
      return InvalidAction("DroneRouteSetup", "InvalidTarget", null);
    }
    // canConsume@5658
    if (!canConsume(from, item, 0, null, true)) {
      // formatItem@20770
      return InvalidAction("DroneRouteSetup", "ItemNotProduced", {item: formatItem(item)});
    }
    // canStore@5660
    if (!canStore(to, item, 0, null, true)) {
      // formatItem@20770
      return InvalidAction("DroneRouteSetup", "ItemNotReceived", {item: formatItem(item)});
    }
    // check@14
    if (ent.$SpaceBase.check(from.parentState)) {
    }
    var ds = null.droneSystem;
    // getRoutes@17501
    if (ds.getRoutes(from, to, item).length > 0) {
      return InvalidAction("DroneRouteSetup", "RouteAlreadyExists", null);
    }
    // getAttribute@5722
    var fromRouteCount = from.getAttribute("DroneRouteCount");
    // getRoutes@17501
    var enter = ds.getRoutes(null, from, null).length;
    // getRoutes@17501
    var exit = ds.getRoutes(from, null, null).length;
    return InvalidAction("DroneRouteSetup", "MaxOutputRoutesExceeded", null);
    // getRoutes@17501
    if (ds.getRoutes(from, null, item).length > 0) {
      return InvalidAction("DroneRouteSetup", "MaxOutputRoutesExceeded", null);
    }
    // getAttribute@5722
    var toRouteCount = to.getAttribute("DroneRouteCount");
    // getRoutes@17501
    enter = ds.getRoutes(null, to, null).length;
    // getRoutes@17501
    exit = ds.getRoutes(to, null, null).length;
    return InvalidAction("DroneRouteSetup", "MaxInputRoutesExceeded", null);
    // getRoutes@17501
    if (ds.getRoutes(null, to, item).length > 0) {
      return InvalidAction("DroneRouteSetup", "MaxInputRoutesExceeded", null);
    }
    return null;
  }

  function addDroneRoute__impl(to: ent.b.BaseBuilding, item: ent.b.BaseBuilding, _: st.ItemBase): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    // checkAddDroneRoute@16927
    var error = this.checkAddDroneRoute(from, to, item);
    if (error != null) {
      // notifyError@6920
      p.notifyError(error);
      return false;
    }
    // toItem@22681
    if (toItem("Drone0") == null) {
    }
    // checkHasItem@16923
    error = this.checkHasItem(p, new st.ItemAmount@2912(null, 1));
    if (error != null) {
      // notifyError@6920
      p.notifyError(error);
      return false;
    }
    // check@14
    if (ent.$SpaceBase.check(from.parentState)) {
    }
    // addRoute@17522
    null.droneSystem.addRoute(from, to, item);
    // storageBypass@20237
    if (!storageBypass(p)) {
      // consume@7145
      p.storage.consume(new st.ItemAmount@2912(null, 1).it, new st.ItemAmount@2912(null, 1).count);
    }
    // notify@6924
    notify(p, "DroneRouteSetup", "RouteCreated", null, null);
    // event@6967
    p.event(SpecialAction([unknown enum variant]));
    return true;
  }

  function removeDroneRoute__impl(to: ent.b.BaseBuilding, item: ent.b.BaseBuilding, _: st.ItemBase): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    if (from != null) {
      if (to != null) {
      }
    }
    if (item == null) {
      // notifyError@6920
      p.notifyError(InvalidAction("GenericMessage", "OperationFailed", null));
      return false;
    }
    // allowConfig@5712
    if (from.allowConfig(p)) {
      // allowConfig@5712
    }
    if (!to.allowConfig(p)) {
      // notifyError@6920
      p.notifyError(InvalidAction("DroneRouteSetup", "InvalidTarget", null));
      return false;
    }
    // check@14
    if (ent.$SpaceBase.check(from.parentState)) {
    }
    // getRoutes@17501
    var routes = null.droneSystem.getRoutes(from, to, item);
    if (routes.length != 1) {
      // notifyError@6920
      p.notifyError(InvalidAction("GenericMessage", "OperationFailed", null));
      return false;
    }
    // check@14
    if (ent.$SpaceBase.check(from.parentState)) {
    }
    // removeRoute@17523
    null.droneSystem.removeRoute(from, to, item);
    // storageBypass@20237
    if (!storageBypass(p)) {
      // toItem@22681
      if (toItem("Drone0") == null) {
      } else {
        // getCache@17608
      }
      // store@7144
      p.storage.store(getCache(toItem("Drone0")), 1);
    }
    return true;
  }

  function removeAllDroneRoutesTransferringTo__impl(_: ent.b.BaseBuilding): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    if (b == null) {
      if (p != null) {
        // notifyError@6920
        p.notifyError(InvalidAction("GenericMessage", "OperationFailed", null));
      }
      return false;
    }
    // check@14
    if (ent.$SpaceBase.check(b.parentState)) {
    }
    var routes = if (null.droneSystem != null) {
      // removeRoutes@17500
      null.droneSystem.removeRoutes(b);
    } else {
      null;
    };
    if (p != null) {
      // storageBypass@20237
      if (!storageBypass(p)) {
        // toItem@22681
        if (toItem("Drone0") == null) {
        } else {
          // getCache@17608
        }
        // store@7144
        p.storage.store(getCache(toItem("Drone0")), routes.length);
      }
    }
    return true;
  }

  function dismantle__impl(__return: ent.b.BaseBuilding, _: Function) {
    // getPlayer@5073
    var p = this.getPlayer();
    if (b != null) {
    }
    if (b.<field123>(p) != null) {
      __return(null);
      return;
    }
    // closure capture
    <construct0>().0 = b;
    // closure capture
    <construct0>().1 = __return;
    // closure capture
    <construct0>().2 = p;
    // closure : <none>@41908
    b.<field125>(p, (items: other, _: hl.types.ArrayObj) -> {
      // check@14
      if (ent.$SpaceBase.check(items.0.parentState)) {
      }
      if (null != null) {
      }
      if (null != null) {
      }
      if (null == 0) {
        // check@14
        if (ent.$SpaceBase.check(items.0.parentState)) {
        }
        // remove@5078
        null.remove();
        // event@6967
        items.2.event(SpecialAction([unknown enum variant]));
      } else {
        // event@6967
        items.2.event(SpecialAction([unknown enum variant]));
      }
      items.1(reg1);
    });
  }

  function adminDupBases__impl(__return: Int, _: Function) {
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = count;
    0++;
    // allocI32@53
    count = allocI32(alloc_bytes(4), 1);
    // checkAdminAccess@5069
    reg9.checkAdminAccess();
    // getPlayer@5073
    var player = reg9.getPlayer();
    var planet = if (player.currentShip != null) {
      player.currentShip.planet;
    } else {
      // getCurrentPlanet@10092
      player.persona.getCurrentPlanet();
    };
    if (planet == null) {
      __return(false);
      return;
    }
    var rootBase = null;
    if (player.selfCorpo.ownedBases == null) {
    }
    while (player.selfCorpo.ownedBases.array.length > 0) {
      reg6++;
      if (player.selfCorpo.ownedBases.array.length <= 0) {
        var b = null;
      }
      b = player.selfCorpo.ownedBases.array.array[0];
      if (b.planet == planet) {
        rootBase = b;
        break;
      }
    }
    if (rootBase == null) {
      __return(false);
      return;
    }
    // closure capture
    <construct0>().0 = count;
    // closure capture
    <construct0>().1 = __return;
    // closure capture
    <construct0>().2 = player;
    // closure capture
    <construct0>().3 = planet;
    // closure capture
    <construct0>().4 = rootBase;
    // closure capture
    <construct0>().5 = this;
    // closure : <none>@41909
    // transaction@5082
    player.selfCorpo.transaction((_: other) -> {
      // get_mainBuilding@17123
      // getOrbitCoordinates@5495
      var h = reg0.3.getOrbitCoordinates(reg0.4.get_mainBuilding()).alt;
      while (reg0.0.bytes[0 << 2] > 0) {
        if (reg0.0.length <= 0) {
        }
        while ([no condition]) {
          if (null != null) {
            null.seed = 36969 * null.seed && 65535 + null.seed >> 16;
            null.seed2 = 18000 * null.seed2 && 65535 + null.seed2 >> 16;
          }
          // srand@20919
          // math_acos@16705
          if (null != null) {
            null.seed = 36969 * null.seed && 65535 + null.seed >> 16;
            null.seed2 = 18000 * null.seed2 && 65535 + null.seed2 >> 16;
            var p.lon = null.seed << 16 + null.seed2 && 1073741823 % 10007 / 10007 * 2 - 1 * 3.141592653589793;
          }
          // srand@20919
          p.lon = srand(3.141592653589793);
          var p.lat = math_acos(srand(null));
          // getLightDotFromPos@7224
          var light = reg0.3.getLightDotFromPos(p.lat, p.lon);
        }
        var pos = new h3d.VectorImpl@664(reg0.3.x + h * [missing expr] * [missing expr], reg0.3.y + h * [missing expr] * [missing expr], reg0.3.z + h * [missing expr]);
        var minD = 1000000000;
        if (reg0.3.spaceBases == null) {
        }
        while (reg0.3.spaceBases.array.length > 0) {
          reg9++;
          if (reg0.3.spaceBases.array.length <= 0) {
            var b = null;
          }
          b = reg0.3.spaceBases.array.array[0];
          // math_sqrt@15808
          var d = math_sqrt(pos.x - b.x * pos.x - b.x + pos.y - b.y * pos.y - b.y + pos.z - b.z * pos.z - b.z);
          minD = d;
        }
        continue;
        var base = new ent.SpaceBase@3507(reg0.3, reg0.2.selfCorpo, 0);
        // setPosition@5423
        base.setPosition(pos);
        // push@64
        if (reg0.3.spaceBases.obj != null) {
        }
        var offset.x = pos.x - reg0.4.x;
        var offset.y = pos.y - reg0.4.y;
        var offset.z = pos.z - reg0.4.z;
        var target = new haxe.ds.ObjectMap@347();
        if (reg0.4.buildings == null) {
        }
        while (reg0.4.buildings.array.length > 0) {
          reg9++;
          if (reg0.4.buildings.array.length <= 0) {
            b = null;
          }
          b = reg0.4.buildings.array.array[0];
          if (b.inf.id == null) {
          }
          // getCache@17608
          // getOrbitCoordinatesFromPos@5497
          var p = reg0.3.getOrbitCoordinatesFromPos(new h3d.VectorImpl@664(b.x + offset.x, b.y + offset.y, b.z + offset.z));
          if (b.fnds == null) {
            // alloc_array@333
            // <none>@334
            break;
          }
          // alloc_array@333
          // <none>@334
          while (b.fnds.length > 0) {
            if (b.fnds.length <= 0) {
              var f = null;
            }
            f = b.fnds.array[0];
            0++;
            // push@64
          }
          new dynobj@10325()["pos"] = {dist: p.alt, lat: p.lat, lon: p.lon};
          new dynobj@10325()["planet"] = reg0.3;
          new dynobj@10325()["rotation"] = b.rotation;
          new dynobj@10325()["foundations"] = <none>(alloc_array([missing expr], 0));
          new dynobj@10325()["forCorpo"] = false;
          new dynobj@10325()["light"] = 0;
          // createBuilding@16922
          var b2 = createBuilding(reg0.5, base, reg0.2, getCache(b.inf.id), new dynobj@10325(), true);
          // check@14
          if (ent.b.$Extractor.check(b)) {
            var e = b;
          }
          e = null;
          if (e != null) {
            // check@14
            if (ent.b.$Extractor.check(b2)) {
              var e2 = b2;
            }
            e2 = null;
            // set_resourceKind@23145
          }
          // check@14
          if (ent.b.$Factory.check(b)) {
            f = b;
          }
          f = null;
          if (f != null) {
            // check@14
            if (ent.b.$Factory.check(b2)) {
              var f2 = b2;
            }
            f2 = null;
            // set_currentCraft@21495
          }
          // set@2567
          target.set(b, b2);
        }
        if (reg0.4.connectors == null) {
        }
        while (reg0.4.connectors.array.length > 0) {
          reg9++;
          if (reg0.4.connectors.array.length <= 0) {
            var c = null;
          }
          c = reg0.4.connectors.array.array[0];
          // get@2568
          var from = target.get(c.from);
          // get@2568
          var to = target.get(c.to);
          // doConnect@16926
          reg0.5.doConnect(from, to, c.item);
        }
        if (reg0.4.droneSystem.routes == null) {
        }
        while (reg0.4.droneSystem.routes.array.length > 0) {
          reg9++;
          if (reg0.4.droneSystem.routes.array.length <= 0) {
            c = null;
          }
          c = reg0.4.droneSystem.routes.array.array[0];
          // get@2568
          // get@2568
          // addRoute@17522
          base.droneSystem.addRoute(target.get(c.from), target.get(c.to), c.item);
        }
        if (reg0.0.length <= 0) {
          // __expand@332
          reg0.0.__expand(0);
        }
        reg0.0.bytes[0 << 2]--;
        reg0.0.bytes[0 << 2] = reg0.0.bytes[0 << 2];
      }
      reg0.1(true);
    }, null);
  }

  function getCLID(): Int {
    return st.service.$Deploy.__clid;
  }

  function moveBuilding(inf: ent.b.BaseBuilding, onResult: other, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 1, this.__host.self.ownerObject)) {
        // networkGetName@16948
        var fieldName = this.networkGetName(1, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 1);
      // closure : <none>@41910
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, onResult.<none>.<none>)) {
          continue;
        }
        if (building == null) {
        }
        if (building. == null) {
          building. = building;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(building);
        if (reg29 == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
          break;
        }
        if (reg29.foundations != null) {
        }
        if (reg29.planet != null) {
        }
        if (reg29.pos != null) {
        }
        if (reg29.resId != null) {
        }
        if (reg29.toDisconnect != null) {
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(0 || 1 || 2 || 4 || 8 || 16 + 1);
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(reg29.forCorpo);
        if (0 || 1 || 2 || 4 || 8 || 16 && 1 != 0) {
          if (reg29.foundations == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
            break;
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(reg29.foundations.length + 1);
          while (reg29.foundations.length > 0) {
            if (reg29.foundations.length <= 0) {
            }
            0++;
            if (reg29.foundations.array[0] == null) {
              // addByte@5118
              this.__host.clients.array[0].ctx.addByte(0);
            }
            // addInt@5121
            this.__host.clients.array[0].ctx.addInt(0 + 1);
            // addFloat@5124
            this.__host.clients.array[0].ctx.addFloat(reg29.foundations.array[0].dheight);
            // addInt@5121
            this.__host.clients.array[0].ctx.addInt(reg29.foundations.array[0].lat);
            // addInt@5121
            this.__host.clients.array[0].ctx.addInt(reg29.foundations.array[0].lon);
          }
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(inf.light);
        if (0 || 1 || 2 || 4 || 8 || 16 && 2 != 0) {
          if (inf.planet == null) {
          }
          if (inf.planet. == null) {
            inf.planet. = inf.planet;
          }
          // addKnownRef@5305
          this.__host.clients.array[0].ctx.addKnownRef(inf.planet);
        }
        if (0 || 1 || 2 || 4 || 8 || 16 && 4 != 0) {
          if (inf.pos == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(0 + 1);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(inf.pos.dist);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(inf.pos.lat);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(inf.pos.lon);
        }
        if (0 || 1 || 2 || 4 || 8 || 16 && 8 != 0) {
          if (inf.resId == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(1);
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(inf.resId);
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(inf.rotation);
        if (0 || 1 || 2 || 4 || 8 || 16 && 16 != 0) {
          if (inf.toDisconnect == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
            break;
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(inf.toDisconnect.length + 1);
          while (inf.toDisconnect.length > 0) {
            if (inf.toDisconnect.length <= 0) {
            }
            0++;
            if (inf.toDisconnect.array[0] == null) {
            }
            if (inf.toDisconnect.array[0]. == null) {
              inf.toDisconnect.array[0]. = inf.toDisconnect.array[0];
            }
            // addKnownRef@5305
            this.__host.clients.array[0].ctx.addKnownRef(inf.toDisconnect.array[0]);
          }
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, onResult.<none>.<none>));
      }
      return;
    }
    // moveBuilding__impl@16920
    var _v = this.moveBuilding__impl(building, reg29);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function deployBuilding(inf: st.ItemBase, onResult: other, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 2, this.__host.self.ownerObject)) {
        // networkGetName@16948
        var fieldName = this.networkGetName(2, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 2);
      // closure : <none>@41911
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, onResult.<none>.<none>)) {
          continue;
        }
        if (b == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        if (reg34 == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
          break;
        }
        if (reg34.foundations != null) {
        }
        if (reg34.planet != null) {
        }
        if (reg34.pos != null) {
        }
        if (reg34.resId != null) {
        }
        if (reg34.toDisconnect != null) {
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(0 || 1 || 2 || 4 || 8 || 16 + 1);
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(reg34.forCorpo);
        if (0 || 1 || 2 || 4 || 8 || 16 && 1 != 0) {
          if (reg34.foundations == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
            break;
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(reg34.foundations.length + 1);
          while (reg34.foundations.length > 0) {
            if (reg34.foundations.length <= 0) {
            }
            0++;
            if (reg34.foundations.array[0] == null) {
              // addByte@5118
              this.__host.clients.array[0].ctx.addByte(0);
            }
            // addInt@5121
            this.__host.clients.array[0].ctx.addInt(0 + 1);
            // addFloat@5124
            this.__host.clients.array[0].ctx.addFloat(reg34.foundations.array[0].dheight);
            // addInt@5121
            this.__host.clients.array[0].ctx.addInt(reg34.foundations.array[0].lat);
            // addInt@5121
            this.__host.clients.array[0].ctx.addInt(reg34.foundations.array[0].lon);
          }
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(inf.light);
        if (0 || 1 || 2 || 4 || 8 || 16 && 2 != 0) {
          if (inf.planet == null) {
          }
          if (inf.planet. == null) {
            inf.planet. = inf.planet;
          }
          // addKnownRef@5305
          this.__host.clients.array[0].ctx.addKnownRef(inf.planet);
        }
        if (0 || 1 || 2 || 4 || 8 || 16 && 4 != 0) {
          if (inf.pos == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(0 + 1);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(inf.pos.dist);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(inf.pos.lat);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(inf.pos.lon);
        }
        if (0 || 1 || 2 || 4 || 8 || 16 && 8 != 0) {
          if (inf.resId == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(1);
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(inf.resId);
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(inf.rotation);
        if (0 || 1 || 2 || 4 || 8 || 16 && 16 != 0) {
          if (inf.toDisconnect == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
            break;
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(inf.toDisconnect.length + 1);
          while (inf.toDisconnect.length > 0) {
            if (inf.toDisconnect.length <= 0) {
            }
            0++;
            if (inf.toDisconnect.array[0] == null) {
            }
            if (inf.toDisconnect.array[0]. == null) {
              inf.toDisconnect.array[0]. = inf.toDisconnect.array[0];
            }
            // addKnownRef@5305
            this.__host.clients.array[0].ctx.addKnownRef(inf.toDisconnect.array[0]);
          }
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41912
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: ent.b.BaseBuilding) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // deployBuilding__impl@16921
    this.deployBuilding__impl(b, reg34, onResult.array[0]);
  }

  function deployConnector(to: ent.b.BaseBuilding, connector: ent.b.BaseBuilding, onResult: st.ItemBase, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 3, this.__host.self.ownerObject)) {
        // networkGetName@16948
        var fieldName = this.networkGetName(3, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 3);
      // closure : <none>@41913
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, onResult.<none>.<none>)) {
          continue;
        }
        if (from == null) {
        }
        if (from. == null) {
          from. = from;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(from);
        if (to == null) {
        }
        if (to. == null) {
          to. = to;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(to);
        if (connector == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, onResult.<none>.<none>));
      }
      return;
    }
    // deployConnector__impl@16925
    var _v = this.deployConnector__impl(from, to, connector);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function addDroneRoute(to: ent.b.BaseBuilding, item: ent.b.BaseBuilding, onResult: st.ItemBase, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 4, this.__host.self.ownerObject)) {
        // networkGetName@16948
        var fieldName = this.networkGetName(4, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 4);
      // closure : <none>@41914
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, onResult.<none>.<none>)) {
          continue;
        }
        if (from == null) {
        }
        if (from. == null) {
          from. = from;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(from);
        if (to == null) {
        }
        if (to. == null) {
          to. = to;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(to);
        if (item == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, onResult.<none>.<none>));
      }
      return;
    }
    // addDroneRoute__impl@16928
    var _v = this.addDroneRoute__impl(from, to, item);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function removeDroneRoute(to: ent.b.BaseBuilding, item: ent.b.BaseBuilding, onResult: st.ItemBase, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 5, this.__host.self.ownerObject)) {
        // networkGetName@16948
        var fieldName = this.networkGetName(5, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 5);
      // closure : <none>@41915
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 5, onResult.<none>.<none>)) {
          continue;
        }
        if (from == null) {
        }
        if (from. == null) {
          from. = from;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(from);
        if (to == null) {
        }
        if (to. == null) {
          to. = to;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(to);
        if (item == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 5, onResult.<none>.<none>));
      }
      return;
    }
    // removeDroneRoute__impl@16929
    var _v = this.removeDroneRoute__impl(from, to, item);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function removeAllDroneRoutesTransferringTo(onResult: ent.b.BaseBuilding, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 6, this.__host.self.ownerObject)) {
        // networkGetName@16948
        var fieldName = this.networkGetName(6, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 6);
      // closure : <none>@41916
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, onResult.<none>.<none>)) {
          continue;
        }
        if (b == null) {
        }
        if (b. == null) {
          b. = b;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(b);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, onResult.<none>.<none>));
      }
      return;
    }
    // removeAllDroneRoutesTransferringTo__impl@16930
    var _v = this.removeAllDroneRoutesTransferringTo__impl(b);
    if (onResult != null) {
    }
  }

  function dismantle(onResult: ent.b.BaseBuilding, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 7, this.__host.self.ownerObject)) {
        // networkGetName@16948
        var fieldName = this.networkGetName(7, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 7);
      // closure : <none>@41917
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, onResult.<none>.<none>)) {
          continue;
        }
        if (b == null) {
        }
        if (b. == null) {
          b. = b;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(b);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41918
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: hl.types.ArrayObj) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // dismantle__impl@16931
    this.dismantle__impl(b, onResult.array[0]);
  }

  function adminDupBases(onResult: Int, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 8, this.__host.self.ownerObject)) {
        // networkGetName@16948
        var fieldName = this.networkGetName(8, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 8);
      // closure : <none>@41919
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, onResult.<none>.<none>)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(count);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41920
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // adminDupBases__impl@16932
    this.adminDupBases__impl(count, onResult.array[0]);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@12871
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@12872
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@12873
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@12874
    this.markReferences(mark, from);
    if (from == null) {
    }
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (1 > __id) {
      // networkRPC@5103
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    switch (__id) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Unknown RPC identifier " + __id)
        var building = null;
        var inf = null;
        // getRef@5162
        building = __ctx.getRef(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid);
        // getInt@5133
        var fbits = __ctx.getInt();
        inf = if (fbits == 0) {
          null;
        } else {
          fbits--;
          var toDisconnect_ = null;
          var resId_ = null;
          var pos_ = null;
          var planet_ = null;
          var foundations_ = null;
          reg19++;
          __ctx.inPos = reg19;
          // get@351
          var forCorpo_ = if (__ctx.input.get(__ctx.inPos) != 0) {
            true;
          } else {
            false;
          };
          if (fbits && 1 != 0) {
            // getInt@5133
            if (__ctx.getInt() == 0) {
            } else {
              __ctx.getInt()--;
              // alloc_array@333
              // <none>@334
              while (__ctx.getInt() > 0) {
                reg32++;
                // getInt@5133
                if (__ctx.getInt() == 0) {
                  var e1 = null;
                }
                __ctx.getInt()--;
                // getFloat@358
                __ctx.inPos = __ctx.inPos + 4;
                // getInt@5133
                // getInt@5133
                e1 = {dheight: __ctx.input.getFloat(__ctx.inPos), lat: __ctx.getInt(), lon: __ctx.getInt()};
                if (<none>(alloc_array([missing expr], 0)).length <= 0) {
                  // __expand@84
                  <none>(alloc_array([missing expr], 0)).__expand(0);
                }
                <none>(alloc_array([missing expr], 0)).array[0] = e1;
              }
            }
            foundations_ = <none>(alloc_array([missing expr], 0));
          }
          // getFloat@358
          __ctx.inPos = __ctx.inPos + 4;
          var light_ = __ctx.input.getFloat(__ctx.inPos);
          if (fbits && 2 != 0) {
            // getRef@5162
            planet_ = __ctx.getRef(ent.$Planet, ent.$Planet.__clid);
          }
          if (fbits && 4 != 0) {
            // getInt@5133
            fbits = __ctx.getInt();
            pos_ = if (fbits == 0) {
              null;
            } else {
              fbits--;
              // getFloat@358
              var dist_ = __ctx.input.getFloat(__ctx.inPos);
              __ctx.inPos = __ctx.inPos + 4;
              // getFloat@358
              var lat_ = __ctx.input.getFloat(__ctx.inPos);
              __ctx.inPos = __ctx.inPos + 4;
              // getFloat@358
              var lon_ = __ctx.input.getFloat(__ctx.inPos);
              __ctx.inPos = __ctx.inPos + 4;
              {dist: dist_, lat: lat_, lon: lon_};
            };
          }
          if (fbits && 8 != 0) {
            reg19++;
            __ctx.inPos = reg19;
            // get@351
            resId_ = if (__ctx.input.get(__ctx.inPos) == 0) {
              null;
            } else {
              // getInt@5133
              __ctx.getInt();
            };
          }
          // getFloat@358
          __ctx.inPos = __ctx.inPos + 4;
          var rotation_ = __ctx.input.getFloat(__ctx.inPos);
          if (fbits && 16 != 0) {
            // getInt@5133
            if (__ctx.getInt() == 0) {
            } else {
              __ctx.getInt()--;
              // alloc_array@333
              // <none>@334
              while (__ctx.getInt() > 0) {
                reg32++;
                // getRef@5162
                e1 = __ctx.getRef(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid);
                if (<none>(alloc_array([missing expr], 0)).length <= 0) {
                  // __expand@84
                  <none>(alloc_array([missing expr], 0)).__expand(0);
                }
                <none>(alloc_array([missing expr], 0)).array[0] = e1;
              }
            }
            toDisconnect_ = <none>(alloc_array([missing expr], 0));
          }
          {forCorpo: forCorpo_, foundations: foundations_, light: light_, planet: planet_, pos: pos_, resId: resId_, rotation: rotation_, toDisconnect: toDisconnect_};
        };
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@12868
          }
        }
        if (!this.networkAllow(1, 1, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // moveBuilding__impl@16920
        var result = this.moveBuilding__impl(building, inf);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // set@533
        __ctx.usedEnums.set("st.service.MoveResult", true);
        // doSerialize@36263
        doSerialize(__ctx, result);
      case 2:
        var b = null;
        inf = null;
        var __v = null;
        reg6++;
        __ctx.inPos = reg6;
        // get@351
        var v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        b = v0;
        // getInt@5133
        fbits = __ctx.getInt();
        inf = if (fbits == 0) {
          null;
        } else {
          fbits--;
          toDisconnect_ = null;
          resId_ = null;
          pos_ = null;
          planet_ = null;
          foundations_ = null;
          reg19++;
          __ctx.inPos = reg19;
          // get@351
          forCorpo_ = if (__ctx.input.get(__ctx.inPos) != 0) {
            true;
          } else {
            false;
          };
          if (fbits && 1 != 0) {
            // getInt@5133
            if (__ctx.getInt() == 0) {
            } else {
              __ctx.getInt()--;
              // alloc_array@333
              // <none>@334
              while (__ctx.getInt() > 0) {
                reg32++;
                // getInt@5133
                if (__ctx.getInt() == 0) {
                  e1 = null;
                }
                __ctx.getInt()--;
                // getFloat@358
                __ctx.inPos = __ctx.inPos + 4;
                // getInt@5133
                // getInt@5133
                e1 = {dheight: __ctx.input.getFloat(__ctx.inPos), lat: __ctx.getInt(), lon: __ctx.getInt()};
                if (<none>(alloc_array([missing expr], 0)).length <= 0) {
                  // __expand@84
                  <none>(alloc_array([missing expr], 0)).__expand(0);
                }
                <none>(alloc_array([missing expr], 0)).array[0] = e1;
              }
            }
            foundations_ = <none>(alloc_array([missing expr], 0));
          }
          // getFloat@358
          __ctx.inPos = __ctx.inPos + 4;
          light_ = __ctx.input.getFloat(__ctx.inPos);
          if (fbits && 2 != 0) {
            // getRef@5162
            planet_ = __ctx.getRef(ent.$Planet, ent.$Planet.__clid);
          }
          if (fbits && 4 != 0) {
            // getInt@5133
            fbits = __ctx.getInt();
            pos_ = if (fbits == 0) {
              null;
            } else {
              fbits--;
              // getFloat@358
              dist_ = __ctx.input.getFloat(__ctx.inPos);
              __ctx.inPos = __ctx.inPos + 4;
              // getFloat@358
              lat_ = __ctx.input.getFloat(__ctx.inPos);
              __ctx.inPos = __ctx.inPos + 4;
              // getFloat@358
              lon_ = __ctx.input.getFloat(__ctx.inPos);
              __ctx.inPos = __ctx.inPos + 4;
              {dist: dist_, lat: lat_, lon: lon_};
            };
          }
          if (fbits && 8 != 0) {
            reg19++;
            __ctx.inPos = reg19;
            // get@351
            resId_ = if (__ctx.input.get(__ctx.inPos) == 0) {
              null;
            } else {
              // getInt@5133
              __ctx.getInt();
            };
          }
          // getFloat@358
          __ctx.inPos = __ctx.inPos + 4;
          rotation_ = __ctx.input.getFloat(__ctx.inPos);
          if (fbits && 16 != 0) {
            // getInt@5133
            if (__ctx.getInt() == 0) {
            } else {
              __ctx.getInt()--;
              // alloc_array@333
              // <none>@334
              while (__ctx.getInt() > 0) {
                reg32++;
                // getRef@5162
                e1 = __ctx.getRef(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid);
                if (<none>(alloc_array([missing expr], 0)).length <= 0) {
                  // __expand@84
                  <none>(alloc_array([missing expr], 0)).__expand(0);
                }
                <none>(alloc_array([missing expr], 0)).array[0] = e1;
              }
            }
            toDisconnect_ = <none>(alloc_array([missing expr], 0));
          }
          {forCorpo: forCorpo_, foundations: foundations_, light: light_, planet: planet_, pos: pos_, resId: resId_, rotation: rotation_, toDisconnect: toDisconnect_};
        };
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@12868
          }
        }
        if (!this.networkAllow(1, 2, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // beginAsyncRPCResult@5296
        var __res = __clientResult.beginAsyncRPCResult(null);
        // closure capture
        <construct0>().0 = __ctx;
        // closure capture
        <construct0>().1 = __clientResult;
        // closure capture
        <construct0>().2 = __res;
        // closure : <none>@41921
        var onResult = (v: other, _: ent.b.BaseBuilding) -> {
          // beginAsyncRPCResult@5296
          if (v.1.beginAsyncRPCResult(v.2) == null) {
            return;
          }
          if (reg1 == null) {
          } else {
            if (reg1. == null) {
              reg1. = reg1;
            }
          }
          // addKnownRef@5305
          v.0.addKnownRef(reg1);
          // endAsyncRPCResult@5297
          v.1.endAsyncRPCResult();
        };
        // deployBuilding__impl@16921
        this.deployBuilding__impl(b, inf, onResult);
      case 3:
        var from = null;
        var to = null;
        var connector = null;
        // getRef@5162
        from = __ctx.getRef(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid);
        // getRef@5162
        to = __ctx.getRef(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid);
        reg6++;
        __ctx.inPos = reg6;
        // get@351
        v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@12868
          }
        }
        if (!this.networkAllow(1, 3, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // deployConnector__impl@16925
        result = this.deployConnector__impl(from, to, v0);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 4:
        from = null;
        to = null;
        var item = null;
        // getRef@5162
        from = __ctx.getRef(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid);
        // getRef@5162
        to = __ctx.getRef(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid);
        reg6++;
        __ctx.inPos = reg6;
        // get@351
        v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@12868
          }
        }
        if (!this.networkAllow(1, 4, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // addDroneRoute__impl@16928
        result = this.addDroneRoute__impl(from, to, v0);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 5:
        from = null;
        to = null;
        item = null;
        // getRef@5162
        from = __ctx.getRef(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid);
        // getRef@5162
        to = __ctx.getRef(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid);
        reg6++;
        __ctx.inPos = reg6;
        // get@351
        v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@12868
          }
        }
        if (!this.networkAllow(1, 5, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // removeDroneRoute__impl@16929
        result = this.removeDroneRoute__impl(from, to, v0);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 6:
        b = null;
        // getRef@5162
        b = __ctx.getRef(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid);
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@12868
          }
        }
        if (!this.networkAllow(1, 6, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // removeAllDroneRoutesTransferringTo__impl@16930
        result = this.removeAllDroneRoutesTransferringTo__impl(b);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 7:
        b = null;
        __v = null;
        // getRef@5162
        b = __ctx.getRef(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid);
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@12868
          }
        }
        if (!this.networkAllow(1, 7, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // beginAsyncRPCResult@5296
        __res = __clientResult.beginAsyncRPCResult(null);
        // closure capture
        <construct0>().0 = __ctx;
        // closure capture
        <construct0>().1 = __clientResult;
        // closure capture
        <construct0>().2 = __res;
        // closure : <none>@41922
        onResult = (v: other, _: hl.types.ArrayObj) -> {
          // beginAsyncRPCResult@5296
          if (v.1.beginAsyncRPCResult(v.2) == null) {
            return;
          }
          if (reg6 == null) {
            // addByte@5118
            v.0.addByte(0);
          } else {
            // addInt@5121
            v.0.addInt(reg6.length + 1);
            while (reg1.length > 0) {
              if (reg1.length <= 0) {
              }
              0++;
              if (reg1.array[0] == null) {
                // addByte@5118
                v.0.addByte(0);
              }
              // serialize@7176
              reg1.array[0].serialize(v.0);
            }
          }
          // endAsyncRPCResult@5297
          v.1.endAsyncRPCResult();
        };
        // dismantle__impl@16931
        this.dismantle__impl(b, onResult);
      case 8:
        var count = null;
        __v = null;
        // getInt@5133
        count = __ctx.getInt();
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@12868
          }
        }
        if (!this.networkAllow(1, 8, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // beginAsyncRPCResult@5296
        __res = __clientResult.beginAsyncRPCResult(null);
        // closure capture
        <construct0>().0 = __ctx;
        // closure capture
        <construct0>().1 = __clientResult;
        // closure capture
        <construct0>().2 = __res;
        // closure : <none>@41923
        onResult = (v: other, _: Bool) -> {
          // beginAsyncRPCResult@5296
          if (v.1.beginAsyncRPCResult(v.2) == null) {
            return;
          }
          // addBool@5126
          v.0.addBool(reg1);
          // endAsyncRPCResult@5297
          v.1.endAsyncRPCResult();
        };
        // adminDupBases__impl@16932
        this.adminDupBases__impl(count, onResult);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = PSerializable("ent.b.BaseBuilding");
    // alloc_array@333
    alloc_array([missing expr], 8)[0] = {name: "forCorpo", opt: false, type: [unknown enum variant]};
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "dheight", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "lat", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "lon", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 8)[1] = {name: "foundations", opt: false, type: PArray(PObj(<none>(alloc_array([missing expr], 3))))};
    alloc_array([missing expr], 8)[2] = {name: "light", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[3] = {name: "planet", opt: false, type: PSerializable("ent.Planet")};
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "dist", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "lat", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "lon", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 8)[4] = {name: "pos", opt: false, type: PObj(<none>(alloc_array([missing expr], 3)))};
    alloc_array([missing expr], 8)[5] = {name: "resId", opt: true, type: PNull([unknown enum variant])};
    alloc_array([missing expr], 8)[6] = {name: "rotation", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[7] = {name: "toDisconnect", opt: true, type: PArray(PSerializable("ent.b.BaseBuilding"))};
    // <none>@334
    alloc_array([missing expr], 2)[1] = PObj(<none>(alloc_array([missing expr], 8)));
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = PStruct("st.ItemBase");
    // alloc_array@333
    alloc_array([missing expr], 8)[0] = {name: "forCorpo", opt: false, type: [unknown enum variant]};
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "dheight", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "lat", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "lon", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 8)[1] = {name: "foundations", opt: false, type: PArray(PObj(<none>(alloc_array([missing expr], 3))))};
    alloc_array([missing expr], 8)[2] = {name: "light", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[3] = {name: "planet", opt: false, type: PSerializable("ent.Planet")};
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "dist", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "lat", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "lon", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 8)[4] = {name: "pos", opt: false, type: PObj(<none>(alloc_array([missing expr], 3)))};
    alloc_array([missing expr], 8)[5] = {name: "resId", opt: true, type: PNull([unknown enum variant])};
    alloc_array([missing expr], 8)[6] = {name: "rotation", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[7] = {name: "toDisconnect", opt: true, type: PArray(PSerializable("ent.b.BaseBuilding"))};
    // <none>@334
    alloc_array([missing expr], 2)[1] = PObj(<none>(alloc_array([missing expr], 8)));
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = PSerializable("ent.b.BaseBuilding");
    alloc_array([missing expr], 3)[1] = PSerializable("ent.b.BaseBuilding");
    alloc_array([missing expr], 3)[2] = PStruct("st.ItemBase");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = PSerializable("ent.b.BaseBuilding");
    alloc_array([missing expr], 3)[1] = PSerializable("ent.b.BaseBuilding");
    alloc_array([missing expr], 3)[2] = PStruct("st.ItemBase");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = PSerializable("ent.b.BaseBuilding");
    alloc_array([missing expr], 3)[1] = PSerializable("ent.b.BaseBuilding");
    alloc_array([missing expr], 3)[2] = PStruct("st.ItemBase");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PSerializable("ent.b.BaseBuilding");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PSerializable("ent.b.BaseBuilding");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    return schema;
  }

  function networkGetName(isRPC: Int, _: other): <none> {
    isRPC = if (isRPC == null) {
      false;
    } else {
      isRPC;
    };
    if (isRPC) {
    }
    if (1 > id) {
      // networkGetName@5105
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "moveBuilding";
        return "deployBuilding";
        return "deployConnector";
        return "addDroneRoute";
        return "removeDroneRoute";
        return "removeAllDroneRoutesTransferringTo";
        return "dismantle";
        return "adminDupBases";
    }
  }
}

static function <none>(s: ent.SpaceBase): Bool {
  return !false;
}

static function <none>(x: other, y: Int, _: Int): Bool {
  if (x.0.foundations != null) {
    while (x.0.foundations.length > 0) {
      if (x.0.foundations.length <= 0) {
        var f = null;
      }
      f = x.0.foundations.array[0];
      0++;
      if (f.lat == y) {
        if (f.lon == reg2) {
          return true;
        }
      }
    }
  }
  if (x.1.buildings == null) {
  }
  while (x.1.buildings.array.length > 0) {
    reg6++;
    if (x.1.buildings.array.length <= 0) {
      var b = null;
    }
    b = x.1.buildings.array.array[0];
    if (b.fnds != null) {
      while (b.fnds.length > 0) {
        if (b.fnds.length <= 0) {
          f = null;
        }
        f = b.fnds.array[0];
        0++;
        if (f.lat == y) {
          if (f.lon == reg2) {
            return true;
          }
        }
      }
    }
  }
  return false;
}

static function <none>(_: other) {
  // checkBaseCount@16917
  if (reg0.5.checkBaseCount(reg0.3, reg0.4) != null) {
    reg0.2(null);
    return;
  }
  var pos = new h3d.VectorImpl@664(reg0.1.planet.x + reg0.1.pos.dist * [missing expr] * [missing expr], reg0.1.planet.y + reg0.1.pos.dist * [missing expr] * [missing expr], reg0.1.planet.z + reg0.1.pos.dist * [missing expr]);
  var spaceBase = new ent.SpaceBase@3507(reg0.1.planet, reg0.4, reg0.1.rotation);
  // setPosition@5423
  spaceBase.setPosition(pos);
  reg0.1.rotation = 0;
  // push@64
  if (reg0.1.planet.spaceBases.obj != null) {
  }
  // broadcastSync@5035
  reg0.1.planet.broadcastSync();
  // createBuilding@16922
  var b = createBuilding(reg0.5, spaceBase, reg0.3, reg0.0, reg0.1, null);
  if (b != null) {
    // fillExploitableDeposits@17193
    spaceBase.fillExploitableDeposits();
  }
  reg0.2(b);
}

static function <none>(items: other, _: hl.types.ArrayObj) {
  // check@14
  if (ent.$SpaceBase.check(items.0.parentState)) {
  }
  if (null != null) {
  }
  if (null != null) {
  }
  if (null == 0) {
    // check@14
    if (ent.$SpaceBase.check(items.0.parentState)) {
    }
    // remove@5078
    null.remove();
    // event@6967
    items.2.event(SpecialAction([unknown enum variant]));
  } else {
    // event@6967
    items.2.event(SpecialAction([unknown enum variant]));
  }
  items.1(reg1);
}

static function <none>(_: other) {
  // get_mainBuilding@17123
  // getOrbitCoordinates@5495
  var h = reg0.3.getOrbitCoordinates(reg0.4.get_mainBuilding()).alt;
  while (reg0.0.bytes[0 << 2] > 0) {
    if (reg0.0.length <= 0) {
    }
    while ([no condition]) {
      if (null != null) {
        null.seed = 36969 * null.seed && 65535 + null.seed >> 16;
        null.seed2 = 18000 * null.seed2 && 65535 + null.seed2 >> 16;
      }
      // srand@20919
      // math_acos@16705
      if (null != null) {
        null.seed = 36969 * null.seed && 65535 + null.seed >> 16;
        null.seed2 = 18000 * null.seed2 && 65535 + null.seed2 >> 16;
        var p.lon = null.seed << 16 + null.seed2 && 1073741823 % 10007 / 10007 * 2 - 1 * 3.141592653589793;
      }
      // srand@20919
      p.lon = srand(3.141592653589793);
      var p.lat = math_acos(srand(null));
      // getLightDotFromPos@7224
      var light = reg0.3.getLightDotFromPos(p.lat, p.lon);
    }
    var pos = new h3d.VectorImpl@664(reg0.3.x + h * [missing expr] * [missing expr], reg0.3.y + h * [missing expr] * [missing expr], reg0.3.z + h * [missing expr]);
    var minD = 1000000000;
    if (reg0.3.spaceBases == null) {
    }
    while (reg0.3.spaceBases.array.length > 0) {
      reg9++;
      if (reg0.3.spaceBases.array.length <= 0) {
        var b = null;
      }
      b = reg0.3.spaceBases.array.array[0];
      // math_sqrt@15808
      var d = math_sqrt(pos.x - b.x * pos.x - b.x + pos.y - b.y * pos.y - b.y + pos.z - b.z * pos.z - b.z);
      minD = d;
    }
    continue;
    var base = new ent.SpaceBase@3507(reg0.3, reg0.2.selfCorpo, 0);
    // setPosition@5423
    base.setPosition(pos);
    // push@64
    if (reg0.3.spaceBases.obj != null) {
    }
    var offset.x = pos.x - reg0.4.x;
    var offset.y = pos.y - reg0.4.y;
    var offset.z = pos.z - reg0.4.z;
    var target = new haxe.ds.ObjectMap@347();
    if (reg0.4.buildings == null) {
    }
    while (reg0.4.buildings.array.length > 0) {
      reg9++;
      if (reg0.4.buildings.array.length <= 0) {
        b = null;
      }
      b = reg0.4.buildings.array.array[0];
      if (b.inf.id == null) {
      }
      // getCache@17608
      // getOrbitCoordinatesFromPos@5497
      var p = reg0.3.getOrbitCoordinatesFromPos(new h3d.VectorImpl@664(b.x + offset.x, b.y + offset.y, b.z + offset.z));
      if (b.fnds == null) {
        // alloc_array@333
        // <none>@334
        break;
      }
      // alloc_array@333
      // <none>@334
      while (b.fnds.length > 0) {
        if (b.fnds.length <= 0) {
          var f = null;
        }
        f = b.fnds.array[0];
        0++;
        // push@64
      }
      new dynobj@10325()["pos"] = {dist: p.alt, lat: p.lat, lon: p.lon};
      new dynobj@10325()["planet"] = reg0.3;
      new dynobj@10325()["rotation"] = b.rotation;
      new dynobj@10325()["foundations"] = <none>(alloc_array([missing expr], 0));
      new dynobj@10325()["forCorpo"] = false;
      new dynobj@10325()["light"] = 0;
      // createBuilding@16922
      var b2 = createBuilding(reg0.5, base, reg0.2, getCache(b.inf.id), new dynobj@10325(), true);
      // check@14
      if (ent.b.$Extractor.check(b)) {
        var e = b;
      }
      e = null;
      if (e != null) {
        // check@14
        if (ent.b.$Extractor.check(b2)) {
          var e2 = b2;
        }
        e2 = null;
        // set_resourceKind@23145
      }
      // check@14
      if (ent.b.$Factory.check(b)) {
        f = b;
      }
      f = null;
      if (f != null) {
        // check@14
        if (ent.b.$Factory.check(b2)) {
          var f2 = b2;
        }
        f2 = null;
        // set_currentCraft@21495
      }
      // set@2567
      target.set(b, b2);
    }
    if (reg0.4.connectors == null) {
    }
    while (reg0.4.connectors.array.length > 0) {
      reg9++;
      if (reg0.4.connectors.array.length <= 0) {
        var c = null;
      }
      c = reg0.4.connectors.array.array[0];
      // get@2568
      var from = target.get(c.from);
      // get@2568
      var to = target.get(c.to);
      // doConnect@16926
      reg0.5.doConnect(from, to, c.item);
    }
    if (reg0.4.droneSystem.routes == null) {
    }
    while (reg0.4.droneSystem.routes.array.length > 0) {
      reg9++;
      if (reg0.4.droneSystem.routes.array.length <= 0) {
        c = null;
      }
      c = reg0.4.droneSystem.routes.array.array[0];
      // get@2568
      // get@2568
      // addRoute@17522
      base.droneSystem.addRoute(target.get(c.from), target.get(c.to), c.item);
    }
    if (reg0.0.length <= 0) {
      // __expand@332
      reg0.0.__expand(0);
    }
    reg0.0.bytes[0 << 2]--;
    reg0.0.bytes[0 << 2] = reg0.0.bytes[0 << 2];
  }
  reg0.1(true);
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  // doUnserialize@36265
  var __e = doUnserialize(reg1);
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(__e);
  }
  return true;
}

static function <none>(__ctx: hl.types.ArrayObj, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  // getRef@5162
  _v = reg1.getRef(ent.b.$BaseBuilding, ent.b.$BaseBuilding.__clid);
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx.length <= 0) {
  }
  if (__ctx.array[0] != null) {
    if (__ctx.length <= 0) {
    }
    __ctx.array[0](_v);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg7++;
  reg1.inPos = reg7;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
  }
  return true;
}

static function <none>(__ctx: hl.types.ArrayObj, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  // getInt@5133
  if (reg1.getInt() == 0) {
    var v0 = null;
  } else {
    reg1.getInt()--;
    // alloc_array@333
    // <none>@334
    v0 = <none>(alloc_array([missing expr], 0));
    while (reg1.getInt() > 0) {
      reg12++;
      reg15++;
      reg1.inPos = reg15;
      // get@351
      if (reg1.input.get(reg1.inPos) == 0) {
        var e1 = null;
      }
      reg1.inPos--;
      reg1.inPos = reg1.inPos;
      // doUnserialize@7183
      e1 = doUnserialize(reg1);
      if (v0.length <= 0) {
        // __expand@84
        v0.__expand(0);
      }
      v0.array[0] = e1;
    }
  }
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx.length <= 0) {
  }
  if (__ctx.array[0] != null) {
    if (__ctx.length <= 0) {
    }
    __ctx.array[0](v0);
  }
  return true;
}

static function <none>(__ctx: hl.types.ArrayObj, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx.length <= 0) {
  }
  if (__ctx.array[0] != null) {
    if (__ctx.length <= 0) {
    }
    __ctx.array[0](_v);
  }
  return true;
}

static function <none>(): h3d.col.Bounds {
  new h3d.col.Bounds@672().xMin = 0;
  new h3d.col.Bounds@672().yMin = 0;
  new h3d.col.Bounds@672().zMin = 0;
  new h3d.col.Bounds@672().xMax = 1;
  new h3d.col.Bounds@672().yMax = 1;
  new h3d.col.Bounds@672().zMax = 0;
  return new h3d.col.Bounds@672();
}

