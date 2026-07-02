// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.$Permits extends hl.Class {
  var debugMode: Bool;
  var lateData: other;
  var ref: domkit.CompPermits;

  dynamic function isPermitVisible(): Bool {
    if (p.props.hidden) {
      return false;
    }
    while (p.requires.length > 0) {
      reg8++;
      if (p.requires.length <= 0) {
        var r = null;
      }
      r = p.requires.array[0];
      // get_item@1936
      if (get_item(r) != null) {
        // isItemKnown@11356
        if (!$Game._inst.me.progress.isItemKnown(r.item)) {
          return false;
        }
      }
      // get_permit@1934
      if (get_permit(r) != null) {
        // get_permit@1934
        // isPermitVisible@16553
        if (!isPermitVisible(get_permit(r))) {
          return false;
        }
      }
    }
    return true;
  }

  dynamic function __constructor__() {
    this.showGrid = true;
    // alloc_array@333
    // <none>@334
    this.permits = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.nodes = <none>(alloc_array([missing expr], 0));
    this.needRebuild = false;
    this.gridScaleY = 100;
    this.gridScaleX = 300;
    this.nodeMarginY = 50;
    this.nodeMarginX = 50;
    this.scrollSpeed = 10;
    this.glowGainUnselect = 1;
    this.glowLengthUnselect = 1;
    this.glowAlphaUnselect = 0.8;
    this.lineColorUnselect = -1;
    this.glowAlphaSelect = 1;
    this.glowLengthSelect = 1;
    this.glowGainSelect = 1;
    this.lineColorSelect = -1;
    this.glowGainHover = 1;
    this.glowAlphaHover = 1;
    this.glowLengthHover = 15;
    this.lineColorHover = -1;
    this.lineLength = 1;
    this.zoomMax = 1;
    this.zoomMin = 0.1;
    this.treeHeight = 100;
    this.treeWidth = 200;
    // isSmallWindow@13709
    if ($Game._inst.ui.isSmallWindow()) {
      this.gridScaleY = 80;
    }
    this.buildKnownTabs();
    // __constructor__@15824
    __constructor__(this);
  }

  dynamic function getRootPermit(): other {
    while (permit.requires.length > 0) {
      reg4++;
      if (permit.requires.length <= 0) {
        var r = null;
      }
      r = permit.requires.array[0];
      // get_permit@1934
      if (get_permit(r) != null) {
        // get_permit@1934
        // getRootPermit@16551
        return getRootPermit(get_permit(r));
      }
    }
    return permit;
  }

  dynamic function getUnlocks(isCorpo: other): hl.types.ArrayObj {
    isCorpo = if (isCorpo == null) {
      false;
    } else {
      isCorpo;
    };
    // alloc_array@333
    // <none>@334
    var unlocks = <none>(alloc_array([missing expr], 0));
    if (permit.unlocks.attributes != null) {
      while (permit.unlocks.attributes.length > 0) {
        reg10++;
        if (permit.unlocks.attributes.length <= 0) {
          var a = null;
        }
        a = permit.unlocks.attributes.array[0];
        // get_attr@1962
        if (get_attr(a).props.flags && 1 << 0 == 0) {
          // get_attr@1962
          var at = get_attr(a);
          if (isCorpo) {
          }
          if (null != null) {
            var name = null;
          }
          name = at.name;
          if (isCorpo) {
          }
          if (null != null) {
          }
          if (at.props.descModifier != null) {
            var desc = at.props.descModifier;
          }
          desc = at.props.desc;
          new dynobj@10325()["name"] = name;
          new dynobj@10325()["attr"] = {attr: a.attr, desc: desc, image: at.props.permitImage, value: a.value};
          // push@64
        }
      }
    }
    if (permit.group == 3) {
      if (permit.requires.length > 0) {
        var rq = if (permit.requires.length <= 0) {
          null;
        } else {
          permit.requires.array[0];
        };
        // getScienceLevels@11408
        var inf = if ($Game._inst.me.progress.getScienceLevels(rq.item).length <= rq.level - 1) {
          null;
        } else {
          $Game._inst.me.progress.getScienceLevels(rq.item).array[rq.level - 1];
        };
        // get@532
        a = $Data.attribute.byId.get("Science");
        new dynobj@10325()["name"] = a.name;
        new dynobj@10325()["attr"] = {attr: a.id, desc: a.props.descModifier, image: a.props.permitImage, value: inf.xp};
        // push@64
      }
    }
    if (permit.unlocks.craft != null) {
      while (permit.unlocks.craft.length > 0) {
        reg10++;
        if (permit.unlocks.craft.length <= 0) {
          var u = null;
        }
        u = permit.unlocks.craft.array[0];
        // get_craft@1957
        var c = get_craft(u);
        if (c != null) {
          if (c.inputs.length != 0) {
            if (c.outputs.length != 0) {
              if (c.outputs.length <= 0) {
              }
              // get_item@1800
              var item = get_item(c.outputs.array[0]);
              new dynobj@10325()["name"] = item.name;
              if (item.id == null) {
              }
              // getCache@17608
              new dynobj@10325()["craft"] = {craft: c.id, item: getCache(item.id)};
              // push@64
            }
          }
        }
      }
    }
    // get_plant@1953
    if (get_plant(permit.unlocks) != null) {
      // get_plant@1953
      var plant = get_plant(permit.unlocks);
      new dynobj@10325()["name"] = plant.name;
      new dynobj@10325()["plant"] = plant.id;
      // push@64
    }
    // get_custo@1950
    var custo = get_custo(permit.unlocks);
    if (custo != null) {
      new dynobj@10325()["name"] = custo.name;
      new dynobj@10325()["custo"] = custo.id;
      // push@64
    }
    return unlocks;
  }

  dynamic function getAllPermits(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while ($Data.permit.all.length > 0) {
      if ($Data.permit.all.length <= 0) {
      }
      0++;
      if (tab != null) {
      }
      if (tab != null) {
        if (tab == $Data.permit.all.array[0].group) {
          // isPermitVisible@16553
          if (isPermitVisible($Data.permit.all.array[0])) {
            // push@64
          }
        }
      }
    }
    return <none>(alloc_array([missing expr], 0));
  }
}

class ui.win.menu.$PermitPanel extends hl.Class {
  var ref: domkit.CompPermitPanel;

  dynamic function __constructor__(_: h2d.Object) {
    this.visibleTabs = 3;
    this.tabWidth = 120;
    // __constructor__@15474
    __constructor__(this, parent);
  }
}

class ui.win.menu.$PermitItem extends hl.Class {
  var ref: domkit.CompPermitItem;

  dynamic function __constructor__(data: ui.win.menu.Permits, state: other, p: other, _: h2d.Object) {
    if (this.onClick == null) {
      // closure : onClick@21284
      this.onClick = this.onClick;
    }
    this.visibleRewards = 8;
    this.win = win;
    this.inf = data;
    var isUnlockable = if (state == [unknown enum variant]) {
      true;
    } else {
      false;
    };
    var isUnlocked = if (state == [unknown enum variant]) {
      true;
    } else {
      false;
    };
    var isUnknown = if (state == [unknown enum variant]) {
      true;
    } else {
      false;
    };
    // __constructor__@8666
    __constructor__(reg7, p);
    var unlockStateIcon = null;
    var attribute = null;
    while (this.inf.requires.length > 0) {
      reg18++;
      if (this.inf.requires.length <= 0) {
      }
      // get_attribute@1938
      if (get_attribute(this.inf.requires.array[0]) != null) {
        // get_attribute@1938
        if (get_attribute(this.inf.requires.array[0]).props.flags && 1 << 0 == 0) {
          attribute = this.inf.requires.array[0];
          break;
        }
      }
    }
    if (isUnlocked) {
      unlockStateIcon = "PermitUnlocked";
    } else {
      if (attribute == null) {
        unlockStateIcon = if (isUnlockable) {
          "PermitUnlockable";
        } else {
          "PermitLocked";
        };
      }
    }
    var permitItem = if (data.group == 3) {
      if (data.requires.length <= 0) {
      }
      if (data.requires.array[0] != null) {
      }
      null;
    } else {
      null;
    };
    this.header = null;
    this.content = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("permit-item", reg7, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("permit-item", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "header";
    new dynobj@10325()["id"] = "header";
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.header = tmp1.obj;
    if (permitItem != null) {
      // alloc_array@333
      if (permitItem == null) {
      } else {
        // getCache@17608
      }
      alloc_array([missing expr], 1)[0] = getCache(permitItem);
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-icon", tmp1, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "ico"});
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("fmt-text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // formatPermit@20772
    // set_text@8414
    if (unlockStateIcon != null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = unlockStateIcon;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("icon", tmp1, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "unlock-icon"});
    }
    if (unlockStateIcon == null) {
      if (attribute != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("element", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "attr-level"});
        // get_attribute@1938
        // set_tipText@8648
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        var tmp4 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        if (attribute.level == null) {
        } else {
          // string@388
        }
        // __add__@21
        // set_text@8414
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "content";
    new dynobj@10325()["id"] = "content";
    // createNew@3842
    var tmp3 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.content = tmp3.obj;
    // getRewards@21283
    while (reg7.getRewards(true).length > 0) {
      if (reg7.getRewards(true).length <= 0) {
        var r = null;
      }
      r = reg7.getRewards(true).array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = r;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("permit-unlock", tmp3, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = r;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@25773
      tmp.obj.getTipContent = (_: other) -> {
        // getPermitRewardTip@21282
        return reg0.1.getPermitRewardTip(reg0.0);
      };
      // closure capture
      <construct0>().0 = r;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@25774
      tmp.obj.onClick = (_: other) -> {
        // onClickUnlock@21285
        reg0.1.onClickUnlock(reg0.0);
      };
    }
    // getRewards@21283
    if (reg7.getRewards(false).length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "more"});
      // closure : <none>@25775
      tmp.obj.getTipContent = this.<none>;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "PermitMore";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp1 = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
    if (isUnknown) {
      // alloc_array@333
      if ("Unknown" == null) {
      } else {
        // getCache@17608
      }
      alloc_array([missing expr], 1)[0] = getCache("Unknown");
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp1 = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "unknown-icon"});
    }
    if (isUnknown) {
      // removeChildren@8328
      this.header.removeChildren();
      // removeChildren@8328
      this.content.removeChildren();
    }
  }
}

class ui.win.menu.$PermitNode extends hl.Class {
  var ref: domkit.CompPermitNode;

  dynamic function __constructor__(p: ui.win.menu.Permits, st: other, parent: other, _: h2d.Object) {
    this.depth = -1;
    // alloc_array@333
    // <none>@334
    this.treeParents = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.treeChildren = <none>(alloc_array([missing expr], 0));
    this.inf = p;
    this.st = st;
    this.win = win;
    // __constructor__@15474
    __constructor__(this, parent);
  }
}

class ui.win.menu.$PermitUnlock extends hl.Class {
  var ref: domkit.CompPermitUnlock;

  dynamic function __constructor__(parent: other, _: h2d.Object) {
    if (this.getTipContent == null) {
      // closure : getTipContent@25770
      this.getTipContent = this.getTipContent;
    }
    this.showTip = false;
    // __constructor__@8666
    __constructor__(this, parent);
    this.u = u;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("permit-unlock", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("permit-unlock", null);
    }
    if (u.craft != null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = u.craft.item;
      // <none>@334
      // alloc@626
      // createNew@3842
      var tmp1 = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
    if (u.attr != null) {
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = u.attr.attr;
      alloc_array([missing expr], 3)[1] = u.attr.value;
      // from@19646
      alloc_array([missing expr], 3)[2] = from([unknown enum variant]);
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp1 = createNew("attribute", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), null);
    }
    if (u.custo != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "permit-custo"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = Kind(u.custo);
      // <none>@334
      // alloc@626
      // createNew@3842
      var tmp2 = createNew("custo-button", tmp1, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      var tmp3 = createNew("fmt-text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
    if (u.plant != null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = new st.ItemPlant@11614([missing expr]);
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp1 = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
  }
}

class ui.win.menu.Permits extends ui.win.menu.MenuWindow {
  var treeWidth: Int;
  var treeHeight: Int;
  var zoomMin: Float;
  var zoomMax: Float;
  var lineLength: Float;
  var lineColorHover: Int;
  var glowLengthHover: Float;
  var glowAlphaHover: Float;
  var glowGainHover: Float;
  var lineColorSelect: Int;
  var glowGainSelect: Float;
  var glowLengthSelect: Float;
  var glowAlphaSelect: Float;
  var lineColorUnselect: Int;
  var glowAlphaUnselect: Float;
  var glowLengthUnselect: Float;
  var glowGainUnselect: Float;
  var scrollSpeed: Float;
  var nodeMarginX: Float;
  var nodeMarginY: Float;
  var gridScaleX: Float;
  var gridScaleY: Float;
  var needRebuild: Bool;
  var nodesOffset: h2d.col.PointImpl;
  var pushed: other;
  var moved: Bool;
  var nodes: hl.types.ArrayObj;
  var graphicsRoot: h2d.Object;
  var lineGraphicsBase: h2d.Graphics;
  var lineGraphicsSelected: h2d.Graphics;
  var lineGraphicsHover: h2d.Graphics;
  var temporaryItems: hl.types.ArrayObj;
  var selectedTab: Int;
  var knownTabs: hl.types.ArrayBytes_Int;
  var permits: hl.types.ArrayObj;
  var showGrid: Bool;
  var selected: <none>;
  var lateX: Float;
  var lateY: Float;
  var tabsFlow: h2d.Flow;
  var tabElement: hl.types.ArrayObj;
  var tree: h2d.Flow;
  var treeBackground: h2d.Flow;
  var treeContent: h2d.Flow;
  var treeNodes: h2d.Flow;
  var rpanel: h2d.Flow;
  var permitPanel: ui.win.menu.PermitPanel;
  var debugFlow: h2d.Flow;
  var debugCoord: ui.comp.FmtText;
  static var debugMode: Bool;
  static var lateData: other;
  static var ref: domkit.CompPermits;

  static function isPermitVisible(p: other): Bool {
    if (p.props.hidden) {
      return false;
    }
    while (p.requires.length > 0) {
      reg8++;
      if (p.requires.length <= 0) {
        var r = null;
      }
      r = p.requires.array[0];
      // get_item@1936
      if (get_item(r) != null) {
        // isItemKnown@11356
        if (!$Game._inst.me.progress.isItemKnown(r.item)) {
          return false;
        }
      }
      // get_permit@1934
      if (get_permit(r) != null) {
        // get_permit@1934
        // isPermitVisible@16553
        if (!isPermitVisible(get_permit(r))) {
          return false;
        }
      }
    }
    return true;
  }

  static function __constructor__(_: ui.win.menu.Permits) {
    this.showGrid = true;
    // alloc_array@333
    // <none>@334
    this.permits = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.nodes = <none>(alloc_array([missing expr], 0));
    this.needRebuild = false;
    this.gridScaleY = 100;
    this.gridScaleX = 300;
    this.nodeMarginY = 50;
    this.nodeMarginX = 50;
    this.scrollSpeed = 10;
    this.glowGainUnselect = 1;
    this.glowLengthUnselect = 1;
    this.glowAlphaUnselect = 0.8;
    this.lineColorUnselect = -1;
    this.glowAlphaSelect = 1;
    this.glowLengthSelect = 1;
    this.glowGainSelect = 1;
    this.lineColorSelect = -1;
    this.glowGainHover = 1;
    this.glowAlphaHover = 1;
    this.glowLengthHover = 15;
    this.lineColorHover = -1;
    this.lineLength = 1;
    this.zoomMax = 1;
    this.zoomMin = 0.1;
    this.treeHeight = 100;
    this.treeWidth = 200;
    // isSmallWindow@13709
    if ($Game._inst.ui.isSmallWindow()) {
      this.gridScaleY = 80;
    }
    this.buildKnownTabs();
    // __constructor__@15824
    __constructor__(this);
  }

  static function getRootPermit(permit: other): other {
    while (permit.requires.length > 0) {
      reg4++;
      if (permit.requires.length <= 0) {
        var r = null;
      }
      r = permit.requires.array[0];
      // get_permit@1934
      if (get_permit(r) != null) {
        // get_permit@1934
        // getRootPermit@16551
        return getRootPermit(get_permit(r));
      }
    }
    return permit;
  }

  static function getUnlocks(permit: other, isCorpo: other): hl.types.ArrayObj {
    isCorpo = if (isCorpo == null) {
      false;
    } else {
      isCorpo;
    };
    // alloc_array@333
    // <none>@334
    var unlocks = <none>(alloc_array([missing expr], 0));
    if (permit.unlocks.attributes != null) {
      while (permit.unlocks.attributes.length > 0) {
        reg10++;
        if (permit.unlocks.attributes.length <= 0) {
          var a = null;
        }
        a = permit.unlocks.attributes.array[0];
        // get_attr@1962
        if (get_attr(a).props.flags && 1 << 0 == 0) {
          // get_attr@1962
          var at = get_attr(a);
          if (isCorpo) {
          }
          if (null != null) {
            var name = null;
          }
          name = at.name;
          if (isCorpo) {
          }
          if (null != null) {
          }
          if (at.props.descModifier != null) {
            var desc = at.props.descModifier;
          }
          desc = at.props.desc;
          new dynobj@10325()["name"] = name;
          new dynobj@10325()["attr"] = {attr: a.attr, desc: desc, image: at.props.permitImage, value: a.value};
          // push@64
        }
      }
    }
    if (permit.group == 3) {
      if (permit.requires.length > 0) {
        var rq = if (permit.requires.length <= 0) {
          null;
        } else {
          permit.requires.array[0];
        };
        // getScienceLevels@11408
        var inf = if ($Game._inst.me.progress.getScienceLevels(rq.item).length <= rq.level - 1) {
          null;
        } else {
          $Game._inst.me.progress.getScienceLevels(rq.item).array[rq.level - 1];
        };
        // get@532
        a = $Data.attribute.byId.get("Science");
        new dynobj@10325()["name"] = a.name;
        new dynobj@10325()["attr"] = {attr: a.id, desc: a.props.descModifier, image: a.props.permitImage, value: inf.xp};
        // push@64
      }
    }
    if (permit.unlocks.craft != null) {
      while (permit.unlocks.craft.length > 0) {
        reg10++;
        if (permit.unlocks.craft.length <= 0) {
          var u = null;
        }
        u = permit.unlocks.craft.array[0];
        // get_craft@1957
        var c = get_craft(u);
        if (c != null) {
          if (c.inputs.length != 0) {
            if (c.outputs.length != 0) {
              if (c.outputs.length <= 0) {
              }
              // get_item@1800
              var item = get_item(c.outputs.array[0]);
              new dynobj@10325()["name"] = item.name;
              if (item.id == null) {
              }
              // getCache@17608
              new dynobj@10325()["craft"] = {craft: c.id, item: getCache(item.id)};
              // push@64
            }
          }
        }
      }
    }
    // get_plant@1953
    if (get_plant(permit.unlocks) != null) {
      // get_plant@1953
      var plant = get_plant(permit.unlocks);
      new dynobj@10325()["name"] = plant.name;
      new dynobj@10325()["plant"] = plant.id;
      // push@64
    }
    // get_custo@1950
    var custo = get_custo(permit.unlocks);
    if (custo != null) {
      new dynobj@10325()["name"] = custo.name;
      new dynobj@10325()["custo"] = custo.id;
      // push@64
    }
    return unlocks;
  }

  static function getAllPermits(tab: other): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while ($Data.permit.all.length > 0) {
      if ($Data.permit.all.length <= 0) {
      }
      0++;
      if (tab != null) {
      }
      if (tab != null) {
        if (tab == $Data.permit.all.array[0].group) {
          // isPermitVisible@16553
          if (isPermitVisible($Data.permit.all.array[0])) {
            // push@64
          }
        }
      }
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function set_nodeMarginX(_: Float): Float {
    if (v == this.nodeMarginX) {
      return v;
    }
    this.nodeMarginX = v;
    this.needRebuild = true;
    return v;
  }

  function set_nodeMarginY(_: Float): Float {
    if (v == this.nodeMarginY) {
      return v;
    }
    this.nodeMarginY = v;
    this.needRebuild = true;
    return v;
  }

  function init() {
    // init@15827
    reg1.init();
    if (ui.win.menu.$Permits.lateData.lastTab != null) {
      // indexOf@314
    }
    if (0 <= this.knownTabs.indexOf(ui.win.menu.$Permits.lateData.lastTab, null)) {
      this.selectedTab = ui.win.menu.$Permits.lateData.lastTab;
    } else {
      if (this.knownTabs.length <= 0) {
      }
      this.selectedTab = this.knownTabs.bytes[0 << 2];
    }
    this.tabsFlow = null;
    // alloc_array@333
    // <none>@334
    this.tabElement = <none>(alloc_array([missing expr], 0));
    this.tree = null;
    this.treeBackground = null;
    this.treeContent = null;
    this.treeNodes = null;
    this.rpanel = null;
    this.permitPanel = null;
    this.debugFlow = null;
    this.debugCoord = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("permits", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("permits", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "tabs-flow";
    new dynobj@10325()["id"] = "tabs-flow";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tabsFlow = tmp.obj;
    while (this.knownTabs.length > 0) {
      if (this.knownTabs.length <= 0) {
        var t = 0;
      }
      t = this.knownTabs.bytes[0 << 2];
      0++;
      // getTabInfo@21227
      var inf = reg1.getTabInfo(t);
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = inf.icon;
      alloc_array([missing expr], 2)[1] = inf.text;
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "tabElement";
      new dynobj@10325()["id"] = "tabElement";
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), new dynobj@10325());
      // push@64
      if (this.selectedTab == t) {
      }
      // set_selected@10289
      // closure capture
      <construct0>().0 = t;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@21290
      tmp.obj.onClick = (_: other) -> {
        // selectTab@21255
        reg0.1.selectTab(reg0.0);
      };
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "content-flow"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "tree";
    new dynobj@10325()["id"] = "tree";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tree = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "tree-background";
    new dynobj@10325()["id"] = "tree-background";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.treeBackground = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "tree-content";
    new dynobj@10325()["id"] = "tree-content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.treeContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "tree-nodes";
    new dynobj@10325()["id"] = "tree-nodes";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.treeNodes = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "rpanel";
    new dynobj@10325()["id"] = "rpanel";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.rpanel = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gwindow";
    new dynobj@10325()["id"] = "permit-panel";
    // createNew@3842
    tmp = createNew("permit-panel", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.permitPanel = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "debug-flow";
    new dynobj@10325()["id"] = "debug-flow";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.debugFlow = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "debug";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("checkbox", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure : <none>@21291
    tmp.obj.onChange = this.<none>;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "debug-coord";
    new dynobj@10325()["id"] = "debug-coord";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.debugCoord = tmp.obj;
    var __attrib = ui.win.menu.$Permits.debugMode;
    // set_visible@18257
    set_visible(tmp.obj, __attrib);
    // initStyle@3802
    tmp.initStyle("visible", __attrib);
    // applyStyle@3795
    this.dom.applyStyle(ui.$BaseUI.current.style);
    // showGraph@21229
    reg1.showGraph();
    this.needRebuild = false;
  }

  function rebuild() {
    // rebuild@10243
    this.rebuild();
    // restoreTabData@21231
    this.restoreTabData();
  }

  function checkScriptParam(_: Dynamic): Bool {
    if (_Data.$Permit_group_Impl_.NAMES.length <= this.selectedTab) {
    }
    if (_Data.$Permit_group_Impl_.NAMES.array[this.selectedTab] == value) {
    }
    return false;
  }

  function getTabInfo(_: Int): other {
    if (_Data.$Permit_group_Impl_.NAMES.length <= t) {
    }
    // __add__@21
    // resolve@551
    var text = $Data.itemTag.resolve("Permit" + _Data.$Permit_group_Impl_.NAMES.array[t], null, null).props.label;
    var inf = {icon: null, text: text};
    if (t == 3) {
      // get_game@8357
      // isScienceReady@11411
      if (this.get_game().me.progress.isScienceReady(null)) {
        inf.icon = "PermitUnlocked";
      }
    }
    return inf;
  }

  function findFirstUnlockable(): other {
    var best = null;
    var last = null;
    while (this.permits.length > 0) {
      if (this.permits.length <= 0) {
        var p = null;
      }
      p = this.permits.array[0];
      0++;
      var errors = this.checkRequirements(p, null);
      if (errors.length == 0) {
        // isPermitBuyableType@21258
        if (this.isPermitBuyableType(p)) {
          if (best != null) {
          }
          if (best.pos_x != null) {
            if (p.pos_x != null) {
              if (best.pos_x > p.pos_x) {
                best = p;
              }
            }
          }
        }
      }
      if (last != null) {
      }
      if (last.pos_y != null) {
        if (best.pos_y != null) {
          if (last.pos_y > best.pos_y) {
            last = best;
          }
        }
      }
    }
    if (best != null) {
      return best;
    }
    return last;
  }

  function showGraph() {
    // getShownPermits@21266
    this.permits = this.getShownPermits(this.selectedTab);
    if (this.debugFlow != null) {
      if (this.debugFlow.parent != null) {
        this.debugFlow.parent.visible(this.debugFlow);
      }
    }
    // set_enableInteractive@8338
    // closure : <none>@21292
    this.interactive.onPush = this.<none>;
    // closure : <none>@21293
    this.interactive.onRelease = this.<none>;
    // closure : onMove@21250
    this.interactive.onMove = this.onMove;
    // closure : onWheel@21249
    this.interactive.onWheel = this.onWheel;
    this.treeContent.posChanged = true;
    this.treeContent.x = this.tree.calculatedWidth / 2 - this.treeContent.minWidth / 2;
    this.treeContent.posChanged = true;
    this.treeContent.y = this.tree.calculatedHeight / 2 - this.treeContent.minHeight / 2;
    // alloc_array@333
    // <none>@334
    this.nodes = <none>(alloc_array([missing expr], 0));
    // removeChildren@8328
    this.treeBackground.removeChildren();
    // removeChildren@8328
    this.treeNodes.removeChildren();
    this.lineGraphicsBase = null;
    this.lineGraphicsSelected = null;
    this.lineGraphicsHover = null;
    this.graphicsRoot = new h2d.Object@425(this.treeContent);
    // buildTree@21252
    var tree = this.buildTree();
    var maxCol = 0;
    var minY = 1000000000;
    this.nodesOffset = null;
    // iterator@537
    var n = tree.iterator();
    while (n.hasNext()) {
      n = n.next();
      if (n.inf.pos_x != null) {
        if (n.inf.pos_x > maxCol) {
          maxCol = n.inf.pos_x;
        }
      }
      if (n.inf.pos_y != null) {
        minY = n.inf.pos_y;
      }
      if (this.nodesOffset == null) {
        this.nodesOffset = new h2d.col.PointImpl@447(-n.inf.pos_x, -n.inf.pos_y);
      }
      this.nodesOffset.x = this.nodesOffset.x;
      this.nodesOffset.y = this.nodesOffset.y;
    }
    if (this.nodesOffset != null) {
      this.nodesOffset.y = this.nodesOffset.y + minY;
    }
    var i = 0;
    while (maxCol > i) {
      i++;
      var col = new h2d.Flow@1073(null);
      // create@3841
      col.dom = create("flow", col, null);
      // addChild@3103
      this.treeBackground.addChild(col);
    }
    // iterator@537
    n = tree.iterator();
    while (n.hasNext()) {
      n = n.next();
      // addChild@3103
      this.treeNodes.addChild(n);
      // getPosition@21241
      var p = this.getPosition(n);
      // getProperties@8284
      var props = this.treeNodes.getProperties(n);
      props.paddingLeft = p.x;
      props.paddingTop = p.y;
    }
    // restoreTabData@21231
    this.restoreTabData();
    if (this.selected == null) {
      // findFirstUnlockable@21228
      if (this.findFirstUnlockable() != null) {
      }
      this.selected = null;
    }
    // selectPermit@21234
  }

  function centerTree(y: Float, instant: Float, _: other) {
    instant = if (instant == null) {
      false;
    } else {
      instant;
    };
    var tx = -x * this.treeContent.scaleX + this.tree.calculatedWidth / 2;
    var ty = -y * this.treeContent.scaleY + this.tree.calculatedHeight / 2;
    if (instant) {
      this.treeContent.posChanged = true;
      this.treeContent.x = tx;
      this.treeContent.posChanged = true;
      this.treeContent.y = ty;
    }
    this.lateX = tx;
    this.lateY = ty;
    // saveTabData@21232
    this.saveTabData();
  }

  function restoreTabData() {
    // get@2580
    var data = ui.win.menu.$Permits.lateData.tabData.get(this.selectedTab);
    if (data == null) {
      this.treeContent.posChanged = true;
      this.lateX = 0;
      this.treeContent.x = 0;
      this.treeContent.posChanged = true;
      this.lateY = 0;
      this.treeContent.y = 0;
      // saveTabData@21232
      this.saveTabData();
    } else {
      this.treeContent.posChanged = true;
      this.lateX = data.x;
      this.treeContent.x = data.x;
      this.treeContent.posChanged = true;
      this.lateY = data.y;
      this.treeContent.y = data.y;
      if (data.selected != null) {
        // selectPermit@21234
      }
    }
  }

  function saveTabData() {
    // set@2579
    ui.win.menu.$Permits.lateData.tabData.set(this.selectedTab, {selected: this.selected, x: this.lateX, y: this.lateY});
  }

  function createNode(_: other): ui.win.menu.PermitNode {
    // getPermitState@21257
    var st = this.getPermitState(inf);
    var node = new ui.win.menu.PermitNode@13487(this, inf, st, null);
    node = new ui.win.menu.PermitNode@13487(true);
    // closure : <none>@21294
    node.interactive.onPush = (e: hxd.Event) -> {
      e.propagate = true;
    };
    // closure : <none>@21295
    node.interactive.onRelease = (e: hxd.Event) -> {
      e.propagate = true;
    };
    // closure capture
    <construct0>().0 = inf;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@21296
    node.onClick = (_: other) -> {
      // selectPermit@21234
    };
    // create@3841
    node.dom = create("permit-node", node, null);
    // string@388
    // __add__@21
    // toLowerCase@1
    // setClassKind@3806
    node.dom.setClassKind("state", "" + string(st).toLowerCase());
    // push@64
    return node;
  }

  function selectPermit(force: <none>, _: other): Bool {
    if (force == null) {
    }
    if (permit == null) {
      return false;
    }
    if (permit == this.selected) {
      if (!false) {
        return true;
      }
    }
    // get@532
    var inf = $Data.permit.byId.get(permit);
    // getPermitState@21257
    if (this.getPermitState(inf) == [unknown enum variant]) {
      return false;
    }
    var node = null;
    while (this.nodes.length > 0) {
      if (this.nodes.length <= 0) {
        var n = null;
      }
      n = this.nodes.array[0];
      0++;
      if (n.inf.id == permit) {
      }
      // toggleClass@3797
      n.dom.toggleClass("selected", false);
      if (n.inf.id == permit) {
        node = n;
      }
    }
    this.selected = permit;
    var b = if (node != null) {
      true;
    } else {
      false;
    };
    if (node != null) {
      // setPermit@21271
      this.permitPanel.setPermit(node.inf);
    }
    // saveTabData@21232
    this.saveTabData();
    return b;
  }

  function focusPermit(instant: other, _: other) {
    instant = if (instant == null) {
      true;
    } else {
      instant;
    };
    if (permit.group != this.selectedTab) {
      // selectTab@21255
      this.selectTab(permit.group);
    }
    var node = null;
    while (this.nodes.length > 0) {
      if (this.nodes.length <= 0) {
        var n = null;
      }
      n = this.nodes.array[0];
      0++;
      if (n.inf.id == permit.id) {
        node = n;
        break;
      }
    }
    if (node == null) {
      if (permit.id == null) {
      }
      // __add__@21
      new dynobj@10325()["fileName"] = "src/ui/win/menu/Permits.hx";
      new dynobj@10325()["lineNumber"] = 698;
      new dynobj@10325()["className"] = "ui.win.menu.Permits";
      new dynobj@10325()["methodName"] = "focusPermit";
      trace("Permit node not found " + permit.id);
      return;
    }
    // getPosition@21241
    var p = this.getPosition(node);
    // centerTree@21230
    this.centerTree(p.x, p.y, instant);
  }

  function setItemUnlock(_: <none>) {
    // setItemUnlock@21276
    this.permitPanel.setItemUnlock(item);
  }

  function setCraftUnlock(_: <none>) {
    // setCraftUnlock@21272
    this.permitPanel.setCraftUnlock(craft);
  }

  function setAttrUnlock(_: <none>) {
    // setAttrUnlock@21273
    this.permitPanel.setAttrUnlock(attr);
  }

  function setCustoUnlock(_: <none>) {
    // setCustoUnlock@21274
    this.permitPanel.setCustoUnlock(custo);
  }

  function getUnsnappedPos(y: other, _: other): h2d.col.PointImpl {
    return new h2d.col.PointImpl@447(x + this.nodesOffset.x * this.gridScaleX, y + this.nodesOffset.y * this.gridScaleY);
  }

  function getPosition(_: ui.win.menu.PermitNode): h2d.col.PointImpl {
    var inf = node.inf;
    if (inf.pos_x == null) {
    }
    if (inf.pos_y != null) {
      if (node.packedY != null) {
      }
      return new h2d.col.PointImpl@447(inf.pos_x + this.nodesOffset.x * this.gridScaleX, inf.pos_y + this.nodesOffset.y * this.gridScaleY);
    }
    return new h2d.col.PointImpl@447(node.depth * this.treeWidth + this.nodeMarginX, node.depthOrder * this.treeHeight + this.nodeMarginY);
  }

  function drawLine(x1: h2d.Graphics, y1: Float, x2: Float, y2: Float, _: Float) {
    // flush@11088
    graphics.flush();
    // addVertex@11106
    addVertex(graphics, x1, y1, graphics.curR, graphics.curG, graphics.curB, graphics.curA, x1 * graphics.ma + y1 * graphics.mc + graphics.mx, x1 * graphics.mb + y1 * graphics.md + graphics.my);
    // addVertex@11106
    addVertex(graphics, x2, y2, graphics.curR, graphics.curG, graphics.curB, graphics.curA, x2 * graphics.ma + y2 * graphics.mc + graphics.mx, x2 * graphics.mb + y2 * graphics.md + graphics.my);
  }

  function lineHasSelectedStyle(to: ui.win.menu.PermitNode, selected: ui.win.menu.PermitNode, _: ui.win.menu.PermitNode): Bool {
    if (selected == null) {
      return false;
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var rec = <none>(alloc_array([missing expr], 1));
    // closure : <none>@21297
    if (rec.length <= 0) {
      // __expand@84
      rec.__expand(0);
    }
    rec.array[0] = rec.<none>;
    if (rec.length <= 0) {
    }
    if (!rec.array[0](selected, from)) {
      return false;
    }
    if (to == null) {
      if (from != selected) {
        return true;
      }
    }
    if (rec.length <= 0) {
    }
    return rec.array[0](selected, to);
  }

  function getLineGraphics(to: ui.win.menu.PermitNode, selected: ui.win.menu.PermitNode, hoverNode: ui.win.menu.PermitNode, _: ui.win.menu.PermitNode): other {
    // lineHasSelectedStyle@21243
    var hasSelect = this.lineHasSelectedStyle(from, to, selected);
    // lineHasSelectedStyle@21243
    var hasHover = this.lineHasSelectedStyle(from, to, hoverNode);
    var g = if (hasHover) {
      this.lineGraphicsHover;
    } else {
      if (hasSelect) {
        this.lineGraphicsSelected;
      } else {
        this.lineGraphicsBase;
      };
    };
    if (hasHover) {
      // lineStyle@11092
      g.lineStyle(this.lineLength / this.treeContent.scaleX, this.lineColorHover, 1);
    } else {
      if (hasSelect) {
        // lineStyle@11092
        g.lineStyle(this.lineLength / this.treeContent.scaleX, this.lineColorSelect, 1);
      } else {
        // hasClass@3791
        if (!from.dom.hasClass("state-locked")) {
          // hasClass@3791
        }
        if (from.dom.hasClass("state-unknown")) {
          // lineStyle@11092
          g.lineStyle(this.lineLength / this.treeContent.scaleX, this.lineColorUnselect, 0.1);
        } else {
          // lineStyle@11092
          g.lineStyle(this.lineLength / this.treeContent.scaleX, this.lineColorUnselect, 0.3);
        }
      }
    }
    if (!hasSelect) {
    }
    if (!hasHover) {
    }
    return {g: g, select: true};
  }

  function updateGrid() {
    if (!this.debugCoord.visible) {
      return;
    }
    if (this.lineGraphicsBase == null) {
      this.lineGraphicsBase = new h2d.Graphics@1092(this.graphicsRoot);
    }
    var g = this.lineGraphicsBase;
    var node = if (this.nodes.length <= 0) {
      null;
    } else {
      this.nodes.array[0];
    };
    if (node == null) {
      return;
    }
    var xMin = -9999;
    var xMax = 9999;
    var yMin = -9999;
    var yMax = 9999;
    while (this.permits.length > 0) {
      if (this.permits.length <= 0) {
        var p = null;
      }
      p = this.permits.array[0];
      0++;
      if (p.pos_x != null) {
        if (xMin > p.pos_x) {
          xMin = p.pos_x;
        }
      }
      if (p.pos_x != null) {
        if (p.pos_x > xMax) {
          xMax = p.pos_x;
        }
      }
      if (p.pos_y != null) {
        if (yMin > p.pos_y) {
          yMin = p.pos_y;
        }
      }
      if (p.pos_y != null) {
        if (p.pos_y > yMax) {
          yMax = p.pos_y;
        }
      }
    }
    var min.x = xMin + this.nodesOffset.x * this.gridScaleX;
    var min.y = yMin + this.nodesOffset.y * this.gridScaleY;
    // get_outerWidth@8306
    min.x = min.x + node.get_outerWidth() / 2;
    // get_outerHeight@8307
    min.y = min.y + node.get_outerHeight() / 2;
    var max.x = xMax + this.nodesOffset.x * this.gridScaleX;
    var max.y = yMax + this.nodesOffset.y * this.gridScaleY;
    // get_outerWidth@8306
    max.x = max.x + node.get_outerWidth() / 2;
    // get_outerHeight@8307
    max.y = max.y + node.get_outerHeight() / 2;
    if (this.showGrid) {
      while (xMax > xMin) {
        var i = xMin;
        i++;
        if (i == 0) {
          var a = 0.6;
        }
        if (i % 5 == 0) {
          a = 0.4;
        }
        a = 0.2;
        // lineStyle@11092
        g.lineStyle(1 / this.treeContent.scaleX, 6316128, a);
        // get_outerWidth@8306
        var x = i * this.gridScaleX + node.get_outerWidth() / 2;
        // flush@11088
        g.flush();
        // addVertex@11106
        addVertex(g, x, yMin, g.curR, g.curG, g.curB, g.curA, x * g.ma + yMin * g.mc + g.mx, x * g.mb + yMin * g.md + g.my);
        // addVertex@11106
        addVertex(g, x, yMax, g.curR, g.curG, g.curB, g.curA, x * g.ma + yMax * g.mc + g.mx, x * g.mb + yMax * g.md + g.my);
      }
      while (yMax > yMin) {
        var j = yMin;
        j++;
        if (j == 0) {
          a = 0.6;
        }
        if (j % 5 == 0) {
          a = 0.4;
        }
        a = 0.2;
        // lineStyle@11092
        g.lineStyle(1 / this.treeContent.scaleX, 6316128, a);
        // get_outerHeight@8307
        var y = j * this.gridScaleY + node.get_outerHeight() / 2;
        // flush@11088
        g.flush();
        // addVertex@11106
        addVertex(g, reg14, y, g.curR, g.curG, g.curB, g.curA, reg14 * g.ma + y * g.mc + g.mx, reg14 * g.mb + y * g.md + g.my);
        // addVertex@11106
        addVertex(g, reg15, y, g.curR, g.curG, g.curB, g.curA, reg15 * g.ma + y * g.mc + g.mx, reg15 * g.mb + y * g.md + g.my);
      }
    }
  }

  function updateLines() {
    // alloc_bytes@14396
    // allocI32@53
    var linesCount = allocI32(alloc_bytes(0), 0);
    var hoverFilter = new h2d.filter.Glow@11298(this.lineColorHover, this.glowAlphaHover, this.glowLengthHover / this.treeContent.scaleX, this.glowGainHover, 1, true);
    var selectFilter = new h2d.filter.Glow@11298(this.lineColorSelect, this.glowAlphaSelect, this.glowLengthSelect / this.treeContent.scaleX, this.glowGainSelect, 1, true);
    var unselectFilter = new h2d.filter.Glow@11298(this.lineColorUnselect, this.glowAlphaUnselect, this.glowLengthUnselect / this.treeContent.scaleX, this.glowGainUnselect, 1, true);
    var selectedNode = null;
    var hoverNode = null;
    while (this.nodes.length > 0) {
      if (this.nodes.length <= 0) {
        var n = null;
      }
      n = this.nodes.array[0];
      0++;
      if (n.dom.hover) {
        if ([missing expr] != [unknown enum variant]) {
          hoverNode = n;
        }
      }
      if (hoverNode.inf.id == this.selected) {
        selectedNode = hoverNode;
      }
      if (selectedNode != null) {
        if (hoverNode != null) {
          break;
        }
      }
    }
    if (this.lineGraphicsBase == null) {
      this.lineGraphicsBase = new h2d.Graphics@1092(this.graphicsRoot);
    }
    if (this.lineGraphicsSelected == null) {
      this.lineGraphicsSelected = new h2d.Graphics@1092(this.graphicsRoot);
    }
    if (this.lineGraphicsHover == null) {
      this.lineGraphicsHover = new h2d.Graphics@1092(this.graphicsRoot);
    }
    this.lineGraphicsBase.tileWrap();
    this.lineGraphicsSelected.tileWrap();
    this.lineGraphicsHover.tileWrap();
    while (this.nodes.length > 0) {
      if (this.nodes.length <= 0) {
        var from = null;
      }
      from = this.nodes.array[0];
      0++;
      if (from == hoverNode) {
      }
      if (from == selectedNode) {
      }
      if (from.treeChildren.length == 0) {
        continue;
      }
      var g = [missing expr].g;
      var bounds.min = null;
      var bounds.max = null;
      while (from.treeChildren.length > 0) {
        if (from.treeChildren.length <= 0) {
          n = null;
        }
        n = from.treeChildren.array[0];
        0++;
        if (bounds.min != null) {
        }
        if (bounds.min != null) {
          bounds.min = [missing expr].y;
        }
        if (bounds.max != null) {
        }
        if (bounds.max != null) {
          bounds.max = [missing expr].y;
        }
      }
      while (from.treeChildren.length > 0) {
        if (from.treeChildren.length <= 0) {
          var to = null;
        }
        to = from.treeChildren.array[0];
        0++;
        if (linesCount.length <= from.depth) {
        }
        var lc = linesCount.bytes[0 << 2] + 1;
        if (linesCount.length <= from.depth) {
        }
        linesCount.bytes[from.depth << 2] = lc;
        g = [missing expr].g;
        var select = [missing expr].select;
        if ([missing expr].y != [missing expr].y) {
          if (bounds.min != null) {
          }
          if (bounds.min != [missing expr].y) {
            if (bounds.max != null) {
            }
            if (bounds.max != [missing expr].y) {
            }
          }
          if (select) {
            var vline = true;
          }
        }
        vline = false;
        if (vline) {
        }
      }
    }
    this.treeContent.minWidth();
  }

  function sync(_: h2d.RenderContext) {
    if (this.needRebuild) {
      // rebuild@21225
      this.rebuild();
    }
    // sync@8362
    this.sync(ctx);
    // updateGrid@21245
    this.updateGrid();
    // updateLines@21246
    this.updateLines();
    // updateScroll@21248
    this.updateScroll(ctx.elapsedTime);
  }

  function updateScroll(_: Float) {
    // math_isnan@622
    if (!math_isnan(this.lateX)) {
      // math_isnan@622
    }
    if (math_isnan(this.lateY)) {
      // thrown@23
      throw thrown("NaN")
    }
    // getProperties@8284
    var propsBackground = this.tree.getProperties(this.treeBackground);
    // set_maxHeight@8332
    propsBackground.minHeight = this.treeBackground.maxHeight;
    var lerpTime = 1;
    // math_pow@620
    lerpTime = 1;
    this.lateX = this.lateX;
    this.lateY = this.lateY;
    var w = this.tree.calculatedWidth - this.treeNodes.calculatedWidth;
    this.treeContent.posChanged = true;
    this.lateX = w / 2;
    this.treeContent.x = w / 2;
    this.treeContent.posChanged = true;
    this.lateX = 0;
    this.treeContent.x = 0;
    this.treeContent.posChanged = true;
    this.lateX = w;
    this.treeContent.x = w;
    var h = this.tree.calculatedHeight - this.treeNodes.calculatedHeight;
    this.treeContent.posChanged = true;
    this.lateY = h / 2;
    this.treeContent.y = h / 2;
    this.treeContent.posChanged = true;
    this.lateY = 0;
    this.treeContent.y = 0;
    this.treeContent.posChanged = true;
    this.lateY = h;
    this.treeContent.y = h;
    this.treeContent.posChanged = true;
    this.treeContent.x = this.treeContent.x + lerpTime * this.lateX - this.treeContent.x;
    this.treeContent.posChanged = true;
    this.treeContent.y = this.treeContent.y + lerpTime * this.lateY - this.treeContent.y;
    this.treeContent.posChanged = true;
    this.treeContent.x = this.treeContent.x;
    this.treeContent.posChanged = true;
    this.treeContent.y = this.treeContent.y;
    this.treeBackground.posChanged = true;
    this.treeBackground.x = this.treeContent.x;
    // saveTabData@21232
    this.saveTabData();
  }

  function onWheel(_: hxd.Event) {
    this.lateX = this.lateX - e.wheelDelta * this.scrollSpeed;
    this.lateY = this.lateY - e.wheelDelta * this.scrollSpeed;
    // saveTabData@21232
    this.saveTabData();
  }

  function onMove(_: hxd.Event) {
    if (this.pushed == null) {
      return;
    }
    this.moved = true;
    this.treeContent.posChanged = true;
    this.treeContent.x = this.treeContent.x + e.relX - this.pushed.x;
    this.treeContent.posChanged = true;
    this.treeContent.y = this.treeContent.y + e.relY - this.pushed.y;
    this.lateX = this.treeContent.x;
    this.lateY = this.treeContent.y;
    this.pushed.x = e.relX;
    this.pushed.y = e.relY;
  }

  function onRelease(_: hxd.Event) {
    // saveTabData@21232
    this.saveTabData();
  }

  function buildTree(): haxe.ds.StringMap {
    var tree = new haxe.ds.StringMap@137();
    while (this.permits.length > 0) {
      if (this.permits.length <= 0) {
        var p = null;
      }
      p = this.permits.array[0];
      0++;
      // createNode@21233
      // set@533
      tree.set(p.id, this.createNode(p));
    }
    while (this.permits.length > 0) {
      var i = 0;
      i++;
      if (this.permits.length <= i) {
        p = null;
      }
      p = this.permits.array[i];
      // get@532
      var node = tree.get(p.id);
      while (node.inf.requires.length > 0) {
        reg16++;
        if (node.inf.requires.length <= 0) {
          p = null;
        }
        p = node.inf.requires.array[0];
        if (p.permit != null) {
          // get@532
          var parent = tree.get(p.permit);
          if (parent == null) {
            continue;
          }
          while (parent.treeChildren.length > 0) {
            if (parent.treeChildren.length <= 0) {
            }
            0++;
            if (parent.treeChildren.array[0].node == node) {
              break;
            }
          }
          if (parent.treeChildren.array[0] == null) {
            // push@64
          }
          while (node.treeParents.length > 0) {
            if (node.treeParents.length <= 0) {
            }
            0++;
            if (node.treeParents.array[0].node == parent) {
              break;
            }
          }
          if (node.treeParents.array[0] == null) {
            // push@64
          }
        }
      }
    }
    // alloc_array@333
    // <none>@334
    var grid = <none>(alloc_array([missing expr], 0));
    // closure : <none>@21298
    var moveNode = grid.<none>;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var updateNodeDepth = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = moveNode;
    // closure capture
    <construct0>().1 = updateNodeDepth;
    // closure : <none>@21299
    if (updateNodeDepth.length <= 0) {
      // __expand@84
      updateNodeDepth.__expand(0);
    }
    updateNodeDepth.array[0] = (parent: other, node: ui.win.menu.PermitNode, depthOrder: ui.win.menu.PermitNode, _: Int) -> {
      var depth = if (node == null) {
        0;
      } else {
        node.depth + 1;
      };
      if (depth <= depthOrder.depth) {
      }
      if (depthOrder.depth == depth) {
        if (reg3 > depthOrder.depthOrder) {
          parent.0(depthOrder, depth, reg3);
        }
      }
      var o = reg3;
      while (depthOrder.treeChildren.length > 0) {
        if (depthOrder.treeChildren.length <= 0) {
          var c = null;
        }
        c = depthOrder.treeChildren.array[0];
        var i = 0;
        i++;
        if (parent.1.length <= 0) {
        }
        o = parent.1.array[0](depthOrder, c.node, o) + 1;
      }
      if (o - 1 > o) {
        return o - 1;
      }
      return o;
    };
    if (tree == null) {
    } else {
      if (tree. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(tree).hasNext()) {
      var k = new haxe.iterators.MapKeyValueIterator@12961(tree).next().key;
      var n = new haxe.iterators.MapKeyValueIterator@12961(tree).next().value;
      if (n.treeParents.length == 0) {
        if (updateNodeDepth.length <= 0) {
        }
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var getDepthRange = <none>(alloc_array([missing expr], 1));
    // closure : <none>@21300
    if (getDepthRange.length <= 0) {
      // __expand@84
      getDepthRange.__expand(0);
    }
    getDepthRange.array[0] = getDepthRange.<none>;
    if (tree == null) {
    } else {
      if (tree. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(tree).hasNext()) {
      k = new haxe.iterators.MapKeyValueIterator@12961(tree).next().key;
      n = new haxe.iterators.MapKeyValueIterator@12961(tree).next().value;
      if (getDepthRange.length <= 0) {
      }
      var range = getDepthRange.array[0](n, null);
      // iterator@537
      var n2 = tree.iterator();
      while (n2.hasNext()) {
        n2 = n2.next();
        if (n2 != n) {
        }
        if (n2.depth != n.depth) {
          continue;
        }
        if (n2.depthOrder > range.min) {
          if (n.depthOrder > n2.depthOrder) {
            range.min = n2.depthOrder + 1;
          }
        }
        if (range.max > n2.depthOrder) {
          if (n2.depthOrder > n.depthOrder) {
            range.max = n2.depthOrder - 1;
          }
        }
      }
      n.depthOrder = range.min + range.max - range.min / 2;
    }
    // closure : <none>@21301
    var setIndexes = (node: other, neighbour: hl.types.ArrayObj) -> {
      // alloc_array@333
      // <none>@334
      var pos = <none>(alloc_array([missing expr], 0));
      // alloc_array@333
      // <none>@334
      var neg = <none>(alloc_array([missing expr], 0));
      while (neighbour.length > 0) {
        if (neighbour.length <= 0) {
          var n = null;
        }
        n = neighbour.array[0];
        0++;
        n.idx = n.node.depthOrder - node.depthOrder;
        if (n.idx > 0) {
          // push@64
        }
        if (0 > n.idx) {
          // push@64
        }
      }
      // closure : <none>@21302
      if ((a: other, b: other) -> {
        return a.idx - b.idx;
      } == null) {
      } else {
        // closure : <none>@21303
      }
      // sort@68
      pos.sort((a: other, b: other) -> {
        return a.idx - b.idx;
      }.<none>);
      // closure : <none>@21304
      if ((a: other, b: other) -> {
        return b.idx - a.idx;
      } == null) {
      } else {
        // closure : <none>@21303
      }
      // sort@68
      neg.sort((a: other, b: other) -> {
        return b.idx - a.idx;
      }.<none>);
      while (pos.length > 0) {
        if (pos.length <= 0) {
          n = null;
        }
        n = pos.array[0];
        var i = 0;
        i++;
        n.idx = i + 1;
      }
      while (neg.length > 0) {
        if (neg.length <= 0) {
          n = null;
        }
        n = neg.array[0];
        i = 0;
        i++;
        n.idx = -i - 1;
      }
    };
    // iterator@537
    n = tree.iterator();
    while (n.hasNext()) {
      n = n.next();
      setIndexes(n, n.treeParents);
      setIndexes(n, n.treeChildren);
    }
    // closure : <none>@21305
    var getIslands = (inputNodes: hl.types.ArrayObj) -> {
      // alloc_array@333
      // <none>@334
      var islands = <none>(alloc_array([missing expr], 0));
      var visited = new haxe.ds.ObjectMap@347();
      // alloc_array@333
      // <none>@334
      var stack = <none>(alloc_array([missing expr], 0));
      while (inputNodes.length > 0) {
        if (inputNodes.length <= 0) {
          var startNode = null;
        }
        startNode = inputNodes.array[0];
        0++;
        // alloc_array@333
        // <none>@334
        var island = <none>(alloc_array([missing expr], 0));
        // push@64
        while (stack.length > 0) {
          // pop@63
          var node = stack.pop();
          // get@2568
          if (visited.get(node) != null) {
            continue;
          }
          // set@2567
          visited.set(node, true);
          // push@64
          while (node.treeParents.length > 0) {
            if (node.treeParents.length <= 0) {
              var p = null;
            }
            p = node.treeParents.array[0];
            0++;
            // push@64
          }
          while (node.treeChildren.length > 0) {
            if (node.treeChildren.length <= 0) {
              p = null;
            }
            p = node.treeChildren.array[0];
            0++;
            // push@64
          }
        }
        if (island.length > 0) {
          // push@64
        }
      }
      return islands;
    };
    // closure : <none>@21306
    var packIslands = getIslands.<none>;
    if (this.selectedTab == 3) {
      // alloc_array@333
      // <none>@334
      // iterator@537
      node = tree.iterator();
      while (node.hasNext()) {
        node = node.next();
        // push@64
      }
      packIslands(<none>(alloc_array([missing expr], 0)));
    }
    return tree;
  }

  function buildKnownTabs() {
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 2] = 1;
    0++;
    alloc_bytes(8)[0 << 2] = 4;
    0++;
    // allocI32@53
    this.knownTabs = allocI32(alloc_bytes(8), 2);
    // get_game@8357
    // getAttribute@11331
    // isZero@18879
    if (!this.get_game().me.progress.getAttribute("Science", null).isZero()) {
      // push@302
    }
  }

  function getTabElement(_: Int): ui.comp.Button {
    while (this.knownTabs.length > 0) {
      if (this.knownTabs.length <= 0) {
        var t = 0;
      }
      t = this.knownTabs.bytes[0 << 2];
      var idx = 0;
      idx++;
      if (t == tab) {
        if (this.tabElement.length <= idx) {
        }
        return this.tabElement.array[idx];
      }
    }
    return null;
  }

  function selectTab(_: Int) {
    this.selected = null;
    this.selectedTab = tab;
    ui.win.menu.$Permits.lateData.lastTab = this.selectedTab;
    // rebuild@21225
    this.rebuild();
  }

  function buildUnlocks(_: other): hl.types.ArrayObj {
    // getUnlocks@16552
    return getUnlocks(permit, this.isCorpoPermits());
  }

  function getPermitState(_: other): other {
    if (this.hasPermit(p.id)) {
      return [unknown enum variant];
    }
    // isPermitVisible@16553
    if (!isPermitVisible(p)) {
      return [unknown enum variant];
    }
    if (p.group != 4) {
    }
    if (p.group == 3) {
      while (p.requires.length > 0) {
        reg7++;
        if (p.requires.length <= 0) {
          var r = null;
        }
        r = p.requires.array[0];
        if (r.attribute != null) {
          // get_game@8357
          // getAttribute@11331
          var a = this.get_game().me.progress.getAttribute(r.attribute, false);
          if (a != null) {
          }
          if (r.level != null) {
            if (r.level > null + 1) {
              return [unknown enum variant];
            }
          }
        }
        if (r.item != null) {
          if (r.level != null) {
            // get_game@8357
            // getScienceItemLevel@11407
            var level = this.get_game().me.progress.getScienceItemLevel(r.item, null);
            if (r.level != null) {
              if (r.level > level + 1) {
                return [unknown enum variant];
              }
            }
          }
        }
      }
    }
    var errors = this.checkRequirements(p, false);
    if (errors.length != 0) {
      return [unknown enum variant];
    }
    return [unknown enum variant];
  }

  function isPermitBuyableType(_: other): Bool {
    if (p.group == 3) {
      // get_game@8357
      // isScienceReady@11411
      return this.get_game().me.progress.isScienceReady(p.id);
    }
    if (p.group != 1) {
      if (p.group != 6) {
      }
    }
    if (p.group != 5) {
    }
    return true;
  }

  function isCorpoPermits(): Bool {
    return false;
  }

  function hasPermit(_: <none>): Bool {
    // get_game@8357
    // hasPermit@11385
    return this.get_game().me.progress.hasPermit(k);
  }

  function checkRequirements(checkCost: other, _: other): hl.types.ArrayObj {
    checkCost = if (checkCost == null) {
      false;
    } else {
      checkCost;
    };
    if (p.group == 3) {
      // get_game@8357
      // isScienceReady@11411
      if (this.get_game().me.progress.isScienceReady(p.id)) {
        // alloc_array@333
        // <none>@334
        return <none>(alloc_array([missing expr], 0));
      }
    }
    // get_game@8357
    // checkPermitRequirements@11386
    var errors = this.get_game().me.progress.checkPermitRequirements(p);
    if (checkCost) {
      // get_game@8357
    }
    if (false) {
      // push@64
    }
    return errors;
  }

  function tryUnlock(_: <none>) {
    // get@532
    var inf = $Data.permit.byId.get(k);
    if (inf.group == 3) {
      // get_game@8357
      if (inf.requires.length <= 0) {
      }
      // closure : <none>@21308
      // claimStudy@11543
      this.get_game().me.progress.claimStudy(inf.requires.array[0].item, this.<none>);
      return;
    }
    // get_game@8357
    // closure : <none>@21309
    // tryUnlockPermit@11536
    this.get_game().me.progress.tryUnlockPermit(k, this.<none>);
  }

  function getUnlockCost(_: <none>): Int {
    // get@532
    return $Data.permit.byId.get(k).cost;
  }

  function getUpkeep(_: <none>): Int {
    return 0;
  }

  function getUnlockButton(_: <none>): other {
    if (this.selectedTab == 3) {
      // get@532
      var inf = $Data.permit.byId.get(k);
      // isPermitBuyableType@21258
      if (this.isPermitBuyableType(inf)) {
        // get@532
        return $Data.icon.byId.get("StudyClaim");
      }
      if (inf.requires.length <= 0) {
      }
      var item = if (inf.requires.array[0] != null) {
        inf.requires.array[0].item;
      } else {
        null;
      };
      var level = 0;
      while (true) {
        // get_game@8357
        // getSciencePermit@11415
        var p = this.get_game().me.progress.getSciencePermit(item, level);
        if (p != null) {
        }
        if (p.id == k) {
          break;
        }
        level++;
      }
      // get_game@8357
      // getScienceLevels@11408
      if (this.get_game().me.progress.getScienceLevels(item).length <= level) {
      }
      var need = this.get_game().me.progress.getScienceLevels(item).array[level].count;
      // get@532
      // obj_copy@16411
      inf = obj_copy($Data.icon.byId.get("StudyLockedPermit"));
      // get_game@8357
      if (item == null) {
      } else {
        // getCache@17608
      }
      // consumableCount@7141
      var count = this.get_game().me.storage.consumableCount(getCache(item));
      if (need > count) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
      } else {
        // itos@24
        // __alloc__@16
        // __add__@21
      }
      // __add__@21
      inf.text = inf.text + " x" + reg27;
      // split@7
      if (item == null) {
      }
      // __add__@21
      // join@61
      inf.desc = inf.desc.split("::item::").join("" + item);
      return inf;
    }
    if (this.selectedTab == 4) {
      return null;
    }
    // get@532
    return $Data.icon.byId.get("PermitBuy");
  }

  function getShownPermits(_: Int): hl.types.ArrayObj {
    // getAllPermits@16554
    var filteredPermits = getAllPermits(tab);
    if (tab == 3) {
      // closure : isPermitVisible@16553
      // alloc_array@333
      // <none>@334
      while (filteredPermits.length > 0) {
        if (filteredPermits.length <= 0) {
        }
        0++;
        if ((p: other) -> {
          if (p.props.hidden) {
            return false;
          }
          while (p.requires.length > 0) {
            reg8++;
            if (p.requires.length <= 0) {
              var r = null;
            }
            r = p.requires.array[0];
            // get_item@1936
            if (get_item(r) != null) {
              // isItemKnown@11356
              if (!$Game._inst.me.progress.isItemKnown(r.item)) {
                return false;
              }
            }
            // get_permit@1934
            if (get_permit(r) != null) {
              // get_permit@1934
              // isPermitVisible@16553
              if (!isPermitVisible(get_permit(r))) {
                return false;
              }
            }
          }
          return true;
        }(filteredPermits.array[0])) {
          // push@64
        }
      }
      filteredPermits = <none>(alloc_array([missing expr], 0));
    }
    return filteredPermits;
  }
}

class ui.win.menu.PermitPanel extends ui.comp.DynElement {
  var inf: other;
  var selectedTab: ui.comp.ItemView;
  var unlocks: hl.types.ArrayObj;
  var selectedUnlock: other;
  var tabWidth: Float;
  var visibleTabs: Int;
  var titleText: ui.comp.FmtText;
  var unlocksContainer: h2d.Flow;
  var buttonBuy: ui.comp.Button;
  static var ref: domkit.CompPermitPanel;

  static function __constructor__(parent: ui.win.menu.PermitPanel, _: h2d.Object) {
    this.visibleTabs = 3;
    this.tabWidth = 120;
    // __constructor__@15474
    __constructor__(this, parent);
  }

  function init() {
    if (this.inf == null) {
      // set_visible@3102
      return;
    }
    // set_visible@3102
    // getWindow@8358
    var permits = reg1.getWindow(ui.win.menu.$Permits);
    var btInf = permits.borderTop(this.inf.id);
    var upkeep = permits.borderRight(this.inf.id);
    var cost = -permits.borderLeft(this.inf.id);
    cost = permits.borderLeft(this.inf.id);
    // init@15471
    reg1.init();
    // buildUnlocks@21256
    this.unlocks = permits.buildUnlocks(this.inf);
    if (this.selectedUnlock == null) {
      if (this.unlocks.length > 0) {
        if (this.unlocks.length <= 0) {
        }
        this.selectedUnlock = this.unlocks.array[0];
      }
    }
    if (this.selectedUnlock != null) {
    }
    var selectedItem = if (null != null) {
      null.item;
    } else {
      null;
    };
    while (this.inf.requires.length > 0) {
      reg18++;
      if (this.inf.requires.length <= 0) {
      }
      // get_attribute@1938
      if (get_attribute(this.inf.requires.array[0]) != null) {
        // get_attribute@1938
        if (get_attribute(this.inf.requires.array[0]).props.flags && 1 << 0 == 0) {
          break;
        }
      }
    }
    var attribute = this.inf.requires.array[0];
    var errors = permits.interactive(this.inf, true);
    // getPermitState@21257
    var unlockState = permits.getPermitState(this.inf);
    this.titleText = null;
    this.unlocksContainer = null;
    this.buttonBuy = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("permit-panel", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("permit-panel", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "title-text";
    new dynobj@10325()["id"] = "title-text";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.titleText = tmp.obj;
    // formatPermit@20772
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gscroll unlocks-container";
    new dynobj@10325()["id"] = "unlocks-container";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.unlocksContainer = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    while (this.unlocks.length > 0) {
      if (this.unlocks.length <= 0) {
        var u = null;
      }
      u = this.unlocks.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = u;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("permit-unlock", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // isUnlockSelected@21269
      // appendClasses@3805
      tmp.appendClasses(null, {selected: reg1.isUnlockSelected(u)});
      // closure capture
      <construct0>().0 = u;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@25782
      tmp.obj.onClick = (_: other) -> {
        // setUnlock@21275
        reg0.1.setUnlock(reg0.0);
      };
    }
    // isPermitBuyableType@21258
    if (permits.isPermitBuyableType(this.inf)) {
      if (unlockState == [unknown enum variant]) {
      }
      if (upkeep > 0) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unlock-money ggroup"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
        if (upkeep > 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "upkeep"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
        if (btInf != null) {
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = btInf.id;
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "button-buy"});
          this.buttonBuy = tmp.obj;
          // closure : onBuyClick@21277
          tmp.obj.onClick = reg1.onBuyClick;
          // closure : getBuyTooltip@21270
          tmp.obj.getTipContent = reg1.getBuyTooltip;
          // split@7
          // ftos@618
          // __alloc__@16
          // __add__@21
          // join@61
          // set_text@10293
          // split@7
          // formatPermit@20772
          // join@61
          // split@7
          // ftos@618
          // __alloc__@16
          // __add__@21
          // join@61
          tmp.obj.confirmText = btInf.props.confirmText.split("::name::").join(formatPermit(this.inf)).split("::cost::").join("" + __alloc__(ftos(cost, 0), 0));
        }
      }
    }
    // isPermitBuyableType@21258
    if (!permits.isPermitBuyableType(this.inf)) {
      if (unlockState != [unknown enum variant]) {
        if (attribute != null) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unlock-attr ggroup"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // get_attribute@1938
          // set_text@8414
        }
      }
    }
    // isPermitBuyableType@21258
    if (!permits.isPermitBuyableType(this.inf)) {
      if (btInf != null) {
        if (unlockState != [unknown enum variant]) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unlock-item ggroup"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = null;
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
          // set_text@10293
          // set_tipText@8648
          var __attrib = false;
          // initStyle@3802
          tmp.initStyle("enable", __attrib);
        }
      }
    }
    if (selectedItem != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unlocks-craft"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unlock-title"});
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "item-container"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "item-view-container"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = selectedItem;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-scene-viewer", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "item-desc-container"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = this.selectedUnlock.craft.craft;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("craft-recipe", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure : <none>@25783
      tmp.obj.forceDisplayPermit = this.<none>;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "item-desc-container desc"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh4"});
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
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // getDesc@6671
      // set_text@8414
    }
    if (this.selectedUnlock != null) {
    }
    if (null != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unlocks-attributes"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unlock-title"});
      // set_text@8414
      if (this.selectedUnlock.attr.image != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "image"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // load@14468
        // toTile@11786
        __attrib = load(this.selectedUnlock.attr.image).toTile();
        // set_src@18779
        set_src(tmp.obj, __attrib);
        // initStyle@3802
        tmp.initStyle("src", __attrib);
      }
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh4"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "desc"});
      if (this.selectedUnlock.attr.desc != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "content"});
        // set_text@8414
      }
    }
    if (this.selectedUnlock != null) {
    }
    if (null != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unlocks-custo"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unlock-title"});
      // set_text@8414
      // get@532
      // load@14468
      var p = load($Data.custo.byId.get(this.selectedUnlock.custo).prefab);
      // toPrefab@11790
      if (null == null) {
      } else {
        // closure : <none>@24344
      }
      // find@4788
      var npc = find(p.toPrefab().reloadedVersion(), prefab.$Npc, null.<none>, null, null);
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = npc;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("npc-scene-viewer", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
    if (this.buttonBuy != null) {
      if (errors.length == 0) {
      }
      // set_enable@8663
    }
  }

  function rebuild() {
    var sb = if (this.unlocksContainer != null) {
      this.unlocksContainer.scrollPosY;
    } else {
      null;
    };
    // rebuild@15473
    this.rebuild();
    // applyStyle@8359
    this.applyStyle(null);
    if (this.unlocksContainer != null) {
      // getScene@3101
      if (this.getScene() != null) {
        // set_scrollPosY@8302
      }
    }
  }

  function isUnlockSelected(_: other): Bool {
    if (this.selectedUnlock == null) {
      if (this.selectedUnlock == u) {
      }
      return false;
    }
    if (this.selectedUnlock != null) {
    }
    if (null != null) {
    }
    if (u.craft != null) {
    }
    if (null == null) {
      if (this.selectedUnlock != null) {
      }
      if (null != null) {
      }
      if (u.attr != null) {
      }
      if (null == null) {
      }
      return false;
    }
    return false;
  }

  function getBuyTooltip(): ui.comp.tip.TipContent {
    var tip = null;
    // getWindow@8358
    var errors = this.getWindow(ui.win.menu.$Permits).interactive(this.inf, null);
    while (errors.length > 0) {
      if (errors.length <= 0) {
        var e = null;
      }
      e = errors.array[0];
      0++;
      if (tip == null) {
        tip = new ui.comp.tip.TipContent@2222(null, null);
        // addClass@3794
        tip.dom.addClass("permit-unlock-errors-tip");
      }
      var text = new ui.comp.FmtText@1123(tip);
      // formatError@19029
      // set_text@8414
    }
    return tip;
  }

  function setPermit(_: other) {
    if (this.inf == p) {
      return;
    }
    this.selectedUnlock = null;
    this.inf = p;
    if (this.unlocksContainer != null) {
      // set_scrollPosY@8302
    }
    // rebuild@21268
    this.rebuild();
  }

  function setCraftUnlock(_: <none>) {
    while (this.unlocks.length > 0) {
      if (this.unlocks.length <= 0) {
        var u = null;
      }
      u = this.unlocks.array[0];
      0++;
      if (u.craft != null) {
      }
      if (null == craft) {
        // setUnlock@21275
        this.setUnlock(u);
        return;
      }
    }
  }

  function setAttrUnlock(_: <none>) {
    while (this.unlocks.length > 0) {
      if (this.unlocks.length <= 0) {
        var u = null;
      }
      u = this.unlocks.array[0];
      0++;
      if (u.attr != null) {
        if (u.attr.attr == attr) {
          // setUnlock@21275
          this.setUnlock(u);
          return;
        }
      }
    }
  }

  function setCustoUnlock(_: <none>) {
    while (this.unlocks.length > 0) {
      if (this.unlocks.length <= 0) {
        var u = null;
      }
      u = this.unlocks.array[0];
      0++;
      if (u.custo != null) {
        if (u.custo == custo) {
          // setUnlock@21275
          this.setUnlock(u);
          return;
        }
      }
    }
  }

  function setUnlock(_: other) {
    // isUnlockSelected@21269
    if (this.isUnlockSelected(u)) {
      return;
    }
    this.selectedUnlock = u;
    // rebuild@21268
    this.rebuild();
  }

  function setItemUnlock(_: <none>) {
    while (this.unlocks.length > 0) {
      if (this.unlocks.length <= 0) {
        var u = null;
      }
      u = this.unlocks.array[0];
      0++;
      if (u.craft != null) {
        // getKind@6667
        if (u.craft.item.getKind() == kind) {
          // setUnlock@21275
          this.setUnlock(u);
          return;
        }
      }
    }
  }

  function onBuyClick() {
    // getWindow@8358
    this.getWindow(ui.win.menu.$Permits).backgroundTile(this.inf.id);
  }
}

class ui.win.menu.PermitNode extends ui.comp.DynElement {
  var inf: other;
  var treeChildren: hl.types.ArrayObj;
  var treeParents: hl.types.ArrayObj;
  var depth: Int;
  var depthOrder: Int;
  var packedY: other;
  var st: other;
  var win: ui.win.menu.Permits;
  var nodeBorder: h2d.Flow;
  var item: ui.win.menu.PermitItem;
  static var ref: domkit.CompPermitNode;

  static function __constructor__(win: ui.win.menu.PermitNode, p: ui.win.menu.Permits, st: other, parent: other, _: h2d.Object) {
    this.depth = -1;
    // alloc_array@333
    // <none>@334
    this.treeParents = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.treeChildren = <none>(alloc_array([missing expr], 0));
    this.inf = p;
    this.st = st;
    this.win = win;
    // __constructor__@15474
    __constructor__(this, parent);
  }

  function init() {
    // init@15471
    this.init();
    this.nodeBorder = null;
    this.item = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("permit-node", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("permit-node", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "node-border";
    new dynobj@10325()["id"] = "node-border";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.nodeBorder = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = this.win;
    alloc_array([missing expr], 3)[1] = this.inf;
    alloc_array([missing expr], 3)[2] = this.st;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("permit-item", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), {id: "item"});
    this.item = tmp.obj;
  }
}

class ui.win.menu.PermitItem extends ui.comp.Element {
  var visibleRewards: Int;
  var inf: other;
  var lastClickTime: Float;
  var win: ui.win.menu.Permits;
  var header: h2d.Flow;
  var content: h2d.Flow;
  static var ref: domkit.CompPermitItem;

  dynamic function onClick() {
    var doubleClickTime = 0.2;
    var now = sys_time();
    // get_game@8357
    // openPermit@13730
    this.get_game().ui.openPermit(this.inf.id);
    this.lastClickTime = now;
  }

  static function __constructor__(win: ui.win.menu.PermitItem, data: ui.win.menu.Permits, state: other, p: other, _: h2d.Object) {
    if (this.onClick == null) {
      // closure : onClick@21284
      this.onClick = this.onClick;
    }
    this.visibleRewards = 8;
    this.win = win;
    this.inf = data;
    var isUnlockable = if (state == [unknown enum variant]) {
      true;
    } else {
      false;
    };
    var isUnlocked = if (state == [unknown enum variant]) {
      true;
    } else {
      false;
    };
    var isUnknown = if (state == [unknown enum variant]) {
      true;
    } else {
      false;
    };
    // __constructor__@8666
    __constructor__(reg7, p);
    var unlockStateIcon = null;
    var attribute = null;
    while (this.inf.requires.length > 0) {
      reg18++;
      if (this.inf.requires.length <= 0) {
      }
      // get_attribute@1938
      if (get_attribute(this.inf.requires.array[0]) != null) {
        // get_attribute@1938
        if (get_attribute(this.inf.requires.array[0]).props.flags && 1 << 0 == 0) {
          attribute = this.inf.requires.array[0];
          break;
        }
      }
    }
    if (isUnlocked) {
      unlockStateIcon = "PermitUnlocked";
    } else {
      if (attribute == null) {
        unlockStateIcon = if (isUnlockable) {
          "PermitUnlockable";
        } else {
          "PermitLocked";
        };
      }
    }
    var permitItem = if (data.group == 3) {
      if (data.requires.length <= 0) {
      }
      if (data.requires.array[0] != null) {
      }
      null;
    } else {
      null;
    };
    this.header = null;
    this.content = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("permit-item", reg7, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("permit-item", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "header";
    new dynobj@10325()["id"] = "header";
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.header = tmp1.obj;
    if (permitItem != null) {
      // alloc_array@333
      if (permitItem == null) {
      } else {
        // getCache@17608
      }
      alloc_array([missing expr], 1)[0] = getCache(permitItem);
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-icon", tmp1, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "ico"});
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("fmt-text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // formatPermit@20772
    // set_text@8414
    if (unlockStateIcon != null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = unlockStateIcon;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("icon", tmp1, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "unlock-icon"});
    }
    if (unlockStateIcon == null) {
      if (attribute != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("element", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "attr-level"});
        // get_attribute@1938
        // set_tipText@8648
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        var tmp4 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        if (attribute.level == null) {
        } else {
          // string@388
        }
        // __add__@21
        // set_text@8414
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "content";
    new dynobj@10325()["id"] = "content";
    // createNew@3842
    var tmp3 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.content = tmp3.obj;
    // getRewards@21283
    while (reg7.getRewards(true).length > 0) {
      if (reg7.getRewards(true).length <= 0) {
        var r = null;
      }
      r = reg7.getRewards(true).array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = r;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("permit-unlock", tmp3, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = r;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@25773
      tmp.obj.getTipContent = (_: other) -> {
        // getPermitRewardTip@21282
        return reg0.1.getPermitRewardTip(reg0.0);
      };
      // closure capture
      <construct0>().0 = r;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@25774
      tmp.obj.onClick = (_: other) -> {
        // onClickUnlock@21285
        reg0.1.onClickUnlock(reg0.0);
      };
    }
    // getRewards@21283
    if (reg7.getRewards(false).length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "more"});
      // closure : <none>@25775
      tmp.obj.getTipContent = this.<none>;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "PermitMore";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp1 = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
    if (isUnknown) {
      // alloc_array@333
      if ("Unknown" == null) {
      } else {
        // getCache@17608
      }
      alloc_array([missing expr], 1)[0] = getCache("Unknown");
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp1 = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "unknown-icon"});
    }
    if (isUnknown) {
      // removeChildren@8328
      this.header.removeChildren();
      // removeChildren@8328
      this.content.removeChildren();
    }
  }

  function getRemainsRewardsTip(): h2d.Flow {
    var flow = new h2d.Flow@1073(null);
    // create@3841
    flow.dom = create("flow", flow, null);
    // addClass@3794
    flow.dom.addClass("permit-rewards-list");
    // getRewards@21283
    while (this.getRewards(false).length > 0) {
      if (this.getRewards(false).length <= 0) {
        var r = null;
      }
      r = this.getRewards(false).array[0];
      0++;
      // getPermitRewardTip@21282
      // addChild@3103
      flow.addChild(this.getPermitRewardTip(r));
    }
    return flow;
  }

  function getPermitRewardTip(_: other): ui.win.menu.PermitUnlock {
    // getPermitState@21257
    var isUnknown = if (this.win.getPermitState(this.inf) == [unknown enum variant]) {
      true;
    } else {
      false;
    };
    if (isUnknown) {
      return null;
    }
    return new ui.win.menu.PermitUnlock@17250(r, null);
  }

  function getRewards(_: Bool): hl.types.ArrayObj {
    // buildUnlocks@21256
    var rewards = this.win.buildUnlocks(this.inf);
    if (visible) {
      // splice@69
    } else {
      // splice@69
    }
    return rewards;
  }

  function onClickUnlock(_: other) {
    // getWindow@8358
    var win = this.getWindow(ui.win.menu.$Permits);
    // selectPermit@21234
    if (!win.selectPermit(this.inf.id, null)) {
      return;
    }
    if (unlock.craft != null) {
      // setCraftUnlock@21272
      win.permitPanel.setCraftUnlock(unlock.craft.craft);
    } else {
      if (unlock.attr != null) {
        // setAttrUnlock@21273
        win.permitPanel.setAttrUnlock(unlock.attr.attr);
      } else {
        if (unlock.custo != null) {
          // setCustoUnlock@21274
          win.permitPanel.setCustoUnlock(unlock.custo);
        }
      }
    }
  }
}

class ui.win.menu.PermitUnlock extends ui.comp.Element {
  var showTip: Bool;
  var u: other;
  static var ref: domkit.CompPermitUnlock;

  dynamic function getTipContent(): h2d.Object {
    if (!this.showTip) {
      return null;
    }
    if (this.u.craft != null) {
      return new ui.comp.tip.CraftTip@13687(this.u.craft.craft, null, null);
    }
    if (this.u.attr != null) {
      // text@13708
      return ui.$BaseUI.current.text(this.u.attr.desc, null);
    }
    if (this.u.custo != null) {
      return new ui.comp.CustoButton@2274(Kind(this.u.custo), null);
    }
    return null;
  }

  static function __constructor__(u: ui.win.menu.PermitUnlock, parent: other, _: h2d.Object) {
    if (this.getTipContent == null) {
      // closure : getTipContent@25770
      this.getTipContent = this.getTipContent;
    }
    this.showTip = false;
    // __constructor__@8666
    __constructor__(this, parent);
    this.u = u;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("permit-unlock", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("permit-unlock", null);
    }
    if (u.craft != null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = u.craft.item;
      // <none>@334
      // alloc@626
      // createNew@3842
      var tmp1 = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
    if (u.attr != null) {
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = u.attr.attr;
      alloc_array([missing expr], 3)[1] = u.attr.value;
      // from@19646
      alloc_array([missing expr], 3)[2] = from([unknown enum variant]);
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp1 = createNew("attribute", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), null);
    }
    if (u.custo != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "permit-custo"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = Kind(u.custo);
      // <none>@334
      // alloc@626
      // createNew@3842
      var tmp2 = createNew("custo-button", tmp1, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      var tmp3 = createNew("fmt-text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
    if (u.plant != null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = new st.ItemPlant@11614([missing expr]);
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp1 = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
  }
}

static function <none>(_: other) {
  // selectTab@21255
  reg0.1.selectTab(reg0.0);
}

static function <none>(b: ui.win.menu.Permits, _: Bool) {
  ui.win.menu.$Permits.debugMode = reg1;
  // set_visible@3102
}

static function <none>(e: ui.win.menu.Permits, _: hxd.Event) {
  if (reg1.button == 0) {
    e.pushed = {x: reg1.relX, y: reg1.relY};
    e.moved = false;
  }
}

static function <none>(e: ui.win.menu.Permits, _: hxd.Event) {
  if (reg1.button == 0) {
    e.pushed = null;
    // onRelease@21251
    e.onRelease(reg1);
  }
}

static function <none>(e: hxd.Event) {
  e.propagate = true;
}

static function <none>(e: hxd.Event) {
  e.propagate = true;
}

static function <none>(_: other) {
  // selectPermit@21234
}

static function <none>(node: hl.types.ArrayObj, ref: ui.win.menu.PermitNode, _: ui.win.menu.PermitNode): Bool {
  if (ref == reg2) {
    return true;
  }
  if (ref.parent == null) {
    return false;
  }
  while (ref.treeParents.length > 0) {
    if (ref.treeParents.length <= 0) {
      var p = null;
    }
    p = ref.treeParents.array[0];
    0++;
    if (node.length <= 0) {
    }
    if (node.array[0](p.node, reg2)) {
      return true;
    }
  }
  return false;
}

static function <none>(node: hl.types.ArrayObj, depth: other, depthOrder: Int, _: Int) {
  if (depthOrder == depth.depth) {
    if (reg3 == depth.depthOrder) {
      return;
    }
  }
  if (node.length <= depth.depth) {
  }
  if (node.array[depth.depth] != null) {
    if (node.length <= depth.depth) {
    }
    if (node.array[depth.depth].length <= depth.depthOrder) {
    }
    if (node.array[depth.depth].array[depth.depthOrder] == depth) {
      if (node.length <= depth.depth) {
      }
      if (node.array[depth.depth].length <= depth.depthOrder) {
        // __expand@84
        node.array[depth.depth].__expand(depth.depthOrder);
      }
      node.array[depth.depth].array[depth.depthOrder] = null;
    }
  }
  depth.depth = depthOrder;
  depth.depthOrder = reg3;
  if (node.length <= depth.depth) {
  }
  if (node.array[depth.depth] == null) {
    // alloc_array@333
    // <none>@334
    if (node.length <= depth.depth) {
      // __expand@84
      node.__expand(depth.depth);
    }
    node.array[depth.depth] = <none>(alloc_array([missing expr], 0));
  }
  if (node.length <= depth.depth) {
  }
  if (node.array[depth.depth].length <= depth.depthOrder) {
    // __expand@84
    node.array[depth.depth].__expand(depth.depthOrder);
  }
  node.array[depth.depth].array[depth.depthOrder] = depth;
}

static function <none>(parent: other, node: ui.win.menu.PermitNode, depthOrder: ui.win.menu.PermitNode, _: Int): Int {
  var depth = if (node == null) {
    0;
  } else {
    node.depth + 1;
  };
  if (depth <= depthOrder.depth) {
  }
  if (depthOrder.depth == depth) {
    if (reg3 > depthOrder.depthOrder) {
      parent.0(depthOrder, depth, reg3);
    }
  }
  var o = reg3;
  while (depthOrder.treeChildren.length > 0) {
    if (depthOrder.treeChildren.length <= 0) {
      var c = null;
    }
    c = depthOrder.treeChildren.array[0];
    var i = 0;
    i++;
    if (parent.1.length <= 0) {
    }
    o = parent.1.array[0](depthOrder, c.node, o) + 1;
  }
  if (o - 1 > o) {
    return o - 1;
  }
  return o;
}

static function <none>(n: hl.types.ArrayObj, range: ui.win.menu.PermitNode, _: other): other {
  if (reg2 == null) {
    range = {max: range.depthOrder, min: range.depthOrder};
  } else {
    if (range.min > range.depthOrder) {
      range.min = range.depthOrder;
    }
    if (range.depthOrder > range.max) {
      range.max = range.depthOrder;
    }
  }
  while (range.treeChildren.length > 0) {
    if (range.treeChildren.length <= 0) {
      var c = null;
    }
    c = range.treeChildren.array[0];
    0++;
    if (n.length <= 0) {
    }
    range = n.array[0](c.node, range);
  }
  return range;
}

static function <none>(a: other, b: other): Int {
  return a.idx - b.idx;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(a: other, b: other): Int {
  return b.idx - a.idx;
}

static function <none>(node: other, neighbour: hl.types.ArrayObj) {
  // alloc_array@333
  // <none>@334
  var pos = <none>(alloc_array([missing expr], 0));
  // alloc_array@333
  // <none>@334
  var neg = <none>(alloc_array([missing expr], 0));
  while (neighbour.length > 0) {
    if (neighbour.length <= 0) {
      var n = null;
    }
    n = neighbour.array[0];
    0++;
    n.idx = n.node.depthOrder - node.depthOrder;
    if (n.idx > 0) {
      // push@64
    }
    if (0 > n.idx) {
      // push@64
    }
  }
  // closure : <none>@21302
  if ((a: other, b: other) -> {
    return a.idx - b.idx;
  } == null) {
  } else {
    // closure : <none>@21303
  }
  // sort@68
  pos.sort((a: other, b: other) -> {
    return a.idx - b.idx;
  }.<none>);
  // closure : <none>@21304
  if ((a: other, b: other) -> {
    return b.idx - a.idx;
  } == null) {
  } else {
    // closure : <none>@21303
  }
  // sort@68
  neg.sort((a: other, b: other) -> {
    return b.idx - a.idx;
  }.<none>);
  while (pos.length > 0) {
    if (pos.length <= 0) {
      n = null;
    }
    n = pos.array[0];
    var i = 0;
    i++;
    n.idx = i + 1;
  }
  while (neg.length > 0) {
    if (neg.length <= 0) {
      n = null;
    }
    n = neg.array[0];
    i = 0;
    i++;
    n.idx = -i - 1;
  }
}

static function <none>(inputNodes: hl.types.ArrayObj): hl.types.ArrayObj {
  // alloc_array@333
  // <none>@334
  var islands = <none>(alloc_array([missing expr], 0));
  var visited = new haxe.ds.ObjectMap@347();
  // alloc_array@333
  // <none>@334
  var stack = <none>(alloc_array([missing expr], 0));
  while (inputNodes.length > 0) {
    if (inputNodes.length <= 0) {
      var startNode = null;
    }
    startNode = inputNodes.array[0];
    0++;
    // alloc_array@333
    // <none>@334
    var island = <none>(alloc_array([missing expr], 0));
    // push@64
    while (stack.length > 0) {
      // pop@63
      var node = stack.pop();
      // get@2568
      if (visited.get(node) != null) {
        continue;
      }
      // set@2567
      visited.set(node, true);
      // push@64
      while (node.treeParents.length > 0) {
        if (node.treeParents.length <= 0) {
          var p = null;
        }
        p = node.treeParents.array[0];
        0++;
        // push@64
      }
      while (node.treeChildren.length > 0) {
        if (node.treeChildren.length <= 0) {
          p = null;
        }
        p = node.treeChildren.array[0];
        0++;
        // push@64
      }
    }
    if (island.length > 0) {
      // push@64
    }
  }
  return islands;
}

static function <none>(r: other): Float {
  return r.minY;
}

static function <none>(inputNodes: Function, _: hl.types.ArrayObj) {
  var islands = inputNodes(reg1);
  // alloc_array@333
  // <none>@334
  var islandRanges = <none>(alloc_array([missing expr], 0));
  while (islands.length > 0) {
    if (islands.length <= 0) {
    }
    reg10++;
    var i = 0;
    var island = islands.array[0];
    var minY = 999999;
    var maxY = -999999;
    while (island.length > 0) {
      if (island.length <= 0) {
        var node = null;
      }
      node = island.array[0];
      0++;
      if (node.inf.pos_y != null) {
        var y = node.inf.pos_y;
      }
      y = 0;
      if (minY > y) {
        minY = y;
      }
      if (minY > maxY) {
        maxY = minY;
      }
    }
    // push@64
  }
  // closure : <none>@21307
  while (true) {
    while (islandRanges.length - 1 > 0) {
      reg11++;
      if (islandRanges.length <= 0) {
      }
      if (islandRanges.length <= 0 + 1) {
      }
      if (islandRanges.length <= 0) {
      }
      if (islandRanges.length <= 0 + 1) {
      }
      if (islandRanges.length <= 0) {
        // __expand@84
        islandRanges.__expand(0);
      }
      islandRanges.array[0] = islandRanges.array[0 + 1];
      if (islandRanges.length <= 0 + 1) {
        // __expand@84
        islandRanges.__expand(0 + 1);
      }
      islandRanges.array[0 + 1] = islandRanges.array[0];
    }
  }
  var y0 = 0;
  while (islandRanges.length > 0) {
    if (islandRanges.length <= 0) {
      var r = null;
    }
    r = islandRanges.array[0];
    0++;
    if (reg9.length <= r.i) {
      island = null;
    }
    island = reg9.array[r.i];
    while (island.length > 0) {
      if (island.length <= 0) {
        node = null;
      }
      node = island.array[0];
      0++;
      if (node.inf.pos_y != null) {
      }
      node.packedY = y0 + 0 - r.minY;
    }
    y0 = y0 + r.maxY - r.minY + 1;
  }
}

static function <none>(ok: ui.win.menu.Permits, _: Bool) {
  // rebuild@21225
  ok.rebuild();
}

static function <none>(ok: ui.win.menu.Permits, _: Bool) {
  // rebuild@21225
  ok.rebuild();
}

static function <none>(o: ui.win.menu.Permits, v: Float) {
  o.scrollSpeed = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.win.menu.Permits, v: Int) {
  o.treeWidth = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.win.menu.Permits, v: Int) {
  o.treeHeight = v;
}

static function <none>(o: ui.win.menu.Permits, v: Float) {
  o.zoomMin = v;
}

static function <none>(o: ui.win.menu.Permits, v: Float) {
  o.zoomMax = v;
}

static function <none>(o: ui.win.menu.Permits, v: Float) {
  o.lineLength = v;
}

static function <none>(o: ui.win.menu.Permits, v: Int) {
  o.lineColorHover = v;
}

static function <none>(o: ui.win.menu.Permits, v: Float) {
  o.glowLengthHover = v;
}

static function <none>(o: ui.win.menu.Permits, v: Float) {
  o.glowAlphaHover = v;
}

static function <none>(o: ui.win.menu.Permits, v: Float) {
  o.glowGainHover = v;
}

static function <none>(o: ui.win.menu.Permits, v: Int) {
  o.lineColorSelect = v;
}

static function <none>(o: ui.win.menu.Permits, v: Float) {
  o.glowGainSelect = v;
}

static function <none>(o: ui.win.menu.Permits, v: Float) {
  o.glowLengthSelect = v;
}

static function <none>(o: ui.win.menu.Permits, v: Float) {
  o.glowAlphaSelect = v;
}

static function <none>(o: ui.win.menu.Permits, v: Int) {
  o.lineColorUnselect = v;
}

static function <none>(o: ui.win.menu.Permits, v: Float) {
  o.glowAlphaUnselect = v;
}

static function <none>(o: ui.win.menu.Permits, v: Float) {
  o.glowLengthUnselect = v;
}

static function <none>(o: ui.win.menu.Permits, v: Float) {
  o.glowGainUnselect = v;
}

static function <none>(o: ui.win.menu.Permits, v: Float) {
  if (v != o.nodeMarginX) {
    o.nodeMarginX = v;
    o.needRebuild = true;
  }
}

static function <none>(o: ui.win.menu.Permits, v: Float) {
  if (v != o.nodeMarginY) {
    o.nodeMarginY = v;
    o.needRebuild = true;
  }
}

static function <none>(_: other): h2d.Object {
  // getPermitRewardTip@21282
  return reg0.1.getPermitRewardTip(reg0.0);
}

static function <none>(_: other) {
  // onClickUnlock@21285
  reg0.1.onClickUnlock(reg0.0);
}

static function <none>(_: ui.win.menu.PermitItem): h2d.Object {
  // getRemainsRewardsTip@21281
  return reg0.getRemainsRewardsTip();
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.PermitItem {
  return new ui.win.menu.PermitItem@13488(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.PermitNode {
  return new ui.win.menu.PermitNode@13487(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  // setUnlock@21275
  reg0.1.setUnlock(reg0.0);
}

static function <none>(k: ui.win.menu.PermitPanel, _: <none>): Bool {
  if (reg1 == k.inf.id) {
  }
  return false;
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.PermitPanel {
  return new ui.win.menu.PermitPanel@13485(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.win.menu.PermitPanel, v: Float) {
  o.tabWidth = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.win.menu.PermitPanel, v: Int) {
  o.visibleTabs = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.PermitUnlock {
  return new ui.win.menu.PermitUnlock@17250(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

