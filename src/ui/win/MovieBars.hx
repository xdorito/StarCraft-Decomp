// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.MovieBars extends ui.Window {
  var topBar: h2d.Flow;
  var bottomBar: h2d.Flow;
  static var ref: domkit.CompMovieBars;

  static function __constructor__(_: ui.win.MovieBars) {
    // __constructor__@10257
    __constructor__(this);
    // set_group@10242
  }

  function init() {
    this.topBar = null;
    this.bottomBar = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("movie-bars", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("movie-bars", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "topBar";
    new dynobj@10325()["id"] = "topBar";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.topBar = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "bottomBar";
    new dynobj@10325()["id"] = "bottomBar";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.bottomBar = tmp.obj;
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    // getProperties@8284
    var isVisible = if (this.getProperties(this.bottomBar).offsetY != 80) {
      true;
    } else {
      false;
    };
    if (this.visible != isVisible) {
      // set_visible@10235
    }
  }

  function show() {
    // addClass@3794
    this.dom.addClass("show");
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]);
  }

  function hide() {
    // removeClass@3796
    this.dom.removeClass("show");
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    this.showUI = this.showUI && from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) ^ -1;
  }
}

class ui.win.$MovieBars extends hl.Class {
  var ref: domkit.CompMovieBars;

  dynamic function __constructor__() {
    // __constructor__@10257
    __constructor__(this);
    // set_group@10242
  }
}

