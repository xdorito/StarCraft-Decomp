// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$DamagePopup extends hl.Class {
  var ref: domkit.CompDamagePopup;

  dynamic function __constructor__(forShield: Float, parent: other, _: h2d.Object) {
    forShield = if (forShield == null) {
      false;
    } else {
      forShield;
    };
    var isHealing = true;
    isHealing = false;
    var isDodge = if (qty == 0) {
      true;
    } else {
      false;
    };
    // __constructor__@8366
    __constructor__(this, parent);
    this.damageText = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("damage-popup", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("damage-popup", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "damageText"});
    this.damageText = tmp.obj;
    // appendClasses@3805
    tmp.appendClasses(null, {heal: isHealing, qty: true, shield: forShield});
    if (isDodge) {
      if (forShield) {
      }
      // set_text@8414
    } else {
      if (isHealing) {
      }
      // math_round@16697
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
    }
    // applyStyle@8359
    this.applyStyle(this);
  }
}

class ui.comp.DamagePopup extends ui.comp.BaseElement {
  var time: Float;
  var damageText: ui.comp.FmtText;
  static var ref: domkit.CompDamagePopup;

  static function __constructor__(qty: ui.comp.DamagePopup, forShield: Float, parent: other, _: h2d.Object) {
    forShield = if (forShield == null) {
      false;
    } else {
      forShield;
    };
    var isHealing = true;
    isHealing = false;
    var isDodge = if (qty == 0) {
      true;
    } else {
      false;
    };
    // __constructor__@8366
    __constructor__(this, parent);
    this.damageText = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("damage-popup", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("damage-popup", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "damageText"});
    this.damageText = tmp.obj;
    // appendClasses@3805
    tmp.appendClasses(null, {heal: isHealing, qty: true, shield: forShield});
    if (isDodge) {
      if (forShield) {
      }
      // set_text@8414
    } else {
      if (isHealing) {
      }
      // math_round@16697
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
    }
    // applyStyle@8359
    this.applyStyle(this);
  }

  function sync(_: h2d.RenderContext) {
    // sync@8362
    this.sync(ctx);
    this.time = this.time + ctx.elapsedTime;
    this.alpha = this.alpha - ctx.elapsedTime * 10;
    if (this.parent != null) {
      this.parent.visible(this);
    }
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.DamagePopup {
  return new ui.comp.DamagePopup@13808(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

