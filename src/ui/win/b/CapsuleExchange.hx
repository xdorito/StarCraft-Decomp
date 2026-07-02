// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.b.$CapsuleExchange extends hl.Class {
  var ref: domkit.CompCapsuleExchange;

  dynamic function __constructor__(callb: ent.b.Capsule, _: Function) {
    this.capsule = capsule;
    this.callb = callb;
    // get@532
    // get_game@8357
    // __constructor__@19600
    __constructor__(this, $Data.icon.byId.get("Capsule").text, this.get_game().me.storage, capsule.storage, null, null);
    this.right.input = [unknown enum variant];
    this.right.output = [unknown enum variant];
  }
}

class ui.win.b.CapsuleExchange extends ui.win.Exchange {
  var capsule: ent.b.Capsule;
  var callb: Function;
  static var ref: domkit.CompCapsuleExchange;

  static function __constructor__(capsule: ui.win.b.CapsuleExchange, callb: ent.b.Capsule, _: Function) {
    this.capsule = capsule;
    this.callb = callb;
    // get@532
    // get_game@8357
    // __constructor__@19600
    __constructor__(this, $Data.icon.byId.get("Capsule").text, this.get_game().me.storage, capsule.storage, null, null);
    this.right.input = [unknown enum variant];
    this.right.output = [unknown enum variant];
  }

  function regularUpdate(_: Float) {
    // regularUpdate@10252
    this.regularUpdate(dt);
    // closure : <none>@19976
    // acquireLock@19962
    this.capsule.acquireLock(this.<none>);
  }

  function onRemove() {
    // releaseLock@19963
    this.capsule.releaseLock();
    if (this.callb != null) {
      this.callb();
    }
    // onRemove@10245
    this.onRemove();
  }

  function onTransfer() {
    // getPendings@19608
    // closure : <none>@19977
    // exchange@19964
    this.capsule.exchange(this.getPendings(), this.<none>);
  }

  function init() {
    // init@19602
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("capsule-exchange", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("capsule-exchange", null);
    }
  }
}

static function <none>(b: ui.win.b.CapsuleExchange, _: Bool) {
  if (!reg1) {
    // tryClose@10240
  }
}

static function <none>(b: ui.win.b.CapsuleExchange, _: Bool) {
  // clearExchange@19606
  b.clearExchange();
  if (!reg1) {
    // get_game@8357
    // notify@6924
    notify(b.get_game().me, "GenericMessage", "OperationFailed", null, null);
  }
  if (b.callb != null) {
    b.callb();
  }
}

