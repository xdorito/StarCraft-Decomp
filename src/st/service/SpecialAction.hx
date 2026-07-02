// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class st.service.SpecialAction>

static function <none>(_: other) {
  if (reg0.0.length <= 0) {
  }
  reg0.0.array[0](reg0.1, reg0.2);
}

static function <none>(sb: st.PlanetResourceProxy, _: ent.SpaceBase): Bool {
  if (reg1.abandonedTime <= 0) {
    // isInEffectiveRadius@17157
  }
  if (reg1.isInEffectiveRadius(new h3d.VectorImpl@664(sb.s.x, sb.s.y, sb.s.z))) {
  }
  return false;
}

static function <none>(r: other, _: st.PlanetResourceProxy) {
  if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
  }
  if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id != r.0) {
    return;
  }
  // closure : <none>@41963
  // findNearestSpaceBaseOfPos@7222
  var spacebase = r.1.findNearestSpaceBaseOfPos(new h3d.VectorImpl@664(reg1.s.x, reg1.s.y, reg1.s.z), reg1.<none>);
  if (spacebase != null) {
    return;
  }
  // math_sqrt@15808
  var light = reg1.s.x - r.1.x * 1 / math_sqrt(0) * r.5 + reg1.s.y - r.1.y * 1 / math_sqrt(0) * r.6 + reg1.s.z - r.1.z * 1 / math_sqrt(0) * r.7;
  // push@64
  if (r.4.length <= 0) {
    // __expand@332
    r.4.__expand(0);
  }
  r.4.bytes[0 << 2]++;
  r.4.bytes[0 << 2] = r.4.bytes[0 << 2];
}

static function <none>(p: other, onPos: ent.Planet, _: Function) {
  // isGenerated@8056
  if (!onPos.res.isGenerated()) {
    // closure capture
    <construct0>().0 = p.1;
    // closure capture
    <construct0>().1 = onPos;
    // closure capture
    <construct0>().2 = reg2;
    // closure : <none>@41961
    // generate@8060
    return;
  }
  // alloc_array@333
  // <none>@334
  var candidates = <none>(alloc_array([missing expr], 0));
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
  } else {
    // thrown@23
    throw thrown("Can't access server on client")
  }
  var now = get_value(st.$State.CURRENT_MODE).0.state.time;
  // math_sqrt@15808
  var ldir.x = onPos.x * 1 / math_sqrt(0) * -1;
  var ldir.y = onPos.y * 1 / math_sqrt(0) * -1;
  var ldir.z = onPos.z * 1 / math_sqrt(0) * -1;
  // alloc_bytes@14396
  alloc_bytes(4)[0 << 2] = 0;
  0++;
  // allocI32@53
  var skip = allocI32(alloc_bytes(4), 1);
  // closure capture
  <construct0>().0 = p.0;
  // closure capture
  <construct0>().1 = onPos;
  // closure capture
  <construct0>().2 = candidates;
  // closure capture
  <construct0>().3 = now;
  // closure capture
  <construct0>().4 = skip;
  // closure capture
  <construct0>().5 = ldir.x;
  // closure capture
  <construct0>().6 = ldir.y;
  // closure capture
  <construct0>().7 = ldir.z;
  // closure : <none>@41962
  if (onPos.res.resources != null) {
    while (onPos.res.resources.count > 0) {
      reg42++;
      if (new st.PlanetResourceProxy@15393(onPos.res, 0).s.x == 0) {
        continue;
      }
      (r: other, _: st.PlanetResourceProxy) -> {
        if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
        }
        if (reg1.mgr.resourceInfs.array[reg1.s.guidIndex].id != r.0) {
          return;
        }
        // closure : <none>@41963
        // findNearestSpaceBaseOfPos@7222
        var spacebase = r.1.findNearestSpaceBaseOfPos(new h3d.VectorImpl@664(reg1.s.x, reg1.s.y, reg1.s.z), reg1.<none>);
        if (spacebase != null) {
          return;
        }
        // math_sqrt@15808
        var light = reg1.s.x - r.1.x * 1 / math_sqrt(0) * r.5 + reg1.s.y - r.1.y * 1 / math_sqrt(0) * r.6 + reg1.s.z - r.1.z * 1 / math_sqrt(0) * r.7;
        // push@64
        if (r.4.length <= 0) {
          // __expand@332
          r.4.__expand(0);
        }
        r.4.bytes[0 << 2]++;
        r.4.bytes[0 << 2] = r.4.bytes[0 << 2];
      }(new st.PlanetResourceProxy@15393(onPos.res, 0));
    }
  }
  if (candidates.length == 0) {
    reg2(null);
    return;
  }
  if (null == null) {
    // random@386
  } else {
    null.seed = 36969 * null.seed && 65535 + null.seed >> 16;
    null.seed2 = 18000 * null.seed2 && 65535 + null.seed2 >> 16;
  }
  var res = if (candidates.length <= null.seed << 16 + null.seed2 && 1073741823 % candidates.length) {
    null;
  } else {
    candidates.array[null.seed << 16 + null.seed2 && 1073741823 % candidates.length];
  };
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
  } else {
    // thrown@23
    throw thrown("Can't access server on client")
  }
  res.d.locateTimeout = get_value(st.$State.CURRENT_MODE).0.state.time + $Const.ResourceLocateTimeout;
  // _setModified@23594
  _setModified(res.mgr, res.id, false);
  reg2(new h3d.VectorImpl@664(res.s.x, res.s.y, res.s.z));
}

static function <none>(pos: other, _: h3d.VectorImpl) {
  if (reg1 != null) {
    pos.2({p: pos.3, pos: reg1, r: pos.0});
  } else {
    if (pos.1.length <= 0) {
    }
    pos.1.array[0](pos.2);
  }
}

// <failed to decompile function <none>@41964>

static function <none>(_: other) {
  // getResourceDiscoverLocatePrice@17034
  var price = reg0.3.getResourceDiscoverLocatePrice(reg0.0);
  reg0.1(null);
  // spend@6721
  var it = new st.ItemBeacon@14297(BResourceDetected([missing expr]), reg0.4.p, reg0.4.pos);
  // store@7144
  reg0.2.storage.store(it, null);
  reg0.1(reg0.4.p);
}

static function <none>(inf: other, _: other) {
  if (reg1 == null) {
    inf.1(null);
    return;
  }
  var corpo = inf.2.selfCorpo;
  // closure capture
  <construct0>().0 = inf.0;
  // closure capture
  <construct0>().1 = inf.1;
  // closure capture
  <construct0>().2 = inf.2;
  // closure capture
  <construct0>().3 = inf.3;
  // closure capture
  <construct0>().4 = reg1;
  // closure capture
  <construct0>().5 = corpo;
  // closure : <none>@41967
  // transaction@5082
  corpo.transaction((_: other) -> {
    // getResourceDiscoverLocatePrice@17034
    var price = reg0.3.getResourceDiscoverLocatePrice(reg0.0);
    reg0.1(null);
    // spend@6721
    var it = new st.ItemBeacon@14297(BResourceDetected([missing expr]), reg0.4.p, reg0.4.pos);
    // store@7144
    reg0.2.storage.store(it, null);
    reg0.1(reg0.4.p);
  }, null);
}

static function <none>(__ctx: hl.types.ArrayObj, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  // getRef@5162
  _v = reg1.getRef(ent.$Planet, ent.$Planet.__clid);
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

