// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.dat.Ship extends st.dat.Struct {
  var version: Int;
  var name: <none>;
  var kind: <none>;
  var pieces: hxbit.ArrayProxyData;
  var decals: hxbit.ArrayProxyData;
  var groups: hxbit.ArrayProxyData;
  var size: other;
  static var FILE_VERSION: Int;
  static var __variants: hl.types.ArrayObj;
  static var __clid: Int;

  static function appendConnectedPieces(data: st.dat.Ship, p: st.dat.Piece, connectedPieces: hl.types.ArrayObj) {
    while (connectedPieces.length > 0) {
      if (connectedPieces.length <= 0) {
      }
      0++;
      if (connectedPieces.array[0].id == p.id) {
        break;
      }
    }
    if (!true) {
      // push@64
    }
    while (p.links.length > 0) {
      if (p.links.length <= 0) {
        var l = 0;
      }
      l = p.links.bytes[0 << 2];
      0++;
      if (data.pieces.array.length <= l) {
        var piece = null;
      }
      piece = data.pieces.array.array[l];
      if (piece != null) {
        if (data.pieces.array.length <= l) {
        }
        // appendConnectedPieces@10801
        appendConnectedPieces(data, data.pieces.array.array[l], reg6);
      }
    }
  }

  static function debugCheckEquipmentStateMatchesModel(eItem: st.ItemBase, eid: other, mItem: st.ItemBase) {
    // isShipSimilar@10535
    var matching = isShipSimilar(eItem, mItem);
    if (!matching) {
      if (eid == null) {
      } else {
        // toString@23385
      }
      // __add__@21
      // __add__@21
      // toDebugString@6690
      // __add__@21
      // __add__@21
      // toDebugString@6690
      // __add__@21
      var s = "Equipment state " + toString(eid) + " item " + eItem.toDebugString() + " mismatches ship model item " + mItem.toDebugString();
      new dynobj@10325()["fileName"] = "src/st/dat/Ship.hx";
      new dynobj@10325()["lineNumber"] = 237;
      new dynobj@10325()["className"] = "st.dat.Ship";
      new dynobj@10325()["methodName"] = "debugCheckEquipmentStateMatchesModel";
      trace(s);
    }
  }

  static function getErrors(data: st.dat.Ship, shipStats: logic.ShipStats): hl.types.ArrayObj {
    if (shipStats == null) {
      shipStats = new logic.ShipStats@1028(data);
    }
    // alloc_array@333
    // <none>@334
    var errors = <none>(alloc_array([missing expr], 0));
    // appendConsistencyErrors@10804
    appendConsistencyErrors(data, errors);
    if (errors.length == 0) {
      // appendErrors@10817
      shipStats.appendErrors(errors);
    }
    return errors;
  }

  static function getItemWithState(modelItem: st.ItemBase, eid: Int, equipmentStates: haxe.ds.IntMap): st.ItemBase {
    // get@2580
    var e = equipmentStates.get(eid);
    if (e == null) {
      return modelItem;
    }
    // toItem@10728
    var item = e.toItem();
    // debugCheckEquipmentStateMatchesModel@10799
    debugCheckEquipmentStateMatchesModel(item, null, modelItem);
    return item;
  }

  static function appendConsistencyErrors(data: st.dat.Ship, result: hl.types.ArrayObj) {
    if (data.pieces.array.length == 0) {
      // push@64
      return;
    }
    // alloc_array@333
    // <none>@334
    if (data.pieces == null) {
    }
    while (data.pieces.array.length > 0) {
      reg7++;
      if (data.pieces.array.length <= 0) {
        var p = null;
      }
      p = data.pieces.array.array[0];
      // getKind@10820
      // isItemOfType@20588
      if (isItemOfType(p.getKind(), "ShipCockpit")) {
        // push@64
      }
    }
    var cockpits = <none>(alloc_array([missing expr], 0)).length;
    var requiredCockpitCount = 1;
    if (cockpits != requiredCockpitCount) {
      // push@64
      return;
    }
    var uniqueTags = new haxe.ds.StringMap@137();
    // getItems@10770
    while (data.getItems(null, null).length > 0) {
      if (data.getItems(null, null).length <= 0) {
        var it = null;
      }
      it = data.getItems(null, null).array[0];
      0++;
      // getTags@6653
      while (it.getTags().length > 0) {
        if (it.getTags().length <= 0) {
          var t = null;
        }
        t = it.getTags().array[0];
        0++;
        // get@532
        var inf = $Data.itemTag.byId.get(t);
        // exists@534
        if (uniqueTags.exists(t)) {
          // push@64
          return;
        }
        if (inf.props.flags && 1 << 0 != 0) {
          // set@533
          uniqueTags.set(t, true);
        }
      }
    }
    // getHanglingPieces@10803
    var hanglingPieces = getHanglingPieces(data).length;
    if (hanglingPieces > 0) {
      // push@64
    }
  }

  static function getConnectedPieces(data: st.dat.Ship, cockpit: st.dat.Piece): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var connectedPieces = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var testedPieces = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var queue = <none>(alloc_array([missing expr], 0));
    // push@64
    // push@64
    while (queue.length != 0) {
      // shift@66
      var currentPiece = queue.shift();
      // push@64
      while (currentPiece.links.length > 0) {
        if (currentPiece.links.length <= 0) {
          var l = 0;
        }
        l = currentPiece.links.bytes[0 << 2];
        0++;
        var linkedPiece = null;
        if (data.pieces == null) {
        }
        while (data.pieces.array.length > 0) {
          reg19++;
          if (data.pieces.array.length <= 0) {
          }
          if (data.pieces.array.array[0].id == l) {
            linkedPiece = data.pieces.array.array[0];
            break;
          }
        }
        if (linkedPiece != null) {
          // contains@73
          if (!testedPieces.contains(linkedPiece)) {
            // push@64
            // push@64
          }
        }
      }
    }
    return connectedPieces;
  }

  static function shipUnserialize(data: haxe.io.Bytes): st.dat.Ship {
    // load@5230
    return load(data, st.dat.$ShipBlueprint, null, null).ship;
  }

  static function getHanglingPieces(data: st.dat.Ship): hl.types.ArrayObj {
    var cockpit = null;
    if (data.pieces == null) {
    }
    while (data.pieces.array.length > 0) {
      reg7++;
      if (data.pieces.array.length <= 0) {
      }
      // getKind@10820
      // isItemOfType@20588
      if (isItemOfType(data.pieces.array.array[0].getKind(), "ShipCockpit")) {
        cockpit = data.pieces.array.array[0];
        break;
      }
    }
    if (cockpit == null) {
      if (data.pieces == null) {
      }
      // copy@78
      return data.pieces.array.copy();
    }
    // getConnectedPieces@10802
    var connectedPieces = getConnectedPieces(data, cockpit);
    // alloc_array@333
    // <none>@334
    if (data.pieces == null) {
    }
    while (data.pieces.array.length > 0) {
      if (data.pieces.array.length <= 0) {
      }
      0++;
      while (connectedPieces.length > 0) {
        if (connectedPieces.length <= 0) {
        }
        0++;
        if (connectedPieces.array[0].id == data.pieces.array.array[0].id) {
          break;
        }
      }
      if (connectedPieces.array[0] == null) {
        // push@64
      }
    }
    return <none>(alloc_array([missing expr], 0));
  }

  static function doUnserialize(ctx: hxbit.Serializer): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.dat.Ship");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.dat.$Ship.__variants.length <= clid) {
      null;
    } else {
      st.dat.$Ship.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  static function getMultiSchema(forSave: other): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.dat.$Ship.__variants.length > 0) {
      if (st.dat.$Ship.__variants.length <= 0) {
        var v = null;
      }
      v = st.dat.$Ship.__variants.array[0];
      0++;
      // createEmptyInstance@16346
      var sv = createEmptyInstance(v).getSerializeSchema(true);
      // getClassName@15770
      // push@64
      // alloc_array@333
      // <none>@334
      while (sv.fieldsTypes.length > 0) {
        if (sv.fieldsTypes.length <= 0) {
          var t = null;
        }
        t = sv.fieldsTypes.array[0];
        var i = 0;
        i++;
        if (sv.fieldsNames.length <= i) {
        }
        // push@64
      }
      // push@64
    }
    return s;
  }

  static function __constructor__(name: st.dat.Ship, kind: <none>, _: <none>) {
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    if (this.obj != null) {
    }
    if (this.pieces != null) {
      this.pieces.obj = null;
    }
    this.pieces = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
    if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) != null) {
      if (this. == null) {
        this. = this;
      }
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).obj = this;
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).bit = 0;
    }
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    if (this.obj != null) {
    }
    if (this.decals != null) {
      this.decals.obj = null;
    }
    this.decals = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
    if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) != null) {
      if (this. == null) {
        this. = this;
      }
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).obj = this;
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).bit = 0;
    }
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          <none>(alloc_array([missing expr], 0)).array[0]["bindHost"](new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    if (this.obj != null) {
    }
    if (this.groups != null) {
      this.groups.obj = null;
    }
    this.groups = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
    if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) != null) {
      if (this. == null) {
        this. = this;
      }
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).obj = this;
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).bit = 0;
    }
    if (this.obj != null) {
    }
    this.version = st.dat.$Ship.FILE_VERSION;
    if (this.obj != null) {
    }
    this.name = name;
    if (this.obj != null) {
    }
    this.kind = kind;
  }

  static function isValid(data: st.dat.Ship): Bool {
    // getErrors@10805
    var errors = getErrors(data, null);
    if (errors.length == 0) {
    }
    return false;
  }

  static function doUnserializeReadable(data: <none>): st.dat.Ship {
    // decode@17822
    // run@23384
    // shipUnserialize@10807
    return shipUnserialize(run(decode(data, null), null));
  }

  function getData(): other {
    if (this.kind != null) {
    }
    // get@532
    return $Data.shipModel.byId.get("EditorTemplate");
  }

  function patch() {
    if (this.decals == null) {
    }
    while (this.decals.array.length > 0) {
      reg6++;
      if (this.decals.array.length <= 0) {
        var d = null;
      }
      d = this.decals.array.array[0];
      // patch@15141
      d.patch();
    }
  }

  function getName(_: other): <none> {
    raw = if (raw == null) {
      false;
    } else {
      raw;
    };
    if (this.name != null) {
      if (raw) {
        return this.name;
      }
      // htmlEscape@16268
      return htmlEscape(this.name, null);
    }
    if (this.kind != null) {
    }
    // get@532
    return $Data.shipModel.byId.get("EditorTemplate").name;
  }

  function getParts(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var arr = <none>(alloc_array([missing expr], 0));
    if (this.pieces == null) {
    }
    while (this.pieces.array.length > 0) {
      reg9++;
      if (this.pieces.array.length <= 0) {
        var p = null;
      }
      p = this.pieces.array.array[0];
      // toItem@10821
      var item = p.toItem();
      // getInfo@6670
      // get_type@1433
      var type = get_type(item.getInfo());
      if (type.props.flags && 1 << 4 == 0) {
        if (0 > p.id) {
          // thrown@23
          throw thrown("Invalid piece ID")
        }
        // push@64
      }
      // getModule@10823
      var module = p.getModule();
      if (module != null) {
        // getInfo@6670
        // get_type@1433
        type = get_type(module.getInfo());
        if (type.props.flags && 1 << 4 == 0) {
          if (0 > p.id) {
            // thrown@23
            throw thrown("Invalid piece ID")
          }
          p.id << 4++;
          // push@64
        }
      }
    }
    return arr;
  }

  function getItems(ignoreDecorative: haxe.ds.IntMap, _: other): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var arr = <none>(alloc_array([missing expr], 0));
    if (equipmentStates == null) {
      if (this.pieces == null) {
      }
      while (this.pieces.array.length > 0) {
        reg11++;
        if (this.pieces.array.length <= 0) {
          var p = null;
        }
        p = this.pieces.array.array[0];
        // toItem@10821
        // push@64
        // getModule@10823
        var module = p.getModule();
        if (module != null) {
          // push@64
        }
      }
    } else {
      if (this.pieces == null) {
      }
      while (this.pieces.array.length > 0) {
        reg11++;
        if (this.pieces.array.length <= 0) {
          p = null;
        }
        p = this.pieces.array.array[0];
        if (0 > p.id) {
          // thrown@23
          throw thrown("Invalid piece ID")
        }
        var eid = p.id << 4;
        // toItem@10821
        // getItemWithState@10800
        var item = getItemWithState(p.toItem(), eid, equipmentStates);
        // push@64
        // getModule@10823
        var srcModule = p.getModule();
        if (srcModule != null) {
          if (0 > p.id) {
            // thrown@23
            throw thrown("Invalid piece ID")
          }
          p.id << 4++;
          // getItemWithState@10800
          module = getItemWithState(srcModule, p.id << 4, equipmentStates);
          // push@64
        }
      }
    }
    if (ignoreDecorative) {
      // alloc_array@333
      // <none>@334
      while (arr.length > 0) {
        if (arr.length <= 0) {
        }
        0++;
        if (arr.array[0].inf.type != "ShipDecorative") {
          // push@64
        }
      }
      arr = <none>(alloc_array([missing expr], 0));
    }
    return arr;
  }

  function getItemCounts(ignoreDecorative: haxe.ds.IntMap, _: other): hl.types.ArrayObj {
    var arr = _hx_new();
    // getItems@10770
    while (this.getItems(equipmentStates, ignoreDecorative).length > 0) {
      if (this.getItems(equipmentStates, ignoreDecorative).length <= 0) {
        var it = null;
      }
      it = this.getItems(equipmentStates, ignoreDecorative).array[0];
      0++;
      // add@20254
      add(arr, it, null);
    }
    return arr;
  }

  function get_attributes(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    if (this.kind != null) {
    }
    // get@532
    while ($Data.shipModel.byId.get("EditorTemplate").attributes.length > 0) {
      reg14++;
      if ($Data.shipModel.byId.get("EditorTemplate").attributes.length <= 0) {
        var a = null;
      }
      a = $Data.shipModel.byId.get("EditorTemplate").attributes.array[0];
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function isSame(_: st.dat.Ship): Bool {
    if (this.kind != null) {
      if (this.kind == with.kind) {
        return true;
      }
    }
    // closure : <none>@41901
    var quickser = (ship: other) -> {
      var s = new hxbit.Serializer@813();
      ship.serialize(s);
      // getBytes@5143
      return s.getBytes();
    };
    // compare@356
    if (quickser(this).compare(quickser(with)) == 0) {
    }
    return false;
  }

  function getAttribute(_: <none>): Float {
    // get@20993
    var calc = get(k);
    // get_attributes@10772
    while (this.get_attributes().length > 0) {
      if (this.get_attributes().length <= 0) {
        var a = null;
      }
      a = this.get_attributes().array[0];
      0++;
      if (a.attrId == calc.attr) {
        if (a.value != 0) {
          calc.tot = calc.tot + a.value;
          calc.max = a.value;
          calc.count++;
          calc.count = calc.count;
        }
      }
    }
    if (this.pieces == null) {
    }
    while (this.pieces.array.length > 0) {
      reg7++;
      if (this.pieces.array.length <= 0) {
        var p = null;
      }
      p = this.pieces.array.array[0];
      // calcAttribute@10825
      p.calcAttribute(k, calc);
    }
    // get_value@20990
    return calc.get_value();
  }

  function hasItem(_: <none>): Bool {
    if (this.pieces == null) {
    }
    while (this.pieces.array.length > 0) {
      reg6++;
      if (this.pieces.array.length <= 0) {
        var p = null;
      }
      p = this.pieces.array.array[0];
      // hasItem@10824
      if (p.hasItem(kind)) {
        return true;
      }
    }
    return false;
  }

  function hasItemOfType(_: <none>): Bool {
    // getItems@10770
    var items = this.getItems(null, null);
    while (items.length > 0) {
      if (items.length <= 0) {
        var i = null;
      }
      i = items.array[0];
      0++;
      // isType@6650
      if (i.isType(type)) {
        return true;
      }
    }
    return false;
  }

  function getItemsOfType(_: <none>): hl.types.ArrayObj {
    // getItems@10770
    var items = this.getItems(null, null);
    // alloc_array@333
    // <none>@334
    var ret = <none>(alloc_array([missing expr], 0));
    while (items.length > 0) {
      if (items.length <= 0) {
        var i = null;
      }
      i = items.array[0];
      0++;
      // isType@6650
      if (i.isType(type)) {
        // push@64
      }
    }
    return ret;
  }

  function getItemsWithTag(_: <none>): hl.types.ArrayObj {
    // getItems@10770
    var items = this.getItems(null, null);
    // alloc_array@333
    // <none>@334
    var ret = <none>(alloc_array([missing expr], 0));
    while (items.length > 0) {
      if (items.length <= 0) {
        var i = null;
      }
      i = items.array[0];
      0++;
      // hasTag@6651
      if (i.hasTag(t)) {
        // push@64
      }
    }
    return ret;
  }

  function hasItemWithTag(_: <none>): Bool {
    // getItems@10770
    var items = this.getItems(null, null);
    while (items.length > 0) {
      if (items.length <= 0) {
        var i = null;
      }
      i = items.array[0];
      0++;
      // hasTag@6651
      if (i.hasTag(t)) {
        return true;
      }
    }
    return false;
  }

  function getItemsWithAttribute(_: <none>): hl.types.ArrayObj {
    // getItems@10770
    var items = this.getItems(null, null);
    // alloc_array@333
    // <none>@334
    var ret = <none>(alloc_array([missing expr], 0));
    while (items.length > 0) {
      if (items.length <= 0) {
        var i = null;
      }
      i = items.array[0];
      0++;
      // hasAttribute@6679
      if (i.hasAttribute(k)) {
        // push@64
      }
    }
    return ret;
  }

  function getAttributes(sorted: <none>, _: other): hl.types.ArrayBytes_Float {
    sorted = if (sorted == null) {
      false;
    } else {
      sorted;
    };
    // alloc_bytes@14396
    // allocF64@57
    var vl = allocF64(alloc_bytes(0), 0);
    // get_attributes@10772
    while (this.get_attributes().length > 0) {
      if (this.get_attributes().length <= 0) {
        var a = null;
      }
      a = this.get_attributes().array[0];
      0++;
      if (a.attrId == k) {
        var val = a.value;
        if (val != 0) {
          // push@166
        }
      }
    }
    if (this.pieces == null) {
    }
    while (this.pieces.array.length > 0) {
      reg9++;
      if (this.pieces.array.length <= 0) {
        var p = null;
      }
      p = this.pieces.array.array[0];
      // getAttributePieceOnly@10826
      val = p.getAttributePieceOnly(k);
      if (val != 0) {
        // push@166
      }
      // getModule@10823
      var module = p.getModule();
      if (module != null) {
        var moduleVal = module.<field9>(k, null, null);
        if (moduleVal != 0) {
          // push@166
        }
      }
    }
    if (sorted) {
      // closure : <none>@41902
      // sort@171
      vl.sort((a: Float, b: Float) -> {
        return -1;
        return 1;
      });
    }
    return vl;
  }

  function getAvailableSkills(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var uniqueSkills = <none>(alloc_array([missing expr], 0));
    if (this.pieces == null) {
    }
    while (this.pieces.array.length > 0) {
      reg9++;
      if (this.pieces.array.length <= 0) {
        var piece = null;
      }
      piece = this.pieces.array.array[0];
      // getSkills@10828
    }
    return uniqueSkills;
  }

  function doSerialize(): haxe.io.Bytes {
    var blueprint = new st.dat.ShipBlueprint@7428();
    blueprint.ship = this;
    if (blueprint == null) {
    } else {
      if (blueprint. == null) {
        blueprint. = blueprint;
      }
    }
    // save@5227
    return save(blueprint);
  }

  function doSerializeReadable(): <none> {
    // doSerialize@10783
    // run@19256
    // encode@17828
    return encode(run(this.doSerialize(), 7), null);
  }

  function set_version(_: Int): Int {
    if (this.obj != null) {
    }
    this.version = v;
    return v;
  }

  function set_name(_: <none>): <none> {
    if (this.obj != null) {
    }
    this.name = v;
    return v;
  }

  function set_kind(_: <none>): <none> {
    if (this.obj != null) {
    }
    this.kind = v;
    return v;
  }

  function set_pieces(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.obj != null) {
    }
    if (this.pieces != null) {
      this.pieces.obj = null;
    }
    this.pieces = v;
    if (v != null) {
      if (this. == null) {
        this. = this;
      }
      v.obj = this;
      v.bit = 0;
    }
    return v;
  }

  function set_decals(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.obj != null) {
    }
    if (this.decals != null) {
      this.decals.obj = null;
    }
    this.decals = v;
    if (v != null) {
      if (this. == null) {
        this. = this;
      }
      v.obj = this;
      v.bit = 0;
    }
    return v;
  }

  function set_groups(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.obj != null) {
    }
    if (this.groups != null) {
      this.groups.obj = null;
    }
    this.groups = v;
    if (v != null) {
      if (this. == null) {
        this. = this;
      }
      v.obj = this;
      v.bit = 0;
    }
    return v;
  }

  function set_size(_: other): other {
    if (this.obj != null) {
    }
    this.size = v;
    return v;
  }

  function getCLID(): Int {
    return st.dat.$Ship.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // set@533
    __ctx.usedStructs.set("st.dat.Ship", true);
    // getCLID@10792
    // addByte@5118
    __ctx.addByte(this.getCLID());
    // addInt@5121
    __ctx.addInt(this.version);
    // addString@5139
    __ctx.addString(this.name);
    // addString@5139
    __ctx.addString(this.kind);
    if (this.pieces == null) {
    }
    if (this.pieces.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.pieces.array.length + 1);
      while (this.pieces.array.length > 0) {
        if (this.pieces.array.length <= 0) {
        }
        0++;
        if (this.pieces.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // serialize@10845
        this.pieces.array.array[0].serialize(__ctx);
      }
    }
    if (this.decals == null) {
    }
    if (this.decals.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.decals.array.length + 1);
      while (this.decals.array.length > 0) {
        if (this.decals.array.length <= 0) {
        }
        0++;
        if (this.decals.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // serialize@15153
        this.decals.array.array[0].serialize(__ctx);
      }
    }
    if (this.groups == null) {
    }
    if (this.groups.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.groups.array.length + 1);
      while (this.groups.array.length > 0) {
        if (this.groups.array.length <= 0) {
        }
        0++;
        if (this.groups.array.array[0] == null) {
        }
        if (this.groups.array.array[0].array == null) {
          // addByte@5118
          __ctx.addByte(0);
          break;
        }
        // addInt@5121
        __ctx.addInt(this.groups.array.array[0].array.length + 1);
        while (this.groups.array.array[0].array.length > 0) {
          if (this.groups.array.array[0].array.length <= 0) {
          }
          0++;
          // addInt@5121
          __ctx.addInt(this.groups.array.array[0].array.bytes[0 << 2]);
        }
      }
    }
    var v = this.size;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      var fbits = 0;
      // addInt@5121
      __ctx.addInt(fbits + 1);
      // addFloat@5124
      __ctx.addFloat(v.x);
      // addFloat@5124
      __ctx.addFloat(v.y);
      // addFloat@5124
      __ctx.addFloat(v.z);
    }
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    var schema = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.pieces != null) {
      if (this.pieces == null) {
      }
      while (this.pieces.array.length > 0) {
        reg8++;
        if (this.pieces.array.length <= 0) {
          var __val = null;
        }
        __val = this.pieces.array.array[0];
        if (__val != null) {
          // markReferences@10847
          __val.markReferences(mark, from);
        }
      }
    }
    if (this.decals != null) {
      if (this.decals == null) {
      }
      while (this.decals.array.length > 0) {
        reg8++;
        if (this.decals.array.length <= 0) {
          __val = null;
        }
        __val = this.decals.array.array[0];
        if (__val != null) {
          // markReferences@15155
          __val.markReferences(mark, from);
        }
      }
    }
  }

  function clearReferences(_: Int) {
    var __arr = this.pieces;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          var __val = null;
        }
        __val = __arr.array.array[0];
        var i = 0;
        i++;
        if (__val != null) {
          // clearReferences@10848
          __val.clearReferences(mark);
        }
      }
    }
    __arr = this.decals;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          __val = null;
        }
        __val = __arr.array.array[0];
        i = 0;
        i++;
        if (__val != null) {
          // clearReferences@15156
          __val.clearReferences(mark);
        }
      }
    }
  }

  function unserializeInit() {
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    if (this.obj != null) {
    }
    if (this.pieces != null) {
      this.pieces.obj = null;
    }
    this.pieces = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
    if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) != null) {
      if (this. == null) {
        this. = this;
      }
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).obj = this;
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).bit = 0;
    }
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    if (this.obj != null) {
    }
    if (this.decals != null) {
      this.decals.obj = null;
    }
    this.decals = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
    if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) != null) {
      if (this. == null) {
        this. = this;
      }
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).obj = this;
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).bit = 0;
    }
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          <none>(alloc_array([missing expr], 0)).array[0]["bindHost"](new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    if (this.obj != null) {
    }
    if (this.groups != null) {
      this.groups.obj = null;
    }
    this.groups = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
    if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) != null) {
      if (this. == null) {
        this. = this;
      }
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).obj = this;
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).bit = 0;
    }
  }

  function unserialize(_: hxbit.Serializer) {
    // getInt@5133
    if (this.obj != null) {
    }
    this.version = __ctx.getInt();
    // getString@5142
    if (this.obj != null) {
    }
    this.name = __ctx.getString();
    // getString@5142
    var v0 = __ctx.getString();
    if (this.obj != null) {
    }
    this.kind = v0;
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg12++;
        reg15++;
        __ctx.inPos = reg15;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          var e0 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@10851
        e0 = doUnserialize(__ctx);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    if (this.obj != null) {
    }
    if (this.pieces != null) {
      this.pieces.obj = null;
    }
    this.pieces = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
    if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) != null) {
      if (this. == null) {
        this. = this;
      }
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).obj = this;
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).bit = 0;
    }
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg12++;
        reg15++;
        __ctx.inPos = reg15;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          e0 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@15160
        e0 = doUnserialize(__ctx);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    if (this.obj != null) {
    }
    if (this.decals != null) {
      this.decals.obj = null;
    }
    this.decals = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
    if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) != null) {
      if (this. == null) {
        this. = this;
      }
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).obj = this;
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).bit = 0;
    }
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg12++;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          break;
        }
        __ctx.getInt()--;
        // alloc_bytes@14396
        // allocI32@53
        while (__ctx.getInt() > 0) {
          reg29++;
          // getInt@5133
          if (allocI32(alloc_bytes(0), 0).length <= 0) {
            // __expand@332
            allocI32(alloc_bytes(0), 0).__expand(0);
          }
          allocI32(alloc_bytes(0), 0).bytes[0 << 2] = __ctx.getInt();
        }
        if (allocI32(alloc_bytes(0), 0) == null) {
          e0 = null;
        }
        e0 = new hxbit.ArrayProxyData@935(allocI32(alloc_bytes(0), 0));
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          <none>(alloc_array([missing expr], 0)).array[0]["bindHost"](new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    if (this.obj != null) {
    }
    if (this.groups != null) {
      this.groups.obj = null;
    }
    this.groups = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
    if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) != null) {
      if (this. == null) {
        this. = this;
      }
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).obj = this;
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).bit = 0;
    }
    // getInt@5133
    var fbits = __ctx.getInt();
    if (fbits == 0) {
      if (this.obj != null) {
      }
      this.size = null;
    } else {
      fbits--;
      // getFloat@358
      var x_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      // getFloat@358
      var y_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      // getFloat@358
      var z_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      if (this.obj != null) {
      }
      this.size = {x: x_, y: y_, z: z_};
    }
  }
}

class st.dat.$Ship extends hl.Class {
  var FILE_VERSION: Int;
  var __variants: hl.types.ArrayObj;
  var __clid: Int;

  dynamic function appendConnectedPieces(p: st.dat.Piece, connectedPieces: hl.types.ArrayObj) {
    while (connectedPieces.length > 0) {
      if (connectedPieces.length <= 0) {
      }
      0++;
      if (connectedPieces.array[0].id == p.id) {
        break;
      }
    }
    if (!true) {
      // push@64
    }
    while (p.links.length > 0) {
      if (p.links.length <= 0) {
        var l = 0;
      }
      l = p.links.bytes[0 << 2];
      0++;
      if (data.pieces.array.length <= l) {
        var piece = null;
      }
      piece = data.pieces.array.array[l];
      if (piece != null) {
        if (data.pieces.array.length <= l) {
        }
        // appendConnectedPieces@10801
        appendConnectedPieces(data, data.pieces.array.array[l], reg6);
      }
    }
  }

  dynamic function debugCheckEquipmentStateMatchesModel(eid: other, mItem: st.ItemBase) {
    // isShipSimilar@10535
    var matching = isShipSimilar(eItem, mItem);
    if (!matching) {
      if (eid == null) {
      } else {
        // toString@23385
      }
      // __add__@21
      // __add__@21
      // toDebugString@6690
      // __add__@21
      // __add__@21
      // toDebugString@6690
      // __add__@21
      var s = "Equipment state " + toString(eid) + " item " + eItem.toDebugString() + " mismatches ship model item " + mItem.toDebugString();
      new dynobj@10325()["fileName"] = "src/st/dat/Ship.hx";
      new dynobj@10325()["lineNumber"] = 237;
      new dynobj@10325()["className"] = "st.dat.Ship";
      new dynobj@10325()["methodName"] = "debugCheckEquipmentStateMatchesModel";
      trace(s);
    }
  }

  dynamic function getErrors(shipStats: logic.ShipStats): hl.types.ArrayObj {
    if (shipStats == null) {
      shipStats = new logic.ShipStats@1028(data);
    }
    // alloc_array@333
    // <none>@334
    var errors = <none>(alloc_array([missing expr], 0));
    // appendConsistencyErrors@10804
    appendConsistencyErrors(data, errors);
    if (errors.length == 0) {
      // appendErrors@10817
      shipStats.appendErrors(errors);
    }
    return errors;
  }

  dynamic function getItemWithState(eid: Int, equipmentStates: haxe.ds.IntMap): st.ItemBase {
    // get@2580
    var e = equipmentStates.get(eid);
    if (e == null) {
      return modelItem;
    }
    // toItem@10728
    var item = e.toItem();
    // debugCheckEquipmentStateMatchesModel@10799
    debugCheckEquipmentStateMatchesModel(item, null, modelItem);
    return item;
  }

  dynamic function appendConsistencyErrors(result: hl.types.ArrayObj) {
    if (data.pieces.array.length == 0) {
      // push@64
      return;
    }
    // alloc_array@333
    // <none>@334
    if (data.pieces == null) {
    }
    while (data.pieces.array.length > 0) {
      reg7++;
      if (data.pieces.array.length <= 0) {
        var p = null;
      }
      p = data.pieces.array.array[0];
      // getKind@10820
      // isItemOfType@20588
      if (isItemOfType(p.getKind(), "ShipCockpit")) {
        // push@64
      }
    }
    var cockpits = <none>(alloc_array([missing expr], 0)).length;
    var requiredCockpitCount = 1;
    if (cockpits != requiredCockpitCount) {
      // push@64
      return;
    }
    var uniqueTags = new haxe.ds.StringMap@137();
    // getItems@10770
    while (data.getItems(null, null).length > 0) {
      if (data.getItems(null, null).length <= 0) {
        var it = null;
      }
      it = data.getItems(null, null).array[0];
      0++;
      // getTags@6653
      while (it.getTags().length > 0) {
        if (it.getTags().length <= 0) {
          var t = null;
        }
        t = it.getTags().array[0];
        0++;
        // get@532
        var inf = $Data.itemTag.byId.get(t);
        // exists@534
        if (uniqueTags.exists(t)) {
          // push@64
          return;
        }
        if (inf.props.flags && 1 << 0 != 0) {
          // set@533
          uniqueTags.set(t, true);
        }
      }
    }
    // getHanglingPieces@10803
    var hanglingPieces = getHanglingPieces(data).length;
    if (hanglingPieces > 0) {
      // push@64
    }
  }

  dynamic function getConnectedPieces(cockpit: st.dat.Piece): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var connectedPieces = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var testedPieces = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var queue = <none>(alloc_array([missing expr], 0));
    // push@64
    // push@64
    while (queue.length != 0) {
      // shift@66
      var currentPiece = queue.shift();
      // push@64
      while (currentPiece.links.length > 0) {
        if (currentPiece.links.length <= 0) {
          var l = 0;
        }
        l = currentPiece.links.bytes[0 << 2];
        0++;
        var linkedPiece = null;
        if (data.pieces == null) {
        }
        while (data.pieces.array.length > 0) {
          reg19++;
          if (data.pieces.array.length <= 0) {
          }
          if (data.pieces.array.array[0].id == l) {
            linkedPiece = data.pieces.array.array[0];
            break;
          }
        }
        if (linkedPiece != null) {
          // contains@73
          if (!testedPieces.contains(linkedPiece)) {
            // push@64
            // push@64
          }
        }
      }
    }
    return connectedPieces;
  }

  dynamic function shipUnserialize(): st.dat.Ship {
    // load@5230
    return load(data, st.dat.$ShipBlueprint, null, null).ship;
  }

  dynamic function getHanglingPieces(): hl.types.ArrayObj {
    var cockpit = null;
    if (data.pieces == null) {
    }
    while (data.pieces.array.length > 0) {
      reg7++;
      if (data.pieces.array.length <= 0) {
      }
      // getKind@10820
      // isItemOfType@20588
      if (isItemOfType(data.pieces.array.array[0].getKind(), "ShipCockpit")) {
        cockpit = data.pieces.array.array[0];
        break;
      }
    }
    if (cockpit == null) {
      if (data.pieces == null) {
      }
      // copy@78
      return data.pieces.array.copy();
    }
    // getConnectedPieces@10802
    var connectedPieces = getConnectedPieces(data, cockpit);
    // alloc_array@333
    // <none>@334
    if (data.pieces == null) {
    }
    while (data.pieces.array.length > 0) {
      if (data.pieces.array.length <= 0) {
      }
      0++;
      while (connectedPieces.length > 0) {
        if (connectedPieces.length <= 0) {
        }
        0++;
        if (connectedPieces.array[0].id == data.pieces.array.array[0].id) {
          break;
        }
      }
      if (connectedPieces.array[0] == null) {
        // push@64
      }
    }
    return <none>(alloc_array([missing expr], 0));
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.dat.Ship");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.dat.$Ship.__variants.length <= clid) {
      null;
    } else {
      st.dat.$Ship.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  dynamic function getMultiSchema(): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.dat.$Ship.__variants.length > 0) {
      if (st.dat.$Ship.__variants.length <= 0) {
        var v = null;
      }
      v = st.dat.$Ship.__variants.array[0];
      0++;
      // createEmptyInstance@16346
      var sv = createEmptyInstance(v).getSerializeSchema(true);
      // getClassName@15770
      // push@64
      // alloc_array@333
      // <none>@334
      while (sv.fieldsTypes.length > 0) {
        if (sv.fieldsTypes.length <= 0) {
          var t = null;
        }
        t = sv.fieldsTypes.array[0];
        var i = 0;
        i++;
        if (sv.fieldsNames.length <= i) {
        }
        // push@64
      }
      // push@64
    }
    return s;
  }

  dynamic function __constructor__(kind: <none>, _: <none>) {
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    if (this.obj != null) {
    }
    if (this.pieces != null) {
      this.pieces.obj = null;
    }
    this.pieces = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
    if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) != null) {
      if (this. == null) {
        this. = this;
      }
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).obj = this;
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).bit = 0;
    }
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    if (this.obj != null) {
    }
    if (this.decals != null) {
      this.decals.obj = null;
    }
    this.decals = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
    if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) != null) {
      if (this. == null) {
        this. = this;
      }
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).obj = this;
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).bit = 0;
    }
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          <none>(alloc_array([missing expr], 0)).array[0]["bindHost"](new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    if (this.obj != null) {
    }
    if (this.groups != null) {
      this.groups.obj = null;
    }
    this.groups = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
    if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) != null) {
      if (this. == null) {
        this. = this;
      }
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).obj = this;
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).bit = 0;
    }
    if (this.obj != null) {
    }
    this.version = st.dat.$Ship.FILE_VERSION;
    if (this.obj != null) {
    }
    this.name = name;
    if (this.obj != null) {
    }
    this.kind = kind;
  }

  dynamic function isValid(): Bool {
    // getErrors@10805
    var errors = getErrors(data, null);
    if (errors.length == 0) {
    }
    return false;
  }

  dynamic function doUnserializeReadable(): st.dat.Ship {
    // decode@17822
    // run@23384
    // shipUnserialize@10807
    return shipUnserialize(run(decode(data, null), null));
  }
}

class st.dat.Piece extends st.dat.Struct {
  var id: Int;
  var guid: other;
  var patches: hxbit.ArrayProxyData;
  var variant: Int;
  var links: hl.types.ArrayBytes_Int;
  var position: other;
  var rotation: other;
  var subTranslation: other;
  var subRotation: other;
  var options: Int;
  var moduleId: other;
  var modulePatches: hxbit.ArrayProxyData;
  var primaryColor: Int;
  var secondaryColor: Int;
  var customMaterial: other;
  static var __variants: hl.types.ArrayObj;
  static var __clid: Int;

  static function doUnserialize(ctx: hxbit.Serializer): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.dat.Piece");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.dat.$Piece.__variants.length <= clid) {
      null;
    } else {
      st.dat.$Piece.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  static function __constructor__(id: st.dat.Piece, kind: Int, patches: <none>, variant: hl.types.ArrayBytes_hl_GUID, _: other) {
    if (variant == null) {
    }
    this.subRotation = null;
    this.subTranslation = null;
    this.rotation = null;
    this.position = {x: 0, y: 0, z: 0};
    // alloc_bytes@14396
    // allocI32@53
    this.links = allocI32(alloc_bytes(0), 0);
    this.variant = 0;
    if (this.obj != null) {
    }
    this.id = id;
    // fromKind@1425
    if (this.obj != null) {
    }
    this.guid = fromKind(kind);
    // alloc_bytes@14396
    // allocGUID@59
    while (patches.length > 0) {
      if (patches.length <= 0) {
        var p = 0;
      }
      p = patches.bytes[0 << 3];
      0++;
      // push@98
    }
    if (allocGUID(alloc_bytes(0), 0) == null) {
    }
    if (this.obj != null) {
    }
    if (this.patches != null) {
      // unbindHost@6885
      this.patches.unbindHost();
    }
    this.patches = new hxbit.ArrayProxyData@935(allocGUID(alloc_bytes(0), 0));
    if (new hxbit.ArrayProxyData@935(allocGUID(alloc_bytes(0), 0)) != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      new hxbit.ArrayProxyData@935(allocGUID(alloc_bytes(0), 0)).bindHost(this, 0);
    }
    if (this.obj != null) {
    }
    this.variant = 0;
  }

  static function getMultiSchema(forSave: other): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.dat.$Piece.__variants.length > 0) {
      if (st.dat.$Piece.__variants.length <= 0) {
        var v = null;
      }
      v = st.dat.$Piece.__variants.array[0];
      0++;
      // createEmptyInstance@16346
      var sv = createEmptyInstance(v).getSerializeSchema(true);
      // getClassName@15770
      // push@64
      // alloc_array@333
      // <none>@334
      while (sv.fieldsTypes.length > 0) {
        if (sv.fieldsTypes.length <= 0) {
          var t = null;
        }
        t = sv.fieldsTypes.array[0];
        var i = 0;
        i++;
        if (sv.fieldsNames.length <= i) {
        }
        // push@64
      }
      // push@64
    }
    return s;
  }

  function getModel(): hxd.res.Any {
    // get@1423
    var inf = get(this.guid);
    if (inf.visual.variants != null) {
      if (inf.visual.variants.length > 0) {
        if (inf.visual.variants.length > this.variant) {
          if (inf.visual.variants.length <= this.variant) {
          }
          // load@11797
          return hxd.res.$Loader.currentInstance.load(inf.visual.variants.array[this.variant].model);
        }
        if (inf.visual.variants.length <= 0) {
        }
        // load@11797
        return hxd.res.$Loader.currentInstance.load(inf.visual.variants.array[0].model);
      }
    }
    // load@11797
    return hxd.res.$Loader.currentInstance.load(inf.visual.model);
  }

  function getKind(): <none> {
    // get@1423
    if (get(this.guid) != null) {
      return get(this.guid).id;
    }
    return null;
  }

  function toItem(): st.ItemBase {
    if (this.patches != null) {
    }
    if (this.patches.array.length == 0) {
      // getKind@10820
      if (this.getKind() == null) {
      } else {
        // getCache@17608
      }
      return getCache(this.getKind());
    }
    // getKind@10820
    if (this.getKind() == null) {
    } else {
      // getCache@17608
    }
    if (this.patches == null) {
    }
    // create@10533
    return create(getCache(this.getKind()), null, this.patches.array);
  }

  function setModule(_: st.ItemBase) {
    if (item != null) {
      // getKind@6667
      // fromKind@1425
      if (this.obj != null) {
      }
      this.moduleId = fromKind(item.getKind());
      if (item.<field12>() == null) {
      }
      if (this.obj != null) {
      }
      if (this.modulePatches != null) {
        // unbindHost@6885
        this.modulePatches.unbindHost();
      }
      this.modulePatches = new hxbit.ArrayProxyData@935(item.<field12>());
      if (new hxbit.ArrayProxyData@935(item.<field12>()) != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        new hxbit.ArrayProxyData@935(item.<field12>()).bindHost(this, 0);
      }
    } else {
      // fromKind@1425
      if (this.obj != null) {
      }
      this.moduleId = fromKind(null);
      if (this.obj != null) {
      }
      if (this.modulePatches != null) {
        // unbindHost@6885
        this.modulePatches.unbindHost();
      }
      this.modulePatches = null;
      if (null != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        null.bindHost(this, 0);
      }
    }
  }

  function getModule(): st.ItemBase {
    if (this.moduleId == 0) {
      return null;
    }
    if (this.modulePatches != null) {
    }
    if (this.modulePatches.array.length == 0) {
      // get@1423
      if (get(this.moduleId) != null) {
      }
      if (null == null) {
      } else {
        // getCache@17608
      }
      return getCache(null);
    }
    // get@1423
    if (get(this.moduleId) != null) {
    }
    if (null == null) {
    } else {
      // getCache@17608
    }
    if (this.modulePatches == null) {
    }
    // create@10533
    return create(getCache(null), null, this.modulePatches.array);
  }

  function hasItem(_: <none>): Bool {
    // fromKind@1425
    if (fromKind(k) != this.guid) {
      // fromKind@1425
    }
    if (fromKind(k) != this.moduleId) {
    }
    return true;
  }

  function calcAttribute(calc: <none>, _: lib.AttribCalc) {
    // getAttributePieceOnly@10826
    if (this.getAttributePieceOnly(a) != 0) {
      calc.tot = calc.tot + this.getAttributePieceOnly(a);
      calc.max = this.getAttributePieceOnly(a);
      calc.count++;
      calc.count = calc.count;
    }
    // getModuleAttribute@10827
    var mv = this.getModuleAttribute(a);
    if (mv != 0) {
      calc.tot = calc.tot + mv;
      calc.max = mv;
      calc.count++;
      calc.count = calc.count;
    }
  }

  function getAttributePieceOnly(_: <none>): Float {
    // toItem@10821
    return this.toItem().<field9>(a, null, null);
  }

  function getModuleAttribute(_: <none>): Float {
    if (this.moduleId == 0) {
      return 0;
    }
    // getModule@10823
    return this.getModule().<field9>(a, null, null);
  }

  function getSkills(_: hl.types.ArrayObj): hl.types.ArrayObj {
    if (uniqueSkills == null) {
      // alloc_array@333
      // <none>@334
      uniqueSkills = <none>(alloc_array([missing expr], 0));
    }
    // getKind@10820
    // getSkillsFromItemKind@20616
    if (this.moduleId != 0) {
      // get@1423
      if (get(this.moduleId) != null) {
      }
      // getSkillsFromItemKind@20616
    }
    return uniqueSkills;
  }

  function set_id(_: Int): Int {
    if (this.obj != null) {
    }
    this.id = v;
    return v;
  }

  function set_guid(_: other): other {
    if (this.obj != null) {
    }
    this.guid = v;
    return v;
  }

  function set_patches(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.obj != null) {
    }
    if (this.patches != null) {
      // unbindHost@6885
      this.patches.unbindHost();
    }
    this.patches = v;
    if (v != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      v.bindHost(this, 0);
    }
    return v;
  }

  function set_variant(_: Int): Int {
    if (this.obj != null) {
    }
    this.variant = v;
    return v;
  }

  function set_links(_: hl.types.ArrayBytes_Int): hl.types.ArrayBytes_Int {
    if (this.obj != null) {
    }
    this.links = v;
    return v;
  }

  function set_position(_: other): other {
    if (this.obj != null) {
    }
    this.position = v;
    return v;
  }

  function set_rotation(_: other): other {
    if (this.obj != null) {
    }
    this.rotation = v;
    return v;
  }

  function set_subTranslation(_: other): other {
    if (this.obj != null) {
    }
    this.subTranslation = v;
    return v;
  }

  function set_subRotation(_: other): other {
    if (this.obj != null) {
    }
    this.subRotation = v;
    return v;
  }

  function set_options(_: Int): Int {
    if (this.obj != null) {
    }
    this.options = v;
    return v;
  }

  function set_moduleId(_: other): other {
    if (this.obj != null) {
    }
    this.moduleId = v;
    return v;
  }

  function set_modulePatches(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.obj != null) {
    }
    if (this.modulePatches != null) {
      // unbindHost@6885
      this.modulePatches.unbindHost();
    }
    this.modulePatches = v;
    if (v != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      v.bindHost(this, 0);
    }
    return v;
  }

  function set_primaryColor(_: Int): Int {
    if (this.obj != null) {
    }
    this.primaryColor = v;
    return v;
  }

  function set_secondaryColor(_: Int): Int {
    if (this.obj != null) {
    }
    this.secondaryColor = v;
    return v;
  }

  function set_customMaterial(_: other): other {
    if (this.obj != null) {
    }
    this.customMaterial = v;
    return v;
  }

  function getCLID(): Int {
    return st.dat.$Piece.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // set@533
    __ctx.usedStructs.set("st.dat.Piece", true);
    // getCLID@10844
    // addByte@5118
    __ctx.addByte(this.getCLID());
    // addInt@5121
    __ctx.addInt(this.id);
    // addInt64@5123
    __ctx.addInt64(this.guid);
    if (this.patches == null) {
    }
    if (this.patches.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.patches.array.length + 1);
      while (this.patches.array.length > 0) {
        if (this.patches.array.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(this.patches.array.bytes[0 << 3]);
      }
    }
    // addInt@5121
    __ctx.addInt(this.variant);
    if (this.links == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.links.length + 1);
      while (this.links.length > 0) {
        if (this.links.length <= 0) {
        }
        0++;
        // addInt@5121
        __ctx.addInt(this.links.bytes[0 << 2]);
      }
    }
    var v = this.position;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      var fbits = 0;
      // addInt@5121
      __ctx.addInt(fbits + 1);
      // addFloat@5124
      __ctx.addFloat(v.x);
      // addFloat@5124
      __ctx.addFloat(v.y);
      // addFloat@5124
      __ctx.addFloat(v.z);
    }
    v = this.rotation;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      fbits = 0;
      // addInt@5121
      __ctx.addInt(fbits + 1);
      // addFloat@5124
      __ctx.addFloat(v.x);
      // addFloat@5124
      __ctx.addFloat(v.y);
      // addFloat@5124
      __ctx.addFloat(v.z);
    }
    v = this.subTranslation;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      fbits = 0;
      // addInt@5121
      __ctx.addInt(fbits + 1);
      // addFloat@5124
      __ctx.addFloat(v.x);
      // addFloat@5124
      __ctx.addFloat(v.y);
      // addFloat@5124
      __ctx.addFloat(v.z);
    }
    v = this.subRotation;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      fbits = 0;
      // addInt@5121
      __ctx.addInt(fbits + 1);
      // addFloat@5124
      __ctx.addFloat(v.x);
      // addFloat@5124
      __ctx.addFloat(v.y);
      // addFloat@5124
      __ctx.addFloat(v.z);
    }
    // addInt@5121
    __ctx.addInt(this.options);
    // addInt64@5123
    __ctx.addInt64(this.moduleId);
    if (this.modulePatches == null) {
    }
    if (this.modulePatches.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.modulePatches.array.length + 1);
      while (this.modulePatches.array.length > 0) {
        if (this.modulePatches.array.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(this.modulePatches.array.bytes[0 << 3]);
      }
    }
    // addInt@5121
    __ctx.addInt(this.primaryColor);
    // addInt@5121
    __ctx.addInt(this.secondaryColor);
    // addInt64@5123
    __ctx.addInt64(this.customMaterial);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    var schema = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {}

  function clearReferences(_: Int) {}

  function unserializeInit() {
    if (this.obj != null) {
    }
    this.variant = 0;
    // alloc_bytes@14396
    // allocI32@53
    if (this.obj != null) {
    }
    this.links = allocI32(alloc_bytes(0), 0);
    if (this.obj != null) {
    }
    this.position = {x: 0, y: 0, z: 0};
    if (this.obj != null) {
    }
    this.rotation = null;
    if (this.obj != null) {
    }
    this.subTranslation = null;
    if (this.obj != null) {
    }
    this.subRotation = null;
  }

  function unserialize(_: hxbit.Serializer) {
    // getInt@5133
    if (this.obj != null) {
    }
    this.id = __ctx.getInt();
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    if (this.obj != null) {
    }
    this.guid = v1;
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocGUID@59
      while (__ctx.getInt() > 0) {
        reg12++;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        var e0 = __ctx.input.getInt64(__ctx.inPos);
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          // __expand@128
          allocGUID(alloc_bytes(0), 0).__expand(0);
        }
        allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    if (allocGUID(alloc_bytes(0), 0) == null) {
    }
    if (this.obj != null) {
    }
    if (this.patches != null) {
      // unbindHost@6885
      this.patches.unbindHost();
    }
    this.patches = new hxbit.ArrayProxyData@935(allocGUID(alloc_bytes(0), 0));
    if (new hxbit.ArrayProxyData@935(allocGUID(alloc_bytes(0), 0)) != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      new hxbit.ArrayProxyData@935(allocGUID(alloc_bytes(0), 0)).bindHost(this, 0);
    }
    // getInt@5133
    if (this.obj != null) {
    }
    this.variant = __ctx.getInt();
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocI32@53
      while (__ctx.getInt() > 0) {
        reg12++;
        // getInt@5133
        e0 = __ctx.getInt();
        if (allocI32(alloc_bytes(0), 0).length <= 0) {
          // __expand@332
          allocI32(alloc_bytes(0), 0).__expand(0);
        }
        allocI32(alloc_bytes(0), 0).bytes[0 << 2] = e0;
      }
    }
    if (this.obj != null) {
    }
    this.links = allocI32(alloc_bytes(0), 0);
    // getInt@5133
    var fbits = __ctx.getInt();
    if (fbits == 0) {
      if (this.obj != null) {
      }
      this.position = null;
    } else {
      fbits--;
      // getFloat@358
      var x_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      // getFloat@358
      var y_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      // getFloat@358
      var z_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      if (this.obj != null) {
      }
      this.position = {x: x_, y: y_, z: z_};
    }
    // getInt@5133
    fbits = __ctx.getInt();
    if (fbits == 0) {
      if (this.obj != null) {
      }
      this.rotation = null;
    } else {
      fbits--;
      // getFloat@358
      x_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      // getFloat@358
      y_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      // getFloat@358
      z_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      if (this.obj != null) {
      }
      this.rotation = {x: x_, y: y_, z: z_};
    }
    // getInt@5133
    fbits = __ctx.getInt();
    if (fbits == 0) {
      if (this.obj != null) {
      }
      this.subTranslation = null;
    } else {
      fbits--;
      // getFloat@358
      x_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      // getFloat@358
      y_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      // getFloat@358
      z_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      if (this.obj != null) {
      }
      this.subTranslation = {x: x_, y: y_, z: z_};
    }
    // getInt@5133
    fbits = __ctx.getInt();
    if (fbits == 0) {
      if (this.obj != null) {
      }
      this.subRotation = null;
    } else {
      fbits--;
      // getFloat@358
      x_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      // getFloat@358
      y_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      // getFloat@358
      z_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      if (this.obj != null) {
      }
      this.subRotation = {x: x_, y: y_, z: z_};
    }
    // getInt@5133
    var v = __ctx.getInt();
    if (this.obj != null) {
    }
    this.options = v;
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    v1 = __ctx.input.getInt64(__ctx.inPos);
    if (this.obj != null) {
    }
    this.moduleId = v1;
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocGUID@59
      while (__ctx.getInt() > 0) {
        reg12++;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        e0 = __ctx.input.getInt64(__ctx.inPos);
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          // __expand@128
          allocGUID(alloc_bytes(0), 0).__expand(0);
        }
        allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    if (allocGUID(alloc_bytes(0), 0) == null) {
    }
    if (this.obj != null) {
    }
    if (this.modulePatches != null) {
      // unbindHost@6885
      this.modulePatches.unbindHost();
    }
    this.modulePatches = new hxbit.ArrayProxyData@935(allocGUID(alloc_bytes(0), 0));
    if (new hxbit.ArrayProxyData@935(allocGUID(alloc_bytes(0), 0)) != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      new hxbit.ArrayProxyData@935(allocGUID(alloc_bytes(0), 0)).bindHost(this, 0);
    }
    // getInt@5133
    if (this.obj != null) {
    }
    this.primaryColor = __ctx.getInt();
    // getInt@5133
    if (this.obj != null) {
    }
    this.secondaryColor = __ctx.getInt();
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    v1 = __ctx.input.getInt64(__ctx.inPos);
    if (this.obj != null) {
    }
    this.customMaterial = v1;
  }
}

class st.dat.$Decal extends hl.Class {
  var __variants: hl.types.ArrayObj;
  var __clid: Int;

  dynamic function __constructor__(packId: Int, decalIndex: <none>, _: Int) {
    this.scale = {x: 1, y: 0, z: 1};
    this.normal = {x: 0, y: 0, z: 1};
    this.rotation = {x: 0, y: 0, z: 0};
    this.position = {x: 0, y: 0, z: 0};
    if (this.obj != null) {
    }
    this.id = id;
    // fromKind@2125
    if (this.obj != null) {
    }
    this.pack = fromKind(packId);
    if (this.obj != null) {
    }
    this.decalIndex = decalIndex;
  }

  dynamic function getMultiSchema(): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.dat.$Decal.__variants.length > 0) {
      if (st.dat.$Decal.__variants.length <= 0) {
        var v = null;
      }
      v = st.dat.$Decal.__variants.array[0];
      0++;
      // createEmptyInstance@16346
      var sv = createEmptyInstance(v).getSerializeSchema(true);
      // getClassName@15770
      // push@64
      // alloc_array@333
      // <none>@334
      while (sv.fieldsTypes.length > 0) {
        if (sv.fieldsTypes.length <= 0) {
          var t = null;
        }
        t = sv.fieldsTypes.array[0];
        var i = 0;
        i++;
        if (sv.fieldsNames.length <= i) {
        }
        // push@64
      }
      // push@64
    }
    return s;
  }

  dynamic function loadTexture(decalIndex: Int): h3d.mat.Texture {
    // get@532
    if ($Data.custo.byId.get(packId).decals.length <= decalIndex) {
    }
    var path = $Data.custo.byId.get(packId).decals.array[decalIndex].file;
    try {
      // load@11797
      // toTexture@11785
      return hxd.res.$Loader.currentInstance.load(path).toTexture();
    }
    // __add__@21
    // thrown@23
    throw thrown("can't access " + path)
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.dat.Decal");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.dat.$Decal.__variants.length <= clid) {
      null;
    } else {
      st.dat.$Decal.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  dynamic function makeTile(decalIndex: Int): h2d.Tile {
    // loadTexture@15158
    var tex = loadTexture(packId, decalIndex);
    if (tex != null) {
      // fromTexture@8488
      return fromTexture(tex);
    }
    return null;
  }
}

class st.dat.Decal extends st.dat.Struct {
  var id: Int;
  var position: other;
  var rotation: other;
  var normal: other;
  var scale: other;
  var color: other;
  var pack: other;
  var decalIndex: Int;
  var layerIndex: Int;
  var oldHxBitFields: other;
  static var __variants: hl.types.ArrayObj;
  static var __clid: Int;

  static function __constructor__(id: st.dat.Decal, packId: Int, decalIndex: <none>, _: Int) {
    this.scale = {x: 1, y: 0, z: 1};
    this.normal = {x: 0, y: 0, z: 1};
    this.rotation = {x: 0, y: 0, z: 0};
    this.position = {x: 0, y: 0, z: 0};
    if (this.obj != null) {
    }
    this.id = id;
    // fromKind@2125
    if (this.obj != null) {
    }
    this.pack = fromKind(packId);
    if (this.obj != null) {
    }
    this.decalIndex = decalIndex;
  }

  static function getMultiSchema(forSave: other): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.dat.$Decal.__variants.length > 0) {
      if (st.dat.$Decal.__variants.length <= 0) {
        var v = null;
      }
      v = st.dat.$Decal.__variants.array[0];
      0++;
      // createEmptyInstance@16346
      var sv = createEmptyInstance(v).getSerializeSchema(true);
      // getClassName@15770
      // push@64
      // alloc_array@333
      // <none>@334
      while (sv.fieldsTypes.length > 0) {
        if (sv.fieldsTypes.length <= 0) {
          var t = null;
        }
        t = sv.fieldsTypes.array[0];
        var i = 0;
        i++;
        if (sv.fieldsNames.length <= i) {
        }
        // push@64
      }
      // push@64
    }
    return s;
  }

  static function loadTexture(packId: <none>, decalIndex: Int): h3d.mat.Texture {
    // get@532
    if ($Data.custo.byId.get(packId).decals.length <= decalIndex) {
    }
    var path = $Data.custo.byId.get(packId).decals.array[decalIndex].file;
    try {
      // load@11797
      // toTexture@11785
      return hxd.res.$Loader.currentInstance.load(path).toTexture();
    }
    // __add__@21
    // thrown@23
    throw thrown("can't access " + path)
  }

  static function doUnserialize(ctx: hxbit.Serializer): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.dat.Decal");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.dat.$Decal.__variants.length <= clid) {
      null;
    } else {
      st.dat.$Decal.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  static function makeTile(packId: <none>, decalIndex: Int): h2d.Tile {
    // loadTexture@15158
    var tex = loadTexture(packId, decalIndex);
    if (tex != null) {
      // fromTexture@8488
      return fromTexture(tex);
    }
    return null;
  }

  function patch() {
    if (this.pack == 0) {
      if (this.oldHxBitFields != null) {
        if (this.oldHxBitFields.packId != null) {
          // fromKind@2125
          if (this.obj != null) {
          }
          this.pack = fromKind(this.oldHxBitFields.packId);
        }
      }
    }
    if (this.pack == 0) {
      // fromKind@2125
      if (this.obj != null) {
      }
      this.pack = fromKind("DecalPack_CommonShapes");
      if (this.obj != null) {
      }
      this.decalIndex = 0;
    }
    this.oldHxBitFields = null;
  }

  function unserialize(_: hxbit.Serializer) {
    // getInt@5133
    if (this.obj != null) {
    }
    this.id = ctx.getInt();
    // getInt@5133
    var fbits = ctx.getInt();
    if (fbits == 0) {
      if (this.obj != null) {
      }
      this.position = null;
    } else {
      fbits--;
      // getFloat@358
      var x_ = ctx.input.getFloat(ctx.inPos);
      ctx.inPos = ctx.inPos + 4;
      // getFloat@358
      var y_ = ctx.input.getFloat(ctx.inPos);
      ctx.inPos = ctx.inPos + 4;
      // getFloat@358
      var z_ = ctx.input.getFloat(ctx.inPos);
      ctx.inPos = ctx.inPos + 4;
      if (this.obj != null) {
      }
      this.position = {x: x_, y: y_, z: z_};
    }
    // getInt@5133
    fbits = ctx.getInt();
    if (fbits == 0) {
      if (this.obj != null) {
      }
      this.rotation = null;
    } else {
      fbits--;
      // getFloat@358
      x_ = ctx.input.getFloat(ctx.inPos);
      ctx.inPos = ctx.inPos + 4;
      // getFloat@358
      y_ = ctx.input.getFloat(ctx.inPos);
      ctx.inPos = ctx.inPos + 4;
      // getFloat@358
      z_ = ctx.input.getFloat(ctx.inPos);
      ctx.inPos = ctx.inPos + 4;
      if (this.obj != null) {
      }
      this.rotation = {x: x_, y: y_, z: z_};
    }
    // getInt@5133
    fbits = ctx.getInt();
    if (fbits == 0) {
      if (this.obj != null) {
      }
      this.normal = null;
    } else {
      fbits--;
      // getFloat@358
      x_ = ctx.input.getFloat(ctx.inPos);
      ctx.inPos = ctx.inPos + 4;
      // getFloat@358
      y_ = ctx.input.getFloat(ctx.inPos);
      ctx.inPos = ctx.inPos + 4;
      // getFloat@358
      z_ = ctx.input.getFloat(ctx.inPos);
      ctx.inPos = ctx.inPos + 4;
      if (this.obj != null) {
      }
      this.normal = {x: x_, y: y_, z: z_};
    }
    // getInt@5133
    fbits = ctx.getInt();
    if (fbits == 0) {
      if (this.obj != null) {
      }
      this.scale = null;
    } else {
      fbits--;
      // getFloat@358
      x_ = ctx.input.getFloat(ctx.inPos);
      ctx.inPos = ctx.inPos + 4;
      // getFloat@358
      y_ = ctx.input.getFloat(ctx.inPos);
      ctx.inPos = ctx.inPos + 4;
      // getFloat@358
      z_ = ctx.input.getFloat(ctx.inPos);
      ctx.inPos = ctx.inPos + 4;
      if (this.obj != null) {
      }
      this.scale = {x: x_, y: y_, z: z_};
    }
    reg5++;
    ctx.inPos = reg5;
    // get@351
    if (ctx.input.get(ctx.inPos) == 0) {
      if (this.obj != null) {
      }
      this.color = null;
    } else {
      // getInt@5133
      if (this.obj != null) {
      }
      this.color = ctx.getInt();
    }
    // getInt64@362
    ctx.inPos = ctx.inPos + 8;
    var v1 = ctx.input.getInt64(ctx.inPos);
    if (this.obj != null) {
    }
    this.pack = v1;
    // getInt@5133
    if (this.obj != null) {
    }
    this.decalIndex = ctx.getInt();
    // getInt@5133
    if (this.obj != null) {
    }
    this.layerIndex = ctx.getInt();
    this.oldHxBitFields = new dynobj@10325();
  }

  function set_id(_: Int): Int {
    if (this.obj != null) {
    }
    this.id = v;
    return v;
  }

  function set_position(_: other): other {
    if (this.obj != null) {
    }
    this.position = v;
    return v;
  }

  function set_rotation(_: other): other {
    if (this.obj != null) {
    }
    this.rotation = v;
    return v;
  }

  function set_normal(_: other): other {
    if (this.obj != null) {
    }
    this.normal = v;
    return v;
  }

  function set_scale(_: other): other {
    if (this.obj != null) {
    }
    this.scale = v;
    return v;
  }

  function set_color(_: other): other {
    if (this.obj != null) {
    }
    this.color = v;
    return v;
  }

  function set_pack(_: other): other {
    if (this.obj != null) {
    }
    this.pack = v;
    return v;
  }

  function set_decalIndex(_: Int): Int {
    if (this.obj != null) {
    }
    this.decalIndex = v;
    return v;
  }

  function set_layerIndex(_: Int): Int {
    if (this.obj != null) {
    }
    this.layerIndex = v;
    return v;
  }

  function getCLID(): Int {
    return st.dat.$Decal.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // set@533
    __ctx.usedStructs.set("st.dat.Decal", true);
    // getCLID@15152
    // addByte@5118
    __ctx.addByte(this.getCLID());
    // addInt@5121
    __ctx.addInt(this.id);
    var v = this.position;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      var fbits = 0;
      // addInt@5121
      __ctx.addInt(fbits + 1);
      // addFloat@5124
      __ctx.addFloat(v.x);
      // addFloat@5124
      __ctx.addFloat(v.y);
      // addFloat@5124
      __ctx.addFloat(v.z);
    }
    v = this.rotation;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      fbits = 0;
      // addInt@5121
      __ctx.addInt(fbits + 1);
      // addFloat@5124
      __ctx.addFloat(v.x);
      // addFloat@5124
      __ctx.addFloat(v.y);
      // addFloat@5124
      __ctx.addFloat(v.z);
    }
    v = this.normal;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      fbits = 0;
      // addInt@5121
      __ctx.addInt(fbits + 1);
      // addFloat@5124
      __ctx.addFloat(v.x);
      // addFloat@5124
      __ctx.addFloat(v.y);
      // addFloat@5124
      __ctx.addFloat(v.z);
    }
    v = this.scale;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      fbits = 0;
      // addInt@5121
      __ctx.addInt(fbits + 1);
      // addFloat@5124
      __ctx.addFloat(v.x);
      // addFloat@5124
      __ctx.addFloat(v.y);
      // addFloat@5124
      __ctx.addFloat(v.z);
    }
    if (this.color == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addByte@5118
      __ctx.addByte(1);
      // addInt@5121
      __ctx.addInt(this.color);
    }
    // addInt64@5123
    __ctx.addInt64(this.pack);
    // addInt@5121
    __ctx.addInt(this.decalIndex);
    // addInt@5121
    __ctx.addInt(this.layerIndex);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    var schema = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {}

  function clearReferences(_: Int) {}

  function unserializeInit() {
    if (this.obj != null) {
    }
    this.position = {x: 0, y: 0, z: 0};
    if (this.obj != null) {
    }
    this.rotation = {x: 0, y: 0, z: 0};
    if (this.obj != null) {
    }
    this.normal = {x: 0, y: 0, z: 1};
    if (this.obj != null) {
    }
    this.scale = {x: 1, y: 0, z: 1};
  }
}

class st.dat.$ShipBlueprint extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: st.dat.ShipBlueprint) {
    reg5++;
    __ctx.inPos = reg5;
    // get@351
    if (__ctx.input.get(__ctx.inPos) == 0) {
      __this.ship = null;
    } else {
      __ctx.inPos--;
      __ctx.inPos = __ctx.inPos;
      // doUnserialize@10809
      __this.ship = doUnserialize(__ctx);
    }
  }

  dynamic function __constructor__() {
    // get_value@15807
    // set_value@14402
    // get_value@15807
    // get_value@15807
    this.__uid = get_value(hxbit.$Serializer.__SEQ) << 52 || get_value(hxbit.$Serializer.__UID);
  }

  dynamic function doSerialize(__this: st.dat.ShipBlueprint) {
    var v = __this.ship;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // serialize@10793
      v.serialize(__ctx);
    }
  }
}

static function <none>(ship: other): haxe.io.Bytes {
  var s = new hxbit.Serializer@813();
  ship.serialize(s);
  // getBytes@5143
  return s.getBytes();
}

static function <none>(a: Float, b: Float): Int {
  return -1;
  return 1;
}

