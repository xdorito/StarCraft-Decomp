// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$BeaconKind extends hl.Enum {

  dynamic function Building(): other {
    return Building(reg0);
  }

  dynamic function Ship(): other {
    return Ship(reg0);
  }

  dynamic function POI(_: Int): other {
    return POI(reg0, reg1);
  }

  dynamic function Resource(): other {
    return Resource(reg0);
  }

  dynamic function Item(_: ent.PlanetResource): other {
    return Item(reg0, reg1);
  }
}

class ui.comp.BeaconIcon extends ui.comp.BaseElement {
  var kind: other;
  var large: Bool;
  var discovered: Bool;
  var ico: h2d.Object;
  static var ref: domkit.CompBeaconIcon;

  static function __constructor__(kind: ui.comp.BeaconIcon, parent: other, _: h2d.Object) {
    this.discovered = true;
    // __constructor__@8366
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("beacon-icon", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("beacon-icon", null);
    }
    if (kind == null) {
      var discovered = true;
    } else {
      switch (kind.constructorIndex) {
        default:
          discovered = true;
        case 0:
          var r = kind.0;
          // get_game@8357
          // isResourceKindScanned@11360
          discovered = this.get_game().me.progress.isResourceKindScanned(r.<field86>());
        case 1:
          var i = kind.0;
          var res = kind.1;
          // get_game@8357
          // getKind@6667
          // isItemKnown@11356
          discovered = this.get_game().me.progress.isItemKnown(i.getKind());
        case 4:
          var p = kind.0;
          var index = kind.1;
          // get_game@8357
          // isPOIDiscovered@11326
          discovered = this.get_game().me.progress.isPOIDiscovered(p, index);
      }
    }
    // set_discovered@8704
    // set_kind@8701
  }

  function set_kind(_: other): other {
    if (this.kind != null) {
      // enumConstructor@16378
      // removeClass@3796
      this.dom.removeClass(enumConstructor(this.kind));
    }
    this.kind = bk;
    if (bk != null) {
      // enumConstructor@16378
      // addClass@3794
      this.dom.addClass(enumConstructor(this.kind));
    }
    // updateIcon@8702
    this.updateIcon();
    return this.kind;
  }

  function updateIcon() {
    // toggleClass@3797
    this.dom.toggleClass("undiscovered", !this.discovered);
    if (this.ico != null) {
      if (this.ico != null) {
        if (this.ico.parent != null) {
          this.ico.parent.visible(this.ico);
        }
      }
      this.ico = null;
    }
    if (this.kind != null) {
      switch (this.kind.constructorIndex) {
        case 0:
          var r = this.kind.0;
          if (this.discovered) {
          }
          if (!this.discovered) {
            // setBackground@13840
            new ui.comp.ResourceIcon@2268("Unknown", null, this).setBackground(r.<field86>());
          }
          // getIcon@8178
          var icon = r.getIcon();
          if (icon != null) {
            // getTile@13707
            // setIconTile@13842
            new ui.comp.ResourceIcon@2268("Unknown", null, this).setIconTile(ui.$BaseUI.current.getTile(icon), null);
          }
          this.ico = new ui.comp.ResourceIcon@2268("Unknown", null, this);
        case 1:
          var i = this.kind.0;
          var res = this.kind.1;
          var resIco = new ui.comp.ResourceIcon@2268(res.<field86>(), null, this);
          // getInfo@6670
          var inf = i.getInfo();
          // getTile@13707
          // setIconTile@13842
          resIco.setIconTile(ui.$BaseUI.current.getTile(inf.icon), inf.color);
          this.ico = resIco;
        case 2:
          var b = this.kind.0;
          // check@14
          var e = if (ent.b.$InstanceEntrance.check(b)) {
            b;
          } else {
            null;
          };
          if (e != null) {
            icon = new ui.comp.Icon@1164(null, ui.$BaseUI.current.getTile(inf.icon), this);
            if (icon.interactive != null) {
              icon.interactive.propagateEvents = true;
            }
            this.ico = icon;
          } else {
            if (b.inf.id == null) {
            }
            this.ico = new ui.comp.ItemIcon@2231(null, this);
          }
        case 3:
          var s = this.kind.0;
          var ic = new ui.comp.Icon@1164("PlayerShip", null, this);
          ic.image.tile.dx = -0.5 * ic.image.tile.width;
          ic.image.tile.dy = -0.5 * ic.image.tile.height;
          this.ico = ic;
        case 4:
          var p = this.kind.0;
          var index = this.kind.1;
          if (this.discovered) {
          }
          var kind = if (index != -1) {
            // makePOIInfo@8055
            p.res.makePOIInfo(index).kind;
          } else {
            "Unknown";
          };
          this.ico = new ui.comp.ResourceIcon@2268(kind, index, this);
      }
    }
  }

  function set_large(_: Bool): Bool {
    this.large = b;
    // toggleClass@3797
    this.dom.toggleClass("large", this.large);
    return this.large;
  }

  function set_discovered(_: Bool): Bool {
    if (this.discovered == b) {
      return b;
    }
    this.discovered = b;
    if (this.kind != null) {
      // updateIcon@8702
      this.updateIcon();
    }
    return this.discovered;
  }
}

class ui.comp.$BeaconIcon extends hl.Class {
  var ref: domkit.CompBeaconIcon;

  dynamic function __constructor__(parent: other, _: h2d.Object) {
    this.discovered = true;
    // __constructor__@8366
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("beacon-icon", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("beacon-icon", null);
    }
    if (kind == null) {
      var discovered = true;
    } else {
      switch (kind.constructorIndex) {
        default:
          discovered = true;
        case 0:
          var r = kind.0;
          // get_game@8357
          // isResourceKindScanned@11360
          discovered = this.get_game().me.progress.isResourceKindScanned(r.<field86>());
        case 1:
          var i = kind.0;
          var res = kind.1;
          // get_game@8357
          // getKind@6667
          // isItemKnown@11356
          discovered = this.get_game().me.progress.isItemKnown(i.getKind());
        case 4:
          var p = kind.0;
          var index = kind.1;
          // get_game@8357
          // isPOIDiscovered@11326
          discovered = this.get_game().me.progress.isPOIDiscovered(p, index);
      }
    }
    // set_discovered@8704
    // set_kind@8701
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.BeaconIcon {
  return new ui.comp.BeaconIcon@1770(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

