// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.Properties {
  var id: Int;
  var obj: h2d.Object;
  var component: domkit.Component;
  var hover: Bool;
  var active: Bool;
  var disabled: Bool;
  var focus: Bool;
  var contentRoot: h2d.Object;
  var classes: hl.types.ArrayBytes_Int;
  var style: hl.types.ArrayObj;
  var currentSet: hl.types.ArrayObj;
  var currentValues: hl.types.ArrayObj;
  var currentRuleStyles: hl.types.ArrayObj;
  var transitionValues: haxe.ds.IntMap;
  var needStyleRefresh: Bool;
  var firstInit: Bool;
  var transitionCount: Int;
  var dirty: domkit._Properties.DirtyList;
  var dirtyPrev: domkit.Properties;
  var dirtyNext: domkit.Properties;
  var depth: Int;
  static var KEEP_VALUES: Bool;
  static var EMPTY_CLASSES: hl.types.ArrayBytes_Int;
  static var APPLY_LOOPS: Int;
  static var pclass: domkit.Property;
  static var pid: domkit.Property;

  static function createNew(comp: <none>, parent: domkit.Properties, args: hl.types.ArrayDyn, attributes: Dynamic): domkit.Properties {
    // get@3835
    var c = get(comp, null);
    if (parent == null) {
    }
    var value = c.make(args, parent.contentRoot);
    var p = value.dom;
    if (p == null) {
      p = new domkit.Properties@428(value, c);
      value.dom = p;
    }
    if (attributes != null) {
      // initAttributes@3803
      p.initAttributes(attributes);
    }
    return p;
  }

  static function create(comp: <none>, value: h2d.Object, attributes: Dynamic): domkit.Properties {
    if (value == null) {
      // thrown@23
      throw thrown("Component value is not set")
    }
    // get@3835
    var c = get(comp, null);
    var p = new domkit.Properties@428(value, c);
    if (attributes != null) {
      // initAttributes@3803
      p.initAttributes(attributes);
    }
    return p;
  }

  static function checkLoop() {
    if (domkit.$Properties.APPLY_LOOPS > 100) {
      // thrown@23
      throw thrown("Infinite loop in apply style")
    }
  }

  static function __constructor__(obj: domkit.Properties, component: h2d.Object, _: domkit.Component) {
    this.depth = 0;
    this.transitionCount = 0;
    this.firstInit = true;
    this.needStyleRefresh = true;
    // alloc_array@333
    // <none>@334
    this.currentSet = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.style = <none>(alloc_array([missing expr], 0));
    this.focus = false;
    this.disabled = false;
    this.active = false;
    this.hover = false;
    this.obj = obj;
    this.component = component;
    this.contentRoot = obj;
    // onParentChanged@3792
    this.onParentChanged(null);
    this.needStyleRefresh = true;
    // add@3811
    this.dirty.add(this);
    checkLoop();
  }

  static function updateComponentId(p: domkit.Properties) {}

  static function sameClasses(cl1: hl.types.ArrayBytes_Int, cl2: hl.types.ArrayBytes_Int): Bool {
    if (cl1 == null) {
    }
    if (cl2 == null) {
    }
    if (cl1.length != cl2.length) {
      return false;
    }
    if (cl1 == null) {
      return true;
    }
    var ok = true;
    while (cl1.length > 0) {
      var i = 0;
      i++;
      if (cl1.length <= i) {
      }
      if (cl2.length <= i) {
      }
      if (cl1.bytes[i << 2] != cl2.bytes[i << 2]) {
        ok = false;
        break;
      }
    }
    return ok;
  }

  function isDirty(): Bool {
    if (this.dirtyPrev == null) {
      if (this.dirtyNext == null) {
      }
    }
    if (this.dirty.head != this) {
    }
    return true;
  }

  function needRefresh() {
    this.needStyleRefresh = true;
    // add@3811
    this.dirty.add(this);
    checkLoop();
  }

  function getClasses(): other {
    if (this.classes == null) {
      return domkit.$Properties.EMPTY_CLASSES;
    }
    return this.classes;
  }

  function hasClass(_: <none>): Bool {
    if (this.classes == null) {
      return false;
    }
    // _hx_new@18253
    // indexOf@314
    if (0 <= this.classes.indexOf(_hx_new(name), null)) {
    }
    return false;
  }

  function onParentChanged(_: domkit.Properties) {
    var p = if (this.obj.parent == null) {
      null;
    } else {
      this.obj.parent.dom;
    };
    if (this.dirty != null) {
      // remove@3812
      this.dirty.remove(this);
    }
    if (p == null) {
      this.dirty = new domkit._Properties.DirtyList@431();
      this.depth = 0;
      if (prev != null) {
        prev.needStyleRefresh = true;
        // add@3811
        prev.dirty.add(prev);
        checkLoop();
      }
    } else {
      this.dirty = p.dirty;
      this.depth = p.depth + 1;
      this.needStyleRefresh = true;
      // add@3811
      this.dirty.add(this);
      checkLoop();
    }
    while (this.obj.children.length > 0) {
      if (this.obj.children.length <= 0) {
        var c = null;
      }
      c = this.obj.children.array[0];
      0++;
      if (c.dom != null) {
        // onParentChanged@3792
        c.dom.onParentChanged(null);
      }
    }
  }

  function get_parent(): domkit.Properties {
    var p = this.obj.parent;
    if (p == null) {
      return null;
    }
    return p.dom;
  }

  function addClass(_: <none>) {
    if (c == null) {
      return;
    }
    if (this.classes == null) {
      // alloc_bytes@14396
      // allocI32@53
      this.classes = allocI32(alloc_bytes(0), 0);
    }
    // _hx_new@18253
    c = _hx_new(c);
    // indexOf@314
    if (0 > this.classes.indexOf(c, null)) {
      // push@302
      this.needStyleRefresh = true;
      // add@3811
      this.dirty.add(this);
      checkLoop();
    }
  }

  function applyStyle(_: domkit.CssStyle) {
    var prev = domkit.$Properties.APPLY_LOOPS;
    var wasDirty = false;
    domkit.$Properties.APPLY_LOOPS = 0;
    var cnt = 0;
    while (this.dirty.addCount > cnt) {
      cnt = this.dirty.addCount;
      // applyStyle@12381
      style.applyStyle(this, true);
      domkit.$Properties.APPLY_LOOPS++;
      domkit.$Properties.APPLY_LOOPS = domkit.$Properties.APPLY_LOOPS;
    }
    domkit.$Properties.APPLY_LOOPS = prev;
    this.dirty.addCount = 0;
  }

  function removeClass(_: <none>) {
    if (this.classes != null) {
    }
    if (c == null) {
      return;
    }
    // _hx_new@18253
    c = _hx_new(c);
    // remove@313
    if (this.classes.remove(c)) {
      this.needStyleRefresh = true;
      // add@3811
      this.dirty.add(this);
      checkLoop();
      if (this.classes.length == 0) {
        this.classes = null;
      }
    }
  }

  function toggleClass(b: <none>, _: other) {
    if (c == null) {
      return;
    }
    if (b == null) {
      // _hx_new@18253
      c = _hx_new(c);
      if (this.classes == null) {
        // alloc_bytes@14396
        alloc_bytes(4)[0 << 2] = c;
        0++;
        // allocI32@53
        this.classes = allocI32(alloc_bytes(4), 1);
      } else {
        // remove@313
        if (this.classes.remove(c)) {
          if (this.classes.length == 0) {
            this.classes = null;
          }
        } else {
          // push@302
        }
      }
      this.needStyleRefresh = true;
      // add@3811
      this.dirty.add(this);
      checkLoop();
    } else {
      if (b) {
        // addClass@3794
        this.addClass(c);
      } else {
        // removeClass@3796
        this.removeClass(c);
      }
    }
  }

  function set_hover(_: Bool): Bool {
    if (this.hover == b) {
      return b;
    }
    this.needStyleRefresh = true;
    // add@3811
    this.dirty.add(this);
    checkLoop();
    this.hover = b;
    return b;
  }

  function set_active(_: Bool): Bool {
    if (this.active == b) {
      return b;
    }
    this.needStyleRefresh = true;
    // add@3811
    this.dirty.add(this);
    checkLoop();
    this.active = b;
    return b;
  }

  function set_disabled(_: Bool): Bool {
    if (this.disabled == b) {
      return b;
    }
    this.needStyleRefresh = true;
    // add@3811
    this.dirty.add(this);
    checkLoop();
    this.disabled = b;
    return b;
  }

  function set_focus(_: Bool): Bool {
    if (this.focus == b) {
      return b;
    }
    this.needStyleRefresh = true;
    // add@3811
    this.dirty.add(this);
    checkLoop();
    this.focus = b;
    return b;
  }

  function initStyle(value: <none>, _: Dynamic) {
    // get@3829
    // push@64
    this.needStyleRefresh = true;
    // add@3811
    this.dirty.add(this);
    checkLoop();
  }

  function initAttributes(_: Dynamic) {
    var parser = new domkit.CssParser@2221();
    // fields@15986
    while (fields(attr).length > 0) {
      if (fields(attr).length <= 0) {
        var a = null;
      }
      a = fields(attr).array[0];
      0++;
      // get@3829
      var p = get(a, false);
      if (p == null) {
        var ret = [unknown enum variant];
      }
      if (this.component.propsHandler.length <= p.id) {
        var h = null;
      }
      h = this.component.propsHandler.array[p.id];
      if (h == null) {
        if (p != domkit.$Properties.pclass) {
          if (p != domkit.$Properties.pid) {
            ret = [unknown enum variant];
          }
        }
      }
      // field@15987
      // parseValue@12426
      // setAttribute@3808
      ret = this.setAttribute(a, parser.parseValue(field(attr, a)));
      if (ret != [unknown enum variant]) {
        if (ret.constructorIndex == 3) {
          if (ret.0 == null) {
            // field@15987
            ret = InvalidValue(field(attr, a));
          }
        }
        // __add__@21
        // __add__@21
        // __add__@21
        // string@388
        // __add__@21
        // println@454
        println(this.component.name + "." + a + "> " + string(ret));
      }
    }
  }

  function setClasses(classObj: <none>, _: Dynamic) {
    if (classStr != null) {
      // split@7
      var cl = classStr.split(" ");
    } else {
      if (classObj != null) {
        // alloc_array@333
        // <none>@334
        cl = <none>(alloc_array([missing expr], 0));
        // fields@15986
        while (fields(classObj).length > 0) {
          if (fields(classObj).length <= 0) {
            var f = null;
          }
          f = fields(classObj).array[0];
          0++;
          // field@15987
          if (field(classObj, f)) {
            // split@7
            // join@61
            // push@64
          }
        }
      } else {
        // alloc_array@333
        // <none>@334
        cl = <none>(alloc_array([missing expr], 0));
      }
    }
    var prevClasses = this.classes;
    // alloc_bytes@14396
    // allocI32@53
    this.classes = allocI32(alloc_bytes(0), 0);
    while (cl.length > 0) {
      if (cl.length <= 0) {
        var c = null;
      }
      c = cl.array[0];
      0++;
      // trim@15799
      c = trim(c);
      if (c.length == 0) {
        continue;
      }
      // _hx_new@18253
      // push@302
    }
    if (this.classes.length == 0) {
      this.classes = null;
    }
    if (this.classes == null) {
    }
    if (prevClasses == null) {
    }
    if (this.classes.length != prevClasses.length) {
    } else {
      if (this.classes == null) {
      } else {
        while (this.classes.length > 0) {
          reg14++;
          if (this.classes.length <= 0) {
          }
          if (prevClasses.length <= 0) {
          }
          if (this.classes.bytes[0 << 2] != prevClasses.bytes[0 << 2]) {
            break;
          }
        }
      }
    }
    if (!false) {
      this.needStyleRefresh = true;
      // add@3811
      this.dirty.add(this);
      checkLoop();
    }
  }

  function appendClasses(classObj: <none>, _: Dynamic) {
    if (classStr != null) {
      // split@7
      var cl = classStr.split(" ");
    } else {
      if (classObj != null) {
        // alloc_array@333
        // <none>@334
        cl = <none>(alloc_array([missing expr], 0));
        // fields@15986
        while (fields(classObj).length > 0) {
          if (fields(classObj).length <= 0) {
            var f = null;
          }
          f = fields(classObj).array[0];
          0++;
          // field@15987
          if (field(classObj, f)) {
            // split@7
            // join@61
            // push@64
          }
        }
      } else {
        // alloc_array@333
        // <none>@334
        cl = <none>(alloc_array([missing expr], 0));
      }
    }
    var prevClasses = if (this.classes == null) {
      null;
    } else {
      // copy@316
      this.classes.copy();
    };
    while (cl.length > 0) {
      if (cl.length <= 0) {
        var c = null;
      }
      c = cl.array[0];
      0++;
      // trim@15799
      c = trim(c);
      if (c.length == 0) {
        continue;
      }
      // _hx_new@18253
      c = _hx_new(c);
      if (this.classes == null) {
        // alloc_bytes@14396
        alloc_bytes(4)[0 << 2] = c;
        0++;
        // allocI32@53
        this.classes = allocI32(alloc_bytes(4), 1);
      }
      // indexOf@314
      if (0 > this.classes.indexOf(c, null)) {
        // push@302
      }
    }
    if (this.classes != null) {
      if (this.classes.length == 0) {
        this.classes = null;
      }
    }
    if (this.classes == null) {
    }
    if (prevClasses == null) {
    }
    if (this.classes.length != prevClasses.length) {
    } else {
      if (this.classes == null) {
      } else {
        while (this.classes.length > 0) {
          reg14++;
          if (this.classes.length <= 0) {
          }
          if (prevClasses.length <= 0) {
          }
          if (this.classes.bytes[0 << 2] != prevClasses.bytes[0 << 2]) {
            break;
          }
        }
      }
    }
    if (!false) {
      this.needStyleRefresh = true;
      // add@3811
      this.dirty.add(this);
      checkLoop();
    }
  }

  function setClassKind(value: <none>, _: <none>) {
    // __add__@21
    kind = kind + "-";
    var full = if (value == null) {
      null;
    } else {
      // __add__@21
      // _hx_new@18253
      _hx_new(kind + value);
    };
    if (this.classes == null) {
      // alloc_bytes@14396
      // allocI32@53
      this.classes = allocI32(alloc_bytes(0), 0);
    }
    while (this.classes.length > 0) {
      if (this.classes.length <= 0) {
        var c = 0;
      }
      c = this.classes.bytes[0 << 2];
      0++;
      // toString@18093
      // startsWith@15800
      if (startsWith(toString(c), kind)) {
        if (full != null) {
          if (full == c) {
            return;
          }
        }
        // remove@313
        break;
      }
    }
    if (full != null) {
      // push@302
    } else {
      if (this.classes.length == 0) {
        this.classes = null;
      }
    }
    this.needStyleRefresh = true;
    // add@3811
    this.dirty.add(this);
    checkLoop();
  }

  function setId(_: <none>) {
    id = if (id == null) {
      null;
    } else {
      // _hx_new@18253
      _hx_new(id);
    };
    if (id != null) {
      if (id == this.id) {
        return;
      }
    }
    this.id = id;
    domkit.$Properties.updateComponentId(this);
    this.needStyleRefresh = true;
    // add@3811
    this.dirty.add(this);
    checkLoop();
  }

  function setAttribute(value: <none>, _: other): other {
    // get@3829
    p = get(p, false);
    if (p == null) {
      return [unknown enum variant];
    }
    if (p.id == domkit.$Properties.pid.id) {
      if (value.constructorIndex == 0) {
        var i = value.0;
        // setId@3807
        this.setId(i);
      } else {
        return InvalidValue(null);
      }
      return [unknown enum variant];
    }
    if (p.id == domkit.$Properties.pclass.id) {
      if (this.classes == null) {
        // alloc_bytes@14396
        // allocI32@53
        this.classes = allocI32(alloc_bytes(0), 0);
      }
      switch (value.constructorIndex) {
        default:
          return InvalidValue(null);
          i = value.0;
          // _hx_new@18253
          // push@302
        case 7:
          var vl = value.0;
          while (vl.length > 0) {
            if (vl.length <= 0) {
              var v = null;
            }
            v = vl.array[0];
            0++;
            if (v.constructorIndex == 0) {
              i = v.0;
              // _hx_new@18253
              // push@302
            }
            return InvalidValue(null);
          }
      }
      this.needStyleRefresh = true;
      // add@3811
      this.dirty.add(this);
      checkLoop();
      return [unknown enum variant];
    }
    var handler = if (this.component.propsHandler.length <= p.id) {
      null;
    } else {
      this.component.propsHandler.array[p.id];
    };
    if (handler == null) {
      return [unknown enum variant];
    }
    try {
      v = handler.parser(value);
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught(v).__exceptionMessage(), domkit.$InvalidProperty)) {
      var e = caught(v).__exceptionMessage();
      return InvalidValue(e.message);
    }
    throw v
    var found = false;
    while (this.style.length > 0) {
      if (this.style.length <= 0) {
        var s = null;
      }
      s = this.style.array[0];
      0++;
      if (s.p == p) {
        s.value = v;
        // remove@74
        // push@64
        found = true;
        break;
      }
    }
    if (!found) {
      // push@64
      while (this.currentSet.length > 0) {
        if (this.currentSet.length <= 0) {
          s = null;
        }
        s = this.currentSet.array[0];
        0++;
        if (s == p) {
          found = true;
          if (domkit.$Properties.KEEP_VALUES) {
            // initCurrentValues@3809
            this.initCurrentValues();
            // indexOf@75
            var idx = this.currentSet.indexOf(p, null);
            if (this.currentValues.length <= idx) {
              // __expand@84
              this.currentValues.__expand(idx);
            }
            this.currentValues.array[idx] = value;
            if (this.currentRuleStyles.length <= idx) {
              // __expand@84
              this.currentRuleStyles.__expand(idx);
            }
            this.currentRuleStyles.array[idx] = null;
          }
          break;
        }
      }
      if (!found) {
        if (domkit.$Properties.KEEP_VALUES) {
          // initCurrentValues@3809
          this.initCurrentValues();
          // push@64
          // push@64
        }
        // push@64
      }
    }
    if (p.hasTransition) {
      if (this.transitionValues == null) {
        this.transitionValues = new haxe.ds.IntMap@344();
      }
      // set@2579
      this.transitionValues.set(p.id, v);
    }
    handler.apply(this.obj, v);
    return [unknown enum variant];
  }

  function initCurrentValues() {
    if (this.currentValues == null) {
      // alloc_array@333
      // <none>@334
      while (this.currentSet.length > 0) {
        if (this.currentSet.length <= 0) {
          var s = null;
        }
        s = this.currentSet.array[0];
        0++;
        // push@64
      }
      this.currentValues = <none>(alloc_array([missing expr], 0));
    }
    if (this.currentRuleStyles == null) {
      // alloc_array@333
      // <none>@334
      while (this.currentSet.length > 0) {
        if (this.currentSet.length <= 0) {
          s = null;
        }
        s = this.currentSet.array[0];
        0++;
        // push@64
      }
      this.currentRuleStyles = <none>(alloc_array([missing expr], 0));
    }
  }
}

// <failed to decompile class domkit._Properties.DirtyList>

class domkit._Properties.$DirtyList extends hl.Class {

  dynamic function __constructor__() {
    this.addCount = 0;
  }
}

class domkit.$Properties extends hl.Class {
  var KEEP_VALUES: Bool;
  var EMPTY_CLASSES: hl.types.ArrayBytes_Int;
  var APPLY_LOOPS: Int;
  var pclass: domkit.Property;
  var pid: domkit.Property;

  dynamic function createNew(parent: domkit.Properties, args: hl.types.ArrayDyn, attributes: Dynamic): domkit.Properties {
    // get@3835
    var c = get(comp, null);
    if (parent == null) {
    }
    var value = c.make(args, parent.contentRoot);
    var p = value.dom;
    if (p == null) {
      p = new domkit.Properties@428(value, c);
      value.dom = p;
    }
    if (attributes != null) {
      // initAttributes@3803
      p.initAttributes(attributes);
    }
    return p;
  }

  dynamic function create(value: h2d.Object, attributes: Dynamic): domkit.Properties {
    if (value == null) {
      // thrown@23
      throw thrown("Component value is not set")
    }
    // get@3835
    var c = get(comp, null);
    var p = new domkit.Properties@428(value, c);
    if (attributes != null) {
      // initAttributes@3803
      p.initAttributes(attributes);
    }
    return p;
  }

  dynamic function checkLoop() {
    if (domkit.$Properties.APPLY_LOOPS > 100) {
      // thrown@23
      throw thrown("Infinite loop in apply style")
    }
  }

  dynamic function __constructor__(component: h2d.Object, _: domkit.Component) {
    this.depth = 0;
    this.transitionCount = 0;
    this.firstInit = true;
    this.needStyleRefresh = true;
    // alloc_array@333
    // <none>@334
    this.currentSet = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.style = <none>(alloc_array([missing expr], 0));
    this.focus = false;
    this.disabled = false;
    this.active = false;
    this.hover = false;
    this.obj = obj;
    this.component = component;
    this.contentRoot = obj;
    // onParentChanged@3792
    this.onParentChanged(null);
    this.needStyleRefresh = true;
    // add@3811
    this.dirty.add(this);
    checkLoop();
  }

  dynamic function updateComponentId() {}

  dynamic function sameClasses(cl2: hl.types.ArrayBytes_Int): Bool {
    if (cl1 == null) {
    }
    if (cl2 == null) {
    }
    if (cl1.length != cl2.length) {
      return false;
    }
    if (cl1 == null) {
      return true;
    }
    var ok = true;
    while (cl1.length > 0) {
      var i = 0;
      i++;
      if (cl1.length <= i) {
      }
      if (cl2.length <= i) {
      }
      if (cl1.bytes[i << 2] != cl2.bytes[i << 2]) {
        ok = false;
        break;
      }
    }
    return ok;
  }
}

class domkit.$SetAttributeResult extends hl.Enum {
  var Ok: other;
  var Unknown: other;
  var Unsupported: other;

  dynamic function InvalidValue(): other {
    return InvalidValue(reg0);
  }
}

