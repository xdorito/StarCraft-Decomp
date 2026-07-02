// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$Cost extends hl.Class {
  var ref: domkit.CompCost;

  dynamic function __constructor__(parent: other, _: h2d.Object) {
    this.buy = true;
    // __constructor__@8366
    __constructor__(this, parent);
    this.costText = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("cost", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("cost", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "cost-text"});
    this.costText = tmp1.obj;
    if (cost != null) {
    }
    // set_cost@19803
    // update@19806
    this.update();
  }
}

class ui.comp.Cost extends ui.comp.BaseElement {
  var cost: Float;
  var sign: Bool;
  var buy: Bool;
  var _cost: Float;
  var costText: ui.comp.FmtText;
  static var ref: domkit.CompCost;

  static function __constructor__(cost: ui.comp.Cost, parent: other, _: h2d.Object) {
    this.buy = true;
    // __constructor__@8366
    __constructor__(this, parent);
    this.costText = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("cost", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("cost", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "cost-text"});
    this.costText = tmp1.obj;
    if (cost != null) {
    }
    // set_cost@19803
    // update@19806
    this.update();
  }

  function set_cost(_: Float): Float {
    if (this.cost == c) {
      return c;
    }
    this.cost = c;
    // update@19806
    this.update();
    return c;
  }

  function set_buy(_: Bool): Bool {
    if (this.buy == b) {
      return b;
    }
    this.buy = b;
    // update@19806
    this.update();
    return b;
  }

  function set_sign(_: Bool): Bool {
    if (this.sign == s) {
      return s;
    }
    this.sign = s;
    // update@19806
    this.update();
    return s;
  }

  function update() {
    // formatCredits@19822
    var costStr = formatCredits(this.cost);
    if (this.sign) {
      // __add__@21
      costStr = "+" + costStr;
    }
    // set_text@8414
    var can = false;
    var cant = false;
    if (this.buy) {
      // get_game@8357
      cant = true;
    } else {
      can = true;
    }
    // toggleClass@3797
    this.dom.toggleClass("canbuy", can);
    // toggleClass@3797
    this.dom.toggleClass("cantbuy", cant);
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.Cost {
  return new ui.comp.Cost@12357(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.comp.Cost, v: Float) {
  // set_cost@19803
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.comp.Cost, v: Bool) {
  // set_sign@19805
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.comp.Cost, v: Bool) {
  // set_buy@19804
}

