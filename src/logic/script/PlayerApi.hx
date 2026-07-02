// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.script.$PlayerApi extends hl.Class {

  dynamic function __constructor__(_: logic.script.Context) {
    // __constructor__@9794
    __constructor__(this, ctx);
  }
}

class logic.script.PlayerApi extends logic.script.BaseApi {

  static function __constructor__(ctx: logic.script.PlayerApi, _: logic.script.Context) {
    // __constructor__@9794
    __constructor__(this, ctx);
  }

  function round(_: Float): Int {
    // math_round@16697
    return math_round(v);
  }

  function floor(_: Float): Int {
    // math_floor@619
    return math_floor(v);
  }

  function ceil(_: Float): Int {
    // math_ceil@621
    return math_ceil(v);
  }

  function random(_: Int): Int {
    // random@386
    return random(v);
  }

  function getDistance(_: logic.script.SpaceObjectApi): Float {
    if (this.ctx.player.currentShip != null) {
    }
    // rawDistance@5420
    return this.ctx.player.persona.rawDistance(o.o);
  }

  function isOffline(): Bool {
    return $Main.CNX.takeover();
  }

  function getItemCount(_: <none>): Int {
    if (it == null) {
    } else {
      // getCache@17608
    }
    // consumableCount@7141
    return this.ctx.player.storage.consumableCount(getCache(it));
  }

  function getBasePrice(_: <none>): other {
    if (it == null) {
    } else {
      // getCache@17608
    }
    return getCache(it).();
  }

  function getTotalSold(): Float {
    return this.ctx.player.progress.totalSoldValue + this.ctx.player.selfCorpo.totalMarketSell;
  }

  function getCredits(): Float {
    return this.ctx.player.selfCorpo.__credits / 100 + this.ctx.player.selfCorpo.__credits % 100 / 100;
  }

  function getInventoryPrice(): Float {
    var p = 0;
    var it = new haxe.iterators.ArrayIterator@8845([missing expr]);
    while (it.hasNext()) {
      it = it.next();
      p = p + it.count * it.it.();
    }
    return p;
  }

  function hasItem(count: <none>, _: other): Bool {
    count = if (count == null) {
      1;
    } else {
      count;
    };
    if (this.ctx.player.storage == null) {
    } else {
      if (this.ctx.player.storage. == null) {
        this.ctx.player.storage. = this.ctx.player.storage;
      }
    }
    if (it == null) {
    } else {
      // getCache@17608
    }
    // contains@27573
    return contains(this.ctx.player.storage, getCache(it), count);
  }

  function hasItemType(_: <none>): Bool {
    var i = new haxe.iterators.ArrayIterator@8845([missing expr]);
    while (i.hasNext()) {
      i = i.next();
      // isType@6650
      if (i.it.isType(t)) {
        return true;
      }
    }
    return false;
  }

  function hasBeacon(isBureau: <none>, _: other): Bool {
    if (null == null) {
    } else {
      // closure : <none>@23743
    }
    // getItems@7149
    while (this.ctx.player.storage.getItems(st.$ItemBeacon, null.<none>).length > 0) {
      if (this.ctx.player.storage.getItems(st.$ItemBeacon, null.<none>).length <= 0) {
        var b = null;
      }
      b = this.ctx.player.storage.getItems(st.$ItemBeacon, null.<none>).array[0];
      0++;
      if (res == null) {
        return true;
      }
      switch (b.kind.constructorIndex) {
        case 1:
          var rl = b.kind.0;
          // fromKind@1273
          // indexOf@110
          if (0 <= rl.indexOf(fromKind(res), null)) {
            if (!isBureau) {
              return true;
            }
          }
        case 3:
          var r = b.kind.0;
          // fromKind@1273
          if (fromKind(res) == r) {
            if (isBureau) {
              return true;
            }
          }
      }
    }
    return false;
  }

  function isEquipped(_: <none>): Bool {
    if (this.ctx.player.persona.equipmentPreset == null) {
    }
    while (this.ctx.player.persona.equipmentPreset.array.length > 0) {
      reg9++;
      if (this.ctx.player.persona.equipmentPreset.array.length <= 0) {
        var ei = null;
      }
      ei = this.ctx.player.persona.equipmentPreset.array.array[0];
      // getKind@6667
      if (ei.getKind() == it) {
        return true;
      }
    }
    return false;
  }

  function isOverweight(): Bool {
    // isOverweight@6930
    return this.ctx.player.isOverweight();
  }

  function hasPermit(_: <none>): Bool {
    // hasPermit@11385
    if (!this.ctx.player.progress.hasPermit(p)) {
      if (this.ctx.player.nameRef.corpo != null) {
        // hasLicense@6767
        return this.ctx.player.nameRef.corpo.hasLicense(p);
      }
      return null;
    }
    return true;
  }

  function getAttribute(_: <none>): Float {
    // getAttribute@6927
    return this.ctx.player.getAttribute(a);
  }

  function isResourceScanned(_: <none>): Bool {
    // isResourceKindScanned@11360
    return this.ctx.player.progress.isResourceKindScanned(res);
  }

  function isResourceShell(_: <none>): Bool {
    if (res != null) {
      // get@532
    }
    if ($Data.resource.byId.get(res).type == 4) {
    }
    return false;
  }

  function getScienceLevel(_: <none>): Int {
    // getScienceItemLevel@11407
    return this.ctx.player.progress.getScienceItemLevel(it, null);
  }

  function getPlayerLevel(_: <none>): Int {
    // getAttributeLevel@11332
    return this.ctx.player.progress.getAttributeLevel(att);
  }

  function getPlayerLevelXP(_: <none>): Float {
    // getAttribute@11331
    var a = this.ctx.player.progress.getAttribute(att, false);
    if (a == null) {
      return 0;
    }
    // getToLevel@18878
    return a.exp / a.getToLevel(a.level);
  }

  function canCraft(_: <none>): Bool {
    // getKnownCrafts@11378
    while (this.ctx.player.progress.getKnownCrafts(null, null).length > 0) {
      if (this.ctx.player.progress.getKnownCrafts(null, null).length <= 0) {
        var c = null;
      }
      c = this.ctx.player.progress.getKnownCrafts(null, null).array[0];
      0++;
      while (c.outputs.length > 0) {
        reg10++;
        if (c.outputs.length <= 0) {
          var o = null;
        }
        o = c.outputs.array[0];
        if (o.item == i) {
          return true;
        }
      }
    }
    return false;
  }

  function getCompletedInstances(): Int {
    if (this.ctx.player.progress.completedInstances == null) {
    }
    while (this.ctx.player.progress.completedInstances.array.length > 0) {
      reg9++;
      if (this.ctx.player.progress.completedInstances.array.length <= 0) {
      }
      // get@809
      if (get(this.ctx.player.progress.completedInstances.array.bytes[0 << 3]).props.flags && 1 << 5 == 0) {
        0++;
      }
    }
    return 0;
  }

  function getSystem(): logic.script.SystemApi {
    if (this.ctx.player.currentShip != null) {
    }
    if (this.ctx.player.persona.cinematicSystem != null) {
    }
    // wrap@9777
    return this.ctx.wrap(logic.script.$SystemApi, this.ctx.player.persona.currentSystem);
  }

  function getShip(): logic.script.ShipApi {
    if (this.ctx.player.currentShip != null) {
    }
    // wrap@9777
    return this.ctx.wrap(logic.script.$ShipApi, this.ctx.player.lastShip);
  }

  function getStation(): logic.script.SpaceObjectApi {
    // getStation@10098
    // wrap@9777
    return this.ctx.wrap(logic.script.$SpaceObjectApi, this.ctx.player.persona.getStation());
  }

  function hasMission(completed: <none>, _: other): Bool {
    completed = if (completed == null) {
      false;
    } else {
      completed;
    };
    // hasOngoingMission@11402
    if (!this.ctx.player.progress.hasOngoingMission(k)) {
      if (completed) {
        // hasCompletedMission@37406
      }
    }
    if (!this.hasCompletedMission(k)) {
    }
    return true;
  }

  function hasCompletedMission(_: <none>): Bool {
    // hasCompletedMission@11403
    return this.ctx.player.progress.hasCompletedMission(k);
  }

  function hasMissionEvent(e: <none>, _: <none>): Bool {
    // hasMissionEvent@11404
    return this.ctx.player.progress.hasMissionEvent(k, e);
  }

  function hasCorpo(): Bool {
    if (this.ctx.player.nameRef.corpo != null) {
    }
    return false;
  }

  function hasCorpoSolo(): Bool {
    if (this.ctx.player.nameRef.corpo != null) {
    }
    if (null != null) {
    }
    if (null == 1) {
    }
    return false;
  }

  function hasCorpoContract(_: other): Bool {
    solo = if (solo == null) {
      false;
    } else {
      solo;
    };
    var cl = if (this.ctx.player.nameRef.corpo != null) {
      this.ctx.player.nameRef.corpo.activeContracts;
    } else {
      null;
    };
    if (cl == null) {
      return false;
    }
    if (solo) {
      if (cl == null) {
      }
      while (cl.array.length > 0) {
        reg13++;
        if (cl.array.length <= 0) {
          var c = null;
        }
        c = cl.array.array[0];
        // get_isTutorial@20712
        if (c.contract.get_isTutorial()) {
          if (c.acceptedBy == this.ctx.player) {
            return true;
          }
        }
      }
    } else {
      if (cl == null) {
      }
      while (cl.array.length > 0) {
        reg13++;
        if (cl.array.length <= 0) {
          c = null;
        }
        c = cl.array.array[0];
        // get_isTutorial@20712
        if (!c.contract.get_isTutorial()) {
          return true;
        }
      }
    }
    return false;
  }

  function getCorpoCompletedContracts(): Int {
    if (this.ctx.player.nameRef.corpo != null) {
      return this.ctx.player.nameRef.corpo.completedContracts;
    }
    return null;
  }

  function getCorpoContractLevel(): Int {
    if (this.ctx.player.nameRef.corpo != null) {
      // getMaxContractLevel@6729
      return this.ctx.player.nameRef.corpo.getMaxContractLevel(null);
    }
    return null;
  }

  function hasCorpoStorage(_: logic.script.SpaceObjectApi): Bool {
    if (this.ctx.player.nameRef.corpo != null) {
      // getStorage@6714
    }
    if (null != null) {
    }
    return false;
  }

  function getStorageNextSize(_: logic.script.SpaceObjectApi): Int {
    st = if (this.ctx.player.nameRef.corpo != null) {
      // getStorage@6714
      this.ctx.player.nameRef.corpo.getStorage(st.o);
    } else {
      null;
    };
    if (st == null) {
      return 0;
    }
    if ($Const.CorpoStorageCapacity.length <= st.level) {
    }
    return $Const.CorpoStorageCapacity.bytes[st.level << 3];
  }

  function hasCorpoRight(_: <none>): other {
    if (this.ctx.player.nameRef.corpo != null) {
      // hasRight@6717
      return hasRight(this.ctx.player.nameRef.corpo, this.ctx.player, a, null, null);
    }
    return null;
  }

  function inDialogWith(_: <none>): Bool {
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
        return true;
        var game = get_value(st.$State.CURRENT_MODE).0;
        // closure : <none>@37602
        if (e.<none> == null) {
        } else {
          // closure : <none>@18950
        }
        // getWindow@13701
        if (game.ui.getWindow(ui.win.$Dialog, e.<none>.<none>) != null) {
        }
        return false;
    }
    return false;
  }

  function inWindow(param: <none>, _: Dynamic): Bool {
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
        return true;
        var game = get_value(st.$State.CURRENT_MODE).0;
        // closure : <none>@37603
        // getWindow@13701
        var w = game.ui.getWindow(ui.$Window, name.<none>);
        if (w != null) {
          if (param != null) {
          }
        }
        if (w.paddingTop(param)) {
        }
        return false;
    }
    return false;
  }
}

static function <none>(w: <none>, _: ui.win.Dialog): Bool {
  if (reg1.element.kind != w) {
  }
  if (reg1.element.inf.props.baseElement != w) {
  }
  return true;
}

static function <none>(w: <none>, _: ui.Window): Bool {
  // getClass@15771
  // getClassName@15770
  // split@7
  // pop@63
  var path = getClassName(getClass(reg1)).split(".").pop();
  if (path == w) {
  }
  return false;
}

