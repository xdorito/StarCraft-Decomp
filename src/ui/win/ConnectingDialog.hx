// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.$ConnectingDialog extends hl.Class {
  var ref: domkit.CompConnectingDialog;

  dynamic function __constructor__() {
    // __constructor__@10257
    __constructor__(this);
    // get_game@8357
    // playSfx@13683
  }
}

class ui.win.ConnectingDialog extends ui.Window {
  var lockTime: Float;
  var wasConnected: Bool;
  var retryCount: Int;
  var bgart: h2d.Bitmap;
  var text: ui.comp.FmtText;
  var connectButton: ui.comp.Button;
  static var ref: domkit.CompConnectingDialog;

  static function __constructor__(_: ui.win.ConnectingDialog) {
    // __constructor__@10257
    __constructor__(this);
    // get_game@8357
    // playSfx@13683
  }

  function onRemove() {
    // onRemove@10245
    this.onRemove();
    // get_game@8357
    // playSfx@13683
  }

  function init() {
    // init@10236
    this.init();
    this.bgart = null;
    this.text = null;
    this.connectButton = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("connecting-dialog", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("connecting-dialog", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "bgart";
    new dynobj@10325()["id"] = "bgart";
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.bgart = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "logo"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "box"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "msg"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "text";
    new dynobj@10325()["id"] = "text";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.text = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "act"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "ConnectRetry";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "connectButton"});
    this.connectButton = tmp.obj;
    // closure : connect@14774
    tmp.obj.onClick = this.connect;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "ReturnStartMenu";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure : returnMenu@14776
    tmp.obj.onClick = this.returnMenu;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "copy"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "version"});
    // set_text@8414
    // get_game@8357
    if (this.get_game().status == [unknown enum variant]) {
    }
    // set_text@8414
    // set_enableModal@10234
    // onResize@14769
    this.onResize();
  }

  function onResize() {
    // onResize@10250
    this.onResize();
    // get_game@8357
    // set_height@10265
  }

  function onDisconnect(_: Bool) {
    // addClass@3794
    this.dom.addClass("error");
    if (wasConnect) {
    }
    // set_text@8414
    this.wasConnected = wasConnect;
  }

  function onError(_: <none>) {
    // addClass@3794
    this.dom.addClass("error");
    if (msg != null) {
    }
    // set_text@8414
  }

  function disableReconnect() {
    if (this.connectButton != null) {
      if (this.connectButton.parent != null) {
        this.connectButton.parent.visible(this.connectButton);
      }
    }
  }

  function setMessage(_: <none>) {
    // removeClass@3796
    this.dom.removeClass("error");
    // addClass@3794
    this.dom.addClass("info");
    // set_text@8414
  }

  function connect() {
    if (this.parent != null) {
      this.parent.visible(this);
    }
    // get_game@8357
    // closure : <none>@20673
    // wait@10277
    this.get_game().globalEvents.wait(0.2, this.<none>);
  }

  function connectRetry() {
    // closure : <none>@20674
    // autoConnect@14273
    $Main.CNX.autoConnect(null, this.<none>);
  }

  function returnMenu() {
    if (this.parent != null) {
      this.parent.visible(this);
    }
    // get_game@8357
    // closure : <none>@20675
    // wait@10277
    this.get_game().globalEvents.wait(0.2, this.<none>);
  }

  function lock(_: Float) {
    this.lockTime = time;
    // set_enable@8663
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    this.lockTime = this.lockTime - dt;
    // get@532
    var text = $Data.icon.byId.get("ConnectRetry").text;
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // set_text@10293
    // set_text@10293
    // set_enable@8663
  }
}

static function <none>(_: ui.win.ConnectingDialog) {
  // get_game@8357
  // dispose@4943
  reg0.get_game().dispose();
  // connectRetry@14775
  reg0.connectRetry();
}

static function <none>(_: ui.win.ConnectingDialog) {
  if (reg0.wasConnected) {
    reg4++;
    reg0.retryCount = reg4;
  }
  if (reg0.retryCount > 10) {
    // returnMenu@14776
    reg0.returnMenu();
  } else {
    // get_game@8357
    // closure : connectRetry@14775
    // wait@10277
    reg0.get_game().globalEvents.wait(2 + random() * 2, reg0.connectRetry);
  }
}

static function <none>(_: ui.win.ConnectingDialog) {
  // get_game@8357
  // dispose@4943
  reg0.get_game().dispose();
}

