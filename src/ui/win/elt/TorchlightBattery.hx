// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.elt.$TorchlightBattery extends hl.Class {
  var ref: domkit.CompTorchlightBattery;

  dynamic function __constructor__(_: ent.e.Torchlight) {
    this.torchlight = torchlight;
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.elt.TorchlightBattery extends ui.Window {
  var torchlight: ent.e.Torchlight;
  var icon: ui.comp.Icon;
  var gauge: ui.comp.ProgressBar;
  static var ref: domkit.CompTorchlightBattery;

  static function __constructor__(torchlight: ui.win.elt.TorchlightBattery, _: ent.e.Torchlight) {
    this.torchlight = torchlight;
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    // init@10236
    this.init();
    this.icon = null;
    this.gauge = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("torchlight-battery", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("torchlight-battery", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Battery";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "icon"});
    this.icon = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "gauge"});
    this.gauge = tmp.obj;
    // set_max@8688
    // set_value@8689
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    // set_value@8689
    // isLowBattery@27433
    // toggleClass@3797
    this.gauge.dom.toggleClass("low-battery", this.torchlight.isLowBattery());
    // isLowBattery@27433
    if (this.torchlight.isLowBattery()) {
    }
    // set@10261
    this.icon.set("TorchlightBattery");
  }
}

