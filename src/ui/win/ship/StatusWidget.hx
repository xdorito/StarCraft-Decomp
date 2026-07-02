// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.StatusWidget extends ui.comp.Element {
  var powerChange: Float;
  var lastPowerSampleRate: Float;
  var powerSampleCount: Int;
  var powerDiffAcc: Float;
  var prevPower: other;
  var speedGauges: ui.win.ship.SpeedWidget;
  var ftoilCont: ui.comp.Element;
  var ftoilGauge: ui.comp.ProgressBar;
  var hullCont: ui.comp.Element;
  var hullGauge: ui.comp.ProgressWidget;
  var batteryCont: ui.comp.Element;
  var batteryGauge: ui.comp.ProgressWidget;
  var powerCharge: ui.comp.ProgressWidget;
  var shieldCont: ui.comp.Element;
  var shieldGauge: ui.comp.ProgressBar;
  static var ref: domkit.CompStatusWidget;

  static function __constructor__(parent: ui.win.ship.StatusWidget, _: h2d.Object) {
    this.prevPower = null;
    this.powerDiffAcc = 0;
    this.powerSampleCount = 0;
    this.lastPowerSampleRate = 0;
    this.powerChange = 0;
    // __constructor__@8666
    __constructor__(this, parent);
    this.speedGauges = null;
    this.ftoilCont = null;
    this.ftoilGauge = null;
    this.hullCont = null;
    this.hullGauge = null;
    this.batteryCont = null;
    this.batteryGauge = null;
    this.powerCharge = null;
    this.shieldCont = null;
    this.shieldGauge = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("status-widget", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("status-widget", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "top"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("speed-widget", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "speedGauges"});
    this.speedGauges = tmp2.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "middle";
    new dynobj@10325()["id"] = "ftoilCont";
    // createNew@3842
    var tmp3 = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.ftoilCont = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("bitmap", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "resource"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("progress-bar", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "ftoilGauge"});
    this.ftoilGauge = tmp5.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp6 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "bot"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp7 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "botLeft"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp8 = createNew("bitmap", tmp7, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "deco"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp9 = createNew("element", tmp7, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "hullCont"});
    this.hullCont = tmp9.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp10 = createNew("bitmap", tmp9, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "resource"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp11 = createNew("progress-widget", tmp9, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "hullGauge"});
    this.hullGauge = tmp11.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp12 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "separator"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp13 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "botRight"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp14 = createNew("element", tmp13, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "batteryCont"});
    this.batteryCont = tmp14.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp15 = createNew("bitmap", tmp14, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "resource"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp16 = createNew("progress-widget", tmp14, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "batteryGauge"});
    this.batteryGauge = tmp16.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp17 = createNew("progress-widget", tmp14, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "powerCharge"});
    this.powerCharge = tmp17.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp18 = createNew("bitmap", tmp13, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "deco"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "shieldCont";
    new dynobj@10325()["id"] = "shieldCont";
    // createNew@3842
    var tmp19 = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.shieldCont = tmp19.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp20 = createNew("progress-bar", tmp19, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "shieldGauge"});
    this.shieldGauge = tmp20.obj;
    // closure : <none>@27383
    this.hullCont.getTipContent = () -> {
      return new ui.comp.tip.HullTip@15942(null);
    };
    // closure : <none>@27384
    this.ftoilCont.getTipContent = () -> {
      return new ui.comp.tip.FTOilTip@15473(null);
    };
    // closure : <none>@27385
    this.batteryCont.getTipContent = () -> {
      return new ui.comp.tip.BatteryTip@11747(null);
    };
  }

  function update(_: Float) {
    // get_game@8357
    var ship = this.get_game().me.currentShip;
    if (ship == null) {
      return;
    }
    if (this.prevPower == null) {
      this.prevPower = ship.systems.power;
    }
    // math_sqrt@15808
    // math_pow@620
    var thrust = math_pow(ship.thrust, 1 / $Const.ThrustPower);
    var direction = 1;
    direction = -1;
    if (ship.thrust == 0) {
      direction = 0;
      // math_sqrt@15808
      if (0 <= ship.strafeX) {
      }
    }
    direction = 1;
    thrust = thrust * 1 - ship.inLiquidRatio * 0.5;
    thrust = 0;
    thrust = 1;
    // math_pow@620
    // set_thrustControl@13995
    // set_progress@13993
    // set_direction@13996
    // math_pow@620
    // set_boostProgress@13994
    // getDelayedClientHullDamage@9029
    var displayedHull = ship.hull + ship.getDelayedClientHullDamage();
    // set_progress@13928
    // set_max@8688
    // get_game@8357
    // hasCheat@6951
    if (this.get_game().me.hasCheat([unknown enum variant])) {
    }
    // set_value@8689
    if (ship.stats.ftoilStorage == 0) {
    }
    // toggleClass@3797
    this.ftoilCont.dom.toggleClass("nostorage", false);
    this.lastPowerSampleRate = this.lastPowerSampleRate + dt;
    this.powerDiffAcc = this.powerDiffAcc + ship.systems.power - this.prevPower;
    this.prevPower = ship.systems.power;
    this.lastPowerSampleRate = 0;
    this.powerSampleCount++;
    this.powerSampleCount = this.powerSampleCount;
    var eps = $Const.BatteryGaugeColorRefreshAmount;
    this.powerChange = 0;
    if (this.powerDiffAcc <= eps) {
    }
    this.powerChange = this.powerDiffAcc;
    this.powerDiffAcc = 0;
    this.powerSampleCount = 0;
    // get_game@8357
    // hasCheat@6951
    if (this.get_game().me.hasCheat([unknown enum variant])) {
    }
    // set_progress@13928
    // toggleClass@3797
    this.batteryGauge.dom.toggleClass("increase", false);
    // toggleClass@3797
    this.batteryGauge.dom.toggleClass("decrease", false);
    // ceilProgress@13939
    this.powerCharge.ceilProgress(this.powerChange / $Const.BatteryGaugeColorMaxChange);
    // toggleClass@3797
    this.powerCharge.dom.toggleClass("increase", false);
    // toggleClass@3797
    this.powerCharge.dom.toggleClass("decrease", false);
    if (ship.shield != null) {
    }
    var hasShield = if (ship.shield.active) {
      true;
    } else {
      false;
    };
    // toggleClass@3797
    this.shieldCont.dom.toggleClass("no-shield", !hasShield);
    if (hasShield) {
      // set_max@8688
      // getDelayedClientShieldDamage@9030
      // set_value@8689
      var cl = "";
      if (ship.shield.active) {
        // __add__@21
        cl = cl + "active";
      }
      if (ship.shield.disrupted) {
        // __add__@21
        cl = cl + "disrupted";
      }
      // setClassKind@3806
      this.shieldGauge.dom.setClassKind("state", cl);
    }
  }
}

class ui.win.ship.$StatusWidget extends hl.Class {
  var ref: domkit.CompStatusWidget;

  dynamic function __constructor__(_: h2d.Object) {
    this.prevPower = null;
    this.powerDiffAcc = 0;
    this.powerSampleCount = 0;
    this.lastPowerSampleRate = 0;
    this.powerChange = 0;
    // __constructor__@8666
    __constructor__(this, parent);
    this.speedGauges = null;
    this.ftoilCont = null;
    this.ftoilGauge = null;
    this.hullCont = null;
    this.hullGauge = null;
    this.batteryCont = null;
    this.batteryGauge = null;
    this.powerCharge = null;
    this.shieldCont = null;
    this.shieldGauge = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("status-widget", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("status-widget", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "top"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("speed-widget", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "speedGauges"});
    this.speedGauges = tmp2.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "middle";
    new dynobj@10325()["id"] = "ftoilCont";
    // createNew@3842
    var tmp3 = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.ftoilCont = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("bitmap", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "resource"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("progress-bar", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "ftoilGauge"});
    this.ftoilGauge = tmp5.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp6 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "bot"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp7 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "botLeft"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp8 = createNew("bitmap", tmp7, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "deco"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp9 = createNew("element", tmp7, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "hullCont"});
    this.hullCont = tmp9.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp10 = createNew("bitmap", tmp9, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "resource"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp11 = createNew("progress-widget", tmp9, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "hullGauge"});
    this.hullGauge = tmp11.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp12 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "separator"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp13 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "botRight"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp14 = createNew("element", tmp13, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "batteryCont"});
    this.batteryCont = tmp14.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp15 = createNew("bitmap", tmp14, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "resource"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp16 = createNew("progress-widget", tmp14, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "batteryGauge"});
    this.batteryGauge = tmp16.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp17 = createNew("progress-widget", tmp14, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "powerCharge"});
    this.powerCharge = tmp17.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp18 = createNew("bitmap", tmp13, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "deco"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "shieldCont";
    new dynobj@10325()["id"] = "shieldCont";
    // createNew@3842
    var tmp19 = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.shieldCont = tmp19.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp20 = createNew("progress-bar", tmp19, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "shieldGauge"});
    this.shieldGauge = tmp20.obj;
    // closure : <none>@27383
    this.hullCont.getTipContent = () -> {
      return new ui.comp.tip.HullTip@15942(null);
    };
    // closure : <none>@27384
    this.ftoilCont.getTipContent = () -> {
      return new ui.comp.tip.FTOilTip@15473(null);
    };
    // closure : <none>@27385
    this.batteryCont.getTipContent = () -> {
      return new ui.comp.tip.BatteryTip@11747(null);
    };
  }
}

static function <none>(): h2d.Object {
  return new ui.comp.tip.HullTip@15942(null);
}

static function <none>(): h2d.Object {
  return new ui.comp.tip.FTOilTip@15473(null);
}

static function <none>(): h2d.Object {
  return new ui.comp.tip.BatteryTip@11747(null);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.StatusWidget {
  return new ui.win.ship.StatusWidget@2262(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

