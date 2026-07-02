// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.elt.$RecipesFilteredView extends hl.Class {
  var ref: domkit.CompRecipesFilteredView;

  dynamic function __constructor__(parent: ui.win.elt.CraftView, _: h2d.Object) {
    this.view = view;
    // closure : getRecipes@21584
    // __constructor__@21605
    __constructor__(this, view.getRecipes, null, null, parent);
  }
}

class ui.win.elt.$CraftViewItem extends hl.Class {
  var ref: domkit.CompCraftViewItem;

  dynamic function __constructor__(craft: ui.win.elt.CraftView, workshop: <none>, p: logic.CraftWorkshop, _: h2d.Object) {
    this.view = view;
    this.kind = craft;
    // get@532
    this.inf = $Data.craft.byId.get(this.kind);
    // __constructor__@8666
    __constructor__(reg5, p);
    // get@532
    var attrSU = $Data.attribute.byId.get("StorageUnits");
    // get@532
    var attrPrice = $Data.attribute.byId.get("Price");
    // get@532
    var attrCraftTime = $Data.attribute.byId.get("CraftTime");
    // get@532
    var attrCraftTax = $Data.attribute.byId.get("CraftTax");
    var texts.item = $Texts.craft_item;
    var texts.specs = $Texts.ui_specs;
    var texts.storage_units = attrSU.name;
    var texts.added_value = $Texts.craft_added_value;
    var texts.craft_time = attrCraftTime.name;
    var texts.craft_tax = attrCraftTax.name;
    var texts.additional_outputs = $Texts.craft_additional_outputs;
    var items = _hx_new();
    while (this.inf.outputs.length > 0) {
      reg29++;
      if (this.inf.outputs.length <= 0) {
        var o = null;
      }
      o = this.inf.outputs.array[0];
      if (o.item == null) {
      }
      // getCache@17608
      if (o.qty == null) {
      }
      // add@20254
      add(items, getCache(o.item), o.qty);
    }
    var inputPrice = 0;
    while (this.inf.inputs.length > 0) {
      reg30++;
      if (this.inf.inputs.length <= 0) {
        var i = null;
      }
      i = this.inf.inputs.array[0];
      // get_item@1805
      if (i.qty != null) {
      }
      inputPrice = inputPrice + get_item(i).price * 1;
    }
    var outputPrice = 0;
    while (this.inf.outputs.length > 0) {
      reg30++;
      if (this.inf.outputs.length <= 0) {
        o = null;
      }
      o = this.inf.outputs.array[0];
      // get_item@1800
      if (o.qty != null) {
      }
      outputPrice = outputPrice + get_item(o).price * 1;
    }
    var added_value = outputPrice - inputPrice;
    if (this.inf.outputs.length <= 0) {
    }
    // get_item@1800
    var main_output = get_item(this.inf.outputs.array[0]);
    var item = if (main_output.id == null) {
      null;
    } else {
      // getCache@17608
      getCache(main_output.id);
    };
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    var item_storage = __alloc__(ftos(main_output.storage, 0), 0) + " " + attrSU.unit;
    // math_round@16697
    // ftos@618
    // __alloc__@16
    // __add__@21
    var craft_added_value = __alloc__(ftos(math_round(added_value * 100) / 100, math_round(added_value * 100)), math_round(added_value * 100)) + attrPrice.unit;
    // getManualTime@20628
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    var craft_time = __alloc__(ftos(getManualTime(this.inf), math_round(added_value * 100)), math_round(added_value * 100)) + " " + attrCraftTime.unit;
    // getCost@20626
    // ftos@618
    // __alloc__@16
    // __add__@21
    var craft_tax = __alloc__(ftos(getCost(this.inf, workshop.element), math_round(added_value * 100)), math_round(added_value * 100)) + attrCraftTax.unit;
    this.iview = null;
    this.storage = null;
    this.addedValue = null;
    this.time = null;
    this.tax = null;
    this.inputs = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("craft-view-item", reg5, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("craft-view-item", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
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
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup item_flow"});
    // closure : <none>@21673
    tmp.obj.getTipContent = this.<none>;
    // alloc_array@333
    if (items.length <= 0) {
    }
    alloc_array([missing expr], 1)[0] = items.array[0].it;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "iview"});
    this.iview = tmp.obj;
    if (items.length <= 0) {
    }
    if (items.array[0].count > 1) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "mult"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (items.length <= 0) {
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup specs"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "left"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "stat"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "stat-name"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["id"] = "storage";
    new dynobj@10325()["class"] = "stval weight";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.storage = tmp.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "stat"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "stat-name"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["id"] = "addedValue";
    new dynobj@10325()["class"] = "stval price";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.addedValue = tmp.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gvline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "right"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "stat"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "stat-name"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["id"] = "time";
    new dynobj@10325()["class"] = "stval time";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.time = tmp.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "stat"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "stat-name"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["id"] = "tax";
    new dynobj@10325()["class"] = "stval tax";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tax = tmp.obj;
    // set_text@8414
    if (items.length > 1) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "addtional_content"});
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
      var first = true;
      var it = new haxe.iterators.ArrayIterator@8845(items);
      while (it.hasNext()) {
        it = it.next();
        if (first) {
          first = false;
          continue;
        }
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup"});
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = it.it;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        if (it.count > 1) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "mult"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // itos@24
          // __alloc__@16
          // __add__@21
          // set_text@8414
        }
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = this.kind;
    // get_availableStorage@21623
    alloc_array([missing expr], 2)[1] = workshop.get_availableStorage();
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "ingredients";
    new dynobj@10325()["id"] = "inputs";
    // createNew@3842
    tmp = createNew("craft-recipe", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), new dynobj@10325());
    this.inputs = tmp.obj;
    // closure : clickIngredient@21630
    tmp.obj.onClickItem = reg5.clickIngredient;
    // closure : knowCraft@21575
    tmp.obj.knownCraft = view.knowCraft;
    // addClass@3794
    this.addedValue.dom.addClass("bad");
  }
}

class ui.win.elt.$CraftView extends hl.Class {
  var PROGRAM_LIGHT_ID: <none>;
  var MAIN_LIGHT_ID: <none>;
  var NOZZLE_OBJ_ID: <none>;
  var HEAD_OBJ_ID: <none>;
  var AXIS_OBJ_ID: <none>;
  var AXIS_RIGHT_OBJ_ID: <none>;
  var AXIS_LEFT_OBJ_ID: <none>;
  var AN_SMELTER_CLOSE_ID: <none>;
  var AN_SMELTER_OPEN_ID: <none>;
  var AN_SMELTER_IDLE_ID: <none>;
  var AN_SMELTER_SMELTING_ID: <none>;
  var AN_ROLLER_GIN_IDLE_ID: <none>;
  var AN_ROLLER_GIN_WORKING_ID: <none>;
  var ref: domkit.CompCraftView;

  dynamic function __constructor__(element: <none>, storageElement: ent.Element, _: ent.Element) {
    this.craftingSoundKind = "UI_Workshop_CraftProgress";
    // alloc_array@333
    // <none>@334
    this.manualCrafterFxs = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.programLights = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.craftableList = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.recipes = <none>(alloc_array([missing expr], 0));
    this.initialStamp = 0;
    this.inCraftingState = false;
    this.craftingState = [unknown enum variant];
    this.workshop = new logic.CraftWorkshop@13694(workshopKind, element, storageElement);
    // closure : onCraftFinished@21563
    this.workshop.onCraftFinished = this.onCraftFinished;
    // closure : onCraftError@21564
    this.workshop.onCraftError = this.onCraftError;
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
    // set_enableModal@10234
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]);
    // toLowerCase@1
    // addClass@3794
    this.dom.addClass(workshopKind.toLowerCase());
    this.initialStamp = sys_time();
    if (workshopKind != null) {
      if (workshopKind.length == 16) {
        // string_compare@2484
      }
    }
    if (string_compare(workshopKind.bytes, "Workshop_Atelier", workshopKind.length) != 0) {
      if (workshopKind != null) {
        if (workshopKind.length == 13) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(workshopKind.bytes, "Workshop_Seed", workshopKind.length) != 0) {
      if (workshopKind != null) {
        if (workshopKind.length == 16) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(workshopKind.bytes, "Workshop_Smelter", workshopKind.length) != 0) {
    } else {
      // loadCache@11798
      // fromPrefabRes@21634
      new dynobj@10325()["offset"] = new h3d.VectorImpl@664(0, 0, 0.5);
      new dynobj@10325()["lifeStates"] = true;
      // playFx@5432
      // push@64
      // loadCache@11798
      // fromPrefabRes@21634
      new dynobj@10325()["lifeStates"] = true;
      // playFx@5432
      // push@64
      // closure : <none>@21635
      // findAll@3898
      this.programLights = this.workshop.element.obj.findAll((o: h3d.scene.Object) -> {
        if (o.name == ui.win.elt.$CraftView.PROGRAM_LIGHT_ID) {
          return o;
        }
        return null;
      }, null);
      // closure : <none>@21636
      // find@3897
      this.mainLight = this.workshop.element.obj.find((o: h3d.scene.Object) -> {
        if (o.name == ui.win.elt.$CraftView.MAIN_LIGHT_ID) {
          return o;
        }
        return null;
      });
      this.headObj = this.workshop.element.obj.cullingCollider(ui.win.elt.$CraftView.HEAD_OBJ_ID);
      this.axisObj = this.workshop.element.obj.cullingCollider(ui.win.elt.$CraftView.AXIS_OBJ_ID);
      this.leftAxisPillarObj = this.workshop.element.obj.cullingCollider(ui.win.elt.$CraftView.AXIS_LEFT_OBJ_ID);
      this.rightAxisPillarObj = this.workshop.element.obj.cullingCollider(ui.win.elt.$CraftView.AXIS_RIGHT_OBJ_ID);
      this.axisObj = this.workshop.element.obj.cullingCollider(ui.win.elt.$CraftView.AXIS_OBJ_ID);
      this.nozzleObj = this.workshop.element.obj.cullingCollider(ui.win.elt.$CraftView.NOZZLE_OBJ_ID);
      this.targetPoint = new h3d.VectorImpl@664(0, 0, 0);
      // playSfx@5433
      new dynobj@10325()["loop"] = true;
      // closure : <none>@21637
      new dynobj@10325()["allowBreak"] = () -> {
        return true;
      };
      // play@5437
      this.workshop.element.play(ui.win.elt.$CraftView.AN_ROLLER_GIN_IDLE_ID, new dynobj@10325());
      // setAnimSpeed@5407
      this.workshop.element.setAnimSpeed(1);
      // playSfx@5433
      // playSfx@5433
      // loadCache@11798
      // fromPrefabRes@21634
      new dynobj@10325()["lifeStates"] = true;
      // playFx@5432
      this.idleFx = element.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Effect/Smelter/SmelterIddle.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
      // loadCache@11798
      // fromPrefabRes@21634
      new dynobj@10325()["lifeStates"] = true;
      // playFx@5432
      this.idleSmokeFx = element.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Effect/Smelter/SmelterSmoke_Idle.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
      // loadCache@11798
      // fromPrefabRes@21634
      // playFx@5432
      new dynobj@10325()["loop"] = false;
      new dynobj@10325()["speed"] = 2;
      // closure : <none>@21638
      new dynobj@10325()["allowBreak"] = () -> {
        return true;
      };
      // closure : <none>@21639
      new dynobj@10325()["onEnd"] = this.<none>;
      // play@5437
      this.workshop.element.play(ui.win.elt.$CraftView.AN_SMELTER_OPEN_ID, new dynobj@10325());
    }
  }
}

class ui.win.elt.$RecipesItem extends hl.Class {
  var ref: domkit.CompRecipesItem;

  dynamic function __constructor__(craft: ui.win.elt.CraftView, p: <none>, _: h2d.Object) {
    if (this.getTipContent == null) {
      // closure : getTipContent@26201
      this.getTipContent = this.getTipContent;
    }
    this.view = view;
    // get@532
    this.inf = $Data.craft.byId.get(craft);
    // __constructor__@8666
    __constructor__(this, p);
    // getCraftItem@21604
    this.item = getCraftItem(this.inf);
    // get_category@1745
    var showInput = if (get_category(this.inf).props.flags && 1 << 6 != 0) {
      true;
    } else {
      false;
    };
    var output = if (this.inf.outputs.length <= 0) {
      null;
    } else {
      this.inf.outputs.array[0];
    };
    var name = this.item.name;
    this.qty = null;
    this.mult = null;
    this.out = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("recipes-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("recipes-item", null);
    }
    // alloc_array@333
    if (this.item.id == null) {
    } else {
      // getCache@17608
    }
    alloc_array([missing expr], 1)[0] = getCache(this.item.id);
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "qty"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "qty"});
    this.qty = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "mult"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "mult"});
    this.mult = tmp.obj;
    if (showInput) {
      // alloc_array@333
      if (output.item == null) {
      } else {
        // getCache@17608
      }
      alloc_array([missing expr], 1)[0] = getCache(output.item);
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "out"});
      this.out = tmp.obj;
    }
    // closure capture
    <construct0>().0 = view;
    // closure capture
    <construct0>().1 = craft;
    // closure capture
    <construct0>().2 = showInput;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@26208
    // registerBind@8360
    this.registerBind((_: other) -> {
      if (reg0.3.inf.outputs.length <= 0) {
      }
      var outQty = if (reg0.3.inf.outputs.array[0].qty != null) {
        reg0.3.inf.outputs.array[0].qty;
      } else {
        1;
      };
      var craftQtyMult = if (reg0.2) {
        1;
      } else {
        outQty;
      };
      // get_availableStorage@21623
      // getCraftableAmount@20639
      var q = getCraftableAmount(reg0.3.inf.id, reg0.0.workshop.get_availableStorage()) * craftQtyMult;
      if (q > 0) {
      }
      // set_visible@3102
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // set_text@8414
      if (craftQtyMult > 1) {
      }
      if (!reg0.2) {
      }
      // set_visible@3102
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // get_game@8357
      // get_availableStorage@21623
      // checkCraft@20638
      if (checkCraft(reg0.0.get_game().me, reg0.1, reg0.0.workshop.element, reg0.0.workshop.get_availableStorage()) != null) {
      }
      // toggleClass@3797
      reg0.3.dom.toggleClass("disabled", false);
    });
  }
}

// <failed to decompile class ui.win.elt.CraftView>

class ui.win.elt.CraftViewItem extends ui.comp.Element {
  var view: ui.win.elt.CraftView;
  var kind: <none>;
  var inf: other;
  var iview: ui.comp.ItemView;
  var storage: ui.comp.FmtText;
  var addedValue: ui.comp.FmtText;
  var time: ui.comp.FmtText;
  var tax: ui.comp.FmtText;
  var inputs: ui.comp.CraftRecipe;
  static var ref: domkit.CompCraftViewItem;

  static function __constructor__(view: ui.win.elt.CraftViewItem, craft: ui.win.elt.CraftView, workshop: <none>, p: logic.CraftWorkshop, _: h2d.Object) {
    this.view = view;
    this.kind = craft;
    // get@532
    this.inf = $Data.craft.byId.get(this.kind);
    // __constructor__@8666
    __constructor__(reg5, p);
    // get@532
    var attrSU = $Data.attribute.byId.get("StorageUnits");
    // get@532
    var attrPrice = $Data.attribute.byId.get("Price");
    // get@532
    var attrCraftTime = $Data.attribute.byId.get("CraftTime");
    // get@532
    var attrCraftTax = $Data.attribute.byId.get("CraftTax");
    var texts.item = $Texts.craft_item;
    var texts.specs = $Texts.ui_specs;
    var texts.storage_units = attrSU.name;
    var texts.added_value = $Texts.craft_added_value;
    var texts.craft_time = attrCraftTime.name;
    var texts.craft_tax = attrCraftTax.name;
    var texts.additional_outputs = $Texts.craft_additional_outputs;
    var items = _hx_new();
    while (this.inf.outputs.length > 0) {
      reg29++;
      if (this.inf.outputs.length <= 0) {
        var o = null;
      }
      o = this.inf.outputs.array[0];
      if (o.item == null) {
      }
      // getCache@17608
      if (o.qty == null) {
      }
      // add@20254
      add(items, getCache(o.item), o.qty);
    }
    var inputPrice = 0;
    while (this.inf.inputs.length > 0) {
      reg30++;
      if (this.inf.inputs.length <= 0) {
        var i = null;
      }
      i = this.inf.inputs.array[0];
      // get_item@1805
      if (i.qty != null) {
      }
      inputPrice = inputPrice + get_item(i).price * 1;
    }
    var outputPrice = 0;
    while (this.inf.outputs.length > 0) {
      reg30++;
      if (this.inf.outputs.length <= 0) {
        o = null;
      }
      o = this.inf.outputs.array[0];
      // get_item@1800
      if (o.qty != null) {
      }
      outputPrice = outputPrice + get_item(o).price * 1;
    }
    var added_value = outputPrice - inputPrice;
    if (this.inf.outputs.length <= 0) {
    }
    // get_item@1800
    var main_output = get_item(this.inf.outputs.array[0]);
    var item = if (main_output.id == null) {
      null;
    } else {
      // getCache@17608
      getCache(main_output.id);
    };
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    var item_storage = __alloc__(ftos(main_output.storage, 0), 0) + " " + attrSU.unit;
    // math_round@16697
    // ftos@618
    // __alloc__@16
    // __add__@21
    var craft_added_value = __alloc__(ftos(math_round(added_value * 100) / 100, math_round(added_value * 100)), math_round(added_value * 100)) + attrPrice.unit;
    // getManualTime@20628
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    var craft_time = __alloc__(ftos(getManualTime(this.inf), math_round(added_value * 100)), math_round(added_value * 100)) + " " + attrCraftTime.unit;
    // getCost@20626
    // ftos@618
    // __alloc__@16
    // __add__@21
    var craft_tax = __alloc__(ftos(getCost(this.inf, workshop.element), math_round(added_value * 100)), math_round(added_value * 100)) + attrCraftTax.unit;
    this.iview = null;
    this.storage = null;
    this.addedValue = null;
    this.time = null;
    this.tax = null;
    this.inputs = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("craft-view-item", reg5, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("craft-view-item", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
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
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup item_flow"});
    // closure : <none>@21673
    tmp.obj.getTipContent = this.<none>;
    // alloc_array@333
    if (items.length <= 0) {
    }
    alloc_array([missing expr], 1)[0] = items.array[0].it;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "iview"});
    this.iview = tmp.obj;
    if (items.length <= 0) {
    }
    if (items.array[0].count > 1) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "mult"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (items.length <= 0) {
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup specs"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "left"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "stat"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "stat-name"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["id"] = "storage";
    new dynobj@10325()["class"] = "stval weight";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.storage = tmp.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "stat"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "stat-name"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["id"] = "addedValue";
    new dynobj@10325()["class"] = "stval price";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.addedValue = tmp.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gvline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "right"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "stat"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "stat-name"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["id"] = "time";
    new dynobj@10325()["class"] = "stval time";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.time = tmp.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "stat"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "stat-name"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["id"] = "tax";
    new dynobj@10325()["class"] = "stval tax";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tax = tmp.obj;
    // set_text@8414
    if (items.length > 1) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "addtional_content"});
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
      var first = true;
      var it = new haxe.iterators.ArrayIterator@8845(items);
      while (it.hasNext()) {
        it = it.next();
        if (first) {
          first = false;
          continue;
        }
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup"});
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = it.it;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        if (it.count > 1) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "mult"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // itos@24
          // __alloc__@16
          // __add__@21
          // set_text@8414
        }
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = this.kind;
    // get_availableStorage@21623
    alloc_array([missing expr], 2)[1] = workshop.get_availableStorage();
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "ingredients";
    new dynobj@10325()["id"] = "inputs";
    // createNew@3842
    tmp = createNew("craft-recipe", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), new dynobj@10325());
    this.inputs = tmp.obj;
    // closure : clickIngredient@21630
    tmp.obj.onClickItem = reg5.clickIngredient;
    // closure : knowCraft@21575
    tmp.obj.knownCraft = view.knowCraft;
    // addClass@3794
    this.addedValue.dom.addClass("bad");
  }

  function clickIngredient(_: <none>) {
    // closure : <none>@21674
    // getRecipe@20637
    var r = getRecipe(it, null, this.<none>);
    if (r != null) {
      // contains@73
      if (this.view.recipes.contains(r.id)) {
        // selectRecipe@21573
        this.view.selectRecipe(r.id);
      }
    }
  }
}

class ui.win.elt.RecipesFilteredView extends ui.comp.RecipesList {
  var view: ui.win.elt.CraftView;
  static var ref: domkit.CompRecipesFilteredView;

  static function __constructor__(view: ui.win.elt.RecipesFilteredView, parent: ui.win.elt.CraftView, _: h2d.Object) {
    this.view = view;
    // closure : getRecipes@21584
    // __constructor__@21605
    __constructor__(this, view.getRecipes, null, null, parent);
  }

  function buildItem(_: Dynamic): ui.comp.Element {
    var craft = _tmp_craft;
    return new ui.win.elt.RecipesItem@18050(this.view, craft, null);
  }

  function init() {
    // init@21593
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("recipes-filtered-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("recipes-filtered-view", null);
    }
  }
}

class ui.win.elt.RecipesItem extends ui.comp.Element {
  var view: ui.win.elt.CraftView;
  var inf: other;
  var item: other;
  var qty: ui.comp.FmtText;
  var mult: ui.comp.FmtText;
  var out: ui.comp.ItemIcon;
  static var ref: domkit.CompRecipesItem;

  dynamic function getTipContent(): h2d.Object {
    if (this.item.id == null) {
    }
    return new ui.comp.tip.ItemTip@12389(null, null);
  }

  static function __constructor__(view: ui.win.elt.RecipesItem, craft: ui.win.elt.CraftView, p: <none>, _: h2d.Object) {
    if (this.getTipContent == null) {
      // closure : getTipContent@26201
      this.getTipContent = this.getTipContent;
    }
    this.view = view;
    // get@532
    this.inf = $Data.craft.byId.get(craft);
    // __constructor__@8666
    __constructor__(this, p);
    // getCraftItem@21604
    this.item = getCraftItem(this.inf);
    // get_category@1745
    var showInput = if (get_category(this.inf).props.flags && 1 << 6 != 0) {
      true;
    } else {
      false;
    };
    var output = if (this.inf.outputs.length <= 0) {
      null;
    } else {
      this.inf.outputs.array[0];
    };
    var name = this.item.name;
    this.qty = null;
    this.mult = null;
    this.out = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("recipes-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("recipes-item", null);
    }
    // alloc_array@333
    if (this.item.id == null) {
    } else {
      // getCache@17608
    }
    alloc_array([missing expr], 1)[0] = getCache(this.item.id);
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "qty"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "qty"});
    this.qty = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "mult"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "mult"});
    this.mult = tmp.obj;
    if (showInput) {
      // alloc_array@333
      if (output.item == null) {
      } else {
        // getCache@17608
      }
      alloc_array([missing expr], 1)[0] = getCache(output.item);
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "out"});
      this.out = tmp.obj;
    }
    // closure capture
    <construct0>().0 = view;
    // closure capture
    <construct0>().1 = craft;
    // closure capture
    <construct0>().2 = showInput;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@26208
    // registerBind@8360
    this.registerBind((_: other) -> {
      if (reg0.3.inf.outputs.length <= 0) {
      }
      var outQty = if (reg0.3.inf.outputs.array[0].qty != null) {
        reg0.3.inf.outputs.array[0].qty;
      } else {
        1;
      };
      var craftQtyMult = if (reg0.2) {
        1;
      } else {
        outQty;
      };
      // get_availableStorage@21623
      // getCraftableAmount@20639
      var q = getCraftableAmount(reg0.3.inf.id, reg0.0.workshop.get_availableStorage()) * craftQtyMult;
      if (q > 0) {
      }
      // set_visible@3102
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // set_text@8414
      if (craftQtyMult > 1) {
      }
      if (!reg0.2) {
      }
      // set_visible@3102
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // get_game@8357
      // get_availableStorage@21623
      // checkCraft@20638
      if (checkCraft(reg0.0.get_game().me, reg0.1, reg0.0.workshop.element, reg0.0.workshop.get_availableStorage()) != null) {
      }
      // toggleClass@3797
      reg0.3.dom.toggleClass("disabled", false);
    });
  }
}

static function <none>(o: h3d.scene.Object): h3d.scene.Object {
  if (o.name == ui.win.elt.$CraftView.PROGRAM_LIGHT_ID) {
    return o;
  }
  return null;
}

static function <none>(o: h3d.scene.Object): h3d.scene.Object {
  if (o.name == ui.win.elt.$CraftView.MAIN_LIGHT_ID) {
    return o;
  }
  return null;
}

static function <none>(): Bool {
  return true;
}

static function <none>(): Bool {
  return true;
}

static function <none>(): Bool {
  return true;
}

static function <none>(_: ui.win.elt.CraftView) {
  new dynobj@10325()["loop"] = true;
  // closure : <none>@21640
  new dynobj@10325()["allowBreak"] = () -> {
    return true;
  };
  // play@5437
  reg0.workshop.element.play(ui.win.elt.$CraftView.AN_SMELTER_IDLE_ID, new dynobj@10325());
}

static function <none>(craft: ui.win.elt.CraftView, _: <none>) {
  // internalSelectRecipe@21574
  craft.internalSelectRecipe(reg1);
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(_: ui.win.elt.CraftView, _: st.Storage) {
  // rebuild@10243
  _.rebuild();
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(_: ui.win.elt.CraftView) {
  // selectCategoryIndex@15544
  reg0.categories.selectCategoryIndex(0);
}

static function <none>(b: ui.win.elt.CraftView, _: Bool) {
  // updateAutoCraftButton@21569
  b.updateAutoCraftButton();
}

static function <none>(dt: other, _: Float): Bool {
  var elapsed = sys_time() - dt.1;
  var v = 0;
  v = 1;
  v = elapsed;
  if (dt.0.workshop.element.obj == null) {
    return true;
  }
  while (dt.0.workshop.element.obj.children(null, null).length > 0) {
    if (dt.0.workshop.element.obj.children(null, null).length <= 0) {
      var m = null;
    }
    m = dt.0.workshop.element.obj.children(null, null).array[0];
    0++;
    if (m.name == "Emissiv_Generic_01") {
    }
  }
  return false;
}

static function <none>(target: other, _: h3d.VectorImpl): Bool {
  if (target.1.headObj != null) {
  }
  if (target.1.axisObj == null) {
    return false;
  }
  var curPos.x = target.1.headObj.x;
  var curPos.y = target.1.axisObj.y;
  var curPos.z = 0;
  var _this.x = reg1.x - curPos.x;
  var _this.y = reg1.y - curPos.y;
  var _this.z = 0;
  // math_sqrt@15808
  var dist = math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
  // math_sqrt@15808
  _this.x = _this.x * 1 / math_sqrt(0);
  _this.y = _this.y * 1 / math_sqrt(0);
  _this.z = _this.z * 1 / math_sqrt(0);
  // math_sqrt@15808
  if (target.1.headObj.x != reg1.x) {
    if (true) {
      target.1.headObj.flags = target.1.headObj.flags || 1;
    } else {
      target.1.headObj.flags = target.1.headObj.flags && 1 ^ -1;
    }
    if (true) {
      if (target.1.headObj.flags && 131072 != 0) {
        target.1.headObj.flags = target.1.headObj.flags || 262144;
      }
    }
  }
  target.1.headObj.x = reg1.x;
  if (target.1.axisObj.y != reg1.y) {
    if (true) {
      target.1.axisObj.flags = target.1.axisObj.flags || 1;
    } else {
      target.1.axisObj.flags = target.1.axisObj.flags && 1 ^ -1;
    }
    if (true) {
      if (target.1.axisObj.flags && 131072 != 0) {
        target.1.axisObj.flags = target.1.axisObj.flags || 262144;
      }
    }
  }
  target.1.axisObj.y = reg1.y;
  return true;
  if (target.1.headObj.x != target.1.headObj.x + _this.x * $Const.WorkshopManualCrafterHeadSpeed * target.0) {
    if (true) {
      target.1.headObj.flags = target.1.headObj.flags || 1;
    } else {
      target.1.headObj.flags = target.1.headObj.flags && 1 ^ -1;
    }
    if (true) {
      if (target.1.headObj.flags && 131072 != 0) {
        target.1.headObj.flags = target.1.headObj.flags || 262144;
      }
    }
  }
  target.1.headObj.x = target.1.headObj.x + _this.x * $Const.WorkshopManualCrafterHeadSpeed * target.0;
  if (target.1.axisObj.y != target.1.axisObj.y + _this.y * $Const.WorkshopManualCrafterHeadSpeed * target.0) {
    if (true) {
      target.1.axisObj.flags = target.1.axisObj.flags || 1;
    } else {
      target.1.axisObj.flags = target.1.axisObj.flags && 1 ^ -1;
    }
    if (true) {
      if (target.1.axisObj.flags && 131072 != 0) {
        target.1.axisObj.flags = target.1.axisObj.flags || 262144;
      }
    }
  }
  target.1.axisObj.y = target.1.axisObj.y + _this.y * $Const.WorkshopManualCrafterHeadSpeed * target.0;
  return false;
}

static function <none>(): Bool {
  return true;
}

static function <none>(): Bool {
  return true;
}

static function <none>(_: ui.win.elt.CraftView) {
  // loadCache@11798
  // fromPrefabRes@21634
  // playFx@5432
}

static function <none>(): Bool {
  return true;
}

static function <none>(): Bool {
  return true;
}

static function <none>(): Bool {
  return true;
}

static function <none>(_: ui.win.elt.CraftViewItem): h2d.Object {
  return reg0.iview.getTipContent();
}

static function <none>(c: ui.win.elt.CraftViewItem, _: other): Bool {
  // get_game@8357
  // isKnownCraft@11381
  return c.get_game().me.progress.isKnownCraft(reg1.id, false);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.CraftViewItem {
  return new ui.win.elt.CraftViewItem@13693(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.RecipesFilteredView {
  return new ui.win.elt.RecipesFilteredView@13698(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  if (reg0.3.inf.outputs.length <= 0) {
  }
  var outQty = if (reg0.3.inf.outputs.array[0].qty != null) {
    reg0.3.inf.outputs.array[0].qty;
  } else {
    1;
  };
  var craftQtyMult = if (reg0.2) {
    1;
  } else {
    outQty;
  };
  // get_availableStorage@21623
  // getCraftableAmount@20639
  var q = getCraftableAmount(reg0.3.inf.id, reg0.0.workshop.get_availableStorage()) * craftQtyMult;
  if (q > 0) {
  }
  // set_visible@3102
  // itos@24
  // __alloc__@16
  // __add__@21
  // __add__@21
  // set_text@8414
  if (craftQtyMult > 1) {
  }
  if (!reg0.2) {
  }
  // set_visible@3102
  // itos@24
  // __alloc__@16
  // __add__@21
  // set_text@8414
  // get_game@8357
  // get_availableStorage@21623
  // checkCraft@20638
  if (checkCraft(reg0.0.get_game().me, reg0.1, reg0.0.workshop.element, reg0.0.workshop.get_availableStorage()) != null) {
  }
  // toggleClass@3797
  reg0.3.dom.toggleClass("disabled", false);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.RecipesItem {
  return new ui.win.elt.RecipesItem@18050(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

