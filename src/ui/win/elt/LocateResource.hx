// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.elt.$LocateResource extends hl.Class {
  var ref: domkit.CompLocateResource;

  dynamic function __constructor__() {
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.elt.LocateResource extends ui.Window {
  static var ref: domkit.CompLocateResource;

  static function __constructor__(_: ui.win.elt.LocateResource) {
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    // init@10236
    this.init();
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
    if (this.get_game().me.persona.cinematicSystem != null) {
    }
    var sector = this.get_game().me.persona.currentSystem.sector;
    // alloc_array@333
    // <none>@334
    var knownRes = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var knownDeposits = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var knownItems = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var newResCandidates = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var newDepositsCandidates = <none>(alloc_array([missing expr], 0));
    // getAvailableBeacons@24474
    getAvailableBeacons(this, knownRes, knownDeposits, knownItems, newResCandidates, newDepositsCandidates);
    // mergeDuplicates@24475
    this.mergeDuplicates(knownItems);
    var newRes = null;
    if (newResCandidates.length > 0) {
      if (null == null) {
        // random@386
      } else {
        null.seed = 36969 * null.seed && 65535 + null.seed >> 16;
        null.seed2 = 18000 * null.seed2 && 65535 + null.seed2 >> 16;
      }
      if (newResCandidates.length <= null.seed << 16 + null.seed2 && 1073741823 % newResCandidates.length) {
      }
      newRes = newResCandidates.array[null.seed << 16 + null.seed2 && 1073741823 % newResCandidates.length];
    }
    var newDeposit = null;
    if (newDepositsCandidates.length > 0) {
      if (null == null) {
        // random@386
      } else {
        null.seed = 36969 * null.seed && 65535 + null.seed >> 16;
        null.seed2 = 18000 * null.seed2 && 65535 + null.seed2 >> 16;
      }
      if (newDepositsCandidates.length <= null.seed << 16 + null.seed2 && 1073741823 % newDepositsCandidates.length) {
      }
      newDeposit = newDepositsCandidates.array[null.seed << 16 + null.seed2 && 1073741823 % newDepositsCandidates.length];
    }
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("locate-resource", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("locate-resource", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh1 gtitle"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glist help"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // getName@11646
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "choices"});
    while (knownRes.length > 0) {
      if (knownRes.length <= 0) {
        var r = null;
      }
      r = knownRes.array[0];
      0++;
      var it = new st.ItemResource@14713([missing expr]);
      // getPrice@24472
      var p = this.getPrice([unknown enum variant]);
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = null;
      // getName@6675
      alloc_array([missing expr], 2)[1] = it.getName();
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      // closure capture
      <construct0>().0 = r.res;
      // closure capture
      <construct0>().1 = r.checkInPOI;
      // closure capture
      <construct0>().2 = [unknown enum variant];
      // closure capture
      <construct0>().3 = this;
      // closure : <none>@24478
      tmp.obj.onClick = (_: other) -> {
        // locate@24476
        reg0.3.locate(reg0.0, reg0.1, reg0.2);
      };
      // get_game@8357
      var __attrib = true;
      __attrib = false;
      // initStyle@3802
      tmp.initStyle("enable", __attrib);
      tmp.obj.confirmText = $Texts.locate_resource_confirm({cost: p});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = it;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = p;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("cost", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
    while (knownDeposits.length > 0) {
      if (knownDeposits.length <= 0) {
        r = null;
      }
      r = knownDeposits.array[0];
      0++;
      it = new st.ItemResource@14713([missing expr]);
      // getPrice@24472
      p = this.getPrice([unknown enum variant]);
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = null;
      // getName@6675
      alloc_array([missing expr], 2)[1] = it.getName();
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      // closure capture
      <construct0>().0 = r.res;
      // closure capture
      <construct0>().1 = r.checkInPOI;
      // closure capture
      <construct0>().2 = [unknown enum variant];
      // closure capture
      <construct0>().3 = this;
      // closure : <none>@24479
      tmp.obj.onClick = (_: other) -> {
        // locate@24476
        reg0.3.locate(reg0.0, reg0.1, reg0.2);
      };
      // get_game@8357
      __attrib = true;
      __attrib = false;
      // initStyle@3802
      tmp.initStyle("enable", __attrib);
      tmp.obj.confirmText = $Texts.locate_resource_confirm({cost: p});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = it;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = p;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("cost", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
    while (knownItems.length > 0) {
      if (knownItems.length <= 0) {
        var i = null;
      }
      i = knownItems.array[0];
      0++;
      if (i.it == null) {
        it = null;
      }
      // getCache@17608
      it = getCache(i.it);
      // getPrice@24472
      p = this.getPrice([unknown enum variant]);
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = null;
      alloc_array([missing expr], 2)[1] = it.<field6>();
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      // closure capture
      <construct0>().0 = i.res;
      // closure capture
      <construct0>().1 = i.checkInPOI;
      // closure capture
      <construct0>().2 = [unknown enum variant];
      // closure capture
      <construct0>().3 = this;
      // closure : <none>@24480
      tmp.obj.onClick = (_: other) -> {
        // locate@24476
        reg0.3.locate(reg0.0, reg0.1, reg0.2);
      };
      // get_game@8357
      __attrib = true;
      __attrib = false;
      // initStyle@3802
      tmp.initStyle("enable", __attrib);
      tmp.obj.confirmText = $Texts.locate_resource_confirm({cost: p});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = it;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = p;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("cost", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
    __attrib = if (newRes != null) {
      // getPrice@24472
      p = this.getPrice([unknown enum variant]);
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = null;
      alloc_array([missing expr], 2)[1] = $Texts.locate_resource_new_res;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      // closure capture
      <construct0>().0 = newRes.res;
      // closure capture
      <construct0>().1 = newRes.checkInPOI;
      // closure capture
      <construct0>().2 = [unknown enum variant];
      // closure capture
      <construct0>().3 = this;
      // closure : <none>@24481
      tmp.obj.onClick = (_: other) -> {
        // locate@24476
        reg0.3.locate(reg0.0, reg0.1, reg0.2);
      };
      // get_game@8357
      true;
    } else {
      false;
    };
    // initStyle@3802
    tmp.initStyle("enable", __attrib);
    tmp.obj.confirmText = $Texts.locate_resource_confirm({cost: p});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = p;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("cost", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    __attrib = if (newDeposit != null) {
      // getPrice@24472
      p = this.getPrice([unknown enum variant]);
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = null;
      alloc_array([missing expr], 2)[1] = $Texts.locate_resource_new_deposit;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      // closure capture
      <construct0>().0 = newDeposit.res;
      // closure capture
      <construct0>().1 = newDeposit.checkInPOI;
      // closure capture
      <construct0>().2 = [unknown enum variant];
      // closure capture
      <construct0>().3 = this;
      // closure : <none>@24482
      tmp.obj.onClick = (_: other) -> {
        // locate@24476
        reg0.3.locate(reg0.0, reg0.1, reg0.2);
      };
      // get_game@8357
      true;
    } else {
      false;
    };
    // initStyle@3802
    tmp.initStyle("enable", __attrib);
    tmp.obj.confirmText = $Texts.locate_resource_confirm({cost: p});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = p;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("cost", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // set_enableModal@10234
    // set_enableClose@10232
  }

  function isResourceInSector(checkInPOI: <none>, _: Bool): Bool {
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
    if (this.get_game().me.persona.cinematicSystem != null) {
    }
    if (this.get_game().me.persona.currentSystem.sector.systems == null) {
    }
    while (this.get_game().me.persona.currentSystem.sector.systems.array.length > 0) {
      reg16++;
      if (this.get_game().me.persona.currentSystem.sector.systems.array.length <= 0) {
        var s = null;
      }
      s = this.get_game().me.persona.currentSystem.sector.systems.array.array[0];
      if (s.planets == null) {
      }
      while (s.planets.array.length > 0) {
        reg17++;
        if (s.planets.array.length <= 0) {
          var p = null;
        }
        p = s.planets.array.array[0];
        // hasResource@8061
        if (p.res.hasResource(kind, checkInPOI)) {
          return true;
        }
      }
    }
    return false;
  }

  function getPrice(_: other): Float {
    // get_game@8357
    // getService@12765
    // getResourceDiscoverLocatePrice@17034
    return this.get_game().state.getService(st.service.$SpecialAction).getResourceDiscoverLocatePrice(act);
  }

  function getLookupItems(): hl.types.ArrayObj {
    var items = new hl.types.ArrayObj@45();
    // closure : <none>@24483
    var pushItem = items.<none>;
    // closure : <none>@24484
    var addItem = pushItem.<none>;
    var r = new EReg@256("::inventory\.([A-Za-z0-9_]+)\.([0-9]+)::", "g");
    // get_game@8357
    // getMissions@6966
    while (this.get_game().me.getMissions(null).length > 0) {
      if (this.get_game().me.getMissions(null).length <= 0) {
        var m = null;
      }
      m = this.get_game().me.getMissions(null).array[0];
      0++;
      // get_game@8357
      // get_game@8357
      // getActiveSteps@12881
      var groups = this.get_game().state.missionManager.getActiveSteps(m, this.get_game().me).groups;
      // get_inf@12920
      addItem(m.get_inf().values.item);
      // get_inf@12920
      addItem(m.get_inf().values.item2);
      while (groups.length > 0) {
        var gid = 0;
        gid++;
        if (groups.length <= gid) {
          var sid = 0;
        }
        sid = groups.bytes[gid << 2];
        if (0 > sid) {
          continue;
        }
        // get_inf@12920
        if (m.get_inf().steps.length <= sid) {
          var step = null;
        }
        step = m.get_inf().steps.array[sid];
        var text = step.text;
        while (r.match(text)) {
          // match@607
          // matched@608
          var id = r.matched(1);
          // resolve@551
          var item = $Data.item.resolve(id, true, null);
          if (item != null) {
          }
          addItem(null);
          // matchedRight@610
          text = r.matchedRight();
        }
        if (step.props.lookupItems != null) {
          while (step.props.lookupItems.length > 0) {
            reg29++;
            if (step.props.lookupItems.length <= 0) {
              var i = null;
            }
            i = step.props.lookupItems.array[0];
            if (i.item == null) {
            }
            // getCache@17608
            pushItem(getCache(i.item));
          }
        }
      }
    }
    return items;
  }

  function getAvailableBeacons(knownDeposits: hl.types.ArrayObj, knownItems: hl.types.ArrayObj, newResCandidates: hl.types.ArrayObj, newDepositsCandidates: hl.types.ArrayObj, _: hl.types.ArrayObj) {
    // getLookupItems@24473
    var lookupItems = this.getLookupItems();
    // closure : <none>@24485
    var inLookup = lookupItems.<none>;
    // get_game@8357
    var progress = this.get_game().me.progress;
    var beacons = new haxe.ds.StringMap@137();
    // get_game@8357
    if (null == null) {
    } else {
      // closure : <none>@23743
    }
    // getItems@7149
    while (this.get_game().me.storage.getItems(st.$ItemBeacon, null.<none>).length > 0) {
      if (this.get_game().me.storage.getItems(st.$ItemBeacon, null.<none>).length <= 0) {
        var b = null;
      }
      b = this.get_game().me.storage.getItems(st.$ItemBeacon, null.<none>).array[0];
      0++;
      if (b.kind.constructorIndex == 3) {
        var r = b.kind.0;
        // get@1271
        if (get(r) != null) {
        }
        // set@533
        beacons.set(null, true);
      }
    }
    while ($Data.miningBureau.all.length > 0) {
      reg19++;
      if ($Data.miningBureau.all.length <= 0) {
        var c = null;
      }
      c = $Data.miningBureau.all.array[0];
      // get_game@8357
      if (this.get_game().me.currentShip != null) {
      }
      if (this.get_game().me.persona.cinematicSystem != null) {
      }
      if (c.level != this.get_game().me.persona.currentSystem.sector.inf.resLevel) {
        continue;
      }
      if (c.props.checkInPOI != null) {
        if (c.props.checkInPOI == true) {
          var check = true;
        }
      }
      check = false;
      // isResourceInSector@24471
      if (!this.isResourceInSector(c.resource, check)) {
        continue;
      }
      // get_resource@1013
      // get_depositItem@1340
      if (get_depositItem(get_resource(c).props) != null) {
        var isDeposit = true;
      }
      isDeposit = false;
      if (isDeposit) {
        // isItemKnown@11356
        if (!progress.isItemKnown(c.item)) {
          // isItemKnownByCraft@11355
          if (!progress.isItemKnownByCraft(c.item)) {
            if (!inLookup(c.item)) {
              // isResourceKindScanned@11360
            }
          }
        }
        if (progress.isResourceKindScanned(c.resource)) {
          // push@64
        }
        // exists@534
        if (!beacons.exists(c.resource)) {
          new dynobj@10325()["res"] = c.resource;
          new dynobj@10325()["checkInPOI"] = check;
          // push@64
        }
      }
      // isResourceKindScanned@11360
      if (progress.isResourceKindScanned(c.resource)) {
        new dynobj@10325()["res"] = c.resource;
        new dynobj@10325()["checkInPOI"] = check;
        // push@64
      }
      // isItemKnown@11356
      if (!progress.isItemKnown(c.item)) {
        // isItemKnownByCraft@11355
        if (!progress.isItemKnownByCraft(c.item)) {
        }
      }
      if (inLookup(c.item)) {
        // push@64
      }
      // exists@534
      if (!beacons.exists(c.resource)) {
        new dynobj@10325()["res"] = c.resource;
        new dynobj@10325()["checkInPOI"] = check;
        // push@64
      }
    }
  }

  function mergeDuplicates(_: hl.types.ArrayObj) {
    var freq = new haxe.ds.StringMap@137();
    while (arr.length > 0) {
      if (arr.length <= 0) {
        var elt = null;
      }
      elt = arr.array[0];
      0++;
      // get@532
      var c = freq.get(elt.it);
      if (c != null) {
      }
      // set@533
      freq.set(elt.it, 1);
    }
    // alloc_array@333
    // <none>@334
    if (freq == null) {
    } else {
      if (freq. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(freq).hasNext()) {
      var it = new haxe.iterators.MapKeyValueIterator@12961(freq).next().key;
      var count = new haxe.iterators.MapKeyValueIterator@12961(freq).next().value;
      if (count > 1) {
        // push@64
      }
    }
    var dups = <none>(alloc_array([missing expr], 0));
    while (dups.length > 0) {
      if (dups.length <= 0) {
        var dup = null;
      }
      dup = dups.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      var toMerge = <none>(alloc_array([missing expr], 0));
      while (arr.length > 0) {
        if (arr.length <= 0) {
          elt = null;
        }
        elt = arr.array[0];
        0++;
        if (elt.it != dup) {
          continue;
        }
        // push@64
      }
      while (toMerge.length > 0) {
        if (toMerge.length <= 0) {
          elt = null;
        }
        elt = toMerge.array[0];
        0++;
        // remove@74
      }
      if (null == null) {
        // random@386
      }
      null.seed = 36969 * null.seed && 65535 + null.seed >> 16;
      null.seed2 = 18000 * null.seed2 && 65535 + null.seed2 >> 16;
      if (toMerge.length <= null.seed << 16 + null.seed2 && 1073741823 % toMerge.length) {
      }
      // push@64
    }
  }

  function locate(checkInPOI: <none>, act: Bool, _: other) {
    // get_game@8357
    // getService@12765
    // closure : <none>@24486
    // locateResource@17037
    locateResource(this.get_game().state.getService(st.service.$SpecialAction), kind, checkInPOI, act, this.<none>);
  }
}

static function <none>(_: other) {
  // locate@24476
  reg0.3.locate(reg0.0, reg0.1, reg0.2);
}

static function <none>(_: other) {
  // locate@24476
  reg0.3.locate(reg0.0, reg0.1, reg0.2);
}

static function <none>(_: other) {
  // locate@24476
  reg0.3.locate(reg0.0, reg0.1, reg0.2);
}

static function <none>(_: other) {
  // locate@24476
  reg0.3.locate(reg0.0, reg0.1, reg0.2);
}

static function <none>(_: other) {
  // locate@24476
  reg0.3.locate(reg0.0, reg0.1, reg0.2);
}

static function <none>(it: hl.types.ArrayObj, _: st.ItemBase) {
  while (it.length > 0) {
    if (it.length <= 0) {
      var i = null;
    }
    i = it.array[0];
    0++;
    if (i.inf(reg1)) {
      return;
    }
  }
  // push@64
}

static function <none>(it: Function, _: <none>) {
  if (reg1 == null) {
    return;
  }
  it = if (reg1 == null) {
    null;
  } else {
    // getCache@17608
    getCache(reg1);
  };
  // isType@6650
  if (!it.isType("Minerals")) {
    // isType@6650
  }
  if (it.isType("Fluid")) {
    it(it);
  }
}

static function <none>(kind: hl.types.ArrayObj, _: <none>): Bool {
  var it = if (reg1 == null) {
    null;
  } else {
    // getCache@17608
    getCache(reg1);
  };
  while (kind.length > 0) {
    if (kind.length <= 0) {
      var i = null;
    }
    i = kind.array[0];
    0++;
    if (i.inf(it)) {
      return true;
    }
  }
  return false;
}

static function <none>(p: ui.win.elt.LocateResource, _: ent.Planet) {
  if (reg1 == null) {
    // get_game@8357
    // message@13689
    // rebuild@10243
    p.rebuild();
  } else {
    // get_system@5483
    var system = reg1.get_system();
    // get_game@8357
    // openGalaxyMap@13729
    p.get_game().ui.openGalaxyMap(reg1);
    // get_game@8357
    // get_game@8357
    // isDiscovered@11312
    if (p.get_game().me.progress.isDiscovered(system)) {
      // getName@5534
    } else {
      // getIdentifier@5549
    }
    // message@13689
    // get_game@8357
    // playSfx@13683
    if (p != null) {
      if (p.parent != null) {
        p.parent.visible(p);
      }
    }
  }
}

