// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class ent.Element>

class ent.$ElementStatus extends hl.Enum {
  var Default: other;
  var Disabled: other;
  var Hidden: other;
  var Open: other;
  var Removed: other;

  dynamic function Picked(): other {
    return Picked(reg0);
  }
}

class ent.$Element extends hl.Class {
  var RESTORE_AMOUNT: Float;
  var __clid: Int;

  dynamic function infHasChestContent(): Bool {
    if (inf.props == null) {
      return false;
    }
    if (inf.props.flags && 1 << 5 != 0) {
      return false;
    }
    // get_loot@892
    if (get_loot(inf.props) == null) {
    }
    if (inf.props.content == null) {
    }
    return true;
  }

  dynamic function getModelName(): <none> {
    // getFirstHMDRec@10540
    var hmd = getFirstHMDRec(obj);
    if (hmd == null) {
      return null;
    }
    // getPath@4686
    var path = hmd.getPath();
    // withoutDirectory@16008
    // withoutExtension@16005
    var name = withoutExtension(withoutDirectory(path));
    return name;
  }

  dynamic function create(prefab: hrt.prefab.Prefab, parent: ent.Building): ent.Element {
    // isOfType@387
    if (isOfType(prefab, prefab.$Npc)) {
      return new ent.Npc@4712(kind, parent);
    }
    // isOfType@387
    if (isOfType(prefab, prefab.$SecurityCamera)) {
      return new ent.SecurityCamera@5670(kind, parent);
    }
    var elementInf = prefab.props;
    // infHasChestContent@10545
    if (infHasChestContent(elementInf)) {
      return new ent.Chest@5560(kind, parent);
    }
    if (elementInf.props.classType != null) {
      // __add__@21
      // resolveClass@16335
      var cl = resolveClass("ent.e." + elementInf.props.classType);
      if (cl != null) {
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = kind;
        alloc_array([missing expr], 2)[1] = parent;
        // <none>@334
        // alloc@626
        // createInstance@16368
        return createInstance(cl, alloc(<none>(alloc_array([missing expr], 2)), true));
      }
    }
    return new ent.Element@1133(kind, parent);
  }

  dynamic function doUnserialize(__this: ent.Element) {
    // getString@5142
    var v0 = __ctx.getString();
    // set_kind@9747
    // doUnserialize@28001
    var __e = doUnserialize(__ctx);
    // getDynamic@5144
    // set_persistVars@9693
    // set_referenceElement@9674
    reg15++;
    __ctx.inPos = reg15;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_positionWasChanged@9676
  }

  dynamic function getFtoilToFill(amount: other): Int {
    amount = if (amount == null) {
      1;
    } else {
      amount;
    };
    // math_ceil@621
    return math_ceil(ship.stats.ftoilStorage * amount - ship.systems.ftoil);
  }

  dynamic function __constructor__(parent: <none>, _: ent.Building) {
    this.enterLeaveBehavior = [unknown enum variant];
    // set_kind@9747
    if (parent.databaseFlags && 1 == 0) {
    }
    if (false) {
      this.databaseFlags = this.databaseFlags && -2;
    } else {
      this.databaseFlags = this.databaseFlags || 1;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      this.databaseFlags = this.databaseFlags || 2;
    }
    // __constructor__@5522
    __constructor__(this, parent);
    // getClass@15771
    if (getClass(this) == ent.$Element) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doSerialize(__this: ent.Element) {
    // addString@5139
    __ctx.addString(__this.kind);
    // set@533
    __ctx.usedEnums.set("ent.ElementStatus", true);
    // doSerialize@28000
    doSerialize(__ctx, __this.status);
    // addDynamic@5145
    __ctx.addDynamic(__this.persistVars);
    if (__this.referenceElement == null) {
    } else {
      if (__this.referenceElement. == null) {
        __this.referenceElement. = __this.referenceElement;
      }
    }
    __ctx.input(__this.referenceElement);
    // addBool@5126
    __ctx.addBool(__this.positionWasChanged);
  }

  dynamic function getFirstHMDRec(): h3d.prim.HMDModel {
    // check@14
    var mesh = if (h3d.scene.$Mesh.check(obj)) {
      obj;
    } else {
      null;
    };
    if (mesh != null) {
      if (mesh.primitive != null) {
        // check@14
        var hmd = if (h3d.prim.$HMDModel.check(mesh.primitive)) {
          mesh.primitive;
        } else {
          null;
        };
        if (hmd != null) {
          return hmd;
        }
      }
    }
    while (obj.children.length > 0) {
      var childIndex = 0;
      childIndex++;
      if (obj.children.length <= childIndex) {
        var child = null;
      }
      child = obj.children.array[childIndex];
      // getFirstHMDRec@10540
      hmd = getFirstHMDRec(child);
      if (hmd != null) {
        return hmd;
      }
    }
    return null;
  }

  dynamic function createClient(parent: ent.Building): ent.Element {
    var inf = prefab.props;
    if (parent.setup == null) {
    }
    // unshift@71
    parent.setup.elements.unshift({flags: inf.props.flags, id: inf.id, prefab: prefab});
    // create@10543
    var elt = create(inf.id, prefab, parent);
    elt.<field92>();
    if (parent.setup == null) {
    }
    // shift@66
    return elt;
  }
}

static function <none>(b: Function, _: Bool) {
  if (reg1) {
    b();
  }
}

static function <none>(_: ent.Element) {
  var int = reg0.referenceElement();
  if (int != null) {
    if (int.enabled != null) {
    }
    if (int.enabled != false) {
    }
  }
  if (int.error != null) {
    return;
  }
  // alloc_array@333
  // <none>@334
  // alloc@626
  // call@9789
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
  } else {
    // thrown@23
    throw thrown("Can't access game on server")
  }
  if (null == null) {
  } else {
    // closure : <none>@18950
  }
  // getWindow@13701
  if (get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.$Dialog, null.<none>) == null) {
    // unlock@9704
    reg0.unlock();
  }
}

static function <none>(_: other) {
  reg0.0.<field104>(reg0.1);
}

static function <none>(_: ent.Element) {
  var dialog = new ui.win.Dialog@11652(reg0, null);
  // closure capture
  <construct0>().0 = reg0;
  // closure capture
  <construct0>().1 = dialog;
  // closure : <none>@28006
  dialog.onClose = (_: other) -> {
    reg0.0.<field104>(reg0.1);
  };
  reg0.<field103>(dialog);
}

static function <none>(_: Function, _: ent.Entity): Bool {
  return reg0(reg1);
}

static function <none>(_: other) {
  var amount = reg0.4.buy - reg0.4.sell;
  // getCurrentSoldValue@11341
  // getMaxSoldValue@11343
  if (reg0.5.length <= 0) {
    // __expand@84
    reg0.5.__expand(0);
  }
  reg0.5.array[0] = false;
  var e = new haxe.iterators.ArrayIterator@8845(reg0.0);
  while (e.hasNext()) {
    e = e.next();
    if (e.count > 0) {
      // getPrice@9726
      var m = reg0.6.getPrice(e.it) * e.count;
      if (0 <= m) {
        // isSellable@6657
        if (e.it.isSellable()) {
          // tryConsume@7146
        }
      }
      if (!reg0.1.storage.tryConsume(e.it, e.count)) {
        continue;
      }
      // getInfo@6670
      // addMoney@6723
      reg0.3.addMoney(m, Sell({kind: e.it.getInfo().id}));
      // event@6967
      reg0.1.event(Trade(e.it, e.count, m));
    }
    if (0 > e.count) {
      // getInfo@6670
      // get@532
      var price = reg0.2.get(e.it.getInfo().id) * -e.count;
      if (0 <= price) {
      }
      if (true) {
        continue;
      }
      // store@7144
      reg0.1.storage.store(e.it, -e.count);
      // getInfo@6670
      // spend@6721
      // event@6967
      reg0.1.event(Trade(e.it, e.count, -price));
    }
  }
}

static function <none>(_: st.Player): ent.SpaceBase {
  // get_value@15807
  switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
    case 0:
    case 1:
  }
  if (get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors == null) {
  }
  // copy@78
  while (get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.length > 0) {
    0++;
    // random@386
    // random@386
    if (get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.copy().length <= random(get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.length)) {
    }
    if (get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.copy().length <= random(get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.length)) {
    }
    if (get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.copy().length <= random(get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.length)) {
      // __expand@84
      get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.copy().__expand(random(get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.length));
    }
    get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.copy().array[random(get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.length)] = get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.copy().array[random(get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.length)];
    if (get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.copy().length <= random(get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.length)) {
      // __expand@84
      get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.copy().__expand(random(get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.length));
    }
    get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.copy().array[random(get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.length)] = get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.copy().array[random(get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.length)];
  }
  while (get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.copy().length > 0) {
    if (get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.copy().length <= 0) {
      var sect = null;
    }
    sect = get_value(st.$State.CURRENT_MODE).0.state.quadrant.sectors.array.copy().array[0];
    0++;
    // isSectorDiscovered@11313
    if (!reg0.progress.isSectorDiscovered(sect)) {
      continue;
    }
    if (sect.systems == null) {
    }
    // copy@78
    while (sect.systems.array.length > 0) {
      0++;
      // random@386
      // random@386
      if (sect.systems.array.copy().length <= random(sect.systems.array.length)) {
      }
      if (sect.systems.array.copy().length <= random(sect.systems.array.length)) {
      }
      if (sect.systems.array.copy().length <= random(sect.systems.array.length)) {
        // __expand@84
        sect.systems.array.copy().__expand(random(sect.systems.array.length));
      }
      sect.systems.array.copy().array[random(sect.systems.array.length)] = sect.systems.array.copy().array[random(sect.systems.array.length)];
      if (sect.systems.array.copy().length <= random(sect.systems.array.length)) {
        // __expand@84
        sect.systems.array.copy().__expand(random(sect.systems.array.length));
      }
      sect.systems.array.copy().array[random(sect.systems.array.length)] = sect.systems.array.copy().array[random(sect.systems.array.length)];
    }
    while (sect.systems.array.copy().length > 0) {
      if (sect.systems.array.copy().length <= 0) {
        var s = null;
      }
      s = sect.systems.array.copy().array[0];
      0++;
      if (s.planets == null) {
      }
      while (s.planets.array.length > 0) {
        reg20++;
        if (s.planets.array.length <= 0) {
          var p = null;
        }
        p = s.planets.array.array[0];
        if (p.spaceBases == null) {
        }
        while (p.spaceBases.array.length > 0) {
          reg21++;
          if (p.spaceBases.array.length <= 0) {
            var b = null;
          }
          b = p.spaceBases.array.array[0];
          if (b != null) {
            return b;
          }
        }
      }
    }
  }
  return null;
}

static function <none>(_: other): Bool {
  // spend@6721
  return reg0.2.spend(reg0.1, Special(reg0.0));
}

static function <none>(_: other): Bool {
  // spend@6721
  return reg0.2.spend(reg0.1, Special(reg0.0));
}

static function <none>(_: other) {
  // getSpecialCost@9730
  var scost = reg0.4.getSpecialCost(reg0.2, reg0.0, null);
  var todo = null;
  todo = if (scost != null) {
    var cost = scost.value;
    if (scost.currency != null) {
      if (scost.currency.length == 12) {
        // string_compare@2484
      }
    }
    if (string_compare(scost.currency.bytes, "CorpoCredits", scost.currency.length) != 0) {
      if (scost.currency != null) {
        if (scost.currency.length == 7) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(scost.currency.bytes, "Credits", scost.currency.length) != 0) {
      if (scost.currency == null) {
      }
      // __add__@21
      // thrown@23
      throw thrown("assert " + scost.currency)
      var corpo = reg0.2.nameRef.corpo;
      // isOwner@6726
      if (corpo.isOwner(reg0.2)) {
      }
    }
    if (true) {
      reg0.1(false);
      return;
    }
    // closure capture
    <construct0>().0 = reg0.0;
    // closure capture
    <construct0>().1 = cost;
    // closure capture
    <construct0>().2 = corpo;
    // closure : <none>@28019
    (_: other) -> {
      // spend@6721
      return reg0.2.spend(reg0.1, Special(reg0.0));
    };
  } else {
    corpo = reg0.2.selfCorpo;
    if (reg0.0 == 6) {
      // math_ceil@621
      var debt = math_ceil(cost - corpo.__credits / 100 + corpo.__credits % 100 / 100);
      // set_currentDebt@6818
      // set___credits@6708
    } else {
      reg0.1(false);
      return;
    }
    // closure capture
    <construct0>().0 = reg0.0;
    // closure capture
    <construct0>().1 = cost;
    // closure capture
    <construct0>().2 = corpo;
    // closure : <none>@28020
    (_: other) -> {
      // spend@6721
      return reg0.2.spend(reg0.1, Special(reg0.0));
    };
  };
  // handleSpecial@9731
  var ret = handleSpecial(reg0.4, reg0.2, reg0.0, reg0.3, null);
  if (ret) {
    if (todo != null) {
    }
  }
  reg0.1(ret);
}

static function <none>(_: other) {
  // getInputItems@20634
  var inputs = getInputItems(reg0.2);
  if (reg0.1.storage == null) {
  } else {
    if (reg0.1.storage. == null) {
      reg0.1.storage. = reg0.1.storage;
    }
  }
  // consumeAll@23667
  if (!consumeAll(reg0.1.storage, inputs)) {
    reg0.0(false);
    return;
  }
  // finishCraft@9733
  reg0.3.finishCraft(reg0.1, reg0.2, null);
  reg0.0(true);
}

static function <none>(_: other) {
  // spend@6721
  if (!reg0.0.selfCorpo.spend(reg0.2, [unknown enum variant])) {
    if (reg0.1.length <= 0) {
      // __expand@84
      reg0.1.__expand(0);
    }
    reg0.1.array[0] = true;
  }
}

static function <none>(_: other) {
  if (reg0.2.length <= 0) {
  }
  if (reg0.2.array[0]) {
    reg0.0(false);
    return;
  }
  reg0.1();
}

static function <none>(cl: other, _: hl.types.ArrayObj) {
  // get@532
  if (cl.1.elementsData.map.get(cl.3.kind) == null) {
    while (reg1.length > 0) {
      if (reg1.length <= 0) {
        var c = null;
      }
      c = reg1.array[0];
      0++;
      // addElementState@9451
      cl.1.addElementState(cl.3.kind, c);
    }
  }
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
  } else {
    // thrown@23
    throw thrown("Can't access server on client")
  }
  get_value(st.$State.CURRENT_MODE).0.tempPlayer = cl.2;
  // loadStationContracts@9737
  cl.0(cl.3.loadStationContracts());
  get_value(st.$State.CURRENT_MODE).0.tempPlayer = get_value(st.$State.CURRENT_MODE).0.tempPlayer;
}

static function <none>(c1: st.CorpoContract, c2: st.CorpoContract): Int {
  // dyn_compare@16406
  return dyn_compare(c1.uid, c2.uid);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(c: other, _: st.CorpoContract): Bool {
  // isOverCompletionLimit@20718
  if (reg1.isOverCompletionLimit(c.1)) {
    return true;
  }
  // get_isTutorial@20712
  if (reg1.get_isTutorial()) {
    // contains@108
    if (c.0.progress.completedTutorialContracts.array.contains(reg1.uid)) {
      return true;
    }
  }
  if (reg1.inf.props != null) {
  }
  if (null != null) {
    var anyOngoing = false;
    while (reg1.inf.props.missions.length > 0) {
      reg16++;
      if (reg1.inf.props.missions.length <= 0) {
        var m = null;
      }
      m = reg1.inf.props.missions.array[0];
      // hasOngoingMission@11402
      if (c.0.progress.hasOngoingMission(m.mission) == true) {
        anyOngoing = true;
        break;
      }
    }
    if (!anyOngoing) {
      return true;
    }
  }
  if (c.1 != null) {
    if (reg1.inf.props != null) {
    }
    if (null != null) {
    }
  }
  if (false) {
    if (reg1.inf.props.maxLevel != null) {
      if (c.1.maxContractLevel > reg1.inf.props.maxLevel) {
        return true;
      }
    }
  }
  return false;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  // getRef@5162
  _v = reg1.getRef(ent.$Element, ent.$Element.__clid);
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

static function <none>(__ctx: hl.types.ArrayObj, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  // getInt@5133
  if (reg1.getInt() == 0) {
    _v = null;
  } else {
    reg1.getInt()--;
    // alloc_array@333
    // <none>@334
    _v = <none>(alloc_array([missing expr], 0));
    while (reg1.getInt() > 0) {
      reg12++;
      // getRef@5162
      var e0 = reg1.getRef(st.$CorpoContract, st.$CorpoContract.__clid);
      if (_v.length <= 0) {
        // __expand@84
        _v.__expand(0);
      }
      _v.array[0] = e0;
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
    __ctx.array[0](_v);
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

