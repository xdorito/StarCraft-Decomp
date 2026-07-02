// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.service.ShipPersona extends st.GameService {
  static var __clid: Int;

  static function __constructor__(_: st.service.ShipPersona) {
    // __constructor__@12875
    __constructor__(this);
    // getClass@15771
    if (getClass(this) == st.service.$ShipPersona) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function enterShip__impl(_: ent.Ship): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    if (p.currentShip != null) {
      // notify@6924
      notify(p, "GenericMessage", "OperationFailed", null, null);
      return false;
    }
    // allowAccess@9059
    if (!ship.allowAccess(p)) {
      // notify@6924
      notify(p, "Exit", "WrongOwner", null, null);
      return false;
    }
    switch (ship.status.constructorIndex) {
      default:
        // notify@6924
        notify(p, "GenericMessage", "OperationFailed", null, null);
        return false;
        if (p.persona.location.constructorIndex == 1) {
          var st2 = p.persona.location.0;
          var r = p.persona.location.1;
          var acc = ship.status.1;
          var st = ship.status.0;
          if (st == st2) {
          }
          if (acc.room != r) {
            // notify@6924
            notify(p, "GenericMessage", "OperationFailed", null, null);
            return false;
          }
        } else {
          // notify@6924
          notify(p, "GenericMessage", "OperationFailed", null, null);
          return false;
        }
      case 2:
        if (p.persona.location.constructorIndex == 2) {
          var p2 = p.persona.location.0;
          var p1 = ship.status.0;
        } else {
          // notify@6924
          notify(p, "GenericMessage", "OperationFailed", null, null);
          return false;
        }
    }
    if (ship.lastUser != null) {
    }
    var cur = if (null == ship) {
      ship.lastUser;
    } else {
      null;
    };
    if (cur != null) {
      if (cur != p) {
        return false;
      }
    }
    // isValidOnLastEdit@9049
    if (!ship.isValidOnLastEdit()) {
      return false;
    }
    // doEnterShip@16901
    this.doEnterShip(p, ship);
    return true;
  }

  function exitShip__impl(_: other): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    var ship = p.currentShip;
    if (ship == null) {
      // notify@6924
      notify(p, "GenericMessage", "OperationFailed", null, null);
      return false;
    }
    if (pos != null) {
      // math_sqrt@15808
    }
    if (false) {
      // notify@6924
      notify(p, "GenericMessage", "OperationFailed", null, null);
      return false;
    }
    switch (ship.status.constructorIndex) {
      default:
        // notify@6924
        notify(p, "GenericMessage", "OperationFailed", null, null);
        return false;
      case 2:
    }
    if (pos != null) {
    }
    // doExitShip@16890
    this.doExitShip(p, null);
    return true;
  }

  function doExitShip(dropPos: st.Player, _: h3d.VectorImpl) {
    var ship = p.currentShip;
    switch (ship.status.constructorIndex) {
      default:
        // thrown@23
        throw thrown("assert")
        var st = ship.status.0;
        var access = ship.status.1;
        // getExitPos@9473
        var po = st.getExitPos(ship, access);
        // _setPosOrient@8809
        p.persona._setPosOrient(p.persona.locationId, po);
        // setLocation@10087
        p.persona.setLocation(InStation(st, access.room));
        // set_currentShip@7014
      case 2:
        var planet = ship.status.0;
        var pad = ship.status.1;
        if (pad != null) {
          if (pad.setup == null) {
            // initPrefab@5375
          }
          // getSystemPosition@11742
          var enterBuilding = pad.setup.getSystemPosition(2, null, null);
          // getAbsPos@4870
          var m2 = enterBuilding.getAbsPos(null);
          // getRotation@5721
          // toMatrix@4363
          pad.getRotation().toMatrix(null)._41 = pad.x;
          pad.getRotation().toMatrix(null)._42 = pad.y;
          pad.getRotation().toMatrix(null)._43 = pad.z;
          // multiply@4170
          m2.multiply(m2, pad.getRotation().toMatrix(null));
          new h3d.VectorImpl@664(0, 0, 0).x = m2._41;
          new h3d.VectorImpl@664(0, 0, 0).y = m2._42;
          new h3d.VectorImpl@664(0, 0, 0).z = m2._43;
          dropPos = new h3d.VectorImpl@664(0, 0, 0);
        } else {
          if (dropPos == null) {
            dropPos = new h3d.VectorImpl@664(ship.x, ship.y, ship.z);
          }
        }
        var perso = p.persona;
        // get_system@5483
        // set_currentSystem@8729
        // setLocation@10087
        perso.setLocation(PlanetWalk(planet));
        // getLocalUp@5499
        // getLocalUp@5499
        // _setPosOrient@8809
        perso._setPosOrient(perso.locationId, {qw: new h3d.Quat@656(new h3d.VectorImpl@664(ship.rotateUpZ * ship.rotateX - ship.rotateUpX * ship.rotateZ * ship.getLocalUp().z - ship.rotateUpX * ship.rotateY - ship.rotateUpY * ship.rotateX * ship.getLocalUp().y, ship.rotateUpX * ship.rotateY - ship.rotateUpY * ship.rotateX * ship.getLocalUp().x - ship.rotateUpY * ship.rotateZ - ship.rotateUpZ * ship.rotateY * ship.getLocalUp().z, ship.rotateUpY * ship.rotateZ - ship.rotateUpZ * ship.rotateY * ship.getLocalUp().y - ship.rotateUpZ * ship.rotateX - ship.rotateUpX * ship.rotateZ * ship.getLocalUp().x), ship.getLocalUp()).w, qx: new h3d.Quat@656(new h3d.VectorImpl@664(ship.rotateUpZ * ship.rotateX - ship.rotateUpX * ship.rotateZ * ship.getLocalUp().z - ship.rotateUpX * ship.rotateY - ship.rotateUpY * ship.rotateX * ship.getLocalUp().y, ship.rotateUpX * ship.rotateY - ship.rotateUpY * ship.rotateX * ship.getLocalUp().x - ship.rotateUpY * ship.rotateZ - ship.rotateUpZ * ship.rotateY * ship.getLocalUp().z, ship.rotateUpY * ship.rotateZ - ship.rotateUpZ * ship.rotateY * ship.getLocalUp().y - ship.rotateUpZ * ship.rotateX - ship.rotateUpX * ship.rotateZ * ship.getLocalUp().x), ship.getLocalUp()).x, qy: new h3d.Quat@656(new h3d.VectorImpl@664(ship.rotateUpZ * ship.rotateX - ship.rotateUpX * ship.rotateZ * ship.getLocalUp().z - ship.rotateUpX * ship.rotateY - ship.rotateUpY * ship.rotateX * ship.getLocalUp().y, ship.rotateUpX * ship.rotateY - ship.rotateUpY * ship.rotateX * ship.getLocalUp().x - ship.rotateUpY * ship.rotateZ - ship.rotateUpZ * ship.rotateY * ship.getLocalUp().z, ship.rotateUpY * ship.rotateZ - ship.rotateUpZ * ship.rotateY * ship.getLocalUp().y - ship.rotateUpZ * ship.rotateX - ship.rotateUpX * ship.rotateZ * ship.getLocalUp().x), ship.getLocalUp()).y, qz: new h3d.Quat@656(new h3d.VectorImpl@664(ship.rotateUpZ * ship.rotateX - ship.rotateUpX * ship.rotateZ * ship.getLocalUp().z - ship.rotateUpX * ship.rotateY - ship.rotateUpY * ship.rotateX * ship.getLocalUp().y, ship.rotateUpX * ship.rotateY - ship.rotateUpY * ship.rotateX * ship.getLocalUp().x - ship.rotateUpY * ship.rotateZ - ship.rotateUpZ * ship.rotateY * ship.getLocalUp().z, ship.rotateUpY * ship.rotateZ - ship.rotateUpZ * ship.rotateY * ship.getLocalUp().y - ship.rotateUpZ * ship.rotateX - ship.rotateUpX * ship.rotateZ * ship.getLocalUp().x), ship.getLocalUp()).z, x: dropPos.x, y: dropPos.y, z: dropPos.z});
        // set_currentShip@7014
        if (ship != null) {
        }
        // onLeaveShipToPlanet@10183
        perso.onLeaveShipToPlanet(null, planet);
    }
    // onExitShip@10182
    p.persona.onExitShip();
  }

  function canDockOrLand(to: st.Player, _: ent.SpaceObject): Bool {
    var ship = p.currentShip;
    if (ship != null) {
      if (ship.lastUser != null) {
      }
      if (null == ship) {
      }
      if (null != p) {
      }
    }
    if (true) {
      return false;
    }
    if (ship.status != [unknown enum variant]) {
      return false;
    }
    if (ship.cinematicSystem != null) {
    }
    if (to.<field45>() != ship.currentSystem) {
      return false;
    }
    // check@14
    if (ent.$Planet.check(to)) {
    }
    if (null != null) {
    }
    if (to.planet != ship.planet) {
      return false;
    }
    return true;
  }

  function dockTo__impl(entrance: ent.b.Station, _: other): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    // canDockOrLand@16891
    if (!this.canDockOrLand(p, sta)) {
      return false;
    }
    // playerDock@16898
    playerDock(this, p, sta, entrance, false);
    return true;
  }

  function undock__impl(_: other): Bool {
    immediate = if (immediate == null) {
      false;
    } else {
      immediate;
    };
    // getPlayer@5073
    var p = this.getPlayer();
    var ship = p.currentShip;
    if (ship != null) {
      // allowAccess@9059
      if (ship.allowAccess(p)) {
      }
    }
    if (ship.status == [unknown enum variant]) {
      return false;
    }
    // takeOff@16900
    this.takeOff(p, immediate, null);
    return true;
  }

  function landPad__impl(_: ent.b.LandingPad): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    // canDockOrLand@16891
    if (!this.canDockOrLand(p, pad)) {
      return false;
    }
    var ship = p.currentShip;
    // checkLanding@10576
    if (!pad.checkLanding(ship)) {
      return false;
    }
    var from = {qw: new h3d.Quat@656(new h3d.VectorImpl@664(ship.rotateX, ship.rotateY, ship.rotateZ), new h3d.VectorImpl@664(ship.rotateUpX, ship.rotateUpY, ship.rotateUpZ)).w, qx: new h3d.Quat@656(new h3d.VectorImpl@664(ship.rotateX, ship.rotateY, ship.rotateZ), new h3d.VectorImpl@664(ship.rotateUpX, ship.rotateUpY, ship.rotateUpZ)).x, qy: new h3d.Quat@656(new h3d.VectorImpl@664(ship.rotateX, ship.rotateY, ship.rotateZ), new h3d.VectorImpl@664(ship.rotateUpX, ship.rotateUpY, ship.rotateUpZ)).y, qz: new h3d.Quat@656(new h3d.VectorImpl@664(ship.rotateX, ship.rotateY, ship.rotateZ), new h3d.VectorImpl@664(ship.rotateUpX, ship.rotateUpY, ship.rotateUpZ)).z, x: ship.x, y: ship.y, z: ship.z};
    // doLandPad@16895
    this.doLandPad(p.currentShip, pad);
    if (pad != null) {
    }
    // onLandToPad@9190
    p.currentShip.onLandToPad(null, from);
    return true;
  }

  function doLandPad(pad: ent.Ship, _: ent.b.LandingPad) {
    // checkLanding@10576
    if (!pad.checkLanding(ship)) {
      // thrown@23
      throw thrown("assert")
    }
    if (pad.setup == null) {
      // initPrefab@5375
    }
    // getSystemPosition@11742
    // getAbsPos@4870
    var m = pad.setup.getSystemPosition(1, null, null).getAbsPos(null);
    var gear.x = 0;
    var gear.y = 0;
    if (ship.model.size != null) {
    }
    var gear.z = -null / 2;
    m._41 = m._41 - gear.x;
    m._42 = m._42 - gear.y;
    m._43 = m._43 - gear.z;
    // getRotation@5721
    // toMatrix@4363
    pad.getRotation().toMatrix(null)._41 = pad.x;
    pad.getRotation().toMatrix(null)._42 = pad.y;
    pad.getRotation().toMatrix(null)._43 = pad.z;
    // multiply@4170
    m.multiply(m, pad.getRotation().toMatrix(null));
    // set_landedShip@10589
    new h3d.VectorImpl@664(0, 0, 0).x = m._41;
    new h3d.VectorImpl@664(0, 0, 0).y = m._42;
    new h3d.VectorImpl@664(0, 0, 0).z = m._43;
    // math_sqrt@15808
    new h3d.VectorImpl@664(m._11, m._12, m._13).x = new h3d.VectorImpl@664(m._11, m._12, m._13).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(m._11, m._12, m._13).y = new h3d.VectorImpl@664(m._11, m._12, m._13).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(m._11, m._12, m._13).z = new h3d.VectorImpl@664(m._11, m._12, m._13).z * 1 / math_sqrt(0);
    // math_sqrt@15808
    new h3d.VectorImpl@664(m._31, m._32, m._33).x = new h3d.VectorImpl@664(m._31, m._32, m._33).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(m._31, m._32, m._33).y = new h3d.VectorImpl@664(m._31, m._32, m._33).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(m._31, m._32, m._33).z = new h3d.VectorImpl@664(m._31, m._32, m._33).z * 1 / math_sqrt(0);
    // doLand@16897
    this.doLand(ship, {fwd: new h3d.VectorImpl@664(m._11, m._12, m._13), pos: new h3d.VectorImpl@664(0, 0, 0), up: new h3d.VectorImpl@664(m._31, m._32, m._33)}, pad);
  }

  function land__impl(forward: other, up: other, _: other): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    var planet = if (p.currentShip != null) {
      p.currentShip.planet;
    } else {
      null;
    };
    // canDockOrLand@16891
    if (this.canDockOrLand(p, planet)) {
    }
    if (planet.<field92>()) {
      return false;
    }
    var ship = p.currentShip;
    // doLand@16897
    this.doLand(ship, {fwd: new h3d.VectorImpl@664(forward.x, forward.y, forward.z), pos: new h3d.VectorImpl@664(landingPos.x, landingPos.y, landingPos.z), up: new h3d.VectorImpl@664(up.x, up.y, up.z)}, null);
    return true;
  }

  function doLand(landing: ent.Ship, pad: other, _: ent.b.LandingPad) {
    var planet = ship.planet;
    if (planet == null) {
      // thrown@23
      throw thrown("assert")
    }
    var po = {qw: new h3d.Quat@656(landing.fwd, landing.up).w, qx: new h3d.Quat@656(landing.fwd, landing.up).x, qy: new h3d.Quat@656(landing.fwd, landing.up).y, qz: new h3d.Quat@656(landing.fwd, landing.up).z, x: landing.pos.x, y: landing.pos.y, z: landing.pos.z};
    // endFlight@9055
    ship.endFlight();
    // _setPosOrient@8809
    ship._setPosOrient(ship.locationId, po);
    // setStatus@8995
    // onPlanetLanded@9189
    ship.onPlanetLanded();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    if (!get_value(st.$State.CURRENT_MODE).0.isSolo) {
      // indexOf@75
      if (0 > planet.emptyShips.array.indexOf(ship, null)) {
        // push@64
        if (planet.emptyShips.obj != null) {
        }
      }
    }
  }

  function playerDock(sta: st.Player, entrance: ent.b.Station, immediate: other, _: other) {
    immediate = if (immediate == null) {
      true;
    } else {
      immediate;
    };
    var ship = p.currentShip;
    // getRotation@8738
    // toMatrix@4363
    var fromMat = ship.getRotation().toMatrix(null);
    fromMat._41 = ship.x;
    fromMat._42 = ship.y;
    fromMat._43 = ship.z;
    if (entrance == null) {
      if (sta.dockConfig == null) {
        // initDockConfig@9494
        sta.initDockConfig();
      }
      // random@386
      entrance = random(sta.dockConfig.length);
    }
    // requestAccess@9477
    var access = sta.requestAccess(ship, entrance);
    // doDock@16899
    this.doDock(p.currentShip, sta, access);
    // onSystemChange@6917
    p.onSystemChange(null);
    if (access.room && 63 == 61) {
      return;
    }
    // doExitShip@16890
    this.doExitShip(p, null);
    if (sta != null) {
    }
    // onDockTo@9187
    onDockTo(ship, null, access, immediate, {qw: new h3d.Quat@656(fromMat).w, qx: new h3d.Quat@656(fromMat).x, qy: new h3d.Quat@656(fromMat).y, qz: new h3d.Quat@656(fromMat).z, x: fromMat._41, y: fromMat._42, z: fromMat._43});
    // event@6967
    p.event([unknown enum variant]);
  }

  function doDock(sta: ent.Ship, access: ent.b.Station, _: other) {
    if (ship.planet != null) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Dock while still on planet");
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
      logError("spacecraft", getVersion(), "Dock while still on planet", false, new dynobj@10325(), null, null);
    }
    // endFlight@9055
    ship.endFlight();
    // get_system@5483
    // set_currentSystem@8994
    // setStatus@8995
    // anchorTo@9053
    ship.anchorTo();
  }

  function takeOff(immediate: st.Player, remoteShip: other, _: ent.Ship) {
    immediate = if (immediate == null) {
      false;
    } else {
      immediate;
    };
    if (remoteShip != null) {
      var ship = remoteShip;
    } else {
      ship = p.currentShip;
      switch (ship.status.constructorIndex) {
        case 0:
          return;
        case 2:
      }
    }
    var prevStatus = ship.status;
    var instanceBeforeTakeOff = ship.instanceID;
    // setStatus@8995
    switch (prevStatus.constructorIndex) {
      case 0:
      case 1:
        var b = prevStatus.0;
        var access = prevStatus.1;
        // getUndockPos@9474
        var po = b.getUndockPos(ship, access);
        var dz = $Const.DockingShipBaseZ;
        po.x = po.x + 2 * po.qx * po.qz + po.qy * po.qw * dz;
        po.y = po.y + 2 * po.qy * po.qz - po.qx * po.qw * dz;
        po.z = po.z + 1 - 2 * po.qx * po.qx + po.qy * po.qy * dz;
        // set_x@8754
        // set_y@8755
        // set_z@8756
        // set_rotateX@8716
        // set_rotateY@8717
        // set_rotateZ@8718
        // set_rotateUpX@8719
        // set_rotateUpY@8720
        // set_rotateUpZ@8721
        // set_thrust@8726
        if (ship == null) {
          // setLocation@10087
          p.persona.setLocation([unknown enum variant]);
        }
        if (!immediate) {
          if (b != null) {
          }
          // onUndockFrom@9188
          onUndockFrom(ship, null, access, instanceBeforeTakeOff, immediate);
        }
      case 2:
        var planet = prevStatus.0;
        var landingPad = prevStatus.1;
        var currentPos.x = ship.x;
        var currentPos.y = ship.y;
        var currentPos.z = ship.z;
        // getLocalUp@5499
        var up = ship.getLocalUp();
        var newPos.x = currentPos.x + up.x * $Const.TakeOffAboveDistance;
        var newPos.y = currentPos.y + up.y * $Const.TakeOffAboveDistance;
        var newPos.z = currentPos.z + up.z * $Const.TakeOffAboveDistance;
        // getLocalUp@5499
        po = {qw: new h3d.Quat@656(new h3d.VectorImpl@664(ship.rotateUpZ * ship.rotateX - ship.rotateUpX * ship.rotateZ * ship.getLocalUp().z - ship.rotateUpX * ship.rotateY - ship.rotateUpY * ship.rotateX * ship.getLocalUp().y, ship.rotateUpX * ship.rotateY - ship.rotateUpY * ship.rotateX * ship.getLocalUp().x - ship.rotateUpY * ship.rotateZ - ship.rotateUpZ * ship.rotateY * ship.getLocalUp().z, ship.rotateUpY * ship.rotateZ - ship.rotateUpZ * ship.rotateY * ship.getLocalUp().y - ship.rotateUpZ * ship.rotateX - ship.rotateUpX * ship.rotateZ * ship.getLocalUp().x), up).w, qx: new h3d.Quat@656(new h3d.VectorImpl@664(ship.rotateUpZ * ship.rotateX - ship.rotateUpX * ship.rotateZ * ship.getLocalUp().z - ship.rotateUpX * ship.rotateY - ship.rotateUpY * ship.rotateX * ship.getLocalUp().y, ship.rotateUpX * ship.rotateY - ship.rotateUpY * ship.rotateX * ship.getLocalUp().x - ship.rotateUpY * ship.rotateZ - ship.rotateUpZ * ship.rotateY * ship.getLocalUp().z, ship.rotateUpY * ship.rotateZ - ship.rotateUpZ * ship.rotateY * ship.getLocalUp().y - ship.rotateUpZ * ship.rotateX - ship.rotateUpX * ship.rotateZ * ship.getLocalUp().x), up).x, qy: new h3d.Quat@656(new h3d.VectorImpl@664(ship.rotateUpZ * ship.rotateX - ship.rotateUpX * ship.rotateZ * ship.getLocalUp().z - ship.rotateUpX * ship.rotateY - ship.rotateUpY * ship.rotateX * ship.getLocalUp().y, ship.rotateUpX * ship.rotateY - ship.rotateUpY * ship.rotateX * ship.getLocalUp().x - ship.rotateUpY * ship.rotateZ - ship.rotateUpZ * ship.rotateY * ship.getLocalUp().z, ship.rotateUpY * ship.rotateZ - ship.rotateUpZ * ship.rotateY * ship.getLocalUp().y - ship.rotateUpZ * ship.rotateX - ship.rotateUpX * ship.rotateZ * ship.getLocalUp().x), up).y, qz: new h3d.Quat@656(new h3d.VectorImpl@664(ship.rotateUpZ * ship.rotateX - ship.rotateUpX * ship.rotateZ * ship.getLocalUp().z - ship.rotateUpX * ship.rotateY - ship.rotateUpY * ship.rotateX * ship.getLocalUp().y, ship.rotateUpX * ship.rotateY - ship.rotateUpY * ship.rotateX * ship.getLocalUp().x - ship.rotateUpY * ship.rotateZ - ship.rotateUpZ * ship.rotateY * ship.getLocalUp().z, ship.rotateUpY * ship.rotateZ - ship.rotateUpZ * ship.rotateY * ship.getLocalUp().y - ship.rotateUpZ * ship.rotateX - ship.rotateUpX * ship.rotateZ * ship.getLocalUp().x), up).z, x: newPos.x, y: newPos.y, z: newPos.z};
        // _setPosOrient@8809
        ship._setPosOrient(ship.locationId, po);
        if (ship == null) {
          // setLocation@10087
          p.persona.setLocation([unknown enum variant]);
          if (ship != null) {
          }
          // onLeavePlanetToShip@10184
          p.persona.onLeavePlanetToShip(null);
        }
        if (landingPad != null) {
        }
        // onLiftOff@9191
        ship.onLiftOff(null);
        // remove@74
        if (planet.emptyShips.array.remove(ship)) {
          if (planet.emptyShips.obj != null) {
          }
        }
        if (landingPad != null) {
          // set_landedShip@10589
        }
    }
  }

  function doEnterShip(ship: st.Player, _: ent.Ship) {
    if (ship.lastUser != null) {
    }
    var curP = if (null == ship) {
      ship.lastUser;
    } else {
      null;
    };
    if (curP != null) {
      if (curP != p) {
        // thrown@23
        throw thrown("assert")
      }
    }
    // allowAccess@9059
    if (!ship.allowAccess(p)) {
      // thrown@23
      throw thrown("assert")
    }
    var persona = p.persona;
    if (persona.location.constructorIndex == 1) {
      var st = persona.location.0;
      var room = persona.location.1;
      if (room && 63 != 63) {
      }
      if (room && 63 == 61) {
      } else {
        if (st.soInf.props != null) {
          if (st.soInf.props.floors.length <= room && 63) {
          }
        }
        if (null != null) {
          // get_instance@781
        }
        if (null != null) {
        }
        if (null.props.flags && 1 << 0 != 0) {
        }
      }
      if (false) {
        // _hx_new@17116
        room = _hx_new(62, room >> 6 && 3, room >> 8 && 255, room >> 16 && 65535);
        // setLocation@10087
        persona.setLocation(InStation(st, room));
      }
    }
    // set_currentShip@7014
    // set_lastShip@7049
    // set_lastUser@9136
    if (ship != null) {
    }
    // onEnterShip@10181
    persona.onEnterShip(null);
    if (ship.systems.ftoil > ship.stats.ftoilStorage) {
      // set_ftoil@10656
    }
    if (ship.status.constructorIndex == 2) {
      if (ship.status.1 == null) {
        // takeOff@16900
        this.takeOff(p, null, null);
      }
    }
  }

  function getCLID(): Int {
    return st.service.$ShipPersona.__clid;
  }

  function enterShip(onResult: ent.Ship, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 1, this.__host.self.ownerObject)) {
        // networkGetName@16915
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
      // closure : <none>@41954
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
        if (ship == null) {
        }
        if (ship. == null) {
          ship. = ship;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(ship);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, onResult.<none>.<none>));
      }
      return;
    }
    // enterShip__impl@16888
    var _v = this.enterShip__impl(ship);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function exitShip(onResult: other, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 2, this.__host.self.ownerObject)) {
        // networkGetName@16915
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
      // closure : <none>@41955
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
        if (pos == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(0 + 1);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(pos.x);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(pos.y);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(pos.z);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, onResult.<none>.<none>));
      }
      return;
    }
    // exitShip__impl@16889
    var _v = this.exitShip__impl(pos);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function dockTo(entrance: ent.b.Station, onResult: other, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 3, this.__host.self.ownerObject)) {
        // networkGetName@16915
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
      // closure : <none>@41956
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
        if (sta == null) {
        }
        if (sta. == null) {
          sta. = sta;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(sta);
        if (entrance == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addByte@5118
        this.__host.clients.array[0].ctx.addByte(1);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(entrance);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, onResult.<none>.<none>));
      }
      return;
    }
    // dockTo__impl@16892
    var _v = this.dockTo__impl(sta, entrance);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function undock(onResult: other, _: Function) {
    immediate = if (immediate == null) {
      false;
    } else {
      immediate;
    };
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 4, this.__host.self.ownerObject)) {
        // networkGetName@16915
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
      // closure : <none>@41957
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
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(immediate);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, onResult.<none>.<none>));
      }
      return;
    }
    // undock__impl@16893
    var _v = this.undock__impl(immediate);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function landPad(onResult: ent.b.LandingPad, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 5, this.__host.self.ownerObject)) {
        // networkGetName@16915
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
      // closure : <none>@41958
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
        if (pad == null) {
        }
        if (pad. == null) {
          pad. = pad;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(pad);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 5, onResult.<none>.<none>));
      }
      return;
    }
    // landPad__impl@16894
    var _v = this.landPad__impl(pad);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function land(forward: other, up: other, onResult: other, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@12868
      if (!this.networkAllow(1, 6, this.__host.self.ownerObject)) {
        // networkGetName@16915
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
      // closure : <none>@41959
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
        if (landingPos == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(0 + 1);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(landingPos.x);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(landingPos.y);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(landingPos.z);
        if (forward == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(0 + 1);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(forward.x);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(forward.y);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(forward.z);
        if (up == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(0 + 1);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(up.x);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(up.y);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(up.z);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, onResult.<none>.<none>));
      }
      return;
    }
    // land__impl@16896
    var _v = this.land__impl(landingPos, forward, up);
    if (onResult != null) {
      onResult(_v);
    }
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
        var ship = null;
        // getRef@5162
        ship = __ctx.getRef(ent.$Ship, ent.$Ship.__clid);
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
        // enterShip__impl@16888
        var result = this.enterShip__impl(ship);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 2:
        var pos = null;
        // getInt@5133
        var fbits = __ctx.getInt();
        pos = if (fbits == 0) {
          null;
        } else {
          fbits--;
          // getFloat@358
          var x_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          var y_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          var z_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          {x: x_, y: y_, z: z_};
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
        // exitShip__impl@16889
        result = this.exitShip__impl(pos);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 3:
        var sta = null;
        var entrance = null;
        // getRef@5162
        sta = __ctx.getRef(ent.b.$Station, ent.b.$Station.__clid);
        reg6++;
        __ctx.inPos = reg6;
        // get@351
        entrance = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          // getInt@5133
          __ctx.getInt();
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
        // dockTo__impl@16892
        result = this.dockTo__impl(sta, entrance);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 4:
        var immediate = null;
        reg6++;
        __ctx.inPos = reg6;
        // get@351
        if (__ctx.input.get(__ctx.inPos) != 0) {
        }
        immediate = false;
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
        // undock__impl@16893
        result = this.undock__impl(immediate);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 5:
        var pad = null;
        // getRef@5162
        pad = __ctx.getRef(ent.b.$LandingPad, ent.b.$LandingPad.__clid);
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
        // landPad__impl@16894
        result = this.landPad__impl(pad);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 6:
        var landingPos = null;
        var forward = null;
        var up = null;
        // getInt@5133
        fbits = __ctx.getInt();
        landingPos = if (fbits == 0) {
          null;
        } else {
          fbits--;
          // getFloat@358
          x_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          y_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          z_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          {x: x_, y: y_, z: z_};
        };
        // getInt@5133
        fbits = __ctx.getInt();
        forward = if (fbits == 0) {
          null;
        } else {
          fbits--;
          // getFloat@358
          x_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          y_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          z_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          {x: x_, y: y_, z: z_};
        };
        // getInt@5133
        fbits = __ctx.getInt();
        up = if (fbits == 0) {
          null;
        } else {
          fbits--;
          // getFloat@358
          x_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          y_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          z_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          {x: x_, y: y_, z: z_};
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
        if (!this.networkAllow(1, 6, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // land__impl@16896
        result = this.land__impl(landingPos, forward, up);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PSerializable("ent.Ship");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 1)[0] = PObj(<none>(alloc_array([missing expr], 3)));
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = PSerializable("ent.b.Station");
    alloc_array([missing expr], 2)[1] = PNull([unknown enum variant]);
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PSerializable("ent.b.LandingPad");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 3)[0] = PObj(<none>(alloc_array([missing expr], 3)));
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 3)[1] = PObj(<none>(alloc_array([missing expr], 3)));
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 3)[2] = PObj(<none>(alloc_array([missing expr], 3)));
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
        return "enterShip";
        return "exitShip";
        return "dockTo";
        return "undock";
        return "landPad";
        return "land";
    }
  }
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

