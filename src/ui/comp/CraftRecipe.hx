// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$CraftRecipe extends hl.Class {
  var ref: domkit.CompCraftRecipe;

  dynamic function __constructor__(storage: <none>, forOutput: other, parent: st.ItemBase, _: h2d.Object) {
    if (this.onClickItem == null) {
      // closure : onClickItem@21442
      this.onClickItem = this.onClickItem;
    }
    if (this.canClick == null) {
      // closure : canClick@21444
      this.canClick = this.canClick;
    }
    if (this.knownCraft == null) {
      // closure : knownCraft@21445
      this.knownCraft = this.knownCraft;
    }
    if (this.forceDisplayPermit == null) {
      // closure : forceDisplayPermit@21446
      this.forceDisplayPermit = this.forceDisplayPermit;
    }
    this.navigate = true;
    // __constructor__@8366
    __constructor__(reg8, parent);
    if (storage == null) {
      // get_game@8357
      if (reg8.get_game().me.storage == null) {
      } else {
        if (reg8.get_game().me.storage. == null) {
          reg8.get_game().me.storage. = reg8.get_game().me.storage;
        }
      }
      storage = reg8.get_game().me.storage;
    }
    // get@532
    var inf = $Data.craft.byId.get(kind);
    if (forOutput == null) {
      if (inf.outputs.length <= 0) {
      }
      if (inf.outputs.array[0].item == null) {
      } else {
        // getCache@17608
      }
      forOutput = getCache(inf.outputs.array[0].item);
    }
    // alloc_array@333
    // <none>@334
    var outputs = <none>(alloc_array([missing expr], 0));
    while (inf.outputs.length > 0) {
      reg24++;
      if (inf.outputs.length <= 0) {
        var o = null;
      }
      o = inf.outputs.array[0];
      if (o.item == null) {
      }
      // getCache@17608
      if (o.qty != null) {
      }
      if ({item: getCache(o.item), qty: 1}.item.inf(forOutput)) {
        // unshift@71
        outputs.unshift({item: getCache(o.item), qty: 1});
      }
      // push@64
    }
    // closure capture
    <construct0>().0 = storage;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@21448
    var countIngredient = (it: other, _: st.ItemBase) -> {
      // isType@6650
      if (reg1.isType("Fluid")) {
        // get_game@8357
        // getLocalBase@6910
        var sb = it.1.get_game().me.getLocalBase();
        if (sb != null) {
          // getKind@6667
          // getAvailableFluidQuantity@17183
        }
        if (null != null) {
          return null;
        }
        return 0;
      }
      return it.0.consumableCount(reg1);
    };
    // alloc_array@333
    // <none>@334
    while (inf.inputs.length > 0) {
      reg24++;
      if (inf.inputs.length <= 0) {
        var i = null;
      }
      i = inf.inputs.array[0];
      if (i.item == null) {
        var it = null;
      }
      // getCache@17608
      it = getCache(i.item);
      // push@64
    }
    var ingredients = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.items = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("craft-recipe", reg8, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("craft-recipe", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh4 title"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("fmt-text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "info"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("flow", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "outputs"});
    while (outputs.length > 0) {
      if (outputs.length <= 0) {
        o = null;
      }
      o = outputs.array[0];
      i = 0;
      i++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp4, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (i == 0) {
      }
      // appendClasses@3805
      tmp.appendClasses(null, {first: false, out: true});
      // closure capture
      <construct0>().0 = o.item;
      // closure capture
      <construct0>().1 = reg8;
      // closure : <none>@21449
      tmp.obj.getTipContent = (_: other) -> {
        // getTipContent@21441
        return reg0.1.getTipContent(reg0.0);
      };
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = o;
      // closure : <none>@21450
      tmp.obj.onClick = (_: other) -> {
        // getKind@6667
        reg0.0.onClickItem(reg0.1.item.getKind());
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = o.item;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp2 = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp3 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "qty"});
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
    }
    // get_where@1743
    if (get_where(inf) != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "where"});
      // get_where@1743
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    while (ingredients.length > 0) {
      if (ingredients.length <= 0) {
        it = null;
      }
      it = ingredients.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = it.item;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-view", tmp5, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "items"});
      // push@64
      var __attrib = it.count;
      // set_count@15889
      // initStyle@3802
      tmp.initStyle("count", __attrib);
      var __attrib1 = it.required;
      // set_max@15891
      // initStyle@3802
      tmp.initStyle("max", __attrib1);
      // set_maxIsRequired@15892
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = it;
      // closure : <none>@21451
      tmp.obj.onClick = (_: other) -> {
        reg0.0.onClickItem(reg0.1.kind);
      };
      // closure capture
      <construct0>().0 = it.item;
      // closure capture
      <construct0>().1 = reg8;
      // closure : <none>@21452
      tmp.obj.getTipContent = (_: other) -> {
        // getTipContent@21441
        return reg0.1.getTipContent(reg0.0);
      };
    }
    // get_where@1743
    if (get_where(inf) != null) {
      // get_where@1743
      // split@7
      // pop@63
      // toLowerCase@1
      // addClass@3794
      this.dom.addClass(get_where(inf).id.split("_").pop().toLowerCase());
    }
    // closure capture
    <construct0>().0 = countIngredient;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@21453
    // registerBind@8360
    reg8.registerBind((_: other) -> {
      while (reg0.1.items.length > 0) {
        if (reg0.1.items.length <= 0) {
          var item = null;
        }
        item = reg0.1.items.array[0];
        0++;
        var cnt = reg0.0(item.it);
        if (item.count != null) {
        }
        if (item.count != cnt) {
          // set_count@15889
        }
        // getKind@6667
        // toggleClass@3797
        item.dom.toggleClass("clickable", reg0.1.canClick(item.it.getKind()));
      }
    });
  }
}

class ui.comp.CraftRecipe extends ui.comp.BaseElement {
  var navigate: Bool;
  var items: hl.types.ArrayObj;
  static var ref: domkit.CompCraftRecipe;

  dynamic function forceDisplayPermit(_: <none>): Bool {
    return false;
  }

  dynamic function onClickItem(_: <none>) {
    if (!this.navigate) {
      return;
    }
    // get_game@8357
    if (kind == null) {
    } else {
      // getCache@17608
    }
    // openEncyclopedia@13723
    if (this.get_game().ui.openEncyclopedia(getCache(kind))) {
      return;
    }
    // getPermitItemUnlock@21443
    var p = this.getPermitItemUnlock(kind);
    if (p != null) {
      // get_game@8357
      if (null == null) {
      } else {
        // closure : <none>@21454
      }
      // getWindow@13701
      var win = this.get_game().ui.getWindow(ui.win.menu.$Permits, null.<none>);
      if (win != null) {
        // selectPermit@21234
        if (!win.selectPermit(p.id, true)) {
          return;
        }
        // focusPermit@21235
        win.focusPermit(p, null);
        // setItemUnlock@21276
        win.permitPanel.setItemUnlock(kind);
      }
    }
  }

  dynamic function knownCraft(_: <none>): Bool {
    if (this.navigate) {
      // get_game@8357
      // isKnownCraft@11381
    }
    if (this.get_game().me.progress.isKnownCraft(kind, null)) {
    }
    return false;
  }

  dynamic function canClick(_: <none>): Bool {
    // getRecipe@20637
    var r = getRecipe(kind, null, null);
    if (r != null) {
      if (this.knownCraft(r.id)) {
        return true;
      }
    }
    if (this.navigate) {
      // getPermitItemUnlock@21443
      if (this.getPermitItemUnlock(kind) != null) {
        return true;
      }
    }
    return false;
  }

  static function __constructor__(kind: ui.comp.CraftRecipe, storage: <none>, forOutput: other, parent: st.ItemBase, _: h2d.Object) {
    if (this.onClickItem == null) {
      // closure : onClickItem@21442
      this.onClickItem = this.onClickItem;
    }
    if (this.canClick == null) {
      // closure : canClick@21444
      this.canClick = this.canClick;
    }
    if (this.knownCraft == null) {
      // closure : knownCraft@21445
      this.knownCraft = this.knownCraft;
    }
    if (this.forceDisplayPermit == null) {
      // closure : forceDisplayPermit@21446
      this.forceDisplayPermit = this.forceDisplayPermit;
    }
    this.navigate = true;
    // __constructor__@8366
    __constructor__(reg8, parent);
    if (storage == null) {
      // get_game@8357
      if (reg8.get_game().me.storage == null) {
      } else {
        if (reg8.get_game().me.storage. == null) {
          reg8.get_game().me.storage. = reg8.get_game().me.storage;
        }
      }
      storage = reg8.get_game().me.storage;
    }
    // get@532
    var inf = $Data.craft.byId.get(kind);
    if (forOutput == null) {
      if (inf.outputs.length <= 0) {
      }
      if (inf.outputs.array[0].item == null) {
      } else {
        // getCache@17608
      }
      forOutput = getCache(inf.outputs.array[0].item);
    }
    // alloc_array@333
    // <none>@334
    var outputs = <none>(alloc_array([missing expr], 0));
    while (inf.outputs.length > 0) {
      reg24++;
      if (inf.outputs.length <= 0) {
        var o = null;
      }
      o = inf.outputs.array[0];
      if (o.item == null) {
      }
      // getCache@17608
      if (o.qty != null) {
      }
      if ({item: getCache(o.item), qty: 1}.item.inf(forOutput)) {
        // unshift@71
        outputs.unshift({item: getCache(o.item), qty: 1});
      }
      // push@64
    }
    // closure capture
    <construct0>().0 = storage;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@21448
    var countIngredient = (it: other, _: st.ItemBase) -> {
      // isType@6650
      if (reg1.isType("Fluid")) {
        // get_game@8357
        // getLocalBase@6910
        var sb = it.1.get_game().me.getLocalBase();
        if (sb != null) {
          // getKind@6667
          // getAvailableFluidQuantity@17183
        }
        if (null != null) {
          return null;
        }
        return 0;
      }
      return it.0.consumableCount(reg1);
    };
    // alloc_array@333
    // <none>@334
    while (inf.inputs.length > 0) {
      reg24++;
      if (inf.inputs.length <= 0) {
        var i = null;
      }
      i = inf.inputs.array[0];
      if (i.item == null) {
        var it = null;
      }
      // getCache@17608
      it = getCache(i.item);
      // push@64
    }
    var ingredients = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.items = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("craft-recipe", reg8, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("craft-recipe", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh4 title"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("fmt-text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "info"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("flow", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "outputs"});
    while (outputs.length > 0) {
      if (outputs.length <= 0) {
        o = null;
      }
      o = outputs.array[0];
      i = 0;
      i++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp4, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (i == 0) {
      }
      // appendClasses@3805
      tmp.appendClasses(null, {first: false, out: true});
      // closure capture
      <construct0>().0 = o.item;
      // closure capture
      <construct0>().1 = reg8;
      // closure : <none>@21449
      tmp.obj.getTipContent = (_: other) -> {
        // getTipContent@21441
        return reg0.1.getTipContent(reg0.0);
      };
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = o;
      // closure : <none>@21450
      tmp.obj.onClick = (_: other) -> {
        // getKind@6667
        reg0.0.onClickItem(reg0.1.item.getKind());
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = o.item;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp2 = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp3 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "qty"});
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
    }
    // get_where@1743
    if (get_where(inf) != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "where"});
      // get_where@1743
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    while (ingredients.length > 0) {
      if (ingredients.length <= 0) {
        it = null;
      }
      it = ingredients.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = it.item;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-view", tmp5, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "items"});
      // push@64
      var __attrib = it.count;
      // set_count@15889
      // initStyle@3802
      tmp.initStyle("count", __attrib);
      var __attrib1 = it.required;
      // set_max@15891
      // initStyle@3802
      tmp.initStyle("max", __attrib1);
      // set_maxIsRequired@15892
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = it;
      // closure : <none>@21451
      tmp.obj.onClick = (_: other) -> {
        reg0.0.onClickItem(reg0.1.kind);
      };
      // closure capture
      <construct0>().0 = it.item;
      // closure capture
      <construct0>().1 = reg8;
      // closure : <none>@21452
      tmp.obj.getTipContent = (_: other) -> {
        // getTipContent@21441
        return reg0.1.getTipContent(reg0.0);
      };
    }
    // get_where@1743
    if (get_where(inf) != null) {
      // get_where@1743
      // split@7
      // pop@63
      // toLowerCase@1
      // addClass@3794
      this.dom.addClass(get_where(inf).id.split("_").pop().toLowerCase());
    }
    // closure capture
    <construct0>().0 = countIngredient;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@21453
    // registerBind@8360
    reg8.registerBind((_: other) -> {
      while (reg0.1.items.length > 0) {
        if (reg0.1.items.length <= 0) {
          var item = null;
        }
        item = reg0.1.items.array[0];
        0++;
        var cnt = reg0.0(item.it);
        if (item.count != null) {
        }
        if (item.count != cnt) {
          // set_count@15889
        }
        // getKind@6667
        // toggleClass@3797
        item.dom.toggleClass("clickable", reg0.1.canClick(item.it.getKind()));
      }
    });
  }

  function getTipContent(_: st.ItemBase): h2d.Object {
    // getKind@6667
    var kind = item.getKind();
    // isItemKnown@15830
    var isKnown = isItemKnown(item);
    // getPermitItemUnlock@21443
    var permit = this.getPermitItemUnlock(kind);
    if (!isKnown) {
    }
    if (permit != null) {
      if (this.forceDisplayPermit(permit.id)) {
        var tip = new ui.comp.tip.ItemTip@12389(item, null);
        if (this.navigate) {
          if (isKnown) {
            // addAction@15400
            tip.addAction([unknown enum variant], $Texts.encyclopedia_link_to_encyclopedia, null);
          } else {
            // addAction@15400
            tip.addAction([unknown enum variant], $Texts.encyclopedia_goto_permit, null);
          }
        }
        return tip;
      }
    }
    if (permit != null) {
      switch (permit.group) {
        default:
          // formatPermit@20772
          var text = $Texts.encyclopedia_link_to_permit({permit: formatPermit(permit)});
        case 3:
          var req = if (permit.requires.length <= 0) {
            null;
          } else {
            permit.requires.array[0];
          };
          text = $Texts.encyclopedia_science_req({item: req.item});
        case 4:
          req = if (permit.requires.length <= 0) {
            null;
          } else {
            permit.requires.array[0];
          };
          // get_attribute@1938
          text = $Texts.encyclopedia_level_req({lv: req.level, name: get_attribute(req).name});
      }
      if (this.navigate) {
      }
      var click = if (permit.group == 1) {
        true;
      } else {
        false;
      };
      if (click) {
      }
      if (click) {
      }
      return new ui.comp.tip.TitleTip@2945([unknown enum variant], reg26, null);
    }
    return null;
  }

  function getPermitItemUnlock(_: <none>): other {
    // getAllPermits@16554
    while (getAllPermits(null).length > 0) {
      if (getAllPermits(null).length <= 0) {
        var p = null;
      }
      p = getAllPermits(null).array[0];
      0++;
      if (p.unlocks.item != null) {
        while (p.unlocks.item.length > 0) {
          reg6++;
          if (p.unlocks.item.length <= 0) {
            var i = null;
          }
          i = p.unlocks.item.array[0];
          if (i.item == itemkind) {
            return p;
          }
        }
      }
      if (p.unlocks.craft != null) {
        while (p.unlocks.craft.length > 0) {
          reg6++;
          if (p.unlocks.craft.length <= 0) {
            var c = null;
          }
          c = p.unlocks.craft.array[0];
          // get_craft@1957
          if (get_craft(c).outputs.length <= 0) {
          }
          if (get_craft(c).outputs.array[0].item == itemkind) {
            return p;
          }
        }
      }
    }
    return null;
  }
}

static function <none>(it: other, _: st.ItemBase): Int {
  // isType@6650
  if (reg1.isType("Fluid")) {
    // get_game@8357
    // getLocalBase@6910
    var sb = it.1.get_game().me.getLocalBase();
    if (sb != null) {
      // getKind@6667
      // getAvailableFluidQuantity@17183
    }
    if (null != null) {
      return null;
    }
    return 0;
  }
  return it.0.consumableCount(reg1);
}

static function <none>(_: other): h2d.Object {
  // getTipContent@21441
  return reg0.1.getTipContent(reg0.0);
}

static function <none>(_: other) {
  // getKind@6667
  reg0.0.onClickItem(reg0.1.item.getKind());
}

static function <none>(_: other) {
  reg0.0.onClickItem(reg0.1.kind);
}

static function <none>(_: other): h2d.Object {
  // getTipContent@21441
  return reg0.1.getTipContent(reg0.0);
}

static function <none>(_: other) {
  while (reg0.1.items.length > 0) {
    if (reg0.1.items.length <= 0) {
      var item = null;
    }
    item = reg0.1.items.array[0];
    0++;
    var cnt = reg0.0(item.it);
    if (item.count != null) {
    }
    if (item.count != cnt) {
      // set_count@15889
    }
    // getKind@6667
    // toggleClass@3797
    item.dom.toggleClass("clickable", reg0.1.canClick(item.it.getKind()));
  }
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.CraftRecipe {
  return new ui.comp.CraftRecipe@13659(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

