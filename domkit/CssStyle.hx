// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.$RuleStyle extends hl.Class {

  dynamic function __constructor__(value: domkit.Property, pos: other, _: other) {
    this.p = p;
    this.value = value;
    this.pos = pos;
  }
}

class domkit.$CssStyle extends hl.Class {
  var TAG: Int;

  dynamic function __constructor__() {
    this.inApply = false;
    this.compSize = 0;
    // alloc_array@333
    // <none>@334
    this.currentTransitions = <none>(alloc_array([missing expr], 0));
    this.useSmartCache = true;
    this.data = new domkit.CssData@2219();
  }

  dynamic function ruleMatch(e: domkit.Properties): Bool {
    if (c.id != 0) {
      if (c.id != e.id) {
        return false;
      }
    }
    if (c.pseudoClasses != 0) {
      if (c.pseudoClasses && 1 != 0) {
        if (!e.hover) {
          return false;
        }
      }
      if (c.pseudoClasses && 32 != 0) {
        if (!e.active) {
          return false;
        }
      }
      if (c.pseudoClasses && 64 != 0) {
        if (!e.disabled) {
          return false;
        }
      }
      if (c.pseudoClasses && 128 != 0) {
        if (!e.focus) {
          return false;
        }
      }
      if (c.pseudoClasses && 512 != 0) {
        var parent = if (e.obj.parent == null) {
          null;
        } else {
          e.obj.parent.dom;
        };
        if (parent == null) {
          return false;
        }
        var children = parent.obj.children;
        var index = parent.obj.children(true);
        if (c.pseudoClasses && 2 != 0) {
          if (children.length <= index) {
          }
          if (children.array[index] != e.obj) {
            return false;
          }
        }
        if (c.pseudoClasses && 4 != 0) {
          if (children.length <= parent.obj.children(false)) {
          }
          if (children.array[parent.obj.children(false)] != e.obj) {
            return false;
          }
        }
        if (c.pseudoClasses && 8 != 0) {
          // indexOf@75
          if (children.indexOf(e.obj, null) - index && 1 == 0) {
            return false;
          }
        }
        if (c.pseudoClasses && 16 != 0) {
          // indexOf@75
          if (children.indexOf(e.obj, null) - index && 1 != 0) {
            return false;
          }
        }
      }
    }
    if (c.component != null) {
      // isOfType@3833
      if (!e.component.isOfType(c.component)) {
        return false;
      }
    }
    if (c.className != null) {
      if (e.classes == null) {
        return false;
      }
      var found = false;
      var cl = c.className;
      while (e.classes.length > 0) {
        if (e.classes.length <= 0) {
          var cc = 0;
        }
        cc = e.classes.bytes[0 << 2];
        0++;
        if (cc == cl) {
          found = true;
          break;
        }
      }
      if (!found) {
        return false;
      }
      if (c.extraClasses != null) {
        while (c.extraClasses.length > 0) {
          if (c.extraClasses.length <= 0) {
            var cname = 0;
          }
          cname = c.extraClasses.bytes[0 << 2];
          0++;
          found = false;
          while (e.classes.length > 0) {
            if (e.classes.length <= 0) {
              cc = 0;
            }
            cc = e.classes.bytes[0 << 2];
            0++;
            if (cc == cname) {
              found = true;
              break;
            }
          }
          if (!found) {
            return false;
          }
        }
      }
    }
    if (c.parent != null) {
      var p = if (e.obj.parent == null) {
        null;
      } else {
        e.obj.parent.dom;
      };
      switch (c.relation) {
        case 0:
          while (p != null) {
            // ruleMatch@12386
            if (ruleMatch(c.parent, p)) {
              break;
            }
            if (p.obj.parent == null) {
            }
            p = p.obj.parent.dom;
          }
          if (p == null) {
            return false;
          }
        case 1:
          if (p != null) {
            // ruleMatch@12386
          }
          if (ruleMatch(c.parent, p)) {
          }
          return false;
          // thrown@23
          throw thrown("assert")
      }
    }
    return true;
  }
}

class domkit.$RuleTransition extends hl.Class {

  dynamic function __constructor__(time: domkit.Property, curve: Float, _: domkit.Curve) {
    this.p = p;
    this.time = time;
    this.curve = curve;
  }
}

class domkit.$CssTransition extends hl.Class {

  dynamic function __constructor__() {}
}

class domkit.$Rule extends hl.Class {

  dynamic function __constructor__() {}
}

class domkit.$CssData extends hl.Class {
  var CID: Int;
  var COMPONENTS: hl.types.ArrayObj;

  dynamic function __constructor__() {
    this.needsInit = false;
    this.bytesSize = 0;
    // alloc_array@333
    // <none>@334
    this.rules = <none>(alloc_array([missing expr], 0));
  }

  dynamic function registerComponent() {
    if (c != null) {
      if (0 > c.id) {
        // push@64
        reg3++;
        domkit.$CssData.CID = reg3;
        c.id = domkit.$CssData.CID;
      }
    }
  }
}

class domkit.CssStyle {
  var data: domkit.CssData;
  var useSmartCache: Bool;
  var currentTransitions: hl.types.ArrayObj;
  var componentsBits: hl.Bytes;
  var compSize: Int;
  var inApply: Bool;
  static var TAG: Int;

  static function __constructor__(_: domkit.CssStyle) {
    this.inApply = false;
    this.compSize = 0;
    // alloc_array@333
    // <none>@334
    this.currentTransitions = <none>(alloc_array([missing expr], 0));
    this.useSmartCache = true;
    this.data = new domkit.CssData@2219();
  }

  static function ruleMatch(c: domkit.CssClass, e: domkit.Properties): Bool {
    if (c.id != 0) {
      if (c.id != e.id) {
        return false;
      }
    }
    if (c.pseudoClasses != 0) {
      if (c.pseudoClasses && 1 != 0) {
        if (!e.hover) {
          return false;
        }
      }
      if (c.pseudoClasses && 32 != 0) {
        if (!e.active) {
          return false;
        }
      }
      if (c.pseudoClasses && 64 != 0) {
        if (!e.disabled) {
          return false;
        }
      }
      if (c.pseudoClasses && 128 != 0) {
        if (!e.focus) {
          return false;
        }
      }
      if (c.pseudoClasses && 512 != 0) {
        var parent = if (e.obj.parent == null) {
          null;
        } else {
          e.obj.parent.dom;
        };
        if (parent == null) {
          return false;
        }
        var children = parent.obj.children;
        var index = parent.obj.children(true);
        if (c.pseudoClasses && 2 != 0) {
          if (children.length <= index) {
          }
          if (children.array[index] != e.obj) {
            return false;
          }
        }
        if (c.pseudoClasses && 4 != 0) {
          if (children.length <= parent.obj.children(false)) {
          }
          if (children.array[parent.obj.children(false)] != e.obj) {
            return false;
          }
        }
        if (c.pseudoClasses && 8 != 0) {
          // indexOf@75
          if (children.indexOf(e.obj, null) - index && 1 == 0) {
            return false;
          }
        }
        if (c.pseudoClasses && 16 != 0) {
          // indexOf@75
          if (children.indexOf(e.obj, null) - index && 1 != 0) {
            return false;
          }
        }
      }
    }
    if (c.component != null) {
      // isOfType@3833
      if (!e.component.isOfType(c.component)) {
        return false;
      }
    }
    if (c.className != null) {
      if (e.classes == null) {
        return false;
      }
      var found = false;
      var cl = c.className;
      while (e.classes.length > 0) {
        if (e.classes.length <= 0) {
          var cc = 0;
        }
        cc = e.classes.bytes[0 << 2];
        0++;
        if (cc == cl) {
          found = true;
          break;
        }
      }
      if (!found) {
        return false;
      }
      if (c.extraClasses != null) {
        while (c.extraClasses.length > 0) {
          if (c.extraClasses.length <= 0) {
            var cname = 0;
          }
          cname = c.extraClasses.bytes[0 << 2];
          0++;
          found = false;
          while (e.classes.length > 0) {
            if (e.classes.length <= 0) {
              cc = 0;
            }
            cc = e.classes.bytes[0 << 2];
            0++;
            if (cc == cname) {
              found = true;
              break;
            }
          }
          if (!found) {
            return false;
          }
        }
      }
    }
    if (c.parent != null) {
      var p = if (e.obj.parent == null) {
        null;
      } else {
        e.obj.parent.dom;
      };
      switch (c.relation) {
        case 0:
          while (p != null) {
            // ruleMatch@12386
            if (ruleMatch(c.parent, p)) {
              break;
            }
            if (p.obj.parent == null) {
            }
            p = p.obj.parent.dom;
          }
          if (p == null) {
            return false;
          }
        case 1:
          if (p != null) {
            // ruleMatch@12386
          }
          if (ruleMatch(c.parent, p)) {
          }
          return false;
          // thrown@23
          throw thrown("assert")
      }
    }
    return true;
  }

  function onInvalidProperty(s: domkit.Properties, msg: domkit.RuleStyle, _: <none>) {}

  function addTransition(trans: domkit.Properties, h: domkit.RuleTransition, vtarget: domkit.PropertyHandler, _: Dynamic) {
    if (e.transitionValues == null) {
      e.transitionValues = new haxe.ds.IntMap@344();
    }
    // get@2580
    var vstart = e.transitionValues.get(trans.p.id);
    if (vstart == null) {
      vstart = h.defaultValue;
    }
    if (vtarget == null) {
      vtarget = h.defaultValue;
    }
    while (this.currentTransitions.length > 0) {
      if (this.currentTransitions.length <= 0) {
        var c = null;
      }
      c = this.currentTransitions.array[0];
      0++;
      if (c.properties == e) {
        if (c.trans.p == trans.p) {
          if (c.vstart == vtarget) {
            c.vstart = c.vtarget;
            c.progress = 1 - c.progress;
          }
          c.vstart = vstart;
          c.progress = 0;
          c.vtarget = vtarget;
          return;
        }
      }
    }
    var t = new domkit.CssTransition@19260();
    t.properties = e;
    t.handler = h;
    t.trans = trans;
    t.vstart = vstart;
    t.vtarget = vtarget;
    if (vtarget == null) {
    }
    // isOfType@387
    t.discrete = !isOfType(vtarget, hl.BaseType);
    t.progress = 0;
    e.transitionCount++;
    e.transitionCount = e.transitionCount;
    // push@64
  }

  function setCompBit(_: Int): Int {
    if (0 > id) {
      return -1;
    }
    var pos = id >> 3;
    var msk = 1 << id && 7;
    if (3 && msk == 0) {
      return 3;
    }
    return -1;
  }

  function getCurrentRules(): hl.types.ArrayObj {
    // bytes_fill@340
    bytes_fill(domkit._CssStyle.$BytesMap_Impl_.BUF, 0, 4, 0);
    // digest@497
    digest(domkit._CssStyle.$BytesMap_Impl_.BUF, this.componentsBits, this.data.bytesSize, 3);
    // get@2580
    while (this.data.rulesByComp.get(domkit._CssStyle.$BytesMap_Impl_.BUF[0]) != null) {
      // bytes_compare@32
      if (bytes_compare(this.data.rulesByComp.get(domkit._CssStyle.$BytesMap_Impl_.BUF[0]).bytes, 0, this.componentsBits, 0, this.data.bytesSize) == 0) {
        break;
      }
    }
    var rules = this.data.rulesByComp.get(domkit._CssStyle.$BytesMap_Impl_.BUF[0]).value;
    if (rules == null) {
      var prev = this.componentsBits;
      var change = false;
      while (domkit.$CssData.COMPONENTS.length > 0) {
        if (domkit.$CssData.COMPONENTS.length <= 0) {
          var c = null;
        }
        c = domkit.$CssData.COMPONENTS.array[0];
        0++;
        if (3 && 1 << c.id && 7 != 0) {
          var p = c.parent;
          while (p != null) {
            if (0 > p.id) {
              var v = -1;
            }
            if (3 && 1 << p.id && 7 == 0) {
              v = 3;
            }
            v = -1;
            if (0 <= v) {
              if (!change) {
                change = true;
                // sub@345
                prev = sub(this.componentsBits, 0, this.compSize);
              }
            }
            p = p.parent;
          }
        }
      }
      if (change) {
        // bytes_fill@340
        bytes_fill(domkit._CssStyle.$BytesMap_Impl_.BUF, 0, 4, 0);
        // digest@497
        digest(domkit._CssStyle.$BytesMap_Impl_.BUF, this.componentsBits, this.data.bytesSize, 3);
        // get@2580
        while (this.data.rulesByComp.get(domkit._CssStyle.$BytesMap_Impl_.BUF[0]) != null) {
          // bytes_compare@32
          if (bytes_compare(this.data.rulesByComp.get(domkit._CssStyle.$BytesMap_Impl_.BUF[0]).bytes, 0, this.componentsBits, 0, this.data.bytesSize) == 0) {
            break;
          }
        }
        rules = this.data.rulesByComp.get(domkit._CssStyle.$BytesMap_Impl_.BUF[0]).value;
      }
      if (rules == null) {
        // alloc_array@333
        // <none>@334
        rules = <none>(alloc_array([missing expr], 0));
        while (this.data.rules.length > 0) {
          if (this.data.rules.length <= 0) {
            var r = null;
          }
          r = this.data.rules.array[0];
          0++;
          var cl = r.cl;
          var ignore = false;
          while (cl != null) {
            if (cl.component != null) {
              var id = cl.component.id;
              if (id >> 3 && 1 << id && 7 == 0) {
                ignore = true;
                break;
              }
            }
            cl = cl.parent;
          }
          if (ignore) {
            continue;
          }
          // push@64
        }
        if (change) {
          // bytes_fill@340
          bytes_fill(domkit._CssStyle.$BytesMap_Impl_.BUF, 0, 4, 0);
          // digest@497
          digest(domkit._CssStyle.$BytesMap_Impl_.BUF, this.componentsBits, this.data.bytesSize, 3);
          // set@2579
          this.data.rulesByComp.set(domkit._CssStyle.$BytesMap_Impl_.BUF[0], new domkit.BytesCell@19266(this.data.rulesByComp.get(domkit._CssStyle.$BytesMap_Impl_.BUF[0]).bytes, rules, this.data.rules.array[0]));
        }
      }
      this.componentsBits = prev;
      // bytes_fill@340
      bytes_fill(domkit._CssStyle.$BytesMap_Impl_.BUF, 0, 4, 0);
      // digest@497
      digest(domkit._CssStyle.$BytesMap_Impl_.BUF, this.componentsBits, this.data.bytesSize, 3);
      // set@2579
      this.data.rulesByComp.set(domkit._CssStyle.$BytesMap_Impl_.BUF[0], new domkit.BytesCell@19266(this.data.rulesByComp.get(domkit._CssStyle.$BytesMap_Impl_.BUF[0]).bytes, rules, this.data.rules.array[0]));
    }
    return rules;
  }

  function syncDirty(_: domkit.Properties) {
    var dirty = e.dirty;
    while (!dirty.empty()) {
      // empty@3810
      var p = dirty.head;
      if (p.needStyleRefresh) {
        // applyStyle@12381
        this.applyStyle(p, false);
      }
      // remove@3812
      dirty.remove(p);
    }
  }

  function applyStyle(force: domkit.Properties, _: Bool) {
    // init@12477
    this.data.init();
    if (!this.useSmartCache) {
      // applyStyleRec@12382
      this.applyStyleRec(e, force, this.data.rules);
      return;
    }
    if (this.data.bytesSize > this.compSize) {
      this.compSize = this.data.bytesSize;
      // alloc@350
      this.componentsBits = alloc(this.compSize).b;
    }
    var prevApply = this.inApply;
    var prevBits = null;
    if (prevApply) {
      prevBits = this.componentsBits;
      // alloc@350
      this.componentsBits = alloc(this.compSize).b;
    } else {
      // bytes_fill@340
      bytes_fill(this.componentsBits, 0, this.compSize, 0);
    }
    var cur = if (e.obj.parent == null) {
      null;
    } else {
      e.obj.parent.dom;
    };
    while (cur != null) {
      if (0 <= cur.component.id) {
        if (3 && 1 << cur.component.id && 7 == 0) {
        }
      }
      if (cur.obj.parent == null) {
      }
      cur = cur.obj.parent.dom;
    }
    this.inApply = true;
    // applyStyleRec@12382
    this.applyStyleRec(e, force, null);
    this.inApply = prevApply;
    if (prevApply) {
      this.componentsBits = prevBits;
    }
  }

  function applyStyleRec(force: domkit.Properties, rules: Bool, _: hl.types.ArrayObj) {
    var prev = -1;
    if (this.useSmartCache) {
      prev = if (0 > e.component.id) {
        -1;
      } else {
        if (3 && 1 << e.component.id && 7 == 0) {
          3;
        } else {
          -1;
        };
      };
      if (0 <= prev) {
        rules = null;
      }
    }
    if (!e.needStyleRefresh) {
    }
    if (force) {
      // remove@3812
      e.dirty.remove(e);
      var firstInit = e.firstInit;
      e.firstInit = false;
      e.needStyleRefresh = false;
      var head = null;
      var transHead = null;
      domkit.$CssStyle.TAG++;
      domkit.$CssStyle.TAG = domkit.$CssStyle.TAG;
      var prevTransCount = e.transitionCount;
      while (e.style.length > 0) {
        if (e.style.length <= 0) {
          var p = null;
        }
        p = e.style.array[0];
        0++;
        p.p.tag = domkit.$CssStyle.TAG;
      }
      if (rules == null) {
        // getCurrentRules@12379
        rules = reg4.getCurrentRules();
      }
      while (rules.length > 0) {
        if (rules.length <= 0) {
          var r = null;
        }
        r = rules.array[0];
        0++;
        // ruleMatch@12386
        if (!ruleMatch(r.cl, e)) {
          continue;
        }
        var i = r.style.length - 1;
        while (0 <= i) {
          reg16--;
          if (r.style.length <= i) {
            p = null;
          }
          p = r.style.array[i];
          if (p.p.tag != domkit.$CssStyle.TAG) {
            p.p.tag = domkit.$CssStyle.TAG;
            p.next = head;
            head = p;
          }
        }
        if (r.transitions != null) {
          while (r.transitions.length > 0) {
            if (r.transitions.length <= 0) {
              var t = null;
            }
            t = r.transitions.array[0];
            0++;
            if (t.p.transTag != domkit.$CssStyle.TAG) {
              t.p.transTag = domkit.$CssStyle.TAG;
              t.next = transHead;
              transHead = t;
            }
          }
        }
      }
      var changed = false;
      domkit.$CssStyle.TAG++;
      domkit.$CssStyle.TAG = domkit.$CssStyle.TAG;
      i = e.currentSet.length - 1;
      while (0 <= i) {
        reg16--;
        if (e.currentSet.length <= i) {
          p = null;
        }
        p = e.currentSet.array[i];
        if (p.tag == domkit.$CssStyle.TAG) {
          p.tag = domkit.$CssStyle.TAG;
        }
        changed = true;
        // remove@74
        if (e.currentValues != null) {
          // splice@69
        }
        if (e.currentRuleStyles != null) {
          // splice@69
        }
        if (e.component.propsHandler.length <= p.id) {
          var h = null;
        }
        h = e.component.propsHandler.array[p.id];
        if (p.transTag == domkit.$CssStyle.TAG) {
          p.transTag = domkit.$CssStyle.TAG;
          while (true) {
            if (transHead.p == p) {
              // addTransition@12377
              addTransition(this, e, transHead, h, null);
              break;
            }
          }
          continue;
        }
        h.apply(e.obj, h.defaultValue);
        if (p.hasTransition) {
          // set@2579
          e.transitionValues.set(p.id, null);
        }
      }
      p = head;
      while (p != null) {
        var pr = p.p;
        if (e.component.propsHandler.length <= pr.id) {
          h = null;
        }
        h = e.component.propsHandler.array[pr.id];
        var next = p.next;
        p.next = null;
        if (h == null) {
          this.onInvalidProperty(e, p, "Unsupported property");
          p = next;
          continue;
        }
        if (p.lastHandler != h) {
          try {
            var value = h.parser(p.value);
            p.lastHandler = h;
            p.lastValue = value;
          }
          // caught@2493
          // isOfType@387
          if (isOfType(caught(value).__exceptionMessage(), domkit.$InvalidProperty)) {
            var err = caught(value).__exceptionMessage();
            this.onInvalidProperty(e, p, err.message);
            p = p;
            continue;
          }
          throw value
        }
        if (pr.transTag != domkit.$CssStyle.TAG) {
        }
        if (pr.transTag == domkit.$CssStyle.TAG) {
          if (!firstInit) {
            pr.transTag = domkit.$CssStyle.TAG;
            while (true) {
              if (reg36.p == pr) {
                // addTransition@12377
                addTransition(this, e, reg36, h, p.lastValue);
                break;
              }
            }
          }
        }
        h.apply(e.obj, p.lastValue);
        changed = true;
        if (pr.hasTransition) {
          if (e.transitionValues == null) {
            e.transitionValues = new haxe.ds.IntMap@344();
          }
          // set@2579
          e.transitionValues.set(pr.id, p.lastValue);
          pr.transTag = domkit.$CssStyle.TAG - 1;
        }
        if (pr.tag != domkit.$CssStyle.TAG) {
          if (domkit.$Properties.KEEP_VALUES) {
            // initCurrentValues@3809
            e.initCurrentValues();
            // push@64
            // push@64
          }
          // push@64
          pr.tag = domkit.$CssStyle.TAG;
        }
        if (domkit.$Properties.KEEP_VALUES) {
          // initCurrentValues@3809
          e.initCurrentValues();
          // indexOf@75
          var idx = e.currentSet.indexOf(pr, null);
          if (e.currentValues.length <= idx) {
            // __expand@84
            e.currentValues.__expand(idx);
          }
          e.currentValues.array[idx] = p.value;
          if (e.currentRuleStyles.length <= idx) {
            // __expand@84
            e.currentRuleStyles.__expand(idx);
          }
          e.currentRuleStyles.array[idx] = p;
        }
        p = p;
      }
      if (prevTransCount > 0) {
        i = 0;
        var max = this.currentTransitions.length;
        while (max > i) {
          reg18++;
          if (this.currentTransitions.length <= i) {
            var c = null;
          }
          c = this.currentTransitions.array[i];
          if (c.properties == e) {
            if (c.trans.p.transTag != domkit.$CssStyle.TAG) {
              // remove@74
              e.transitionCount--;
              e.transitionCount = e.transitionCount;
              reg18--;
              max--;
              if (c.trans.p.tag != domkit.$CssStyle.TAG) {
                // set@2579
                e.transitionValues.set(c.trans.p.id, c.handler.defaultValue);
              }
            }
          }
        }
      }
      t = reg36;
      while (t != null) {
        if (t.p.transTag == domkit.$CssStyle.TAG) {
          if (e.transitionValues != null) {
            // set@2579
            e.transitionValues.set(t.p.id, null);
          }
        }
        t = t.next;
      }
      if (changed) {
        while (e.style.length > 0) {
          if (e.style.length <= 0) {
            p = null;
          }
          p = e.style.array[0];
          0++;
          if (e.component.propsHandler.length <= p.p.id) {
            h = null;
          }
          h = e.component.propsHandler.array[p.p.id];
          if (h != null) {
            h.apply(e.obj, p.value);
          }
        }
        if (firstInit) {
          if (e.needStyleRefresh) {
            e.firstInit = true;
          }
        }
      }
      force = true;
    }
    var obj = e.obj;
    while (obj.children.length > 0) {
      if (obj.children.length <= 0) {
        c = null;
      }
      c = obj.children.array[0];
      0++;
      if (c.dom == null) {
        continue;
      }
      // applyStyleRec@12382
      reg4.applyStyleRec(c.dom, force, rules);
    }
    if (0 <= prev) {
    }
  }

  function updateTime(_: Float) {
    var i = 0;
    var max = this.currentTransitions.length;
    while (max > i) {
      reg6++;
      if (this.currentTransitions.length <= i) {
        var c = null;
      }
      c = this.currentTransitions.array[i];
      c.progress = c.progress + dt / c.trans.time;
      var current = null;
      c.progress = 1;
      current = c.vtarget;
      c.properties.transitionCount--;
      c.properties.transitionCount = c.properties.transitionCount;
      // remove@74
      reg6--;
      max--;
      if (c.handler.transition != null) {
        current = c.handler.transition(c.vstart, c.vtarget, c.trans.curve.<field0>(c.progress));
      }
      if (c.discrete) {
        current = c.vstart;
        current = c.vtarget;
      }
      var vstart = c.vstart;
      var vtarget = c.vtarget;
      current = vtarget - vstart * c.trans.curve.<field0>(c.progress) + vstart;
      c.handler.apply(c.properties.obj, current);
      // set@2579
      c.properties.transitionValues.set(c.trans.p.id, current);
    }
  }

  function add(_: hl.types.ArrayObj) {
    // add@12480
    this.data.add(sheet);
  }

  function clear() {
    // clear@12481
    this.data.clear();
  }
}

class domkit.CssData {
  var rules: hl.types.ArrayObj;
  var bytesSize: Int;
  var needsInit: Bool;
  var rulesByComp: haxe.ds.IntMap;
  static var CID: Int;
  static var COMPONENTS: hl.types.ArrayObj;

  static function __constructor__(_: domkit.CssData) {
    this.needsInit = false;
    this.bytesSize = 0;
    // alloc_array@333
    // <none>@334
    this.rules = <none>(alloc_array([missing expr], 0));
  }

  static function registerComponent(c: domkit.Component) {
    if (c != null) {
      if (0 > c.id) {
        // push@64
        reg3++;
        domkit.$CssData.CID = reg3;
        c.id = domkit.$CssData.CID;
      }
    }
  }

  function sortByPriority(r2: domkit.Rule, _: domkit.Rule): Int {
    if (r2.priority != r1.priority) {
      if (r2.priority > r1.priority) {
        return 1;
      }
      return -1;
    }
    return r2.id - r1.id;
  }

  function init() {
    if (this.needsInit) {
      this.needsInit = false;
      // closure : sortByPriority@12476
      if (this.sortByPriority == null) {
      } else {
        // closure : <none>@27648
      }
      // sort@68
      this.rules.sort(this.sortByPriority.<none>);
      var prev = domkit.$CssData.COMPONENTS.length;
      while (this.rules.length > 0) {
        if (this.rules.length <= 0) {
          var r = null;
        }
        r = this.rules.array[0];
        0++;
        var cl = r.cl;
        while (cl != null) {
          if (cl.component != null) {
            // registerComponent@12483
            registerComponent(cl.component);
          }
          cl = cl.parent;
        }
      }
      while (domkit.$CssData.COMPONENTS.length > prev) {
        reg8++;
        if (domkit.$CssData.COMPONENTS.length <= prev) {
          var c = null;
        }
        c = domkit.$CssData.COMPONENTS.array[prev];
        // iterator@537
        var c2 = domkit.$Component.COMPONENTS.iterator();
        while (c2.hasNext()) {
          c2 = c2.next();
          if (c2.parent == c) {
            // registerComponent@12483
            registerComponent(c2);
          }
        }
      }
      this.bytesSize = -1;
    }
    var reqSize = domkit.$CssData.CID >> 3 + 1;
    if (reqSize > this.bytesSize) {
      this.bytesSize = reqSize;
      this.rulesByComp = _hx_new();
    }
  }

  function getCache(_: hl.Bytes): hl.types.ArrayObj {
    // bytes_fill@340
    bytes_fill(domkit._CssStyle.$BytesMap_Impl_.BUF, 0, 4, 0);
    // digest@497
    digest(domkit._CssStyle.$BytesMap_Impl_.BUF, bits, this.bytesSize, 3);
    // get@2580
    while (this.rulesByComp.get(domkit._CssStyle.$BytesMap_Impl_.BUF[0]) != null) {
      // bytes_compare@32
      if (bytes_compare(this.rulesByComp.get(domkit._CssStyle.$BytesMap_Impl_.BUF[0]).bytes, 0, bits, 0, this.bytesSize) == 0) {
        break;
      }
    }
    return this.rulesByComp.get(domkit._CssStyle.$BytesMap_Impl_.BUF[0]).value;
  }

  function setCache(value: hl.Bytes, _: hl.types.ArrayObj) {
    // bytes_fill@340
    bytes_fill(domkit._CssStyle.$BytesMap_Impl_.BUF, 0, 4, 0);
    // digest@497
    digest(domkit._CssStyle.$BytesMap_Impl_.BUF, bits, this.bytesSize, 3);
    // set@2579
    this.rulesByComp.set(domkit._CssStyle.$BytesMap_Impl_.BUF[0], new domkit.BytesCell@19266([missing expr], value, [missing expr]));
  }

  function add(_: hl.types.ArrayObj) {
    while (sheet.length > 0) {
      if (sheet.length <= 0) {
        var r = null;
      }
      r = sheet.array[0];
      0++;
      while (r.classes.length > 0) {
        if (r.classes.length <= 0) {
          var cl = null;
        }
        cl = r.classes.array[0];
        0++;
        var nids = 0;
        var nothers = 0;
        var nnodes = 0;
        var notimp = false;
        var c = cl;
        while (c != null) {
          if (c.id != 0) {
            nids++;
          }
          if (c.component != null) {
            nnodes = nnodes + 32;
            var k = c.component.parent;
            while (k != null) {
              nnodes++;
              k = k.parent;
            }
          }
          if (c.pseudoClasses != 0) {
            var i = c.pseudoClasses;
            while (i != 0) {
              if (i && 1 != 0) {
                nothers++;
              }
              i = i >> 1;
            }
            if (c.pseudoClasses && 256 != 0) {
              notimp = true;
            }
          }
          if (c.className != null) {
            nothers++;
          }
          c = c.parent;
        }
        var priority = nids << 24 || nothers << 17 || nnodes;
        var important = null;
        var rule = new domkit.Rule@11644();
        rule.id = this.rules.length;
        rule.cl = c;
        // alloc_array@333
        // <none>@334
        rule.style = <none>(alloc_array([missing expr], 0));
        while (r.style.length > 0) {
          if (r.style.length <= 0) {
            var s = null;
          }
          s = r.style.array[0];
          0++;
          if (s.value.constructorIndex == 9) {
            if (s.value.0 == "important") {
              var val = s.value.1;
              if (important == null) {
                // alloc_array@333
                // <none>@334
                important = <none>(alloc_array([missing expr], 0));
              }
              // push@64
            }
            // push@64
          }
          // push@64
        }
        rule.priority = priority;
        if (notimp) {
          rule.priority = rule.priority - 1073741824;
        }
        if (r.transitions != null) {
          // alloc_array@333
          // <none>@334
          rule.transitions = <none>(alloc_array([missing expr], 0));
          while (r.transitions.length > 0) {
            if (r.transitions.length <= 0) {
              var t = null;
            }
            t = r.transitions.array[0];
            0++;
            // push@64
          }
        }
        if (rule.style.length <= 0) {
        }
        if (rule.transitions != null) {
          // push@64
        }
        if (important != null) {
          var tr = rule.transitions;
          rule.transitions = null;
          rule = new domkit.Rule@11644();
          rule.id = this.rules.length;
          rule.cl = c;
          rule.style = important;
          rule.priority = priority + 1073741824;
          rule.transitions = tr;
          // push@64
        }
      }
    }
    this.needsInit = true;
  }

  function clear() {
    // resize@83
    this.rules.resize(0);
    this.needsInit = true;
  }
}

class domkit._CssStyle.$BytesMap_Impl_ extends hl.Class {
  var BUF: hl.Bytes;

  dynamic function _hx_new(): haxe.ds.IntMap {
    return new haxe.ds.IntMap@344();
  }

  dynamic function makeHash(bytes: hl.Bytes, len: Int): Int {
    var buf = domkit._CssStyle.$BytesMap_Impl_.BUF;
    // bytes_fill@340
    bytes_fill(buf, 0, 4, 0);
    // digest@497
    digest(buf, bytes, len, 3);
    return buf[0];
  }

  dynamic function set(bytes: hl.Bytes, len: Int, value: Dynamic) {
    // bytes_fill@340
    bytes_fill(domkit._CssStyle.$BytesMap_Impl_.BUF, 0, 4, 0);
    // digest@497
    digest(domkit._CssStyle.$BytesMap_Impl_.BUF, bytes, len, 3);
    var h = domkit._CssStyle.$BytesMap_Impl_.BUF[0];
    var c = new domkit.BytesCell@19266([missing expr], value, [missing expr]);
    // set@2579
    this.set(h, c);
  }

  dynamic function get(bytes: hl.Bytes, len: Int): Dynamic {
    // bytes_fill@340
    bytes_fill(domkit._CssStyle.$BytesMap_Impl_.BUF, 0, 4, 0);
    // digest@497
    digest(domkit._CssStyle.$BytesMap_Impl_.BUF, bytes, len, 3);
    var h = domkit._CssStyle.$BytesMap_Impl_.BUF[0];
    // get@2580
    var c = this.get(h);
    var value = null;
    while (c != null) {
      // bytes_compare@32
      if (bytes_compare(c.bytes, 0, bytes, 0, len) == 0) {
        value = c.value;
        break;
      }
      c = c.next;
    }
    return value;
  }
}

class domkit.$BytesCell extends hl.Class {

  dynamic function __constructor__(value: hl.Bytes, next: Dynamic, _: domkit.BytesCell) {
    this.bytes = bytes;
    this.value = value;
    this.next = next;
  }
}

class domkit._CssStyle.$FastBytes_Impl_ extends hl.Class {

  dynamic function get(index: Int): Int {
    return [missing expr];
  }

  dynamic function fromBytes(): hl.Bytes {
    return bytes.b;
  }

  dynamic function sub(index: Int, len: Int): hl.Bytes {
    // sub@345
    return sub(this, index, len);
  }

  dynamic function set(index: Int, value: Int) {}
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

