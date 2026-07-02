// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.persona.HealthGauge extends ui.comp.Element {
  var gauge: ui.comp.ProgressBar;
  static var ref: domkit.CompHealthGauge;

  static function __constructor__(parent: ui.win.persona.HealthGauge, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.gauge = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("health-gauge", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("health-gauge", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "gauge"});
    this.gauge = tmp.obj;
  }
}

