// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.$Widget extends hl.Class {

  dynamic function __constructor__(id: hide.kit.Element, _: <none>) {
    if (this.onValueChange == null) {
      // closure : onValueChange@24719
      this.onValueChange = this.onValueChange;
    }
    if (this.onFieldChange == null) {
      // closure : onFieldChange@24720
      this.onFieldChange = this.onFieldChange;
    }
    if (this.getFieldValue == null) {
      // closure : getFieldValue@24721
      this.getFieldValue = this.getFieldValue;
    }
    this.syncQueued = false;
    this.noUndo = false;
    this.labelColor = [unknown enum variant];
    // __constructor__@13463
    __constructor__(this, parent, id);
    this.defaultValue = this.getDefaultFallback();
  }
}

class hide.kit.Widget extends hide.kit.Element {
  var label: <none>;
  var value: Dynamic;
  var defaultValue: Dynamic;
  var labelColor: other;
  var noUndo: Bool;
  var fieldName: <none>;
  var input: h2d.Object;
  var labelElement: h2d.Object;
  var syncQueued: Bool;

  dynamic function onFieldChange(_: Bool) {}

  dynamic function onValueChange(_: Bool) {}

  dynamic function getFieldValue(): Dynamic {
    // get_value@24713
    return this.get_value();
  }

  static function __constructor__(parent: hide.kit.Widget, id: hide.kit.Element, _: <none>) {
    if (this.onValueChange == null) {
      // closure : onValueChange@24719
      this.onValueChange = this.onValueChange;
    }
    if (this.onFieldChange == null) {
      // closure : onFieldChange@24720
      this.onFieldChange = this.onFieldChange;
    }
    if (this.getFieldValue == null) {
      // closure : getFieldValue@24721
      this.getFieldValue = this.getFieldValue;
    }
    this.syncQueued = false;
    this.noUndo = false;
    this.labelColor = [unknown enum variant];
    // __constructor__@13463
    __constructor__(this, parent, id);
    this.defaultValue = this.getDefaultFallback();
  }

  function set_label(_: <none>): <none> {
    this.label = v;
    return this.label;
  }

  function set_labelColor(_: other): other {
    this.labelColor = v;
    // syncKitColor@24715
    this.syncKitColor();
    return this.labelColor;
  }

  function get_value(): Dynamic {
    return this.value;
  }

  function set_value(_: Dynamic): Dynamic {
    this.value = v;
    if (this.input != null) {
      if (!this.syncQueued) {
        this.syncQueued = true;
        // closure : <none>@31082
        // delay@2867
      }
    }
    // get_value@24713
    return this.get_value();
  }

  function syncKitColor() {
    // setNativeColor@13462
    setNativeColor(this.labelElement, this.labelColor);
  }

  function makeSelf() {
    // check@14
    var parentLine = if (hide.kit.$Line.check(this.parent)) {
      this.parent;
    } else {
      null;
    };
    if (!this.customIndeterminate()) {
      // isIndeterminate@24725
    }
    if (this.isIndeterminate()) {
      // makeIndeterminateWidget@24717
      this.makeIndeterminateWidget();
    } else {
      this.input = this.makeInput();
      // setupPropLine@13439
      setupPropLine(this, this.labelElement, this.input, true, null);
      this.syncValueUI();
    }
    // syncKitColor@24715
    this.syncKitColor();
  }

  function makeIndeterminateWidget() {}

  function makeInput(): h2d.Object {
    throw null
  }

  function refreshFields() {
    // set_value@24714
    // refreshFields@13424
    this.refreshFields();
  }

  function broadcastValueChange(_: Bool) {
    if (this.parent != null) {
      // closure capture
      <construct0>().0 = temporaryEdit;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@31083
      this.parent.<field14>({callback: (_: other) -> {
        // changeBehaviorInternal@24724
        reg0.1.changeBehaviorInternal(reg0.0);
      }, isTemporaryEdit: temporaryEdit, recordUndo: !this.noUndo});
    }
  }

  function changeBehaviorInternal(_: Bool) {
    this.onFieldChange(isTemporaryEdit);
    // closure capture
    <construct0>().0 = isTemporaryEdit;
    // closure capture
    <construct0>().1 = reg2;
    // closure : <none>@31084
    this.root.doTry((_: other) -> {
      reg0.1.onValueChange(reg0.0);
      if (reg0.1.root.prefab != null) {
        reg0.1.root.prefab._parent(reg0.1.fieldName);
      }
    });
    // getIdPath@13422
    var idPath = reg2.getIdPath();
    while (this.root.editedPrefabsProperties.length > 0) {
      if (this.root.editedPrefabsProperties.length <= 0) {
        var childProperties = null;
      }
      childProperties = this.root.editedPrefabsProperties.array[0];
      0++;
      // getElementByPath@13465
      var childElement = childProperties.getElementByPath(idPath);
      // getClass@15771
      // check@14
      if (getClass(reg2).check(childElement)) {
        var childInput = childElement;
      }
      childInput = null;
      if (childInput != null) {
        // get_value@24713
        // typeof@15985
        if (typeof(reg2.get_value()).constructorIndex == 8) {
          // get_value@24713
          // set_value@24714
        }
        // doParse@16689
        // set_value@24714
        childInput.onFieldChange(isTemporaryEdit);
        // closure capture
        <construct0>().0 = isTemporaryEdit;
        // closure capture
        <construct0>().1 = this;
        // closure capture
        <construct0>().2 = childProperties;
        // closure capture
        <construct0>().3 = childInput;
        // closure : <none>@31085
        childInput.root.doTry((_: other) -> {
          reg0.3.onValueChange(reg0.0);
          if (reg0.2.prefab != null) {
            reg0.2.prefab._parent(reg0.1.fieldName);
          }
        });
      }
    }
  }

  function isIndeterminate(): Bool {
    if (this.root.editedPrefabsProperties.length == 0) {
      return false;
    }
    // getIdPath@13422
    var id = this.getIdPath();
    while (this.root.editedPrefabsProperties.length > 0) {
      if (this.root.editedPrefabsProperties.length <= 0) {
        var editors = null;
      }
      editors = this.root.editedPrefabsProperties.array[0];
      0++;
      // getElementByPath@13465
      var other = editors.getElementByPath(id);
      if (other != null) {
        // get_value@24713
        // get_value@24713
        if (!this.valueEqual(this.get_value(), other.get_value())) {
          return true;
        }
      }
    }
    return false;
  }

  function syncValueUI() {}

  function customIndeterminate(): Bool {
    return false;
  }

  function resetSelf() {
    // set_value@24714
    // broadcastValueChange@24723
    this.broadcastValueChange(true);
  }

  function copySelf(_: Dynamic) {
    // get_value@24713
    target["value"] = this.get_value();
  }

  function pasteSelf(_: Dynamic) {
    if (obj["value"] != null) {
      // set_value@24714
      // broadcastValueChange@24723
      this.broadcastValueChange(true);
    }
  }

  function pasteSelfString(_: <none>) {
    var parsedValue = this.stringToValue(str);
    if (parsedValue != null) {
      // set_value@24714
      // broadcastValueChange@24723
      this.broadcastValueChange(true);
    }
  }

  function canCopy(): Bool {
    return true;
  }

  function canPaste(): Bool {
    return true;
  }

  function canReset(): Bool {
    return true;
  }

  function stringToValue(_: <none>): Dynamic {
    throw null
  }

  function getDefaultFallback(): Dynamic {
    throw null
  }

  function valueEqual(b: Dynamic, _: Dynamic): Bool {
    if (a == b) {
    }
    return false;
  }
}

static function <none>(_: hide.kit.Widget) {
  reg0.syncQueued = false;
  reg0.syncQueued();
}

static function <none>(_: other) {
  // changeBehaviorInternal@24724
  reg0.1.changeBehaviorInternal(reg0.0);
}

static function <none>(_: other) {
  reg0.1.onValueChange(reg0.0);
  if (reg0.1.root.prefab != null) {
    reg0.1.root.prefab._parent(reg0.1.fieldName);
  }
}

static function <none>(_: other) {
  reg0.3.onValueChange(reg0.0);
  if (reg0.2.prefab != null) {
    reg0.2.prefab._parent(reg0.1.fieldName);
  }
}

