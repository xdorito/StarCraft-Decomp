// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.b.$SelectDeployBuilding extends hl.Class {
  var ref: domkit.CompSelectDeployBuilding;

  dynamic function __constructor__() {
    if (this.onSelect == null) {
      // closure : onSelect@26769
      this.onSelect = this.onSelect;
    }
    // __constructor__@10257
    __constructor__(this);
    // addClass@3794
    this.dom.addClass("select-window");
    // set_enableClose@10232
    // set_enableModal@10234
  }
}

class ui.win.b.$SelectDeployTip extends hl.Class {
  var ref: domkit.CompSelectDeployTip;

  dynamic function __constructor__(parent: other, _: h2d.Object) {
    if (inf.b.id == null) {
    } else {
      // getCache@17608
    }
    // __constructor__@19836
    __constructor__(this, getCache(inf.b.id), parent);
    var craft = inf.c;
    // get_game@8357
    // getLocalBase@6910
    var base = this.get_game().me.getLocalBase();
    var cost = this.item.<field9>("BuildPointsCost", null, null);
    // get@532
    var unit = $Data.attribute.byId.get("BuildPointsCost").unit;
    this.footprint = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("select-deploy-tip", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("select-deploy-tip", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "footprint";
    new dynobj@10325()["id"] = "footprint";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.footprint = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "value"});
    // ftos@618
    // __alloc__@16
    // __add__@21
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unit"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist craft"});
    while (craft.inputs.length > 0) {
      reg41++;
      if (craft.inputs.length <= 0) {
        var i = null;
      }
      i = craft.inputs.array[0];
      if (i.item == null) {
      }
      // getCache@17608
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = getCache(i.item);
      if (i.item == null) {
      }
      // getCache@17608
      // getCount@26774
      alloc_array([missing expr], 2)[1] = this.getCount(getCache(i.item));
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      var __attrib = i.qty;
      // set_max@15891
      // initStyle@3802
      tmp.initStyle("max", __attrib);
      // set_maxIsRequired@15892
    }
    if (base != null) {
    }
    var maxPoints = if (base != null) {
      var dCost = this.item.<field9>("DecoPointsCost", null, null);
      cost = dCost;
      // get@532
      unit = $Data.attribute.byId.get("DecoPointsCost").unit;
      // getAttribute@17130
      var basePoints = base.getAttribute("DecoPointsCost");
      // getAttribute@17130
      base.getAttribute("MaxDecoPoints");
    } else {
      // getAttribute@17130
      basePoints = base.getAttribute("BuildPointsCost");
      // getMaxBuildPoints@17169
      base.getMaxBuildPoints(null);
    };
    // addClass@3794
    this.footprint.dom.addClass("error");
  }
}

class ui.win.b.SelectDeployBuilding extends ui.Window {
  var base: ent.SpaceBase;
  var corpoCb: ui.comp.Checkbox;
  static var ref: domkit.CompSelectDeployBuilding;

  dynamic function onSelect(opts: st.ItemBase, _: other) {}

  static function __constructor__(_: ui.win.b.SelectDeployBuilding) {
    if (this.onSelect == null) {
      // closure : onSelect@26769
      this.onSelect = this.onSelect;
    }
    // __constructor__@10257
    __constructor__(this);
    // addClass@3794
    this.dom.addClass("select-window");
    // set_enableClose@10232
    // set_enableModal@10234
  }

  function getOptions(): other {
    if (this.corpoCb != null) {
    }
    return {forCorpo: null};
  }

  function canDeployForCorpo(): Bool {
    // get_game@8357
    if (this.get_game().me.nameRef.corpo != null) {
      // get_game@8357
      // get_game@8357
      // hasRight@6717
      if (hasRight(this.get_game().me.nameRef.corpo, this.get_game().me, "CorpoCanManageBases", null, null)) {
      }
    }
    if (this.base == null) {
    }
    return false;
  }

  function init() {
    // get_game@8357
    // getLocalBase@6910
    this.base = reg1.get_game().me.getLocalBase();
    // init@10236
    reg1.init();
    // get_game@8357
    // closure : <none>@26771
    // getKnownCrafts@11378
    var knownBuildings = reg1.get_game().me.progress.getKnownCrafts((c: other) -> {
      if (c.outputs.length <= 0) {
      }
      // isItemOfType@20588
      return isItemOfType(c.outputs.array[0].item, "BaseBuilding");
    }, null);
    // alloc_array@333
    // <none>@334
    while (knownBuildings.length > 0) {
      if (knownBuildings.length <= 0) {
        var c = null;
      }
      c = knownBuildings.array[0];
      0++;
      if (c.outputs.length <= 0) {
      }
      // get_item@1800
      // push@64
    }
    var buildings = <none>(alloc_array([missing expr], 0));
    if (this.base != null) {
      if (this.base.buildings == null) {
      }
      while (this.base.buildings.array.length > 0) {
        reg15++;
        if (this.base.buildings.array.length <= 0) {
          var b = null;
        }
        b = this.base.buildings.array.array[0];
        if (b != null) {
          // hasTag@5654
          if (b.hasTag("UniqueBuilding")) {
            while (buildings.length > 0) {
              reg16--;
              if (buildings.length <= reg16) {
              }
              if (buildings.array[reg16].b.id == b.inf.id) {
                // remove@74
              }
            }
          }
        }
      }
      // get_owner@17122
      if (this.base.get_owner().singlePlayer != null) {
        while (buildings.length > 0) {
          reg15--;
          if (buildings.length <= reg15) {
          }
          if (buildings.array[reg15].b.props != null) {
          }
          if (null != null) {
          }
          if (null != null) {
            if (null && 1 << 14 != 0) {
            }
          }
          if (null) {
            // remove@74
          }
        }
      } else {
        // get_owner@17122
        if (this.base.get_owner().ownedBases == null) {
        }
        while (this.base.get_owner().ownedBases.array.length > 0) {
          reg15++;
          if (this.base.get_owner().ownedBases.array.length <= 0) {
            var csb = null;
          }
          csb = this.base.get_owner().ownedBases.array.array[0];
          if (csb.buildings == null) {
          }
          while (csb.buildings.array.length > 0) {
            reg16++;
            if (csb.buildings.array.length <= 0) {
              b = null;
            }
            b = csb.buildings.array.array[0];
            if (b != null) {
              if (b.configFlags && 1 << 15 != 0) {
                while (buildings.length > 0) {
                  reg34--;
                  if (buildings.length <= reg34) {
                  }
                  if (buildings.array[reg34].b.id == b.inf.id) {
                    // remove@74
                  }
                }
              }
            }
          }
        }
      }
    } else {
      while (buildings.length > 0) {
        reg15--;
        if (buildings.length <= reg15) {
        }
        if (buildings.array[reg15].c.outputs.length <= 0) {
        }
        if (buildings.array[reg15].c.outputs.array[0].item == null) {
        }
        // getCache@17608
        // hasTag@6651
        if (!getCache(buildings.array[reg15].c.outputs.array[0].item).hasTag("MainBaseBuilding")) {
          // remove@74
        }
      }
    }
    var numCols = 3;
    var emptySlots = numCols + numCols - buildings.length % numCols % numCols;
    this.corpoCb = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("select-deploy-building", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("select-deploy-building", null);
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
    if (this.base != null) {
    }
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "buildings"});
    while (buildings.length > 0) {
      if (buildings.length <= 0) {
        var inf = null;
      }
      inf = buildings.array[0];
      var i = 0;
      i++;
      // get_game@8357
      if (inf.b.id == null) {
      }
      // getCache@17608
      // getDeployedXP@11338
      var xp = reg1.get_game().me.progress.getDeployedXP(getCache(inf.b.id));
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (i % numCols == 0) {
      }
      // appendClasses@3805
      tmp.appendClasses(null, {b: true, next: false});
      // isEnable@26766
      var __attrib = reg1.isEnable(inf.c);
      // initStyle@3802
      tmp.initStyle("enable", __attrib);
      // closure capture
      <construct0>().0 = inf;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@26772
      tmp.obj.onClick = (_: other) -> {
        if (reg0.0.b.id == null) {
        } else {
          // getCache@17608
        }
        // getOptions@26763
        reg0.1.onSelect(getCache(reg0.0.b.id), reg0.1.getOptions());
      };
      // closure capture
      <construct0>().0 = inf;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@26773
      tmp.obj.onRightClick = (_: other) -> {
        // get_game@8357
        if (reg0.0.b.id == null) {
        } else {
          // getCache@17608
        }
        // openEncyclopedia@13723
      };
      // closure capture
      <construct0>().0 = inf;
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@26777
      tmp.obj.getTipContent = (_: other) -> {
        // getTip@26768
        return reg0.1.getTip(reg0.0);
      };
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // getIcon@26767
      __attrib = reg1.getIcon(inf.b);
      // set_src@18779
      set_src(tmp.obj, __attrib);
      // initStyle@3802
      tmp.initStyle("src", __attrib);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "border"});
      if (xp > 0) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "xp"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // set_text@8414
      }
    }
    while (emptySlots > 0) {
      i = 0;
      i++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (i + reg23.length % numCols == 0) {
      }
      // appendClasses@3805
      tmp.appendClasses(null, {b: true, empty: true, next: false});
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "options"});
    // canDeployForCorpo@26764
    if (reg1.canDeployForCorpo()) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = $Texts.ui_deploy_for_corpo;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("checkbox", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "corpo-cb"});
      this.corpoCb = tmp.obj;
    }
  }

  function isEnable(_: other): Bool {
    // get_game@8357
    // checkCraft@20638
    var enable = if (checkCraft(this.get_game().me, c.id, null, null) == null) {
      true;
    } else {
      false;
    };
    // get_game@8357
    // storageBypass@20237
    if (storageBypass(this.get_game().me)) {
      enable = true;
    }
    if (c.outputs.length <= 0) {
    }
    var b = if (c.outputs.array[0].item == null) {
      null;
    } else {
      // getCache@17608
      getCache(c.outputs.array[0].item);
    };
    // hasTag@6651
    if (!b.hasTag("MainBaseBuilding")) {
      // get_game@8357
      // getLocalBase@6910
      if (this.get_game().me.getLocalBase() == null) {
        enable = false;
      }
    }
    return enable;
  }

  function getIcon(_: other): h2d.Tile {
    var img = if (b.props.building != null) {
      b.props.building.image;
    } else {
      null;
    };
    if (img != null) {
      // getTile@13707
      return ui.$BaseUI.current.getTile(img);
    }
    // loadCache@11798
    // toTile@7803
    return get_loader().loadCache("ui/icons/BuildingCantBuild.png", hxd.res.$Image).toTile();
  }

  function getTip(_: other): ui.win.b.SelectDeployTip {
    var tip = new ui.win.b.SelectDeployTip@18789(inf, null);
    // addAction@15400
    tip.addAction([unknown enum variant], $Texts.encyclopedia_link_to_encyclopedia, null);
    return tip;
  }
}

class ui.win.b.SelectDeployTip extends ui.comp.tip.ItemTip {
  var footprint: h2d.Flow;
  static var ref: domkit.CompSelectDeployTip;

  static function __constructor__(inf: ui.win.b.SelectDeployTip, parent: other, _: h2d.Object) {
    if (inf.b.id == null) {
    } else {
      // getCache@17608
    }
    // __constructor__@19836
    __constructor__(this, getCache(inf.b.id), parent);
    var craft = inf.c;
    // get_game@8357
    // getLocalBase@6910
    var base = this.get_game().me.getLocalBase();
    var cost = this.item.<field9>("BuildPointsCost", null, null);
    // get@532
    var unit = $Data.attribute.byId.get("BuildPointsCost").unit;
    this.footprint = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("select-deploy-tip", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("select-deploy-tip", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "footprint";
    new dynobj@10325()["id"] = "footprint";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.footprint = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "value"});
    // ftos@618
    // __alloc__@16
    // __add__@21
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unit"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist craft"});
    while (craft.inputs.length > 0) {
      reg41++;
      if (craft.inputs.length <= 0) {
        var i = null;
      }
      i = craft.inputs.array[0];
      if (i.item == null) {
      }
      // getCache@17608
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = getCache(i.item);
      if (i.item == null) {
      }
      // getCache@17608
      // getCount@26774
      alloc_array([missing expr], 2)[1] = this.getCount(getCache(i.item));
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      var __attrib = i.qty;
      // set_max@15891
      // initStyle@3802
      tmp.initStyle("max", __attrib);
      // set_maxIsRequired@15892
    }
    if (base != null) {
    }
    var maxPoints = if (base != null) {
      var dCost = this.item.<field9>("DecoPointsCost", null, null);
      cost = dCost;
      // get@532
      unit = $Data.attribute.byId.get("DecoPointsCost").unit;
      // getAttribute@17130
      var basePoints = base.getAttribute("DecoPointsCost");
      // getAttribute@17130
      base.getAttribute("MaxDecoPoints");
    } else {
      // getAttribute@17130
      basePoints = base.getAttribute("BuildPointsCost");
      // getMaxBuildPoints@17169
      base.getMaxBuildPoints(null);
    };
    // addClass@3794
    this.footprint.dom.addClass("error");
  }

  function getCount(_: st.ItemBase): Int {
    // get_game@8357
    // consumableCount@7141
    return this.get_game().me.storage.consumableCount(it);
  }
}

static function <none>(c: other): Bool {
  if (c.outputs.length <= 0) {
  }
  // isItemOfType@20588
  return isItemOfType(c.outputs.array[0].item, "BaseBuilding");
}

static function <none>(_: other) {
  if (reg0.0.b.id == null) {
  } else {
    // getCache@17608
  }
  // getOptions@26763
  reg0.1.onSelect(getCache(reg0.0.b.id), reg0.1.getOptions());
}

static function <none>(_: other) {
  // get_game@8357
  if (reg0.0.b.id == null) {
  } else {
    // getCache@17608
  }
  // openEncyclopedia@13723
}

static function <none>(_: other): ui.win.b.SelectDeployTip {
  // getTip@26768
  return reg0.1.getTip(reg0.0);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.SelectDeployTip {
  return new ui.win.b.SelectDeployTip@18789(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

