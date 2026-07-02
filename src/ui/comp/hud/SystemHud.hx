// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.hud.$SystemHud extends hl.Class {
  var ref: domkit.CompSystemHud;

  dynamic function __constructor__(obj: <none>, parent: ent.System, _: h2d.Object) {
    // __constructor__@19691
    __constructor__(this, null, strName, obj, $Const.SystemDisplayDistance, parent);
    this.visibleShip = true;
    this.visibleFPS = false;
    this.checkLineOfSight = false;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("system-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("system-hud", null);
    }
    // checkPath@22547
    this.checkPath();
  }
}

class ui.comp.hud.SystemHud extends ui.comp.hud.SpaceObjectHud {
  var onPath: Bool;
  static var ref: domkit.CompSystemHud;

  static function __constructor__(strName: ui.comp.hud.SystemHud, obj: <none>, parent: ent.System, _: h2d.Object) {
    // __constructor__@19691
    __constructor__(this, null, strName, obj, $Const.SystemDisplayDistance, parent);
    this.visibleShip = true;
    this.visibleFPS = false;
    this.checkLineOfSight = false;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("system-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("system-hud", null);
    }
    // checkPath@22547
    this.checkPath();
  }

  function get_system(): ent.System {
    return this.obj;
  }

  function sync(_: h2d.RenderContext) {
    // sync@19703
    this.sync(ctx);
    // checkPath@22547
    this.checkPath();
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
      // check@14
      var hud = if (ui.comp.$Hud.check(this.parent)) {
        this.parent;
      } else {
        null;
      };
      // get_game@8357
      // hasLineOfSight@9008
      if (this.get_game().me.currentShip.hasLineOfSight(this.obj, null)) {
      } else {
        if (this.onPath) {
        }
      }
      hud.alphaTarget = 0.3;
    }
  }

  function checkPath() {
    // isOnPathToTarget@22548
    if (this.isOnPathToTarget()) {
      // get_game@8357
      if (this.get_game().me.currentShip != null) {
      }
      if (null == null) {
      }
    }
    this.onPath = false;
    if (this.onPath) {
      // enableArrow@19693
      this.enableArrow();
    } else {
      // removeArrow@19694
      this.removeArrow();
    }
    // toggleClass@3797
    this.dom.toggleClass("in-path", this.onPath);
    if (this.arrow != null) {
      // toggleClass@3797
      this.arrow.dom.toggleClass("in-path", this.onPath);
    }
  }

  function isOnPathToTarget(): Bool {
    // get_game@8357
    var ship = this.get_game().me.lastShip;
    if (ship == null) {
      return false;
    }
    var path = ship.pathToTargetSystem;
    if (path == null) {
      return false;
    }
    // indexOf@75
    if (path.indexOf(this.obj, null) > 0) {
    }
    return false;
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.hud.SystemHud {
  return new ui.comp.hud.SystemHud@14391(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

