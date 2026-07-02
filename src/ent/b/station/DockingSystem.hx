// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.station.DockingSystem extends lib.GameAccess {
  var station: ent.b.Station;
  var hangarsObj: hl.types.ArrayObj;

  static function __constructor__(station: ent.b.station.DockingSystem, _: ent.b.Station) {
    // alloc_array@333
    // <none>@334
    this.hangarsObj = <none>(alloc_array([missing expr], 0));
    this.station = station;
    // initHangars@10562
    this.initHangars();
  }

  function initHangars() {
    if (this.station.setup == null) {
    }
    // getSystemPositions@11741
    while (this.station.setup.getSystemPositions(3, null, null).length > 0) {
      if (this.station.setup.getSystemPositions(3, null, null).length <= 0) {
        var h = null;
      }
      h = this.station.setup.getSystemPositions(3, null, null).array[0];
      0++;
      // locatePrefab@5436
      var obj = this.station.locatePrefab(h);
      if (obj != null) {
        var props = h.props;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = obj;
        // <none>@334
        if (this.hangarsObj.length <= props.props.index) {
          // __expand@84
          this.hangarsObj.__expand(props.props.index);
        }
        this.hangarsObj.array[props.props.index] = <none>(alloc_array([missing expr], 1));
      }
    }
  }

  function formatPath(_: hl.types.ArrayObj): lib.FlightPath {
    var path = new lib.FlightPath@1200(null);
    while (points.length > 0) {
      if (points.length <= 0) {
        var point = null;
      }
      point = points.array[0];
      0++;
      // addPoint@9427
      addPoint(path, point.pos, point.control, point.controlBack, point.speed, point.dir, point.up);
    }
    // isEnabled@22117
    if (isEnabled(1)) {
      // For@22501
      // Permanent@22487
      var options = For(1).Permanent();
      // removeShapeId@28389
      removeShapeId("path_undock", options);
      // removeShapeId@28389
      removeShapeId("path_dock", options);
      new dynobj@10325()["dirScale"] = 100;
      // draw@28390
      draw("path_dock", FlightPath(path, new dynobj@10325()), options);
    }
    return path;
  }

  function getDockPathPoints(access: ent.Ship, _: other): hl.types.ArrayObj {
    // getDockConfig@9471
    var entranceData = this.station.getDockConfig(access.room).entrance;
    var shipSpeed = 0.001;
    shipSpeed = ship.maxSpeed * ship.thrust * $Const.NANOPARSEC_TO_DISTANCE;
    // getDockPos@9472
    var anchor = this.station.getDockPos(ship, access);
    var anchorPos = new h3d.VectorImpl@664(anchor.x, anchor.y, anchor.z);
    var anchorDir.x = 1 - 2 * anchor.qy * anchor.qy + anchor.qz * anchor.qz;
    var anchorDir.y = 2 * anchor.qx * anchor.qy + anchor.qz * anchor.qw;
    var anchorDir.z = 2 * anchor.qx * anchor.qz - anchor.qy * anchor.qw;
    var dz = $Const.DockingShipBaseZ;
    anchorPos.x = anchorPos.x + ship.rotateUpX * dz;
    anchorPos.y = anchorPos.y + ship.rotateUpY * dz;
    anchorPos.z = anchorPos.z + ship.rotateUpZ * dz;
    // alloc_array@333
    // <none>@334
    var points = <none>(alloc_array([missing expr], 0));
    var speedScale = if (this.station.inf.props.stationDockingSpeedScale != null) {
      this.station.inf.props.stationDockingSpeedScale;
    } else {
      1;
    };
    // toMatrix@4363
    this.station.().toMatrix(null)._41 = this.station.x;
    this.station.().toMatrix(null)._42 = this.station.y;
    this.station.().toMatrix(null)._43 = this.station.z;
    var systemStartPos = new h3d.VectorImpl@664(entranceData.startPos.x * this.station.().toMatrix(null)._11 + entranceData.startPos.y * this.station.().toMatrix(null)._21 + entranceData.startPos.z * this.station.().toMatrix(null)._31 + this.station.().toMatrix(null)._41, entranceData.startPos.x * this.station.().toMatrix(null)._12 + entranceData.startPos.y * this.station.().toMatrix(null)._22 + entranceData.startPos.z * this.station.().toMatrix(null)._32 + this.station.().toMatrix(null)._42, entranceData.startPos.x * this.station.().toMatrix(null)._13 + entranceData.startPos.y * this.station.().toMatrix(null)._23 + entranceData.startPos.z * this.station.().toMatrix(null)._33 + this.station.().toMatrix(null)._43);
    // toMatrix@4363
    this.station.().toMatrix(null)._41 = this.station.x;
    this.station.().toMatrix(null)._42 = this.station.y;
    this.station.().toMatrix(null)._43 = this.station.z;
    var systemEndPos = new h3d.VectorImpl@664(entranceData.endPos.x * this.station.().toMatrix(null)._11 + entranceData.endPos.y * this.station.().toMatrix(null)._21 + entranceData.endPos.z * this.station.().toMatrix(null)._31 + this.station.().toMatrix(null)._41, entranceData.endPos.x * this.station.().toMatrix(null)._12 + entranceData.endPos.y * this.station.().toMatrix(null)._22 + entranceData.endPos.z * this.station.().toMatrix(null)._32 + this.station.().toMatrix(null)._42, entranceData.endPos.x * this.station.().toMatrix(null)._13 + entranceData.endPos.y * this.station.().toMatrix(null)._23 + entranceData.endPos.z * this.station.().toMatrix(null)._33 + this.station.().toMatrix(null)._43);
    // math_sqrt@15808
    var startToEndLength = math_sqrt(systemEndPos.x - systemStartPos.x * systemEndPos.x - systemStartPos.x + systemEndPos.y - systemStartPos.y * systemEndPos.y - systemStartPos.y + systemEndPos.z - systemStartPos.z * systemEndPos.z - systemStartPos.z);
    // math_sqrt@15808
    var shipDist = math_sqrt(ship.x - systemStartPos.x * ship.x - systemStartPos.x + ship.y - systemStartPos.y * ship.y - systemStartPos.y + ship.z - systemStartPos.z * ship.z - systemStartPos.z);
    var shipQuat = new h3d.Quat@656(null, null, null, null);
    shipQuat = new h3d.Quat@656(new h3d.VectorImpl@664(ship.rotateX, ship.rotateY, ship.rotateZ), new h3d.VectorImpl@664(ship.rotateUpX, ship.rotateUpY, ship.rotateUpZ));
    if (ship.tiltX == 0) {
    }
    if (ship.tiltY != 0) {
      // multiply@4352
      shipQuat.multiply(shipQuat, new h3d.Quat@656(ship.tiltX, ship.tiltY, 0));
    }
    var shipDir = new h3d.VectorImpl@664(1 - 2 * shipQuat.y * shipQuat.y + shipQuat.z * shipQuat.z, 2 * shipQuat.x * shipQuat.y + shipQuat.z * shipQuat.w, 2 * shipQuat.x * shipQuat.z - shipQuat.y * shipQuat.w);
    var currentSpeed = new h3d.VectorImpl@664(shipDir.x * shipDist / 2, shipDir.y * shipDist / 2, shipDir.z * shipDist / 2);
    new dynobj@10325()["pos"] = new h3d.VectorImpl@664(ship.x, ship.y, ship.z);
    new dynobj@10325()["control"] = currentSpeed;
    new dynobj@10325()["speed"] = shipSpeed;
    new dynobj@10325()["dir"] = shipDir;
    new dynobj@10325()["up"] = new h3d.VectorImpl@664(2 * shipQuat.x * shipQuat.z + shipQuat.y * shipQuat.w, 2 * shipQuat.y * shipQuat.z - shipQuat.x * shipQuat.w, 1 - 2 * shipQuat.x * shipQuat.x + shipQuat.y * shipQuat.y);
    // push@64
    var maxDist = startToEndLength;
    maxDist = shipDist;
    new dynobj@10325()["pos"] = systemStartPos;
    new dynobj@10325()["control"] = new h3d.VectorImpl@664(entranceData.dir.x * maxDist / 2, entranceData.dir.y * maxDist / 2, entranceData.dir.z * maxDist / 2);
    new dynobj@10325()["speed"] = $Const.DockingCorridorSpeed * speedScale * $Const.NANOPARSEC_TO_DISTANCE;
    // push@64
    // math_sqrt@15808
    var toEndLength = math_sqrt(systemEndPos.x - anchorPos.x * systemEndPos.x - anchorPos.x + systemEndPos.y - anchorPos.y * systemEndPos.y - anchorPos.y + systemEndPos.z - anchorPos.z * systemEndPos.z - anchorPos.z);
    new dynobj@10325()["pos"] = systemEndPos;
    new dynobj@10325()["control"] = new h3d.VectorImpl@664(entranceData.dir.x * toEndLength / 3, entranceData.dir.y * toEndLength / 3, entranceData.dir.z * toEndLength / 3);
    new dynobj@10325()["speed"] = $Const.DockingCorridorSpeed * speedScale * $Const.NANOPARSEC_TO_DISTANCE;
    // push@64
    var toSlowdownLength = $Const.DockingSlowdownDistance * speedScale;
    var systemSlowdownPos = new h3d.VectorImpl@664(anchorPos.x - anchorDir.x * toSlowdownLength, anchorPos.y - anchorDir.y * toSlowdownLength, anchorPos.z - anchorDir.z * toSlowdownLength);
    new dynobj@10325()["pos"] = systemSlowdownPos;
    new dynobj@10325()["control"] = new h3d.VectorImpl@664(anchorDir.x * toSlowdownLength / 3, anchorDir.y * toSlowdownLength / 3, anchorDir.z * toSlowdownLength / 3);
    new dynobj@10325()["controlBack"] = new h3d.VectorImpl@664(anchorDir.x * -toEndLength / 3, anchorDir.y * -toEndLength / 3, anchorDir.z * -toEndLength / 3);
    new dynobj@10325()["speed"] = $Const.DockingSlowdownSpeed * speedScale * $Const.NANOPARSEC_TO_DISTANCE;
    // push@64
    var approachLength = $Const.DockingFinalDistance * speedScale;
    var approachPoint = new h3d.VectorImpl@664(anchorPos.x - anchorDir.x * approachLength, anchorPos.y - anchorDir.y * approachLength, anchorPos.z - anchorDir.z * approachLength);
    new dynobj@10325()["pos"] = approachPoint;
    new dynobj@10325()["control"] = new h3d.VectorImpl@664(anchorDir.x * approachLength / 3, anchorDir.y * approachLength / 3, anchorDir.z * approachLength / 3);
    new dynobj@10325()["speed"] = $Const.DockingApproachSpeed * speedScale * $Const.NANOPARSEC_TO_DISTANCE;
    // push@64
    new dynobj@10325()["pos"] = anchorPos;
    new dynobj@10325()["control"] = new h3d.VectorImpl@664(anchorDir.x * approachLength / 3, anchorDir.y * approachLength / 3, anchorDir.z * approachLength / 3);
    new dynobj@10325()["speed"] = $Const.DockingParkingSpeed * speedScale * $Const.NANOPARSEC_TO_DISTANCE;
    // push@64
    return points;
  }

  function getDockPath(access: ent.Ship, onEnd: other, _: Function): lib.FlightPath {
    if (access == null) {
      // getDockAccess@9051
      access = ship.getDockAccess(this.station);
      if (access == null) {
        return null;
      }
    }
    // prepareEntrance@10568
    this.prepareEntrance(access);
    // getDockPathPoints@10564
    // formatPath@10563
    return this.formatPath(this.getDockPathPoints(ship, access));
  }

  function getUndockPathPoints(access: ent.Ship, _: other): hl.types.ArrayObj {
    // getDockConfig@9471
    var entranceData = this.station.getDockConfig(access.room).entrance;
    // getDockPos@9472
    var anchor = this.station.getDockPos(ship, access);
    var anchorPos = new h3d.VectorImpl@664(anchor.x, anchor.y, anchor.z);
    var anchorDir.x = 1 - 2 * anchor.qy * anchor.qy + anchor.qz * anchor.qz * -1;
    var anchorDir.y = 2 * anchor.qx * anchor.qy + anchor.qz * anchor.qw * -1;
    var anchorDir.z = 2 * anchor.qx * anchor.qz - anchor.qy * anchor.qw * -1;
    var dz = $Const.DockingShipBaseZ;
    anchorPos.x = anchorPos.x + ship.rotateUpX * dz;
    anchorPos.y = anchorPos.y + ship.rotateUpY * dz;
    anchorPos.z = anchorPos.z + ship.rotateUpZ * dz;
    // alloc_array@333
    // <none>@334
    var points = <none>(alloc_array([missing expr], 0));
    var speedScale = if (this.station.inf.props.stationDockingSpeedScale != null) {
      this.station.inf.props.stationDockingSpeedScale;
    } else {
      1;
    };
    // toMatrix@4363
    var mStation = this.station.().toMatrix(null);
    mStation._41 = this.station.x;
    mStation._42 = this.station.y;
    mStation._43 = this.station.z;
    var dir.x = entranceData.dir.x * -1;
    var dir.y = entranceData.dir.y * -1;
    var dir.z = entranceData.dir.z * -1;
    var backwardLength = $Const.UndockBackwardDistance;
    var rotateLength = $Const.UndockRotateDistance;
    new dynobj@10325()["pos"] = anchorPos;
    new dynobj@10325()["control"] = new h3d.VectorImpl@664(anchorDir.x * backwardLength / 3, anchorDir.y * backwardLength / 3, anchorDir.z * backwardLength / 3);
    new dynobj@10325()["speed"] = 0.001;
    new dynobj@10325()["dir"] = new h3d.VectorImpl@664(1 - 2 * anchor.qy * anchor.qy + anchor.qz * anchor.qz, 2 * anchor.qx * anchor.qy + anchor.qz * anchor.qw, 2 * anchor.qx * anchor.qz - anchor.qy * anchor.qw);
    // push@64
    new dynobj@10325()["pos"] = new h3d.VectorImpl@664(anchorPos.x + anchorDir.x * backwardLength, anchorPos.y + anchorDir.y * backwardLength, anchorPos.z + anchorDir.z * backwardLength);
    new dynobj@10325()["control"] = new h3d.VectorImpl@664(anchorDir.x * backwardLength / 3, anchorDir.y * backwardLength / 3, anchorDir.z * backwardLength / 3);
    new dynobj@10325()["speed"] = $Const.UndockBackwardSpeed * $Const.NANOPARSEC_TO_DISTANCE;
    new dynobj@10325()["dir"] = new h3d.VectorImpl@664(1 - 2 * anchor.qy * anchor.qy + anchor.qz * anchor.qz, 2 * anchor.qx * anchor.qy + anchor.qz * anchor.qw, 2 * anchor.qx * anchor.qz - anchor.qy * anchor.qw);
    // push@64
    new dynobj@10325()["pos"] = new h3d.VectorImpl@664(anchorPos.x + anchorDir.x * backwardLength + dir.x * rotateLength, anchorPos.y + anchorDir.y * backwardLength + dir.y * rotateLength, anchorPos.z + anchorDir.z * backwardLength + dir.z * rotateLength);
    new dynobj@10325()["control"] = new h3d.VectorImpl@664(anchorDir.x * rotateLength / 3, anchorDir.y * rotateLength / 3, anchorDir.z * rotateLength / 3);
    new dynobj@10325()["speed"] = $Const.UndockRotateSpeed * $Const.NANOPARSEC_TO_DISTANCE;
    // push@64
    var systemEndPos = new h3d.VectorImpl@664(entranceData.endPos.x * mStation._11 + entranceData.endPos.y * mStation._21 + entranceData.endPos.z * mStation._31 + mStation._41, entranceData.endPos.x * mStation._12 + entranceData.endPos.y * mStation._22 + entranceData.endPos.z * mStation._32 + mStation._42, entranceData.endPos.x * mStation._13 + entranceData.endPos.y * mStation._23 + entranceData.endPos.z * mStation._33 + mStation._43);
    // math_sqrt@15808
    var toCorridorLength = math_sqrt(systemEndPos.x - anchorPos.x * systemEndPos.x - anchorPos.x + systemEndPos.y - anchorPos.y * systemEndPos.y - anchorPos.y + systemEndPos.z - anchorPos.z * systemEndPos.z - anchorPos.z) * speedScale;
    new dynobj@10325()["pos"] = systemEndPos;
    new dynobj@10325()["control"] = new h3d.VectorImpl@664(dir.x * toCorridorLength / 3, dir.y * toCorridorLength / 3, dir.z * toCorridorLength / 3);
    new dynobj@10325()["speed"] = $Const.DockingCorridorSpeed * speedScale * $Const.NANOPARSEC_TO_DISTANCE;
    // push@64
    var systemStartPos = new h3d.VectorImpl@664(entranceData.startPos.x * mStation._11 + entranceData.startPos.y * mStation._21 + entranceData.startPos.z * mStation._31 + mStation._41, entranceData.startPos.x * mStation._12 + entranceData.startPos.y * mStation._22 + entranceData.startPos.z * mStation._32 + mStation._42, entranceData.startPos.x * mStation._13 + entranceData.startPos.y * mStation._23 + entranceData.startPos.z * mStation._33 + mStation._43);
    new dynobj@10325()["pos"] = systemStartPos;
    new dynobj@10325()["control"] = new h3d.VectorImpl@664(dir.x * toCorridorLength / 3, dir.y * toCorridorLength / 3, dir.z * toCorridorLength / 3);
    new dynobj@10325()["speed"] = $Const.UndockFullSpeed * $Const.NANOPARSEC_TO_DISTANCE;
    // push@64
    var systemExitPos = new h3d.VectorImpl@664(entranceData.exitPos.x * mStation._11 + entranceData.exitPos.y * mStation._21 + entranceData.exitPos.z * mStation._31 + mStation._41, entranceData.exitPos.x * mStation._12 + entranceData.exitPos.y * mStation._22 + entranceData.exitPos.z * mStation._32 + mStation._42, entranceData.exitPos.x * mStation._13 + entranceData.exitPos.y * mStation._23 + entranceData.exitPos.z * mStation._33 + mStation._43);
    // math_sqrt@15808
    var corridorLength = math_sqrt(entranceData.startPos.x - entranceData.endPos.x * entranceData.startPos.x - entranceData.endPos.x + entranceData.startPos.y - entranceData.endPos.y * entranceData.startPos.y - entranceData.endPos.y + entranceData.startPos.z - entranceData.endPos.z * entranceData.startPos.z - entranceData.endPos.z);
    new dynobj@10325()["pos"] = systemExitPos;
    new dynobj@10325()["control"] = new h3d.VectorImpl@664(dir.x * corridorLength / 3, dir.y * corridorLength / 3, dir.z * corridorLength / 3);
    // push@64
    return points;
  }

  function getUndockPath(access: ent.Ship, onEnd: other, _: Function): lib.FlightPath {
    if (access == null) {
      // getDockAccess@9051
      access = ship.getDockAccess(this.station);
      if (access == null) {
        return null;
      }
    }
    // getUndockPathPoints@10566
    // formatPath@10563
    return this.formatPath(this.getUndockPathPoints(ship, access));
  }

  function prepareEntrance(_: other) {
    // showHangar@10569
    this.showHangar(access.room >> 8 && 255, access.room >> 6 && 3);
  }

  function showHangar(size: Int, _: Int) {
    while (this.hangarsObj.length > 0) {
      if (this.hangarsObj.length <= 0) {
      }
      reg6++;
      var entranceIdx = 0;
      var hangarsByEntrance = this.hangarsObj.array[0];
      if (hangarsByEntrance == null) {
        continue;
      }
      while (hangarsByEntrance.length > 0) {
        if (hangarsByEntrance.length <= 0) {
          var hangar = null;
        }
        hangar = hangarsByEntrance.array[0];
        0++;
        if (entranceIdx == entrance) {
        }
        if (false) {
          hangar.flags = hangar.flags || 2;
        }
        hangar.flags = hangar.flags && 2 ^ -1;
      }
    }
    $Game._inst.physics.dirty = true;
    // initElements@5638
    this.station.initElements();
  }

  function hideHangars(_: other) {
    includeCurrent = if (includeCurrent == null) {
      true;
    } else {
      includeCurrent;
    };
    while (this.hangarsObj.length > 0) {
      if (this.hangarsObj.length <= 0) {
      }
      reg6++;
      var e = 0;
      var hangarsByEntrance = this.hangarsObj.array[0];
      if (hangarsByEntrance == null) {
        continue;
      }
      while (hangarsByEntrance.length > 0) {
        if (hangarsByEntrance.length <= 0) {
          var hangar = null;
        }
        hangar = hangarsByEntrance.array[0];
        0++;
        if (!includeCurrent) {
          // getCurrentRoom@10090
        }
        if ($Game._inst.me.persona.getCurrentRoom() >> 8 && 255 != e) {
          hangar.flags = hangar.flags && 2 ^ -1;
        }
      }
    }
    $Game._inst.physics.dirty = true;
    // initElements@5638
    this.station.initElements();
  }
}

class ent.b.station.$DockingSystem extends hl.Class {

  dynamic function __constructor__(_: ent.b.Station) {
    // alloc_array@333
    // <none>@334
    this.hangarsObj = <none>(alloc_array([missing expr], 0));
    this.station = station;
    // initHangars@10562
    this.initHangars();
  }
}

