// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.debug.$VarWatcherEditCategoryComp extends hl.Class {
  var ref: domkit.CompVarWatcherEditCategoryComp;

  dynamic function __constructor__(cdata: shiro.debug.VarWatcherComp, parent: shiro.debug.CategoryData, _: h2d.Object) {
    this.varWatcher = varWatcher;
    this.cdata = cdata;
    // __constructor__@12288
    __constructor__(this, parent);
  }
}

class shiro.debug.$VarWatcherEditWatchComp extends hl.Class {
  var ref: domkit.CompVarWatcherEditWatchComp;

  dynamic function __constructor__(wdata: shiro.debug.VarWatcherComp, parent: shiro.debug.WatchData, _: h2d.Object) {
    this.varWatcher = varWatcher;
    this.wdata = wdata;
    // __constructor__@12288
    __constructor__(this, parent);
  }
}

class shiro.debug.$VarWatcherLineComp extends hl.Class {
  var ref: domkit.CompVarWatcherLineComp;

  dynamic function __constructor__(wdata: shiro.debug.VarWatcherComp, editMode: shiro.debug.WatchData, parent: Bool, _: h2d.Object) {
    this.varWatcher = varWatcher;
    this.wdata = wdata;
    // set_valid@12632
    // __constructor__@12300
    __constructor__(this, null, parent);
    // set_editMode@12633
    // refresh@12628
    this.refresh();
  }
}

class shiro.debug.$VarWatcherGenLineComp extends hl.Class {
  var ref: domkit.CompVarWatcherGenLineComp;

  dynamic function __constructor__(gdata: shiro.debug.VarWatcherComp, editMode: shiro.debug.GenWatchObj, parent: Bool, _: h2d.Object) {
    this.varWatcher = varWatcher;
    this.gdata = gdata;
    // __constructor__@12288
    __constructor__(this, parent);
    // set_editMode@12627
  }
}

class shiro.debug.$VarWatcherCategoryComp extends hl.Class {
  var ref: domkit.CompVarWatcherCategoryComp;

  dynamic function __constructor__(cdata: shiro.debug.VarWatcherComp, editMode: shiro.debug.CategoryData, parent: Bool, _: h2d.Object) {
    this.varWatcher = varWatcher;
    this.cdata = cdata;
    // isCategoryEnabled@27495
    this.enabled = isCategoryEnabled(cdata.id);
    // isCategoryExpanded@27496
    this.expanded = isCategoryExpanded(cdata.id);
    this.valid = true;
    this.editMode = editMode;
    // __constructor__@12288
    __constructor__(this, parent);
  }
}

class shiro.debug.$VarWatcherComp extends hl.Class {
  var ref: domkit.CompVarWatcherComp;

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@12288
    __constructor__(this, parent);
  }
}

class shiro.debug.$VarWatcherView extends hl.Class {
  var CSS: hxd.res.Resource;

  dynamic function __constructor__(style: h2d.Object, _: h2d.domkit.Style) {
    this.style = style;
    this.parent = parent;
    this.rootComp = new shiro.debug.VarWatcherComp@2353(parent);
    if (this.style != null) {
      // addObject@12397
      this.style.addObject(this.rootComp);
    }
    shiro.debug.$VarWatcher.activeView = shiro.debug.$VarWatcher.activeView + 1;
  }
}

class shiro.debug.VarWatcherView {
  var style: h2d.domkit.Style;
  var parent: h2d.Object;
  var rootComp: shiro.debug.VarWatcherComp;
  static var CSS: hxd.res.Resource;

  static function __constructor__(parent: shiro.debug.VarWatcherView, style: h2d.Object, _: h2d.domkit.Style) {
    this.style = style;
    this.parent = parent;
    this.rootComp = new shiro.debug.VarWatcherComp@2353(parent);
    if (this.style != null) {
      // addObject@12397
      this.style.addObject(this.rootComp);
    }
    shiro.debug.$VarWatcher.activeView = shiro.debug.$VarWatcher.activeView + 1;
  }

  function update(_: Float) {
    if (this.rootComp != null) {
      // refresh@12573
      this.rootComp.refresh();
    }
  }

  function dispose() {
    shiro.debug.$VarWatcher.activeView = shiro.debug.$VarWatcher.activeView - 1;
    if (this.style != null) {
      // removeObject@12398
      this.style.removeObject(this.rootComp);
    }
    this.style = null;
    this.parent = null;
    if (this.rootComp != null) {
      if (this.rootComp.editMode) {
        shiro.debug.$VarWatcher.inEditMode--;
        shiro.debug.$VarWatcher.inEditMode = shiro.debug.$VarWatcher.inEditMode;
      }
      if (this.rootComp != null) {
        if (this.rootComp.parent != null) {
          this.rootComp.parent.visible(this.rootComp);
        }
      }
    }
    this.rootComp = null;
  }
}

class shiro.debug.VarWatcherComp extends shiro.debug.DebugBaseComp {
  var categories: hl.types.ArrayObj;
  var editWindow: shiro.debug.VarWatcherEditWatchComp;
  var editCatWindow: shiro.debug.VarWatcherEditCategoryComp;
  var needReload: Bool;
  var editMode: Bool;
  var content: h2d.Flow;
  var editBtn: shiro.debug.DebugBaseInteractiveComp;
  var addWBtn: shiro.debug.DebugBaseInteractiveComp;
  var addCBtn: shiro.debug.DebugBaseInteractiveComp;
  var rootCategories: h2d.Flow;
  var rootAdd: h2d.Flow;
  var rootTooltip: h2d.Flow;
  static var ref: domkit.CompVarWatcherComp;

  static function __constructor__(parent: shiro.debug.VarWatcherComp, _: h2d.Object) {
    // __constructor__@12288
    __constructor__(this, parent);
  }

  function init() {
    // init@12286
    this.init();
    this.content = null;
    this.editBtn = null;
    this.addWBtn = null;
    this.addCBtn = null;
    this.rootCategories = null;
    this.rootAdd = null;
    this.rootTooltip = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("var-watcher-comp", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("var-watcher-comp", null);
    }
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "win-header"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "win-name"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // alloc_array@333
    if (this.editMode) {
    }
    alloc_array([missing expr], 1)[0] = "Edit";
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "button";
    new dynobj@10325()["id"] = "editBtn";
    // createNew@3842
    tmp = createNew("debug-base-interactive-comp", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.editBtn = tmp.obj;
    // closure : toggleEdit@12569
    tmp.obj.onClick = this.toggleEdit;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "+w";
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "button";
    new dynobj@10325()["id"] = "addWBtn";
    // createNew@3842
    tmp = createNew("debug-base-interactive-comp", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.addWBtn = tmp.obj;
    // closure : <none>@27540
    tmp.obj.onClick = this.<none>;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "+c";
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "button";
    new dynobj@10325()["id"] = "addCBtn";
    // createNew@3842
    tmp = createNew("debug-base-interactive-comp", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.addCBtn = tmp.obj;
    // closure : <none>@27541
    tmp.obj.onClick = this.<none>;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "rootCategories"});
    this.rootCategories = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "rootAdd"});
    this.rootAdd = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "rootTooltip"});
    this.rootTooltip = tmp.obj;
    // alloc_array@333
    // <none>@334
    this.categories = <none>(alloc_array([missing expr], 0));
    this.editWindow = null;
    this.editCatWindow = null;
    // set_visible@3102
    // set_visible@3102
    while (getCategories().length > 0) {
      if (getCategories().length <= 0) {
        var cdata = null;
      }
      cdata = getCategories().array[0];
      0++;
      var cat = new shiro.debug.VarWatcherCategoryComp@19606(this, cdata, this.editMode, this.rootCategories);
    }
  }

  function toggleEdit() {
    this.editMode = !this.editMode;
    if (this.editMode) {
    }
    // set_text@12299
    // set_visible@3102
    // set_visible@3102
    while (this.categories.length > 0) {
      if (this.categories.length <= 0) {
        var c = null;
      }
      c = this.categories.array[0];
      0++;
      // set_editMode@12624
    }
    if (!this.editMode) {
      shiro.debug.$VarWatcher.inEditMode--;
      shiro.debug.$VarWatcher.inEditMode = shiro.debug.$VarWatcher.inEditMode;
      shiro.debug.$VarWatcher.onEditEnd();
    } else {
      shiro.debug.$VarWatcher.inEditMode++;
      shiro.debug.$VarWatcher.inEditMode = shiro.debug.$VarWatcher.inEditMode;
    }
  }

  function openEditWatchWindow(_: shiro.debug.VarWatcherLineComp) {
    // closeEditWindows@12572
    this.closeEditWindows();
    if (line != null) {
    }
    this.editWindow = new shiro.debug.VarWatcherEditWatchComp@2354(this, null, this.rootAdd);
    var anchor = if (line != null) {
      line;
    } else {
      this.content;
    };
    var bounds = anchor.parentContainer(this.rootAdd, null);
    this.editWindow.posChanged = true;
    this.editWindow.x = bounds.xMax;
    this.editWindow.posChanged = true;
    this.editWindow.y = bounds.yMin;
  }

  function openEditCategoryWindow(_: shiro.debug.VarWatcherCategoryComp) {
    // closeEditWindows@12572
    this.closeEditWindows();
    if (cat != null) {
    }
    this.editCatWindow = new shiro.debug.VarWatcherEditCategoryComp@2362(this, null, this.rootAdd);
    var anchor = if (cat != null) {
      cat;
    } else {
      this.content;
    };
    var bounds = anchor.parentContainer(this.rootAdd, null);
    this.editCatWindow.posChanged = true;
    this.editCatWindow.x = bounds.xMax;
    this.editCatWindow.posChanged = true;
    this.editCatWindow.y = bounds.yMin;
  }

  function closeEditWindows() {
    if (this.editWindow != null) {
      if (this.editWindow != null) {
        if (this.editWindow.parent != null) {
          this.editWindow.parent.visible(this.editWindow);
        }
      }
      this.editWindow = null;
    }
    if (this.editCatWindow != null) {
      if (this.editCatWindow != null) {
        if (this.editCatWindow.parent != null) {
          this.editCatWindow.parent.visible(this.editCatWindow);
        }
      }
      this.editCatWindow = null;
    }
  }

  function refresh() {
    if (this.needReload) {
      this.needReload = false;
      // rebuild@12287
      this.rebuild();
      return;
    }
    while (this.categories.length > 0) {
      if (this.categories.length <= 0) {
        var c = null;
      }
      c = this.categories.array[0];
      0++;
      // refresh@12619
      c.refresh();
    }
  }

  function onDataChanged() {
    this.needReload = true;
  }
}

class shiro.debug.VarWatcherEditWatchComp extends shiro.debug.DebugBaseComp {
  var varWatcher: shiro.debug.VarWatcherComp;
  var wdata: shiro.debug.WatchData;
  var logicNameInput: shiro.debug.DebugBaseInputComp;
  var previewValueTxt: h2d.Text;
  var displayNameInput: shiro.debug.DebugBaseInputComp;
  var categoryIdInput: shiro.debug.DebugBaseSelectComp;
  var persistentInput: shiro.debug.DebugBaseInputCheckboxComp;
  static var ref: domkit.CompVarWatcherEditWatchComp;

  static function __constructor__(varWatcher: shiro.debug.VarWatcherEditWatchComp, wdata: shiro.debug.VarWatcherComp, parent: shiro.debug.WatchData, _: h2d.Object) {
    this.varWatcher = varWatcher;
    this.wdata = wdata;
    // __constructor__@12288
    __constructor__(this, parent);
  }

  function getCategories(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while (getCategories().length > 0) {
      if (getCategories().length <= 0) {
        var c = null;
      }
      c = getCategories().array[0];
      0++;
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function tryEvalLogicName() {
    if (this.previewValueTxt == null) {
      return;
    }
    try {
      // get_text@12306
      // eval@27529
      // format@27532
      var s = format(eval(this.logicNameInput.get_text()), null);
      // toggleClass@3797
      this.previewValueTxt.dom.toggleClass("invalid", false);
    }
    // caught@2493
    var e = caught(eval(this.logicNameInput.get_text()));
    if (true) {
      // string@388
      // __add__@21
      s = "" + string(e);
      // isOfType@387
      if (isOfType(this.previewValueTxt, h2d.$HtmlText)) {
        // htmlEscape@16268
        s = htmlEscape(s, null);
      }
      // toggleClass@3797
      this.previewValueTxt.dom.toggleClass("invalid", true);
    } else {
      throw eval(this.logicNameInput.get_text())
    }
  }

  function save() {
    // get_text@12306
    var logicName = if (this.logicNameInput.get_text() == "") {
      null;
    } else {
      // get_text@12306
      this.logicNameInput.get_text();
    };
    if (logicName != null) {
      // get_text@12306
      var displayName = if (this.displayNameInput.get_text() == "") {
        null;
      } else {
        // get_text@12306
        this.displayNameInput.get_text();
      };
      // get_text@12605
      var category = if (this.categoryIdInput.get_text() == "") {
        null;
      } else {
        // get_text@12605
        this.categoryIdInput.get_text();
      };
      // get_checked@12578
      var persistent = this.persistentInput.get_checked();
      var b = false;
      b = if (persistent) {
        // addWatch@27523
        b = addWatch(logicName, displayName, category, [unknown enum variant]);
        // removeWatch@27524
        var b2 = removeWatch(logicName, [unknown enum variant]);
        if (!b) {
        }
        if (!b2) {
        }
        true;
      } else {
        // addWatch@27523
        addWatch(logicName, displayName, category, [unknown enum variant]);
      };
      if (b) {
        // onDataChanged@12574
        this.varWatcher.onDataChanged();
      }
    }
    // close@12600
    this.close();
  }

  function close() {
    // closeEditWindows@12572
    this.varWatcher.closeEditWindows();
  }

  function delete() {
    // get_text@12306
    var logicName = if (this.logicNameInput.get_text() == "") {
      null;
    } else {
      // get_text@12306
      this.logicNameInput.get_text();
    };
    if (logicName == null) {
      return;
    }
    // removeWatch@27524
    // removeWatch@27524
    // onDataChanged@12574
    this.varWatcher.onDataChanged();
    // close@12600
    this.close();
  }

  function init() {
    // init@12286
    this.init();
    this.logicNameInput = null;
    this.previewValueTxt = null;
    this.displayNameInput = null;
    this.categoryIdInput = null;
    this.persistentInput = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("var-watcher-edit-watch-comp", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("var-watcher-edit-watch-comp", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = "Logic name";
    if (this.wdata != null) {
    }
    alloc_array([missing expr], 3)[1] = null;
    if (this.wdata == null) {
    }
    alloc_array([missing expr], 3)[2] = false;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("debug-base-input-comp", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), {id: "logicNameInput"});
    this.logicNameInput = tmp.obj;
    // closure : tryEvalLogicName@12598
    tmp.obj.onChange = this.tryEvalLogicName;
    if (this.wdata == null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "preview-value"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "previewValueTxt"});
      this.previewValueTxt = tmp.obj;
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "Display name";
    if (this.wdata != null) {
    }
    alloc_array([missing expr], 2)[1] = null;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("debug-base-input-comp", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "displayNameInput"});
    this.displayNameInput = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = "Category";
    if (this.wdata != null) {
    }
    alloc_array([missing expr], 4)[1] = null;
    // closure : getCategories@12597
    alloc_array([missing expr], 4)[2] = this.getCategories;
    alloc_array([missing expr], 4)[3] = this.varWatcher.rootTooltip;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("debug-base-select-comp", tmp, alloc(<none>(alloc_array([missing expr], 4)), true), {id: "categoryIdInput"});
    this.categoryIdInput = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Persistent";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("debug-base-input-checkbox-comp", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "persistentInput"});
    this.persistentInput = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "btns"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Confirm";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("debug-base-interactive-comp", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "button confirm-btn"});
    // closure : save@12599
    tmp.obj.onClick = this.save;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Cancel";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("debug-base-interactive-comp", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "button cancel-btn"});
    // closure : close@12600
    tmp.obj.onClick = this.close;
    if (this.wdata != null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "Delete";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("debug-base-interactive-comp", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "button delete-btn"});
      // closure : delete@12601
      tmp.obj.onClick = this.delete;
    }
  }
}

class shiro.debug.VarWatcherEditCategoryComp extends shiro.debug.DebugBaseComp {
  var varWatcher: shiro.debug.VarWatcherComp;
  var cdata: shiro.debug.CategoryData;
  var idInput: shiro.debug.DebugBaseInputComp;
  var displayNameInput: shiro.debug.DebugBaseInputComp;
  var conditionInput: shiro.debug.DebugBaseInputComp;
  var persistentInput: shiro.debug.DebugBaseInputCheckboxComp;
  static var ref: domkit.CompVarWatcherEditCategoryComp;

  static function __constructor__(varWatcher: shiro.debug.VarWatcherEditCategoryComp, cdata: shiro.debug.VarWatcherComp, parent: shiro.debug.CategoryData, _: h2d.Object) {
    this.varWatcher = varWatcher;
    this.cdata = cdata;
    // __constructor__@12288
    __constructor__(this, parent);
  }

  function save() {
    // get_text@12306
    var id = if (this.idInput.get_text() == "") {
      null;
    } else {
      // get_text@12306
      this.idInput.get_text();
    };
    if (id != null) {
      // get_text@12306
      var displayName = if (this.displayNameInput.get_text() == "") {
        null;
      } else {
        // get_text@12306
        this.displayNameInput.get_text();
      };
      // get_text@12306
      var condition = if (this.conditionInput.get_text() == "") {
        null;
      } else {
        // get_text@12306
        this.conditionInput.get_text();
      };
      // get_checked@12578
      var persistent = this.persistentInput.get_checked();
      var b = false;
      b = if (persistent) {
        // addCategory@27521
        b = addCategory(id, displayName, condition, [unknown enum variant]);
        // removeCategory@27522
        var b2 = removeCategory(id, [unknown enum variant]);
        if (!b) {
        }
        if (!b2) {
        }
        true;
      } else {
        // addCategory@27521
        addCategory(id, displayName, condition, [unknown enum variant]);
      };
      if (b) {
        // onDataChanged@12574
        this.varWatcher.onDataChanged();
      }
    }
    // close@12576
    this.close();
  }

  function close() {
    // closeEditWindows@12572
    this.varWatcher.closeEditWindows();
  }

  function init() {
    // init@12286
    this.init();
    this.idInput = null;
    this.displayNameInput = null;
    this.conditionInput = null;
    this.persistentInput = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("var-watcher-edit-category-comp", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("var-watcher-edit-category-comp", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = "Id";
    if (this.cdata != null) {
    }
    alloc_array([missing expr], 3)[1] = null;
    if (this.cdata == null) {
    }
    alloc_array([missing expr], 3)[2] = false;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("debug-base-input-comp", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), {id: "idInput"});
    this.idInput = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "Display name";
    if (this.cdata != null) {
    }
    alloc_array([missing expr], 2)[1] = null;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("debug-base-input-comp", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "displayNameInput"});
    this.displayNameInput = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "Condition";
    if (this.cdata != null) {
    }
    alloc_array([missing expr], 2)[1] = null;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("debug-base-input-comp", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "conditionInput"});
    this.conditionInput = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Persistent";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("debug-base-input-checkbox-comp", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "persistentInput"});
    this.persistentInput = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "btns"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Confirm";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("debug-base-interactive-comp", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "button confirm-btn"});
    // closure : save@12575
    tmp.obj.onClick = this.save;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Cancel";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("debug-base-interactive-comp", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "button cancel-btn"});
    // closure : close@12576
    tmp.obj.onClick = this.close;
  }
}

class shiro.debug.VarWatcherCategoryComp extends shiro.debug.DebugBaseComp {
  var varWatcher: shiro.debug.VarWatcherComp;
  var cdata: shiro.debug.CategoryData;
  var enabled: Bool;
  var expanded: Bool;
  var valid: Bool;
  var editMode: Bool;
  var linesData: hl.types.ArrayObj;
  var lines: hl.types.ArrayObj;
  var genLines: hl.types.ArrayObj;
  var editBtns: h2d.Flow;
  var expandBtnTxt: h2d.Text;
  var varList: h2d.Flow;
  static var ref: domkit.CompVarWatcherCategoryComp;

  static function __constructor__(varWatcher: shiro.debug.VarWatcherCategoryComp, cdata: shiro.debug.VarWatcherComp, editMode: shiro.debug.CategoryData, parent: Bool, _: h2d.Object) {
    this.varWatcher = varWatcher;
    this.cdata = cdata;
    // isCategoryEnabled@27495
    this.enabled = isCategoryEnabled(cdata.id);
    // isCategoryExpanded@27496
    this.expanded = isCategoryExpanded(cdata.id);
    this.valid = true;
    this.editMode = editMode;
    // __constructor__@12288
    __constructor__(this, parent);
  }

  function init() {
    // init@12286
    this.init();
    this.editBtns = null;
    this.expandBtnTxt = null;
    this.varList = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("var-watcher-category-comp", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("var-watcher-category-comp", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("debug-base-interactive-comp", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    if (this.valid) {
    }
    // __add__@21
    // appendClasses@3805
    tmp.appendClasses("cat-header" + " invalid", null);
    // closure : toggleExpand@12618
    tmp.obj.onClick = this.toggleExpand;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cat-name"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // getName@12617
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "edit-btns";
    new dynobj@10325()["id"] = "editBtns";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.editBtns = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("debug-base-checkbox-comp", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "button"});
    // set_checked@12585
    // closure : <none>@27497
    tmp.obj.onChange = this.<none>;
    tmp.obj.propagateOver = true;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "E";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("debug-base-interactive-comp", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "button"});
    // closure : edit@12620
    tmp.obj.onClick = this.edit;
    tmp.obj.propagateOver = true;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "expand-btn"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "expandBtnTxt"});
    this.expandBtnTxt = tmp.obj;
    if (this.expanded) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "var-list";
      new dynobj@10325()["id"] = "varList";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.varList = tmp.obj;
    }
    // getVariablesByCategoryId@27498
    this.linesData = getVariablesByCategoryId(this.cdata.id);
    if (this.expanded) {
    } else {
      // itos@24
      // __alloc__@16
      // __add__@21
    }
    // alloc_array@333
    // <none>@334
    this.lines = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.genLines = <none>(alloc_array([missing expr], 0));
    if (this.expanded) {
      while (this.linesData.length > 0) {
        if (this.linesData.length <= 0) {
          var wdata = null;
        }
        wdata = this.linesData.array[0];
        0++;
        // check@14
        if (shiro.debug.$GenWatchObj.check(wdata)) {
          var gdata = wdata;
        }
        gdata = null;
        if (gdata != null) {
          var wline = new shiro.debug.VarWatcherGenLineComp@19612(this.varWatcher, gdata, this.editMode, this.varList);
        }
        wline = new shiro.debug.VarWatcherLineComp@19613(this.varWatcher, wdata, this.editMode, this.varList);
      }
    }
  }

  function getName(): <none> {
    if (this.cdata.displayName != null) {
      return this.cdata.displayName;
    }
    return this.cdata.id;
  }

  function toggleExpand() {
    // set_expanded@12622
  }

  function refresh() {
    if (!this.editMode) {
    }
    if (this.enabled) {
      // isConditionValid@12590
      // set_valid@12623
    }
    if (!this.editMode) {
      if (this.enabled) {
        if (this.valid) {
        }
      }
    }
    if (this.linesData.length <= 0) {
    }
    // set_visible@3102
    if (!this.visible) {
      return;
    }
    while (this.lines.length > 0) {
      if (this.lines.length <= 0) {
        var wline = null;
      }
      wline = this.lines.array[0];
      0++;
      // refresh@12628
      wline.refresh();
    }
    while (this.genLines.length > 0) {
      if (this.genLines.length <= 0) {
        var gline = null;
      }
      gline = this.genLines.array[0];
      0++;
      // refresh@12626
      gline.refresh();
    }
  }

  function edit() {
    if (!this.editMode) {
      return;
    }
    // openEditCategoryWindow@12571
    this.varWatcher.openEditCategoryWindow(this);
  }

  function set_enabled(_: Bool): Bool {
    // toggleCategoryEnabled@27499
    this.enabled = b;
    return b;
  }

  function set_expanded(_: Bool): Bool {
    if (this.expanded != b) {
      this.expanded = b;
      // toggleCategoryExpanded@27500
      // rebuild@12287
      this.rebuild();
    }
    return this.expanded;
  }

  function set_valid(_: Bool): Bool {
    if (this.valid != b) {
      this.valid = b;
      // rebuild@12287
      this.rebuild();
    }
    return this.valid;
  }

  function set_editMode(_: Bool): Bool {
    if (this.editMode != b) {
      this.editMode = b;
      while (this.lines.length > 0) {
        if (this.lines.length <= 0) {
          var wline = null;
        }
        wline = this.lines.array[0];
        0++;
        // set_editMode@12633
      }
      while (this.genLines.length > 0) {
        if (this.genLines.length <= 0) {
          var gline = null;
        }
        gline = this.genLines.array[0];
        0++;
        // set_editMode@12627
      }
    }
    return this.editMode;
  }
}

class shiro.debug.VarWatcherGenLineComp extends shiro.debug.DebugBaseComp {
  var varWatcher: shiro.debug.VarWatcherComp;
  var gdata: shiro.debug.GenWatchObj;
  var editMode: Bool;
  var lines: hl.types.ArrayObj;
  var unknownWdata: shiro.debug.WatchData;
  static var ref: domkit.CompVarWatcherGenLineComp;

  static function __constructor__(varWatcher: shiro.debug.VarWatcherGenLineComp, gdata: shiro.debug.VarWatcherComp, editMode: shiro.debug.GenWatchObj, parent: Bool, _: h2d.Object) {
    this.varWatcher = varWatcher;
    this.gdata = gdata;
    // __constructor__@12288
    __constructor__(this, parent);
    // set_editMode@12627
  }

  function init() {
    // init@12286
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("var-watcher-gen-line-comp", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("var-watcher-gen-line-comp", null);
    }
    // alloc_array@333
    // <none>@334
    this.lines = <none>(alloc_array([missing expr], 0));
    // getValuesCount@9408
    var gdataCount = this.gdata.getValuesCount();
    if (gdataCount <= 0) {
      if (this.unknownWdata == null) {
        this.unknownWdata = new shiro.debug.GenWatchData@19655(this.gdata.logicName, this.gdata.displayName, this.gdata.category);
      }
      var unknownLine = new shiro.debug.VarWatcherLineComp@19613(this.varWatcher, this.unknownWdata, false, this);
    } else {
      while (gdataCount > 0) {
        var i = 0;
        i++;
        var wline = new shiro.debug.VarWatcherLineComp@19613(this.varWatcher, new shiro.debug.GenWatchData@19655(this.gdata.logicName, this.gdata.displayName, this.gdata.category), false, this);
      }
    }
  }

  function refresh() {
    if (!this.editMode) {
    }
    if (this.lines.length <= 0) {
    }
    // set_visible@3102
    // getValuesCount@9408
    if (this.lines.length == this.gdata.getValuesCount()) {
      while (this.lines.length > 0) {
        if (this.lines.length <= 0) {
          var wline = null;
        }
        wline = this.lines.array[0];
        0++;
        // refresh@12628
        wline.refresh();
      }
    } else {
      // rebuild@12287
      this.rebuild();
    }
  }

  function set_editMode(_: Bool): Bool {
    if (this.editMode != b) {
      this.editMode = b;
      if (!this.editMode) {
      }
      if (this.lines.length <= 0) {
      }
      // set_visible@3102
    }
    return this.editMode;
  }
}

class shiro.debug.VarWatcherLineComp extends shiro.debug.DebugBaseInteractiveComp {
  var varWatcher: shiro.debug.VarWatcherComp;
  var wdata: shiro.debug.WatchData;
  var valid: Bool;
  var editMode: Bool;
  var varValueTxt: h2d.Text;
  var editBtn: h2d.Flow;
  static var ref: domkit.CompVarWatcherLineComp;

  static function __constructor__(varWatcher: shiro.debug.VarWatcherLineComp, wdata: shiro.debug.VarWatcherComp, editMode: shiro.debug.WatchData, parent: Bool, _: h2d.Object) {
    this.varWatcher = varWatcher;
    this.wdata = wdata;
    // set_valid@12632
    // __constructor__@12300
    __constructor__(this, null, parent);
    // set_editMode@12633
    // refresh@12628
    this.refresh();
  }

  function refresh() {
    if (this.varValueTxt != null) {
      // getVarValue@12630
    }
  }

  function getVarName(): <none> {
    if (this.wdata.displayName != null) {
      return this.wdata.displayName;
    }
    return this.wdata.logicName;
  }

  function getVarValue(): <none> {
    try {
      var s = this.wdata.logicName();
      // set_valid@12632
      return s;
    }
    // caught@2493
    var e = caught([missing expr]);
    if (true) {
      // set_valid@12632
      // string@388
      // __add__@21
      return "" + string(e);
    }
    throw [missing expr]
  }

  function edit() {
    if (!this.editMode) {
      return;
    }
    // openEditWatchWindow@12570
    this.varWatcher.openEditWatchWindow(this);
  }

  function set_valid(_: Bool): Bool {
    if (b != this.valid) {
      this.valid = b;
      if (this.varValueTxt != null) {
        // toggleClass@3797
        this.varValueTxt.dom.toggleClass("invalid", !this.valid);
      }
    }
    return this.valid;
  }

  function set_editMode(_: Bool): Bool {
    if (this.editMode != b) {
      this.editMode = b;
    }
    return this.editMode;
  }

  function init() {
    // init@12294
    this.init();
    this.varValueTxt = null;
    this.editBtn = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("var-watcher-line-comp", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("var-watcher-line-comp", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "var-name"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // getVarName@12629
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "var-value"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "varValueTxt"});
    this.varValueTxt = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "edit-btn";
    new dynobj@10325()["id"] = "editBtn";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.editBtn = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "E";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("debug-base-interactive-comp", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "button"});
    // closure : edit@12631
    tmp.obj.onClick = this.edit;
    tmp.obj.propagateOver = true;
  }
}

static function <none>(b: shiro.debug.VarWatcherCategoryComp, _: Bool) {
  // set_enabled@12621
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.VarWatcherCategoryComp {
  return new shiro.debug.VarWatcherCategoryComp@19606(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: shiro.debug.VarWatcherComp) {
  // openEditWatchWindow@12570
  reg0.openEditWatchWindow(null);
}

static function <none>(_: shiro.debug.VarWatcherComp) {
  // openEditCategoryWindow@12571
  reg0.openEditCategoryWindow(null);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.VarWatcherComp {
  return new shiro.debug.VarWatcherComp@2353(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.VarWatcherEditCategoryComp {
  return new shiro.debug.VarWatcherEditCategoryComp@2362(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.VarWatcherEditWatchComp {
  return new shiro.debug.VarWatcherEditWatchComp@2354(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.VarWatcherGenLineComp {
  return new shiro.debug.VarWatcherGenLineComp@19612(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.VarWatcherLineComp {
  return new shiro.debug.VarWatcherLineComp@19613(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

