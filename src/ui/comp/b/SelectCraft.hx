// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.b.$SelectCraft extends hl.Class {
  var ref: domkit.CompSelectCraft;

  dynamic function __constructor__(_: ent.b.Factory) {
    this.factory = f;
    // getBlueprint@21511
    var blueprint = f.getBlueprint();
    if (blueprint != null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = blueprint;
      // <none>@334
    } else {
      // alloc_array@333
      // <none>@334
    }
    this.blueprints = <none>(alloc_array([missing expr], 0));
    // getRecipes@23245
    var recipes = this.getRecipes();
    var row = new haxe.iterators.ArrayIterator@8845([missing expr]);
    while (row.hasNext()) {
      row = row.next();
      var bpCraft = row.it.<field4>();
      if (bpCraft != null) {
        // isCraftCompatible@21512
        if (this.factory.isCraftCompatible(bpCraft)) {
          // indexOf@75
          if (0 > recipes.indexOf(bpCraft.id, null)) {
            // push@64
          }
        }
      }
    }
    // __constructor__@10257
    __constructor__(this);
    // addClass@3794
    this.dom.addClass("select-window");
  }
}

class ui.comp.b.SelectCraft extends ui.Window {
  var factory: ent.b.Factory;
  var blueprints: hl.types.ArrayObj;
  var recipes: ui.comp.RecipesList;
  static var ref: domkit.CompSelectCraft;

  static function __constructor__(f: ui.comp.b.SelectCraft, _: ent.b.Factory) {
    this.factory = f;
    // getBlueprint@21511
    var blueprint = f.getBlueprint();
    if (blueprint != null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = blueprint;
      // <none>@334
    } else {
      // alloc_array@333
      // <none>@334
    }
    this.blueprints = <none>(alloc_array([missing expr], 0));
    // getRecipes@23245
    var recipes = this.getRecipes();
    var row = new haxe.iterators.ArrayIterator@8845([missing expr]);
    while (row.hasNext()) {
      row = row.next();
      var bpCraft = row.it.<field4>();
      if (bpCraft != null) {
        // isCraftCompatible@21512
        if (this.factory.isCraftCompatible(bpCraft)) {
          // indexOf@75
          if (0 > recipes.indexOf(bpCraft.id, null)) {
            // push@64
          }
        }
      }
    }
    // __constructor__@10257
    __constructor__(this);
    // addClass@3794
    this.dom.addClass("select-window");
  }

  function getRecipes(): hl.types.ArrayObj {
    // get_game@8357
    // getKnownCrafts@11378
    var crafts = this.get_game().me.progress.getKnownCrafts(null, false);
    // closure : isCraftCompatible@21512
    // alloc_array@333
    // <none>@334
    while (crafts.length > 0) {
      if (crafts.length <= 0) {
      }
      0++;
      if (this.factory.isCraftCompatible(crafts.array[0])) {
        // push@64
      }
    }
    crafts = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    while (crafts.length > 0) {
      if (crafts.length <= 0) {
        var c = null;
      }
      c = crafts.array[0];
      0++;
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function init() {
    // init@10236
    this.init();
    this.recipes = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("select-craft", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("select-craft", null);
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
    // set_text@8414
    // alloc_array@333
    // closure : getRecipes@23245
    alloc_array([missing expr], 3)[0] = this.getRecipes;
    alloc_array([missing expr], 3)[1] = this.blueprints;
    alloc_array([missing expr], 3)[2] = this.factory;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("recipes-list", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), {id: "recipes"});
    this.recipes = tmp.obj;
    // set_enableModal@10234
    // set_enableClose@10232
  }
}

