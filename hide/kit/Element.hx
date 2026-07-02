// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.Element {
  var singleEdit: Bool;
  var disabled: Bool;
  var width: other;
  var tooltip: <none>;
  var id: <none>;
  var root: hide.kit.KitRoot;
  var parent: hide.kit.Element;
  var children: hl.types.ArrayObj;
  var native: h2d.Object;

  static function setNativeColor(element: h2d.Object, color: other) {
    if (element != null) {
      if (color == [unknown enum variant]) {
      }
      // toggleClass@31059
      toggleClass(element, "color-red", false);
      if (color == [unknown enum variant]) {
      }
      // toggleClass@31059
      toggleClass(element, "color-orange", false);
      if (color == [unknown enum variant]) {
      }
      // toggleClass@31059
      toggleClass(element, "color-yellow", false);
      if (color == [unknown enum variant]) {
      }
      // toggleClass@31059
      toggleClass(element, "color-green", false);
      if (color == [unknown enum variant]) {
      }
      // toggleClass@31059
      toggleClass(element, "color-cyan", false);
      if (color == [unknown enum variant]) {
      }
      // toggleClass@31059
      toggleClass(element, "color-blue", false);
      if (color == [unknown enum variant]) {
      }
      // toggleClass@31059
      toggleClass(element, "color-purple", false);
    }
  }

  static function __constructor__(parent: hide.kit.Element, id: hide.kit.Element, _: <none>) {
    // alloc_array@333
    // <none>@334
    this.children = <none>(alloc_array([missing expr], 0));
    this.tooltip = null;
    this.width = null;
    this.disabled = false;
    this.singleEdit = false;
    this.parent = parent;
    if (this.parent != null) {
    }
    if (null != null) {
    } else {
      // check@14
      if (hide.kit.$KitRoot.check(this.parent)) {
      }
    }
    this.root = null;
    // makeUniqueId@13457
    this.id = this.makeUniqueId(id);
    if (this.parent != null) {
      // addChild@13432
      this.parent.addChild(this);
    }
  }

  function getChildren(): hl.types.ArrayObj {
    return this.children;
  }

  function get_numChildren(): Int {
    return this.children.length;
  }

  function get_nativeContent(): h2d.Object {
    return this.native;
  }

  function set_disabled(_: Bool): Bool {
    this.disabled = v;
    // refreshDisabled@13458
    this.refreshDisabled();
    return this.disabled;
  }

  function isDisabled(): Bool {
    if (this.parent != null) {
      if (!this.disabled) {
      }
      if (!this.parent.disabled()) {
      }
      return true;
    }
    return this.disabled;
  }

  function getChildDisabled(): Bool {
    // isDisabled@13419
    return this.isDisabled();
  }

  function make(_: other) {
    attach = if (attach == null) {
      true;
    } else {
      attach;
    };
    if (this.singleEdit) {
      if (this.root.isMultiEdit) {
        // set_disabled@13418
      }
    }
    this.makeSelf();
    if (attach) {
      if (this.parent != null) {
        this.parent.<field15>(this);
      }
    }
    // set_disabled@13418
    this.makeChildren();
  }

  function getIdPath(): <none> {
    if (this.parent != null) {
      // isOfType@387
    }
    if (isOfType(this.parent, hide.kit.$KitRoot)) {
      return this.id;
    }
    // getIdPath@13422
    // __add__@21
    // __add__@21
    return this.parent.getIdPath() + "." + this.id;
  }

  function getById(cl: <none>, _: hl.Class): hide.kit.Element {
    if (this.id == id) {
      var asCl = if (cl != null) {
        // check@14
        if (cl.check(this)) {
          this;
        } else {
          null;
        };
      } else {
        asCl;
      };
      if (asCl != null) {
        return asCl;
      }
    }
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var child = null;
      }
      child = this.children.array[0];
      0++;
      // getById@13423
      var found = child.getById(id, null);
      if (found != null) {
        return found;
      }
    }
    return null;
  }

  function refreshFields() {
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var c = null;
      }
      c = this.children.array[0];
      0++;
      c.width();
    }
  }

  function resetSelf() {}

  function pasteSelf(_: Dynamic) {}

  function pasteSelfString(_: <none>) {}

  function copySelf(_: Dynamic) {}

  function makeSelf() {}

  function makeChildren() {
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var c = null;
      }
      c = this.children.array[0];
      0++;
      if (!c.disabled) {
        if (!this.disabled) {
        }
      }
      // set_disabled@13418
      // make@13421
      c.make(null);
    }
  }

  function getEditMenuContent(): hl.types.ArrayObj {
    // alloc_array@333
    new dynobj@10325()["label"] = "Copy";
    // closure : copyToClipboard@13447
    new dynobj@10325()["click"] = this.copyToClipboard;
    new dynobj@10325()["enabled"] = this.canCopy();
    alloc_array([missing expr], 4)[0] = new dynobj@10325();
    new dynobj@10325()["label"] = "Paste";
    // closure : pasteFromClipboard@13449
    new dynobj@10325()["click"] = this.pasteFromClipboard;
    new dynobj@10325()["enabled"] = this.canPaste();
    alloc_array([missing expr], 4)[1] = new dynobj@10325();
    new dynobj@10325()["isSeparator"] = true;
    alloc_array([missing expr], 4)[2] = new dynobj@10325();
    new dynobj@10325()["label"] = "Reset";
    // closure : resetWithUndo@13445
    new dynobj@10325()["click"] = this.resetWithUndo;
    new dynobj@10325()["enabled"] = this.canReset();
    alloc_array([missing expr], 4)[3] = new dynobj@10325();
    // <none>@334
    return <none>(alloc_array([missing expr], 4));
  }

  function addChild(_: hide.kit.Element) {
    // addChildAt@13433
    this.addChildAt(newChild, this.children.length);
  }

  function addChildAt(position: hide.kit.Element, _: Int) {
    // insert@72
    this.children.insert(position, newChild);
    newChild.parent = this;
    newChild.root = this.root;
  }

  function addEditMenu(_: h2d.Object) {}

  function canCopy(): Bool {
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var child = null;
      }
      child = this.children.array[0];
      0++;
      if (child.<field10>()) {
        return true;
      }
    }
    return false;
  }

  function canPaste(): Bool {
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var child = null;
      }
      child = this.children.array[0];
      0++;
      if (child.<field11>()) {
        return true;
      }
    }
    return false;
  }

  function canReset(): Bool {
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var child = null;
      }
      child = this.children.array[0];
      0++;
      if (child.<field12>()) {
        return true;
      }
    }
    return false;
  }

  function collapse() {
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var child = null;
      }
      child = this.children.array[0];
      0++;
      child.<field13>();
    }
  }

  function setupPropLine(content: h2d.Object, autoCreateLabel: h2d.Object, bigContent: other, _: other) {
    autoCreateLabel = if (autoCreateLabel == null) {
      true;
    } else {
      autoCreateLabel;
    };
    bigContent = if (bigContent == null) {
      false;
    } else {
      bigContent;
    };
    // check@14
    var parentLine = if (hide.kit.$Line.check(this.parent)) {
      this.parent;
    } else {
      null;
    };
    if (parentLine == null) {
      // create@31060
      this.native = create("kit-line");
      // addEditMenu@13434
      this.addEditMenu(this.native);
    } else {
      // create@31060
      this.native = create("kit-div");
    }
    if (label == null) {
      if (autoCreateLabel) {
        // create@31060
        label = create("kit-label");
      }
    }
    if (label != null) {
      if (parentLine == null) {
        // addClass@31061
        addClass(label, "first");
      }
      // setupLabelReset@13440
      this.setupLabelReset(label);
      // addChild@31062
      addChild(this.native, label);
    }
    if (content != null) {
      // addChild@31062
      addChild(this.native, content);
      if (this.width != null) {
      }
    }
  }

  function setupLabelReset(_: h2d.Object) {}

  function stealChildLabel(_: h2d.Object) {}

  function change(_: other) {
    if (this.parent != null) {
      this.parent.<field14>(params);
    }
  }

  function wrapWith(_: hide.kit.Element) {
    // indexOf@75
    var index = this.parent.children.indexOf(this, null);
    // addChildAt@13433
    this.parent.addChildAt(element, index);
    // remove@74
    // addChild@13432
    element.addChild(this);
  }

  function getOrMakeLine(): hide.kit.Line {
    var p = this;
    while (p != null) {
      // check@14
      if (hide.kit.$Line.check(p)) {
      }
      if (null != null) {
        return p;
      }
      p = p.parent;
    }
    var line = new hide.kit.Line@16459(null, null);
    // wrapWith@13443
    p.wrapWith(line);
    return line;
  }

  function resetWithUndo() {
    // prepareUndoPoint@13468
    this.root.prepareUndoPoint();
    // reset@13446
    this.reset();
    // finishUndoPoint@13469
    this.root.finishUndoPoint();
  }

  function reset() {
    this.resetSelf();
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var child = null;
      }
      child = this.children.array[0];
      0++;
      // reset@13446
      child.reset();
    }
  }

  function copyToClipboard() {}

  function copy(_: Dynamic) {
    this.copySelf(target);
    if (this.children.length > 0) {
      target["children"] = new dynobj@10325();
      while (this.children.length > 0) {
        if (this.children.length <= 0) {
          var child = null;
        }
        child = this.children.array[0];
        0++;
        var subTarget = new dynobj@10325();
        // copy@13448
        child.copy(subTarget);
        // setField@15989
        setField(target["children"], child.id, subTarget);
      }
    }
  }

  function pasteFromClipboard() {}

  function paste(_: Dynamic) {
    // isOfType@387
    if (isOfType(data, $String)) {
      this.pasteSelfString(data);
    } else {
      this.pasteSelf(data);
    }
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var child = null;
      }
      child = this.children.array[0];
      0++;
      // isOfType@387
      if (isOfType(data, $String)) {
        // paste@13450
        child.paste(data);
      }
      if (data["children"] != null) {
        // field@15987
        var subData = field(data["children"], child.id);
        if (subData != null) {
          // paste@13450
          child.paste(subData);
        }
      }
    }
  }

  function attachChildNative(_: hide.kit.Element) {
    // addChild@31062
    addChild(this.get_nativeContent(), child.native);
  }

  function setEnabled(_: Bool) {
    // set_disabled@13418
  }

  function getSaveKey(key: other, _: <none>): <none> {
    switch (category.constructorIndex) {
      case 0:
        // __add__@21
        // __add__@21
        // __add__@21
        return "" + this.id + "/" + key;
        // getIdPath@13422
        // __add__@21
        // __add__@21
        // __add__@21
        return "" + this.getIdPath() + "/" + key;
    }
    return null;
  }

  function saveSetting(key: other, data: <none>, _: Dynamic) {
    // getSaveKey@13453
    // saveSetting@13400
    this.root.editor.saveSetting(category, this.getSaveKey(category, key), data);
  }

  function getSetting(key: other, _: <none>): Dynamic {
    // getSaveKey@13453
    // getSetting@13401
    return this.root.editor.getSetting(category, this.getSaveKey(category, key));
  }

  function getChildById(_: <none>): hide.kit.Element {
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var child = null;
      }
      child = this.children.array[0];
      0++;
      if (child.id == id) {
        return child;
      }
    }
    return null;
  }

  function makeUniqueId(_: <none>): <none> {
    if (this.root == null) {
      return id;
    }
    var parentPath = if (this.parent != null) {
      // getIdPath@13422
      // __add__@21
      this.parent.getIdPath() + ".";
    } else {
      "";
    };
    var count = 0;
    var newId = id;
    while (this.root.getElementByPath(parentPath + newId) != null) {
      // __add__@21
      // getElementByPath@13465
      count++;
      // itos@24
      // __alloc__@16
      // __add__@21
      newId = newId + count;
    }
    return newId;
  }

  function refreshDisabled() {
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var child = null;
      }
      child = this.children.array[0];
      0++;
      // refreshDisabled@13458
      child.refreshDisabled();
    }
  }

  function buildPropsList(props: hl.types.ArrayObj, _: Dynamic) {
    if (props == null) {
      // thrown@23
      throw thrown("Props shouldn't be null")
    }
    while (defs.length > 0) {
      if (defs.length <= 0) {
        var def = null;
      }
      def = defs.array[0];
      0++;
      // buildProp@13460
      this.buildProp(def, props);
    }
  }

  function buildProp(props: other, _: Dynamic) {
    var defValue = null;
    switch (def.t.constructorIndex) {
      case 0:
        var min = def.t.0;
        var max = def.t.1;
        var slider = new hide.kit.Slider@16839(this, def.name);
        slider.min = min;
        // syncValueUI@25244
        slider.syncValueUI();
        slider.max = max;
        // syncValueUI@25244
        slider.syncValueUI();
        slider.int = true;
        if (min != null) {
        }
        if (max != null) {
        }
        slider.showRange = false;
        var widget = slider;
      case 1:
        min = def.t.0;
        max = def.t.1;
        slider = new hide.kit.Slider@16839(this, def.name);
        slider.min = min;
        // syncValueUI@25244
        slider.syncValueUI();
        slider.max = max;
        // syncValueUI@25244
        slider.syncValueUI();
        if (min != null) {
        }
        if (max != null) {
        }
        slider.showRange = false;
        widget = slider;
      case 2:
        var n = def.t.0;
        min = def.t.1;
        max = def.t.2;
        // toLowerCase@1
        // indexOf@5
        var isColor = if (0 <= def.name.toLowerCase().indexOf("color", null)) {
          true;
        } else {
          false;
        };
        if (isColor) {
          if (n != 3) {
          }
        }
        widget = if (n == 4) {
          var color = new hide.kit.Color@16489(this, def.name);
          color.arr = true;
          // alloc_array@333
          // <none>@334
          // alloc@626
          defValue = alloc(<none>(alloc_array([missing expr], 0)), true);
          if (n == 4) {
          }
          color.alpha = false;
          color;
        } else {
          var line = new hide.kit.Line@16459(this, def.name);
          if (def.disp != null) {
          } else {
            // camelToSpaceCase@31063
          }
          line.label = camelToSpaceCase(def.name);
          // field@15987
          var vec = field(props, def.name);
          if (vec == null) {
            // alloc_array@333
            // <none>@334
            // alloc@626
            vec = alloc(<none>(alloc_array([missing expr], 0)), true);
            // setField@15989
            setField(props, def.name, vec);
          }
          // resize@561
          vec.resize(n);
          while (n > 0) {
            var i = 0;
            i++;
            slider = new hide.kit.Slider@16839(line, "");
            // alloc_array@333
            alloc_array([missing expr], 4)[0] = "X";
            alloc_array([missing expr], 4)[1] = "Y";
            alloc_array([missing expr], 4)[2] = "Z";
            alloc_array([missing expr], 4)[3] = "W";
            // <none>@334
            if (<none>(alloc_array([missing expr], 4)).length <= i) {
            }
            // set_label@24711
            // set_value@24714
            slider.min = min;
            // syncValueUI@25244
            slider.syncValueUI();
            slider.max = max;
            // syncValueUI@25244
            slider.syncValueUI();
            if (min != null) {
              if (max != null) {
              }
            }
            slider.showRange = false;
            // closure capture
            <construct0>().0 = vec;
            // closure capture
            <construct0>().1 = i;
            // closure capture
            <construct0>().2 = slider;
            // closure : <none>@31064
            slider.onFieldChange = (_: other, _: Bool) -> {
              // get_value@24713
              _.0.allowReinterpret(_.1, _.2.get_value());
            };
          }
          null;
        };
      case 3:
        widget = new hide.kit.Checkbox@16484(this, def.name);
      case 4:
        var file = new hide.kit.File@16481(this, def.name);
        file.type = "texture";
        widget = file;
      case 5:
        widget = new hide.kit.Texture@24885(this, def.name);
      case 6:
        widget = new hide.kit.Gradient@24886(this, def.name);
      case 7:
        color = new hide.kit.Color@16489(this, def.name);
        color.arr = true;
        // alloc_array@333
        alloc_array([missing expr], 4)[0] = 0;
        alloc_array([missing expr], 4)[1] = 0;
        alloc_array([missing expr], 4)[2] = 0;
        alloc_array([missing expr], 4)[3] = 1;
        // <none>@334
        // alloc@626
        defValue = alloc(<none>(alloc_array([missing expr], 4)), true);
        widget = color;
      case 8:
        var choices = def.t.0;
        widget = new hide.kit.Select@16446(this, def.name, [missing expr]);
      case 9:
        var exts = def.t.0;
        file = new hide.kit.File@16481(this, def.name);
        file.exts = exts;
        widget = file;
      case 10:
        var en = def.t.0;
        var select = new hide.kit.Select@16446(this, def.name, null);
        // alloc_array@333
        // <none>@334
        var entries = <none>(alloc_array([missing expr], 0));
        // getEnumConstructs@16347
        while (getEnumConstructs(en).length > 0) {
          if (getEnumConstructs(en).length <= 0) {
            var constructor = null;
          }
          constructor = getEnumConstructs(en).array[0];
          0++;
          // createEnum@16345
          new dynobj@10325()["value"] = createEnum(en, constructor, null);
          // camelToSpaceCase@31063
          new dynobj@10325()["label"] = camelToSpaceCase(constructor);
          // push@64
        }
        // setEntries@24759
        select.setEntries(entries);
        widget = select;
      case 11:
        var len = def.t.0;
        widget = new hide.kit.Input@16493(this, def.name);
      case 12:
        var debug = def.t.0;
        var text = new hide.kit.Text@24889(this, def.name, debug);
        // set_color@31076
        widget = null;
    }
    if (widget != null) {
      if (def.disp != null) {
      } else {
        // camelToSpaceCase@31063
      }
      // set_label@24711
      // field@15987
      if (field(props, def.name) != null) {
      }
      // set_value@24714
      // closure capture
      <construct0>().0 = def;
      // closure capture
      <construct0>().1 = props;
      // closure capture
      <construct0>().2 = widget;
      // closure : <none>@31081
      widget.onFieldChange = (_: other, _: Bool) -> {
        // get_value@24713
        // setField@15989
        setField(_.1, _.0.name, _.2.get_value());
      };
    }
  }

  function remove() {
    if (this.parent != null) {
      // remove@74
    }
    this.parent = null;
  }
}

class hide.kit.$Element extends hl.Class {

  dynamic function setNativeColor(color: other) {
    if (element != null) {
      if (color == [unknown enum variant]) {
      }
      // toggleClass@31059
      toggleClass(element, "color-red", false);
      if (color == [unknown enum variant]) {
      }
      // toggleClass@31059
      toggleClass(element, "color-orange", false);
      if (color == [unknown enum variant]) {
      }
      // toggleClass@31059
      toggleClass(element, "color-yellow", false);
      if (color == [unknown enum variant]) {
      }
      // toggleClass@31059
      toggleClass(element, "color-green", false);
      if (color == [unknown enum variant]) {
      }
      // toggleClass@31059
      toggleClass(element, "color-cyan", false);
      if (color == [unknown enum variant]) {
      }
      // toggleClass@31059
      toggleClass(element, "color-blue", false);
      if (color == [unknown enum variant]) {
      }
      // toggleClass@31059
      toggleClass(element, "color-purple", false);
    }
  }

  dynamic function __constructor__(id: hide.kit.Element, _: <none>) {
    // alloc_array@333
    // <none>@334
    this.children = <none>(alloc_array([missing expr], 0));
    this.tooltip = null;
    this.width = null;
    this.disabled = false;
    this.singleEdit = false;
    this.parent = parent;
    if (this.parent != null) {
    }
    if (null != null) {
    } else {
      // check@14
      if (hide.kit.$KitRoot.check(this.parent)) {
      }
    }
    this.root = null;
    // makeUniqueId@13457
    this.id = this.makeUniqueId(id);
    if (this.parent != null) {
      // addChild@13432
      this.parent.addChild(this);
    }
  }
}

static function <none>(_: other, _: Bool) {
  // get_value@24713
  _.0.allowReinterpret(_.1, _.2.get_value());
}

static function <none>(_: other, _: Bool) {
  // get_value@24713
  // setField@15989
  setField(_.1, _.0.name, _.2.get_value());
}

