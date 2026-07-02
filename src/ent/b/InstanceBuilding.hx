// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.InstanceBuilding extends ent.Building {
  var instanceType: other;
  var origin: other;
  var players: hxbit.ArrayProxyData;
  var state: other;
  var roamings: hxbit.ArrayProxyData;
  static var __clid: Int;

  static function getEntrancePosOrient(building: ent.Building, relElevatorPos: other): other {
    if (building.setup == null) {
    }
    // from@19646
    // getSystemPosition@11742
    var entry = building.setup.getSystemPosition(2, null, from([unknown enum variant]));
    if (entry == null) {
      if (building.setup == null) {
      }
      // getSystemPosition@11742
      entry = building.setup.getSystemPosition(20, null, null);
    }
    // getAbsPos@4870
    var entryMatL = entry.getAbsPos(true);
    // check@14
    if (ent.b.$InstanceEntrance.check(building)) {
    }
    var onPlanet = if (null != null) {
      true;
    } else {
      false;
    };
    new h3d.VectorImpl@664(0, 0, 0).x = entryMatL._41;
    new h3d.VectorImpl@664(0, 0, 0).y = entryMatL._42;
    new h3d.VectorImpl@664(0, 0, 0).z = entryMatL._43;
    // getServerGlobalPosition@5631
    var pos = building.getServerGlobalPosition(new h3d.VectorImpl@664(0, 0, 0));
    // toMatrix@4363
    // multiply@4170
    new h3d.MatrixImpl@649().multiply(entryMatL, building.().toMatrix(null));
    // getDirection@4186
    var dir = new h3d.MatrixImpl@649().getDirection();
    if (onPlanet) {
    } else {
      // math_sqrt@15808
    }
    var up = new h3d.VectorImpl@664(building.x - building.planet.x * 1 / math_sqrt(0), building.y - building.planet.y * 1 / math_sqrt(0), building.z - building.planet.z * 1 / math_sqrt(0));
    up = new h3d.VectorImpl@664(0, 0, 1);
    if (relElevatorPos != null) {
      if (building.setup == null) {
      }
      new h3d.VectorImpl@664(0, 0, 0).x = entryMatL._41;
      new h3d.VectorImpl@664(0, 0, 0).y = entryMatL._42;
      new h3d.VectorImpl@664(0, 0, 0).z = entryMatL._43;
      // getClosestSpecialProp@11747
      var elevatorPrefab = building.setup.getClosestSpecialProp(20, new h3d.VectorImpl@664(0, 0, 0));
      if (elevatorPrefab != null) {
        // getAbsPos@4870
        var elevatorMatL = elevatorPrefab.getAbsPos(true);
        // toMatrix@4363
        var entranceMat = building.().toMatrix(null);
        entranceMat._41 = building.x;
        entranceMat._42 = building.y;
        entranceMat._43 = building.z;
        var elevatorMat = new h3d.MatrixImpl@649();
        // multiply@4170
        elevatorMat.multiply(elevatorMatL, entranceMat);
        pos = new h3d.VectorImpl@664(relElevatorPos.x * elevatorMat._11 + relElevatorPos.y * elevatorMat._21 + relElevatorPos.z * elevatorMat._31 + elevatorMat._41, relElevatorPos.x * elevatorMat._12 + relElevatorPos.y * elevatorMat._22 + relElevatorPos.z * elevatorMat._32 + elevatorMat._42, relElevatorPos.x * elevatorMat._13 + relElevatorPos.y * elevatorMat._23 + relElevatorPos.z * elevatorMat._33 + elevatorMat._43);
        dir = new h3d.VectorImpl@664(1 - 2 * relElevatorPos.qy * relElevatorPos.qy + relElevatorPos.qz * relElevatorPos.qz * elevatorMat._11 + 2 * relElevatorPos.qx * relElevatorPos.qy + relElevatorPos.qz * relElevatorPos.qw * elevatorMat._21 + 2 * relElevatorPos.qx * relElevatorPos.qz - relElevatorPos.qy * relElevatorPos.qw * elevatorMat._31, 1 - 2 * relElevatorPos.qy * relElevatorPos.qy + relElevatorPos.qz * relElevatorPos.qz * elevatorMat._12 + 2 * relElevatorPos.qx * relElevatorPos.qy + relElevatorPos.qz * relElevatorPos.qw * elevatorMat._22 + 2 * relElevatorPos.qx * relElevatorPos.qz - relElevatorPos.qy * relElevatorPos.qw * elevatorMat._32, 1 - 2 * relElevatorPos.qy * relElevatorPos.qy + relElevatorPos.qz * relElevatorPos.qz * elevatorMat._13 + 2 * relElevatorPos.qx * relElevatorPos.qy + relElevatorPos.qz * relElevatorPos.qw * elevatorMat._23 + 2 * relElevatorPos.qx * relElevatorPos.qz - relElevatorPos.qy * relElevatorPos.qw * elevatorMat._33);
        if (onPlanet) {
          up = new h3d.VectorImpl@664(2 * relElevatorPos.qx * relElevatorPos.qz + relElevatorPos.qy * relElevatorPos.qw * elevatorMat._11 + 2 * relElevatorPos.qy * relElevatorPos.qz - relElevatorPos.qx * relElevatorPos.qw * elevatorMat._21 + 1 - 2 * relElevatorPos.qx * relElevatorPos.qx + relElevatorPos.qy * relElevatorPos.qy * elevatorMat._31, 2 * relElevatorPos.qx * relElevatorPos.qz + relElevatorPos.qy * relElevatorPos.qw * elevatorMat._12 + 2 * relElevatorPos.qy * relElevatorPos.qz - relElevatorPos.qx * relElevatorPos.qw * elevatorMat._22 + 1 - 2 * relElevatorPos.qx * relElevatorPos.qx + relElevatorPos.qy * relElevatorPos.qy * elevatorMat._32, 2 * relElevatorPos.qx * relElevatorPos.qz + relElevatorPos.qy * relElevatorPos.qw * elevatorMat._13 + 2 * relElevatorPos.qy * relElevatorPos.qz - relElevatorPos.qx * relElevatorPos.qw * elevatorMat._23 + 1 - 2 * relElevatorPos.qx * relElevatorPos.qx + relElevatorPos.qy * relElevatorPos.qy * elevatorMat._33);
        }
      } else {
        if (building.inf != null) {
        }
        if (null == null) {
        }
        // __add__@21
        new dynobj@10325()["fileName"] = "src/ent/b/InstanceBuilding.hx";
        new dynobj@10325()["lineNumber"] = 257;
        new dynobj@10325()["className"] = "ent.b.InstanceBuilding";
        new dynobj@10325()["methodName"] = "getEntrancePosOrient";
        trace("WARNING: Elevator prefab not found in setup of " + null);
      }
    }
    return {qw: new h3d.Quat@656(dir, up).w, qx: new h3d.Quat@656(dir, up).x, qy: new h3d.Quat@656(dir, up).y, qz: new h3d.Quat@656(dir, up).z, x: pos.x, y: pos.y, z: pos.z};
  }

  static function isPublicInstance(kind: <none>): Bool {
    // get@532
    var inf = $Data.instance.byId.get(kind);
    if (inf.type != 0) {
      if (inf.type == 1) {
      }
    }
    if (!$Main.PREFS.publicInstances) {
    }
    return true;
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.InstanceBuilding) {
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    // set_instanceType@9616
    // doUnserialize@28316
    var __e = doUnserialize(__ctx);
    // set_origin@9619
    if (!__ctx.forSave) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg16++;
          var e0 = __ctx.usedStructs(st.$Player, st.$Player.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_players@9622
    }
    // doUnserialize@28317
    __e = doUnserialize(__ctx);
    // set_state@9625
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg16++;
        e0 = __ctx.usedStructs(ent.$Roaming, ent.$Roaming.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_roamings@9628
  }

  static function __constructor__(origin: ent.b.InstanceBuilding, instKind: other, _: <none>) {
    this.state = [unknown enum variant];
    // set_origin@9619
    // fromKind@811
    // set_instanceType@9616
    switch (origin.constructorIndex) {
      case 0:
        var e = origin.0;
        var parent = e;
      case 1:
        var s = origin.0;
        parent = s;
    }
    // __constructor__@5702
    __constructor__(this, parent, "InstanceBuilding", null);
    // getClass@15771
    if (getClass(this) == ent.b.$InstanceBuilding) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.InstanceBuilding) {
    // addInt64@5123
    __ctx.addInt64(__this.instanceType);
    // set@533
    __ctx.usedEnums.set("ent.b.InstanceOrigin", true);
    // doSerialize@28314
    doSerialize(__ctx, __this.origin);
    if (!__ctx.forSave) {
      if (__this.players == null) {
      }
      if (__this.players.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.players.array.length + 1);
        while (__this.players.array.length > 0) {
          if (__this.players.array.length <= 0) {
          }
          0++;
          if (__this.players.array.array[0] == null) {
          }
          if (__this.players.array.array[0]. == null) {
            __this.players.array.array[0]. = __this.players.array.array[0];
          }
          __ctx.input(__this.players.array.array[0]);
        }
      }
    }
    // set@533
    __ctx.usedEnums.set("ent.b.InstanceState", true);
    // doSerialize@28315
    doSerialize(__ctx, __this.state);
    if (__this.roamings == null) {
    }
    if (__this.roamings.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.roamings.array.length + 1);
      while (__this.roamings.array.length > 0) {
        if (__this.roamings.array.length <= 0) {
        }
        0++;
        if (__this.roamings.array.array[0] == null) {
        }
        if (__this.roamings.array.array[0]. == null) {
          __this.roamings.array.array[0]. = __this.roamings.array.array[0];
        }
        __ctx.input(__this.roamings.array.array[0]);
      }
    }
  }

  function get_isCompleted(): Bool {
    if (this.state == [unknown enum variant]) {
    }
    return false;
  }

  function getLootStatus(): other {
    var max = 0;
    var count = 0;
    if (this.elements == null) {
    }
    while (this.elements.array.length > 0) {
      reg7++;
      if (this.elements.array.length <= 0) {
        var e = null;
      }
      e = this.elements.array.array[0];
      // check@14
      if (ent.$Chest.check(e)) {
        var c = e;
      }
      c = null;
      if (c == null) {
        continue;
      }
      // get_loot@892
      var loot = get_loot(c.inf.props);
      if (loot != null) {
        if (!loot.props.forcePrimaryItem) {
        }
        if (loot.props.flags && 1 << 2 != 0) {
          max++;
          // isEmpty@7135
          if (c.storage.isEmpty()) {
            count++;
          }
        }
      }
    }
    return {count: count, max: max};
  }

  function useBatcher(): Bool {
    return true;
  }

  function get_instance(): other {
    // get@809
    return get(this.instanceType);
  }

  function networkAllow(prop: Int, client: Int, _: other): Bool {
    if (mode == 1) {
      if (this.players == null) {
      }
      while (this.players.array.length > 0) {
        reg5++;
        if (this.players.array.length <= 0) {
          var p = null;
        }
        p = this.players.array.array[0];
        if (p == client) {
          return true;
        }
      }
      return false;
    }
    // networkAllow@5488
    return this.networkAllow(mode, prop, client);
  }

  function getName(): <none> {
    // get_instance@9585
    return this.get_instance().name;
  }

  function allowAccess(_: st.Player): Bool {
    if (p.persona.location.constructorIndex == 3) {
      var b = p.persona.location.0;
      if (b == this) {
        // contains@73
      }
      if (this.players.array.contains(p)) {
      }
      return false;
    }
    return false;
  }

  function initInteractive() {}

  function getAmbiance(): hrt.prefab.Resource {
    // get_instance@9585
    if (this.get_instance().props.ambiance != null) {
      // get_instance@9585
      // load@14468
      // toPrefab@11790
      return load(this.get_instance().props.ambiance).toPrefab();
    }
    return null;
  }

  function switchState(_: other) {
    // set_state@9625
  }

  function init() {
    // init@5635
    this.init();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // initEntities@9593
      this.initEntities();
    }
  }

  function initEntities() {
    if (this.roamings.array.length > 0) {
      return;
    }
    if (this.setup == null) {
      // initPrefab@5375
    }
    // getSystemPositions@11741
    while (this.setup.getSystemPositions(21, null, null).length > 0) {
      if (this.setup.getSystemPositions(21, null, null).length <= 0) {
        var p = null;
      }
      p = this.setup.getSystemPositions(21, null, null).array[0];
      0++;
      var sp = p.props;
      if (sp != null) {
      }
      if (null != null) {
        var id = null.roaming;
      }
      id = null;
      if (id != null) {
        // set_enableReplication@5001
        // getAbsPos@4870
        var abs = p.getAbsPos(true);
        var r = new ent.Roaming@2426(id, this, [missing expr]);
        // set_instanceID@5367
        // getDirection@4186
        // initPosOrient@13264
        r.initPosOrient({qw: new h3d.Quat@656(abs.getDirection(), null).w, qx: new h3d.Quat@656(abs.getDirection(), null).x, qy: new h3d.Quat@656(abs.getDirection(), null).y, qz: new h3d.Quat@656(abs.getDirection(), null).z, x: abs._41, y: abs._42, z: abs._43});
        // push@64
        if (this.roamings.obj != null) {
        }
      }
    }
  }

  function initClient() {
    // alloc_array@333
    // <none>@334
    var roamings = <none>(alloc_array([missing expr], 0));
    if (this.setup == null) {
      // initPrefab@5375
    }
    // getSystemPositions@11741
    while (this.setup.getSystemPositions(21, null, null).length > 0) {
      if (this.setup.getSystemPositions(21, null, null).length <= 0) {
        var p = null;
      }
      p = this.setup.getSystemPositions(21, null, null).array[0];
      0++;
      // locatePrefab@5436
      var r = this.locatePrefab(p);
      if (r != null) {
        // push@64
      }
    }
    while (roamings.length > 0) {
      if (roamings.length <= 0) {
        r = null;
      }
      r = roamings.array[0];
      0++;
      if (r != null) {
        if (r.parent != null) {
          // removeChild@3915
          r.parent.removeChild(r);
        }
      }
    }
  }

  function initData() {
    // initData@5064
    reg1.initData();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // isCurrentServer@5430
      if (reg1.isCurrentServer()) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        } else {
          // thrown@23
          throw thrown("Can't access server on client")
        }
        // allocInstance@12783
        // set_instanceID@5367
        if (reg1.roamings == null) {
        }
        while (reg1.roamings.array.length > 0) {
          reg8++;
          if (reg1.roamings.array.length <= 0) {
          }
          // set_instanceID@5367
        }
      }
    }
  }

  function initObject() {
    // initObject@5640
    this.initObject();
    // initHoles@9598
    this.initHoles();
  }

  function finishInstance__impl() {
    if (this.state == [unknown enum variant]) {
      // switchState@9591
      this.switchState([unknown enum variant]);
    }
  }

  function initHoles() {
    // alloc_array@333
    // <none>@334
    var wallMeshes = <none>(alloc_array([missing expr], 0));
    if (this.setup == null) {
      // initPrefab@5375
    }
    // get@532
    if (this.setup.tagged.get("Wall") != null) {
    } else {
      // alloc_array@333
      // <none>@334
    }
    while (<none>(alloc_array([missing expr], 0)).length > 0) {
      if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        var p = null;
      }
      p = <none>(alloc_array([missing expr], 0)).array[0];
      0++;
      // locatePrefab@5436
      var obj = this.locatePrefab(p);
      if (obj != null) {
        // isOfType@387
        if (isOfType(obj, h3d.scene.$Mesh)) {
          // getBounds@3903
          var b = obj.getBounds(null, null);
          // push@64
        }
      }
    }
    if (this.setup == null) {
      // initPrefab@5375
    }
    // get@2580
    if (this.setup.positions.get(18) != null) {
    } else {
      // alloc_array@333
      // <none>@334
    }
    while (<none>(alloc_array([missing expr], 0)).length > 0) {
      if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        var h = null;
      }
      h = <none>(alloc_array([missing expr], 0)).array[0];
      0++;
      // locatePrefab@5436
      var hobj = this.locatePrefab(h);
      if (hobj == null) {
        continue;
      }
      // getBounds@3903
      b = hobj.getBounds(null, null);
      hobj.flags = hobj.flags && 2 ^ -1;
      while (wallMeshes.length > 0) {
        if (wallMeshes.length <= 0) {
          var m = null;
        }
        m = wallMeshes.array[0];
        0++;
        if (m.b.xMin <= b.xMax) {
          if (m.b.yMin <= b.yMax) {
            if (m.b.zMin <= b.zMax) {
              if (b.xMin <= m.b.xMax) {
                if (b.yMin <= m.b.yMax) {
                  if (b.zMin <= m.b.zMax) {
                    var sh = new prefab.HoleShader@20799();
                    // getInvPos@3902
                    sh.holeModelViewInverse__ = hobj.getInvPos();
                    while (m.m.name().length > 0) {
                      if (m.m.name().length <= 0) {
                        m = null;
                      }
                      m = m.m.name().array[0];
                      0++;
                      // addShader@3472
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }

  function clientEnter() {
    if (this.obj != null) {
      // initElements@5638
      this.initElements();
      // initClient@9594
      this.initClient();
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      get_value(st.$State.CURRENT_MODE).0.computeStatic = true;
    }
  }

  function clientLeave() {
    // initElements@5638
    this.initElements();
  }

  function enter__impl(_: other) {
    // getPlayer@5073
    var p = this.getPlayer();
    // get_instance@9585
    // isInstanceComplete@11397
    if (p.progress.isInstanceComplete(this.get_instance().id)) {
      // get_instance@9585
      var target = this.get_instance().props.finishedInstance;
      if (target != null) {
        // get_value@15807
        switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
          case 0:
          case 1:
        }
        // getService@12765
        // enterInstance@16989
        get_value(st.$State.CURRENT_MODE).0.state.getService(st.service.$EnterLeave).enterInstance(this.origin, target, opt);
      }
      return;
    }
    var persona = p.persona;
    if (p.progress.currentInstanceVars != null) {
    }
    // get_instance@9585
    if (this.get_instance() != null) {
      // toInt@812
    }
    if (null != null) {
      // set_currentInstanceVars@11513
    }
    // setLocation@10087
    persona.setLocation(InInstance(this));
    // set_instanceID@5367
    // moveToEntrance@9602
    this.moveToEntrance(persona, opt);
    // isInReplayableInstance@6907
    if (p.isInReplayableInstance()) {
      // backupStart@11418
      p.progress.backupStart();
    }
    // addPlayer@9604
    this.addPlayer(p);
  }

  function moveToEntrance(opt: ent.Persona, _: other) {
    if (opt != null) {
    }
    // getEntrancePosOrient@10555
    // _setPosOrient@8809
    persona._setPosOrient(persona.locationId, getEntrancePosOrient(this, null));
  }

  function leaveInstance__impl(_: other): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    if (p.persona.location.constructorIndex == 3) {
      var b = p.persona.location.0;
      if (b == this) {
        // alloc_array@333
        // <none>@334
        var removeList = <none>(alloc_array([missing expr], 0));
        var i = new haxe.iterators.ArrayIterator@8845([missing expr]);
        while (i.hasNext()) {
          i = i.next();
          // isType@6650
          if (i.it.isType("InstanceItem")) {
            // push@64
          }
          if (this.state == [unknown enum variant]) {
            // fromKind@811
            if (fromKind(this.inf.props.deleteInstance) == this.instanceType) {
              // push@64
            }
          }
        }
        while (removeList.length > 0) {
          if (removeList.length <= 0) {
            i = null;
          }
          i = removeList.array[0];
          0++;
          // consume@7145
          p.storage.consume(i.it, i.count);
        }
        // isInReplayableInstance@6907
        var isReplayable = p.isInReplayableInstance();
        if (isReplayable) {
          if (p.progress.backup != null) {
            if (this.state == [unknown enum variant]) {
              // backupDrop@11420
              p.progress.backupDrop();
            } else {
              // backupRestore@11421
              p.progress.backupRestore();
            }
          }
        }
        switch (this.origin.constructorIndex) {
          case 0:
            var entrance = this.origin.0;
            // setLocation@10087
            p.persona.setLocation(PlanetWalk(entrance.planet));
            // getEntrancePosOrient@10555
            // _setPosOrient@8809
            p.persona._setPosOrient(p.persona.locationId, getEntrancePosOrient(entrance, relElevatorPos));
          case 1:
            var station = this.origin.0;
            // getDockRoomId@9487
            // teleportTo@9521
            station.teleportTo(station.getDockRoomId(p), null, null);
        }
        // remove@74
        if (this.players.array.remove(p)) {
          if (this.players.obj != null) {
          }
        }
        if (this.state == [unknown enum variant]) {
          // get_instance@9585
          // event@6967
          p.event(CompleteInstance(this.get_instance().id));
        }
      } else {
        // notify@6924
        notify(p, "GameplayInstance", "NotInInstance", null, null);
        return false;
      }
    } else {
      // notify@6924
      notify(p, "GameplayInstance", "NotInInstance", null, null);
      return false;
    }
    if (this.players.array.length == 0) {
      // remove@5078
      this.remove();
    }
    return true;
  }

  function addPlayer(_: st.Player) {
    // contains@73
    if (!this.players.array.contains(p)) {
      // push@64
      if (this.players.obj != null) {
      }
    }
  }

  function getUnits(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var units = <none>(alloc_array([missing expr], 0));
    if (this.roamings == null) {
    }
    while (this.roamings.array.length > 0) {
      reg9++;
      if (this.roamings.array.length <= 0) {
        var r = null;
      }
      r = this.roamings.array.array[0];
      // push@64
    }
    if (this.players == null) {
    }
    while (this.players.array.length > 0) {
      reg9++;
      if (this.players.array.length <= 0) {
        var p = null;
      }
      p = this.players.array.array[0];
      // push@64
    }
    return units;
  }

  function adminSwitchInstanceState__impl(_: other): Bool {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // getPlayer@5073
    var p = this.getPlayer();
    if (p.persona.location.constructorIndex == 3) {
      var e = p.persona.location.0;
      // switchState@9591
      this.switchState(st);
      return true;
    }
    return false;
  }

  function getModel(): hxd.res.Resource {
    // get_instance@9585
    // load@14468
    return load(this.get_instance().props.prefab);
  }

  function getCLID(): Int {
    return ent.b.$InstanceBuilding.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5673
    this.serialize(__ctx);
    // doSerialize@10556
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5674
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // push@64
    if (!true) {
      // push@64
      // push@64
    }
    // push@64
    // push@64
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.b.$InstanceBuilding.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5675
    this.markReferences(mark, from);
    if (this.origin != null) {
      // doMarkReferences@28328
      doMarkReferences(this.origin, mark, from);
    }
    if (this.players != null) {
      if (this.players == null) {
      }
      while (this.players.array.length > 0) {
        reg5++;
        if (this.players.array.length <= 0) {
          var __val = null;
        }
        __val = this.players.array.array[0];
        if (__val != null) {
          // markReferences@6925
          __val.markReferences(mark, from);
        }
      }
    }
    if (this.state != null) {
      // doMarkReferences@28329
      doMarkReferences(this.state, mark, from);
    }
    if (this.roamings != null) {
      if (this.roamings == null) {
      }
      while (this.roamings.array.length > 0) {
        reg5++;
        if (this.roamings.array.length <= 0) {
          __val = null;
        }
        __val = this.roamings.array.array[0];
        if (__val != null) {
          // markReferences@13282
          __val.markReferences(mark, from);
        }
      }
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5676
    this.clearReferences(mark);
    // doClearReferences@28330
    var _e = doClearReferences(this.origin, mark);
    if (_e != this.origin) {
      // set_origin@9619
    }
    var __arr = this.players;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          var __val = null;
        }
        __val = __arr.array.array[0];
        var i = 0;
        i++;
        if (__val != null) {
          if (__val.__mark && -2147483648 != 0) {
            if (__arr.array.length <= i) {
              // __expand@84
              __arr.array.__expand(i);
            }
            __arr.array.array[i] = null;
            if (__arr.obj != null) {
            }
          }
          // clearReferences@7001
          __val.clearReferences(mark);
        }
      }
    }
    // doClearReferences@28331
    _e = doClearReferences(this.state, mark);
    if (_e != this.state) {
      // set_state@9625
    }
    __arr = this.roamings;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          __val = null;
        }
        __val = __arr.array.array[0];
        i = 0;
        i++;
        if (__val != null) {
          if (__val.__mark && -2147483648 != 0) {
            if (__arr.array.length <= i) {
              // __expand@84
              __arr.array.__expand(i);
            }
            __arr.array.array[i] = null;
            if (__arr.obj != null) {
            }
          }
          // clearReferences@13283
          __val.clearReferences(mark);
        }
      }
    }
  }

  function unserializeInit() {
    // unserializeInit@5677
    this.unserializeInit();
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_players@9622
    // set_state@9625
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_roamings@9628
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5678
    this.unserialize(__ctx);
    // doUnserialize@10557
    doUnserialize(__ctx, this);
  }

  function __net_mark_instanceType(_: other): other {
    if (this.instanceType != v) {
      // networkSetBit@5031
      this.networkSetBit(10);
    }
    return v;
  }

  function set_instanceType(_: other): other {
    if (this.instanceType != v) {
      // networkSetBit@5031
      this.networkSetBit(10);
    }
    this.instanceType = v;
    return v;
  }

  function get_networkPropInstanceType(): Int {
    return 10;
  }

  function __net_mark_origin(_: other): other {
    // type_enum_eq@16377
    if (!type_enum_eq(this.origin, v)) {
      // networkSetBit@5031
      this.networkSetBit(11);
    }
    return v;
  }

  function set_origin(_: other): other {
    // type_enum_eq@16377
    if (!type_enum_eq(this.origin, v)) {
      // networkSetBit@5031
      this.networkSetBit(11);
    }
    this.origin = v;
    return v;
  }

  function get_networkPropOrigin(): Int {
    return 11;
  }

  function __net_mark_players(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.players != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 12);
      }
    }
    return v;
  }

  function set_players(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.players != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 12);
      }
    }
    this.players = v;
    return v;
  }

  function get_networkPropPlayers(): Int {
    return 12;
  }

  function __net_mark_state(_: other): other {
    // type_enum_eq@16377
    if (!type_enum_eq(this.state, v)) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    return v;
  }

  function set_state(_: other): other {
    // type_enum_eq@16377
    if (!type_enum_eq(this.state, v)) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    this.state = v;
    return v;
  }

  function get_networkPropState(): Int {
    return 13;
  }

  function __net_mark_roamings(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.roamings != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 14);
      }
    }
    return v;
  }

  function set_roamings(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.roamings != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 14);
      }
    }
    this.roamings = v;
    return v;
  }

  function get_networkPropRoamings(): Int {
    return 14;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@5686
        this.networkSetBitCond(b);
      case 10:
        // networkSetBit@5031
        this.networkSetBit(10);
      case 11:
        // networkSetBit@5031
        this.networkSetBit(11);
      case 12:
        // networkSetBit@5031
        this.networkSetBit(12);
      case 13:
        // networkSetBit@5031
        this.networkSetBit(13);
      case 14:
        // networkSetBit@5031
        this.networkSetBit(14);
    }
  }

  function finishInstance() {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9586
      if (!this.networkAllow(1, 4, this.__host.self.ownerObject)) {
        // networkGetName@9642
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, null)) {
          continue;
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, null));
      }
      return;
    }
    // finishInstance__impl@9597
    this.finishInstance__impl();
  }

  function enter(_: other) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9586
      if (!this.networkAllow(1, 5, this.__host.self.ownerObject)) {
        // networkGetName@9642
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 5, null)) {
          continue;
        }
        if (opt == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        if (opt.relElevatorPos != null) {
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(0 || 1 + 1);
        if (0 || 1 && 1 != 0) {
          if (opt.relElevatorPos == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(0 + 1);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(opt.relElevatorPos.qw);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(opt.relElevatorPos.qx);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(opt.relElevatorPos.qy);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(opt.relElevatorPos.qz);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(opt.relElevatorPos.x);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(opt.relElevatorPos.y);
          // addFloat@5124
          this.__host.clients.array[0].ctx.addFloat(opt.relElevatorPos.z);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 5, null));
      }
      return;
    }
    // enter__impl@9601
    this.enter__impl(opt);
  }

  function leaveInstance(onResult: other, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9586
      if (!this.networkAllow(1, 6, this.__host.self.ownerObject)) {
        // networkGetName@9642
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
      // closure : <none>@28332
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
        if (relElevatorPos == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(0 + 1);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(relElevatorPos.qw);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(relElevatorPos.qx);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(relElevatorPos.qy);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(relElevatorPos.qz);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(relElevatorPos.x);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(relElevatorPos.y);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(relElevatorPos.z);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, onResult.<none>.<none>));
      }
      return;
    }
    // leaveInstance__impl@9603
    var _v = this.leaveInstance__impl(relElevatorPos);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function adminSwitchInstanceState(onResult: other, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9586
      if (!this.networkAllow(1, 7, this.__host.self.ownerObject)) {
        // networkGetName@9642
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
      // closure : <none>@28333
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
        // set@533
        this.__host.clients.array[0].ctx.usedEnums.set("ent.b.InstanceState", true);
        // doSerialize@28315
        doSerialize(this.__host.clients.array[0].ctx, st);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, onResult.<none>.<none>));
      }
      return;
    }
    // adminSwitchInstanceState__impl@9606
    var _v = this.adminSwitchInstanceState__impl(st);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5690
    this.networkFlush(ctx);
    if (b1 && 1024 != 0) {
      // addInt64@5123
      ctx.addInt64(this.instanceType);
    }
    if (b1 && 2048 != 0) {
      // set@533
      ctx.usedEnums.set("ent.b.InstanceOrigin", true);
      // doSerialize@28314
      doSerialize(ctx, this.origin);
    }
    if (b1 && 4096 != 0) {
      if (this.players == null) {
      }
      if (this.players.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.players.array.length + 1);
        while (this.players.array.length > 0) {
          if (this.players.array.length <= 0) {
          }
          0++;
          if (this.players.array.array[0] == null) {
          }
          if (this.players.array.array[0]. == null) {
            this.players.array.array[0]. = this.players.array.array[0];
          }
          ctx.input(this.players.array.array[0]);
        }
      }
    }
    if (b1 && 8192 != 0) {
      // set@533
      ctx.usedEnums.set("ent.b.InstanceState", true);
      // doSerialize@28315
      doSerialize(ctx, this.state);
    }
    if (b1 && 16384 != 0) {
      if (this.roamings == null) {
      }
      if (this.roamings.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.roamings.array.length + 1);
        while (this.roamings.array.length > 0) {
          if (this.roamings.array.length <= 0) {
          }
          0++;
          if (this.roamings.array.array[0] == null) {
          }
          if (this.roamings.array.array[0]. == null) {
            this.roamings.array.array[0]. = this.roamings.array.array[0];
          }
          ctx.input(this.roamings.array.array[0]);
        }
      }
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5691
    this.networkSync(ctx);
    if (this.__bits1 && 1024 != 0) {
      this.__host.isSyncingProperty = 10;
      // getInt64@362
      ctx.inPos = ctx.inPos + 8;
      var v1 = ctx.input.getInt64(ctx.inPos);
      // set_instanceType@9616
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 2048 != 0) {
      this.__host.isSyncingProperty = 11;
      // doUnserialize@28316
      var __e = doUnserialize(ctx);
      // set_origin@9619
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4096 != 0) {
      this.__host.isSyncingProperty = 12;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg16++;
          var e0 = ctx.usedStructs(st.$Player, st.$Player.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_players@9622
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8192 != 0) {
      this.__host.isSyncingProperty = 13;
      // doUnserialize@28317
      __e = doUnserialize(ctx);
      // set_state@9625
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16384 != 0) {
      this.__host.isSyncingProperty = 14;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg16++;
          e0 = ctx.usedStructs(ent.$Roaming, ent.$Roaming.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_roamings@9628
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5692
    var mask = this.getVisibilityMask(groups) || 31744;
    return mask;
  }

  function getNoSaveMask(): other {
    var mask = 0 << 32 || 4096 && haxe._Int64.$Int64_Impl_.MASK;
    // getNoSaveMask@5466
    mask = mask || this.getNoSaveMask();
    return mask;
  }

  function networkInitProxys() {
    // networkInitProxys@5014
    this.networkInitProxys();
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_players@9622
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_roamings@9628
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (4 > __id) {
      // networkRPC@5693
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    switch (__id) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Unknown RPC identifier " + __id)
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
            // networkAllow@9586
          }
        }
        if (!this.networkAllow(1, 4, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // finishInstance__impl@9597
        this.finishInstance__impl();
      case 5:
        var opt = null;
        // getInt@5133
        var fbits = __ctx.getInt();
        opt = if (fbits == 0) {
          null;
        } else {
          fbits--;
          var relElevatorPos_ = null;
          if (fbits && 1 != 0) {
            // getInt@5133
            fbits = __ctx.getInt();
            var v1 = if (fbits == 0) {
              null;
            } else {
              fbits--;
              // getFloat@358
              var qw_ = __ctx.input.getFloat(__ctx.inPos);
              __ctx.inPos = __ctx.inPos + 4;
              // getFloat@358
              var qx_ = __ctx.input.getFloat(__ctx.inPos);
              __ctx.inPos = __ctx.inPos + 4;
              // getFloat@358
              var qy_ = __ctx.input.getFloat(__ctx.inPos);
              __ctx.inPos = __ctx.inPos + 4;
              // getFloat@358
              var qz_ = __ctx.input.getFloat(__ctx.inPos);
              __ctx.inPos = __ctx.inPos + 4;
              // getFloat@358
              var x_ = __ctx.input.getFloat(__ctx.inPos);
              __ctx.inPos = __ctx.inPos + 4;
              // getFloat@358
              var y_ = __ctx.input.getFloat(__ctx.inPos);
              __ctx.inPos = __ctx.inPos + 4;
              // getFloat@358
              var z_ = __ctx.input.getFloat(__ctx.inPos);
              __ctx.inPos = __ctx.inPos + 4;
              {qw: qw_, qx: qx_, qy: qy_, qz: qz_, x: x_, y: y_, z: z_};
            };
            relElevatorPos_ = v1;
          }
          {relElevatorPos: relElevatorPos_};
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
            // networkAllow@9586
          }
        }
        if (!this.networkAllow(1, 5, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // enter__impl@9601
        this.enter__impl(opt);
      case 6:
        var relElevatorPos = null;
        // getInt@5133
        fbits = __ctx.getInt();
        var v0 = if (fbits == 0) {
          null;
        } else {
          fbits--;
          // getFloat@358
          qw_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          qx_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          qy_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          qz_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          x_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          y_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          z_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          {qw: qw_, qx: qx_, qy: qy_, qz: qz_, x: x_, y: y_, z: z_};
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
            // networkAllow@9586
          }
        }
        if (!this.networkAllow(1, 6, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // leaveInstance__impl@9603
        var result = this.leaveInstance__impl(v0);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 7:
        var st = null;
        // doUnserialize@28317
        var __e = doUnserialize(__ctx);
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
            // networkAllow@9586
          }
        }
        if (!this.networkAllow(1, 7, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminSwitchInstanceState__impl@9606
        result = this.adminSwitchInstanceState__impl(__e);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5694
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = {name: "qw", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[1] = {name: "qx", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[2] = {name: "qy", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[3] = {name: "qz", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[4] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[5] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[6] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 1)[0] = {name: "relElevatorPos", opt: false, type: PObj(<none>(alloc_array([missing expr], 7)))};
    // <none>@334
    alloc_array([missing expr], 1)[0] = PObj(<none>(alloc_array([missing expr], 1)));
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 7)[0] = {name: "qw", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[1] = {name: "qx", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[2] = {name: "qy", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[3] = {name: "qz", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[4] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[5] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 7)[6] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 1)[0] = PObj(<none>(alloc_array([missing expr], 7)));
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PEnum("ent.b.InstanceState");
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
    if (10 > id) {
      // networkGetName@5695
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "instanceType";
        return "origin";
        return "players";
        return "state";
        return "roamings";
        return "finishInstance";
        return "enter";
        return "leaveInstance";
        return "adminSwitchInstanceState";
    }
  }
}

class ent.b.$InstanceOrigin extends hl.Enum {

  dynamic function Station(): other {
    return Station(reg0);
  }

  dynamic function Entrance(_: Int): other {
    return Entrance(reg0, reg1);
  }
}

class ent.b.$InstanceBuilding extends hl.Class {
  var __clid: Int;

  dynamic function getEntrancePosOrient(relElevatorPos: other): other {
    if (building.setup == null) {
    }
    // from@19646
    // getSystemPosition@11742
    var entry = building.setup.getSystemPosition(2, null, from([unknown enum variant]));
    if (entry == null) {
      if (building.setup == null) {
      }
      // getSystemPosition@11742
      entry = building.setup.getSystemPosition(20, null, null);
    }
    // getAbsPos@4870
    var entryMatL = entry.getAbsPos(true);
    // check@14
    if (ent.b.$InstanceEntrance.check(building)) {
    }
    var onPlanet = if (null != null) {
      true;
    } else {
      false;
    };
    new h3d.VectorImpl@664(0, 0, 0).x = entryMatL._41;
    new h3d.VectorImpl@664(0, 0, 0).y = entryMatL._42;
    new h3d.VectorImpl@664(0, 0, 0).z = entryMatL._43;
    // getServerGlobalPosition@5631
    var pos = building.getServerGlobalPosition(new h3d.VectorImpl@664(0, 0, 0));
    // toMatrix@4363
    // multiply@4170
    new h3d.MatrixImpl@649().multiply(entryMatL, building.().toMatrix(null));
    // getDirection@4186
    var dir = new h3d.MatrixImpl@649().getDirection();
    if (onPlanet) {
    } else {
      // math_sqrt@15808
    }
    var up = new h3d.VectorImpl@664(building.x - building.planet.x * 1 / math_sqrt(0), building.y - building.planet.y * 1 / math_sqrt(0), building.z - building.planet.z * 1 / math_sqrt(0));
    up = new h3d.VectorImpl@664(0, 0, 1);
    if (relElevatorPos != null) {
      if (building.setup == null) {
      }
      new h3d.VectorImpl@664(0, 0, 0).x = entryMatL._41;
      new h3d.VectorImpl@664(0, 0, 0).y = entryMatL._42;
      new h3d.VectorImpl@664(0, 0, 0).z = entryMatL._43;
      // getClosestSpecialProp@11747
      var elevatorPrefab = building.setup.getClosestSpecialProp(20, new h3d.VectorImpl@664(0, 0, 0));
      if (elevatorPrefab != null) {
        // getAbsPos@4870
        var elevatorMatL = elevatorPrefab.getAbsPos(true);
        // toMatrix@4363
        var entranceMat = building.().toMatrix(null);
        entranceMat._41 = building.x;
        entranceMat._42 = building.y;
        entranceMat._43 = building.z;
        var elevatorMat = new h3d.MatrixImpl@649();
        // multiply@4170
        elevatorMat.multiply(elevatorMatL, entranceMat);
        pos = new h3d.VectorImpl@664(relElevatorPos.x * elevatorMat._11 + relElevatorPos.y * elevatorMat._21 + relElevatorPos.z * elevatorMat._31 + elevatorMat._41, relElevatorPos.x * elevatorMat._12 + relElevatorPos.y * elevatorMat._22 + relElevatorPos.z * elevatorMat._32 + elevatorMat._42, relElevatorPos.x * elevatorMat._13 + relElevatorPos.y * elevatorMat._23 + relElevatorPos.z * elevatorMat._33 + elevatorMat._43);
        dir = new h3d.VectorImpl@664(1 - 2 * relElevatorPos.qy * relElevatorPos.qy + relElevatorPos.qz * relElevatorPos.qz * elevatorMat._11 + 2 * relElevatorPos.qx * relElevatorPos.qy + relElevatorPos.qz * relElevatorPos.qw * elevatorMat._21 + 2 * relElevatorPos.qx * relElevatorPos.qz - relElevatorPos.qy * relElevatorPos.qw * elevatorMat._31, 1 - 2 * relElevatorPos.qy * relElevatorPos.qy + relElevatorPos.qz * relElevatorPos.qz * elevatorMat._12 + 2 * relElevatorPos.qx * relElevatorPos.qy + relElevatorPos.qz * relElevatorPos.qw * elevatorMat._22 + 2 * relElevatorPos.qx * relElevatorPos.qz - relElevatorPos.qy * relElevatorPos.qw * elevatorMat._32, 1 - 2 * relElevatorPos.qy * relElevatorPos.qy + relElevatorPos.qz * relElevatorPos.qz * elevatorMat._13 + 2 * relElevatorPos.qx * relElevatorPos.qy + relElevatorPos.qz * relElevatorPos.qw * elevatorMat._23 + 2 * relElevatorPos.qx * relElevatorPos.qz - relElevatorPos.qy * relElevatorPos.qw * elevatorMat._33);
        if (onPlanet) {
          up = new h3d.VectorImpl@664(2 * relElevatorPos.qx * relElevatorPos.qz + relElevatorPos.qy * relElevatorPos.qw * elevatorMat._11 + 2 * relElevatorPos.qy * relElevatorPos.qz - relElevatorPos.qx * relElevatorPos.qw * elevatorMat._21 + 1 - 2 * relElevatorPos.qx * relElevatorPos.qx + relElevatorPos.qy * relElevatorPos.qy * elevatorMat._31, 2 * relElevatorPos.qx * relElevatorPos.qz + relElevatorPos.qy * relElevatorPos.qw * elevatorMat._12 + 2 * relElevatorPos.qy * relElevatorPos.qz - relElevatorPos.qx * relElevatorPos.qw * elevatorMat._22 + 1 - 2 * relElevatorPos.qx * relElevatorPos.qx + relElevatorPos.qy * relElevatorPos.qy * elevatorMat._32, 2 * relElevatorPos.qx * relElevatorPos.qz + relElevatorPos.qy * relElevatorPos.qw * elevatorMat._13 + 2 * relElevatorPos.qy * relElevatorPos.qz - relElevatorPos.qx * relElevatorPos.qw * elevatorMat._23 + 1 - 2 * relElevatorPos.qx * relElevatorPos.qx + relElevatorPos.qy * relElevatorPos.qy * elevatorMat._33);
        }
      } else {
        if (building.inf != null) {
        }
        if (null == null) {
        }
        // __add__@21
        new dynobj@10325()["fileName"] = "src/ent/b/InstanceBuilding.hx";
        new dynobj@10325()["lineNumber"] = 257;
        new dynobj@10325()["className"] = "ent.b.InstanceBuilding";
        new dynobj@10325()["methodName"] = "getEntrancePosOrient";
        trace("WARNING: Elevator prefab not found in setup of " + null);
      }
    }
    return {qw: new h3d.Quat@656(dir, up).w, qx: new h3d.Quat@656(dir, up).x, qy: new h3d.Quat@656(dir, up).y, qz: new h3d.Quat@656(dir, up).z, x: pos.x, y: pos.y, z: pos.z};
  }

  dynamic function isPublicInstance(): Bool {
    // get@532
    var inf = $Data.instance.byId.get(kind);
    if (inf.type != 0) {
      if (inf.type == 1) {
      }
    }
    if (!$Main.PREFS.publicInstances) {
    }
    return true;
  }

  dynamic function doUnserialize(__this: ent.b.InstanceBuilding) {
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    // set_instanceType@9616
    // doUnserialize@28316
    var __e = doUnserialize(__ctx);
    // set_origin@9619
    if (!__ctx.forSave) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg16++;
          var e0 = __ctx.usedStructs(st.$Player, st.$Player.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_players@9622
    }
    // doUnserialize@28317
    __e = doUnserialize(__ctx);
    // set_state@9625
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg16++;
        e0 = __ctx.usedStructs(ent.$Roaming, ent.$Roaming.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_roamings@9628
  }

  dynamic function __constructor__(instKind: other, _: <none>) {
    this.state = [unknown enum variant];
    // set_origin@9619
    // fromKind@811
    // set_instanceType@9616
    switch (origin.constructorIndex) {
      case 0:
        var e = origin.0;
        var parent = e;
      case 1:
        var s = origin.0;
        parent = s;
    }
    // __constructor__@5702
    __constructor__(this, parent, "InstanceBuilding", null);
    // getClass@15771
    if (getClass(this) == ent.b.$InstanceBuilding) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doSerialize(__this: ent.b.InstanceBuilding) {
    // addInt64@5123
    __ctx.addInt64(__this.instanceType);
    // set@533
    __ctx.usedEnums.set("ent.b.InstanceOrigin", true);
    // doSerialize@28314
    doSerialize(__ctx, __this.origin);
    if (!__ctx.forSave) {
      if (__this.players == null) {
      }
      if (__this.players.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.players.array.length + 1);
        while (__this.players.array.length > 0) {
          if (__this.players.array.length <= 0) {
          }
          0++;
          if (__this.players.array.array[0] == null) {
          }
          if (__this.players.array.array[0]. == null) {
            __this.players.array.array[0]. = __this.players.array.array[0];
          }
          __ctx.input(__this.players.array.array[0]);
        }
      }
    }
    // set@533
    __ctx.usedEnums.set("ent.b.InstanceState", true);
    // doSerialize@28315
    doSerialize(__ctx, __this.state);
    if (__this.roamings == null) {
    }
    if (__this.roamings.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.roamings.array.length + 1);
      while (__this.roamings.array.length > 0) {
        if (__this.roamings.array.length <= 0) {
        }
        0++;
        if (__this.roamings.array.array[0] == null) {
        }
        if (__this.roamings.array.array[0]. == null) {
          __this.roamings.array.array[0]. = __this.roamings.array.array[0];
        }
        __ctx.input(__this.roamings.array.array[0]);
      }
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

