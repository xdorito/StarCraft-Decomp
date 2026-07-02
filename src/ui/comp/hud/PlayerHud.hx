// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.hud.$PlayerHud extends hl.Class {
  var ref: domkit.CompPlayerHud;

  dynamic function __constructor__(ctrl: st.Player, parent: ent.SpaceObject, _: h2d.Object) {
    this.player = p;
    // __constructor__@19691
    __constructor__(this, null, "", ctrl, 0, parent);
    // removeChildren@8328
    this.removeChildren();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("player-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("player-hud", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = p;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("player-tag", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // addChild@3103
    this.addChild(this.distance);
  }
}

class ui.comp.hud.$PersonaHud extends hl.Class {
  var ref: domkit.CompPersonaHud;

  dynamic function __constructor__(parent: ent.Persona, _: h2d.Object) {
    this.persona = p;
    // __constructor__@23663
    __constructor__(this, p.player, p, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("persona-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("persona-hud", null);
    }
    this.showDistance = false;
  }
}

class ui.comp.hud.PlayerHud extends ui.comp.hud.SpaceObjectHud {
  var player: st.Player;
  static var ref: domkit.CompPlayerHud;

  static function __constructor__(p: ui.comp.hud.PlayerHud, ctrl: st.Player, parent: ent.SpaceObject, _: h2d.Object) {
    this.player = p;
    // __constructor__@19691
    __constructor__(this, null, "", ctrl, 0, parent);
    // removeChildren@8328
    this.removeChildren();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("player-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("player-hud", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = p;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("player-tag", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // addChild@3103
    this.addChild(this.distance);
  }

  function checkVisibility(): Bool {
    var ship = if (this.player != null) {
      this.player.currentShip;
    } else {
      null;
    };
    if (ship != null) {
    }
    if (ship.status != [unknown enum variant]) {
      return false;
    }
    return true;
  }
}

class ui.comp.hud.PersonaHud extends ui.comp.hud.PlayerHud {
  var persona: ent.Persona;
  static var ref: domkit.CompPersonaHud;

  static function __constructor__(p: ui.comp.hud.PersonaHud, parent: ent.Persona, _: h2d.Object) {
    this.persona = p;
    // __constructor__@23663
    __constructor__(this, p.player, p, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("persona-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("persona-hud", null);
    }
    this.showDistance = false;
  }

  function checkVisibility(): Bool {
    switch (this.persona.location.constructorIndex) {
      case 0:
        return false;
        var st = this.persona.location.0;
        return true;
        return true;
        return true;
    }
    return false;
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.hud.PlayerHud {
  return new ui.comp.hud.PlayerHud@15433(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.hud.PersonaHud {
  return new ui.comp.hud.PersonaHud@17302(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

