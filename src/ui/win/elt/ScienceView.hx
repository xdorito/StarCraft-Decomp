// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.elt.$ScienceStudyView extends hl.Class {
  var ref: domkit.CompScienceStudyView;

  dynamic function __constructor__(elt: other, parent: ent.Element, _: h2d.Object) {
    this.recipe = recipe;
    this.elt = elt;
    // __constructor__@8666
    __constructor__(this, parent);
    // get_game@8357
    // getScienceStatus@11409
    var inf = this.get_game().me.progress.getScienceStatus(recipe.item);
    this.status = inf.status;
    this.progress = null;
    this.study = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("science-study-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("science-study-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow item-level"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2 title"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cur"});
    if (recipe.item == null) {
    } else {
      // getCache@17608
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = getCache(recipe.item);
    if (inf.inf != null) {
    }
    alloc_array([missing expr], 2)[1] = null;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    if (this.status != [unknown enum variant]) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "progress"});
      // alloc_array@333
      if (inf.inf != null) {
      }
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("progress-time", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "progress"});
      this.progress = tmp.obj;
    }
    if (this.status == [unknown enum variant]) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "done"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "actions"});
    if (this.status == [unknown enum variant]) {
      // alloc_array@333
      // get_where@1743
      alloc_array([missing expr], 1)[0] = get_where(recipe.craft).props.craftAction;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "study"});
      this.study = tmp.obj;
      // closure : onStudy@26228
      tmp.obj.onClick = this.onStudy;
    }
    if (this.status == [unknown enum variant]) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "StudyClaim";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure : onClaim@26229
      tmp.obj.onClick = this.onClaim;
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Leave";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure : <none>@26716
    tmp.obj.onClick = this.<none>;
    // enumConstructor@16378
    // toLowerCase@1
    // setClassKind@3806
    this.dom.setClassKind("status", enumConstructor(this.status).toLowerCase());
    // updatePreview@26227
    this.updatePreview();
  }
}

class ui.win.elt.$SelectedScienceRecipe extends hl.Class {
  var ref: domkit.CompSelectedScienceRecipe;

  dynamic function __constructor__(parent: other, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    var unlocks = null;
    var permit = null;
    var item = if (recipe.item == null) {
      null;
    } else {
      // getCache@17608
      getCache(recipe.item);
    };
    if (recipe.permit != null) {
      // getUnlocks@16552
      unlocks = getUnlocks(recipe.permit, null);
    } else {
      // get@532
      var inf = $Data.attribute.byId.get("Science");
      if (recipe.craft.props.scienceLevels.length <= recipe.level) {
      }
      var xp = if (recipe.craft.props.scienceLevels.array[recipe.level] != null) {
        recipe.craft.props.scienceLevels.array[recipe.level].xp;
      } else {
        null;
      };
      if (xp != null) {
        if (xp > 0) {
          // alloc_array@333
          new dynobj@10325()["name"] = inf.name;
          new dynobj@10325()["attr"] = inf.id;
          new dynobj@10325()["value"] = xp;
          if (inf.props.descModifier != null) {
          }
          new dynobj@10325()["desc"] = inf.props.desc;
          new dynobj@10325()["attr"] = new dynobj@10325();
          alloc_array([missing expr], 1)[0] = new dynobj@10325();
          // <none>@334
          unlocks = <none>(alloc_array([missing expr], 1));
        }
      }
    }
    this.tfDesc = null;
    this.itemInfoCont = null;
    this.itemInfo = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("selected-science-recipe", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("selected-science-recipe", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2 title_flow"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = item;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-scene-viewer", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "tf-desc"});
    this.tfDesc = tmp.obj;
    // getDesc@6671
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gh3";
    new dynobj@10325()["id"] = "item-info-cont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.itemInfoCont = tmp.obj;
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = item;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-info", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "itemInfo"});
    this.itemInfo = tmp.obj;
    if (unlocks != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    }
    if (permit != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "permit"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // formatPermit@20772
      // set_text@8414
    }
    if (unlocks != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unlocks gbiglist"});
      while (unlocks.length > 0) {
        if (unlocks.length <= 0) {
          var u = null;
        }
        u = unlocks.array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = u;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("permit-unlock", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        tmp.obj.showTip = true;
      }
    }
    // hasClass@3791
  }
}

class ui.win.elt.$ScienceView extends hl.Class {
  var ref: domkit.CompScienceView;

  dynamic function __constructor__(_: ent.Element) {
    // alloc_array@333
    // <none>@334
    this.recipes = <none>(alloc_array([missing expr], 0));
    this.element = element;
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
  }
}

class ui.win.elt.$RecipesView extends hl.Class {
  var ref: domkit.CompRecipesView;

  dynamic function __constructor__(p: ui.win.elt.ScienceView, _: h2d.Object) {
    this.view = view;
    var recipes = view.recipes;
    // __constructor__@15518
    __constructor__(this, recipes, p);
    // set_selectable@15477
    // get@532
    // closure : <none>@26237
    if ((_: other) -> {
      return true;
    } == null) {
    } else {
      // closure : <none>@26238
    }
    // addCustomCategory@15484
    this.addCustomCategory($Data.itemType.byId.get("Category_All"), (_: other) -> {
      return true;
    }.<none>);
    // rebuild@15483
    this.rebuild();
  }
}

class ui.win.elt.RecipesView extends ui.comp.FilteredView {
  var view: ui.win.elt.ScienceView;
  static var ref: domkit.CompRecipesView;

  static function __constructor__(view: ui.win.elt.RecipesView, p: ui.win.elt.ScienceView, _: h2d.Object) {
    this.view = view;
    var recipes = view.recipes;
    // __constructor__@15518
    __constructor__(this, recipes, p);
    // set_selectable@15477
    // get@532
    // closure : <none>@26237
    if ((_: other) -> {
      return true;
    } == null) {
    } else {
      // closure : <none>@26238
    }
    // addCustomCategory@15484
    this.addCustomCategory($Data.itemType.byId.get("Category_All"), (_: other) -> {
      return true;
    }.<none>);
    // rebuild@15483
    this.rebuild();
  }

  function init() {
    // init@15489
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("recipes-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("recipes-view", null);
    }
    // closure : <none>@26239
    // registerBind@8360
    this.registerBind(this.<none>);
    // updateRecipes@26213
    this.updateRecipes();
  }

  function updateRecipes() {
    var recipes = this.view.recipes;
    if (this.items.length != recipes.length) {
      this.items = recipes;
      // rebuild@15483
      this.rebuild();
    } else {
      while (recipes.length > 0) {
        var i = 0;
        i++;
        if (this.items.length <= i) {
        }
        if (recipes.length <= i) {
        }
        if (this.items.array[i] != recipes.array[i]) {
          this.items = recipes;
          // rebuild@15483
          this.rebuild();
        }
      }
    }
  }

  function hideItemCategory(): Bool {
    return false;
  }

  function getCategoryName(_: Dynamic): <none> {
    var cat = _tmp_cat;
    return cat.name;
  }

  function getCategory(_: Dynamic): Dynamic {
    var recipe = _tmp_recipe;
    // get_category@1745
    return get_category(recipe.craft);
  }

  function getCategoryFilter(_: Dynamic): Function {
    var cat = _tmp_cat;
    // closure capture
    <construct0>().0 = cat;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@26240
    if ((recipe: other, _: other) -> {
      // getCategory@26216
      var type = recipe.1.getCategory(reg1);
      while (type != null) {
        if (type == recipe.0) {
          return true;
        }
        // get_parent@1599
        type = get_parent(type);
      }
      return false;
    } == null) {
    } else {
      // closure : <none>@26238
    }
    return (recipe: other, _: other) -> {
      // getCategory@26216
      var type = recipe.1.getCategory(reg1);
      while (type != null) {
        if (type == recipe.0) {
          return true;
        }
        // get_parent@1599
        type = get_parent(type);
      }
      return false;
    }.<none>;
  }

  function buildItem(_: Dynamic): ui.comp.Element {
    var recipe = _tmp_recipe;
    if (recipe.item == null) {
    }
    // get_game@8357
    // getScienceStatus@11409
    var st = this.get_game().me.progress.getScienceStatus(recipe.item);
    // enumConstructor@16378
    // toLowerCase@1
    // setClassKind@3806
    new ui.comp.ItemView@4323(null, null, null).dom.setClassKind("status", enumConstructor(st.status).toLowerCase());
    if (st.status == [unknown enum variant]) {
      // get_game@8357
      if (recipe.item == null) {
      } else {
        // getCache@17608
      }
      // consumableCount@7141
      var count = this.get_game().me.storage.consumableCount(getCache(recipe.item));
      // set_count@15889
      // set_max@15891
      if (new ui.comp.ItemView@4323(null, null, null).count != null) {
        if (new ui.comp.ItemView@4323(null, null, null).max != null) {
          if (new ui.comp.ItemView@4323(null, null, null).max > new ui.comp.ItemView@4323(null, null, null).count) {
            // setClassKind@3806
            new ui.comp.ItemView@4323(null, null, null).dom.setClassKind("status", "need");
          }
        }
      }
    } else {
      if ($Texts.ui_science.study_labels.length <= st.status.constructorIndex) {
      }
      // set_countStr@15895
    }
    return new ui.comp.ItemView@4323(null, null, null);
  }

  function buildFilterButton(_: Dynamic): ui.comp.Button {
    var cat = _tmp_cat;
    var tmp = null;
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = null;
    alloc_array([missing expr], 3)[1] = null;
    // getTile@13707
    alloc_array([missing expr], 3)[2] = ui.$BaseUI.current.getTile(cat.icon);
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), null);
    // set_tipText@8648
    return tmp.obj;
  }

  function sortCategory(_tmp_b: Dynamic, _: Dynamic): Int {
    var a = _tmp_a;
    var b = _tmp_b;
    if (a.props.categoryIndex == null) {
      return 1;
    }
    if (b.props.categoryIndex == null) {
      return -1;
    }
    return a.props.categoryIndex - b.props.categoryIndex;
  }
}

class ui.win.elt.ScienceView extends ui.Window {
  var recipes: hl.types.ArrayObj;
  var currentView: ui.win.elt.SelectedScienceRecipe;
  var studyView: ui.win.elt.ScienceStudyView;
  var element: ent.Element;
  var current: other;
  var list: ui.win.elt.RecipesView;
  static var ref: domkit.CompScienceView;

  static function __constructor__(element: ui.win.elt.ScienceView, _: ent.Element) {
    // alloc_array@333
    // <none>@334
    this.recipes = <none>(alloc_array([missing expr], 0));
    this.element = element;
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
  }

  function rebuild() {
    var prev = this.current;
    this.current = null;
    // rebuild@10243
    this.rebuild();
    if (prev != null) {
      if (this.current == null) {
        // setRecipe@26224
        this.setRecipe(prev.item);
      }
    }
  }

  function buildRecipes() {
    // alloc_array@333
    // <none>@334
    this.recipes = <none>(alloc_array([missing expr], 0));
    while ($Data.craft.all.length > 0) {
      reg10++;
      if ($Data.craft.all.length <= 0) {
        var c = null;
      }
      c = $Data.craft.all.array[0];
      if (c.where != "Workshop_Science") {
        continue;
      }
      if (c.inputs.length <= 0) {
      }
      var it = c.inputs.array[0].item;
      // get_game@8357
      // isItemKnown@11356
      if (this.get_game().me.progress.isItemKnown(it)) {
      }
      if (c.props.scienceLevels == null) {
        continue;
      }
      // get_game@8357
      // getScienceItemLevel@11407
      var level = this.get_game().me.progress.getScienceItemLevel(it, null);
      // get_game@8357
      // getSciencePermit@11415
      // push@64
    }
  }

  function selectRecipe(_: other) {
    this.current = recipe;
    if (this.studyView != null) {
      if (this.studyView != null) {
        if (this.studyView.parent != null) {
          this.studyView.parent.visible(this.studyView);
        }
      }
    }
    this.studyView = new ui.win.elt.ScienceStudyView@18072(recipe, this.element, this);
    if (this.currentView != null) {
      if (this.currentView != null) {
        if (this.currentView.parent != null) {
          this.currentView.parent.visible(this.currentView);
        }
      }
    }
    this.currentView = new ui.win.elt.SelectedScienceRecipe@18071(recipe, this);
  }

  function setRecipe(_: <none>) {
    var recipe = null;
    while (this.recipes.length > 0) {
      if (this.recipes.length <= 0) {
        var d = null;
      }
      d = this.recipes.array[0];
      0++;
      if (d.item == it) {
        recipe = d;
        break;
      }
    }
    if (recipe == null) {
      return;
    }
    // selectRecipe@26223
    this.selectRecipe(recipe);
    if (this.list != null) {
      // selectItem@15501
      this.list.selectItem(recipe);
    }
  }

  function init() {
    // buildRecipes@26222
    this.buildRecipes();
    // init@10236
    this.init();
    this.list = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("science-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("science-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "left"});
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
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow recipes"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2 header"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("recipes-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "list"});
    this.list = tmp.obj;
    // closure : <none>@26724
    if (this.<none> == null) {
    } else {
      // closure : <none>@26725
    }
    this.list.onSelect = this.<none>.<none>;
    // get_game@8357
    var cur = if (this.get_game().me.progress.scienceProgress.array.length <= 0) {
      null;
    } else {
      this.get_game().me.progress.scienceProgress.array.array[0];
    };
    if (cur != null) {
      // get@1423
      if (get(cur.item) != null) {
      }
      // setRecipe@26224
      this.setRecipe(null);
    }
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    if (this.studyView != null) {
      // updatePreview@26227
      this.studyView.updatePreview();
    }
  }
}

class ui.win.elt.ScienceStudyView extends ui.comp.Element {
  var recipe: other;
  var status: other;
  var elt: ent.Element;
  var need: Int;
  var time: Float;
  var progress: ui.comp.ProgressTime;
  var study: ui.comp.Button;
  static var ref: domkit.CompScienceStudyView;

  static function __constructor__(recipe: ui.win.elt.ScienceStudyView, elt: other, parent: ent.Element, _: h2d.Object) {
    this.recipe = recipe;
    this.elt = elt;
    // __constructor__@8666
    __constructor__(this, parent);
    // get_game@8357
    // getScienceStatus@11409
    var inf = this.get_game().me.progress.getScienceStatus(recipe.item);
    this.status = inf.status;
    this.progress = null;
    this.study = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("science-study-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("science-study-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow item-level"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2 title"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cur"});
    if (recipe.item == null) {
    } else {
      // getCache@17608
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = getCache(recipe.item);
    if (inf.inf != null) {
    }
    alloc_array([missing expr], 2)[1] = null;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    if (this.status != [unknown enum variant]) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "progress"});
      // alloc_array@333
      if (inf.inf != null) {
      }
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("progress-time", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "progress"});
      this.progress = tmp.obj;
    }
    if (this.status == [unknown enum variant]) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "done"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "actions"});
    if (this.status == [unknown enum variant]) {
      // alloc_array@333
      // get_where@1743
      alloc_array([missing expr], 1)[0] = get_where(recipe.craft).props.craftAction;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "study"});
      this.study = tmp.obj;
      // closure : onStudy@26228
      tmp.obj.onClick = this.onStudy;
    }
    if (this.status == [unknown enum variant]) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "StudyClaim";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure : onClaim@26229
      tmp.obj.onClick = this.onClaim;
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Leave";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure : <none>@26716
    tmp.obj.onClick = this.<none>;
    // enumConstructor@16378
    // toLowerCase@1
    // setClassKind@3806
    this.dom.setClassKind("status", enumConstructor(this.status).toLowerCase());
    // updatePreview@26227
    this.updatePreview();
  }

  function updatePreview() {
    // get_game@8357
    // getScienceStatus@11409
    var inf = this.get_game().me.progress.getScienceStatus(this.recipe.item);
    if (this.study != null) {
      // get_game@8357
      if (this.recipe.item == null) {
      } else {
        // getCache@17608
      }
      // consumableCount@7141
      if (inf != null) {
      }
      if (null != null) {
      }
      if (null <= this.get_game().me.storage.consumableCount(getCache(this.recipe.item))) {
      }
      // set_enable@8663
    }
    if (this.progress != null) {
      // set_current@23108
    }
    if (this.status != inf.status) {
      // getWindow@8358
      this.getWindow(null).lineHeight();
    }
  }

  function onStudy() {
    // get_game@8357
    // closure : <none>@26717
    // queueStudy@11542
    this.get_game().me.progress.queueStudy(this.recipe.craft.id, this.<none>);
  }

  function onClaim() {
    // get_game@8357
    // closure : <none>@26718
    // claimStudy@11543
    this.get_game().me.progress.claimStudy(this.recipe.item, this.<none>);
    // loadCache@11798
    // fromPrefabRes@21634
    // playFx@5432
    // get_game@8357
    // loadCache@11798
    // fromPrefabRes@21634
    // getFxHandler@13153
    var fx = this.get_game().fx.getFxHandler(this.elt, fromPrefabRes(get_loader().loadCache("assets/fx/Laboratory/Labo_Result.fx", hrt.prefab.$Resource)));
    if (fx != null) {
      // alloc_bytes@14396
      alloc_bytes(8)[0 << 3] = 1;
      0++;
      // allocF64@57
      var a = allocF64(alloc_bytes(8), 1);
      // get_game@8357
      // closure capture
      <construct0>().0 = fx;
      // closure capture
      <construct0>().1 = a;
      // closure : <none>@26719
      // waitUntil@10278
      this.get_game().globalEvents.waitUntil((dt: other, _: Float) -> {
        if (dt.1.length <= 0) {
        }
        if (dt.1.length <= 0) {
          // __expand@196
          dt.1.__expand(0);
        }
        dt.1.bytes[0 << 3] = dt.1.bytes[0 << 3] - reg1;
        if (dt.1.length <= 0) {
        }
        // setParameter@6019
        dt.0.setParameter("Fade_Item", dt.1.bytes[0 << 3]);
        if (dt.1.length <= 0) {
        }
        if (dt.1.bytes[0 << 3] > 0) {
          // isRemoved@6023
        }
        if (!dt.0.isRemoved()) {
        }
        return true;
      });
      // get_game@8357
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = fx;
      // closure : <none>@26720
      // wait@10277
      this.get_game().globalEvents.wait(0.5, (_: other) -> {
        // alloc_bytes@14396
        alloc_bytes(8)[0 << 3] = 1;
        0++;
        // allocF64@57
        var a = allocF64(alloc_bytes(8), 1);
        // get_game@8357
        // closure capture
        <construct0>().0 = reg0.1;
        // closure capture
        <construct0>().1 = a;
        // closure : <none>@26721
        // waitUntil@10278
        reg0.0.get_game().globalEvents.waitUntil((dt: other, _: Float) -> {
          if (dt.1.length <= 0) {
          }
          if (dt.1.length <= 0) {
            // __expand@196
            dt.1.__expand(0);
          }
          dt.1.bytes[0 << 3] = dt.1.bytes[0 << 3] - reg1;
          if (dt.1.length <= 0) {
          }
          // setParameter@6019
          dt.0.setParameter("Fade_Projector", dt.1.bytes[0 << 3]);
          if (dt.1.length <= 0) {
          }
          if (dt.1.bytes[0 << 3] > 0) {
            // isRemoved@6023
          }
          if (dt.0.isRemoved()) {
            // remove@6022
            dt.0.remove(null);
            return true;
          }
          return false;
        });
      });
    }
  }
}

static function <none>(_: other): Bool {
  return true;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(_: ui.win.elt.RecipesView) {
  // updateRecipes@26213
  reg0.updateRecipes();
}

static function <none>(recipe: other, _: other): Bool {
  // getCategory@26216
  var type = recipe.1.getCategory(reg1);
  while (type != null) {
    if (type == recipe.0) {
      return true;
    }
    // get_parent@1599
    type = get_parent(type);
  }
  return false;
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.RecipesView {
  return new ui.win.elt.RecipesView@18069(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: ui.win.elt.ScienceStudyView) {
  // getWindow@8358
  if (reg0.getWindow(null) != null) {
    if (reg0.getWindow(null).parent != null) {
      reg0.getWindow(null).parent.visible(reg0.getWindow(null));
    }
  }
}

static function <none>(ok: ui.win.elt.ScienceStudyView, _: Bool) {
  if (reg1) {
    // getWindow@8358
    if (ok.getWindow(null) != null) {
      if (ok.getWindow(null).parent != null) {
        ok.getWindow(null).parent.visible(ok.getWindow(null));
      }
    }
  } else {
    // getWindow@8358
    ok.getWindow(null).lineHeight();
  }
}

static function <none>(_: ui.win.elt.ScienceStudyView, _: Bool) {
  // getWindow@8358
  _.getWindow(null).lineHeight();
}

static function <none>(dt: other, _: Float): Bool {
  if (dt.1.length <= 0) {
  }
  if (dt.1.length <= 0) {
    // __expand@196
    dt.1.__expand(0);
  }
  dt.1.bytes[0 << 3] = dt.1.bytes[0 << 3] - reg1;
  if (dt.1.length <= 0) {
  }
  // setParameter@6019
  dt.0.setParameter("Fade_Item", dt.1.bytes[0 << 3]);
  if (dt.1.length <= 0) {
  }
  if (dt.1.bytes[0 << 3] > 0) {
    // isRemoved@6023
  }
  if (!dt.0.isRemoved()) {
  }
  return true;
}

static function <none>(dt: other, _: Float): Bool {
  if (dt.1.length <= 0) {
  }
  if (dt.1.length <= 0) {
    // __expand@196
    dt.1.__expand(0);
  }
  dt.1.bytes[0 << 3] = dt.1.bytes[0 << 3] - reg1;
  if (dt.1.length <= 0) {
  }
  // setParameter@6019
  dt.0.setParameter("Fade_Projector", dt.1.bytes[0 << 3]);
  if (dt.1.length <= 0) {
  }
  if (dt.1.bytes[0 << 3] > 0) {
    // isRemoved@6023
  }
  if (dt.0.isRemoved()) {
    // remove@6022
    dt.0.remove(null);
    return true;
  }
  return false;
}

static function <none>(_: other) {
  // alloc_bytes@14396
  alloc_bytes(8)[0 << 3] = 1;
  0++;
  // allocF64@57
  var a = allocF64(alloc_bytes(8), 1);
  // get_game@8357
  // closure capture
  <construct0>().0 = reg0.1;
  // closure capture
  <construct0>().1 = a;
  // closure : <none>@26721
  // waitUntil@10278
  reg0.0.get_game().globalEvents.waitUntil((dt: other, _: Float) -> {
    if (dt.1.length <= 0) {
    }
    if (dt.1.length <= 0) {
      // __expand@196
      dt.1.__expand(0);
    }
    dt.1.bytes[0 << 3] = dt.1.bytes[0 << 3] - reg1;
    if (dt.1.length <= 0) {
    }
    // setParameter@6019
    dt.0.setParameter("Fade_Projector", dt.1.bytes[0 << 3]);
    if (dt.1.length <= 0) {
    }
    if (dt.1.bytes[0 << 3] > 0) {
      // isRemoved@6023
    }
    if (dt.0.isRemoved()) {
      // remove@6022
      dt.0.remove(null);
      return true;
    }
    return false;
  });
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.ScienceStudyView {
  return new ui.win.elt.ScienceStudyView@18072(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(recipe: ui.win.elt.ScienceView, _: other) {
  // selectRecipe@26223
  recipe.selectRecipe(reg1);
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.SelectedScienceRecipe {
  return new ui.win.elt.SelectedScienceRecipe@18071(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

