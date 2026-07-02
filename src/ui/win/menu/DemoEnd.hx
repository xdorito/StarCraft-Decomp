// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.$DemoEnd extends hl.Class {
  var ref: domkit.CompDemoEnd;

  dynamic function __constructor__() {
    // __constructor__@10257
    __constructor__(this);
  }

  dynamic function wishlist() {
    // openOverlay@16189
    openOverlay("https://store.steampowered.com/app/3276050/SpaceCraft/");
  }
}

class ui.win.menu.DemoEnd extends ui.Window {
  var videoContent: h2d.Flow;
  static var ref: domkit.CompDemoEnd;

  static function __constructor__(_: ui.win.menu.DemoEnd) {
    // __constructor__@10257
    __constructor__(this);
  }

  static function wishlist() {
    // openOverlay@16189
    openOverlay("https://store.steampowered.com/app/3276050/SpaceCraft/");
  }

  function init() {
    // init@10236
    this.init();
    this.videoContent = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("demo-end", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("demo-end", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "logo"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "texts"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sub"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "video"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "videoContent";
    new dynobj@10325()["id"] = "videoContent";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.videoContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "actions"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "DemoWishlist";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure : wishlist@22365
    tmp.obj.onClick = () -> {
      // openOverlay@16189
      openOverlay("https://store.steampowered.com/app/3276050/SpaceCraft/");
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Feedback";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure : feedback@22369
    tmp.obj.onClick = this.feedback;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "StartMenuReturnMenu";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure : exit@22368
    tmp.obj.onClick = this.exit;
    // set_enableModal@10234
    // exists@407
    if (exists("DemoVideo.mkv")) {
      var v = new h2d.Video@5601(this.videoContent);
      // set_loop@22375
      // create@3841
      v.dom = create("object", v, null);
      // closure capture
      <construct0>().0 = v;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@22404
      // loadFile@22377
      v.loadFile("DemoVideo.mkv", (_: other) -> {
        // closure : <none>@22405
        // delay@2867
      });
    }
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]);
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]);
  }

  function exit() {
    // dispose@4943
    $Game._inst.dispose();
  }

  function feedback() {
    // set_visible@10235
    var w = new ui.win.BetaFeedback@12148();
    // closure : <none>@22406
    w.onClose = this.<none>;
  }
}

static function <none>(_: other) {
  reg0.0.posChanged = true;
  reg0.0.scaleX = reg0.0.scaleX * reg0.1.videoContent.minWidth / reg0.0.videoWidth;
  reg0.0.posChanged = true;
  reg0.0.scaleY = reg0.0.scaleY * reg0.1.videoContent.minWidth / reg0.0.videoWidth;
  // set_needReflow@8298
}

static function <none>(_: other) {
  // closure : <none>@22405
  // delay@2867
}

static function <none>(_: ui.win.menu.DemoEnd) {
  // set_visible@10235
}

