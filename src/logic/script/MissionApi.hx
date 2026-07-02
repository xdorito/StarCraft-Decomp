// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.script.$SystemStatus extends hl.Enum {
  var ProximityActive: other;
  var SystemTarget: other;

  dynamic function ResourceTarget(): other {
    return ResourceTarget(reg0);
  }

  dynamic function HasResAtRange(): other {
    return HasResAtRange(reg0);
  }

  dynamic function IsTargeting(): other {
    return IsTargeting(reg0);
  }

  dynamic function HasDetected(): other {
    return HasDetected(reg0);
  }

  dynamic function HasResPinned(): other {
    return HasResPinned(reg0);
  }
}

class logic.script.$MissionApi extends hl.Class {

  dynamic function __constructor__(_: logic.script.Context) {
    this.needServerCheck = true;
    // __constructor__@9794
    __constructor__(this, ctx);
  }
}

class logic.script.$MissionInfoApi extends hl.Class {

  dynamic function __constructor__(m: logic.script.Context, _: st.dat.MissionInfo) {
    // __constructor__@9794
    __constructor__(this, ctx);
    this.m = m;
  }
}

// <failed to decompile class logic.script.MissionApi>

class logic.script.MissionInfoApi extends logic.script.BaseApi {
  var m: st.dat.MissionInfo;

  static function __constructor__(ctx: logic.script.MissionInfoApi, m: logic.script.Context, _: st.dat.MissionInfo) {
    // __constructor__@9794
    __constructor__(this, ctx);
    this.m = m;
  }

  function get_target(): logic.script.SpaceObjectApi {
    // check@14
    var p = if (ent.$Planet.check(this.m.target)) {
      this.m.target;
    } else {
      null;
    };
    if (p != null) {
      // wrap@9777
      return this.ctx.wrap(logic.script.$PlanetApi, p);
    }
    // wrap@9777
    return this.ctx.wrap(logic.script.$SpaceObjectApi, this.m.target);
  }

  function get_system(): logic.script.SystemApi {
    // wrap@9777
    return this.ctx.wrap(logic.script.$SystemApi, this.m.system);
  }

  function get_item(): <none> {
    // get_inf@12920
    return this.m.get_inf().values.item;
  }

  function get_item2(): <none> {
    // get_inf@12920
    return this.m.get_inf().values.item2;
  }

  function get_resource(): <none> {
    // get_inf@12920
    return this.m.get_inf().values.resource;
  }

  function get_poiIndex(): Int {
    // get_inf@12920
    return this.m.get_inf().values.poiIndex;
  }

  function get_count(): Int {
    // get_inf@12920
    return this.m.get_inf().values.count;
  }

  function get_count2(): Int {
    // get_inf@12920
    return this.m.get_inf().values.count2;
  }

  function get_currentCount(): Int {
    return this.m.current;
  }

  function get_currentCount2(): Int {
    return this.m.current2;
  }

  function get_permit(): <none> {
    // get_inf@12920
    return this.m.get_inf().values.permit;
  }
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(_: other, _: Float): Bool {
  if (_.0.prevTip == _.2) {
    // getScene@3101
  }
  if (_.2.getScene() != null) {
    if (_.1.ui.currentTip != null) {
    }
    if (null == _.3) {
    }
  }
  if (true) {
    if (_.2 != null) {
      if (_.2.parent != null) {
        _.2.parent.visible(_.2);
      }
    }
    return true;
  }
  return false;
}

static function <none>(obj: other, _: h2d.Object) {
  // check@14
  var but = if (ui.comp.$Button.check(reg1)) {
    reg1;
  } else {
    null;
  };
  if (but != null) {
    if (but.icon == obj.0) {
      if (obj.2.ui.currentTip != null) {
      }
      if (null == but) {
        return;
      }
      // closure capture
      <construct0>().0 = obj.1;
      // closure capture
      <construct0>().1 = obj.2;
      // closure capture
      <construct0>().2 = obj.3;
      // closure capture
      <construct0>().3 = but;
      // closure : <none>@37588
      // waitUntil@10278
      obj.2.globalEvents.waitUntil((_: other, _: Float) -> {
        if (_.0.prevTip == _.2) {
          // getScene@3101
        }
        if (_.2.getScene() != null) {
          if (_.1.ui.currentTip != null) {
          }
          if (null == _.3) {
          }
        }
        if (true) {
          if (_.2 != null) {
            if (_.2.parent != null) {
              _.2.parent.visible(_.2);
            }
          }
          return true;
        }
        return false;
      });
      obj.3.anchor = but;
      // addClass@3794
      but.dom.addClass("highlight");
      // add@3148
      obj.2.ui.s2d.add(obj.3, 7, null);
      // addObject@12397
      obj.2.ui.style.addObject(obj.3);
      obj.1.prevTip = obj.3;
      return;
    }
  }
  while (reg1.children.length > 0) {
    reg28++;
    if (reg1.children.length <= 0) {
      var v = null;
    }
    v = reg1.children.array[0];
    if (obj.4.length <= 0) {
    }
    obj.4.array[0](v);
  }
}

static function <none>(w: hl.types.ArrayObj, _: ui.Window): Bool {
  if (w.length <= 0) {
  }
  w.array[0](reg1);
  return false;
}

