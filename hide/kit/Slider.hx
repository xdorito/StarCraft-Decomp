// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.$Slider extends hl.Class {

  dynamic function __constructor__(id: hide.kit.Element, _: <none>) {
    this.polyScale = null;
    this.expScale = null;
    this.startValueLinear = 0;
    this.subPixelSlide = 0;
    this.showRange = false;
    this.slider = null;
    this.unit = null;
    this.int = false;
    this.wrap = false;
    this.poly = false;
    this.exp = false;
    this.step = null;
    this.max = null;
    this.min = null;
    // __constructor__@24738
    __constructor__(this, parent, id);
  }
}

class hide.kit.Slider extends hide.kit.Widget {
  var min: Dynamic;
  var max: Dynamic;
  var step: Dynamic;
  var exp: Bool;
  var poly: Dynamic;
  var wrap: Bool;
  var int: Bool;
  var unit: <none>;
  var slider: Dynamic;
  var showRange: Bool;
  var subPixelSlide: Float;
  var startValueLinear: Float;
  var expScale: other;
  var polyScale: other;

  static function __constructor__(parent: hide.kit.Slider, id: hide.kit.Element, _: <none>) {
    this.polyScale = null;
    this.expScale = null;
    this.startValueLinear = 0;
    this.subPixelSlide = 0;
    this.showRange = false;
    this.slider = null;
    this.unit = null;
    this.int = false;
    this.wrap = false;
    this.poly = false;
    this.exp = false;
    this.step = null;
    this.max = null;
    this.min = null;
    // __constructor__@24738
    __constructor__(this, parent, id);
  }

  function parseScaleParam(def: Dynamic, _: Float): other {
    // isOfType@387
    if (isOfType(param, hl.BaseType)) {
      if (param == false) {
        return null;
      }
      return def;
    }
    // isOfType@387
    if (!isOfType(param, hl.BaseType)) {
      // isOfType@387
    }
    if (isOfType(param, hl.BaseType)) {
      return param;
    }
    // isOfType@387
    if (isOfType(param, $String)) {
      // parseFloat@390
      return parseFloat(param);
    }
    // thrown@23
    throw thrown("unknown type")
  }

  function makeInput(): h2d.Object {
    // parseScaleParam@25235
    this.expScale = this.parseScaleParam(this.exp, 1.2);
    // parseScaleParam@25235
    this.polyScale = this.parseScaleParam(this.poly, 2);
    if (this.expScale != null) {
      if (this.polyScale != null) {
        // thrown@23
        throw thrown("Slider can't be both exp and poly")
      }
    }
    // get_value@24713
    if (this.get_value() == null) {
      // getDefaultFallback@25245
      // set_value@24714
    }
    return null;
  }

  function snap(_: Float): Dynamic {
    var snap = if (this.step != null) {
      1 / this.step;
    } else {
      if (this.int) {
        1;
      } else {
        100;
      };
    };
    // math_round@16697
    return math_round(value * snap) / snap;
  }

  function slideTo(isTemporary: Dynamic, doSnap: Bool, _: other) {
    doSnap = if (doSnap == null) {
      true;
    } else {
      doSnap;
    };
    // check@14
    var group = if (hide.kit.$SliderGroup.check(this.parent)) {
      this.parent;
    } else {
      null;
    };
    if (!doSnap) {
    }
    if (this.int) {
      // snap@25237
      newValue = this.snap(newValue);
    }
    if (group != null) {
    }
    if (group.isLocked) {
      // get_value@24713
      var changeDelta = newValue / this.get_value();
      // alloc_array@333
      // <none>@334
      var sliders = <none>(alloc_array([missing expr], 0));
      while (this.parent.children.length > 0) {
        if (this.parent.children.length <= 0) {
          var sibling = null;
        }
        sibling = this.parent.children.array[0];
        0++;
        // check@14
        if (hide.kit.$Slider.check(sibling)) {
          var siblingSlider = sibling;
        }
        siblingSlider = null;
        if (siblingSlider == null) {
          continue;
        }
        // math_isfinite@623
        if (math_isfinite(changeDelta)) {
          // get_value@24713
          // snap@25237
          // set_value@24714
        }
        // set_value@24714
        // push@64
      }
      if (this.parent != null) {
        // closure capture
        <construct0>().0 = isTemporary;
        // closure capture
        <construct0>().1 = sliders;
        // closure : <none>@31199
        this.parent.<field14>({callback: (_: other) -> {
          while (reg0.1.length > 0) {
            if (reg0.1.length <= 0) {
              var slider = null;
            }
            slider = reg0.1.array[0];
            0++;
            // changeBehaviorInternal@24724
            slider.changeBehaviorInternal(reg0.0);
          }
        }, isTemporaryEdit: isTemporary, recordUndo: !this.noUndo});
      }
    } else {
      // set_value@24714
      // broadcastValueChange@24723
      this.broadcastValueChange(isTemporary);
    }
  }

  function set_min(_: Dynamic): Dynamic {
    this.min = v;
    // syncValueUI@25244
    this.syncValueUI();
    return v;
  }

  function set_max(_: Dynamic): Dynamic {
    this.max = v;
    // syncValueUI@25244
    this.syncValueUI();
    return v;
  }

  function linearToValue(_: Float): Float {
    if (this.expScale != null) {
      // math_pow@620
      return math_pow(this.expScale, v);
    }
    if (this.polyScale != null) {
      // math_pow@620
      return math_pow(v, this.polyScale);
    }
    return v;
  }

  function valueToLinear(_: Float): Float {
    if (this.expScale != null) {
      // math_log@624
      // math_log@624
      return math_log(v) / math_log(this.expScale);
    }
    if (this.polyScale != null) {
      // math_pow@620
      return math_pow(v, 1 / this.polyScale);
    }
    return v;
  }

  function customIndeterminate(): Bool {
    return true;
  }

  function syncValueUI() {
    if (this.slider == null) {
      return;
    }
    // isIndeterminate@24725
    if (this.isIndeterminate()) {
      return;
    }
    if (this.showRange) {
      if (this.min != null) {
        if (this.max != null) {
          // valueToLinear@25242
          var min = this.valueToLinear(this.min);
          // valueToLinear@25242
          var max = this.valueToLinear(this.max);
          // get_value@24713
          // valueToLinear@25242
          var value = this.valueToLinear(this.get_value());
        }
        var alpha = value - min / max - min * 100;
      }
    }
  }

  function getDefaultFallback(): Dynamic {
    return 0;
  }

  function stringToValue(_: <none>): Dynamic {
    // parseFloat@390
    var unser = parseFloat(obj);
    // math_isnan@622
    if (math_isnan(unser)) {
      return null;
    }
    return unser;
  }
}

static function <none>(_: other) {
  while (reg0.1.length > 0) {
    if (reg0.1.length <= 0) {
      var slider = null;
    }
    slider = reg0.1.array[0];
    0++;
    // changeBehaviorInternal@24724
    slider.changeBehaviorInternal(reg0.0);
  }
}

