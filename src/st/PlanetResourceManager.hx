// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.PlanetResourceManager extends st.State {
  var planet: ent.Planet;
  var resSignature: Int;
  var instances: hxbit.ArrayProxyData;
  var summary: hxbit.MapData;
  var resources: st.PlanetResources;
  var resourceGuids: hxbit.ArrayProxyData;
  var generationState: Bool;
  var lastShipWreckCycleTimeS: Int;
  var lastSpawnedShipWreckTimeS: Int;
  var resourcesServerRegularUpdate: hl.types.ArrayBytes_Int;
  var generator: logic.gen.PlanetRes;
  var clientResources: hl.types.ArrayObj;
  var clientResourcesById: hl.types.ArrayBytes_Int;
  var resourceInfs: hl.types.ArrayObj;
  var pendingClientResourceRebuild: Bool;
  var _summaryAllCache: hl.types.ArrayObj;
  static var __clid: Int;

  static function __constructor__(p: st.PlanetResourceManager, _: ent.Planet) {
    this.pendingClientResourceRebuild = false;
    // alloc_array@333
    // <none>@334
    this.resourceInfs = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocI32@53
    this.clientResourcesById = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.clientResources = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocI32@53
    this.resourcesServerRegularUpdate = allocI32(alloc_bytes(0), 0);
    this.lastSpawnedShipWreckTimeS = -1;
    this.lastShipWreckCycleTimeS = -1;
    this.generationState = false;
    // __constructor__@5334
    __constructor__(this, p);
    // set_planet@8107
    // getClass@15771
    if (getClass(this) == st.$PlanetResourceManager) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.PlanetResourceManager) {
    // set_planet@8107
    if (__ctx.visibilityGroups && 1 != 0) {
      // getInt@5133
      // set_resSignature@8110
    } else {
      // set_resSignature@8110
    }
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg14++;
        var e0 = __ctx.usedStructs(ent.b.$InstanceEntrance, ent.b.$InstanceEntrance.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_instances@8113
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        var k0 = __ctx.input.getInt64(__ctx.inPos);
        // getInt@5133
        var v0 = __ctx.getInt();
        // set@594
        new haxe.ds.Int64Map@156().set(k0, v0);
      }
    }
    if (new haxe.ds.Int64Map@156() == null) {
    } else {
      if (new haxe.ds.Int64Map@156() == null) {
      } else {
        if (new haxe.ds.Int64Map@156(). == null) {
        }
      }
    }
    // set_summary@8116
    if (__ctx.visibilityGroups && 8 != 0) {
      // set_resources@8045
    } else {
      // set_resources@8045
    }
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocGUID@59
      while (__ctx.getInt() > 0) {
        reg14++;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        e0 = __ctx.input.getInt64(__ctx.inPos);
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          // __expand@128
          allocGUID(alloc_bytes(0), 0).__expand(0);
        }
        allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    if (allocGUID(alloc_bytes(0), 0) == null) {
    }
    // set_resourceGuids@8046
    if (!__ctx.forSave) {
      reg8++;
      __ctx.inPos = reg8;
      // get@351
      if (__ctx.input.get(__ctx.inPos) != 0) {
      }
      // set_generationState@8123
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // getInt@5133
      // set_lastShipWreckCycleTimeS@8126
    } else {
      // set_lastShipWreckCycleTimeS@8126
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // getInt@5133
      // set_lastSpawnedShipWreckTimeS@8129
    } else {
      // set_lastSpawnedShipWreckTimeS@8129
    }
  }

  static function fetchResourceInf(guid: other): other {
    // get@1271
    var inf = get(guid);
    // get_linkedResource@1348
    if (get_linkedResource(inf.props) != null) {
      // makeSubResource@22894
      inf = makeSubResource(inf);
    }
    return inf;
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.PlanetResourceManager) {
    if (__this.planet == null) {
    } else {
      if (__this.planet. == null) {
        __this.planet. = __this.planet;
      }
    }
    __ctx.input(__this.planet);
    if (__ctx.visibilityGroups && 1 != 0) {
      // addInt@5121
      __ctx.addInt(__this.resSignature);
    }
    if (__this.instances == null) {
    }
    if (__this.instances.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.instances.array.length + 1);
      while (__this.instances.array.length > 0) {
        if (__this.instances.array.length <= 0) {
        }
        0++;
        if (__this.instances.array.array[0] == null) {
        }
        if (__this.instances.array.array[0]. == null) {
          __this.instances.array.array[0]. = __this.instances.array.array[0];
        }
        __ctx.input(__this.instances.array.array[0]);
      }
    }
    if (__this.summary == null) {
    }
    if (__this.summary.map == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_bytes@14396
      // allocGUID@59
      // keys@598
      while (__this.summary.map.keys().hasNext()) {
        // push@98
      }
      // addInt@5121
      __ctx.addInt(reg23.length + 1);
      while (allocGUID(alloc_bytes(0), 0).length > 0) {
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]);
        // get@595
        // addInt@5121
        __ctx.addInt(__this.summary.map.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]));
      }
    }
    if (__ctx.visibilityGroups && 8 != 0) {
      if (__this.resources == null) {
      } else {
        if (__this.resources. == null) {
          __this.resources. = __this.resources;
        }
      }
      __ctx.input(__this.resources);
    }
    if (__this.resourceGuids == null) {
    }
    if (__this.resourceGuids.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.resourceGuids.array.length + 1);
      while (__this.resourceGuids.array.length > 0) {
        if (__this.resourceGuids.array.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(__this.resourceGuids.array.bytes[0 << 3]);
      }
    }
    if (!__ctx.forSave) {
      // addBool@5126
      __ctx.addBool(__this.generationState);
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // addInt@5121
      __ctx.addInt(__this.lastShipWreckCycleTimeS);
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // addInt@5121
      __ctx.addInt(__this.lastSpawnedShipWreckTimeS);
    }
  }

  function set_resources(_: st.PlanetResources): st.PlanetResources {
    var prev = this.resources;
    if (this.resources != r) {
      // networkSetBit@5031
      this.networkSetBit(5);
    }
    this.resources = r;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      if (r != null) {
      }
      // set_generationState@8123
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      if (prev != r) {
        if (r == null) {
          // rebuildClientResources@8049
          this.rebuildClientResources();
        } else {
          this.pendingClientResourceRebuild = true;
        }
      }
    }
    return r;
  }

  function set_resourceGuids(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.resourceGuids != guids) {
      // networkSetBit@5031
      this.networkSetBit(6);
      if (guids != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        guids.bindHost(this, 6);
      }
    }
    this.resourceGuids = guids;
    // alloc_array@333
    // <none>@334
    if (guids == null) {
    }
    while (guids.array.length > 0) {
      reg12++;
      if (guids.array.length <= 0) {
        var g = 0;
      }
      g = guids.array.bytes[0 << 3];
      // fetchResourceInf@11265
      // push@64
    }
    this.resourceInfs = <none>(alloc_array([missing expr], 0));
    return guids;
  }

  function get_clientAll(): hl.types.ArrayObj {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // thrown@23
      throw thrown("Calling client-only API on server")
    }
    if (this.clientResources != null) {
    }
    if (this.resources == null) {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    }
    return this.clientResources;
  }

  function init() {
    // init@5065
    reg1.init();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // closure : <none>@25856
      if (reg1.resources != null) {
        while (reg1.resources.count > 0) {
          reg12++;
          if (new st.PlanetResourceProxy@15393(this, 0).s.x == 0) {
            continue;
          }
          reg1.<none>(new st.PlanetResourceProxy@15393(this, 0));
        }
      }
    }
  }

  function rebuildClientResources() {
    while (this.clientResources.length > 0) {
      if (this.clientResources.length <= 0) {
        var res = null;
      }
      res = this.clientResources.array[0];
      0++;
      // remove@5078
      res.remove();
    }
    // alloc_array@333
    // <none>@334
    this.clientResources = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocI32@53
    this.clientResourcesById = allocI32(alloc_bytes(0), 0);
    if (this.resources != null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      get_value(st.$State.CURRENT_MODE).0.physics.lockReason = "Don't rely on physics in client resource build";
      // closure : <none>@25857
      if (this.resources != null) {
        while (this.resources.count > 0) {
          reg23++;
          if (new st.PlanetResourceProxy@15393(this, 0).s.x == 0) {
            continue;
          }
          this.<none>(new st.PlanetResourceProxy@15393(this, 0));
        }
      }
      get_value(st.$State.CURRENT_MODE).0.physics.lockReason = get_value(st.$State.CURRENT_MODE).0.physics.lockReason;
    }
    while (this.clientResources.length > 0) {
      if (this.clientResources.length <= 0) {
        res = null;
      }
      res = this.clientResources.array[0];
      var i = 0;
      i++;
      if (this.clientResourcesById.length <= res.index) {
        // __expand@332
        this.clientResourcesById.__expand(res.index);
      }
      this.clientResourcesById.bytes[res.index << 2] = i;
    }
    this.pendingClientResourceRebuild = false;
  }

  function getClientResourceById(_: Int): ent.PlanetResource {
    var i = if (this.clientResourcesById.length <= resId) {
      0;
    } else {
      this.clientResourcesById.bytes[resId << 2];
    };
    if (this.clientResources.length <= i) {
    }
    return this.clientResources.array[i];
  }

  function removeClientResourceById(_: Int) {
    var i = if (this.clientResourcesById.length <= resId) {
      0;
    } else {
      this.clientResourcesById.bytes[resId << 2];
    };
    var cur = if (this.clientResources.length <= i) {
      null;
    } else {
      this.clientResources.array[i];
    };
    if (cur == null) {
      if (this.resources == null) {
        return;
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Invalid resId " + resId + "!=" + this.clientResourcesById.length);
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
      logError("spacecraft", getVersion(), "Invalid resId " + resId + "!=" + this.clientResourcesById.length, false, new dynobj@10325(), null, null);
    }
    // remove@5078
    cur.remove();
    // pop@63
    var last = this.clientResources.pop();
    if (i != this.clientResources.length) {
      if (this.clientResources.length <= i) {
        // __expand@84
        this.clientResources.__expand(i);
      }
      this.clientResources.array[i] = last;
      if (this.clientResourcesById.length <= last.index) {
        // __expand@332
        this.clientResourcesById.__expand(last.index);
      }
      this.clientResourcesById.bytes[last.index << 2] = i;
    }
    if (this.clientResourcesById.length <= reg4) {
      // __expand@332
      this.clientResourcesById.__expand(reg4);
    }
    this.clientResourcesById.bytes[reg4 << 2] = ent.$PlanetResource.INVALID_INDEX_REMOVED;
  }

  function clientUpdate() {
    if (this.pendingClientResourceRebuild) {
      // rebuildClientResources@8049
      this.rebuildClientResources();
    }
  }

  function isInWorld(): Bool {
    // isInWorld@5363
    return this.planet.isInWorld();
  }

  function getPOIs(): hl.types.ArrayObj {
    // getData@7196
    var data = this.planet.getData();
    if (data == null) {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    }
    // alloc_array@333
    // <none>@334
    while (data.choices.length > 0) {
      if (data.choices.length <= 0) {
        var c = null;
      }
      c = data.choices.array[0];
      0++;
      if (c.group == 5) {
        // get@532
        // push@64
      }
    }
    var pinf = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var out = <none>(alloc_array([missing expr], 0));
    while (data.pois.length > 0) {
      if (data.pois.length <= 0) {
        var p = null;
      }
      p = data.pois.array[0];
      var i = 0;
      i++;
      // getSize@7218
      var pos = new h3d.VectorImpl@664(this.planet.x + this.planet.getSize() * [missing expr] * [missing expr], this.planet.y + this.planet.getSize() * [missing expr] * [missing expr], this.planet.z + this.planet.getSize() * [missing expr]);
      if (pinf.length <= i) {
      }
      // push@64
    }
    return out;
  }

  function makePOIInfo(_: Int): other {
    // getPOIs@8054
    var p = if (this.getPOIs().length <= index) {
      null;
    } else {
      this.getPOIs().array[index];
    };
    var resKind = if (p.inf.props.poiIndicator != null) {
      p.inf.props.poiIndicator;
    } else {
      "BalisePOI";
    };
    // get@532
    return {index: index, inf: $Data.resource.byId.get(resKind), kind: resKind, planet: this.planet, pos: p.pos, sizeRadians: p.size};
  }

  function isGenerated(): Bool {
    return this.generationState;
  }

  function isAvailable(): Bool {
    if (this.resources != null) {
    }
    return false;
  }

  function playerVisibility(from: other, _: st.Player): Bool {
    // playerVisibility@7209
    return this.planet.playerVisibility(group, from);
  }

  function networkAllow(prop: Int, client: Int, _: other): Bool {
    if (mode == 1) {
      return true;
    }
    // networkAllow@5006
    return this.networkAllow(mode, prop, client);
  }

  function generate(_: Function): Bool {
    // isCurrentServer@5034
    if (reg2.isCurrentServer()) {
      // checkResourcesChanges@8067
      reg2.checkResourcesChanges();
    }
    // isGenerated@8056
    if (!reg2.isGenerated()) {
      if (this.generator == null) {
        // isCurrentServer@5034
      }
    }
    if (!reg2.isCurrentServer()) {
      return false;
    }
    this.generator = new logic.gen.PlanetRes@939(this.planet);
    var mode = [unknown enum variant];
    if (this.resources != null) {
      mode = [unknown enum variant];
      // getGenExclusionZones@8070
      var exclusionZones = reg2.getGenExclusionZones();
      // addExclusionZones@11182
      this.generator.addExclusionZones(exclusionZones);
      // getPreservedResources@8071
      var preserved = reg2.getPreservedResources();
      var skipCounts = new haxe.ds.StringMap@137();
      // keys@2583
      var id = preserved.keys();
      while (id.hasNext()) {
        id = id.next();
        if (this.resources == null) {
          // thrown@23
          throw thrown("Accessing null PlanetResources")
        }
        if (0 <= id) {
        }
        if (this.resources.count <= id) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Accessing resource out of bounds " + id + "; count: " + this.resources.count)
        }
        if (this.resources.staticChunks.array.length <= reg20 >> 7) {
        }
        if (0 <= reg20 && 127) {
        }
        if (128 <= reg20 && 127) {
          // thrown@23
          throw thrown("OOB")
        }
        var res.s = this.resources.staticChunks.array.array[reg20 >> 7].data[reg20 && 127];
        if (this.resources == null) {
          // thrown@23
          throw thrown("Accessing null PlanetResources")
        }
        if (0 <= reg20) {
        }
        if (this.resources.count <= reg20) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Accessing resource out of bounds " + reg20 + "; count: " + this.resources.count)
        }
        if (this.resources.dynamicChunks.array.length <= reg21 >> 7) {
        }
        if (0 <= reg21 && 127) {
        }
        if (128 <= reg21 && 127) {
          // thrown@23
          throw thrown("OOB")
        }
        var res.d = this.resources.dynamicChunks.array.array[reg21 >> 7].data[reg21 && 127];
        if (reg2.resourceInfs.length <= res.s.guidIndex) {
        }
        // hasFlagInf@23592
        if (!hasFlagInf(reg2.resourceInfs.array[res.s.guidIndex], 6)) {
          if (reg2.resourceInfs.length <= res.s.guidIndex) {
          }
          var k = reg2.resourceInfs.array[res.s.guidIndex].id;
          // get@532
          if (skipCounts.get(k) != null) {
          }
          // set@533
          skipCounts.set(k, 0 + 1);
        }
      }
      if (skipCounts == null) {
      } else {
        if (skipCounts. == null) {
        }
      }
      while (new haxe.iterators.MapKeyValueIterator@12961(skipCounts).hasNext()) {
        k = new haxe.iterators.MapKeyValueIterator@12961(skipCounts).next().key;
        var c = new haxe.iterators.MapKeyValueIterator@12961(skipCounts).next().value;
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        if (k == null) {
        }
        // __add__@21
        new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
        new dynobj@10325()["lineNumber"] = 312;
        new dynobj@10325()["className"] = "st.PlanetResourceManager";
        new dynobj@10325()["methodName"] = "generate";
        trace("Will skip " + c + " " + k);
        // addSkipCount@11183
        this.generator.addSkipCount(reg47, reg17);
      }
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // closure : <none>@25858
    // closure capture
    <construct0>().0 = onDone;
    // closure capture
    <construct0>().1 = mode;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@25859
    // addWorkTask@12692
    get_value(st.$State.CURRENT_MODE).0.addWorkTask(this.<none>, (_: other) -> {
      // onGenerated@8073
      reg0.2.onGenerated(reg0.1);
      if (reg0.0 != null) {
        reg0.0();
      }
    });
    return true;
  }

  function hasResource(allowPOIs: <none>, _: other): Bool {
    allowPOIs = if (allowPOIs == null) {
      true;
    } else {
      allowPOIs;
    };
    if (this.summary != null) {
      // getList@8064
      // indexOf@75
      if (0 <= this.getList(-1, !allowPOIs, false).indexOf(r, null)) {
      }
      return false;
    }
    // getPotentialList@8062
    // contains@73
    return this.getPotentialList(-1, !allowPOIs, false).contains(r);
  }

  function getPotentialList(notInPois: other, nightOnly: other, _: other): hl.types.ArrayObj {
    poiIndex = if (poiIndex == null) {
      -1;
    } else {
      poiIndex;
    };
    notInPois = if (notInPois == null) {
      false;
    } else {
      notInPois;
    };
    nightOnly = if (nightOnly == null) {
      false;
    } else {
      nightOnly;
    };
    if (0 > poiIndex) {
      if (!notInPois) {
        if (!nightOnly) {
          // get_system@5483
          // getPlanetResourcesGroups@11219
          var groups = getPlanetResourcesGroups(this.planet.inf, this.planet.get_system().inf.props.flags, null);
          // getBaseResources@22892
          return getBaseResources(groups);
        }
      }
    }
    // alloc_array@333
    // <none>@334
    var where = <none>(alloc_array([missing expr], 0));
    // get_system@5483
    // getPlanetResourcesGroups@11219
    groups = getPlanetResourcesGroups(this.planet.inf, this.planet.get_system().inf.props.flags, where);
    // alloc_array@333
    // <none>@334
    var fgroups = <none>(alloc_array([missing expr], 0));
    while (groups.length > 0) {
      if (groups.length <= 0) {
        var g = null;
      }
      g = groups.array[0];
      var i = 0;
      i++;
      if (where.length <= i) {
        var w = null;
      }
      w = where.array[i];
      if (w.poi != null) {
        if (0 <= w.poi) {
          if (notInPois) {
            continue;
          }
          if (0 <= poiIndex) {
            if (w.poi != null) {
            }
            if (w.poi != poiIndex) {
              continue;
            }
          }
        }
      }
      if (nightOnly) {
        if (w.props.lightMax != null) {
          var lightMax = w.props.lightMax;
        }
        lightMax = 0;
        continue;
      }
      // push@64
    }
    // getBaseResources@22892
    return getBaseResources(fgroups);
  }

  function clientGetResources(_: <none>): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var out = <none>(alloc_array([missing expr], 0));
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // thrown@23
      throw thrown("Calling client-only API on server")
    }
    if (this.clientResources != null) {
    }
    if (this.resources == null) {
      // alloc_array@333
      // <none>@334
    }
    while (this.clientResources.length > 0) {
      if (this.clientResources.length <= 0) {
        var res = null;
      }
      res = this.clientResources.array[0];
      0++;
      if (res.<field86>() == r) {
        // push@64
      }
    }
    return out;
  }

  function getList(notInPois: other, nightOnly: other, _: other): hl.types.ArrayObj {
    poiIndex = if (poiIndex == null) {
      -1;
    } else {
      poiIndex;
    };
    notInPois = if (notInPois == null) {
      false;
    } else {
      notInPois;
    };
    nightOnly = if (nightOnly == null) {
      false;
    } else {
      nightOnly;
    };
    if (poiIndex == -1) {
      if (!notInPois) {
        if (!nightOnly) {
          if (this._summaryAllCache != null) {
            return this._summaryAllCache;
          }
        }
      }
    }
    // alloc_array@333
    // <none>@334
    var list = <none>(alloc_array([missing expr], 0));
    if (this.summary == null) {
      // getPotentialList@8062
      return this.getPotentialList(poiIndex, notInPois, nightOnly);
    }
    if (this.summary.map == null) {
    } else {
      if (this.summary.map. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(this.summary.map).hasNext()) {
      var guid = new haxe.iterators.MapKeyValueIterator@12961(this.summary.map).next().key;
      var data = new haxe.iterators.MapKeyValueIterator@12961(this.summary.map).next().value;
      if (reg10) {
        if (null == null) {
          if (data && -16777216 != 0) {
          }
        }
        if (null != null) {
        }
        if (0 <= null) {
        }
        if (null != null) {
          if (8 <= null) {
            if (null == null) {
            }
            // string@388
            // __add__@21
            // __add__@21
            new dynobj@10325()["fileName"] = "src/lib/Error.hx";
            new dynobj@10325()["lineNumber"] = 101;
            new dynobj@10325()["className"] = "lib.Error";
            new dynobj@10325()["methodName"] = "logError";
            trace("[ERROR] " + "Resource summary invalid POI index " + string(null));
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
            logError("spacecraft", getVersion(), "Resource summary invalid POI index " + string(null), false, new dynobj@10325(), null, null);
          }
        }
        if (data && 1 << 24 + null != 0) {
        }
        if (false) {
          if (data && 8388608 == 0) {
            continue;
          }
        }
      }
      if (reg18) {
        if (data && 65536 != 0) {
        }
        if (data && 131072 != 0) {
          continue;
        }
      }
      if (reg8 != -1) {
        if (0 <= reg8) {
        }
        if (8 <= reg8) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 101;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace("[ERROR] " + "Resource summary invalid POI index " + reg8);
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
          logError("spacecraft", getVersion(), "Resource summary invalid POI index " + reg8, false, new dynobj@10325(), null, null);
        }
        if (data && 1 << 24 + reg28 != 0) {
        }
        if (!false) {
          continue;
        }
      }
      // get@1271
      if (get(guid) != null) {
        var k = get(guid).id;
      }
      k = null;
      // get@532
      var rinf = $Data.resource.byId.get(k);
      if (rinf == null) {
        continue;
      }
      // push@64
    }
    if (reg28 == -1) {
      if (!reg10) {
        if (!reg18) {
          this._summaryAllCache = list;
        }
      }
    }
    return list;
  }

  function getCountOfKind(_: <none>): Int {
    if (this.summary == null) {
      return 0;
    }
    // fromKind@1273
    // get@595
    if (this.summary.map.get(fromKind(r)) != null) {
    }
    if (null != null) {
      return null;
    }
    return 0;
  }

  function getDensityCount(poiIndex: other, _: other): Int {
    if (this.planet.<field92>()) {
    }
    if (rinf.density != null) {
    }
    var density = 1 * 1;
    if (rinf.props.flags && 1 << 0 != 0) {
      // math_ceil@621
      return math_ceil(density);
    }
    // getSize@7218
    var r = this.planet.getSize() / $Const.PlanetReferenceSize;
    var count = density * r * r * $Const.PlanetGlobalResourceDensityAmount;
    if (poiIndex != null) {
      // getData@7196
      var data = this.planet.getData();
      if (poiIndex != null) {
      }
      if (data.pois.length > poiIndex) {
        if (data.pois.length <= poiIndex) {
        }
        // angleFromDistance@25860
        var poiSize = angleFromDistance(data.pois.array[poiIndex].size, null);
        // math_pow@620
        var poiSurface = math_pow(poiSize * 2, 2) * $Const.PlanetDensityPOIScale / 12.566370614359172;
        count = count * poiSurface;
      } else {
        if (poiIndex == null) {
        } else {
          // string@388
        }
        // __add__@21
        // __add__@21
        if (rinf.res == null) {
        }
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
        new dynobj@10325()["lineNumber"] = 433;
        new dynobj@10325()["className"] = "st.PlanetResourceManager";
        new dynobj@10325()["methodName"] = "getDensityCount";
        trace("Invalid POI index: " + string(poiIndex) + " for resgen " + rinf.res + " on planet " + this.planet.<field86>() + ". You might be trying to generate ressource on a static planet without setting poiCount correctly");
      }
    }
    // math_ceil@621
    return math_ceil(count);
  }

  function checkResourcesChanges() {}

  function getOrRegisterResourceGuid(_: other): Int {
    if (this.resourceGuids == null) {
      // alloc_bytes@14396
      // allocGUID@59
      if (allocGUID(alloc_bytes(0), 0) == null) {
      }
      // set_resourceGuids@8046
    }
    // indexOf@110
    var i = this.resourceGuids.array.indexOf(g, null);
    if (i == -1) {
      i = this.resourceGuids.array.length;
      // push@98
      if (this.resourceGuids.obj != null) {
      }
      // fetchResourceInf@11265
      // push@64
    }
    return i;
  }

  function onCdbReload() {
    // onCdbReload@5067
    this.onCdbReload();
    // set_resourceGuids@8046
  }

  function getGenExclusionZones(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var zones = <none>(alloc_array([missing expr], 0));
    if (this.planet.spaceBases == null) {
    }
    while (this.planet.spaceBases.array.length > 0) {
      reg12++;
      if (this.planet.spaceBases.array.length <= 0) {
        var sb = null;
      }
      sb = this.planet.spaceBases.array.array[0];
      continue;
      // getEffectiveRadius@17155
      // getName@17154
      // getOrbitCoordinatesFromPos@5497
      // push@64
      if ($Main.PREFS.debugResources) {
        // __add__@21
        // __add__@21
        // closure : <none>@25861
        // string@388
        // __add__@21
        new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
        new dynobj@10325()["lineNumber"] = 511;
        new dynobj@10325()["className"] = "st.PlanetResourceManager";
        new dynobj@10325()["methodName"] = "getGenExclusionZones";
        trace("Exclusion zone near " + sb.getName() + " " + string(zones.<none>));
      }
    }
    var instanceRadius = 4000;
    var graviteRadius = 4000;
    // closure capture
    <construct0>().0 = zones;
    // closure capture
    <construct0>().1 = this;
    // closure capture
    <construct0>().2 = instanceRadius;
    // closure capture
    <construct0>().3 = graviteRadius;
    // closure : <none>@25862
    if (this.resources != null) {
      while (this.resources.count > 0) {
        reg42++;
        if (new st.PlanetResourceProxy@15393(reg1, 0).s.x == 0) {
          continue;
        }
        (res: other, _: st.PlanetResourceProxy) -> {
          if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
          }
          if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type == 1) {
            if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
            }
            // getOrbitCoordinatesFromPos@5497
            // push@64
            if ($Main.PREFS.debugResources) {
              if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id == null) {
              }
              // __add__@21
              // __add__@21
              // __add__@21
              // closure : <none>@25863
              // string@388
              // __add__@21
              new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
              new dynobj@10325()["lineNumber"] = 511;
              new dynobj@10325()["className"] = "st.PlanetResourceManager";
              new dynobj@10325()["methodName"] = "getGenExclusionZones";
              trace("Exclusion zone near " + "" + reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id + " " + string(res.0.<none>));
            }
          } else {
            if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
            }
            if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id == "BaliseInstance") {
              if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
              }
              // getOrbitCoordinatesFromPos@5497
              // push@64
              if ($Main.PREFS.debugResources) {
                if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id == null) {
                }
                // __add__@21
                // __add__@21
                // __add__@21
                // closure : <none>@25864
                // string@388
                // __add__@21
                new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
                new dynobj@10325()["lineNumber"] = 511;
                new dynobj@10325()["className"] = "st.PlanetResourceManager";
                new dynobj@10325()["methodName"] = "getGenExclusionZones";
                trace("Exclusion zone near " + "" + reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id + " " + string(res.0.<none>));
              }
            }
          }
        }(new st.PlanetResourceProxy@15393(reg1, 0));
      }
    }
    return zones;
  }

  function getPreservedResources(): haxe.ds.IntMap {
    var map = new haxe.ds.IntMap@344();
    // closure : <none>@25865
    var add = map.<none>;
    // closure capture
    <construct0>().0 = add;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@25866
    if (this.resources != null) {
      while (this.resources.count > 0) {
        reg10++;
        if (new st.PlanetResourceProxy@15393(this, 0).s.x == 0) {
          continue;
        }
        (res: other, _: st.PlanetResourceProxy) -> {
          var nearBase = false;
          if (res.1.planet.spaceBases == null) {
          }
          while (res.1.planet.spaceBases.array.length > 0) {
            reg10++;
            if (res.1.planet.spaceBases.array.length <= 0) {
              var sb = null;
            }
            sb = res.1.planet.spaceBases.array.array[0];
            // isInEffectiveRadius@17157
            if (sb.isInEffectiveRadius(new h3d.VectorImpl@664(reg1.s.x, reg1.s.y, reg1.s.z))) {
              nearBase = true;
              break;
            }
          }
          if (nearBase) {
            res.0(reg1.id);
            return;
          }
          if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
          }
          if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id == "BaliseInstance") {
            res.0(reg1.id);
            return;
          }
          if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
          }
          if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type == 1) {
            res.0(reg1.id);
          }
        }(new st.PlanetResourceProxy@15393(this, 0));
      }
    }
    // keys@2583
    var resId = map.keys();
    while (resId.hasNext()) {
      resId = resId.next();
      if (this.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= resId) {
      }
      if (this.resources.count <= resId) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + resId + "; count: " + this.resources.count)
      }
      if (this.resources.staticChunks.array.length <= reg10 >> 7) {
      }
      if (0 <= reg10 && 127) {
      }
      if (128 <= reg10 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var res.s = this.resources.staticChunks.array.array[reg10 >> 7].data[reg10 && 127];
      if (this.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg10) {
      }
      if (this.resources.count <= reg10) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg10 + "; count: " + this.resources.count)
      }
      if (this.resources.dynamicChunks.array.length <= reg11 >> 7) {
      }
      if (0 <= reg11 && 127) {
      }
      if (128 <= reg11 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var res.d = this.resources.dynamicChunks.array.array[reg11 >> 7].data[reg11 && 127];
      if (res.s.parentIdPlusOne - 1 != -1) {
        // exists@2581
        if (!map.exists(res.s.parentIdPlusOne - 1)) {
          // remove@2582
        }
      }
    }
    if ($Main.PREFS.debugResources) {
      if (map == null) {
      } else {
        if (map. == null) {
          map. = map;
        }
      }
      while (reg40.keys().hasNext()) {
        resId = reg40.keys().next();
        var _ = map.get(resId);
        if (this.resources == null) {
          // thrown@23
          throw thrown("Accessing null PlanetResources")
        }
        if (0 <= resId) {
        }
        if (this.resources.count <= resId) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Accessing resource out of bounds " + resId + "; count: " + this.resources.count)
        }
        if (this.resources.staticChunks.array.length <= reg30 >> 7) {
        }
        if (0 <= reg30 && 127) {
        }
        if (128 <= reg30 && 127) {
          // thrown@23
          throw thrown("OOB")
        }
        if (this.resources == null) {
          // thrown@23
          throw thrown("Accessing null PlanetResources")
        }
        if (0 <= reg30) {
        }
        if (this.resources.count <= reg30) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Accessing resource out of bounds " + reg30 + "; count: " + this.resources.count)
        }
        if (this.resources.dynamicChunks.array.length <= reg34 >> 7) {
        }
        if (0 <= reg34 && 127) {
        }
        if (128 <= reg34 && 127) {
          // thrown@23
          throw thrown("OOB")
        }
        if (this.resourceInfs.length <= this.resources.staticChunks.array.array[reg30 >> 7].data[reg30 && 127].guidIndex) {
        }
        if (this.resourceInfs.array[this.resources.staticChunks.array.array[reg30 >> 7].data[reg30 && 127].guidIndex].id == null) {
        }
        // __add__@21
        new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
        new dynobj@10325()["lineNumber"] = 576;
        new dynobj@10325()["className"] = "st.PlanetResourceManager";
        new dynobj@10325()["methodName"] = "getPreservedResources";
        trace("Preserving " + this.resourceInfs.array[this.resources.staticChunks.array.array[reg30 >> 7].data[reg30 && 127].guidIndex].id);
      }
    }
    return map;
  }

  function isWorldState(): Bool {
    return true;
  }

  function onGenerated(_: other) {
    // checkResourcesChanges@8067
    this.checkResourcesChanges();
    var prev = this.generator;
    this.generator = null;
    this.__dirtyVisibilityGroups = this.__dirtyVisibilityGroups || 8;
    if (this.__next == null) {
      if (this.__host != null) {
        if (this. == null) {
          this. = this;
        }
        // mark@5248
      }
    }
    // set_generationState@8123
    // flush@8080
    this.flush(prev, flushMode);
    if (prev.summary == null) {
    } else {
      if (prev.summary == null) {
      } else {
        if (prev.summary. == null) {
        }
      }
    }
    // set_summary@8116
  }

  function checkPerformShipWreckCycle() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    if (!get_value(st.$State.CURRENT_MODE).0.isSolo) {
    }
    if (this.planet.<field92>()) {
      return;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    var nowS = get_value(st.$State.CURRENT_MODE).0.state.time;
    var lenS = $Const.PlanetResGenWreckCyclePeriodDays * 24 * 60 * 60;
    // set_lastShipWreckCycleTimeS@8126
    // performShipWreckCycle@8076
    this.performShipWreckCycle();
  }

  function getShipWreckCounts(): other {
    // alloc_bytes@14396
    // allocI32@53
    var roots = allocI32(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocI32@53
    var childCounts = allocI32(alloc_bytes(0), 0);
    // closure capture
    <construct0>().0 = roots;
    // closure capture
    <construct0>().1 = childCounts;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@25867
    if (this.resources != null) {
      while (this.resources.count > 0) {
        reg11++;
        if (new st.PlanetResourceProxy@15393(this, 0).s.x == 0) {
          continue;
        }
        (res: other, _: st.PlanetResourceProxy) -> {
          var pid = reg1.s.parentIdPlusOne - 1;
          if (0 <= pid) {
            var parent.mgr = res.2;
            if (parent.mgr.resources == null) {
              // thrown@23
              throw thrown("Accessing null PlanetResources")
            }
            if (0 <= pid) {
            }
            if (parent.mgr.resources.count <= pid) {
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // thrown@23
              throw thrown("Accessing resource out of bounds " + pid + "; count: " + parent.mgr.resources.count)
            }
            if (parent.mgr.resources.staticChunks.array.length <= reg13 >> 7) {
            }
            if (0 <= reg13 && 127) {
            }
            if (128 <= reg13 && 127) {
              // thrown@23
              throw thrown("OOB")
            }
            var parent.s = parent.mgr.resources.staticChunks.array.array[reg13 >> 7].data[reg13 && 127];
            if (parent.mgr.resources == null) {
              // thrown@23
              throw thrown("Accessing null PlanetResources")
            }
            if (0 <= reg13) {
            }
            if (parent.mgr.resources.count <= reg13) {
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              // itos@24
              // __alloc__@16
              // __add__@21
              // thrown@23
              throw thrown("Accessing resource out of bounds " + reg13 + "; count: " + parent.mgr.resources.count)
            }
            if (parent.mgr.resources.dynamicChunks.array.length <= reg14 >> 7) {
            }
            if (0 <= reg14 && 127) {
            }
            if (128 <= reg14 && 127) {
              // thrown@23
              throw thrown("OOB")
            }
            var parent.d = parent.mgr.resources.dynamicChunks.array.array[reg14 >> 7].data[reg14 && 127];
            if (parent.mgr.resourceInfs.length <= parent.s.guidIndex) {
            }
            if (parent.mgr.resourceInfs.array[parent.s.guidIndex].id == "ShipWreck_Core") {
              // indexOf@314
              var i = res.0.indexOf(reg14, null);
              if (i == -1) {
                i = res.0.length;
                // push@302
                // push@302
              }
              if (res.1.length <= i) {
                // __expand@332
                res.1.__expand(i);
              }
              res.1.bytes[i << 2] = res.1.bytes[i << 2] + 1;
            }
          }
        }(new st.PlanetResourceProxy@15393(this, 0));
      }
    }
    return {childCounts: childCounts, roots: roots};
  }

  function performShipWreckCycle() {
    new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
    new dynobj@10325()["lineNumber"] = 630;
    new dynobj@10325()["className"] = "st.PlanetResourceManager";
    new dynobj@10325()["methodName"] = "performShipWreckCycle";
    trace("Performing ShipWreck cycle");
    // getShipWreckCounts@8075
    var countInfos = this.getShipWreckCounts();
    var remFactor = $Const.PlanetResGenWreckCycleRemovalFactor;
    var minTimeToRemoveWreckS = $Const.PlanetResGenWreckMinTimeToRemoveDays;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    var nowSeconds = get_value(st.$State.CURRENT_MODE).0.state.time;
    // alloc_bytes@14396
    // allocI32@53
    var toRemove = allocI32(alloc_bytes(0), 0);
    while (countInfos.roots.length > 0) {
      if (countInfos.roots.length <= 0) {
        var pid = 0;
      }
      pid = countInfos.roots.bytes[0 << 2];
      var i = 0;
      i++;
      if (countInfos.childCounts.length <= i) {
        var cc = 0;
      }
      cc = countInfos.childCounts.bytes[i << 2];
      if (cc == 0) {
        // push@302
        continue;
      }
      if (this.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= pid) {
      }
      if (this.resources.count <= pid) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + pid + "; count: " + this.resources.count)
      }
      if (this.resources.staticChunks.array.length <= reg32 >> 7) {
      }
      if (0 <= reg32 && 127) {
      }
      if (128 <= reg32 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var root.s = this.resources.staticChunks.array.array[reg32 >> 7].data[reg32 && 127];
      if (this.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg32) {
      }
      if (this.resources.count <= reg32) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg32 + "; count: " + this.resources.count)
      }
      if (this.resources.dynamicChunks.array.length <= reg33 >> 7) {
      }
      if (0 <= reg33 && 127) {
      }
      if (128 <= reg33 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var root.d = this.resources.dynamicChunks.array.array[reg33 >> 7].data[reg33 && 127];
      var timeSinceLastMinedS = nowSeconds - root.d.lastMining;
      var maxCount = root.d._maxCountLow || root.d._countExtra << 4 && 3840;
      if (maxCount > 0) {
        var proba = remFactor * timeSinceLastMinedS - minTimeToRemoveWreckS * 1 - cc / maxCount;
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Cycling a ShipWreck that had maxCount " + maxCount);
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
      logError("spacecraft", getVersion(), "Cycling a ShipWreck that had maxCount " + maxCount, false, new dynobj@10325(), null, null);
      proba = 1;
      // push@302
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
    new dynobj@10325()["lineNumber"] = 662;
    new dynobj@10325()["className"] = "st.PlanetResourceManager";
    new dynobj@10325()["methodName"] = "performShipWreckCycle";
    trace("Removing " + toRemove.length + " ShipWrecks");
    while (toRemove.length > 0) {
      if (toRemove.length <= 0) {
        pid = 0;
      }
      pid = toRemove.bytes[0 << 2];
      0++;
      if (this.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= pid) {
      }
      if (this.resources.count <= pid) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + pid + "; count: " + this.resources.count)
      }
      if (this.resources.staticChunks.array.length <= reg26 >> 7) {
      }
      if (0 <= reg26 && 127) {
      }
      if (128 <= reg26 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var res.s = this.resources.staticChunks.array.array[reg26 >> 7].data[reg26 && 127];
      if (this.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg26) {
      }
      if (this.resources.count <= reg26) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg26 + "; count: " + this.resources.count)
      }
      if (this.resources.dynamicChunks.array.length <= reg27 >> 7) {
      }
      if (0 <= reg27 && 127) {
      }
      if (128 <= reg27 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var res.d = this.resources.dynamicChunks.array.array[reg27 >> 7].data[reg27 && 127];
      // _remove@23596
      _remove(this, reg27);
    }
    var currentCount = countInfos.roots.length - toRemove.length;
    // getResGenConstant@8077
    var planetWreckProba = this.getResGenConstant("PlanetResGenWreckProba");
    var secondsToDays = 0.000011574074074074073;
    var timeSinceLastSpawnD = secondsToDays * nowSeconds - this.lastSpawnedShipWreckTimeS;
    // math_pow@620
    proba = 1 - math_pow(1 - planetWreckProba, timeSinceLastSpawnD - currentCount);
    new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
    new dynobj@10325()["lineNumber"] = 677;
    new dynobj@10325()["className"] = "st.PlanetResourceManager";
    new dynobj@10325()["methodName"] = "performShipWreckCycle";
    trace("Spawning 1 ShipWreck");
    // generateShipwreck@8078
    this.generateShipwreck();
    // set_lastSpawnedShipWreckTimeS@8129
  }

  function getResGenConstant(_: <none>): Float {
    // get_system@5483
    var sinf = this.planet.get_system().sector.inf;
    if (sinf.generation.constants != null) {
      while (sinf.generation.constants.length > 0) {
        reg9++;
        if (sinf.generation.constants.length <= 0) {
          var cst = null;
        }
        cst = sinf.generation.constants.array[0];
        // get_constant@1061
        if (get_constant(cst).id == k) {
          return cst.value;
        }
      }
    }
    // resolve@501
    return resolve(k);
  }

  function generateShipwreck() {
    // get_system@5483
    var sectorInf = this.planet.get_system().sector.inf;
    var wrg = sectorInf.generation.wreckResGen;
    if (wrg != null) {
    }
    if (wrg.length == 0) {
      return;
    }
    var ri = random() * wrg.length;
    var row = if (wrg.length <= ri) {
      null;
    } else {
      wrg.array[ri];
    };
    // alloc_array@333
    // get_resGen@1084
    alloc_array([missing expr], 1)[0] = get_resGen(row);
    // <none>@334
    // generateResGens@8079
    this.generateResGens(<none>(alloc_array([missing expr], 1)));
  }

  function generateResGens(_: hl.types.ArrayObj) {
    var timeBefore = sys_time();
    var gen = new logic.gen.PlanetRes@939(this.planet);
    // loadExisting@11181
    gen.loadExisting();
    // getGenExclusionZones@8070
    // addExclusionZones@11182
    gen.addExclusionZones(this.getGenExclusionZones());
    // run@11191
    gen.run({resGens: resGens, seed: random() * 65536 + sys_time(), withInstances: false});
    // flush@8080
    this.flush(gen, [unknown enum variant]);
    var timeSpent = sys_time() - timeBefore;
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
    new dynobj@10325()["lineNumber"] = 722;
    new dynobj@10325()["className"] = "st.PlanetResourceManager";
    new dynobj@10325()["methodName"] = "generateResGens";
    trace("Took " + __alloc__(ftos(timeSpent, random() * 65536 + sys_time()), random() * 65536 + sys_time()) + " s to generateResGens");
  }

  function flush(mode: logic.gen.PlanetRes, _: other) {
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
    new dynobj@10325()["lineNumber"] = 727;
    new dynobj@10325()["className"] = "st.PlanetResourceManager";
    new dynobj@10325()["methodName"] = "flush";
    trace("Flushing generator on " + this.planet.<field86>() + ", mode " + string(mode));
    var numResourcesToAppend = generator.resources.length + generator.instances.length;
    var preservedResources = new haxe.ds.IntMap@344();
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = -1;
    0++;
    // allocI32@53
    var slotId = allocI32(alloc_bytes(4), 1);
    // alloc_bytes@14396
    // allocI32@53
    var freeList = allocI32(alloc_bytes(0), 0);
    if (this.resources == null) {
      // set_resources@8045
    } else {
      switch (mode.constructorIndex) {
        case 0:
          // getPreservedResources@8071
          preservedResources = reg3.getPreservedResources();
          if (null == null) {
          } else {
            // closure : <none>@25868
          }
          // count@15957
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
          new dynobj@10325()["lineNumber"] = 740;
          new dynobj@10325()["className"] = "st.PlanetResourceManager";
          new dynobj@10325()["methodName"] = "flush";
          trace("Preserving " + count(preservedResources, null.<none>) + " resources");
          // closure : <none>@25869
          if (this.resources != null) {
            while (this.resources.count > 0) {
              reg30++;
              if (new st.PlanetResourceProxy@15393(reg3, 0).s.x == 0) {
                continue;
              }
              preservedResources.<none>(new st.PlanetResourceProxy@15393(reg3, 0));
            }
          }
        case 1:
          // getFreeList@8081
          freeList = reg3.getFreeList();
          if (slotId.length <= 0) {
            // __expand@332
            slotId.__expand(0);
          }
          slotId.bytes[0 << 2] = this.resources.count - 1;
          var growCount = if (0 > numResourcesToAppend - freeList.length) {
            0;
          } else {
            numResourcesToAppend - freeList.length;
          };
          if (growCount > 0) {
            // resize@11224
            this.resources.resize(this.resources.count + growCount);
          }
      }
    }
    // closure capture
    <construct0>().0 = preservedResources;
    // closure capture
    <construct0>().1 = slotId;
    // closure capture
    <construct0>().2 = freeList;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@25870
    var addRes = (_: other) -> {
      if (reg0.2.length > 0) {
        // pop@301
        return reg0.2.pop();
      }
      if (reg0.1.length <= 0) {
        // __expand@332
        reg0.1.__expand(0);
      }
      reg0.1.bytes[0 << 2]++;
      reg0.1.bytes[0 << 2] = reg0.1.bytes[0 << 2];
      while (reg0.0.exists(reg0.1.bytes[0 << 2])) {
        if (reg0.1.length <= 0) {
        }
        // exists@2581
        if (reg0.1.length <= 0) {
          // __expand@332
          reg0.1.__expand(0);
        }
        reg0.1.bytes[0 << 2]++;
        reg0.1.bytes[0 << 2] = reg0.1.bytes[0 << 2];
      }
      if (reg0.1.length <= 0) {
      }
      if (reg0.3.resources.count <= reg0.1.bytes[0 << 2]) {
        if (reg0.1.length <= 0) {
        }
        // resize@11224
        reg0.3.resources.resize(reg0.1.bytes[0 << 2] + 1);
      }
      if (reg0.1.length <= 0) {
      }
      return reg0.1.bytes[0 << 2];
    };
    // alloc_bytes@14396
    // allocI32@53
    var genToResourceIndex = allocI32(alloc_bytes(0), 0);
    // resize@321
    genToResourceIndex.resize(generator.resources.length);
    while (genToResourceIndex.length > 0) {
      var i = 0;
      i++;
      if (genToResourceIndex.length <= i) {
        // __expand@332
        genToResourceIndex.__expand(i);
      }
      genToResourceIndex.bytes[i << 2] = -1;
    }
    while (generator.resources.length > 0) {
      if (generator.resources.length <= 0) {
        var r = null;
      }
      r = generator.resources.array[0];
      i = 0;
      i++;
      var resId = addRes();
      if (this.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= resId) {
      }
      if (this.resources.count <= resId) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + resId + "; count: " + this.resources.count)
      }
      if (this.resources.staticChunks.array.length <= reg45 >> 7) {
      }
      if (0 <= reg45 && 127) {
      }
      if (128 <= reg45 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var res.s = this.resources.staticChunks.array.array[reg45 >> 7].data[reg45 && 127];
      if (this.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg45) {
      }
      if (this.resources.count <= reg45) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg45 + "; count: " + this.resources.count)
      }
      if (this.resources.dynamicChunks.array.length <= reg46 >> 7) {
      }
      if (0 <= reg46 && 127) {
      }
      if (128 <= reg46 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var res.d = this.resources.dynamicChunks.array.array[reg46 >> 7].data[reg46 && 127];
      res.s.x = r.pos.x;
      res.s.y = r.pos.y;
      res.s.z = r.pos.z;
      // fromKind@1273
      // getOrRegisterResourceGuid@8068
      res.s.guidIndex = reg3.getOrRegisterResourceGuid(fromKind(r.kind));
      if (r.asteroidIndex != null) {
      }
      res.s.asteroidIndex = 0;
      if (genToResourceIndex.length <= i) {
        // __expand@332
        genToResourceIndex.__expand(i);
      }
      genToResourceIndex.bytes[i << 2] = reg46;
      if (r.parentResIdx != null) {
        if (genToResourceIndex.length <= r.parentResIdx) {
          var parentId = 0;
        }
        parentId = genToResourceIndex.bytes[parentId << 2];
        if (parentId == -1) {
          if (reg3.resourceInfs.length <= res.s.guidIndex) {
          }
          if (reg3.resourceInfs.array[res.s.guidIndex].id == null) {
          }
          // __add__@21
          // __add__@21
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 101;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace("[ERROR] " + reg3.resourceInfs.array[res.s.guidIndex].id + " referring to parent before the parent has spawned");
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
          logError("spacecraft", getVersion(), reg3.resourceInfs.array[res.s.guidIndex].id + " referring to parent before the parent has spawned", false, new dynobj@10325(), null, null);
          continue;
        }
        if (reg3.resourceInfs.length <= res.s.guidIndex) {
        }
        // hasFlagInf@23592
        if (hasFlagInf(reg3.resourceInfs.array[res.s.guidIndex], 6)) {
          if (this.resources == null) {
            // thrown@23
            throw thrown("Accessing null PlanetResources")
          }
          if (0 <= parentId) {
          }
          if (this.resources.count <= parentId) {
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown("Accessing resource out of bounds " + parentId + "; count: " + this.resources.count)
          }
          if (this.resources.staticChunks.array.length <= reg80 >> 7) {
          }
          if (0 <= reg80 && 127) {
          }
          if (128 <= reg80 && 127) {
            // thrown@23
            throw thrown("OOB")
          }
          var parent.s = this.resources.staticChunks.array.array[reg80 >> 7].data[reg80 && 127];
          if (this.resources == null) {
            // thrown@23
            throw thrown("Accessing null PlanetResources")
          }
          if (0 <= reg80) {
          }
          if (this.resources.count <= reg80) {
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown("Accessing resource out of bounds " + reg80 + "; count: " + this.resources.count)
          }
          if (this.resources.dynamicChunks.array.length <= reg81 >> 7) {
          }
          if (0 <= reg81 && 127) {
          }
          if (128 <= reg81 && 127) {
            // thrown@23
            throw thrown("OOB")
          }
          var parent.d = this.resources.dynamicChunks.array.array[reg81 >> 7].data[reg81 && 127];
          if (reg3.resourceInfs.length <= parent.s.guidIndex) {
          }
          // hasFlagInf@23592
          if (!hasFlagInf(reg3.resourceInfs.array[parent.s.guidIndex], 7)) {
            if (reg3.resourceInfs.length <= res.s.guidIndex) {
            }
            if (reg3.resourceInfs.length <= parent.s.guidIndex) {
            }
            if (reg3.resourceInfs.array[res.s.guidIndex].id == null) {
            }
            // __add__@21
            if (reg3.resourceInfs.array[parent.s.guidIndex].id == null) {
            }
            // __add__@21
            // __add__@21
            // __add__@21
            new dynobj@10325()["fileName"] = "src/lib/Error.hx";
            new dynobj@10325()["lineNumber"] = 101;
            new dynobj@10325()["className"] = "lib.Error";
            new dynobj@10325()["methodName"] = "logError";
            trace("[ERROR] " + reg3.resourceInfs.array[res.s.guidIndex].id + " is FirstPerson but its parent " + reg3.resourceInfs.array[parent.s.guidIndex].id + " is not a FirstPersonCore");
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
            logError("spacecraft", getVersion(), reg3.resourceInfs.array[res.s.guidIndex].id + " is FirstPerson but its parent " + reg3.resourceInfs.array[parent.s.guidIndex].id + " is not a FirstPersonCore", false, new dynobj@10325(), null, null);
            continue;
          }
        }
        if (0 > reg81) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Parent ID underflow " + reg81)
        }
        if (reg57 > 65534) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Parent ID overflow " + reg57)
        }
        res.s.parentIdPlusOne = reg57 + 1;
      }
      if (reg3.resourceInfs.length <= res.s.guidIndex) {
      }
      if (reg3.resourceInfs.array[res.s.guidIndex].id == "ShipWreck_Core") {
        if (0 > r.childCount) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("maxCount underflow " + r.childCount)
        }
        if (reg57 > 4095) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("maxCount overflow " + reg57)
        }
        res.d._maxCountLow = reg57 && 255;
        res.d._countExtra = res.d._countExtra && 15 || reg57 >> 4 && 240;
      }
      if (reg3.resourceInfs.length <= res.s.guidIndex) {
      }
      // _regenerate@23612
      _regenerate(reg3.resourceInfs.array[res.s.guidIndex], res.d, res.s);
    }
    if (mode != [unknown enum variant]) {
      while (generator.instances.length > 0) {
        if (generator.instances.length <= 0) {
          i = null;
        }
        i = generator.instances.array[0];
        0++;
        // getInstanceEntrance@7211
        var b = this.planet.getInstanceEntrance(i.kind, false);
        // setOrbit@5624
        setOrbit(b, this.planet, i.pos.lat, i.pos.lon, i.pos.h);
        // math_sin@16701
        // math_cos@16700
        var pos.x = this.planet.x + i.pos.h * math_sin(i.pos.lat) * math_cos(i.pos.lon);
        // math_sin@16701
        // math_sin@16701
        var pos.y = this.planet.y + i.pos.h * math_sin(i.pos.lat) * math_sin(i.pos.lon);
        // math_cos@16700
        var pos.z = this.planet.z + i.pos.h * math_cos(i.pos.lat);
        var res.id = addRes();
        if (this.resources == null) {
          // thrown@23
          throw thrown("Accessing null PlanetResources")
        }
        if (0 <= res.id) {
        }
        if (this.resources.count <= res.id) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Accessing resource out of bounds " + res.id + "; count: " + this.resources.count)
        }
        if (this.resources.staticChunks.array.length <= reg30 >> 7) {
        }
        if (0 <= reg30 && 127) {
        }
        if (128 <= reg30 && 127) {
          // thrown@23
          throw thrown("OOB")
        }
        res.s = this.resources.staticChunks.array.array[reg30 >> 7].data[reg30 && 127];
        if (this.resources == null) {
          // thrown@23
          throw thrown("Accessing null PlanetResources")
        }
        if (0 <= reg30) {
        }
        if (this.resources.count <= reg30) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Accessing resource out of bounds " + reg30 + "; count: " + this.resources.count)
        }
        if (this.resources.dynamicChunks.array.length <= reg31 >> 7) {
        }
        if (0 <= reg31 && 127) {
        }
        if (128 <= reg31 && 127) {
          // thrown@23
          throw thrown("OOB")
        }
        res.d = this.resources.dynamicChunks.array.array[reg31 >> 7].data[reg31 && 127];
        res.s.x = pos.x;
        res.s.y = pos.y;
        res.s.z = pos.z;
        // fromKind@1273
        // getOrRegisterResourceGuid@8068
        res.s.guidIndex = reg3.getOrRegisterResourceGuid(fromKind("BaliseInstance"));
        if (this.instances == null) {
          // alloc_array@333
          // <none>@334
          if (<none>(alloc_array([missing expr], 0)) == null) {
          }
          // set_instances@8113
        }
        // push@64
        if (this.instances.obj != null) {
        }
        // dispatchSyncPosition@5687
        b.dispatchSyncPosition();
      }
    }
    // shrinkToFit@11226
    this.resources.shrinkToFit(reg3);
    // afterFlush@11235
    this.resources.afterFlush(reg3);
  }

  function getFreeList(): hl.types.ArrayBytes_Int {
    // alloc_bytes@14396
    // allocI32@53
    var freeList = allocI32(alloc_bytes(0), 0);
    if (this.resources == null) {
      return freeList;
    }
    while (this.resources.count > 0) {
      var resId = 0;
      resId++;
      if (this.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= resId) {
      }
      if (this.resources.count <= resId) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + resId + "; count: " + this.resources.count)
      }
      if (this.resources.staticChunks.array.length <= reg11 >> 7) {
      }
      if (0 <= reg11 && 127) {
      }
      if (128 <= reg11 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var res.s = this.resources.staticChunks.array.array[reg11 >> 7].data[reg11 && 127];
      if (this.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg11) {
      }
      if (this.resources.count <= reg11) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg11 + "; count: " + this.resources.count)
      }
      if (this.resources.dynamicChunks.array.length <= reg12 >> 7) {
      }
      if (0 <= reg12 && 127) {
      }
      if (128 <= reg12 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var res.d = this.resources.dynamicChunks.array.array[reg12 >> 7].data[reg12 && 127];
      if (res.s.x == 0) {
        // push@302
      }
    }
    // reverse@303
    freeList.reverse();
    return freeList;
  }

  function findResource(_: Function): Int {
    var foundId = -1;
    if (this.resources != null) {
      while (this.resources.count > 0) {
        var resId = 0;
        resId++;
        var res = new st.PlanetResourceProxy@15393(this, resId);
        if (res.s.x == 0) {
          continue;
        }
        if (f(res)) {
          foundId = resId;
          break;
        }
      }
    }
    return foundId;
  }

  function forEachResource(_: Function) {
    if (this.resources != null) {
      while (this.resources.count > 0) {
        reg7++;
        if (new st.PlanetResourceProxy@15393(this, 0).s.x == 0) {
          continue;
        }
        f(new st.PlanetResourceProxy@15393(this, 0));
      }
    }
  }

  function isDarkSide(_: h3d.VectorImpl): Bool {
    // getSunLightAtPosition@7227
    return false;
  }

  function updateAntiStarvationForKind(pDarkSide: <none>, _: Bool) {
    var requiredRatio = $Const.ResourceAntiStarvationMinRatio;
    // alloc_bytes@14396
    // allocI32@53
    var minedResources = allocI32(alloc_bytes(0), 0);
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var numResources = allocI32(alloc_bytes(4), 1);
    // getMainResource@22209
    var resKind = getMainResource(pResKind);
    // closure capture
    <construct0>().0 = pDarkSide;
    // closure capture
    <construct0>().1 = minedResources;
    // closure capture
    <construct0>().2 = numResources;
    // closure capture
    <construct0>().3 = resKind;
    // closure capture
    <construct0>().4 = reg3;
    // closure : <none>@25871
    if (this.resources != null) {
      while (this.resources.count > 0) {
        reg20++;
        if (new st.PlanetResourceProxy@15393(reg3, 0).s.x == 0) {
          continue;
        }
        (res: other, _: st.PlanetResourceProxy) -> {
          if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
          }
          // getMainResource@22209
          var resKind2 = getMainResource(reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id);
          if (resKind2 == res.3) {
            // getSunLightAtPosition@7227
          }
          if (false == res.0) {
            if (res.2.length <= 0) {
              // __expand@332
              res.2.__expand(0);
            }
            res.2.bytes[0 << 2]++;
            res.2.bytes[0 << 2] = res.2.bytes[0 << 2];
            if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
            }
            if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id == "BaliseInstance") {
            } else {
              if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
              }
              if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type != 3) {
                if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
                }
              }
              if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type == 6) {
              } else {
                if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
                }
                if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type == 1) {
                }
              }
            }
            if (true) {
              // _getCount@23586
            }
            if (_getCount(reg1.mgr, reg1.id, reg1.d, null) <= 0) {
              if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
              }
              if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id == "BaliseInstance") {
              } else {
                if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
                }
                if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type != 3) {
                  if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
                  }
                }
                if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type == 6) {
                } else {
                  if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
                  }
                  if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type == 1) {
                  }
                }
              }
              if (true) {
                if (reg1.d._maxCountLow || reg1.d._countExtra << 4 && 3840 > 0) {
                }
              }
            }
            if (false) {
              // push@302
            }
          }
        }(new st.PlanetResourceProxy@15393(reg3, 0));
      }
    }
    if (numResources.length <= 0) {
    }
    var availableRatio = 1 - minedResources.length / numResources.bytes[0 << 2];
    if (numResources.length <= 0) {
    }
    // math_ceil@621
    var numToRegen = if (minedResources.length > math_ceil(requiredRatio - availableRatio * numResources.bytes[0 << 2])) {
      math_ceil(requiredRatio - availableRatio * numResources.bytes[0 << 2]);
    } else {
      minedResources.length;
    };
    // closure : <none>@25872
    // sort@307
    minedResources.sort(this.<none>);
    var i = 0;
    while (numToRegen > i) {
      i++;
      // pop@301
      var resId = minedResources.pop();
      var res.id = resId;
      if (this.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= res.id) {
      }
      if (this.resources.count <= res.id) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + res.id + "; count: " + this.resources.count)
      }
      if (this.resources.staticChunks.array.length <= reg31 >> 7) {
      }
      if (0 <= reg31 && 127) {
      }
      if (128 <= reg31 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var res.s = this.resources.staticChunks.array.array[reg31 >> 7].data[reg31 && 127];
      if (this.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg31) {
      }
      if (this.resources.count <= reg31) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg31 + "; count: " + this.resources.count)
      }
      if (this.resources.dynamicChunks.array.length <= reg32 >> 7) {
      }
      if (0 <= reg32 && 127) {
      }
      if (128 <= reg32 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var res.d = this.resources.dynamicChunks.array.array[reg32 >> 7].data[reg32 && 127];
      if (reg3.resourceInfs.length <= res.s.guidIndex) {
      }
      // _regenerate@23612
      _regenerate(reg3.resourceInfs.array[res.s.guidIndex], res.d, res.s);
      // _syncDynamic@23595
      _syncDynamic(reg3, res.d, reg32);
      // _setModified@23594
      _setModified(reg3, reg32, false);
    }
  }

  function hasServerRegularUpdate(): Bool {
    if (this.resourcesServerRegularUpdate.length > 0) {
    }
    return false;
  }

  function serverRegularUpdate(_: Float) {
    while (this.resourcesServerRegularUpdate.length > 0) {
      reg6--;
      if (this.resourcesServerRegularUpdate.length <= reg6) {
      }
      if (this.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= this.resourcesServerRegularUpdate.bytes[reg6 << 2]) {
      }
      if (this.resources.count <= this.resourcesServerRegularUpdate.bytes[reg6 << 2]) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + this.resourcesServerRegularUpdate.bytes[reg6 << 2] + "; count: " + this.resources.count)
      }
      if (this.resources.staticChunks.array.length <= reg13 >> 7) {
      }
      if (0 <= reg13 && 127) {
      }
      if (128 <= reg13 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      if (this.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg13) {
      }
      if (this.resources.count <= reg13) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg13 + "; count: " + this.resources.count)
      }
      if (this.resources.dynamicChunks.array.length <= reg14 >> 7) {
      }
      if (0 <= reg14 && 127) {
      }
      if (128 <= reg14 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      // _serverRegularUpdate@23608
      _serverRegularUpdate(this, this.resources.dynamicChunks.array.array[reg14 >> 7].data[reg14 && 127], reg14);
      if (this.resources.dynamicChunks.array.array[reg14 >> 7].data[reg14 && 127].miningProgress == 0) {
        if (this.resources.dynamicChunks.array.array[reg14 >> 7].data[reg14 && 127]._count == 0) {
          if (this.resources.dynamicChunks.array.array[reg14 >> 7].data[reg14 && 127]._maxCountLow || this.resources.dynamicChunks.array.array[reg14 >> 7].data[reg14 && 127]._countExtra << 4 && 3840 != 0) {
          }
        }
        if (false) {
          if (this.resourceInfs.length <= this.resources.staticChunks.array.array[reg13 >> 7].data[reg13 && 127].guidIndex) {
          }
          if (this.resourceInfs.array[this.resources.staticChunks.array.array[reg13 >> 7].data[reg13 && 127].guidIndex].id != "ShipWreck_Core") {
          }
        }
      }
      if (!true) {
        // remove@313
      }
    }
  }

  function resourceSyncServerRegularUpdate(_: Int) {
    if (this.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= resId) {
    }
    if (this.resources.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + this.resources.count)
    }
    if (this.resources.staticChunks.array.length <= reg7 >> 7) {
    }
    if (0 <= reg7 && 127) {
    }
    if (128 <= reg7 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (this.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= reg7) {
    }
    if (this.resources.count <= reg7) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg7 + "; count: " + this.resources.count)
    }
    if (this.resources.dynamicChunks.array.length <= reg8 >> 7) {
    }
    if (0 <= reg8 && 127) {
    }
    if (128 <= reg8 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (this.resources.dynamicChunks.array.array[reg8 >> 7].data[reg8 && 127].miningProgress == 0) {
      if (this.resources.dynamicChunks.array.array[reg8 >> 7].data[reg8 && 127]._count == 0) {
        if (this.resources.dynamicChunks.array.array[reg8 >> 7].data[reg8 && 127]._maxCountLow || this.resources.dynamicChunks.array.array[reg8 >> 7].data[reg8 && 127]._countExtra << 4 && 3840 != 0) {
        }
      }
      if (false) {
        if (this.resourceInfs.length <= this.resources.staticChunks.array.array[reg7 >> 7].data[reg7 && 127].guidIndex) {
        }
      }
      if (this.resourceInfs.array[this.resources.staticChunks.array.array[reg7 >> 7].data[reg7 && 127].guidIndex].id != "ShipWreck_Core") {
      }
    }
    if (true) {
      // indexOf@314
      if (0 > this.resourcesServerRegularUpdate.indexOf(reg8, null)) {
        // push@302
      }
      // syncServerRegularUpdate@5087
      this.syncServerRegularUpdate();
    } else {
      // remove@313
    }
  }

  function getResource(_: Int): st.PlanetResourceProxy {
    return new st.PlanetResourceProxy@15393(this, resId);
  }

  function getDepositsInRange(range: h3d.VectorImpl, _: Float): haxe.ds.StringMap {
    var deps = new haxe.ds.StringMap@137();
    // closure capture
    <construct0>().0 = pos;
    // closure capture
    <construct0>().1 = range;
    // closure capture
    <construct0>().2 = deps;
    // closure : <none>@25873
    if (this.resources != null) {
      while (this.resources.count > 0) {
        reg11++;
        if (new st.PlanetResourceProxy@15393(this, 0).s.x == 0) {
          continue;
        }
        (r: other, _: st.PlanetResourceProxy) -> {
          if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
          }
          // get_depositItem@1340
          if (get_depositItem(reg1.mgr.resourceInfs.array[reg1.s.guidIndex].props) != null) {
            // math_sqrt@15808
            if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
            }
            // get@532
            var count = r.2.get(reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id);
            if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
            }
            count++;
            // set@533
            r.2.set(reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id, count);
          }
        }(new st.PlanetResourceProxy@15393(this, 0));
      }
    }
    return deps;
  }

  function rpcExplode__impl(damageReceivers: Int, _: hl.types.ArrayObj): Bool {
    if (this.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= resId) {
    }
    if (this.resources.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + this.resources.count)
    }
    if (this.resources.staticChunks.array.length <= reg7 >> 7) {
    }
    if (0 <= reg7 && 127) {
    }
    if (128 <= reg7 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (this.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= reg7) {
    }
    if (this.resources.count <= reg7) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg7 + "; count: " + this.resources.count)
    }
    if (this.resources.dynamicChunks.array.length <= reg8 >> 7) {
    }
    if (0 <= reg8 && 127) {
    }
    if (128 <= reg8 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (this.resourceInfs.length <= this.resources.staticChunks.array.array[reg7 >> 7].data[reg7 && 127].guidIndex) {
    }
    // _explode@23597
    return _explode(this, this.resources.staticChunks.array.array[reg7 >> 7].data[reg7 && 127], this.resources.dynamicChunks.array.array[reg8 >> 7].data[reg8 && 127], this.resourceInfs.array[this.resources.staticChunks.array.array[reg7 >> 7].data[reg7 && 127].guidIndex], reg8, damageReceivers);
  }

  function rpcCollect__impl(_: Int): hl.types.ArrayObj {
    if (this.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= resId) {
    }
    if (this.resources.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + this.resources.count)
    }
    if (this.resources.staticChunks.array.length <= reg6 >> 7) {
    }
    if (0 <= reg6 && 127) {
    }
    if (128 <= reg6 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (this.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= reg6) {
    }
    if (this.resources.count <= reg6) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg6 + "; count: " + this.resources.count)
    }
    if (this.resources.dynamicChunks.array.length <= reg7 >> 7) {
    }
    if (0 <= reg7 && 127) {
    }
    if (128 <= reg7 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (this.resourceInfs.length <= this.resources.staticChunks.array.array[reg6 >> 7].data[reg6 && 127].guidIndex) {
    }
    // _collect@23599
    return _collect(this, this.resources.dynamicChunks.array.array[reg7 >> 7].data[reg7 && 127], this.resources.staticChunks.array.array[reg6 >> 7].data[reg6 && 127], reg7, this.resourceInfs.array[this.resources.staticChunks.array.array[reg6 >> 7].data[reg6 && 127].guidIndex]);
  }

  function rpcDismantle__impl(_: Int): hl.types.ArrayObj {
    // getPlayer@5073
    var p = this.getPlayer();
    var r = new st.PlanetResourceProxy@15393(this, resId);
    // allowDismantle@23570
    if (!r.allowDismantle(p)) {
      return null;
    }
    if (r.mgr.resourceInfs.length <= r.s.guidIndex) {
    }
    // _dismantle@23600
    var loot = _dismantle(r.mgr, r.d, r.s, r.id, r.mgr.resourceInfs.array[r.s.guidIndex]);
    // event@6967
    p.event(SpecialAction([unknown enum variant]));
    return loot;
  }

  function adminGenerateItemStats__impl(systemBlacklist: <none>, _: hl.types.ArrayObj) {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    var sector = null;
    if (get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors == null) {
    }
    while (get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.length > 0) {
      reg9++;
      if (get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.length <= 0) {
      }
      // getName@11646
      // toLowerCase@1
      // toLowerCase@1
      if (get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.array[0].getName().toLowerCase() == sectorName.toLowerCase()) {
        sector = get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.array[0];
        break;
      }
    }
    if (sector == null) {
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
      new dynobj@10325()["lineNumber"] = 1020;
      new dynobj@10325()["className"] = "st.PlanetResourceManager";
      new dynobj@10325()["methodName"] = "adminGenerateItemStats__impl";
      trace("Sector " + sectorName + " not found");
      return;
    }
    // closure capture
    <construct0>().0 = systemBlacklist;
    // closure capture
    <construct0>().1 = sector;
    // closure : <none>@25874
    var foreachPlanet = (fn: other, _: Function) -> {
      if (fn.1.systems == null) {
      }
      while (fn.1.systems.array.length > 0) {
        reg9++;
        if (fn.1.systems.array.length <= 0) {
          var s = null;
        }
        s = fn.1.systems.array.array[0];
        // getName@5534
        // indexOf@75
        if (0 <= fn.0.indexOf(s.getName(), null)) {
          continue;
        }
        if (s.planets == null) {
        }
        while (s.planets.array.length > 0) {
          reg10++;
          if (s.planets.array.length <= 0) {
            var p = null;
          }
          p = s.planets.array.array[0];
          reg1(p);
        }
      }
    };
    // getPlayer@5073
    var player = this.getPlayer();
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var count = allocI32(alloc_bytes(4), 1);
    // closure : <none>@25875
    foreachPlanet(count.<none>);
    if (count.length <= 0) {
    }
    if (count.bytes[0 << 2] == 0) {
      // notify@6924
      notify(player, "ResGenCsv", "AlreadyGenerated", null, null);
      return;
    }
    // closure capture
    <construct0>().0 = foreachPlanet;
    // closure capture
    <construct0>().1 = player;
    // closure capture
    <construct0>().2 = count;
    // closure : <none>@25876
    var onDone = (_: other) -> {
      if (reg0.2.length <= 0) {
        // __expand@332
        reg0.2.__expand(0);
      }
      reg0.2.bytes[0 << 2]--;
      reg0.2.bytes[0 << 2] = reg0.2.bytes[0 << 2];
      if (reg0.2.length <= 0) {
      }
      if (reg0.2.bytes[0 << 2] == 0) {
        new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
        new dynobj@10325()["lineNumber"] = 1044;
        new dynobj@10325()["className"] = "st.PlanetResourceManager";
        new dynobj@10325()["methodName"] = "adminGenerateItemStats__impl";
        trace("Resources generated");
        new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
        new dynobj@10325()["lineNumber"] = 1045;
        new dynobj@10325()["className"] = "st.PlanetResourceManager";
        new dynobj@10325()["methodName"] = "adminGenerateItemStats__impl";
        trace("Counting resources");
        var resCount = new haxe.ds.StringMap@137();
        // closure : <none>@25877
        reg0.0(resCount.<none>);
        new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
        new dynobj@10325()["lineNumber"] = 1058;
        new dynobj@10325()["className"] = "st.PlanetResourceManager";
        new dynobj@10325()["methodName"] = "adminGenerateItemStats__impl";
        trace("Calculating expectations");
        var resExp = new haxe.ds.StringMap@137();
        if (resCount == null) {
        } else {
          if (resCount. == null) {
          }
        }
        while (new haxe.iterators.MapKeyValueIterator@12961(resCount).hasNext()) {
          var res = new haxe.iterators.MapKeyValueIterator@12961(resCount).next().key;
          var count = new haxe.iterators.MapKeyValueIterator@12961(resCount).next().value;
          // get@532
          var inf = $Data.resource.byId.get(res);
          // getItemsExpectations@22873
          var exp = getItemsExpectations(inf, true);
          if (exp.length == 0) {
            continue;
          }
          // alloc_array@333
          // <none>@334
          var exp2 = <none>(alloc_array([missing expr], 0));
          while (exp.length > 0) {
            if (exp.length <= 0) {
              var e = null;
            }
            e = exp.array[0];
            0++;
            if (e.it == null) {
              continue;
            }
            // push@64
          }
          // set@533
          resExp.set(res, exp2);
        }
        var expectations = new haxe.ds.StringMap@137();
        if (resExp == null) {
        } else {
          if (resExp. == null) {
          }
        }
        while (new haxe.iterators.MapKeyValueIterator@12961(resExp).hasNext()) {
          res = new haxe.iterators.MapKeyValueIterator@12961(resExp).next().key;
          exp = new haxe.iterators.MapKeyValueIterator@12961(resExp).next().value;
          while (exp.length > 0) {
            if (exp.length <= 0) {
              e = null;
            }
            e = exp.array[0];
            0++;
            // get@532
            if (expectations.get(e.it) != null) {
              var data = expectations.get(e.it);
            }
            // alloc_array@333
            // <none>@334
            data = {avgDay: 0, avgNight: 0, res: <none>(alloc_array([missing expr], 0))};
            data.avgDay = data.avgDay + e.amtDay;
            data.avgNight = data.avgNight + e.amtNight;
            // indexOf@75
            if (0 > data.res.indexOf(res, null)) {
              // push@64
            }
            // set@533
            expectations.set(e.it, data);
          }
        }
        new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
        new dynobj@10325()["lineNumber"] = 1084;
        new dynobj@10325()["className"] = "st.PlanetResourceManager";
        new dynobj@10325()["methodName"] = "adminGenerateItemStats__impl";
        trace("Writing csv");
        var sb = new StringBuf@3665();
        // add@377
        sb.add("Item,Average (Day),Average (Night),Resources
");
        if (expectations == null) {
        } else {
          if (expectations. == null) {
          }
        }
        while (new haxe.iterators.MapKeyValueIterator@12961(expectations).hasNext()) {
          var it = new haxe.iterators.MapKeyValueIterator@12961(expectations).next().key;
          data = new haxe.iterators.MapKeyValueIterator@12961(expectations).next().value;
          if (it == null) {
          }
          // __add__@21
          // ftos@618
          // __alloc__@16
          // __add__@21
          // __add__@21
          // ftos@618
          // __alloc__@16
          // __add__@21
          // __add__@21
          // join@61
          // __add__@21
          // __add__@21
          // add@377
          sb.add(it + "," + __alloc__(ftos(data.avgDay, 1084), 1084) + "," + __alloc__(ftos(data.avgNight, 1084), 1084) + "," + data.res.join(" ") + "
");
        }
        // toString@380
        // saveContent@15991
        saveContent("resGen.csv", sb.toString());
        new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
        new dynobj@10325()["lineNumber"] = 1090;
        new dynobj@10325()["className"] = "st.PlanetResourceManager";
        new dynobj@10325()["methodName"] = "adminGenerateItemStats__impl";
        trace("resGen.csv saved");
        // notify@6924
        notify(reg0.1, "ResGenCsv", "Generated", null, null);
      }
    };
    // __add__@21
    new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
    new dynobj@10325()["lineNumber"] = 1095;
    new dynobj@10325()["className"] = "st.PlanetResourceManager";
    new dynobj@10325()["methodName"] = "adminGenerateItemStats__impl";
    trace("Generating resources for sector " + sectorName);
    // closure : <none>@25879
    foreachPlanet(onDone.<none>);
  }

  function adminReplenishResources__impl() {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var changed = <none>(alloc_array([missing expr], 1));
    // closure : <none>@25880
    if (this.resources != null) {
      while (this.resources.count > 0) {
        reg12++;
        if (new st.PlanetResourceProxy@15393(this, 0).s.x == 0) {
          continue;
        }
        changed.<none>(new st.PlanetResourceProxy@15393(this, 0));
      }
    }
    if (changed.length <= 0) {
    }
    if (!changed.array[0]) {
      new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
      new dynobj@10325()["lineNumber"] = 1113;
      new dynobj@10325()["className"] = "st.PlanetResourceManager";
      new dynobj@10325()["methodName"] = "adminReplenishResources__impl";
      trace("No resources to replenish");
    }
  }

  function adminGetShipWrecksInfo__impl(): <none> {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // getPlayer@5073
    var player = this.getPlayer();
    // getShipWreckCounts@8075
    var countInfos = this.getShipWreckCounts();
    var mePos = if (player.currentShip != null) {
      new h3d.VectorImpl@664(player.currentShip.x, player.currentShip.y, player.currentShip.z);
    } else {
      new h3d.VectorImpl@664(player.persona.x, player.persona.y, player.persona.z);
    };
    var closestDS = -1;
    var closestCoreId = -1;
    var closestCoreRemCount = -1;
    var lastMinedS = -1;
    while (countInfos.roots.length > 0) {
      if (countInfos.roots.length <= 0) {
        var pid = 0;
      }
      pid = countInfos.roots.bytes[0 << 2];
      var i = 0;
      i++;
      if (this.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= pid) {
      }
      if (this.resources.count <= pid) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + pid + "; count: " + this.resources.count)
      }
      if (this.resources.staticChunks.array.length <= reg35 >> 7) {
      }
      if (0 <= reg35 && 127) {
      }
      if (128 <= reg35 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var res.s = this.resources.staticChunks.array.array[reg35 >> 7].data[reg35 && 127];
      if (this.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg35) {
      }
      if (this.resources.count <= reg35) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg35 + "; count: " + this.resources.count)
      }
      if (this.resources.dynamicChunks.array.length <= reg36 >> 7) {
      }
      if (0 <= reg36 && 127) {
      }
      if (128 <= reg36 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var res.d = this.resources.dynamicChunks.array.array[reg36 >> 7].data[reg36 && 127];
      if (res.d.lastMining > lastMinedS) {
        lastMinedS = res.d.lastMining;
      }
      var ds = mePos.x - res.s.x * mePos.x - res.s.x + mePos.y - res.s.y * mePos.y - res.s.y + mePos.z - res.s.z * mePos.z - res.s.z;
      if (closestDS <= ds) {
      }
      closestDS = ds;
      closestCoreId = reg36;
      if (countInfos.childCounts.length <= i) {
      }
      closestCoreRemCount = countInfos.childCounts.bytes[i << 2];
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    var nowS = get_value(st.$State.CURRENT_MODE).0.state.time;
    var sToD = 0.000011574074074074073;
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    if (0 > this.lastShipWreckCycleTimeS) {
    } else {
      // ftos@618
      // __alloc__@16
      // __add__@21
    }
    // __add__@21
    // __add__@21
    if (0 > lastMinedS) {
    } else {
      // ftos@618
      // __alloc__@16
      // __add__@21
    }
    // __add__@21
    // __add__@21
    if (0 > this.lastSpawnedShipWreckTimeS) {
    } else {
      // ftos@618
      // __alloc__@16
      // __add__@21
    }
    // __add__@21
    var s = "Wrecks: " + countInfos.roots.length + "
Last cycle: " + __alloc__(ftos(nowS - this.lastShipWreckCycleTimeS * sToD, nowS - this.lastShipWreckCycleTimeS), nowS - this.lastShipWreckCycleTimeS) + " days ago" + "
Last mining: " + __alloc__(ftos(nowS - lastMinedS * sToD, nowS - lastMinedS), nowS - lastMinedS) + " days ago" + "
Last spawned: " + __alloc__(ftos(nowS - this.lastSpawnedShipWreckTimeS * sToD, nowS - this.lastSpawnedShipWreckTimeS), nowS - this.lastSpawnedShipWreckTimeS) + " days ago";
    if (closestCoreId != -1) {
      if (this.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= closestCoreId) {
      }
      if (this.resources.count <= closestCoreId) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + closestCoreId + "; count: " + this.resources.count)
      }
      if (this.resources.staticChunks.array.length <= reg29 >> 7) {
      }
      if (0 <= reg29 && 127) {
      }
      if (128 <= reg29 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var core.s = this.resources.staticChunks.array.array[reg29 >> 7].data[reg29 && 127];
      if (this.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg29) {
      }
      if (this.resources.count <= reg29) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg29 + "; count: " + this.resources.count)
      }
      if (this.resources.dynamicChunks.array.length <= reg30 >> 7) {
      }
      if (0 <= reg30 && 127) {
      }
      if (128 <= reg30 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var core.d = this.resources.dynamicChunks.array.array[reg30 >> 7].data[reg30 && 127];
      // math_sqrt@15808
      var d = math_sqrt(mePos.x - core.s.x * mePos.x - core.s.x + mePos.y - core.s.y * mePos.y - core.s.y + mePos.z - core.s.z * mePos.z - core.s.z);
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      s = s + "
Closest: " + d * $Const.DISTANCE_TO_NANOPARSEC + " np, " + closestCoreRemCount + "/" + core.d._maxCountLow || core.d._countExtra << 4 && 3840;
    }
    return s;
  }

  function getExportData(_: Bool): <none> {
    var buf = new StringBuf@3665();
    if (header) {
      // get_system@5483
      // __add__@21
      // __add__@21
      // add@377
      buf.add("Sector;System;Planet;Where;Res;Deposit;Count;Used;%;" + this.planet.get_system().sector.quadrant.id + "
");
    }
    var linkedByKind = new haxe.ds.StringMap@137();
    while ($Data.resource.all.length > 0) {
      reg18++;
      if ($Data.resource.all.length <= 0) {
        var r = null;
      }
      r = $Data.resource.all.array[0];
      if (r.props.linkedResource != null) {
        // set@533
        linkedByKind.set(r.id, r.props.linkedResource);
      }
    }
    // closure capture
    <construct0>().0 = buf;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@25881
    var addRes = (where: other, id: <none>, count: <none>, _: other) -> {
      // get_system@5483
      // get@1022
      if (get(where.1.planet.get_system().sector.id) != null) {
      }
      // get_system@5483
      // getName@5534
      if (reg3.dep) {
      }
      if (reg3.tot == 0) {
      } else {
        // ftos@618
        // __alloc__@16
        // __add__@21
      }
      // alloc_array@333
      alloc_array([missing expr], 9)[0] = null;
      alloc_array([missing expr], 9)[1] = where.1.planet.get_system().getName();
      alloc_array([missing expr], 9)[2] = where.1.planet.<field86>();
      alloc_array([missing expr], 9)[3] = id;
      alloc_array([missing expr], 9)[4] = count;
      alloc_array([missing expr], 9)[5] = "";
      alloc_array([missing expr], 9)[6] = reg3.tot;
      alloc_array([missing expr], 9)[7] = reg3.used;
      alloc_array([missing expr], 9)[8] = "" + __alloc__(ftos(reg3.used * 1000 / reg3.tot / 10, reg3.used * 1000 / reg3.tot), reg3.used * 1000 / reg3.tot);
      // <none>@334
      // alloc@626
      var arr = alloc(<none>(alloc_array([missing expr], 9)), true);
      // join@557
      // __add__@21
      // add@377
      where.0.add(arr.join(";") + "
");
    };
    // closure capture
    <construct0>().0 = linkedByKind;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@25882
    var countRes = (r: other, light: <none>, pois: other, _: hl.types.ArrayObj) -> {
      // get@532
      var isDeposit = if ($Data.resource.byId.get(light).type == 3) {
        true;
      } else {
        false;
      };
      // isGenerated@8056
      if (!r.1.isGenerated()) {
        return {dep: isDeposit, tot: 0, used: 0};
      }
      // alloc_bytes@14396
      alloc_bytes(4)[0 << 2] = 0;
      0++;
      // allocI32@53
      var tot = allocI32(alloc_bytes(4), 1);
      // alloc_bytes@14396
      alloc_bytes(4)[0 << 2] = 0;
      0++;
      // allocI32@53
      var used = allocI32(alloc_bytes(4), 1);
      // alloc_array@333
      // <none>@334
      var bases = <none>(alloc_array([missing expr], 0));
      if (r.1.planet.spaceBases == null) {
      }
      while (r.1.planet.spaceBases.array.length > 0) {
        reg11++;
        if (r.1.planet.spaceBases.array.length <= 0) {
          var b = null;
        }
        b = r.1.planet.spaceBases.array.array[0];
        if (b != null) {
          if (b.abandonedTime <= 0) {
            // getEffectiveRadius@17155
            // math_pow@620
            // push@64
          }
        }
      }
      // closure capture
      <construct0>().0 = r.0;
      // closure capture
      <construct0>().1 = r.1;
      // closure capture
      <construct0>().2 = light;
      // closure capture
      <construct0>().3 = pois;
      // closure capture
      <construct0>().4 = reg3;
      // closure capture
      <construct0>().5 = isDeposit;
      // closure capture
      <construct0>().6 = tot;
      // closure capture
      <construct0>().7 = used;
      // closure capture
      <construct0>().8 = bases;
      // closure : <none>@25883
      if (r.1.resources != null) {
        while (r.1.resources.count > 0) {
          reg43++;
          if (new st.PlanetResourceProxy@15393(r.1, 0).s.x == 0) {
            continue;
          }
          (res: other, _: st.PlanetResourceProxy) -> {
            if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
            }
            if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id != res.2) {
              if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
              }
              // get@532
            }
            if (res.0.get(reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id) == res.2) {
              if (res.3 != null) {
                if (res.3 != null) {
                  // getSunLightAtPosition@7227
                }
                if (res.3 == false) {
                }
              }
              if (false) {
                return;
              }
              if (res.4 != null) {
                var found = false;
                while (res.4.length > 0) {
                  if (res.4.length <= 0) {
                    var p = null;
                  }
                  p = res.4.array[0];
                  0++;
                  // math_sqrt@15808
                  found = true;
                  break;
                }
                if (!found) {
                  return;
                }
              }
              if (res.6.length <= 0) {
                // __expand@332
                res.6.__expand(0);
              }
              res.6.bytes[0 << 2]++;
              res.6.bytes[0 << 2] = res.6.bytes[0 << 2];
              if (res.5) {
                while (res.8.length > 0) {
                  if (res.8.length <= 0) {
                    var b = null;
                  }
                  b = res.8.array[0];
                  0++;
                  if (res.7.length <= 0) {
                    // __expand@332
                    res.7.__expand(0);
                  }
                  res.7.bytes[0 << 2]++;
                  res.7.bytes[0 << 2] = res.7.bytes[0 << 2];
                  break;
                }
              } else {
                if (reg1.d._count == 0) {
                  if (res.7.length <= 0) {
                    // __expand@332
                    res.7.__expand(0);
                  }
                  res.7.bytes[0 << 2]++;
                  res.7.bytes[0 << 2] = res.7.bytes[0 << 2];
                }
              }
            }
          }(new st.PlanetResourceProxy@15393(r.1, 0));
        }
      }
      if (tot.length <= 0) {
      }
      if (used.length <= 0) {
      }
      return {dep: isDeposit, tot: tot.bytes[0 << 2], used: used.bytes[0 << 2]};
    };
    // getList@8064
    while (reg2.getList(-1, true, null).length > 0) {
      if (reg2.getList(-1, true, null).length <= 0) {
        r = null;
      }
      r = reg2.getList(-1, true, null).array[0];
      0++;
      addRes("light", r, countRes(r, true, null));
      addRes("dark", r, countRes(r, false, null));
    }
    // alloc_array@333
    // alloc_array@333
    // <none>@334
    // alloc_array@333
    // <none>@334
    alloc_array([missing expr], 2)[0] = {name: "poi", pois: <none>(alloc_array([missing expr], 0)), res: <none>(alloc_array([missing expr], 0))};
    // alloc_array@333
    // <none>@334
    // alloc_array@333
    // <none>@334
    alloc_array([missing expr], 2)[1] = {name: "poi-dark", pois: <none>(alloc_array([missing expr], 0)), res: <none>(alloc_array([missing expr], 0))};
    // <none>@334
    var poiGroups = <none>(alloc_array([missing expr], 2));
    // getPOIs@8054
    while (reg2.getPOIs().length > 0) {
      if (reg2.getPOIs().length <= 0) {
        var p = null;
      }
      p = reg2.getPOIs().array[0];
      var i = 0;
      i++;
      // getSunLightAtPosition@7227
      var idx = 1;
      idx = 0;
      if (poiGroups.length <= idx) {
        var g = null;
      }
      g = poiGroups.array[idx];
      // getSize@7218
      // push@64
      // getList@8064
      while (reg2.getList(i, null, null).length > 0) {
        if (reg2.getList(i, null, null).length <= 0) {
          r = null;
        }
        r = reg2.getList(i, null, null).array[0];
        0++;
        // indexOf@75
        if (0 > g.res.indexOf(r, null)) {
          // push@64
        }
      }
    }
    while (poiGroups.length > 0) {
      if (poiGroups.length <= 0) {
        g = null;
      }
      g = poiGroups.array[0];
      0++;
      while (g.res.length > 0) {
        if (g.res.length <= 0) {
          r = null;
        }
        r = g.res.array[0];
        0++;
        addRes(g.name, r, countRes(r, null, g.pois));
      }
    }
    // toString@380
    return buf.toString();
  }

  function debugPrintSummary() {
    var s = "";
    if (this.summary.map == null) {
    } else {
      if (this.summary.map. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(this.summary.map).hasNext()) {
      var guid = new haxe.iterators.MapKeyValueIterator@12961(this.summary.map).next().key;
      var data = new haxe.iterators.MapKeyValueIterator@12961(this.summary.map).next().value;
      // get@1271
      if (get(guid) != null) {
        var k = get(guid).id;
      }
      k = null;
      var count = data && 65535;
      if (data && 131072 != 0) {
        var inDay = true;
      }
      inDay = false;
      if (data && 65536 != 0) {
        var inNight = true;
      }
      inNight = false;
      if (k == null) {
      }
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // __add__@21
      s = s + "- " + k + " x" + count + " ";
      if (inDay) {
        // __add__@21
        s = s + "D";
      }
      if (inNight) {
        // __add__@21
        s = s + "N";
      }
      if (null == null) {
        if (data && -16777216 != 0) {
        }
      }
      if (null != null) {
      }
      if (0 <= null) {
      }
      if (null != null) {
        if (8 <= null) {
          if (null == null) {
          }
          // string@388
          // __add__@21
          // __add__@21
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 101;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace("[ERROR] " + "Resource summary invalid POI index " + string(null));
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
          logError("spacecraft", getVersion(), "Resource summary invalid POI index " + string(null), false, new dynobj@10325(), null, null);
        }
      }
      if (data && 1 << 24 + null != 0) {
      }
      if (false) {
        // __add__@21
        s = s + " POI ";
      }
      var numPOI = 0;
      if (data && 16777216 != 0) {
      }
      if (false) {
        if (numPOI > 0) {
          // __add__@21
          s = s + ", ";
        }
        // itos@24
        // __alloc__@16
        // __add__@21
        s = s + 0;
        numPOI++;
      }
      if (data && 33554432 != 0) {
      }
      if (false) {
        if (numPOI > 0) {
          // __add__@21
          s = s + ", ";
        }
        // itos@24
        // __alloc__@16
        // __add__@21
        s = s + 1;
        numPOI++;
      }
      if (data && 67108864 != 0) {
      }
      if (false) {
        if (numPOI > 0) {
          // __add__@21
          s = s + ", ";
        }
        // itos@24
        // __alloc__@16
        // __add__@21
        s = s + 2;
        numPOI++;
      }
      if (data && 134217728 != 0) {
      }
      if (false) {
        if (numPOI > 0) {
          // __add__@21
          s = s + ", ";
        }
        // itos@24
        // __alloc__@16
        // __add__@21
        s = s + 3;
        numPOI++;
      }
      if (data && 268435456 != 0) {
      }
      if (false) {
        if (numPOI > 0) {
          // __add__@21
          s = s + ", ";
        }
        // itos@24
        // __alloc__@16
        // __add__@21
        s = s + 4;
        numPOI++;
      }
      if (data && 536870912 != 0) {
      }
      if (false) {
        if (numPOI > 0) {
          // __add__@21
          s = s + ", ";
        }
        // itos@24
        // __alloc__@16
        // __add__@21
        s = s + 5;
        numPOI++;
      }
      if (data && 1073741824 != 0) {
      }
      if (false) {
        if (numPOI > 0) {
          // __add__@21
          s = s + ", ";
        }
        // itos@24
        // __alloc__@16
        // __add__@21
        s = s + 6;
        numPOI++;
      }
      if (data && -2147483648 != 0) {
      }
      if (false) {
        if (numPOI > 0) {
          // __add__@21
          s = s + ", ";
        }
        // itos@24
        // __alloc__@16
        // __add__@21
        s = s + 7;
        numPOI++;
      }
      // __add__@21
      s = s + "
";
    }
    new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
    new dynobj@10325()["lineNumber"] = 1375;
    new dynobj@10325()["className"] = "st.PlanetResourceManager";
    new dynobj@10325()["methodName"] = "debugPrintSummary";
    trace(s);
  }

  function getCLID(): Int {
    return st.$PlanetResourceManager.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@11266
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5040
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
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
    schema.isFinal = isClassFinal(st.$PlanetResourceManager.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (this.planet != null) {
      this.planet.__bits1(mark, from);
    }
    if (this.instances != null) {
      if (this.instances == null) {
      }
      while (this.instances.array.length > 0) {
        reg5++;
        if (this.instances.array.length <= 0) {
          var __val = null;
        }
        __val = this.instances.array.array[0];
        if (__val != null) {
          // markReferences@9655
          __val.markReferences(mark, from);
        }
      }
    }
    if (from == null) {
      if (this.resources != null) {
        // markReferences@11240
        this.resources.markReferences(mark, from);
      }
    } else {
      if (from == null) {
      } else {
        // hi64get@14398
      }
      var groups = hi64get(from, this.__uid);
      if (groups && 1 != 0) {
      }
      if (groups && 8 != 0) {
        if (this.resources != null) {
          // markReferences@11240
          this.resources.markReferences(mark, from);
        }
      }
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5042
    this.clearReferences(mark);
    if (this.planet != null) {
      if (this.planet.__mark && -2147483648 != 0) {
        // set_planet@8107
      } else {
        this.planet.__bits2(mark);
      }
    }
    var __arr = this.instances;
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
          // clearReferences@9656
          __val.clearReferences(mark);
        }
      }
    }
    if (this.resources != null) {
      if (this.resources.__mark && -2147483648 != 0) {
        // set_resources@8045
      } else {
        // clearReferences@11241
        this.resources.clearReferences(mark);
      }
    }
  }

  function unserializeInit() {
    // unserializeInit@4996
    this.unserializeInit();
    // alloc_bytes@14396
    // allocGUID@59
    if (allocGUID(alloc_bytes(0), 0) == null) {
    }
    // set_resourceGuids@8046
    // set_generationState@8123
    // set_lastShipWreckCycleTimeS@8126
    // set_lastSpawnedShipWreckTimeS@8129
    // alloc_bytes@14396
    // allocI32@53
    this.resourcesServerRegularUpdate = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.clientResources = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocI32@53
    this.clientResourcesById = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.resourceInfs = <none>(alloc_array([missing expr], 0));
    this.pendingClientResourceRebuild = false;
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@11267
    doUnserialize(__ctx, this);
  }

  function __net_mark_planet(_: ent.Planet): ent.Planet {
    if (this.planet != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    return v;
  }

  function set_planet(_: ent.Planet): ent.Planet {
    if (this.planet != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    this.planet = v;
    return v;
  }

  function get_networkPropPlanet(): Int {
    return 1;
  }

  function __net_mark_resSignature(_: Int): Int {
    if (this.resSignature != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    return v;
  }

  function set_resSignature(_: Int): Int {
    if (this.resSignature != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    this.resSignature = v;
    return v;
  }

  function get_networkPropResSignature(): Int {
    return 2;
  }

  function __net_mark_instances(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.instances != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 3);
      }
    }
    return v;
  }

  function set_instances(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.instances != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 3);
      }
    }
    this.instances = v;
    return v;
  }

  function get_networkPropInstances(): Int {
    return 3;
  }

  function __net_mark_summary(_: hxbit.MapData): hxbit.MapData {
    if (this.summary != v) {
      // networkSetBit@5031
      this.networkSetBit(4);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 4);
      }
    }
    return v;
  }

  function set_summary(_: hxbit.MapData): hxbit.MapData {
    if (this.summary != v) {
      // networkSetBit@5031
      this.networkSetBit(4);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 4);
      }
    }
    this.summary = v;
    return v;
  }

  function get_networkPropSummary(): Int {
    return 4;
  }

  function __net_mark_resources(_: st.PlanetResources): st.PlanetResources {
    if (this.resources != v) {
      // networkSetBit@5031
      this.networkSetBit(5);
    }
    return v;
  }

  function get_networkPropResources(): Int {
    return 5;
  }

  function __net_mark_resourceGuids(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.resourceGuids != v) {
      // networkSetBit@5031
      this.networkSetBit(6);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 6);
      }
    }
    return v;
  }

  function get_networkPropResourceGuids(): Int {
    return 6;
  }

  function __net_mark_generationState(_: Bool): Bool {
    if (this.generationState != v) {
      // networkSetBit@5031
      this.networkSetBit(7);
    }
    return v;
  }

  function set_generationState(_: Bool): Bool {
    if (this.generationState != v) {
      // networkSetBit@5031
      this.networkSetBit(7);
    }
    this.generationState = v;
    return v;
  }

  function get_networkPropGenerationState(): Int {
    return 7;
  }

  function __net_mark_lastShipWreckCycleTimeS(_: Int): Int {
    if (this.lastShipWreckCycleTimeS != v) {
      // networkSetBit@5031
      this.networkSetBit(8);
    }
    return v;
  }

  function set_lastShipWreckCycleTimeS(_: Int): Int {
    if (this.lastShipWreckCycleTimeS != v) {
      // networkSetBit@5031
      this.networkSetBit(8);
    }
    this.lastShipWreckCycleTimeS = v;
    return v;
  }

  function get_networkPropLastShipWreckCycleTimeS(): Int {
    return 8;
  }

  function __net_mark_lastSpawnedShipWreckTimeS(_: Int): Int {
    if (this.lastSpawnedShipWreckTimeS != v) {
      // networkSetBit@5031
      this.networkSetBit(9);
    }
    return v;
  }

  function set_lastSpawnedShipWreckTimeS(_: Int): Int {
    if (this.lastSpawnedShipWreckTimeS != v) {
      // networkSetBit@5031
      this.networkSetBit(9);
    }
    this.lastSpawnedShipWreckTimeS = v;
    return v;
  }

  function get_networkPropLastSpawnedShipWreckTimeS(): Int {
    return 9;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@5046
        this.networkSetBitCond(b);
      case 1:
        // networkSetBit@5031
        this.networkSetBit(1);
      case 2:
        // networkSetBit@5031
        this.networkSetBit(2);
      case 3:
        // networkSetBit@5031
        this.networkSetBit(3);
      case 4:
        // networkSetBit@5031
        this.networkSetBit(4);
      case 5:
        // networkSetBit@5031
        this.networkSetBit(5);
      case 6:
        // networkSetBit@5031
        this.networkSetBit(6);
      case 7:
        // networkSetBit@5031
        this.networkSetBit(7);
      case 8:
        // networkSetBit@5031
        this.networkSetBit(8);
      case 9:
        // networkSetBit@5031
        this.networkSetBit(9);
    }
  }

  function rpcExplode(damageReceivers: Int, onResult: hl.types.ArrayObj, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@8059
      if (!this.networkAllow(1, 1, this.__host.self.ownerObject)) {
        // networkGetName@8145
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
      // closure : <none>@25884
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
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(resId);
        if (damageReceivers == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
          break;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(damageReceivers.length + 1);
        while (damageReceivers.length > 0) {
          if (damageReceivers.length <= 0) {
          }
          0++;
          if (damageReceivers.array[0] == null) {
          }
          if (damageReceivers.array[0]. == null) {
            damageReceivers.array[0]. = damageReceivers.array[0];
          }
          // addKnownRef@5305
          this.__host.clients.array[0].ctx.addKnownRef(damageReceivers.array[0]);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, onResult.<none>.<none>));
      }
      return;
    }
    // rpcExplode__impl@8091
    var _v = this.rpcExplode__impl(resId, damageReceivers);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function rpcCollect(onResult: Int, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@8059
      if (!this.networkAllow(1, 2, this.__host.self.ownerObject)) {
        // networkGetName@8145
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
      // closure : <none>@25885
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
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(resId);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, onResult.<none>.<none>));
      }
      return;
    }
    // rpcCollect__impl@8092
    var _v = this.rpcCollect__impl(resId);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function rpcDismantle(onResult: Int, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@8059
      if (!this.networkAllow(1, 3, this.__host.self.ownerObject)) {
        // networkGetName@8145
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
      // closure : <none>@25886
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
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(resId);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, onResult.<none>.<none>));
      }
      return;
    }
    // rpcDismantle__impl@8093
    var _v = this.rpcDismantle__impl(resId);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function adminGenerateItemStats(systemBlacklist: <none>, _: hl.types.ArrayObj) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@8059
      if (!this.networkAllow(1, 4, this.__host.self.ownerObject)) {
        // networkGetName@8145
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
        // addString@5139
        this.__host.clients.array[0].ctx.addString(sectorName);
        if (systemBlacklist == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
          break;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(systemBlacklist.length + 1);
        while (systemBlacklist.length > 0) {
          if (systemBlacklist.length <= 0) {
          }
          0++;
          // addString@5139
          this.__host.clients.array[0].ctx.addString(systemBlacklist.array[0]);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, null));
      }
      return;
    }
    // adminGenerateItemStats__impl@8094
    this.adminGenerateItemStats__impl(sectorName, systemBlacklist);
  }

  function adminReplenishResources() {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@8059
      if (!this.networkAllow(1, 5, this.__host.self.ownerObject)) {
        // networkGetName@8145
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
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 5, null));
      }
      return;
    }
    // adminReplenishResources__impl@8095
    this.adminReplenishResources__impl();
  }

  function adminGetShipWrecksInfo(_: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@8059
      if (!this.networkAllow(1, 6, this.__host.self.ownerObject)) {
        // networkGetName@8145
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
      // closure : <none>@25887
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
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, onResult.<none>.<none>));
      }
      return;
    }
    // adminGetShipWrecksInfo__impl@8096
    var _v = this.adminGetShipWrecksInfo__impl();
    if (onResult != null) {
      onResult(_v);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
    if (b1 && 2 != 0) {
      if (this.planet == null) {
      } else {
        if (this.planet. == null) {
          this.planet. = this.planet;
        }
      }
      ctx.input(this.planet);
    }
    if (b1 && 4 != 0) {
      // addInt@5121
      ctx.addInt(this.resSignature);
    }
    if (b1 && 8 != 0) {
      if (this.instances == null) {
      }
      if (this.instances.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.instances.array.length + 1);
        while (this.instances.array.length > 0) {
          if (this.instances.array.length <= 0) {
          }
          0++;
          if (this.instances.array.array[0] == null) {
          }
          if (this.instances.array.array[0]. == null) {
            this.instances.array.array[0]. = this.instances.array.array[0];
          }
          ctx.input(this.instances.array.array[0]);
        }
      }
    }
    if (b1 && 16 != 0) {
      if (this.summary == null) {
      }
      if (this.summary.map == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // alloc_bytes@14396
        // allocGUID@59
        // keys@598
        while (this.summary.map.keys().hasNext()) {
          // push@98
        }
        // addInt@5121
        ctx.addInt(reg25.length + 1);
        while (allocGUID(alloc_bytes(0), 0).length > 0) {
          if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          }
          0++;
          // addInt64@5123
          ctx.addInt64(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]);
          // get@595
          // addInt@5121
          ctx.addInt(this.summary.map.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]));
        }
      }
    }
    if (b1 && 32 != 0) {
      if (this.resources == null) {
      } else {
        if (this.resources. == null) {
          this.resources. = this.resources;
        }
      }
      ctx.input(this.resources);
    }
    if (b1 && 64 != 0) {
      if (this.resourceGuids == null) {
      }
      if (this.resourceGuids.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.resourceGuids.array.length + 1);
        while (this.resourceGuids.array.length > 0) {
          if (this.resourceGuids.array.length <= 0) {
          }
          0++;
          // addInt64@5123
          ctx.addInt64(this.resourceGuids.array.bytes[0 << 3]);
        }
      }
    }
    if (b1 && 128 != 0) {
      // addBool@5126
      ctx.addBool(this.generationState);
    }
    if (b1 && 256 != 0) {
      // addInt@5121
      ctx.addInt(this.lastShipWreckCycleTimeS);
    }
    if (b1 && 512 != 0) {
      // addInt@5121
      ctx.addInt(this.lastSpawnedShipWreckTimeS);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      // set_planet@8107
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4 != 0) {
      this.__host.isSyncingProperty = 2;
      // getInt@5133
      // set_resSignature@8110
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8 != 0) {
      this.__host.isSyncingProperty = 3;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg15++;
          var e0 = ctx.usedStructs(ent.b.$InstanceEntrance, ent.b.$InstanceEntrance.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_instances@8113
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16 != 0) {
      this.__host.isSyncingProperty = 4;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        while (ctx.getInt() > 0) {
          ctx.getInt()--;
          // getInt64@362
          ctx.inPos = ctx.inPos + 8;
          var k0 = ctx.input.getInt64(ctx.inPos);
          // getInt@5133
          var v0 = ctx.getInt();
          // set@594
          new haxe.ds.Int64Map@156().set(k0, v0);
        }
      }
      if (new haxe.ds.Int64Map@156() == null) {
      } else {
        if (new haxe.ds.Int64Map@156() == null) {
        } else {
          if (new haxe.ds.Int64Map@156(). == null) {
          }
        }
      }
      // set_summary@8116
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 32 != 0) {
      this.__host.isSyncingProperty = 5;
      // set_resources@8045
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 64 != 0) {
      this.__host.isSyncingProperty = 6;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_bytes@14396
        // allocGUID@59
        while (ctx.getInt() > 0) {
          reg15++;
          // getInt64@362
          ctx.inPos = ctx.inPos + 8;
          e0 = ctx.input.getInt64(ctx.inPos);
          if (allocGUID(alloc_bytes(0), 0).length <= 0) {
            // __expand@128
            allocGUID(alloc_bytes(0), 0).__expand(0);
          }
          allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
        }
      }
      if (allocGUID(alloc_bytes(0), 0) == null) {
      }
      // set_resourceGuids@8046
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 128 != 0) {
      this.__host.isSyncingProperty = 7;
      reg4++;
      ctx.inPos = reg4;
      // get@351
      if (ctx.input.get(ctx.inPos) != 0) {
      }
      // set_generationState@8123
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 256 != 0) {
      this.__host.isSyncingProperty = 8;
      // getInt@5133
      // set_lastShipWreckCycleTimeS@8126
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 512 != 0) {
      this.__host.isSyncingProperty = 9;
      // getInt@5133
      // set_lastSpawnedShipWreckTimeS@8129
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 218;
    if (groups && 1 != 0) {
      mask = mask || 772;
    }
    if (groups && 8 != 0) {
      mask = mask || 32;
    }
    return mask;
  }

  function getNoSaveMask(): other {
    var mask = 0 << 32 || 128 && haxe._Int64.$Int64_Impl_.MASK;
    // getNoSaveMask@5050
    mask = mask || this.getNoSaveMask();
    return mask;
  }

  function networkInitProxys() {
    // networkInitProxys@5014
    this.networkInitProxys();
    // alloc_bytes@14396
    // allocGUID@59
    if (allocGUID(alloc_bytes(0), 0) == null) {
    }
    // set_resourceGuids@8046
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
        var resId = null;
        var damageReceivers = null;
        // getInt@5133
        resId = __ctx.getInt();
        // getInt@5133
        if (__ctx.getInt() == 0) {
          damageReceivers = null;
        } else {
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          damageReceivers = <none>(alloc_array([missing expr], 0));
          while (__ctx.getInt() > 0) {
            reg22++;
            // getRef@5162
            var e0 = __ctx.getRef(ent.$Unit, ent.$Unit.__clid);
            if (damageReceivers.length <= 0) {
              // __expand@84
              damageReceivers.__expand(0);
            }
            damageReceivers.array[0] = e0;
          }
        }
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
            // networkAllow@8059
          }
        }
        if (!this.networkAllow(1, 1, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // rpcExplode__impl@8091
        var result = this.rpcExplode__impl(resId, damageReceivers);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 2:
        resId = null;
        // getInt@5133
        resId = __ctx.getInt();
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
            // networkAllow@8059
          }
        }
        if (!this.networkAllow(1, 2, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // rpcCollect__impl@8092
        result = this.rpcCollect__impl(resId);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        if (reg17 == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          // addInt@5121
          __ctx.addInt(reg17.length + 1);
          while (result.length > 0) {
            if (result.length <= 0) {
            }
            0++;
            if (result.array[0] == null) {
              // addByte@5118
              __ctx.addByte(0);
            }
            // serialize@7176
            result.array[0].serialize(__ctx);
          }
        }
      case 3:
        resId = null;
        // getInt@5133
        resId = __ctx.getInt();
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
            // networkAllow@8059
          }
        }
        if (!this.networkAllow(1, 3, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // rpcDismantle__impl@8093
        result = this.rpcDismantle__impl(resId);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        if (reg17 == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          // addInt@5121
          __ctx.addInt(reg17.length + 1);
          while (result.length > 0) {
            if (result.length <= 0) {
            }
            0++;
            if (result.array[0] == null) {
              // addByte@5118
              __ctx.addByte(0);
            }
            // serialize@7176
            result.array[0].serialize(__ctx);
          }
        }
      case 4:
        var sectorName = null;
        var systemBlacklist = null;
        // getString@5142
        sectorName = __ctx.getString();
        // getInt@5133
        if (__ctx.getInt() == 0) {
          systemBlacklist = null;
        } else {
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          systemBlacklist = <none>(alloc_array([missing expr], 0));
          while (__ctx.getInt() > 0) {
            reg16++;
            // getString@5142
            e0 = __ctx.getString();
            if (systemBlacklist.length <= 0) {
              // __expand@84
              systemBlacklist.__expand(0);
            }
            systemBlacklist.array[0] = e0;
          }
        }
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
            // networkAllow@8059
          }
        }
        if (!this.networkAllow(1, 4, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminGenerateItemStats__impl@8094
        this.adminGenerateItemStats__impl(sectorName, systemBlacklist);
      case 5:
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
            // networkAllow@8059
          }
        }
        if (!this.networkAllow(1, 5, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminReplenishResources__impl@8095
        this.adminReplenishResources__impl();
      case 6:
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
            // networkAllow@8059
          }
        }
        if (!this.networkAllow(1, 6, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminGetShipWrecksInfo__impl@8096
        result = this.adminGetShipWrecksInfo__impl();
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addString@5139
        __ctx.addString(result);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    alloc_array([missing expr], 2)[1] = PArray(PSerializable("ent.Unit"));
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    alloc_array([missing expr], 2)[1] = PArray([unknown enum variant]);
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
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
        return "planet";
        return "resSignature";
        return "instances";
        return "summary";
        return "resources";
        return "resourceGuids";
        return "generationState";
        return "lastShipWreckCycleTimeS";
        return "lastSpawnedShipWreckTimeS";
        return "rpcExplode";
        return "rpcCollect";
        return "rpcDismantle";
        return "adminGenerateItemStats";
        return "adminReplenishResources";
        return "adminGetShipWrecksInfo";
    }
  }
}

class st.$PlanetResourceManager extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(_: ent.Planet) {
    this.pendingClientResourceRebuild = false;
    // alloc_array@333
    // <none>@334
    this.resourceInfs = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocI32@53
    this.clientResourcesById = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.clientResources = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocI32@53
    this.resourcesServerRegularUpdate = allocI32(alloc_bytes(0), 0);
    this.lastSpawnedShipWreckTimeS = -1;
    this.lastShipWreckCycleTimeS = -1;
    this.generationState = false;
    // __constructor__@5334
    __constructor__(this, p);
    // set_planet@8107
    // getClass@15771
    if (getClass(this) == st.$PlanetResourceManager) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doUnserialize(__this: st.PlanetResourceManager) {
    // set_planet@8107
    if (__ctx.visibilityGroups && 1 != 0) {
      // getInt@5133
      // set_resSignature@8110
    } else {
      // set_resSignature@8110
    }
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg14++;
        var e0 = __ctx.usedStructs(ent.b.$InstanceEntrance, ent.b.$InstanceEntrance.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_instances@8113
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        var k0 = __ctx.input.getInt64(__ctx.inPos);
        // getInt@5133
        var v0 = __ctx.getInt();
        // set@594
        new haxe.ds.Int64Map@156().set(k0, v0);
      }
    }
    if (new haxe.ds.Int64Map@156() == null) {
    } else {
      if (new haxe.ds.Int64Map@156() == null) {
      } else {
        if (new haxe.ds.Int64Map@156(). == null) {
        }
      }
    }
    // set_summary@8116
    if (__ctx.visibilityGroups && 8 != 0) {
      // set_resources@8045
    } else {
      // set_resources@8045
    }
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocGUID@59
      while (__ctx.getInt() > 0) {
        reg14++;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        e0 = __ctx.input.getInt64(__ctx.inPos);
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          // __expand@128
          allocGUID(alloc_bytes(0), 0).__expand(0);
        }
        allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    if (allocGUID(alloc_bytes(0), 0) == null) {
    }
    // set_resourceGuids@8046
    if (!__ctx.forSave) {
      reg8++;
      __ctx.inPos = reg8;
      // get@351
      if (__ctx.input.get(__ctx.inPos) != 0) {
      }
      // set_generationState@8123
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // getInt@5133
      // set_lastShipWreckCycleTimeS@8126
    } else {
      // set_lastShipWreckCycleTimeS@8126
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // getInt@5133
      // set_lastSpawnedShipWreckTimeS@8129
    } else {
      // set_lastSpawnedShipWreckTimeS@8129
    }
  }

  dynamic function fetchResourceInf(): other {
    // get@1271
    var inf = get(guid);
    // get_linkedResource@1348
    if (get_linkedResource(inf.props) != null) {
      // makeSubResource@22894
      inf = makeSubResource(inf);
    }
    return inf;
  }

  dynamic function doSerialize(__this: st.PlanetResourceManager) {
    if (__this.planet == null) {
    } else {
      if (__this.planet. == null) {
        __this.planet. = __this.planet;
      }
    }
    __ctx.input(__this.planet);
    if (__ctx.visibilityGroups && 1 != 0) {
      // addInt@5121
      __ctx.addInt(__this.resSignature);
    }
    if (__this.instances == null) {
    }
    if (__this.instances.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.instances.array.length + 1);
      while (__this.instances.array.length > 0) {
        if (__this.instances.array.length <= 0) {
        }
        0++;
        if (__this.instances.array.array[0] == null) {
        }
        if (__this.instances.array.array[0]. == null) {
          __this.instances.array.array[0]. = __this.instances.array.array[0];
        }
        __ctx.input(__this.instances.array.array[0]);
      }
    }
    if (__this.summary == null) {
    }
    if (__this.summary.map == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_bytes@14396
      // allocGUID@59
      // keys@598
      while (__this.summary.map.keys().hasNext()) {
        // push@98
      }
      // addInt@5121
      __ctx.addInt(reg23.length + 1);
      while (allocGUID(alloc_bytes(0), 0).length > 0) {
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]);
        // get@595
        // addInt@5121
        __ctx.addInt(__this.summary.map.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]));
      }
    }
    if (__ctx.visibilityGroups && 8 != 0) {
      if (__this.resources == null) {
      } else {
        if (__this.resources. == null) {
          __this.resources. = __this.resources;
        }
      }
      __ctx.input(__this.resources);
    }
    if (__this.resourceGuids == null) {
    }
    if (__this.resourceGuids.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.resourceGuids.array.length + 1);
      while (__this.resourceGuids.array.length > 0) {
        if (__this.resourceGuids.array.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(__this.resourceGuids.array.bytes[0 << 3]);
      }
    }
    if (!__ctx.forSave) {
      // addBool@5126
      __ctx.addBool(__this.generationState);
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // addInt@5121
      __ctx.addInt(__this.lastShipWreckCycleTimeS);
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // addInt@5121
      __ctx.addInt(__this.lastSpawnedShipWreckTimeS);
    }
  }
}

class st._PlanetResourceManager.$ResourceSummaryValue_Impl_ extends hl.Class {

  dynamic function setInDay(b: Bool) {
    if (b) {
    }
  }

  dynamic function _hx_new(): Int {
    return 0;
  }

  dynamic function setInPOI(poiIndex: Int, b: Bool) {
    if (0 <= poiIndex) {
    }
    if (8 <= poiIndex) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Resource summary invalid POI index " + poiIndex);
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
      logError("spacecraft", getVersion(), "Resource summary invalid POI index " + poiIndex, false, new dynobj@10325(), null, null);
      return;
    }
    if (b) {
    }
  }

  dynamic function setCount(c: Int) {
    if (0 <= c) {
    }
    if (c > 65535) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Resource summary invalid count " + c);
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
      logError("spacecraft", getVersion(), "Resource summary invalid count " + c, false, new dynobj@10325(), null, null);
      return;
    }
  }

  dynamic function clearPOIs() {}

  dynamic function setInNight(b: Bool) {
    if (b) {
    }
  }

  dynamic function setOutsidePOI(b: Bool) {
    if (b) {
    }
  }

  dynamic function isInDay(): Bool {
    if (this && 131072 != 0) {
    }
    return false;
  }

  dynamic function isInPOI(poiIndex: other): Bool {
    if (poiIndex == null) {
      if (this && -16777216 != 0) {
      }
      return false;
    }
    if (poiIndex != null) {
    }
    if (0 <= poiIndex) {
    }
    if (poiIndex != null) {
      if (8 <= poiIndex) {
        if (poiIndex == null) {
        } else {
          // string@388
        }
        // __add__@21
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Resource summary invalid POI index " + string(poiIndex));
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
        logError("spacecraft", getVersion(), "Resource summary invalid POI index " + string(poiIndex), false, new dynobj@10325(), null, null);
        return false;
      }
    }
    if (this && 1 << 24 + poiIndex != 0) {
    }
    return false;
  }

  dynamic function getCount(): Int {
    return this && 65535;
  }

  dynamic function setBit(i: Int, b: Bool): Int {
    if (b) {
      return x || 1 << i;
    }
    return x && 1 << i ^ -1;
  }

  dynamic function isOutsidePOI(): Bool {
    if (this && 8388608 != 0) {
    }
    return false;
  }

  dynamic function isInNight(): Bool {
    if (this && 65536 != 0) {
    }
    return false;
  }
}

static function <none>(res: st.PlanetResourceManager, _: st.PlanetResourceProxy) {
  if (reg1.d.miningProgress == 0) {
    if (reg1.d._count == 0) {
      if (reg1.d._maxCountLow || reg1.d._countExtra << 4 && 3840 != 0) {
      }
    }
    if (false) {
      if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
      }
    }
    if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id != "ShipWreck_Core") {
    }
  }
  if (true) {
    // indexOf@314
    if (0 > res.resourcesServerRegularUpdate.indexOf(reg1.id, null)) {
      // push@302
    }
  }
}

static function <none>(r: st.PlanetResourceManager, _: st.PlanetResourceProxy) {
  if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
  }
}

static function <none>(_: st.PlanetResourceManager) {
  // run@11191
  reg0.generator.run(null);
}

static function <none>(_: other) {
  // onGenerated@8073
  reg0.2.onGenerated(reg0.1);
  if (reg0.0 != null) {
    reg0.0();
  }
}

static function <none>(_: hl.types.ArrayObj): other {
  if (reg0.length <= reg0.length - 1) {
  }
  return reg0.array[reg0.length - 1];
}

static function <none>(_: hl.types.ArrayObj): other {
  if (reg0.length <= reg0.length - 1) {
  }
  return reg0.array[reg0.length - 1];
}

static function <none>(_: hl.types.ArrayObj): other {
  if (reg0.length <= reg0.length - 1) {
  }
  return reg0.array[reg0.length - 1];
}

static function <none>(res: other, _: st.PlanetResourceProxy) {
  if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
  }
  if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type == 1) {
    if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
    }
    // getOrbitCoordinatesFromPos@5497
    // push@64
    if ($Main.PREFS.debugResources) {
      if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id == null) {
      }
      // __add__@21
      // __add__@21
      // __add__@21
      // closure : <none>@25863
      // string@388
      // __add__@21
      new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
      new dynobj@10325()["lineNumber"] = 511;
      new dynobj@10325()["className"] = "st.PlanetResourceManager";
      new dynobj@10325()["methodName"] = "getGenExclusionZones";
      trace("Exclusion zone near " + "" + reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id + " " + string(res.0.<none>));
    }
  } else {
    if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
    }
    if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id == "BaliseInstance") {
      if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
      }
      // getOrbitCoordinatesFromPos@5497
      // push@64
      if ($Main.PREFS.debugResources) {
        if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id == null) {
        }
        // __add__@21
        // __add__@21
        // __add__@21
        // closure : <none>@25864
        // string@388
        // __add__@21
        new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
        new dynobj@10325()["lineNumber"] = 511;
        new dynobj@10325()["className"] = "st.PlanetResourceManager";
        new dynobj@10325()["methodName"] = "getGenExclusionZones";
        trace("Exclusion zone near " + "" + reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id + " " + string(res.0.<none>));
      }
    }
  }
}

static function <none>(id: haxe.ds.IntMap, _: Int) {
  // set@2579
  id.set(reg1, true);
}

static function <none>(res: other, _: st.PlanetResourceProxy) {
  var nearBase = false;
  if (res.1.planet.spaceBases == null) {
  }
  while (res.1.planet.spaceBases.array.length > 0) {
    reg10++;
    if (res.1.planet.spaceBases.array.length <= 0) {
      var sb = null;
    }
    sb = res.1.planet.spaceBases.array.array[0];
    // isInEffectiveRadius@17157
    if (sb.isInEffectiveRadius(new h3d.VectorImpl@664(reg1.s.x, reg1.s.y, reg1.s.z))) {
      nearBase = true;
      break;
    }
  }
  if (nearBase) {
    res.0(reg1.id);
    return;
  }
  if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
  }
  if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id == "BaliseInstance") {
    res.0(reg1.id);
    return;
  }
  if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
  }
  if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type == 1) {
    res.0(reg1.id);
  }
}

static function <none>(res: other, _: st.PlanetResourceProxy) {
  var pid = reg1.s.parentIdPlusOne - 1;
  if (0 <= pid) {
    var parent.mgr = res.2;
    if (parent.mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= pid) {
    }
    if (parent.mgr.resources.count <= pid) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + pid + "; count: " + parent.mgr.resources.count)
    }
    if (parent.mgr.resources.staticChunks.array.length <= reg13 >> 7) {
    }
    if (0 <= reg13 && 127) {
    }
    if (128 <= reg13 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    var parent.s = parent.mgr.resources.staticChunks.array.array[reg13 >> 7].data[reg13 && 127];
    if (parent.mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= reg13) {
    }
    if (parent.mgr.resources.count <= reg13) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg13 + "; count: " + parent.mgr.resources.count)
    }
    if (parent.mgr.resources.dynamicChunks.array.length <= reg14 >> 7) {
    }
    if (0 <= reg14 && 127) {
    }
    if (128 <= reg14 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    var parent.d = parent.mgr.resources.dynamicChunks.array.array[reg14 >> 7].data[reg14 && 127];
    if (parent.mgr.resourceInfs.length <= parent.s.guidIndex) {
    }
    if (parent.mgr.resourceInfs.array[parent.s.guidIndex].id == "ShipWreck_Core") {
      // indexOf@314
      var i = res.0.indexOf(reg14, null);
      if (i == -1) {
        i = res.0.length;
        // push@302
        // push@302
      }
      if (res.1.length <= i) {
        // __expand@332
        res.1.__expand(i);
      }
      res.1.bytes[i << 2] = res.1.bytes[i << 2] + 1;
    }
  }
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(res: haxe.ds.IntMap, _: st.PlanetResourceProxy) {
  // exists@2581
  if (!res.exists(reg1.id)) {
    // resetSlot@11229
    reg1.mgr.resources.resetSlot(reg1.id);
  }
}

static function <none>(_: other): Int {
  if (reg0.2.length > 0) {
    // pop@301
    return reg0.2.pop();
  }
  if (reg0.1.length <= 0) {
    // __expand@332
    reg0.1.__expand(0);
  }
  reg0.1.bytes[0 << 2]++;
  reg0.1.bytes[0 << 2] = reg0.1.bytes[0 << 2];
  while (reg0.0.exists(reg0.1.bytes[0 << 2])) {
    if (reg0.1.length <= 0) {
    }
    // exists@2581
    if (reg0.1.length <= 0) {
      // __expand@332
      reg0.1.__expand(0);
    }
    reg0.1.bytes[0 << 2]++;
    reg0.1.bytes[0 << 2] = reg0.1.bytes[0 << 2];
  }
  if (reg0.1.length <= 0) {
  }
  if (reg0.3.resources.count <= reg0.1.bytes[0 << 2]) {
    if (reg0.1.length <= 0) {
    }
    // resize@11224
    reg0.3.resources.resize(reg0.1.bytes[0 << 2] + 1);
  }
  if (reg0.1.length <= 0) {
  }
  return reg0.1.bytes[0 << 2];
}

static function <none>(res: other, _: st.PlanetResourceProxy) {
  if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
  }
  // getMainResource@22209
  var resKind2 = getMainResource(reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id);
  if (resKind2 == res.3) {
    // getSunLightAtPosition@7227
  }
  if (false == res.0) {
    if (res.2.length <= 0) {
      // __expand@332
      res.2.__expand(0);
    }
    res.2.bytes[0 << 2]++;
    res.2.bytes[0 << 2] = res.2.bytes[0 << 2];
    if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
    }
    if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id == "BaliseInstance") {
    } else {
      if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
      }
      if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type != 3) {
        if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
        }
      }
      if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type == 6) {
      } else {
        if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
        }
        if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type == 1) {
        }
      }
    }
    if (true) {
      // _getCount@23586
    }
    if (_getCount(reg1.mgr, reg1.id, reg1.d, null) <= 0) {
      if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
      }
      if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id == "BaliseInstance") {
      } else {
        if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
        }
        if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type != 3) {
          if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
          }
        }
        if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type == 6) {
        } else {
          if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
          }
          if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].type == 1) {
          }
        }
      }
      if (true) {
        if (reg1.d._maxCountLow || reg1.d._countExtra << 4 && 3840 > 0) {
        }
      }
    }
    if (false) {
      // push@302
    }
  }
}

static function <none>(a: st.PlanetResourceManager, b: Int, _: Int): Int {
  if (a.resources == null) {
    // thrown@23
    throw thrown("Accessing null PlanetResources")
  }
  if (0 <= b) {
  }
  if (a.resources.count <= b) {
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // thrown@23
    throw thrown("Accessing resource out of bounds " + b + "; count: " + a.resources.count)
  }
  if (a.resources.staticChunks.array.length <= reg7 >> 7) {
  }
  if (0 <= reg7 && 127) {
  }
  if (128 <= reg7 && 127) {
    // thrown@23
    throw thrown("OOB")
  }
  if (a.resources == null) {
    // thrown@23
    throw thrown("Accessing null PlanetResources")
  }
  if (0 <= reg7) {
  }
  if (a.resources.count <= reg7) {
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // thrown@23
    throw thrown("Accessing resource out of bounds " + reg7 + "; count: " + a.resources.count)
  }
  if (a.resources.dynamicChunks.array.length <= reg8 >> 7) {
  }
  if (0 <= reg8 && 127) {
  }
  if (128 <= reg8 && 127) {
    // thrown@23
    throw thrown("OOB")
  }
  var ta = a.resources.dynamicChunks.array.array[reg8 >> 7].data[reg8 && 127].lastMining;
  if (a.resources == null) {
    // thrown@23
    throw thrown("Accessing null PlanetResources")
  }
  if (0 <= reg2) {
  }
  if (a.resources.count <= reg2) {
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // thrown@23
    throw thrown("Accessing resource out of bounds " + reg2 + "; count: " + a.resources.count)
  }
  if (a.resources.staticChunks.array.length <= reg29 >> 7) {
  }
  if (0 <= reg29 && 127) {
  }
  if (128 <= reg29 && 127) {
    // thrown@23
    throw thrown("OOB")
  }
  if (a.resources == null) {
    // thrown@23
    throw thrown("Accessing null PlanetResources")
  }
  if (0 <= reg29) {
  }
  if (a.resources.count <= reg29) {
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // thrown@23
    throw thrown("Accessing resource out of bounds " + reg29 + "; count: " + a.resources.count)
  }
  if (a.resources.dynamicChunks.array.length <= reg30 >> 7) {
  }
  if (0 <= reg30 && 127) {
  }
  if (128 <= reg30 && 127) {
    // thrown@23
    throw thrown("OOB")
  }
  var tb = a.resources.dynamicChunks.array.array[reg30 >> 7].data[reg30 && 127].lastMining;
  if (ta > tb) {
    return -1;
  }
  if (tb > ta) {
    return 1;
  }
  return 0;
}

static function <none>(r: other, _: st.PlanetResourceProxy) {
  if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
  }
  // get_depositItem@1340
  if (get_depositItem(reg1.mgr.resourceInfs.array[reg1.s.guidIndex].props) != null) {
    // math_sqrt@15808
    if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
    }
    // get@532
    var count = r.2.get(reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id);
    if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
    }
    count++;
    // set@533
    r.2.set(reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id, count);
  }
}

static function <none>(fn: other, _: Function) {
  if (fn.1.systems == null) {
  }
  while (fn.1.systems.array.length > 0) {
    reg9++;
    if (fn.1.systems.array.length <= 0) {
      var s = null;
    }
    s = fn.1.systems.array.array[0];
    // getName@5534
    // indexOf@75
    if (0 <= fn.0.indexOf(s.getName(), null)) {
      continue;
    }
    if (s.planets == null) {
    }
    while (s.planets.array.length > 0) {
      reg10++;
      if (s.planets.array.length <= 0) {
        var p = null;
      }
      p = s.planets.array.array[0];
      reg1(p);
    }
  }
}

static function <none>(p: hl.types.ArrayBytes_Int, _: ent.Planet) {
  // isGenerated@8056
  if (!reg1.res.isGenerated()) {
    if (p.length <= 0) {
      // __expand@332
      p.__expand(0);
    }
    p.bytes[0 << 2]++;
    p.bytes[0 << 2] = p.bytes[0 << 2];
  }
}

static function <none>(r: other, _: st.PlanetResourceProxy) {
  if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
  }
  // get@532
  var count = if (r.0.get(reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id) != null) {
    r.0.get(reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id);
  } else {
    {countDay: 0, countNight: 0};
  };
  // getOrbitCoordinatesFromPos@5497
  var coord = r.1.getOrbitCoordinatesFromPos(new h3d.VectorImpl@664(reg1.s.x, reg1.s.y, reg1.s.z));
  var light = r.1.<field93>(coord.lat, coord.lon, coord.alt);
  count.countDay++;
  count.countDay = count.countDay;
  count.countNight++;
  count.countNight = count.countNight;
  if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
  }
  // set@533
  r.0.set(reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id, count);
}

static function <none>(p: haxe.ds.StringMap, _: ent.Planet) {
  // closure capture
  <construct0>().0 = p;
  // closure capture
  <construct0>().1 = reg1;
  // closure : <none>@25878
  if (reg1.res.resources != null) {
    while (reg1.res.resources.count > 0) {
      reg10++;
      if (new st.PlanetResourceProxy@15393(reg1.res, 0).s.x == 0) {
        continue;
      }
      (r: other, _: st.PlanetResourceProxy) -> {
        if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
        }
        // get@532
        var count = if (r.0.get(reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id) != null) {
          r.0.get(reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id);
        } else {
          {countDay: 0, countNight: 0};
        };
        // getOrbitCoordinatesFromPos@5497
        var coord = r.1.getOrbitCoordinatesFromPos(new h3d.VectorImpl@664(reg1.s.x, reg1.s.y, reg1.s.z));
        var light = r.1.<field93>(coord.lat, coord.lon, coord.alt);
        count.countDay++;
        count.countDay = count.countDay;
        count.countNight++;
        count.countNight = count.countNight;
        if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
        }
        // set@533
        r.0.set(reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id, count);
      }(new st.PlanetResourceProxy@15393(reg1.res, 0));
    }
  }
}

static function <none>(_: other) {
  if (reg0.2.length <= 0) {
    // __expand@332
    reg0.2.__expand(0);
  }
  reg0.2.bytes[0 << 2]--;
  reg0.2.bytes[0 << 2] = reg0.2.bytes[0 << 2];
  if (reg0.2.length <= 0) {
  }
  if (reg0.2.bytes[0 << 2] == 0) {
    new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
    new dynobj@10325()["lineNumber"] = 1044;
    new dynobj@10325()["className"] = "st.PlanetResourceManager";
    new dynobj@10325()["methodName"] = "adminGenerateItemStats__impl";
    trace("Resources generated");
    new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
    new dynobj@10325()["lineNumber"] = 1045;
    new dynobj@10325()["className"] = "st.PlanetResourceManager";
    new dynobj@10325()["methodName"] = "adminGenerateItemStats__impl";
    trace("Counting resources");
    var resCount = new haxe.ds.StringMap@137();
    // closure : <none>@25877
    reg0.0(resCount.<none>);
    new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
    new dynobj@10325()["lineNumber"] = 1058;
    new dynobj@10325()["className"] = "st.PlanetResourceManager";
    new dynobj@10325()["methodName"] = "adminGenerateItemStats__impl";
    trace("Calculating expectations");
    var resExp = new haxe.ds.StringMap@137();
    if (resCount == null) {
    } else {
      if (resCount. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(resCount).hasNext()) {
      var res = new haxe.iterators.MapKeyValueIterator@12961(resCount).next().key;
      var count = new haxe.iterators.MapKeyValueIterator@12961(resCount).next().value;
      // get@532
      var inf = $Data.resource.byId.get(res);
      // getItemsExpectations@22873
      var exp = getItemsExpectations(inf, true);
      if (exp.length == 0) {
        continue;
      }
      // alloc_array@333
      // <none>@334
      var exp2 = <none>(alloc_array([missing expr], 0));
      while (exp.length > 0) {
        if (exp.length <= 0) {
          var e = null;
        }
        e = exp.array[0];
        0++;
        if (e.it == null) {
          continue;
        }
        // push@64
      }
      // set@533
      resExp.set(res, exp2);
    }
    var expectations = new haxe.ds.StringMap@137();
    if (resExp == null) {
    } else {
      if (resExp. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(resExp).hasNext()) {
      res = new haxe.iterators.MapKeyValueIterator@12961(resExp).next().key;
      exp = new haxe.iterators.MapKeyValueIterator@12961(resExp).next().value;
      while (exp.length > 0) {
        if (exp.length <= 0) {
          e = null;
        }
        e = exp.array[0];
        0++;
        // get@532
        if (expectations.get(e.it) != null) {
          var data = expectations.get(e.it);
        }
        // alloc_array@333
        // <none>@334
        data = {avgDay: 0, avgNight: 0, res: <none>(alloc_array([missing expr], 0))};
        data.avgDay = data.avgDay + e.amtDay;
        data.avgNight = data.avgNight + e.amtNight;
        // indexOf@75
        if (0 > data.res.indexOf(res, null)) {
          // push@64
        }
        // set@533
        expectations.set(e.it, data);
      }
    }
    new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
    new dynobj@10325()["lineNumber"] = 1084;
    new dynobj@10325()["className"] = "st.PlanetResourceManager";
    new dynobj@10325()["methodName"] = "adminGenerateItemStats__impl";
    trace("Writing csv");
    var sb = new StringBuf@3665();
    // add@377
    sb.add("Item,Average (Day),Average (Night),Resources
");
    if (expectations == null) {
    } else {
      if (expectations. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(expectations).hasNext()) {
      var it = new haxe.iterators.MapKeyValueIterator@12961(expectations).next().key;
      data = new haxe.iterators.MapKeyValueIterator@12961(expectations).next().value;
      if (it == null) {
      }
      // __add__@21
      // ftos@618
      // __alloc__@16
      // __add__@21
      // __add__@21
      // ftos@618
      // __alloc__@16
      // __add__@21
      // __add__@21
      // join@61
      // __add__@21
      // __add__@21
      // add@377
      sb.add(it + "," + __alloc__(ftos(data.avgDay, 1084), 1084) + "," + __alloc__(ftos(data.avgNight, 1084), 1084) + "," + data.res.join(" ") + "
");
    }
    // toString@380
    // saveContent@15991
    saveContent("resGen.csv", sb.toString());
    new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
    new dynobj@10325()["lineNumber"] = 1090;
    new dynobj@10325()["className"] = "st.PlanetResourceManager";
    new dynobj@10325()["methodName"] = "adminGenerateItemStats__impl";
    trace("resGen.csv saved");
    // notify@6924
    notify(reg0.1, "ResGenCsv", "Generated", null, null);
  }
}

static function <none>(p: Function, _: ent.Planet) {
  // generate@8060
}

static function <none>(res: hl.types.ArrayObj, _: st.PlanetResourceProxy) {
  // _getCount@23586
  var prevCount = _getCount(reg1.mgr, reg1.id, reg1.d, null);
  if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
  }
  // _regenerate@23612
  _regenerate(reg1.mgr.resourceInfs.array[reg1.s.guidIndex], reg1.d, reg1.s);
  // _getCount@23586
  var nowCount = _getCount(reg1.mgr, reg1.id, reg1.d, null);
  if (prevCount == 0) {
    if (nowCount > 0) {
      if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
      }
      if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id == null) {
      }
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      new dynobj@10325()["fileName"] = "src/st/PlanetResourceManager.hx";
      new dynobj@10325()["lineNumber"] = 1108;
      new dynobj@10325()["className"] = "st.PlanetResourceManager";
      new dynobj@10325()["methodName"] = "adminReplenishResources__impl";
      trace("Restored " + reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id + " " + prevCount + " -> " + nowCount);
      if (res.length <= 0) {
        // __expand@84
        res.__expand(0);
      }
      res.array[0] = true;
    }
  }
}

static function <none>(where: other, id: <none>, count: <none>, _: other) {
  // get_system@5483
  // get@1022
  if (get(where.1.planet.get_system().sector.id) != null) {
  }
  // get_system@5483
  // getName@5534
  if (reg3.dep) {
  }
  if (reg3.tot == 0) {
  } else {
    // ftos@618
    // __alloc__@16
    // __add__@21
  }
  // alloc_array@333
  alloc_array([missing expr], 9)[0] = null;
  alloc_array([missing expr], 9)[1] = where.1.planet.get_system().getName();
  alloc_array([missing expr], 9)[2] = where.1.planet.<field86>();
  alloc_array([missing expr], 9)[3] = id;
  alloc_array([missing expr], 9)[4] = count;
  alloc_array([missing expr], 9)[5] = "";
  alloc_array([missing expr], 9)[6] = reg3.tot;
  alloc_array([missing expr], 9)[7] = reg3.used;
  alloc_array([missing expr], 9)[8] = "" + __alloc__(ftos(reg3.used * 1000 / reg3.tot / 10, reg3.used * 1000 / reg3.tot), reg3.used * 1000 / reg3.tot);
  // <none>@334
  // alloc@626
  var arr = alloc(<none>(alloc_array([missing expr], 9)), true);
  // join@557
  // __add__@21
  // add@377
  where.0.add(arr.join(";") + "
");
}

static function <none>(res: other, _: st.PlanetResourceProxy) {
  if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
  }
  if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id != res.2) {
    if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
    }
    // get@532
  }
  if (res.0.get(reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id) == res.2) {
    if (res.3 != null) {
      if (res.3 != null) {
        // getSunLightAtPosition@7227
      }
      if (res.3 == false) {
      }
    }
    if (false) {
      return;
    }
    if (res.4 != null) {
      var found = false;
      while (res.4.length > 0) {
        if (res.4.length <= 0) {
          var p = null;
        }
        p = res.4.array[0];
        0++;
        // math_sqrt@15808
        found = true;
        break;
      }
      if (!found) {
        return;
      }
    }
    if (res.6.length <= 0) {
      // __expand@332
      res.6.__expand(0);
    }
    res.6.bytes[0 << 2]++;
    res.6.bytes[0 << 2] = res.6.bytes[0 << 2];
    if (res.5) {
      while (res.8.length > 0) {
        if (res.8.length <= 0) {
          var b = null;
        }
        b = res.8.array[0];
        0++;
        if (res.7.length <= 0) {
          // __expand@332
          res.7.__expand(0);
        }
        res.7.bytes[0 << 2]++;
        res.7.bytes[0 << 2] = res.7.bytes[0 << 2];
        break;
      }
    } else {
      if (reg1.d._count == 0) {
        if (res.7.length <= 0) {
          // __expand@332
          res.7.__expand(0);
        }
        res.7.bytes[0 << 2]++;
        res.7.bytes[0 << 2] = res.7.bytes[0 << 2];
      }
    }
  }
}

static function <none>(r: other, light: <none>, pois: other, _: hl.types.ArrayObj): other {
  // get@532
  var isDeposit = if ($Data.resource.byId.get(light).type == 3) {
    true;
  } else {
    false;
  };
  // isGenerated@8056
  if (!r.1.isGenerated()) {
    return {dep: isDeposit, tot: 0, used: 0};
  }
  // alloc_bytes@14396
  alloc_bytes(4)[0 << 2] = 0;
  0++;
  // allocI32@53
  var tot = allocI32(alloc_bytes(4), 1);
  // alloc_bytes@14396
  alloc_bytes(4)[0 << 2] = 0;
  0++;
  // allocI32@53
  var used = allocI32(alloc_bytes(4), 1);
  // alloc_array@333
  // <none>@334
  var bases = <none>(alloc_array([missing expr], 0));
  if (r.1.planet.spaceBases == null) {
  }
  while (r.1.planet.spaceBases.array.length > 0) {
    reg11++;
    if (r.1.planet.spaceBases.array.length <= 0) {
      var b = null;
    }
    b = r.1.planet.spaceBases.array.array[0];
    if (b != null) {
      if (b.abandonedTime <= 0) {
        // getEffectiveRadius@17155
        // math_pow@620
        // push@64
      }
    }
  }
  // closure capture
  <construct0>().0 = r.0;
  // closure capture
  <construct0>().1 = r.1;
  // closure capture
  <construct0>().2 = light;
  // closure capture
  <construct0>().3 = pois;
  // closure capture
  <construct0>().4 = reg3;
  // closure capture
  <construct0>().5 = isDeposit;
  // closure capture
  <construct0>().6 = tot;
  // closure capture
  <construct0>().7 = used;
  // closure capture
  <construct0>().8 = bases;
  // closure : <none>@25883
  if (r.1.resources != null) {
    while (r.1.resources.count > 0) {
      reg43++;
      if (new st.PlanetResourceProxy@15393(r.1, 0).s.x == 0) {
        continue;
      }
      (res: other, _: st.PlanetResourceProxy) -> {
        if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
        }
        if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id != res.2) {
          if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
          }
          // get@532
        }
        if (res.0.get(reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id) == res.2) {
          if (res.3 != null) {
            if (res.3 != null) {
              // getSunLightAtPosition@7227
            }
            if (res.3 == false) {
            }
          }
          if (false) {
            return;
          }
          if (res.4 != null) {
            var found = false;
            while (res.4.length > 0) {
              if (res.4.length <= 0) {
                var p = null;
              }
              p = res.4.array[0];
              0++;
              // math_sqrt@15808
              found = true;
              break;
            }
            if (!found) {
              return;
            }
          }
          if (res.6.length <= 0) {
            // __expand@332
            res.6.__expand(0);
          }
          res.6.bytes[0 << 2]++;
          res.6.bytes[0 << 2] = res.6.bytes[0 << 2];
          if (res.5) {
            while (res.8.length > 0) {
              if (res.8.length <= 0) {
                var b = null;
              }
              b = res.8.array[0];
              0++;
              if (res.7.length <= 0) {
                // __expand@332
                res.7.__expand(0);
              }
              res.7.bytes[0 << 2]++;
              res.7.bytes[0 << 2] = res.7.bytes[0 << 2];
              break;
            }
          } else {
            if (reg1.d._count == 0) {
              if (res.7.length <= 0) {
                // __expand@332
                res.7.__expand(0);
              }
              res.7.bytes[0 << 2]++;
              res.7.bytes[0 << 2] = res.7.bytes[0 << 2];
            }
          }
        }
      }(new st.PlanetResourceProxy@15393(r.1, 0));
    }
  }
  if (tot.length <= 0) {
  }
  if (used.length <= 0) {
  }
  return {dep: isDeposit, tot: tot.bytes[0 << 2], used: used.bytes[0 << 2]};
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
  if (__ctx != null) {
    __ctx(v0);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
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
  if (__ctx != null) {
    __ctx(v0);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  // getString@5142
  _v = reg1.getString();
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

