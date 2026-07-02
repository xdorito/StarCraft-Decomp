// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.HazardWidget extends ui.comp.Element {
  var progress: Float;
  var planetKind: <none>;
  var currentClass: <none>;
  var gaugeLayout: h2d.Flow;
  var iconDecorativeL: h2d.Flow;
  var gauge: ui.comp.ProgressWidget;
  var iconDecorativeR: h2d.Flow;
  var iconsLayout: h2d.Flow;
  var barLimit2L: h2d.Flow;
  var barLimit1L: h2d.Flow;
  var iconCenter: h2d.Bitmap;
  var barLimit1R: h2d.Flow;
  var barLimit2R: h2d.Flow;
  static var ref: domkit.CompHazardWidget;

  static function __constructor__(parent: ui.win.ship.HazardWidget, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.gaugeLayout = null;
    this.iconDecorativeL = null;
    this.gauge = null;
    this.iconDecorativeR = null;
    this.iconsLayout = null;
    this.barLimit2L = null;
    this.barLimit1L = null;
    this.iconCenter = null;
    this.barLimit1R = null;
    this.barLimit2R = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("hazard-widget", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("hazard-widget", null);
    }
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
    new dynobj@10325()["class"] = "small-bar";
    new dynobj@10325()["id"] = "icon-decorative-l";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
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
    new dynobj@10325()["class"] = "small-bar";
    new dynobj@10325()["id"] = "icon-decorative-r";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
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
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "small-bar";
    new dynobj@10325()["id"] = "bar-limit-2-l";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.barLimit2L = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "small-bar";
    new dynobj@10325()["id"] = "bar-limit-1-l";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.barLimit1L = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icon-center"});
    this.iconCenter = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "small-bar";
    new dynobj@10325()["id"] = "bar-limit-1-r";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.barLimit1R = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "small-bar";
    new dynobj@10325()["id"] = "bar-limit-2-r";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.barLimit2R = tmp.obj;
  }

  function set_progress(_: Float): Float {
    if (this.progress != v) {
      this.progress = v;
      // set_progress@13928
    }
    // toggleClass@3797
    this.dom.toggleClass("visible", false);
    return v;
  }

  function set_planetKind(_: <none>): <none> {
    if (kind == this.planetKind) {
      return kind;
    }
    if (this.currentClass != null) {
      if (this.currentClass != "") {
        // removeClass@3796
        this.dom.removeClass(this.currentClass);
      }
    }
    if (kind != null) {
      if (kind.length == 15) {
        // string_compare@2484
      }
    }
    if (string_compare(kind.bytes, "PlanetCorrosive", kind.length) != 0) {
      if (kind != null) {
        if (kind.length == 21) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(kind.bytes, "PlanetElectromagnetic", kind.length) != 0) {
      if (kind != null) {
        if (kind.length == 17) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(kind.bytes, "PlanetRadioactive", kind.length) != 0) {
      return this.planetKind;
      this.currentClass = "corrosive";
      // addClass@3794
      this.dom.addClass(this.currentClass);
      this.planetKind = kind;
      return kind;
      this.currentClass = "electromagnetic";
      // addClass@3794
      this.dom.addClass(this.currentClass);
      this.planetKind = kind;
      return kind;
    }
    this.currentClass = "radioactive";
    // addClass@3794
    this.dom.addClass(this.currentClass);
    this.planetKind = kind;
    return kind;
  }
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.HazardWidget {
  return new ui.win.ship.HazardWidget@2236(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

