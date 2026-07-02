// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.ItemBase {
  var iid: other;
  var inf: other;
  var : other;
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
    var conv = ctx.typeConvert.get("st.ItemBase");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$ItemBase.__variants.length <= clid) {
      null;
    } else {
      st.$ItemBase.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  static function getMultiSchema(forSave: other): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$ItemBase.__variants.length > 0) {
      if (st.$ItemBase.__variants.length <= 0) {
        var v = null;
      }
      v = st.$ItemBase.__variants.array[0];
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

  static function __constructor__(kind: st.ItemBase, _: <none>) {
    if (kind != null) {
      // get@532
      this.inf = $Data.item.byId.get(kind);
      // toInt@812
      this.iid = toInt(this.inf.guid);
    }
  }

  static function getStorage(k: <none>): Float {
    // get@532
    return $Data.item.byId.get(k).storage;
  }

  function makeInf() {
    // getUID@593
    this.inf = $Data.item.getUID(this.iid);
    if (this.inf == null) {
      // get@532
      this.inf = $Data.item.byId.get("Unknown");
    }
  }

  function set_iid(_: other): other {
    this.iid = id;
    this.makeInf();
    return id;
  }

  function isSame(_: st.ItemBase): Bool {
    // getClass@15771
    // getClass@15771
    if (getClass(other) != getClass(this)) {
      return false;
    }
    if (other != null) {
    }
    if (other.iid == this.iid) {
    }
    return false;
  }

  function isGuid(_: other): Bool {
    if (this.iid == iid) {
    }
    return false;
  }

  function isType(_: <none>): Bool {
    // get_type@1433
    var inf = get_type(this.inf);
    // isTypeMatching@14417
    return isTypeMatching(inf, t);
  }

  function hasTag(_: <none>): Bool {
    // getInfo@6670
    // _hasTag@20645
    return _hasTag(this.getInfo(), t);
  }

  function getTag(opt: Int, _: other): <none> {
    opt = if (opt == null) {
      false;
    } else {
      opt;
    };
    // getInfo@6670
    // _getTag@20646
    return _getTag(this.getInfo(), g, opt);
  }

  function getTags(): hl.types.ArrayObj {
    // getInfo@6670
    // _getTags@20647
    return _getTags(this.getInfo());
  }

  function getBasePrice(): other {
    // getInfo@6670
    return this.getInfo().price;
  }

  function hasFlag(_: Int): Bool {
    // getInfo@6670
    if (this.getInfo().props.flags && 1 << f != 0) {
    }
    return false;
  }

  function isDroppable(): Bool {
    // get_storage@6660
    // hasTypeFlag@6658
    if (!this.hasTypeFlag(10, null)) {
    }
    return false;
  }

  function isSellable(): Bool {
    if (this.getBasePrice() != null) {
      // hasTypeFlag@6658
    }
    if (!this.hasTypeFlag(10, null)) {
    }
    return false;
  }

  function hasTypeFlag(rec: Int, _: other): Bool {
    rec = if (rec == null) {
      true;
    } else {
      rec;
    };
    // get_type@1433
    var t = get_type(this.inf);
    while (t != null) {
      if (t.props.flags && 1 << f != 0) {
        return true;
      }
      if (!rec) {
        break;
      }
      // get_parent@1599
      t = get_parent(t);
    }
    return false;
  }

  function hasBuildingFlag(_: Int): other {
    // getInfo@6670
    if (this.getInfo().props.building != null) {
      if (this.getInfo().props.building.flags && 1 << f != 0) {
      }
      return false;
    }
    return null;
  }

  function get_storage(): Float {
    return this.inf.storage;
  }

  function getTypeKind(): <none> {
    return this.inf.type;
  }

  function getTypeInfo(): other {
    // get_type@1433
    return get_type(this.inf);
  }

  function getDisplayProps(_: other): hl.types.ArrayObj {
    var price = this.getBasePrice();
    // alloc_array@333
    // <none>@334
    var props = <none>(alloc_array([missing expr], 0));
    // getDisplayType@6666
    var type = this.getDisplayType();
    // isType@6650
    var fluid = this.isType("Fluid");
    if (type.props.flags && 1 << 9 == 0) {
      if (context != [unknown enum variant]) {
        if (price != null) {
          if (price == null) {
          } else {
            // string@388
          }
          if (fluid) {
          }
          // get@532
          // __add__@21
          // push@64
        }
        // get_storage@6660
        var weight = this.get_storage();
        if (!fluid) {
          // ftos@618
          // __alloc__@16
          // get@532
          // __add__@21
          // push@64
        }
      }
    }
    return props;
  }

  function isInEncyclopedia(): Bool {
    if (this.inf.props.flags && 1 << 2 != 0) {
      return false;
    }
    if (this.inf.props.refKnowledge != null) {
      if (this.inf.type == "Knowledge") {
        return false;
      }
    }
    // get_type@1433
    var t = get_type(this.inf);
    while (t != null) {
      if (t.props.flags && 1 << 7 != 0) {
        return false;
      }
      // get_parent@1599
      t = get_parent(t);
    }
    return true;
  }

  function getDisplayTypes(): hl.types.ArrayObj {
    // get_type@1433
    var t = get_type(this.inf);
    // alloc_array@333
    // <none>@334
    var types = <none>(alloc_array([missing expr], 0));
    while (t != null) {
      if (t.props.flags && 1 << 0 != 0) {
        // unshift@71
        types.unshift(t);
        break;
      }
      if (t.props.flags && 1 << 2 != 0) {
        // unshift@71
        types.unshift(t);
      }
      // get_parent@1599
      t = get_parent(t);
    }
    if (types.length == 0) {
      // get@532
      // push@64
    }
    return types;
  }

  function getDisplayType(): other {
    // getDisplayTypes@6665
    if (this.getDisplayTypes().length <= 0) {
    }
    return this.getDisplayTypes().array[0];
  }

  function getKind(): <none> {
    return this.inf.id;
  }

  function isItem(): Bool {
    // getClass@15771
    if (getClass(this) == st.$ItemBase) {
    }
    return false;
  }

  function getBlueprintCraft(): other {
    return null;
  }

  function getInfo(): other {
    return this.inf;
  }

  function getDesc(): <none> {
    // getInfo@6670
    var inf = this.getInfo();
    var desc = inf.desc;
    if (desc == "") {
      desc = null;
    }
    var refDesc = this.getRefDesc();
    if (desc == null) {
      if (refDesc != null) {
        desc = refDesc;
      }
    }
    if (desc == null) {
      // string@388
      // __add__@21
      desc = $Texts.tips_default_item_desc({id: "" + string(this)});
    }
    return desc;
  }

  function getRefDesc(): <none> {
    // getInfo@6670
    // get_refDesc@1473
    if (get_refDesc(this.getInfo().props) != null) {
      return get_refDesc(this.getInfo().props).desc;
    }
    return null;
  }

  function getSkills(_: other): hl.types.ArrayObj {
    includeAttachments = if (includeAttachments == null) {
      false;
    } else {
      includeAttachments;
    };
    // alloc_array@333
    // <none>@334
    var skills = <none>(alloc_array([missing expr], 0));
    if (this.inf.props.skills != null) {
      while (this.inf.props.skills.length > 0) {
        reg11++;
        if (this.inf.props.skills.length <= 0) {
          var s = null;
        }
        s = this.inf.props.skills.array[0];
        // get_skill@1510
        // push@64
      }
    }
    if (includeAttachments) {
      if (this.inf.props.compatibleSkills != null) {
        while (this.inf.props.compatibleSkills.length > 0) {
          reg11++;
          if (this.inf.props.compatibleSkills.length <= 0) {
            s = null;
          }
          s = this.inf.props.compatibleSkills.array[0];
          // get_skill@1551
          // push@64
        }
      }
    }
    return skills;
  }

  function getSkillKinds(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var skills = <none>(alloc_array([missing expr], 0));
    // getKind@6667
    // getSkillsFromItemKind@20616
    return skills;
  }

  function getName(): <none> {
    return this.inf.name;
  }

  function getDurability(): Float {
    return this.getAttribute("ItemDurability", -1, null);
  }

  function getRemainingDurability(): Float {
    // getDurability@6676
    return this.getDurability();
  }

  function getSignature(): other {
    // getInfo@6670
    return {kind: this.getInfo().id};
  }

  function hasAttribute(_: <none>): Bool {
    // getInfo@6670
    // hasBaseAttribute@20666
    return hasBaseAttribute(this.getInfo(), kind);
  }

  function getSkillAttribute(skill: <none>, defaultValue: <none>, baseValue: other, _: other): Float {
    defaultValue = if (defaultValue == null) {
      0;
    } else {
      defaultValue;
    };
    baseValue = if (baseValue == null) {
      false;
    } else {
      baseValue;
    };
    // getInfo@6670
    // getItemSkillAttribute@20625
    return getItemSkillAttribute(this.getInfo(), skill, kind, defaultValue);
  }

  function getBuildingAttribute(building: <none>, defaultValue: <none>, baseValue: other, _: other): Float {
    defaultValue = if (defaultValue == null) {
      0;
    } else {
      defaultValue;
    };
    baseValue = if (baseValue == null) {
      false;
    } else {
      baseValue;
    };
    // getInfo@6670
    // getItemBuildingAttribute@20667
    return getItemBuildingAttribute(this.getInfo(), building, kind, defaultValue);
  }

  function getAttribute(defaultValue: <none>, baseValue: other, _: other): Float {
    defaultValue = if (defaultValue == null) {
      0;
    } else {
      defaultValue;
    };
    baseValue = if (baseValue == null) {
      false;
    } else {
      baseValue;
    };
    // getInfo@6670
    // getBaseAttribute@20668
    return getBaseAttribute(this.getInfo(), kind, defaultValue);
  }

  function getAttributesDisplayOrder(): hl.types.ArrayObj {
    // getInfo@6670
    var inf = this.getInfo();
    // alloc_array@333
    // <none>@334
    var typeInfs = <none>(alloc_array([missing expr], 0));
    // get_type@1433
    var typeInf = get_type(inf);
    while (typeInf != null) {
      // push@64
      // get_parent@1599
      typeInf = get_parent(typeInf);
    }
    // reverse@65
    typeInfs.reverse();
    // alloc_array@333
    // <none>@334
    var attrs = <none>(alloc_array([missing expr], 0));
    while (typeInfs.length > 0) {
      if (typeInfs.length <= 0) {
        var t = null;
      }
      t = typeInfs.array[0];
      0++;
      while (t.defaultAttributes.length > 0) {
        reg13++;
        if (t.defaultAttributes.length <= 0) {
          var a = null;
        }
        a = t.defaultAttributes.array[0];
        // indexOf@75
        if (0 > attrs.indexOf(a.attr, null)) {
          // push@64
        }
      }
    }
    while (inf.attributes.length > 0) {
      reg12++;
      if (inf.attributes.length <= 0) {
        a = null;
      }
      a = inf.attributes.array[0];
      // indexOf@75
      if (0 > attrs.indexOf(a.attr, null)) {
        // push@64
      }
    }
    return attrs;
  }

  function getAttributes(_: hl.types.ArrayObj): haxe.ds.StringMap {
    var attrs = new haxe.ds.StringMap@137();
    while (this.inf.attributes.length > 0) {
      reg7++;
      if (this.inf.attributes.length <= 0) {
        var a = null;
      }
      a = this.inf.attributes.array[0];
      // set@533
      attrs.set(a.attr, a.value);
    }
    // getInfo@6670
    var inf = this.getInfo();
    // get_type@1433
    var t = get_type(inf);
    while (t != null) {
      while (t.defaultAttributes.length > 0) {
        reg7++;
        if (t.defaultAttributes.length <= 0) {
          a = null;
        }
        a = t.defaultAttributes.array[0];
        // exists@534
        if (!attrs.exists(a.attr)) {
          // set@533
          attrs.set(a.attr, a.value);
        }
      }
      // get_parent@1599
      t = get_parent(t);
    }
    return attrs;
  }

  function getPatches(): hl.types.ArrayBytes_hl_GUID {
    // alloc_bytes@14396
    // allocGUID@59
    return allocGUID(alloc_bytes(0), 0);
  }

  function toItem(): st.ItemBase {
    return this;
  }

  function toItemRaw(): st.ItemBase {
    return this;
  }

  function toInstance(): st.ItemInstance {
    return new st.ItemInstance@1035([missing expr]);
  }

  function toString(): <none> {
    // getClass@15771
    // getClassName@15770
    // split@7
    // pop@63
    // __add__@21
    // getKind@6667
    if (this.getKind() == null) {
    }
    // __add__@21
    return getClassName(getClass(this)).split(".").pop() + "#" + this.getKind();
  }

  function toDebugString(): <none> {
    // getKind@6667
    // alloc_array@333
    if (this.getKind() == null) {
    }
    // __add__@21
    alloc_array([missing expr], 1)[0] = "kind:" + this.getKind();
    // <none>@334
    var fields = <none>(alloc_array([missing expr], 1));
    // fields@15986
    while (fields(this).length > 0) {
      if (fields(this).length <= 0) {
        var f = null;
      }
      f = fields(this).array[0];
      0++;
      if (f != "iid") {
        if (f != "inf") {
          // __add__@21
          // field@15987
          // string@388
          // __add__@21
          // push@64
        }
      }
    }
    // getClass@15771
    // getClassName@15770
    // split@7
    // pop@63
    var name = getClassName(getClass(this)).split(".").pop();
    // startsWith@15800
    if (startsWith(name, "Item")) {
      // substr@8
      name = name.substr(0, 4);
    }
    if (name == "Base") {
      name = "Item";
    }
    // string@388
    // __add__@21
    return name + string(fields);
  }

  function getCLID(): Int {
    return st.$ItemBase.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // set@533
    __ctx.usedStructs.set("st.ItemBase", true);
    // addByte@5118
    __ctx.addByte(this.getCLID());
    // addInt64@5123
    __ctx.addInt64(this.iid);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    var schema = new hxbit.Schema@825();
    // push@64
    // push@64
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {}

  function clearReferences(_: Int) {}

  function unserializeInit() {}

  function unserialize(_: hxbit.Serializer) {
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    // set_iid@6647
  }

  function __string(): hl.Bytes {
    // toString@6689
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class st.ItemBaseProxy extends st.ItemBase {
  var obj: other;
  var bit: Int;
  var : other;
  var : other;
  static var __clid: Int;

  static function __constructor__(kind: st.ItemBaseProxy, _: <none>) {
    // __constructor__@6702
    __constructor__(this, kind);
  }

  function networkSetBitCond(_: Int) {
    if (this.obj != null) {
    }
  }

  function mark() {
    if (this.obj != null) {
    }
  }

  function bindHost(bit: other, _: Int) {
    if (this.obj != null) {
      if (o == this.obj) {
      }
      if (bit != this.bit) {
        // thrown@23
        throw thrown("Binding proxy twice")
      }
    }
    this.obj = o;
    this.bit = bit;
  }

  function unbindHost() {
    this.obj = null;
  }

  function getCLID(): Int {
    return st.$ItemBaseProxy.__clid;
  }
}

class st.$ItemBaseProxy extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(_: <none>) {
    // __constructor__@6702
    __constructor__(this, kind);
  }
}

class st.$ItemPlant extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(_: other) {
    // __constructor__@6702
    __constructor__(this, null);
    this.plant = kind;
    // makeInf@18896
    this.makeInf();
  }
}

class st._Item.$Item_Impl_ extends hl.Class {
  var getCache_CACHE: haxe.ds.StringMap;

  dynamic function isTypeMatching(type2Kind: <none>): Bool {
    while (type1 != null) {
      if (type1.id == type2Kind) {
        return true;
      }
      // get_parent@1599
      type1 = get_parent(type1);
    }
    return false;
  }

  dynamic function _getTag(g: Int, opt: other): <none> {
    opt = if (opt == null) {
      false;
    } else {
      opt;
    };
    if (inf.props.tags != null) {
      while (inf.props.tags.length > 0) {
        reg7++;
        if (inf.props.tags.length <= 0) {
          var ti = null;
        }
        ti = inf.props.tags.array[0];
        // get_tag@1547
        if (get_tag(ti).group == g) {
          return ti.tag;
        }
      }
    }
    if (inf.props.tag != null) {
      // get_tag@1462
      if (get_tag(inf.props).group == g) {
        return inf.props.tag;
      }
    }
    if (!opt) {
      // string@388
      // __add__@21
      if (_Data.$ItemTag_group_Impl_.NAMES.length <= g) {
      }
      // __add__@21
      // thrown@23
      throw thrown(string(inf) + " is missing tag group #" + _Data.$ItemTag_group_Impl_.NAMES.array[g])
    }
    return null;
  }

  dynamic function isItemOfType(type: <none>): Bool {
    // get@532
    var item = $Data.item.byId.get(kind);
    // get_type@1433
    // isTypeMatching@14417
    return isTypeMatching(get_type(item), type);
  }

  dynamic function _hx_new(): st.ItemBase {
    if (kind == null) {
    } else {
      // getCache@17608
    }
    return getCache(kind);
  }

  dynamic function _getTags(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var tags = <none>(alloc_array([missing expr], 0));
    if (inf.props.tag != null) {
      // push@64
    }
    if (inf.props.tags != null) {
      while (inf.props.tags.length > 0) {
        reg9++;
        if (inf.props.tags.length <= 0) {
          var ti = null;
        }
        ti = inf.props.tags.array[0];
        // indexOf@75
        if (0 > tags.indexOf(ti.tag, null)) {
          // push@64
        }
      }
    }
    return tags;
  }

  dynamic function _equals(it: st.ItemBase): Bool {
    if (it == null) {
      if (this == null) {
      }
      return false;
    }
    if (this == null) {
      if (it == null) {
      }
      return false;
    }
    // thrown@23
    throw thrown("Cannot compare two items using references, use `isSame`")
  }

  dynamic function fromKind(): st.ItemBase {
    if (k == null) {
    } else {
      // getCache@17608
    }
    return getCache(k);
  }

  dynamic function _hasTag(t: <none>): Bool {
    if (inf.props.tags != null) {
      while (inf.props.tags.length > 0) {
        reg5++;
        if (inf.props.tags.length <= 0) {
          var ti = null;
        }
        ti = inf.props.tags.array[0];
        if (ti.tag == t) {
          return true;
        }
      }
    }
    if (inf.props.tag == t) {
    }
    return false;
  }

  dynamic function getCache(): st.ItemBase {
    // get@532
    var it = st._Item.$Item_Impl_.getCache_CACHE.get(k);
    if (it == null) {
      it = new st.ItemBase@1033(k);
      // set@533
      st._Item.$Item_Impl_.getCache_CACHE.set(k, it);
    }
    return it;
  }
}

class st.$ItemResource extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(_: other) {
    // __constructor__@6702
    __constructor__(this, null);
    this.resource = kind;
    // makeInf@22815
    this.makeInf();
  }
}

class st.$ItemBlueprint extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(_: other) {
    // __constructor__@6702
    __constructor__(this, "Blueprint");
    this.craft = kind;
  }
}

class st.ItemPlant extends st.ItemBase {
  var plant: other;
  static var __clid: Int;

  static function __constructor__(kind: st.ItemPlant, _: other) {
    // __constructor__@6702
    __constructor__(this, null);
    this.plant = kind;
    // makeInf@18896
    this.makeInf();
  }

  function isSame(_: st.ItemBase): Bool {
    // check@14
    var other = if (st.$ItemPlant.check(_tmp_other)) {
      _tmp_other;
    } else {
      null;
    };
    // isSame@6648
    if (this.isSame(other)) {
      if (other != null) {
      }
    }
    if (this.plant == other.plant) {
    }
    return false;
  }

  function makeInf() {
    // get@2273
    var inf = get(this.plant);
    new dynobj@10325()["id"] = null;
    new dynobj@10325()["guid"] = null;
    new dynobj@10325()["icon"] = inf.icon;
    new dynobj@10325()["color"] = inf.color;
    new dynobj@10325()["name"] = inf.name;
    new dynobj@10325()["desc"] = inf.desc;
    if (inf.props.itemType != null) {
    }
    new dynobj@10325()["type"] = "FarmPlant";
    // alloc_array@333
    // <none>@334
    new dynobj@10325()["attributes"] = <none>(alloc_array([missing expr], 0));
    new dynobj@10325()["props"] = new dynobj@10325();
    if (inf.props.encyclopediaModel != null) {
    }
    new dynobj@10325()["model"] = inf.props.model;
    new dynobj@10325()["visual"] = new dynobj@10325();
    new dynobj@10325()["storage"] = 0;
    new dynobj@10325()["price"] = 0;
    new dynobj@10325()["artToDo"] = false;
    this.inf = new dynobj@10325();
  }

  function getRefDesc(): <none> {
    // get@2273
    var props = get(this.plant).props;
    // get_refDescItem@2366
    if (get_refDescItem(props) != null) {
    }
    if (null != null) {
      return null;
    }
    // get_refDesc@2364
    if (get_refDesc(props) != null) {
      return get_refDesc(props).desc;
    }
    return null;
  }

  function getCLID(): Int {
    return st.$ItemPlant.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@6692
    this.serialize(__ctx);
    // addInt64@5123
    __ctx.addInt64(this.plant);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@6693
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {}

  function clearReferences(_: Int) {}

  function unserialize(_: hxbit.Serializer) {
    // unserialize@6697
    this.unserialize(__ctx);
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    this.plant = v1;
  }
}

class st.ItemResource extends st.ItemBase {
  var resource: other;
  static var __clid: Int;

  static function __constructor__(kind: st.ItemResource, _: other) {
    // __constructor__@6702
    __constructor__(this, null);
    this.resource = kind;
    // makeInf@22815
    this.makeInf();
  }

  function isSame(_: st.ItemBase): Bool {
    // check@14
    var other = if (st.$ItemResource.check(_tmp_other)) {
      _tmp_other;
    } else {
      null;
    };
    // isSame@6648
    if (this.isSame(other)) {
      if (other != null) {
      }
    }
    if (this.resource == other.resource) {
    }
    return false;
  }

  function makeInf() {
    // get@1271
    var inf = get(this.resource);
    // alloc_array@333
    // <none>@334
    var attrs = <none>(alloc_array([missing expr], 0));
    if (inf.props.maxRadioactivity != null) {
      // push@64
    }
    new dynobj@10325()["id"] = null;
    new dynobj@10325()["icon"] = inf.icon;
    new dynobj@10325()["color"] = inf.color;
    new dynobj@10325()["name"] = inf.name;
    new dynobj@10325()["desc"] = inf.desc;
    if (inf.props.itemType != null) {
    }
    new dynobj@10325()["type"] = "PlanetResource";
    new dynobj@10325()["model"] = inf.visuals.model;
    new dynobj@10325()["gradient"] = inf.visuals.gradient;
    new dynobj@10325()["gradientA"] = inf.visuals.gradientA;
    new dynobj@10325()["gradientB"] = inf.visuals.gradientB;
    new dynobj@10325()["visual"] = new dynobj@10325();
    new dynobj@10325()["props"] = new dynobj@10325();
    new dynobj@10325()["guid"] = null;
    new dynobj@10325()["attributes"] = attrs;
    new dynobj@10325()["artToDo"] = true;
    new dynobj@10325()["storage"] = 0;
    new dynobj@10325()["price"] = 0;
    this.inf = new dynobj@10325();
  }

  function getCLID(): Int {
    return st.$ItemResource.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@6692
    this.serialize(__ctx);
    // addInt64@5123
    __ctx.addInt64(this.resource);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@6693
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {}

  function clearReferences(_: Int) {}

  function unserialize(_: hxbit.Serializer) {
    // unserialize@6697
    this.unserialize(__ctx);
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    this.resource = v1;
  }
}

class st.ItemBlueprint extends st.ItemBase {
  var craft: other;
  static var __clid: Int;

  static function __constructor__(kind: st.ItemBlueprint, _: other) {
    // __constructor__@6702
    __constructor__(this, "Blueprint");
    this.craft = kind;
  }

  function isSame(_: st.ItemBase): Bool {
    // check@14
    var other = if (st.$ItemBlueprint.check(_tmp_other)) {
      _tmp_other;
    } else {
      null;
    };
    // isSame@6648
    if (this.isSame(other)) {
      if (other != null) {
      }
    }
    if (this.craft == other.craft) {
    }
    return false;
  }

  function getBlueprintCraft(): other {
    // get@1734
    return get(this.craft);
  }

  function getName(): <none> {
    // get@1734
    var craftInf = get(this.craft);
    // getCraftItem@21604
    return $Texts.ui_blueprint_item_name({name: getCraftItem(craftInf).name});
  }

  function getCLID(): Int {
    return st.$ItemBlueprint.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@6692
    this.serialize(__ctx);
    // addInt64@5123
    __ctx.addInt64(this.craft);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@6693
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {}

  function clearReferences(_: Int) {}

  function unserialize(_: hxbit.Serializer) {
    // unserialize@6697
    this.unserialize(__ctx);
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    this.craft = v1;
  }
}

