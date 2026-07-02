// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.EntitySetup {
  var prefab: hrt.prefab.Resource;
  var references: hl.types.ArrayObj;
  var positions: haxe.ds.IntMap;
  var elements: hl.types.ArrayObj;
  var tagged: haxe.ds.StringMap;
  var currentTag: <none>;
  var mergeMap: haxe.ds.StringMap;
  var collider: h3d.col.Bounds;
  static var getSystemPositions_NO_POS: hl.types.ArrayObj;
  static var NULL_INF: other;
  static var CACHE: haxe.ds.StringMap;
  static var REFS: haxe.ds.StringMap;

  static function __constructor__(p: ent.EntitySetup, _: hrt.prefab.Resource) {
    this.prefab = p;
    if (p == null) {
      return;
    }
    if (hxd.res.$Resource.LIVE_UPDATE) {
      // watchRec@11737
      this.watchRec(p.reloadedVersion());
    }
    // reload@11739
    this.reload();
    // closure : <none>@28065
    // watch@4757
    p.watch(this.<none>);
  }

  static function getIdOverrideInParents(p: hrt.prefab.Prefab): <none> {
    // getReferenceInParents@11748
    var ref = getReferenceInParents(p);
    if (ref != null) {
      // getCdbType@4796
      if (ref.getCdbType() == "element") {
        var inf = ref.props;
        if (inf.props.flags && 1 << 3 != 0) {
          if (inf.id == null) {
            // thrown@23
            throw thrown("ID must not be null")
          }
          return inf.id;
        }
      }
    }
    return null;
  }

  static function locateObject(prefab: hrt.prefab.Prefab, from: h3d.scene.Object): h3d.scene.Object {
    if (from == null) {
      return null;
    }
    if (prefab._parent == null) {
      return from;
    }
    var parent = prefab._parent;
    if (parent.name == "_merged") {
    }
    // locateObject@11753
    var pobj = locateObject(parent, from);
    if (pobj == null) {
      return null;
    }
    // closure : <none>@28064
    var indexOf = prefab.<none>;
    var idx = indexOf(reg5);
    if (0 > idx) {
      return null;
    }
    while (pobj.children.length > 0) {
      reg14++;
      if (pobj.children.length <= 0) {
        var c = null;
      }
      c = pobj.children.array[0];
      if (c.name == prefab.name) {
        if (idx == 0) {
          return c;
        }
        idx--;
      }
    }
    return null;
  }

  static function clearCache() {
    ent.$EntitySetup.CACHE = new haxe.ds.StringMap@137();
    ent.$EntitySetup.REFS = new haxe.ds.StringMap@137();
  }

  static function fromPrefab(p: hrt.prefab.Resource): ent.EntitySetup {
    // mutex_acquire@19305
    mutex_acquire(hxd.fs.$Exclusive.e_lock);
    try {
      // alloc_array@333
      // get@532
      alloc_array([missing expr], 1)[0] = ent.$EntitySetup.CACHE.get(p.entry.<field10>());
      // <none>@334
      if (<none>(alloc_array([missing expr], 1)).length <= 0) {
      }
      if (<none>(alloc_array([missing expr], 1)).array[0] != null) {
        // check@14
        if (logic.gen.$GenPrefab.check(p)) {
        }
        if (null != null) {
          if (<none>(alloc_array([missing expr], 1)).length <= 0) {
          }
          // watchRec@11737
          <none>(alloc_array([missing expr], 1)).array[0].watchRec(null.reloadedVersion());
          while (null.hotReloadRes.length > 0) {
            if (null.hotReloadRes.length <= 0) {
            }
            0++;
            // load@14468
            // toPrefab@11790
            // closure : <none>@28063
            // watch@4757
            load(null.hotReloadRes.array[0].entry.<field10>()).toPrefab().watch(<none>(alloc_array([missing expr], 1)).<none>);
          }
        }
        if (<none>(alloc_array([missing expr], 1)).length <= 0) {
        }
      } else {
        if (<none>(alloc_array([missing expr], 1)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 1)).__expand(0);
        }
        <none>(alloc_array([missing expr], 1)).array[0] = new ent.EntitySetup@927(p);
        if (<none>(alloc_array([missing expr], 1)).length <= 0) {
        }
        // set@533
        ent.$EntitySetup.CACHE.set(p.entry.<field10>(), <none>(alloc_array([missing expr], 1)).array[0]);
        if (<none>(alloc_array([missing expr], 1)).length <= 0) {
        }
      }
    }
    // caught@2493
    if (true) {
      // mutex_release@19306
      mutex_release(hxd.fs.$Exclusive.e_lock);
      // thrown@23
      throw thrown(caught(<none>(alloc_array([missing expr], 1)).array[0]))
    }
    throw <none>(alloc_array([missing expr], 1)).array[0]
    // mutex_release@19306
    mutex_release(hxd.fs.$Exclusive.e_lock);
    return <none>(alloc_array([missing expr], 1)).array[0];
  }

  static function getPrefabCollider(prefab: hrt.prefab.Prefab): h3d.col.Bounds {
    var bounds = new h3d.col.Bounds@672();
    // check@14
    var obj = if (hrt.prefab.$Object3D.check(prefab)) {
      prefab;
    } else {
      null;
    };
    // getClass@15771
    if (getClass(prefab) != null) {
      if (getClass(prefab) == hrt.prefab.l3d.$Box) {
        var box = obj;
        // getAbsPos@4870
        var m = box.getAbsPos(true);
        var min.x = -0.5;
        var min.y = -0.5;
        var min.z = -0.5;
        var max.x = 0.5;
        var max.y = 0.5;
        var max.z = 0.5;
        min.x = min.x * m._11 + min.y * m._21 + min.z * m._31 + m._41;
        min.y = min.x * m._12 + min.y * m._22 + min.z * m._32 + m._42;
        min.z = min.x * m._13 + min.y * m._23 + min.z * m._33 + m._43;
        max.z = max.x * m._13 + max.y * m._23 + max.z * m._33 + m._43;
        max.x = max.x * m._11 + max.y * m._21 + max.z * m._31 + m._41;
        max.y = max.x * m._12 + max.y * m._22 + max.z * m._32 + m._42;
        bounds.xMin = min.x;
        bounds.xMax = min.x;
        bounds.yMin = min.y;
        bounds.yMax = min.y;
        bounds.zMin = min.z;
        bounds.zMax = min.z;
        bounds.xMin = max.x;
        bounds.xMax = max.x;
        bounds.yMin = max.y;
        bounds.yMax = max.y;
        bounds.zMin = max.z;
        bounds.zMax = max.z;
      }
    }
    return bounds;
  }

  static function getReferenceInParents(p: hrt.prefab.Prefab): hrt.prefab.Reference {
    var parent = p._parent;
    if (parent == null) {
      return null;
    }
    // check@14
    var ref = if (hrt.prefab.$Reference.check(p)) {
      p;
    } else {
      null;
    };
    if (ref != null) {
      return ref;
    }
    // getReferenceInParents@11748
    return getReferenceInParents(parent);
  }

  function watchRec(_: hrt.prefab.Prefab) {
    if (p.enabled) {
      // isOfType@387
    }
    if (isOfType(p, hrt.prefab.fx.$FX)) {
      return;
    }
    if (p._children() == "reference") {
      if (!p.editorOnly) {
        // exists@534
        if (!ent.$EntitySetup.REFS.exists(p.source)) {
          // set@533
          ent.$EntitySetup.REFS.set(p.source, this);
          // endsWith@16270
          if (endsWith(p.source, ".fx")) {
            return;
          }
          // load@14468
          // toPrefab@11790
          var res = load(p.source).toPrefab();
          p = res.reloadedVersion();
          // closure : <none>@28066
          // watch@4757
          res.watch(this.<none>);
          // watchRec@11737
          this.watchRec(p);
        }
      }
    }
    if (p._children != null) {
    }
    if (hrt.prefab.$Prefab.NULL_CHILDREN != null) {
      if (p._children != null) {
      }
    }
    var c = new haxe.iterators.ArrayIterator@8845(reg17);
    while (c.hasNext()) {
      c = c.next();
      // watchRec@11737
      this.watchRec(c);
    }
  }

  function initSubset(root: ent.EntitySetup, obj: h3d.scene.Object, _: h3d.scene.Object) {
    this.positions = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.references = <none>(alloc_array([missing expr], 0));
    if (parent.positions == null) {
    } else {
      if (parent.positions. == null) {
      }
    }
    while (new haxe.iterators.MapKeyValueIterator@12961(parent.positions).hasNext()) {
      var k = new haxe.iterators.MapKeyValueIterator@12961(parent.positions).next().key;
      var pl = new haxe.iterators.MapKeyValueIterator@12961(parent.positions).next().value;
      // alloc_array@333
      // <none>@334
      var nl = <none>(alloc_array([missing expr], 0));
      while (pl.length > 0) {
        if (pl.length <= 0) {
          var p = null;
        }
        p = pl.array[0];
        0++;
        // locateObject@11753
        var o = locateObject(p, root);
        if (o == null) {
          continue;
        }
        var cur = o;
        while (cur != null) {
          if (cur == obj) {
            break;
          }
          cur = cur.parent;
        }
        if (cur != null) {
          // push@64
        }
      }
      // set@2579
      this.positions.set(k, nl);
    }
  }

  function reload() {
    var isReloading = if (this.references != null) {
      true;
    } else {
      false;
    };
    // alloc_array@333
    // <none>@334
    this.references = <none>(alloc_array([missing expr], 0));
    this.positions = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.elements = <none>(alloc_array([missing expr], 0));
    this.tagged = new haxe.ds.StringMap@137();
    this.mergeMap = null;
    this.collider = null;
    this.currentTag = null;
    // loadRec@11744
    this.loadRec(this.prefab.reloadedVersion(), null);
    if (isReloading) {
      if ($Game._inst != null) {
        var entities = $Game._inst.worldEntities;
        while (entities.length > 0) {
          if (entities.length <= 0) {
            var e = null;
          }
          e = entities.array[0];
          0++;
          if (e.obj != null) {
            if (e.setup == null) {
            }
            if (e.setup != null) {
            }
          }
          if (false) {
            if (e.setup == null) {
            }
            // haveReference@11743
          }
          if (false) {
            e.<field55>();
          }
        }
        while (entities.length > 0) {
          if (entities.length <= 0) {
            e = null;
          }
          e = entities.array[0];
          0++;
          if (e.obj != null) {
            if (e.setup == null) {
            }
            if (e.setup != null) {
            }
          }
          if (false) {
            if (e.setup == null) {
            }
            // haveReference@11743
          }
          if (false) {
            e.<field52>();
          }
        }
        if (this.elements.length > 0) {
          // onCdbReload@4936
          $Game._inst.onCdbReload();
        }
      }
    }
  }

  function allowPos(rel: hrt.prefab.Prefab, flags: hrt.prefab.Prefab, _: Int): Bool {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var enabledRec = <none>(alloc_array([missing expr], 1));
    // closure : <none>@28067
    if (enabledRec.length <= 0) {
      // __expand@84
      enabledRec.__expand(0);
    }
    enabledRec.array[0] = enabledRec.<none>;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var editorRec = <none>(alloc_array([missing expr], 1));
    // closure : <none>@28068
    if (editorRec.length <= 0) {
      // __expand@84
      editorRec.__expand(0);
    }
    editorRec.array[0] = editorRec.<none>;
    if (flags && 2 == 0) {
      if (enabledRec.length <= 0) {
      }
      if (!enabledRec.array[0](p)) {
        return false;
      }
    }
    if (flags && 4 == 0) {
      if (editorRec.length <= 0) {
      }
      if (editorRec.array[0](p)) {
        return false;
      }
    }
    if (rel == null) {
      return true;
    }
    var curr = p._parent;
    while (curr != null) {
      if (curr == rel) {
        return true;
      }
      curr = curr._parent;
    }
    return false;
  }

  function getSystemPositions(relative: Int, flags: hrt.prefab.Prefab, _: other): hl.types.ArrayObj {
    // get@2580
    var pl = this.positions.get(kind);
    if (pl == null) {
      pl = ent.$EntitySetup.getSystemPositions_NO_POS;
    }
    // alloc_array@333
    // <none>@334
    while (pl.length > 0) {
      if (pl.length <= 0) {
        var p = null;
      }
      p = pl.array[0];
      0++;
      // allowPos@11740
      if (this.allowPos(p, relative, flags)) {
        // push@64
      }
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function getSystemPosition(relative: Int, flags: hrt.prefab.Prefab, _: other): hrt.prefab.Object3D {
    // get@2580
    var pl = this.positions.get(kind);
    if (pl != null) {
      while (pl.length > 0) {
        if (pl.length <= 0) {
          var p = null;
        }
        p = pl.array[0];
        0++;
        if (relative != null) {
          // allowPos@11740
        }
        if (this.allowPos(p, relative, flags)) {
          return p;
        }
      }
    }
    if (flags && 1 == 0) {
      // __add__@21
      if (_Data.$SpecialProps_kind_Impl_.NAMES.length <= kind) {
      }
      // __add__@21
      // thrown@23
      throw thrown(this.prefab.entry.<field10>() + " is missing " + _Data.$SpecialProps_kind_Impl_.NAMES.array[kind])
    }
    return null;
  }

  function haveReference(_: ent.EntitySetup): Bool {
    if (e == this) {
      return true;
    }
    while (this.references.length > 0) {
      if (this.references.length <= 0) {
        var r = null;
      }
      r = this.references.array[0];
      0++;
      if (r.entry.<field10>() == e.prefab.entry.<field10>()) {
        return true;
      }
    }
    return false;
  }

  function loadRec(pParent: hrt.prefab.Prefab, _: hrt.prefab.Prefab) {
    if (p.name == ent.ux.$WeaponModel.WEAPON_DEF_NAME) {
      return;
    }
    if (!p.enabled) {
      return;
    }
    var prev = this.currentTag;
    if (p.name == "Collide") {
      if (this.collider == null) {
        // getPrefabCollider@11750
        this.collider = getPrefabCollider(p);
      }
    }
    // getCdbType@4796
    if (p.getCdbType() == null) {
      if (p.props != null) {
        if (p.props["tag"] != null) {
          var tag = p.props["tag"];
          // get@532
          var tl = this.tagged.get(tag);
          if (tl == null) {
            // alloc_array@333
            // <none>@334
            tl = <none>(alloc_array([missing expr], 0));
            // set@533
            this.tagged.set(tag, tl);
          }
          this.currentTag = tag;
        }
      }
    } else {
      if (p.getCdbType() != null) {
        if (p.getCdbType().length == 7) {
          // string_compare@2484
        }
      }
      if (string_compare(p.getCdbType().bytes, "element", p.getCdbType().length) != 0) {
        if (p.getCdbType() != null) {
          if (p.getCdbType().length == 12) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(p.getCdbType().bytes, "specialProps", p.getCdbType().length) != 0) {
      } else {
        // check@14
        var obj = if (hrt.prefab.$Object3D.check(p)) {
          p;
        } else {
          null;
        };
        if (obj != null) {
          var inf = p.props;
          if (inf.id != null) {
            if (inf.props.flags && 1 << 3 == 0) {
              var id = inf.id;
              // getIdOverrideInParents@11749
              var idOverride = getIdOverrideInParents(p);
              if (idOverride != null) {
                id = idOverride;
              }
              // push@64
            }
          }
        }
        var spe = p.props;
        // check@14
        obj = if (hrt.prefab.$Object3D.check(p)) {
          p;
        } else {
          null;
        };
        if (obj != null) {
          // get@2580
          var pl = this.positions.get(spe.kind);
          if (pl == null) {
            // alloc_array@333
            // <none>@334
            pl = <none>(alloc_array([missing expr], 0));
            // set@2579
            this.positions.set(spe.kind, pl);
          }
          // push@64
        }
      }
    }
    if (this.currentTag != null) {
      // get@532
      // push@64
    }
    if (p._children() == "reference") {
      // check@14
      var ref = if (hrt.prefab.$Reference.check(p)) {
        p;
      } else {
        null;
      };
      // resolve@11762
      var pr = ref.resolve();
      // load@14468
      // toPrefab@11790
      var res = load(p.source).toPrefab();
      if (pr != null) {
        // isOfType@387
        if (!isOfType(pr, hrt.prefab.fx.$FX)) {
          var pr2 = pr.editorOnly(null, null, null);
          pr2._parent = p;
          pr2.name = "_merged";
          // push@64
          if (pr2._children != null) {
          }
          if (hrt.prefab.$Prefab.NULL_CHILDREN != null) {
            if (pr2._children != null) {
            }
          }
          var c = new haxe.iterators.ArrayIterator@8845(reg44);
          while (c.hasNext()) {
            c = c.next();
            // loadRec@11744
            this.loadRec(c, p);
          }
        }
      }
    }
    if (p._children != null) {
    }
    if (hrt.prefab.$Prefab.NULL_CHILDREN != null) {
      if (p._children != null) {
      }
    }
    c = new haxe.iterators.ArrayIterator@8845(reg44);
    while (c.hasNext()) {
      c = c.next();
      // loadRec@11744
      this.loadRec(c, null);
    }
    this.currentTag = prev;
  }

  function loadElementInf(opt: <none>, _: other): other {
    opt = if (opt == null) {
      false;
    } else {
      opt;
    };
    var inf = null;
    while (this.elements.length > 0) {
      if (this.elements.length <= 0) {
        var e = null;
      }
      e = this.elements.array[0];
      0++;
      if (e.id == kind) {
        inf = e.prefab.props;
        break;
      }
    }
    if (inf == null) {
      // alloc_array@333
      // loadCache@11798
      alloc_array([missing expr], 2)[0] = get_loader().loadCache("content/instances/common_elements.prefab", hrt.prefab.$Resource);
      // loadCache@11798
      alloc_array([missing expr], 2)[1] = get_loader().loadCache("content/specialNpcs.prefab", hrt.prefab.$Resource);
      // <none>@334
      while (<none>(alloc_array([missing expr], 2)).length > 0) {
        if (<none>(alloc_array([missing expr], 2)).length <= 0) {
          var f = null;
        }
        f = <none>(alloc_array([missing expr], 2)).array[0];
        0++;
        if (f.reloadedVersion()._children != null) {
        }
        if (hrt.prefab.$Prefab.NULL_CHILDREN != null) {
          if (f.reloadedVersion()._children != null) {
          }
          e = new haxe.iterators.ArrayIterator@8845(hrt.prefab.$Prefab.NULL_CHILDREN);
        }
        e = new haxe.iterators.ArrayIterator@8845(reg31);
        while (e.hasNext()) {
          e = e.next();
          var einf = e.props;
          if (einf != null) {
            if (einf.id == kind) {
              inf = einf;
              break;
            }
          }
        }
        if (inf != null) {
          break;
        }
      }
    }
    if (inf == null) {
      if (opt) {
        return null;
      }
      inf = ent.$EntitySetup.NULL_INF;
    }
    if (inf.props.baseElement != null) {
      // loadElementInf@11745
      var inf2 = this.loadElementInf(inf.props.baseElement, true);
      if (inf2 == null) {
        if (inf.props.baseElement == null) {
        }
        // __add__@21
        // __add__@21
        if (kind == null) {
        }
        // __add__@21
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("Base Element " + inf.props.baseElement + " referenced by " + kind + " is missing in " + this.prefab.entry.<field10>())
      }
      // mergeElementInf@11746
      inf = this.mergeElementInf(inf, inf2);
    }
    return inf;
  }

  function mergeElementInf(inf2: other, _: other): other {
    if (this.mergeMap != null) {
      inf = if (this.mergeMap != null) {
        if (inf.id == null) {
        }
        // __add__@21
        if (inf2.id == null) {
        }
        // __add__@21
        // get@532
        this.mergeMap.get(inf.id + "@" + inf2.id);
      } else {
        null;
      };
      if (inf != null) {
        return inf;
      }
    }
    // obj_copy@16411
    inf = obj_copy(inf);
    // copy@78
    inf.dialog = inf.dialog.copy();
    // obj_copy@16411
    inf.props = obj_copy(inf.props);
    // obj_copy@16411
    inf.props.vars = obj_copy(inf.props.vars);
    var dlgs = new haxe.ds.StringMap@137();
    while (inf.dialog.length > 0) {
      if (inf.dialog.length <= 0) {
        var d = null;
      }
      d = inf.dialog.array[0];
      var i = 0;
      i++;
      // set@533
      dlgs.set(d.id, i);
    }
    while (inf2.dialog.length > 0) {
      reg17++;
      if (inf2.dialog.length <= 0) {
        d = null;
      }
      d = inf2.dialog.array[0];
      // get@532
      var prev = dlgs.get(d.id);
      if (prev == null) {
        // push@64
        continue;
      }
      // closure : <none>@28069
      var mergeProps = (pold: Dynamic, pnew: Dynamic) -> {
        // fields@15986
        var pl = fields(pnew);
        if (pl.length == 0) {
          return pold;
        }
        // obj_copy@16411
        var p = obj_copy(pold);
        while (pl.length > 0) {
          if (pl.length <= 0) {
            var f = null;
          }
          f = pl.array[0];
          0++;
          // field@15987
          // setField@15989
          setField(p, f, field(pnew, f));
        }
        return p;
      };
      // closure : <none>@28070
      var mergeDialog = mergeProps.<none>;
      if (inf.dialog.length <= prev) {
      }
      if (inf.dialog.length <= prev) {
        // __expand@84
        inf.dialog.__expand(prev);
      }
      inf.dialog.array[prev] = mergeDialog(d, inf.dialog.array[prev]);
    }
    if (inf2.script != "") {
      // __add__@21
      // __add__@21
      inf.script = inf2.script + "
" + inf.script;
    }
    if (inf2.props.vars != null) {
      if (inf.props.vars == null) {
        // obj_copy@16411
        inf.props.vars = obj_copy(inf2.props.vars);
      } else {
        // fields@15986
        while (fields(inf2.props.vars).length > 0) {
          if (fields(inf2.props.vars).length <= 0) {
            var v = null;
          }
          v = fields(inf2.props.vars).array[0];
          0++;
          if (!inf.props.vars["has"](v)) {
            // field@15987
            // setField@15989
            setField(inf.props.vars, v, field(inf2.props.vars, v)["toDef"]());
          }
        }
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = "script";
    alloc_array([missing expr], 5)[1] = "dialog";
    alloc_array([missing expr], 5)[2] = "vars";
    alloc_array([missing expr], 5)[3] = "baseElement";
    alloc_array([missing expr], 5)[4] = "baseElementId";
    // <none>@334
    var ignoreFields = <none>(alloc_array([missing expr], 5));
    // fields@15986
    while (fields(inf2.props).length > 0) {
      if (fields(inf2.props).length <= 0) {
        var f = null;
      }
      f = fields(inf2.props).array[0];
      0++;
      // indexOf@75
      if (0 <= ignoreFields.indexOf(f, null)) {
        continue;
      }
      // field@15987
      v = field(inf2.props, f);
      // setField@15989
      setField(inf.props, f, v);
    }
    if (this.mergeMap == null) {
      this.mergeMap = new haxe.ds.StringMap@137();
    }
    if (inf.id == null) {
    }
    // __add__@21
    if (inf2.id == null) {
    }
    // __add__@21
    // set@533
    this.mergeMap.set(inf.id + "@" + inf2.id, inf);
    return inf;
  }

  function getClosestSpecialProp(toPos: Int, _: h3d.VectorImpl): hrt.prefab.Object3D {
    // getSystemPositions@11741
    var prefabs = this.getSystemPositions(kind, null, null);
    var closestPrefab = null;
    var closestD = 1000000000000000000000000000000;
    while (prefabs.length > 0) {
      if (prefabs.length <= 0) {
        var e = null;
      }
      e = prefabs.array[0];
      0++;
      // getAbsPos@4870
      var ep = e.getAbsPos(true);
      var ds = toPos.x - ep._41 * toPos.x - ep._41 + toPos.y - ep._42 * toPos.y - ep._42 + toPos.z - ep._43 * toPos.z - ep._43;
      closestD = ds;
      closestPrefab = e;
    }
    return closestPrefab;
  }
}

class ent.$EntitySetup extends hl.Class {
  var getSystemPositions_NO_POS: hl.types.ArrayObj;
  var NULL_INF: other;
  var CACHE: haxe.ds.StringMap;
  var REFS: haxe.ds.StringMap;

  dynamic function __constructor__(_: hrt.prefab.Resource) {
    this.prefab = p;
    if (p == null) {
      return;
    }
    if (hxd.res.$Resource.LIVE_UPDATE) {
      // watchRec@11737
      this.watchRec(p.reloadedVersion());
    }
    // reload@11739
    this.reload();
    // closure : <none>@28065
    // watch@4757
    p.watch(this.<none>);
  }

  dynamic function getIdOverrideInParents(): <none> {
    // getReferenceInParents@11748
    var ref = getReferenceInParents(p);
    if (ref != null) {
      // getCdbType@4796
      if (ref.getCdbType() == "element") {
        var inf = ref.props;
        if (inf.props.flags && 1 << 3 != 0) {
          if (inf.id == null) {
            // thrown@23
            throw thrown("ID must not be null")
          }
          return inf.id;
        }
      }
    }
    return null;
  }

  dynamic function locateObject(from: h3d.scene.Object): h3d.scene.Object {
    if (from == null) {
      return null;
    }
    if (prefab._parent == null) {
      return from;
    }
    var parent = prefab._parent;
    if (parent.name == "_merged") {
    }
    // locateObject@11753
    var pobj = locateObject(parent, from);
    if (pobj == null) {
      return null;
    }
    // closure : <none>@28064
    var indexOf = prefab.<none>;
    var idx = indexOf(reg5);
    if (0 > idx) {
      return null;
    }
    while (pobj.children.length > 0) {
      reg14++;
      if (pobj.children.length <= 0) {
        var c = null;
      }
      c = pobj.children.array[0];
      if (c.name == prefab.name) {
        if (idx == 0) {
          return c;
        }
        idx--;
      }
    }
    return null;
  }

  dynamic function clearCache() {
    ent.$EntitySetup.CACHE = new haxe.ds.StringMap@137();
    ent.$EntitySetup.REFS = new haxe.ds.StringMap@137();
  }

  dynamic function fromPrefab(): ent.EntitySetup {
    // mutex_acquire@19305
    mutex_acquire(hxd.fs.$Exclusive.e_lock);
    try {
      // alloc_array@333
      // get@532
      alloc_array([missing expr], 1)[0] = ent.$EntitySetup.CACHE.get(p.entry.<field10>());
      // <none>@334
      if (<none>(alloc_array([missing expr], 1)).length <= 0) {
      }
      if (<none>(alloc_array([missing expr], 1)).array[0] != null) {
        // check@14
        if (logic.gen.$GenPrefab.check(p)) {
        }
        if (null != null) {
          if (<none>(alloc_array([missing expr], 1)).length <= 0) {
          }
          // watchRec@11737
          <none>(alloc_array([missing expr], 1)).array[0].watchRec(null.reloadedVersion());
          while (null.hotReloadRes.length > 0) {
            if (null.hotReloadRes.length <= 0) {
            }
            0++;
            // load@14468
            // toPrefab@11790
            // closure : <none>@28063
            // watch@4757
            load(null.hotReloadRes.array[0].entry.<field10>()).toPrefab().watch(<none>(alloc_array([missing expr], 1)).<none>);
          }
        }
        if (<none>(alloc_array([missing expr], 1)).length <= 0) {
        }
      } else {
        if (<none>(alloc_array([missing expr], 1)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 1)).__expand(0);
        }
        <none>(alloc_array([missing expr], 1)).array[0] = new ent.EntitySetup@927(p);
        if (<none>(alloc_array([missing expr], 1)).length <= 0) {
        }
        // set@533
        ent.$EntitySetup.CACHE.set(p.entry.<field10>(), <none>(alloc_array([missing expr], 1)).array[0]);
        if (<none>(alloc_array([missing expr], 1)).length <= 0) {
        }
      }
    }
    // caught@2493
    if (true) {
      // mutex_release@19306
      mutex_release(hxd.fs.$Exclusive.e_lock);
      // thrown@23
      throw thrown(caught(<none>(alloc_array([missing expr], 1)).array[0]))
    }
    throw <none>(alloc_array([missing expr], 1)).array[0]
    // mutex_release@19306
    mutex_release(hxd.fs.$Exclusive.e_lock);
    return <none>(alloc_array([missing expr], 1)).array[0];
  }

  dynamic function getPrefabCollider(): h3d.col.Bounds {
    var bounds = new h3d.col.Bounds@672();
    // check@14
    var obj = if (hrt.prefab.$Object3D.check(prefab)) {
      prefab;
    } else {
      null;
    };
    // getClass@15771
    if (getClass(prefab) != null) {
      if (getClass(prefab) == hrt.prefab.l3d.$Box) {
        var box = obj;
        // getAbsPos@4870
        var m = box.getAbsPos(true);
        var min.x = -0.5;
        var min.y = -0.5;
        var min.z = -0.5;
        var max.x = 0.5;
        var max.y = 0.5;
        var max.z = 0.5;
        min.x = min.x * m._11 + min.y * m._21 + min.z * m._31 + m._41;
        min.y = min.x * m._12 + min.y * m._22 + min.z * m._32 + m._42;
        min.z = min.x * m._13 + min.y * m._23 + min.z * m._33 + m._43;
        max.z = max.x * m._13 + max.y * m._23 + max.z * m._33 + m._43;
        max.x = max.x * m._11 + max.y * m._21 + max.z * m._31 + m._41;
        max.y = max.x * m._12 + max.y * m._22 + max.z * m._32 + m._42;
        bounds.xMin = min.x;
        bounds.xMax = min.x;
        bounds.yMin = min.y;
        bounds.yMax = min.y;
        bounds.zMin = min.z;
        bounds.zMax = min.z;
        bounds.xMin = max.x;
        bounds.xMax = max.x;
        bounds.yMin = max.y;
        bounds.yMax = max.y;
        bounds.zMin = max.z;
        bounds.zMax = max.z;
      }
    }
    return bounds;
  }

  dynamic function getReferenceInParents(): hrt.prefab.Reference {
    var parent = p._parent;
    if (parent == null) {
      return null;
    }
    // check@14
    var ref = if (hrt.prefab.$Reference.check(p)) {
      p;
    } else {
      null;
    };
    if (ref != null) {
      return ref;
    }
    // getReferenceInParents@11748
    return getReferenceInParents(parent);
  }
}

static function <none>(_: hl.types.ArrayObj) {
  if (reg0.length <= 0) {
  }
  // reload@11739
  reg0.array[0].reload();
}

static function <none>(parent: hrt.prefab.Prefab, _: hrt.prefab.Prefab): Int {
  var idx = 0;
  if (reg1.name == "_merged") {
    if (reg1._children != null) {
    }
    if (hrt.prefab.$Prefab.NULL_CHILDREN != null) {
      if (reg1._children != null) {
      }
    }
    var c = new haxe.iterators.ArrayIterator@8845(reg11);
    while (c.hasNext()) {
      c = c.next();
      if (c.enabled) {
        if (c.name == parent.name) {
          if (c == parent) {
            return idx;
          }
          idx++;
        }
      }
    }
    parent = reg1._parent;
  }
  if (parent._children != null) {
  }
  if (hrt.prefab.$Prefab.NULL_CHILDREN != null) {
    if (parent._children != null) {
    }
  }
  c = new haxe.iterators.ArrayIterator@8845(reg11);
  while (c.hasNext()) {
    c = c.next();
    if (c.enabled) {
      if (c.name == parent.name) {
        if (c == parent) {
          return idx;
        }
        idx++;
      }
    }
  }
  return -1;
}

static function <none>(_: ent.EntitySetup) {
  // reload@11739
  reg0.reload();
}

static function <none>(_: ent.EntitySetup) {
  // reload@11739
  reg0.reload();
}

static function <none>(p: hl.types.ArrayObj, _: hrt.prefab.Prefab): Bool {
  if (!reg1.enabled) {
    return false;
  }
  if (reg1._parent == null) {
    return true;
  }
  if (p.length <= 0) {
  }
  return p.array[0](reg1._parent);
}

static function <none>(p: hl.types.ArrayObj, _: hrt.prefab.Prefab): Bool {
  if (reg1.editorOnly) {
    return true;
  }
  if (reg1._parent == null) {
    return false;
  }
  if (p.length <= 0) {
  }
  return p.array[0](reg1._parent);
}

static function <none>(pold: Dynamic, pnew: Dynamic): Dynamic {
  // fields@15986
  var pl = fields(pnew);
  if (pl.length == 0) {
    return pold;
  }
  // obj_copy@16411
  var p = obj_copy(pold);
  while (pl.length > 0) {
    if (pl.length <= 0) {
      var f = null;
    }
    f = pl.array[0];
    0++;
    // field@15987
    // setField@15989
    setField(p, f, field(pnew, f));
  }
  return p;
}

static function <none>(_: Function, _: other, _: other): other {
  return reg0(reg1, reg2);
}

static function <none>(old: Function, dnew: other, _: other): other {
  // obj_copy@16411
  var d = obj_copy(dnew);
  if (reg2.text != "") {
    if (reg2.text != null) {
      d.text = reg2.text;
    }
  }
  if (reg2.choices.length > 0) {
    d.choices = reg2.choices;
  }
  if (old == null) {
  } else {
    // closure : <none>@28071
  }
  reg2.props = old.<none>(reg2.props, d.props);
  return d;
}

