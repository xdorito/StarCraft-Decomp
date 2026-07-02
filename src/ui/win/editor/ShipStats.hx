// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.editor.ShipStats extends ui.win.editor.UIElement {
  var lastGroup: ui.input.editor.GroupData;
  var shipPoints: ui.comp.FmtText;
  var statsView: ui.comp.StatsView;
  static var ref: domkit.CompShipStats;

  static function __constructor__(parent: ui.win.editor.ShipStats, _: h2d.Object) {
    // __constructor__@15450
    __constructor__(this, parent);
    this.shipPoints = null;
    this.statsView = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("ship-stats", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("ship-stats", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow subwin"});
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "ship-points"});
    this.shipPoints = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = 1;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("stats-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "statsView"});
    this.statsView = tmp.obj;
    // closure : <none>@26842
    this.statsView.getAttribute = this.<none>;
    // refresh@15459
    this.statsView.refresh();
  }

  function refresh() {
    // refresh@15459
    this.statsView.refresh();
    // syncVisibility@15454
    this.syncVisibility();
    // applyStyle@8359
    this.applyStyle(this);
  }

  function onModelChanged() {
    // get_editor@15445
    // getPointsValue@10813
    // set_text@8414
    // refresh@15451
    this.refresh();
    // syncErrors@15453
    this.syncErrors();
  }

  function syncErrors() {
    // iterator@537
    var cat = this.statsView.catElements.iterator();
    while (cat.hasNext()) {
      cat = cat.next();
      while (cat.content.children.length > 0) {
        if (cat.content.children.length <= 0) {
          var c = null;
        }
        c = cat.content.children.array[0];
        0++;
        // check@14
        if (ui.comp.$Attribute.check(c)) {
          var a = c;
        }
        a = null;
        if (a != null) {
          // removeClass@3796
          a.dom.removeClass("error");
          if (a.max != null) {
          }
          if (a.value <= a.max) {
            if (a.minValue != null) {
            }
            if (a.minValue <= a.value) {
            }
          }
          // toggleClass@3797
          a.dom.toggleClass("warning", true);
        }
      }
    }
    // get_editor@15445
    while (reg1.get_editor().currErrors.length > 0) {
      if (reg1.get_editor().currErrors.length <= 0) {
        var e = null;
      }
      e = reg1.get_editor().currErrors.array[0];
      0++;
      if (e.constructorIndex == 0) {
        var s = e.0;
        var st = e.1;
        var vars = e.2;
        if (st != null) {
          if (st.length == 8) {
            // string_compare@2484
          }
        }
        if (string_compare(st.bytes, "LowForce", st.length) != 0) {
          if (st != null) {
            if (st.length == 7) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(st.bytes, "LowHull", st.length) != 0) {
          if (st != null) {
            if (st.length == 12) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(st.bytes, "LowIntegrity", st.length) != 0) {
          if (st != null) {
            if (st.length == 16) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(st.bytes, "LowSystemSupport", st.length) != 0) {
          // getAttributeComponent@15463
          if (this.statsView.getAttributeComponent("EngineForce") != null) {
            // removeClass@3796
            this.statsView.getAttributeComponent("EngineForce").dom.removeClass("warning");
            // addClass@3794
            this.statsView.getAttributeComponent("EngineForce").dom.addClass("error");
          }
          // getAttributeComponent@15463
          if (this.statsView.getAttributeComponent("Hull") != null) {
            // removeClass@3796
            this.statsView.getAttributeComponent("Hull").dom.removeClass("warning");
            // addClass@3794
            this.statsView.getAttributeComponent("Hull").dom.addClass("error");
          }
          // getAttributeComponent@15463
          if (this.statsView.getAttributeComponent("Integrity") != null) {
            // removeClass@3796
            this.statsView.getAttributeComponent("Integrity").dom.removeClass("warning");
            // addClass@3794
            this.statsView.getAttributeComponent("Integrity").dom.addClass("error");
          }
        }
        // getAttributeComponent@15463
        if (this.statsView.getAttributeComponent("SystemSupport") != null) {
          // removeClass@3796
          this.statsView.getAttributeComponent("SystemSupport").dom.removeClass("warning");
          // addClass@3794
          this.statsView.getAttributeComponent("SystemSupport").dom.addClass("error");
        }
      }
    }
  }

  function syncVisibility() {
    // alloc_array@333
    // <none>@334
    while ($Data.statCategory.all.length > 0) {
      if ($Data.statCategory.all.length <= 0) {
      }
      0++;
      if ($Data.statCategory.all.array[0].props.context && 1 << this.statsView.context != 0) {
        // push@64
      }
    }
    var cats = <none>(alloc_array([missing expr], 0));
    while (cats.length > 0) {
      if (cats.length <= 0) {
        var c = null;
      }
      c = cats.array[0];
      0++;
      if (c.id != null) {
        if (c.id.length == 23) {
          // string_compare@2484
        }
      }
      if (string_compare(c.id.bytes, "ShipEditor_AssemblyView", c.id.length) != 0) {
        if (c.id != null) {
          if (c.id.length == 22) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(c.id.bytes, "ShipEditor_ToolsCommon", c.id.length) != 0) {
        var visible = false;
        // get_editor@15445
        if (reg1.get_editor().editMode == [unknown enum variant]) {
          // get_currGroup@15446
          if (reg1.get_currGroup() != null) {
            // getCategoryElement@15460
            if (this.statsView.getCategoryElement(c.id) != null) {
              var content = this.statsView.getCategoryElement(c.id).content;
            }
            content = null;
            if (content != null) {
              while (content.children.length > 0) {
                reg18++;
                if (content.children.length <= 0) {
                  c = null;
                }
                c = content.children.array[0];
                // check@14
                if (ui.comp.$Attribute.check(c)) {
                  var a = c;
                }
                a = null;
                if (a != null) {
                  // get_currGroup@15446
                  if (reg1.get_currGroup() != null) {
                  }
                  while (null.length > 0) {
                    if (null.length <= 0) {
                      var p = null;
                    }
                    p = null.array[0];
                    0++;
                    if (p.module != null) {
                      var it = p.module;
                    }
                    it = p.item;
                    // keys@536
                    var k = it.<field11>(null).keys();
                    while (k.hasNext()) {
                      k = k.next();
                      // get_kind@14122
                      if (a.get_kind() == k) {
                        visible = true;
                        break;
                      }
                    }
                    if (visible) {
                      break;
                    }
                  }
                }
              }
            }
          }
        }
        // setCategoryVisibility@15461
        this.statsView.setCategoryVisibility(c.id, visible);
        // get_editor@15445
        if (reg1.get_editor().editMode == [unknown enum variant]) {
        }
        // setCategoryVisibility@15461
        this.statsView.setCategoryVisibility(c.id, false);
        // getCategoryElement@15460
        if (this.statsView.getCategoryElement(c.id) != null) {
          // set_visible@3102
        }
      }
      // get_editor@15445
      if (reg1.get_editor().editMode == [unknown enum variant]) {
      }
      // setCategoryVisibility@15461
      this.statsView.setCategoryVisibility(c.id, false);
      // getCategoryElement@15460
      if (this.statsView.getCategoryElement(c.id) != null) {
        // set_visible@3102
      }
    }
  }

  function setDiffWith(_: st.ItemBase) {
    // alloc_array@333
    // <none>@334
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var c = null;
      }
      c = this.children.array[0];
      0++;
      // check@14
      if (ui.comp.$Attribute.check(c)) {
        var a = c;
      }
      a = null;
      if (a != null) {
        // push@64
      }
    }
    var attr = <none>(alloc_array([missing expr], 0));
    while (attr.length > 0) {
      if (attr.length <= 0) {
        a = null;
      }
      a = attr.array[0];
      0++;
      // set_diff@14124
    }
    if (it == null) {
      return;
    }
    // getInfo@6670
    var inf = it.getInfo();
    while (inf.attributes.length > 0) {
      reg9++;
      if (inf.attributes.length <= 0) {
        a = null;
      }
      a = inf.attributes.array[0];
      while (attr.length > 0) {
        if (attr.length <= 0) {
          var b = null;
        }
        b = attr.array[0];
        0++;
        // get_kind@14122
        if (a.attr == b.get_kind()) {
          // set_diff@14124
        }
      }
    }
  }

  function update(_: Float) {
    // get_currGroup@15446
    if (this.lastGroup != this.get_currGroup()) {
      // get_currGroup@15446
      this.lastGroup = this.get_currGroup();
      // syncVisibility@15454
      this.syncVisibility();
    }
  }
}

class ui.win.editor.$ShipStats extends hl.Class {
  var ref: domkit.CompShipStats;

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@15450
    __constructor__(this, parent);
    this.shipPoints = null;
    this.statsView = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("ship-stats", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("ship-stats", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow subwin"});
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "ship-points"});
    this.shipPoints = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = 1;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("stats-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "statsView"});
    this.statsView = tmp.obj;
    // closure : <none>@26842
    this.statsView.getAttribute = this.<none>;
    // refresh@15459
    this.statsView.refresh();
  }
}

static function <none>(kind: ui.win.editor.ShipStats, _: <none>): Float {
  // get_editor@15445
  if (kind.get_editor().shipStats != null) {
    // getAttribute@10814
  }
  if (null != null) {
    return null;
  }
  return 0;
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.editor.ShipStats {
  return new ui.win.editor.ShipStats@2934(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

