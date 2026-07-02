// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.elt.$TransferQuadrant extends hl.Class {
  var ref: domkit.CompTransferQuadrant;

  dynamic function __constructor__(_: ent.Element) {
    this.quadrants = null;
    this.element = elt;
    this.region = $Main.PREFS.region;
    // __constructor__@10257
    __constructor__(this);
    // set_visible@10235
    // closure : <none>@27478
    $Main.CNX.knownServers(this.<none>);
  }
}

class ui.win.elt.TransferQuadrant extends ui.Window {
  var element: ent.Element;
  var quadrants: other;
  var region: <none>;
  static var ref: domkit.CompTransferQuadrant;

  static function __constructor__(elt: ui.win.elt.TransferQuadrant, _: ent.Element) {
    this.quadrants = null;
    this.element = elt;
    this.region = $Main.PREFS.region;
    // __constructor__@10257
    __constructor__(this);
    // set_visible@10235
    // closure : <none>@27478
    $Main.CNX.knownServers(this.<none>);
  }

  function init() {
    // init@10236
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("transfer-quadrant", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("transfer-quadrant", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh1 gtitle"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "help"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    if (this.quadrants != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gscroll quadrants"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      while (this.quadrants.realms.length > 0) {
        if (this.quadrants.realms.length <= 0) {
          var q = null;
        }
        q = this.quadrants.realms.array[0];
        0++;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // closure capture
        <construct0>().0 = q.id;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@27479
        tmp.obj.onClick = (_: other) -> {
          // selectQuadrant@27476
          reg0.1.selectQuadrant(reg0.0);
        };
        // allowTransfer@27475
        var __attrib = this.allowTransfer(q);
        // initStyle@3802
        tmp.initStyle("enable", __attrib);
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // toName@11722
        // set_text@8414
      }
    }
    // set_enableModal@10234
    // set_enableClose@10232
  }

  function allowTransfer(_: other): Bool {
    // get_game@8357
    if (this.get_game() != null) {
    }
    if (q.id == null) {
    }
    if (!get_isAdmin()) {
    }
    return true;
  }

  function selectQuadrant(_: <none>) {
    var confirm = "CONFIRM TRANSFER";
    // toName@11722
    // get_game@8357
    // getName@8993
    // closure capture
    <construct0>().0 = id;
    // closure capture
    <construct0>().1 = confirm;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@27480
  }
}

static function <none>(ql: ui.win.elt.TransferQuadrant, _: other) {
  if (!get_isAdmin()) {
    // setReturnDialog@9670
    ql.element.setReturnDialog("TransferNotAvailable");
    if (ql != null) {
      if (ql.parent != null) {
        ql.parent.visible(ql);
      }
    }
    return;
  }
  ql.quadrants = reg1;
  // set_visible@10235
  // rebuild@10243
  ql.rebuild();
}

static function <none>(_: other) {
  // selectQuadrant@27476
  reg0.1.selectQuadrant(reg0.0);
}

static function <none>(b: other, _: Bool) {
  if (!reg1) {
    // setReturnDialog@9670
    b.2.element.setReturnDialog("QuadrantTimeout");
    if (b.2 != null) {
      if (b.2.parent != null) {
        b.2.parent.visible(b.2);
      }
    }
    return;
  }
  // get_game@8357
  // dispose@4943
  b.2.get_game().dispose();
}

static function <none>(msg: other, _: <none>) {
  if (reg1 != null) {
    // trim@15799
    // toUpperCase@0
  }
  if (trim(reg1).toUpperCase() != msg.1) {
    return;
  }
  // get_game@8357
  // closure : <none>@27481
  // requestTransfer@7121
  msg.2.get_game().me.requestTransfer(msg.0, msg.2.region, (b: other, _: Bool) -> {
    if (!reg1) {
      // setReturnDialog@9670
      b.2.element.setReturnDialog("QuadrantTimeout");
      if (b.2 != null) {
        if (b.2.parent != null) {
          b.2.parent.visible(b.2);
        }
      }
      return;
    }
    // get_game@8357
    // dispose@4943
    b.2.get_game().dispose();
  });
}

