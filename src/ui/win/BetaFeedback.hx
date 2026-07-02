// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.$BetaFeedback extends hl.Class {
  var ref: domkit.CompBetaFeedback;

  dynamic function __constructor__() {
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
    // set_enableModal@10234
    // closure : <none>@19540
    // registerBind@8360
    this.registerBind(this.<none>);
  }
}

class ui.win.BetaFeedback extends ui.Window {
  var btBug: ui.comp.Button;
  var btFeedback: ui.comp.Button;
  var btFeatureRequest: ui.comp.Button;
  var inFeedback: h2d.TextInput;
  var btSend: ui.comp.Button;
  var btCancel: ui.comp.Button;
  static var ref: domkit.CompBetaFeedback;

  static function __constructor__(_: ui.win.BetaFeedback) {
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
    // set_enableModal@10234
    // closure : <none>@19540
    // registerBind@8360
    this.registerBind(this.<none>);
  }

  function onSend() {
    var type = "Bug";
    // get_selected@10288
    if (this.btFeedback.get_selected()) {
      type = "Feedback";
    }
    // get_selected@10288
    if (this.btFeatureRequest.get_selected()) {
      type = "FeatureRequest";
    }
    var feedback = "";
    // __add__@21
    // __add__@21
    // __add__@21
    feedback = feedback + "Zone: " + $Main.PREFS.region + "
";
    // get_game@8357
    if (this.get_game() != null) {
    }
    if (null != null) {
    }
    if (null != null) {
      // get_game@8357
      // __add__@21
      // __add__@21
      // __add__@21
      feedback = feedback + "Realm: " + this.get_game().params.realmId + "
";
    }
    // __add__@21
    feedback = feedback + this.inFeedback.text;
    // closure : <none>@19542
    // sendFeedback@19541
    sendFeedback(type, feedback, this.<none>);
  }

  function init() {
    // init@10236
    this.init();
    this.btBug = null;
    this.btFeedback = null;
    this.btFeatureRequest = null;
    this.inFeedback = null;
    this.btSend = null;
    this.btCancel = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("beta-feedback", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("beta-feedback", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2 gtitle"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "content"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "section"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "desc"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "section"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh4 gtitle"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "category"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Bug";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "btBug"});
    this.btBug = tmp.obj;
    var __attrib = true;
    // set_selectable@10291
    // initStyle@3802
    tmp.initStyle("selectable", __attrib);
    // set_selected@10289
    // closure : <none>@19543
    tmp.obj.onClick = this.<none>;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Feedback";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "btFeedback"});
    this.btFeedback = tmp.obj;
    __attrib = true;
    // set_selectable@10291
    // initStyle@3802
    tmp.initStyle("selectable", __attrib);
    // closure : <none>@19544
    tmp.obj.onClick = this.<none>;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "FeatureRequest";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "btFeatureRequest"});
    this.btFeatureRequest = tmp.obj;
    __attrib = true;
    // set_selectable@10291
    // initStyle@3802
    tmp.initStyle("selectable", __attrib);
    // closure : <none>@19545
    tmp.obj.onClick = this.<none>;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "section"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh4 gtitle"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ginput gscroll"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("input", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "inFeedback"});
    this.inFeedback = tmp.obj;
    __attrib = true;
    // set_multiline@19546
    set_multiline(tmp.obj, __attrib);
    // initStyle@3802
    tmp.initStyle("multiline", __attrib);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "buttons"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "ConfirmSendFeedback";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "btSend"});
    this.btSend = tmp.obj;
    // closure : <none>@19547
    tmp.obj.onClick = this.<none>;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Cancel";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "btCancel"});
    this.btCancel = tmp.obj;
    // closure : <none>@19548
    tmp.obj.onClick = this.<none>;
  }
}

static function <none>(_: ui.win.BetaFeedback) {
  // trim@15799
  if (trim(reg0.inFeedback.text) != "") {
  }
  // set_enable@8663
}

static function <none>(_: ui.win.BetaFeedback) {
  // message@13689
  if (reg0 != null) {
    if (reg0.parent != null) {
      reg0.parent.visible(reg0);
    }
  }
}

static function <none>(_: ui.win.BetaFeedback) {
  // set_selected@10289
  // set_selected@10289
  // set_selected@10289
}

static function <none>(_: ui.win.BetaFeedback) {
  // set_selected@10289
  // set_selected@10289
  // set_selected@10289
}

static function <none>(_: ui.win.BetaFeedback) {
  // set_selected@10289
  // set_selected@10289
  // set_selected@10289
}

static function <none>(_: ui.win.BetaFeedback) {
  // onSend@19537
  reg0.onSend();
}

static function <none>(_: ui.win.BetaFeedback) {
  if (reg0 != null) {
    if (reg0.parent != null) {
      reg0.parent.visible(reg0);
    }
  }
}

