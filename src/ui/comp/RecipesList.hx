// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$RecipesList extends hl.Class {
  var ref: domkit.CompRecipesList;

  dynamic function __constructor__(blueprints: Function, factory: hl.types.ArrayObj, parent: ent.b.Factory, _: h2d.Object) {
    if (this.onSelectRecipe == null) {
      // closure : onSelectRecipe@21591
      this.onSelectRecipe = this.onSelectRecipe;
    }
    if (this.onSelectBlueprint == null) {
      // closure : onSelectBlueprint@21592
      this.onSelectBlueprint = this.onSelectBlueprint;
    }
    this.getRecipes = getRecipes;
    this.factory = factory;
    if (blueprints != null) {
    } else {
      // alloc_array@333
      // <none>@334
    }
    this.blueprints = <none>(alloc_array([missing expr], 0));
    // getAllRecipes@21595
    // __constructor__@15518
    __constructor__(this, this.getAllRecipes(), parent);
    // set_selectable@15477
    // get@532
    // closure : <none>@26195
    if ((_: <none>) -> {
      return true;
    } == null) {
    } else {
      // closure : <none>@26196
    }
    // addCustomCategory@15484
    this.addCustomCategory($Data.itemType.byId.get("Category_All"), (_: <none>) -> {
      return true;
    }.<none>);
    // closure capture
    <construct0>().0 = reg8;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@26197
    if ((c: other, _: <none>) -> {
      var bp = null;
      while (c.0.length > 0) {
        if (c.0.length <= 0) {
        }
        0++;
        if (c.0.array[0].<field4>().id == reg1) {
          bp = c.0.array[0];
          break;
        }
      }
      if (bp != null) {
        c.1.onSelectBlueprint(bp);
      } else {
        c.1.onSelectRecipe(reg1);
      }
    } == null) {
    } else {
      // closure : <none>@21642
    }
    this.onSelect = (c: other, _: <none>) -> {
      var bp = null;
      while (c.0.length > 0) {
        if (c.0.length <= 0) {
        }
        0++;
        if (c.0.array[0].<field4>().id == reg1) {
          bp = c.0.array[0];
          break;
        }
      }
      if (bp != null) {
        c.1.onSelectBlueprint(bp);
      } else {
        c.1.onSelectRecipe(reg1);
      }
    }.<none>;
    // rebuild@15483
    this.rebuild();
  }

  dynamic function getCraftItem(): other {
    // get_category@1745
    if (get_category(craft).props.flags && 1 << 6 != 0) {
      if (craft.inputs.length <= 0) {
      }
      // get_item@1805
      return get_item(craft.inputs.array[0]);
    }
    if (craft.outputs.length <= 0) {
    }
    // get_item@1800
    return get_item(craft.outputs.array[0]);
  }
}

class ui.comp.RecipesList extends ui.comp.FilteredView {
  var getRecipes: Function;
  var blueprints: hl.types.ArrayObj;
  var factory: ent.b.Factory;
  static var ref: domkit.CompRecipesList;

  dynamic function onSelectBlueprint(_: st.ItemBase) {}

  dynamic function onSelectRecipe(_: <none>) {}

  static function __constructor__(getRecipes: ui.comp.RecipesList, blueprints: Function, factory: hl.types.ArrayObj, parent: ent.b.Factory, _: h2d.Object) {
    if (this.onSelectRecipe == null) {
      // closure : onSelectRecipe@21591
      this.onSelectRecipe = this.onSelectRecipe;
    }
    if (this.onSelectBlueprint == null) {
      // closure : onSelectBlueprint@21592
      this.onSelectBlueprint = this.onSelectBlueprint;
    }
    this.getRecipes = getRecipes;
    this.factory = factory;
    if (blueprints != null) {
    } else {
      // alloc_array@333
      // <none>@334
    }
    this.blueprints = <none>(alloc_array([missing expr], 0));
    // getAllRecipes@21595
    // __constructor__@15518
    __constructor__(this, this.getAllRecipes(), parent);
    // set_selectable@15477
    // get@532
    // closure : <none>@26195
    if ((_: <none>) -> {
      return true;
    } == null) {
    } else {
      // closure : <none>@26196
    }
    // addCustomCategory@15484
    this.addCustomCategory($Data.itemType.byId.get("Category_All"), (_: <none>) -> {
      return true;
    }.<none>);
    // closure capture
    <construct0>().0 = reg8;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@26197
    if ((c: other, _: <none>) -> {
      var bp = null;
      while (c.0.length > 0) {
        if (c.0.length <= 0) {
        }
        0++;
        if (c.0.array[0].<field4>().id == reg1) {
          bp = c.0.array[0];
          break;
        }
      }
      if (bp != null) {
        c.1.onSelectBlueprint(bp);
      } else {
        c.1.onSelectRecipe(reg1);
      }
    } == null) {
    } else {
      // closure : <none>@21642
    }
    this.onSelect = (c: other, _: <none>) -> {
      var bp = null;
      while (c.0.length > 0) {
        if (c.0.length <= 0) {
        }
        0++;
        if (c.0.array[0].<field4>().id == reg1) {
          bp = c.0.array[0];
          break;
        }
      }
      if (bp != null) {
        c.1.onSelectBlueprint(bp);
      } else {
        c.1.onSelectRecipe(reg1);
      }
    }.<none>;
    // rebuild@15483
    this.rebuild();
  }

  static function getCraftItem(craft: other): other {
    // get_category@1745
    if (get_category(craft).props.flags && 1 << 6 != 0) {
      if (craft.inputs.length <= 0) {
      }
      // get_item@1805
      return get_item(craft.inputs.array[0]);
    }
    if (craft.outputs.length <= 0) {
    }
    // get_item@1800
    return get_item(craft.outputs.array[0]);
  }

  function init() {
    // init@15489
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("recipes-list", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("recipes-list", null);
    }
    // closure : <none>@26198
    // registerBind@8360
    this.registerBind(this.<none>);
    // updateRecipes@21594
    this.updateRecipes();
  }

  function updateRecipes() {
    // getAllRecipes@21595
    var recipes = this.getAllRecipes();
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

  function getAllRecipes(): hl.types.ArrayObj {
    var result = this.getRecipes();
    while (this.blueprints.length > 0) {
      if (this.blueprints.length <= 0) {
        var bp = null;
      }
      bp = this.blueprints.array[0];
      0++;
      // push@64
    }
    return result;
  }

  function hideItemCategory(): Bool {
    return false;
  }

  function get_showCategories(): Bool {
    // get_showCategories@15481
    if (this.get_showCategories()) {
      // get_length@552
    }
    if (this.categories.categories.get_length() > 2) {
    }
    return false;
  }

  function buildItem(_: Dynamic): ui.comp.Element {
    var craft = _tmp_craft;
    // get@532
    var inf = $Data.craft.byId.get(craft);
    // getCraftItem@21604
    if (getCraftItem(inf).id == null) {
    }
    // closure capture
    <construct0>().0 = inf;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@26199
    new ui.comp.ItemView@4323(null, null, null).getTipContent = (_: other) -> {
      return new ui.comp.tip.CraftTip@13687(reg0.0.id, reg0.1.factory, null);
    };
    return new ui.comp.ItemView@4323(null, null, null);
  }

  function getCategory(_: Dynamic): Dynamic {
    var craft = _tmp_craft;
    while (this.blueprints.length > 0) {
      if (this.blueprints.length <= 0) {
      }
      0++;
      if (this.blueprints.array[0].<field4>().id == craft) {
        break;
      }
    }
    if (this.blueprints.array[0] != null) {
      // get@532
      return $Data.itemType.byId.get("Category_Blueprint");
    }
    // get@532
    var inf = $Data.craft.byId.get(craft);
    // get_category@1745
    return get_category(inf);
  }

  function getCategoryFilter(_: Dynamic): Function {
    var cat = _tmp_cat;
    // closure capture
    <construct0>().0 = cat;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@26200
    if ((craft: other, _: <none>) -> {
      // getCategory@21599
      var type = craft.1.getCategory(reg1);
      while (type != null) {
        if (type == craft.0) {
          return true;
        }
        // get_parent@1599
        type = get_parent(type);
      }
      return false;
    } == null) {
    } else {
      // closure : <none>@26196
    }
    return (craft: other, _: <none>) -> {
      // getCategory@21599
      var type = craft.1.getCategory(reg1);
      while (type != null) {
        if (type == craft.0) {
          return true;
        }
        // get_parent@1599
        type = get_parent(type);
      }
      return false;
    }.<none>;
  }

  function getCategoryName(_: Dynamic): <none> {
    var cat = _tmp_cat;
    return cat.name;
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

static function <none>(_: <none>): Bool {
  return true;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(c: other, _: <none>) {
  var bp = null;
  while (c.0.length > 0) {
    if (c.0.length <= 0) {
    }
    0++;
    if (c.0.array[0].<field4>().id == reg1) {
      bp = c.0.array[0];
      break;
    }
  }
  if (bp != null) {
    c.1.onSelectBlueprint(bp);
  } else {
    c.1.onSelectRecipe(reg1);
  }
}

static function <none>(_: ui.comp.RecipesList) {
  // updateRecipes@21594
  reg0.updateRecipes();
}

static function <none>(_: other): h2d.Object {
  return new ui.comp.tip.CraftTip@13687(reg0.0.id, reg0.1.factory, null);
}

static function <none>(craft: other, _: <none>): Bool {
  // getCategory@21599
  var type = craft.1.getCategory(reg1);
  while (type != null) {
    if (type == craft.0) {
      return true;
    }
    // get_parent@1599
    type = get_parent(type);
  }
  return false;
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.RecipesList {
  return new ui.comp.RecipesList@13697(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

