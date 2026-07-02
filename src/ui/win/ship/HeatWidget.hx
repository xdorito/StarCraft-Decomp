// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.HeatWidget extends ui.comp.Element {
  var progress: Float;
  var cold: Bool;
  var temperature: Float;
  var tempText: ui.comp.FmtText;
  var gaugeLayout: h2d.Flow;
  var iconDecorativeL: h2d.Bitmap;
  var gauge: ui.comp.ProgressWidget;
  var iconDecorativeR: h2d.Bitmap;
  var iconsLayout: h2d.Flow;
  var iconOverheatL: ui.comp.Icon;
  var barLimitL: h2d.Flow;
  var iconCenter: h2d.Bitmap;
  var barLimitR: h2d.Flow;
  var iconOverheatR: ui.comp.Icon;
  static var ref: domkit.CompHeatWidget;

  static function __constructor__(parent: ui.win.ship.HeatWidget, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.tempText = null;
    this.gaugeLayout = null;
    this.iconDecorativeL = null;
    this.gauge = null;
    this.iconDecorativeR = null;
    this.iconsLayout = null;
    this.iconOverheatL = null;
    this.barLimitL = null;
    this.iconCenter = null;
    this.barLimitR = null;
    this.iconOverheatR = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("heat-widget", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("heat-widget", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "temperatureCont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "tempText";
    new dynobj@10325()["id"] = "tempText";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tempText = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "horizontal-layout";
    new dynobj@10325()["id"] = "gauge-layout";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.gaugeLayout = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icon-decorative-l"});
    this.iconDecorativeL = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("progress-widget", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "gauge"});
    this.gauge = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icon-decorative-r"});
    this.iconDecorativeR = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "horizontal-layout";
    new dynobj@10325()["id"] = "icons-layout";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.iconsLayout = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "TemperatureHeat";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "icon-overheat-l"});
    this.iconOverheatL = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "bar-limit-l"});
    this.barLimitL = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icon-center"});
    this.iconCenter = tmp.obj;
    // get@532
    // getTile@13707
    var __attrib = ui.$BaseUI.current.getTile($Data.icon.byId.get("PermitReady").icon);
    // set_src@18779
    set_src(tmp.obj, __attrib);
    // initStyle@3802
    tmp.initStyle("src", __attrib);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "bar-limit-r"});
    this.barLimitR = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "TemperatureHeat";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "icon-overheat-r"});
    this.iconOverheatR = tmp.obj;
  }

  function set_progress(_: Float): Float {
    if (this.progress != v) {
      this.progress = v;
      // set_progress@13928
    }
    // toggleClass@3797
    this.dom.toggleClass("heating", false);
    // toggleClass@3797
    this.dom.toggleClass("overheat", false);
    return v;
  }

  function set_cold(_: Bool): Bool {
    if (this.cold == b) {
      return b;
    }
    if (b) {
    }
    // set@10261
    this.iconOverheatL.set("TemperatureHeat");
    if (b) {
    }
    // set@10261
    this.iconOverheatR.set("TemperatureHeat");
    // toggleClass@3797
    this.dom.toggleClass("cold", b);
    this.cold = b;
    return b;
  }

  function set_temperature(_: Float): Float {
    if (this.temperature == v) {
      return v;
    }
    // set_text@8414
    this.temperature = v;
    return v;
  }
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.HeatWidget {
  return new ui.win.ship.HeatWidget@2241(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

