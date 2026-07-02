// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.StatsView extends ui.comp.Element {
  var context: Int;
  var bindableAttrComps: hl.types.ArrayObj;
  var catElements: haxe.ds.StringMap;
  var listContainer: h2d.Flow;
  static var ref: domkit.CompStatsView;

  dynamic function specialStats() {}

  dynamic function getAttribute(_: <none>): Float {
    return 0;
  }

  static function __constructor__(context: ui.comp.StatsView, parent: Int, _: h2d.Object) {
    if (this.getAttribute == null) {
      // closure : getAttribute@15457
      this.getAttribute = this.getAttribute;
    }
    if (this.specialStats == null) {
      // closure : specialStats@15464
      this.specialStats = this.specialStats;
    }
    this.catElements = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.bindableAttrComps = <none>(alloc_array([missing expr], 0));
    this.context = context;
    // __constructor__@8666
    __constructor__(this, parent);
    this.listContainer = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("stats-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("stats-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gscroll items";
    new dynobj@10325()["id"] = "listContainer";
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.listContainer = tmp1.obj;
  }

  function hasAnyAttributeInCategory(_: other): Bool {
    while (statCategory.content.length > 0) {
      reg4++;
      if (statCategory.content.length <= 0) {
        var line = null;
      }
      line = statCategory.content.array[0];
      // get_maxAttribute@1672
      var statValue = this.getAttribute(get_maxAttribute(line).id);
      if (statValue <= 0) {
      }
      if (line.alwaysShow) {
        return true;
      }
    }
    return false;
  }

  function refresh() {
    // removeChildren@8328
    this.listContainer.removeChildren();
    while ($Data.statCategory.all.length > 0) {
      reg9++;
      if ($Data.statCategory.all.length <= 0) {
        var statCategory = null;
      }
      statCategory = $Data.statCategory.all.array[0];
      if (statCategory.props.context && 1 << this.context == 0) {
        continue;
      }
      // hasAnyAttributeInCategory@15458
      if (!reg1.hasAnyAttributeInCategory(statCategory)) {
        continue;
      }
      var catDropdown = new ui.comp.Dropdown@12678(statCategory.name, this.listContainer);
      var catList = new ui.comp.Element@1100(this.listContainer);
      // addClass@3794
      catList.dom.addClass("gbiglist");
      // set@533
      this.catElements.set(statCategory.id, {content: catList, dropdown: catDropdown});
      while (statCategory.content.length > 0) {
        reg10++;
        if (statCategory.content.length <= 0) {
          var line = null;
        }
        line = statCategory.content.array[0];
        // get_maxAttribute@1672
        var statValue = this.getAttribute(get_maxAttribute(line).id);
        if (statValue == 0) {
          if (!line.alwaysShow) {
            continue;
          }
        }
        // get_currentAttribute@1670
        if (get_currentAttribute(line) != null) {
          // get_currentAttribute@1670
          var currentValue = this.getAttribute(get_currentAttribute(line).id);
          var comp = new ui.comp.Attribute@2227(get_currentAttribute(line).id, currentValue, 0, catList);
          comp = new ui.comp.Attribute@2227(statValue);
          // get_currentAttribute@1670
          if (line.updatable) {
            // push@64
          }
          comp = new ui.comp.Attribute@2227(get_currentAttribute(line).id, statValue, this.bindableAttrComps.push({comp: comp, kind: get_currentAttribute(line).id}), catList);
          if (line.updatable) {
          }
        }
        comp = new ui.comp.Attribute@2227(get_currentAttribute(line).id, statValue, this.bindableAttrComps.push({comp: comp, kind: get_currentAttribute(line).id}), catList);
        if (line.updatable) {
        }
        if (line.alias != null) {
          comp = new ui.comp.Attribute@2227(line.alias);
        }
      }
    }
    this.specialStats();
  }

  function getCategoryElement(_: <none>): other {
    // get@532
    return this.catElements.get(statCategoryKind);
  }

  function setCategoryVisibility(b: <none>, _: Bool) {
    // get@532
    if (this.catElements.get(statCategoryKind) != null) {
      // set_visible@3102
    }
  }

  function isCategoryVisible(_: <none>): other {
    // get@532
    if (this.catElements.get(statCategoryKind) != null) {
      return this.catElements.get(statCategoryKind).dropdown.visible;
    }
    return null;
  }

  function getAttributeComponent(_: <none>): ui.comp.Attribute {
    if (this.catElements == null) {
    } else {
      if (this.catElements. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(this.catElements).hasNext()) {
      var k = new haxe.iterators.MapKeyValueIterator@12961(this.catElements).next().key;
      var cat = new haxe.iterators.MapKeyValueIterator@12961(this.catElements).next().value;
      // isCategoryVisible@15462
      if (!this.isCategoryVisible(k)) {
        continue;
      }
      while (cat.content.children.length > 0) {
        if (cat.content.children.length <= 0) {
          var c = null;
        }
        c = cat.content.children.array[0];
        0++;
        // check@14
        if (ui.comp.$Attribute.check(c)) {
          var att = c;
        }
        att = null;
        if (att != null) {
          // get_kind@14122
        }
        if (null == attributeKind) {
          return att;
        }
      }
    }
    return null;
  }

  function updateBindables() {
    while (this.bindableAttrComps.length > 0) {
      if (this.bindableAttrComps.length <= 0) {
        var b = null;
      }
      b = this.bindableAttrComps.array[0];
      0++;
      // set_value@14125
    }
  }
}

class ui.comp.$StatsView extends hl.Class {
  var ref: domkit.CompStatsView;

  dynamic function __constructor__(parent: Int, _: h2d.Object) {
    if (this.getAttribute == null) {
      // closure : getAttribute@15457
      this.getAttribute = this.getAttribute;
    }
    if (this.specialStats == null) {
      // closure : specialStats@15464
      this.specialStats = this.specialStats;
    }
    this.catElements = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.bindableAttrComps = <none>(alloc_array([missing expr], 0));
    this.context = context;
    // __constructor__@8666
    __constructor__(this, parent);
    this.listContainer = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("stats-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("stats-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gscroll items";
    new dynobj@10325()["id"] = "listContainer";
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.listContainer = tmp1.obj;
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.StatsView {
  return new ui.comp.StatsView@2935(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

