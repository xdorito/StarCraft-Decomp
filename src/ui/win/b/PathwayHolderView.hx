// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.b.$PathwayHolderView extends hl.Class {
  var ref: domkit.CompPathwayHolderView;

  dynamic function __constructor__(_: ent.b.PathwayHolder) {
    // __constructor__@19740
    __constructor__(this, ph);
  }
}

class ui.win.b.PathwayHolderView extends ui.win.b.BuildingWindow {
  var targetInfo: ui.comp.FmtText;
  var destroyButton: ui.comp.Button;
  static var ref: domkit.CompPathwayHolderView;

  static function __constructor__(ph: ui.win.b.PathwayHolderView, _: ent.b.PathwayHolder) {
    // __constructor__@19740
    __constructor__(this, ph);
  }

  function get_holder(): ent.b.PathwayHolder {
    // check@14
    var h = if (ent.b.$PathwayHolder.check(this.building)) {
      this.building;
    } else {
      null;
    };
    if (h == null) {
      // thrown@23
      throw thrown("assert")
    }
    return h;
  }

  function init() {
    // init@19741
    this.init();
    this.targetInfo = null;
    this.destroyButton = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("pathway-holder-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("pathway-holder-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "targetInfo"});
    this.targetInfo = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "RemovePathwayExit";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "destroyButton"});
    this.destroyButton = tmp.obj;
    // closure : askDestroyExit@25764
    tmp.obj.onClick = this.askDestroyExit;
    // check@14
    if (ent.$SpaceBase.check(this.building.parentState)) {
    }
    var sd = null.sharedData;
    // get_holder@25762
    // getPathwayFromHolder@17393
    var pw = sd.getPathwayFromHolder(this.get_holder());
    if (pw.system != null) {
      // set_visible@3102
      // getName@5534
      // set_text@8414
    } else {
      // set_visible@3102
      // set_text@8414
    }
  }

  function askDestroyExit() {
    // get_game@8357
    // closure : <none>@25766
    // confirm@13690
  }
}

static function <none>(success: ui.win.b.PathwayHolderView, _: Bool) {
  // rebuild@10243
  success.rebuild();
}

static function <none>(_: ui.win.b.PathwayHolderView) {
  // check@14
  if (ent.$SpaceBase.check(reg0.building.parentState)) {
  }
  // get_holder@25762
  // closure : <none>@25767
  // removePathwayExit@17408
  null.sharedData.removePathwayExit(reg0.get_holder(), reg0.<none>);
}

