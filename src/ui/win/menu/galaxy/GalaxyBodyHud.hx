// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.galaxy.$GalaxyBodyHud extends hl.Class {
  var ref: domkit.CompGalaxyBodyHud;

  dynamic function __constructor__(parent: ui.win.menu.galaxy.GalaxyBody, _: h2d.Object) {
    this.iconsAlpha = 1;
    this.discoverable = true;
    this.body = body;
    // __constructor__@8666
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("galaxy-body-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("galaxy-body-hud", null);
    }
    this.spName = body.sp.<field86>();
  }
}

class ui.win.menu.galaxy.$DetailedGalaxyBodyHud extends hl.Class {
  var ref: domkit.CompDetailedGalaxyBodyHud;

  dynamic function __constructor__(parent: ui.win.menu.galaxy.GalaxyBody, _: h2d.Object) {
    // __constructor__@19165
    __constructor__(this, body, parent);
    this.detailedLabel = null;
    this.rightPanel = null;
    this.content = null;
    this.icons = null;
    this.iconsContainer = null;
    this.iconsEtc = null;
    this.first = null;
    this.second = null;
    this.detailedSpaceObjectName = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("detailed-galaxy-body-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("detailed-galaxy-body-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "detailed-label"});
    this.detailedLabel = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "right-panel"});
    this.rightPanel = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "content"});
    this.content = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icons"});
    this.icons = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icons-container"});
    this.iconsContainer = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icons-etc"});
    this.iconsEtc = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "first"});
    this.first = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "second"});
    this.second = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "detailed-space-object-name"});
    this.detailedSpaceObjectName = tmp.obj;
    var count = 0;
    var maxCount = 5;
    // check@14
    var planet = if (ent.$Planet.check(body.sp)) {
      body.sp;
    } else {
      null;
    };
    if (planet != null) {
      // get_game@8357
      // getBases@6909
      while (this.get_game().me.getBases(planet).length > 0) {
        if (this.get_game().me.getBases(planet).length <= 0) {
          var b = null;
        }
        b = this.get_game().me.getBases(planet).array[0];
        0++;
        if (maxCount > count) {
        }
        count++;
      }
      while (planet.inf.attributes.length > 0) {
        reg34++;
        if (planet.inf.attributes.length <= 0) {
          var a = null;
        }
        a = planet.inf.attributes.array[0];
        // get_attribute@1418
        if (get_attribute(a).icon != null) {
          if (maxCount > count) {
            tmp = this.iconsContainer.dom;
            // alloc_array@333
            // <none>@334
            // alloc@626
            // createNew@3842
            tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "icon"});
            // get_attribute@1418
            // getTile@13707
            var __attrib = ui.$BaseUI.current.getTile(get_attribute(a).icon);
            // set_src@18779
            set_src(tmp.obj, __attrib);
            // initStyle@3802
            tmp.initStyle("src", __attrib);
          }
          count++;
        }
      }
      // clientGetResources@7216
      while (planet.clientGetResources("BaliseInstance").length > 0) {
        if (planet.clientGetResources("BaliseInstance").length <= 0) {
          var r = null;
        }
        r = planet.clientGetResources("BaliseInstance").array[0];
        0++;
        // getInstanceEntrance@8179
        b = r.getInstanceEntrance();
        if (b != null) {
          if (maxCount > count) {
          }
          count++;
        }
      }
    }
    // check@14
    var system = if (ent.$System.check(body.sp)) {
      body.sp;
    } else {
      null;
    };
    if (system != null) {
      // hasDiscovered@19162
      if (this.hasDiscovered()) {
        if (system.buildings == null) {
        }
        while (system.buildings.array.length > 0) {
          reg34++;
          if (system.buildings.array.length <= 0) {
            b = null;
          }
          b = system.buildings.array.array[0];
          // isOfType@387
          if (!isOfType(b, ent.b.$Station)) {
            continue;
          }
          if (maxCount > count) {
            var ico = new ui.comp.Icon@1164("SpaceStation", null, this.iconsContainer);
            // get_game@8357
            // isDiscovered@11312
            if (this.get_game().me.progress.isDiscovered(b)) {
            }
            ico.alpha = 0.5;
          }
          count++;
        }
        // get_game@8357
        // getBases@6909
        while (this.get_game().me.getBases(null).length > 0) {
          if (this.get_game().me.getBases(null).length <= 0) {
            var base = null;
          }
          base = this.get_game().me.getBases(null).array[0];
          0++;
          // get_system@5483
          if (base.get_system() != system) {
            continue;
          }
          if (maxCount > count) {
          }
          count++;
        }
      }
    }
    // check@14
    var station = if (ent.b.$Station.check(body.sp)) {
      body.sp;
    } else {
      null;
    };
    if (station != null) {
      // hasDiscovered@19162
      if (this.hasDiscovered()) {
        if (maxCount > count) {
        }
        count++;
      }
    }
    if (count > 0) {
      // hasDiscovered@19162
    }
    if (this.hasDiscovered()) {
    }
    // toggleClass@3797
    this.rightPanel.dom.toggleClass("expanded", false);
    // hasClass@3791
    if (this.rightPanel.dom.hasClass("expanded")) {
    }
    if (count > 5) {
    }
  }
}

class ui.win.menu.galaxy.$PlayerGalaxyBodyHud extends hl.Class {
  var ref: domkit.CompPlayerGalaxyBodyHud;

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.ico = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("player-galaxy-body-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("player-galaxy-body-hud", null);
    }
    // alloc_array@333
    // get_game@8357
    alloc_array([missing expr], 1)[0] = this.get_game().me;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("player-tag", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "PlayerShip";
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "ico";
    new dynobj@10325()["id"] = "ico";
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.ico = tmp.obj;
    this.ico.image.tile.dx = -0.5 * this.ico.image.tile.width;
    this.ico.image.tile.dy = -0.5 * this.ico.image.tile.height;
  }
}

class ui.win.menu.galaxy.$SimpleGalaxyBodyHud extends hl.Class {
  var ref: domkit.CompSimpleGalaxyBodyHud;

  dynamic function __constructor__(parent: ui.win.menu.galaxy.GalaxyBody, _: h2d.Object) {
    // __constructor__@19165
    __constructor__(this, body, parent);
    this.label = null;
    this.spaceObjectName = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("simple-galaxy-body-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("simple-galaxy-body-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "label"});
    this.label = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "space-object-name"});
    this.spaceObjectName = tmp.obj;
  }
}

class ui.win.menu.galaxy.GalaxyBodyHud extends ui.comp.Element {
  var body: ui.win.menu.galaxy.GalaxyBody;
  var spName: <none>;
  var discoverable: Bool;
  var iconsAlpha: Float;
  static var ref: domkit.CompGalaxyBodyHud;

  static function __constructor__(body: ui.win.menu.galaxy.GalaxyBodyHud, parent: ui.win.menu.galaxy.GalaxyBody, _: h2d.Object) {
    this.iconsAlpha = 1;
    this.discoverable = true;
    this.body = body;
    // __constructor__@8666
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("galaxy-body-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("galaxy-body-hud", null);
    }
    this.spName = body.sp.<field86>();
  }

  function sync(_: h2d.RenderContext) {
    // sync@8661
    this.sync(ctx);
    // hasDiscovered@19162
    var discovered = this.hasDiscovered();
    // check@14
    var planet = if (ent.$Planet.check(this.body.sp)) {
      this.body.sp;
    } else {
      null;
    };
    if (planet != null) {
      // get_game@8357
      // isPlanetExplored@11324
      // toggleClass@3797
      this.dom.toggleClass("discovered", this.get_game().me.progress.isPlanetExplored(planet));
    } else {
      // toggleClass@3797
      this.dom.toggleClass("discovered", discovered);
    }
    // get_game@8357
    // isSectorDiscovered@11313
    // toggleClass@3797
    this.dom.toggleClass("sector-unknown", !this.get_game().me.progress.isSectorDiscovered(this.body.sp.<field45>().sector));
    if (discovered) {
    } else {
      // isOfType@387
      if (isOfType(this.body.sp, ent.$System)) {
        // getIdentifier@5549
      }
    }
    this.setLabel($Texts.unknown_object);
  }

  function hasDiscovered(): Bool {
    if (this.discoverable) {
      // get_game@8357
      // isDiscovered@11312
      if (!this.get_game().me.progress.isDiscovered(this.body.sp)) {
      }
    }
    if (!$Main.PREFS.hudsVisible) {
    }
    return true;
  }

  function setLabel(_: <none>) {
    // thrown@23
    throw thrown("You should use simple or detailed galaxy body hud instead of this")
  }

  function getSpaceObjectTextElement(): ui.comp.FmtText {
    // thrown@23
    throw thrown("You should use simple or detailed galaxy body hud instead of this")
  }
}

class ui.win.menu.galaxy.DetailedGalaxyBodyHud extends ui.win.menu.galaxy.GalaxyBodyHud {
  var detailedLabel: h2d.Flow;
  var rightPanel: h2d.Flow;
  var content: h2d.Flow;
  var icons: h2d.Flow;
  var iconsContainer: h2d.Flow;
  var iconsEtc: h2d.Flow;
  var first: h2d.Flow;
  var second: h2d.Flow;
  var detailedSpaceObjectName: ui.comp.FmtText;
  static var ref: domkit.CompDetailedGalaxyBodyHud;

  static function __constructor__(body: ui.win.menu.galaxy.DetailedGalaxyBodyHud, parent: ui.win.menu.galaxy.GalaxyBody, _: h2d.Object) {
    // __constructor__@19165
    __constructor__(this, body, parent);
    this.detailedLabel = null;
    this.rightPanel = null;
    this.content = null;
    this.icons = null;
    this.iconsContainer = null;
    this.iconsEtc = null;
    this.first = null;
    this.second = null;
    this.detailedSpaceObjectName = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("detailed-galaxy-body-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("detailed-galaxy-body-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "detailed-label"});
    this.detailedLabel = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "right-panel"});
    this.rightPanel = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "content"});
    this.content = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icons"});
    this.icons = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icons-container"});
    this.iconsContainer = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icons-etc"});
    this.iconsEtc = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "first"});
    this.first = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "second"});
    this.second = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "detailed-space-object-name"});
    this.detailedSpaceObjectName = tmp.obj;
    var count = 0;
    var maxCount = 5;
    // check@14
    var planet = if (ent.$Planet.check(body.sp)) {
      body.sp;
    } else {
      null;
    };
    if (planet != null) {
      // get_game@8357
      // getBases@6909
      while (this.get_game().me.getBases(planet).length > 0) {
        if (this.get_game().me.getBases(planet).length <= 0) {
          var b = null;
        }
        b = this.get_game().me.getBases(planet).array[0];
        0++;
        if (maxCount > count) {
        }
        count++;
      }
      while (planet.inf.attributes.length > 0) {
        reg34++;
        if (planet.inf.attributes.length <= 0) {
          var a = null;
        }
        a = planet.inf.attributes.array[0];
        // get_attribute@1418
        if (get_attribute(a).icon != null) {
          if (maxCount > count) {
            tmp = this.iconsContainer.dom;
            // alloc_array@333
            // <none>@334
            // alloc@626
            // createNew@3842
            tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "icon"});
            // get_attribute@1418
            // getTile@13707
            var __attrib = ui.$BaseUI.current.getTile(get_attribute(a).icon);
            // set_src@18779
            set_src(tmp.obj, __attrib);
            // initStyle@3802
            tmp.initStyle("src", __attrib);
          }
          count++;
        }
      }
      // clientGetResources@7216
      while (planet.clientGetResources("BaliseInstance").length > 0) {
        if (planet.clientGetResources("BaliseInstance").length <= 0) {
          var r = null;
        }
        r = planet.clientGetResources("BaliseInstance").array[0];
        0++;
        // getInstanceEntrance@8179
        b = r.getInstanceEntrance();
        if (b != null) {
          if (maxCount > count) {
          }
          count++;
        }
      }
    }
    // check@14
    var system = if (ent.$System.check(body.sp)) {
      body.sp;
    } else {
      null;
    };
    if (system != null) {
      // hasDiscovered@19162
      if (this.hasDiscovered()) {
        if (system.buildings == null) {
        }
        while (system.buildings.array.length > 0) {
          reg34++;
          if (system.buildings.array.length <= 0) {
            b = null;
          }
          b = system.buildings.array.array[0];
          // isOfType@387
          if (!isOfType(b, ent.b.$Station)) {
            continue;
          }
          if (maxCount > count) {
            var ico = new ui.comp.Icon@1164("SpaceStation", null, this.iconsContainer);
            // get_game@8357
            // isDiscovered@11312
            if (this.get_game().me.progress.isDiscovered(b)) {
            }
            ico.alpha = 0.5;
          }
          count++;
        }
        // get_game@8357
        // getBases@6909
        while (this.get_game().me.getBases(null).length > 0) {
          if (this.get_game().me.getBases(null).length <= 0) {
            var base = null;
          }
          base = this.get_game().me.getBases(null).array[0];
          0++;
          // get_system@5483
          if (base.get_system() != system) {
            continue;
          }
          if (maxCount > count) {
          }
          count++;
        }
      }
    }
    // check@14
    var station = if (ent.b.$Station.check(body.sp)) {
      body.sp;
    } else {
      null;
    };
    if (station != null) {
      // hasDiscovered@19162
      if (this.hasDiscovered()) {
        if (maxCount > count) {
        }
        count++;
      }
    }
    if (count > 0) {
      // hasDiscovered@19162
    }
    if (this.hasDiscovered()) {
    }
    // toggleClass@3797
    this.rightPanel.dom.toggleClass("expanded", false);
    // hasClass@3791
    if (this.rightPanel.dom.hasClass("expanded")) {
    }
    if (count > 5) {
    }
  }

  function setLabel(_: <none>) {
    // set_text@8414
  }

  function getSpaceObjectTextElement(): ui.comp.FmtText {
    return this.detailedSpaceObjectName;
  }

  function sync(_: h2d.RenderContext) {
    // sync@19161
    this.sync(ctx);
    this.icons.alpha = this.iconsAlpha;
  }
}

class ui.win.menu.galaxy.SimpleGalaxyBodyHud extends ui.win.menu.galaxy.GalaxyBodyHud {
  var label: h2d.Flow;
  var spaceObjectName: ui.comp.FmtText;
  static var ref: domkit.CompSimpleGalaxyBodyHud;

  static function __constructor__(body: ui.win.menu.galaxy.SimpleGalaxyBodyHud, parent: ui.win.menu.galaxy.GalaxyBody, _: h2d.Object) {
    // __constructor__@19165
    __constructor__(this, body, parent);
    this.label = null;
    this.spaceObjectName = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("simple-galaxy-body-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("simple-galaxy-body-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "label"});
    this.label = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "space-object-name"});
    this.spaceObjectName = tmp.obj;
  }

  function setLabel(_: <none>) {
    // set_text@8414
  }

  function getSpaceObjectTextElement(): ui.comp.FmtText {
    return this.spaceObjectName;
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.galaxy.GalaxyBodyHud {
  return new ui.win.menu.galaxy.GalaxyBodyHud@11774(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.galaxy.DetailedGalaxyBodyHud {
  return new ui.win.menu.galaxy.DetailedGalaxyBodyHud@14285(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.galaxy.PlayerGalaxyBodyHud {
  return new ui.win.menu.galaxy.PlayerGalaxyBodyHud@15526(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.galaxy.SimpleGalaxyBodyHud {
  return new ui.win.menu.galaxy.SimpleGalaxyBodyHud@15800(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

