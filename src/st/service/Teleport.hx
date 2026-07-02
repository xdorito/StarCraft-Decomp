// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

static function <none>(obj: hl.types.ArrayObj, type: st.State, callb: hl.Class, _: Function) {
  // check@14
  var b = if (callb.check(type)) {
    type;
  } else {
    null;
  };
  if (b != null) {
    if (obj.length <= 0) {
    }
    if (!obj.array[0]) {
      reg3(b);
      if (obj.length <= 0) {
        // __expand@84
        obj.__expand(0);
      }
      obj.array[0] = true;
    }
  }
}

static function <none>(_: Function, _: st.State) {
  reg0(reg1);
}

static function <none>(_: Function, _: st.State, _: hl.Class, _: Function) {
  if (reg3 == null) {
  } else {
    // closure : <none>@41973
  }
  reg0(reg1, reg2, reg3.<none>);
}

static function <none>(p: st.service.Teleport, _: st.Player) {
  if (reg1.currentShip != null) {
    // adminTeleport@16979
    adminTeleport(p, reg1.currentShip, false, null, null);
  } else {
    // adminTeleport@16979
    adminTeleport(p, reg1.persona, true, null, null);
  }
}

static function <none>(_: Function, _: st.State) {
  reg0(reg1);
}

static function <none>(_: Function, _: st.State, _: hl.Class, _: Function) {
  if (reg3 == null) {
  } else {
    // closure : <none>@41976
  }
  reg0(reg1, reg2, reg3.<none>);
}

static function <none>(s: st.Player, _: st.Sector) {
  if (reg1.systems.array.length != 0) {
    if (reg1.systems.array.length <= 0) {
    }
    // travelTo@9069
    travelTo(s.currentShip, reg1.systems.array.array[0], null, null, false);
  }
}

static function <none>(_: Function, _: st.State) {
  reg0(reg1);
}

static function <none>(_: Function, _: st.State, _: hl.Class, _: Function) {
  if (reg3 == null) {
  } else {
    // closure : <none>@41979
  }
  reg0(reg1, reg2, reg3.<none>);
}

static function <none>(s: st.Player, _: ent.System) {
  // travelTo@9069
  travelTo(s.currentShip, reg1, null, null, false);
}

static function <none>(_: Function, _: st.State) {
  reg0(reg1);
}

static function <none>(_: Function, _: st.State, _: hl.Class, _: Function) {
  if (reg3 == null) {
  } else {
    // closure : <none>@41982
  }
  reg0(reg1, reg2, reg3.<none>);
}

static function <none>(b: other, _: ent.b.BaseBuilding) {
  // get_system@5483
  if (reg1.get_system() != b.1) {
    // get_system@5483
    // travelTo@9069
    travelTo(b.0.currentShip, reg1.get_system(), null, null, false);
  }
  var planet = reg1.planet;
  var bPos.x = reg1.x;
  var bPos.y = reg1.y;
  var bPos.z = reg1.z;
  // getLocalUp@5499
  var pos.x = bPos.x + reg1.getLocalUp().x * 50;
  var pos.y = bPos.y + reg1.getLocalUp().y * 50;
  var pos.z = bPos.z + reg1.getLocalUp().z * 50;
  // math_sqrt@15808
  var up = new h3d.VectorImpl@664(bPos.x - planet.x * 1 / math_sqrt(0), bPos.y - planet.y * 1 / math_sqrt(0), bPos.z - planet.z * 1 / math_sqrt(0));
  // math_sqrt@15808
  var v = new h3d.VectorImpl@664(b.0.currentShip.rotateUpZ * b.0.currentShip.rotateX - b.0.currentShip.rotateUpX * b.0.currentShip.rotateZ * up.z - b.0.currentShip.rotateUpX * b.0.currentShip.rotateY - b.0.currentShip.rotateUpY * b.0.currentShip.rotateX * up.y * 1 / math_sqrt(0), b.0.currentShip.rotateUpX * b.0.currentShip.rotateY - b.0.currentShip.rotateUpY * b.0.currentShip.rotateX * up.x - b.0.currentShip.rotateUpY * b.0.currentShip.rotateZ - b.0.currentShip.rotateUpZ * b.0.currentShip.rotateY * up.z * 1 / math_sqrt(0), b.0.currentShip.rotateUpY * b.0.currentShip.rotateZ - b.0.currentShip.rotateUpZ * b.0.currentShip.rotateY * up.y - b.0.currentShip.rotateUpZ * b.0.currentShip.rotateX - b.0.currentShip.rotateUpX * b.0.currentShip.rotateZ * up.x * 1 / math_sqrt(0));
  // _setPosOrient@8809
  b.0.currentShip._setPosOrient(b.0.currentShip.locationId, {qw: new h3d.Quat@656(v, up).w, qx: new h3d.Quat@656(v, up).x, qy: new h3d.Quat@656(v, up).y, qz: new h3d.Quat@656(v, up).z, x: pos.x, y: pos.y, z: pos.z});
}

static function <none>(_: Function, _: st.State) {
  reg0(reg1);
}

static function <none>(_: Function, _: st.State, _: hl.Class, _: Function) {
  if (reg3 == null) {
  } else {
    // closure : <none>@41985
  }
  reg0(reg1, reg2, reg3.<none>);
}

static function <none>(e: other, _: ent.b.InstanceEntrance) {
  // get_system@5483
  if (reg1.get_system() != e.2) {
    // get_system@5483
    // travelTo@9069
    travelTo(e.1.currentShip, reg1.get_system(), null, null, false);
  }
  if (reg1.setup == null) {
    // initPrefab@5375
  }
  // from@19646
  // getSystemPosition@11742
  var door = reg1.setup.getSystemPosition(2, null, from([unknown enum variant]));
  if (door == null) {
    if (reg1.setup == null) {
      // initPrefab@5375
    }
    // getSystemPosition@11742
    door = reg1.setup.getSystemPosition(20, null, null);
  }
  // getRotation@9648
  // toMatrix@4363
  var sm = reg1.getRotation().toMatrix(null);
  sm._41 = reg1.x;
  sm._42 = reg1.y;
  sm._43 = reg1.z;
  // getAbsPos@4870
  var dm = new h3d.MatrixImpl@649();
  // multiply@4170
  dm.multiply(door.getAbsPos(null), sm);
  // getBounds@8900
  var bounds = e.1.currentShip.getBounds(null);
  // math_sqrt@15808
  // math_sqrt@15808
  var landingPos = new h3d.VectorImpl@664(dm._31 * 1 / math_sqrt(0) * -bounds.zMin + dm._11 * 1 / math_sqrt(0) * bounds.xMax + 5 + dm._41, dm._32 * 1 / math_sqrt(0) * -bounds.zMin + dm._12 * 1 / math_sqrt(0) * bounds.xMax + 5 + dm._42, dm._33 * 1 / math_sqrt(0) * -bounds.zMin + dm._13 * 1 / math_sqrt(0) * bounds.xMax + 5 + dm._43);
  // math_sqrt@15808
  var forward = new h3d.VectorImpl@664(dm._11 * 1 / math_sqrt(0) * -1, dm._12 * 1 / math_sqrt(0) * -1, dm._13 * 1 / math_sqrt(0) * -1);
  // debugFastPlanetWalk@16970
  debugFastPlanetWalk(e.3, reg1.planet, landingPos, forward, false);
  if (e.0) {
    // enterInstance@9662
    reg1.enterInstance(null, null);
  }
}

static function <none>(_: Function, _: st.State) {
  reg0(reg1);
}

static function <none>(_: Function, _: st.State, _: hl.Class, _: Function) {
  if (reg3 == null) {
  } else {
    // closure : <none>@41988
  }
  reg0(reg1, reg2, reg3.<none>);
}

static function <none>(b: other, _: ent.Building) {
  // check@14
  var sta = if (ent.b.$Station.check(reg1)) {
    reg1;
  } else {
    null;
  };
  // get_system@5483
  if (reg1.get_system() != b.2) {
    // get_system@5483
    // travelTo@9069
    travelTo(b.1.currentShip, reg1.get_system(), null, null, false);
  }
  if (b.0) {
    if (sta != null) {
      // set_planet@5511
      // getService@12867
      // playerDock@16898
      playerDock(b.3.getService(st.service.$ShipPersona), b.1, sta, 0, null);
    }
  } else {
    // _setPosOrient@8809
    b.1.currentShip._setPosOrient(b.1.currentShip.locationId, {qw: new h3d.Quat@656(new h3d.VectorImpl@664(-1, 0, 0), new h3d.VectorImpl@664(0, 0, 1)).w, qx: new h3d.Quat@656(new h3d.VectorImpl@664(-1, 0, 0), new h3d.VectorImpl@664(0, 0, 1)).x, qy: new h3d.Quat@656(new h3d.VectorImpl@664(-1, 0, 0), new h3d.VectorImpl@664(0, 0, 1)).y, qz: new h3d.Quat@656(new h3d.VectorImpl@664(-1, 0, 0), new h3d.VectorImpl@664(0, 0, 1)).z, x: reg1.x + $Const.StationDistance - 1, y: reg1.y, z: reg1.z});
  }
}

static function <none>(_: Function, _: st.State) {
  reg0(reg1);
}

static function <none>(_: Function, _: st.State, _: hl.Class, _: Function) {
  if (reg3 == null) {
  } else {
    // closure : <none>@41991
  }
  reg0(reg1, reg2, reg3.<none>);
}

static function <none>(alt: ent.Planet, nearestLight: Float, _: Bool): h3d.VectorImpl {
  if (reg2) {
  } else {
    // math_sqrt@15808
  }
  var dir.x = alt.x * -1 * 1 / math_sqrt(0);
  var dir.y = alt.y * -1 * 1 / math_sqrt(0);
  var dir.z = alt.z * -1 * 1 / math_sqrt(0);
  return new h3d.VectorImpl@664(alt.x + dir.x * nearestLight, alt.y + dir.y * nearestLight, alt.z + dir.z * nearestLight);
  if (null != null) {
    null.seed = 36969 * null.seed && 65535 + null.seed >> 16;
    null.seed2 = 18000 * null.seed2 && 65535 + null.seed2 >> 16;
  } else {
    // srand@20919
  }
  // math_acos@16705
  var latlon.lat = math_acos(srand(null));
  var latlon.lon = if (null != null) {
    null.seed = 36969 * null.seed && 65535 + null.seed >> 16;
    null.seed2 = 18000 * null.seed2 && 65535 + null.seed2 >> 16;
    null.seed << 16 + null.seed2 && 1073741823 % 10007 / 10007 * 2 - 1 * 3.141592653589793;
  } else {
    // srand@20919
    srand(3.141592653589793);
  };
  // math_cos@16700
  // math_sin@16701
  // math_sin@16701
  // math_sin@16701
  // math_cos@16700
  return new h3d.VectorImpl@664(nearestLight * math_cos(latlon.lat) * math_sin(latlon.lon) + alt.x, nearestLight * math_sin(latlon.lat) * math_sin(latlon.lon) + alt.y, nearestLight * math_cos(latlon.lon) + alt.z);
}

static function <none>(r: other, _: st.PlanetResourceProxy) {
  if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
  }
  if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type == 3) {
    var dist = if (r.0 != null) {
      // math_sqrt@15808
      math_sqrt(reg1.s.x - r.0.x * reg1.s.x - r.0.x + reg1.s.y - r.0.y * reg1.s.y - r.0.y + reg1.s.z - r.0.z * reg1.s.z - r.0.z);
    } else {
      null;
    };
    if (r.1.length <= 0) {
    }
    if (r.1.bytes[0 << 2] != -1) {
    }
    if (dist != null) {
      if (r.2.length <= 0) {
      }
      if (r.2.length <= 0) {
        // __expand@196
        r.2.__expand(0);
      }
      r.2.bytes[0 << 3] = dist;
      if (r.1.length <= 0) {
        // __expand@332
        r.1.__expand(0);
      }
      r.1.bytes[0 << 2] = reg1.id;
    }
  }
}

static function <none>(r: hl.types.ArrayBytes_Int, _: st.PlanetResourceProxy) {
  if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
  }
  if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type == 3) {
    // push@302
  }
}

static function <none>(nearestLight: other, _: Bool): Int {
  // isGenerated@8056
  if (!nearestLight.0.res.isGenerated()) {
    return -1;
  }
  if (reg1) {
    // getSize@7218
    var bestPos = nearestLight.1(nearestLight.0.getSize(), reg1);
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = -1;
    0++;
    // allocI32@53
    var best = allocI32(alloc_bytes(4), 1);
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = 0;
    0++;
    // allocF64@57
    var bestDist = allocF64(alloc_bytes(8), 1);
    // closure capture
    <construct0>().0 = bestPos;
    // closure capture
    <construct0>().1 = best;
    // closure capture
    <construct0>().2 = bestDist;
    // closure : <none>@41995
    if (nearestLight.0.res.resources != null) {
      while (nearestLight.0.res.resources.count > 0) {
        reg18++;
        if (new st.PlanetResourceProxy@15393(nearestLight.0.res, 0).s.x == 0) {
          continue;
        }
        (r: other, _: st.PlanetResourceProxy) -> {
          if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
          }
          if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type == 3) {
            var dist = if (r.0 != null) {
              // math_sqrt@15808
              math_sqrt(reg1.s.x - r.0.x * reg1.s.x - r.0.x + reg1.s.y - r.0.y * reg1.s.y - r.0.y + reg1.s.z - r.0.z * reg1.s.z - r.0.z);
            } else {
              null;
            };
            if (r.1.length <= 0) {
            }
            if (r.1.bytes[0 << 2] != -1) {
            }
            if (dist != null) {
              if (r.2.length <= 0) {
              }
              if (r.2.length <= 0) {
                // __expand@196
                r.2.__expand(0);
              }
              r.2.bytes[0 << 3] = dist;
              if (r.1.length <= 0) {
                // __expand@332
                r.1.__expand(0);
              }
              r.1.bytes[0 << 2] = reg1.id;
            }
          }
        }(new st.PlanetResourceProxy@15393(nearestLight.0.res, 0));
      }
    }
    if (best.length <= 0) {
    }
    return best.bytes[0 << 2];
  }
  // alloc_bytes@14396
  // allocI32@53
  var deposits = allocI32(alloc_bytes(0), 0);
  // closure : <none>@41996
  if (nearestLight.0.res.resources != null) {
    while (nearestLight.0.res.resources.count > 0) {
      reg18++;
      if (new st.PlanetResourceProxy@15393(nearestLight.0.res, 0).s.x == 0) {
        continue;
      }
      deposits.<none>(new st.PlanetResourceProxy@15393(nearestLight.0.res, 0));
    }
  }
  if (deposits.length == 0) {
    return -1;
  }
  // math_floor@619
  if (deposits.length <= math_floor(random() * deposits.length)) {
  }
  return deposits.bytes[0 << 2];
}

static function <none>(_: other) {
  // isGenerated@8056
  if (!reg0.3.res.isGenerated()) {
    return;
  }
  // stop@2829
  reg0.6.stop();
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
  } else {
    // thrown@23
    throw thrown("Can't access server on client")
  }
  get_value(st.$State.CURRENT_MODE).0.tempPlayer = reg0.0;
  if (reg0.5(!reg0.1) == -1) {
    // getSize@7218
  } else {
    if (reg0.3.res.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= reg0.5(!reg0.1)) {
    }
    if (reg0.3.res.resources.count <= reg0.5(!reg0.1)) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg0.5(!reg0.1) + "; count: " + reg0.3.res.resources.count)
    }
    if (reg0.3.res.resources.staticChunks.array.length <= reg24 >> 7) {
    }
    if (0 <= reg24 && 127) {
    }
    if (128 <= reg24 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (reg0.3.res.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= reg24) {
    }
    if (reg0.3.res.resources.count <= reg24) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg24 + "; count: " + reg0.3.res.resources.count)
    }
    if (reg0.3.res.resources.dynamicChunks.array.length <= reg25 >> 7) {
    }
    if (0 <= reg25 && 127) {
    }
    if (128 <= reg25 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    // getOrbitalRotation@20782
  }
  // debugFastPlanetWalk@16970
  debugFastPlanetWalk(reg0.2, reg0.3, new h3d.VectorImpl@664(new h3d.VectorImpl@664(reg0.3.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].x, reg0.3.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].y, reg0.3.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].z).x - 1 - 2 * getOrbitalRotation(reg18, reg0.3, 0).y * getOrbitalRotation(reg18, reg0.3, 0).y + getOrbitalRotation(reg18, reg0.3, 0).z * getOrbitalRotation(reg18, reg0.3, 0).z * 70, new h3d.VectorImpl@664(reg0.3.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].x, reg0.3.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].y, reg0.3.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].z).y - 2 * getOrbitalRotation(reg18, reg0.3, 0).x * getOrbitalRotation(reg18, reg0.3, 0).y + getOrbitalRotation(reg18, reg0.3, 0).z * getOrbitalRotation(reg18, reg0.3, 0).w * 70, new h3d.VectorImpl@664(reg0.3.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].x, reg0.3.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].y, reg0.3.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].z).z - 2 * getOrbitalRotation(reg18, reg0.3, 0).x * getOrbitalRotation(reg18, reg0.3, 0).z - getOrbitalRotation(reg18, reg0.3, 0).y * getOrbitalRotation(reg18, reg0.3, 0).w * 70), null, null);
  get_value(st.$State.CURRENT_MODE).0.tempPlayer = get_value(st.$State.CURRENT_MODE).0.tempPlayer;
}

static function <none>(planet: other, _: ent.Planet) {
  if (planet.1 != -1) {
    // get_system@5483
    if (reg1.get_system() != planet.3) {
      // get_system@5483
      // travelTo@9069
      travelTo(planet.2.currentShip, reg1.get_system(), null, null, false);
    }
    if (reg1.res.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= planet.1) {
    }
    if (reg1.res.resources.count <= planet.1) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + planet.1 + "; count: " + reg1.res.resources.count)
    }
    if (reg1.res.resources.staticChunks.array.length <= reg18 >> 7) {
    }
    if (0 <= reg18 && 127) {
    }
    if (128 <= reg18 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (reg1.res.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= reg18) {
    }
    if (reg1.res.resources.count <= reg18) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg18 + "; count: " + reg1.res.resources.count)
    }
    if (reg1.res.resources.dynamicChunks.array.length <= reg19 >> 7) {
    }
    if (0 <= reg19 && 127) {
    }
    if (128 <= reg19 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    var resPos = new h3d.VectorImpl@664(reg1.res.resources.staticChunks.array.array[reg18 >> 7].data[reg18 && 127].x, reg1.res.resources.staticChunks.array.array[reg18 >> 7].data[reg18 && 127].y, reg1.res.resources.staticChunks.array.array[reg18 >> 7].data[reg18 && 127].z);
    // getOrbitCoordinatesFromPos@5497
    var coor = reg1.getOrbitCoordinatesFromPos(resPos);
    var dsq = 10000;
    // math_acos@16705
    var a = math_acos(1 - dsq / 2 * coor.alt * coor.alt);
    coor.lat = coor.lat - a;
    // math_sqrt@15808
    // math_sin@16701
    // math_cos@16700
    var pos.x = reg1.x + coor.alt + math_sqrt(dsq) * math_sin(coor.lat - a) * math_cos(coor.lon);
    // math_sin@16701
    // math_sin@16701
    var pos.y = reg1.y + coor.alt + math_sqrt(dsq) * math_sin(coor.lat - a) * math_sin(coor.lon);
    // math_cos@16700
    var pos.z = reg1.z + coor.alt + math_sqrt(dsq) * math_cos(coor.lat - a);
  } else {
    // math_sqrt@15808
  }
  var v = new h3d.VectorImpl@664(resPos.x - pos.x * 1 / math_sqrt(0), resPos.y - pos.y * 1 / math_sqrt(0), resPos.z - pos.z * 1 / math_sqrt(0));
  var up = new h3d.VectorImpl@664(resPos.x - reg1.x, resPos.y - reg1.y, resPos.z - reg1.z);
  // _setPosOrient@8809
  planet.2.currentShip._setPosOrient(planet.2.currentShip.locationId, {qw: new h3d.Quat@656(v, up).w, qx: new h3d.Quat@656(v, up).x, qy: new h3d.Quat@656(v, up).y, qz: new h3d.Quat@656(v, up).z, x: pos.x, y: pos.y, z: pos.z});
  // get_system@5483
  if (reg1.get_system() != planet.3) {
    // get_system@5483
    // travelTo@9069
    travelTo(planet.2.currentShip, reg1.get_system(), null, null, false);
  }
  // closure : <none>@41993
  var getRandomSpherical = reg1.<none>;
  // closure capture
  <construct0>().0 = reg1;
  // closure capture
  <construct0>().1 = getRandomSpherical;
  // closure : <none>@41994
  var getRandomDeposit = (nearestLight: other, _: Bool) -> {
    // isGenerated@8056
    if (!nearestLight.0.res.isGenerated()) {
      return -1;
    }
    if (reg1) {
      // getSize@7218
      var bestPos = nearestLight.1(nearestLight.0.getSize(), reg1);
      // alloc_bytes@14396
      alloc_bytes(4)[0 << 2] = -1;
      0++;
      // allocI32@53
      var best = allocI32(alloc_bytes(4), 1);
      // alloc_bytes@14396
      alloc_bytes(8)[0 << 3] = 0;
      0++;
      // allocF64@57
      var bestDist = allocF64(alloc_bytes(8), 1);
      // closure capture
      <construct0>().0 = bestPos;
      // closure capture
      <construct0>().1 = best;
      // closure capture
      <construct0>().2 = bestDist;
      // closure : <none>@41995
      if (nearestLight.0.res.resources != null) {
        while (nearestLight.0.res.resources.count > 0) {
          reg18++;
          if (new st.PlanetResourceProxy@15393(nearestLight.0.res, 0).s.x == 0) {
            continue;
          }
          (r: other, _: st.PlanetResourceProxy) -> {
            if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
            }
            if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type == 3) {
              var dist = if (r.0 != null) {
                // math_sqrt@15808
                math_sqrt(reg1.s.x - r.0.x * reg1.s.x - r.0.x + reg1.s.y - r.0.y * reg1.s.y - r.0.y + reg1.s.z - r.0.z * reg1.s.z - r.0.z);
              } else {
                null;
              };
              if (r.1.length <= 0) {
              }
              if (r.1.bytes[0 << 2] != -1) {
              }
              if (dist != null) {
                if (r.2.length <= 0) {
                }
                if (r.2.length <= 0) {
                  // __expand@196
                  r.2.__expand(0);
                }
                r.2.bytes[0 << 3] = dist;
                if (r.1.length <= 0) {
                  // __expand@332
                  r.1.__expand(0);
                }
                r.1.bytes[0 << 2] = reg1.id;
              }
            }
          }(new st.PlanetResourceProxy@15393(nearestLight.0.res, 0));
        }
      }
      if (best.length <= 0) {
      }
      return best.bytes[0 << 2];
    }
    // alloc_bytes@14396
    // allocI32@53
    var deposits = allocI32(alloc_bytes(0), 0);
    // closure : <none>@41996
    if (nearestLight.0.res.resources != null) {
      while (nearestLight.0.res.resources.count > 0) {
        reg18++;
        if (new st.PlanetResourceProxy@15393(nearestLight.0.res, 0).s.x == 0) {
          continue;
        }
        deposits.<none>(new st.PlanetResourceProxy@15393(nearestLight.0.res, 0));
      }
    }
    if (deposits.length == 0) {
      return -1;
    }
    // math_floor@619
    if (deposits.length <= math_floor(random() * deposits.length)) {
    }
    return deposits.bytes[0 << 2];
  };
  // getOrbitSize@7220
  var pos = getRandomSpherical(reg1.getOrbitSize([unknown enum variant]), !planet.4);
  // getOrbitalRotation@20782
  var q = getOrbitalRotation(pos, reg1, 0);
  // _setPosOrient@8809
  planet.2.currentShip._setPosOrient(planet.2.currentShip.locationId, {qw: new h3d.Quat@656(new h3d.VectorImpl@664(1 - 2 * q.y * q.y + q.z * q.z, 2 * q.x * q.y + q.z * q.w, 2 * q.x * q.z - q.y * q.w), new h3d.VectorImpl@664(2 * q.x * q.z + q.y * q.w, 2 * q.y * q.z - q.x * q.w, 1 - 2 * q.x * q.x + q.y * q.y)).w, qx: new h3d.Quat@656(new h3d.VectorImpl@664(1 - 2 * q.y * q.y + q.z * q.z, 2 * q.x * q.y + q.z * q.w, 2 * q.x * q.z - q.y * q.w), new h3d.VectorImpl@664(2 * q.x * q.z + q.y * q.w, 2 * q.y * q.z - q.x * q.w, 1 - 2 * q.x * q.x + q.y * q.y)).x, qy: new h3d.Quat@656(new h3d.VectorImpl@664(1 - 2 * q.y * q.y + q.z * q.z, 2 * q.x * q.y + q.z * q.w, 2 * q.x * q.z - q.y * q.w), new h3d.VectorImpl@664(2 * q.x * q.z + q.y * q.w, 2 * q.y * q.z - q.x * q.w, 1 - 2 * q.x * q.x + q.y * q.y)).y, qz: new h3d.Quat@656(new h3d.VectorImpl@664(1 - 2 * q.y * q.y + q.z * q.z, 2 * q.x * q.y + q.z * q.w, 2 * q.x * q.z - q.y * q.w), new h3d.VectorImpl@664(2 * q.x * q.z + q.y * q.w, 2 * q.y * q.z - q.x * q.w, 1 - 2 * q.x * q.x + q.y * q.y)).z, x: pos.x, y: pos.y, z: pos.z});
  if (planet.0) {
    var t = new haxe.Timer@311(100);
    // closure capture
    <construct0>().0 = planet.2;
    // closure capture
    <construct0>().1 = planet.4;
    // closure capture
    <construct0>().2 = planet.5;
    // closure capture
    <construct0>().3 = reg1;
    // closure capture
    <construct0>().4 = getRandomSpherical;
    // closure capture
    <construct0>().5 = getRandomDeposit;
    // closure capture
    <construct0>().6 = t;
    // closure : <none>@41997
    t.run = (_: other) -> {
      // isGenerated@8056
      if (!reg0.3.res.isGenerated()) {
        return;
      }
      // stop@2829
      reg0.6.stop();
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      } else {
        // thrown@23
        throw thrown("Can't access server on client")
      }
      get_value(st.$State.CURRENT_MODE).0.tempPlayer = reg0.0;
      if (reg0.5(!reg0.1) == -1) {
        // getSize@7218
      } else {
        if (reg0.3.res.resources == null) {
          // thrown@23
          throw thrown("Accessing null PlanetResources")
        }
        if (0 <= reg0.5(!reg0.1)) {
        }
        if (reg0.3.res.resources.count <= reg0.5(!reg0.1)) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Accessing resource out of bounds " + reg0.5(!reg0.1) + "; count: " + reg0.3.res.resources.count)
        }
        if (reg0.3.res.resources.staticChunks.array.length <= reg24 >> 7) {
        }
        if (0 <= reg24 && 127) {
        }
        if (128 <= reg24 && 127) {
          // thrown@23
          throw thrown("OOB")
        }
        if (reg0.3.res.resources == null) {
          // thrown@23
          throw thrown("Accessing null PlanetResources")
        }
        if (0 <= reg24) {
        }
        if (reg0.3.res.resources.count <= reg24) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Accessing resource out of bounds " + reg24 + "; count: " + reg0.3.res.resources.count)
        }
        if (reg0.3.res.resources.dynamicChunks.array.length <= reg25 >> 7) {
        }
        if (0 <= reg25 && 127) {
        }
        if (128 <= reg25 && 127) {
          // thrown@23
          throw thrown("OOB")
        }
        // getOrbitalRotation@20782
      }
      // debugFastPlanetWalk@16970
      debugFastPlanetWalk(reg0.2, reg0.3, new h3d.VectorImpl@664(new h3d.VectorImpl@664(reg0.3.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].x, reg0.3.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].y, reg0.3.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].z).x - 1 - 2 * getOrbitalRotation(reg18, reg0.3, 0).y * getOrbitalRotation(reg18, reg0.3, 0).y + getOrbitalRotation(reg18, reg0.3, 0).z * getOrbitalRotation(reg18, reg0.3, 0).z * 70, new h3d.VectorImpl@664(reg0.3.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].x, reg0.3.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].y, reg0.3.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].z).y - 2 * getOrbitalRotation(reg18, reg0.3, 0).x * getOrbitalRotation(reg18, reg0.3, 0).y + getOrbitalRotation(reg18, reg0.3, 0).z * getOrbitalRotation(reg18, reg0.3, 0).w * 70, new h3d.VectorImpl@664(reg0.3.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].x, reg0.3.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].y, reg0.3.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].z).z - 2 * getOrbitalRotation(reg18, reg0.3, 0).x * getOrbitalRotation(reg18, reg0.3, 0).z - getOrbitalRotation(reg18, reg0.3, 0).y * getOrbitalRotation(reg18, reg0.3, 0).w * 70), null, null);
      get_value(st.$State.CURRENT_MODE).0.tempPlayer = get_value(st.$State.CURRENT_MODE).0.tempPlayer;
    };
    // serverRegularUpdate@9062
    planet.2.currentShip.serverRegularUpdate(0);
  }
}

static function <none>(_: Function, _: st.State) {
  reg0(reg1);
}

static function <none>(_: Function, _: st.State, _: hl.Class, _: Function) {
  if (reg3 == null) {
  } else {
    // closure : <none>@41999
  }
  reg0(reg1, reg2, reg3.<none>);
}

// <failed to decompile function <none>@42000>

static function <none>(_: Function, _: st.State) {
  reg0(reg1);
}

static function <none>(_: Function, _: st.State, _: hl.Class, _: Function) {
  if (reg3 == null) {
  } else {
    // closure : <none>@42002
  }
  reg0(reg1, reg2, reg3.<none>);
}

static function <none>(e: other, _: ent.SpaceObject) {
  if (reg1.<field45>() != e.1) {
    // travelTo@9069
    travelTo(e.0.currentShip, reg1.<field45>(), null, null, false);
  }
  if (reg1.planet != null) {
    // getOrbitCoordinates@5495
    var coor = reg1.planet.getOrbitCoordinates(reg1);
    var dsq = 10000;
    // math_acos@16705
    var a = math_acos(1 - dsq / 2 * coor.alt * coor.alt);
    coor.lat = coor.lat - a;
    // math_sqrt@15808
    // math_sin@16701
    // math_cos@16700
    var pos.x = reg1.planet.x + coor.alt + math_sqrt(dsq) * math_sin(coor.lat - a) * math_cos(coor.lon);
    // math_sin@16701
    // math_sin@16701
    var pos.y = reg1.planet.y + coor.alt + math_sqrt(dsq) * math_sin(coor.lat - a) * math_sin(coor.lon);
    // math_cos@16700
    var pos.z = reg1.planet.z + coor.alt + math_sqrt(dsq) * math_cos(coor.lat - a);
  } else {
    // math_sqrt@15808
  }
  var v = new h3d.VectorImpl@664(reg1.x - pos.x * 1 / math_sqrt(0), reg1.y - pos.y * 1 / math_sqrt(0), reg1.z - pos.z * 1 / math_sqrt(0));
  var up = new h3d.VectorImpl@664(reg1.x - reg1.planet.x, reg1.y - reg1.planet.y, reg1.z - reg1.planet.z);
  // _setPosOrient@8809
  e.0.currentShip._setPosOrient(e.0.currentShip.locationId, {qw: new h3d.Quat@656(v, up).w, qx: new h3d.Quat@656(v, up).x, qy: new h3d.Quat@656(v, up).y, qz: new h3d.Quat@656(v, up).z, x: pos.x, y: pos.y, z: pos.z});
  var ep.x = reg1.x;
  var ep.y = reg1.y;
  var ep.z = reg1.z;
  // math_sqrt@15808
  v = new h3d.VectorImpl@664(ep.x - e.0.currentShip.x * 1 / math_sqrt(0), ep.y - e.0.currentShip.y * 1 / math_sqrt(0), ep.z - e.0.currentShip.z * 1 / math_sqrt(0));
  // _setPosOrient@8809
  e.0.currentShip._setPosOrient(e.0.currentShip.locationId, {qw: new h3d.Quat@656(v, new h3d.VectorImpl@664(0, 0, 1)).w, qx: new h3d.Quat@656(v, new h3d.VectorImpl@664(0, 0, 1)).x, qy: new h3d.Quat@656(v, new h3d.VectorImpl@664(0, 0, 1)).y, qz: new h3d.Quat@656(v, new h3d.VectorImpl@664(0, 0, 1)).z, x: ep.x + 100, y: ep.y + 0, z: ep.z + 0});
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

