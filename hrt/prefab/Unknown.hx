// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.$Unknown extends hl.Class {
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function copyValue(): Dynamic {
    // typeof@15985
    if (typeof(v).constructorIndex == 7) {
      var c = typeof(v).0;
      if (hl.types.$ArrayBase != c) {
      }
      if ($String != c) {
        // doParse@16689
        return new haxe.format.JsonParser@10669(null).doParse();
        v = v;
        // copy@573
        return v.copy();
      }
      v = v;
      return v;
    }
    return v;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.data = null;
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$Unknown.serializablePropsFields == null) {
      // alloc_array@333
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 7)[0] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 7)[1] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 7)[2] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 7)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 7)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 7)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 7)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.$Unknown.serializablePropsFields = <none>(alloc_array([missing expr], 7));
    }
    return hrt.prefab.$Unknown.serializablePropsFields;
  }
}

class hrt.prefab.Unknown extends hrt.prefab.Prefab {
  var data: Dynamic;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function copyValue(v: Dynamic): Dynamic {
    // typeof@15985
    if (typeof(v).constructorIndex == 7) {
      var c = typeof(v).0;
      if (hl.types.$ArrayBase != c) {
      }
      if ($String != c) {
        // doParse@16689
        return new haxe.format.JsonParser@10669(null).doParse();
        v = v;
        // copy@573
        return v.copy();
      }
      v = v;
      return v;
    }
    return v;
  }

  static function __constructor__(parent: hrt.prefab.Unknown, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.data = null;
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$Unknown.serializablePropsFields == null) {
      // alloc_array@333
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 7)[0] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 7)[1] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 7)[2] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 7)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 7)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 7)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 7)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.$Unknown.serializablePropsFields = <none>(alloc_array([missing expr], 7));
    }
    return hrt.prefab.$Unknown.serializablePropsFields;
  }

  function get_type(): <none> {
    if (this.data != null) {
    }
    if (null != null) {
      return null;
    }
    return "unkown_missing_type";
  }

  function load(_: Dynamic) {
    this.data = new dynobj@10325();
    // fields@15986
    while (fields(newData).length > 0) {
      if (fields(newData).length <= 0) {
        var f = null;
      }
      f = fields(newData).array[0];
      0++;
      if (f == "name") {
        this.name = newData["name"];
      }
      if (f != "children") {
        // getProperty@16404
        // copyValue@24683
        // setField@15989
        setField(this.data, f, copyValue(getProperty(newData, f)));
      }
    }
    this.props = newData["props"];
  }

  function copy(_: hrt.prefab.Prefab) {
    // copy@4810
    this.copy(other);
  }

  function save(): Dynamic {
    var to = new dynobj@10325();
    if (this.name != "") {
      to["name"] = this.name;
    }
    // fields@15986
    while (fields(this.data).length > 0) {
      if (fields(this.data).length <= 0) {
        var f = null;
      }
      f = fields(this.data).array[0];
      0++;
      // getProperty@16404
      // copyValue@24683
      // setField@15989
      setField(to, f, copyValue(getProperty(this.data, f)));
    }
    return to;
  }

  function make(_: hrt.prefab.ContextShared): hrt.prefab.Prefab {
    if (this.shared == sh) {
      sh = null;
    }
    if (sh == null) {
    }
    if (!this.shared.isInstance) {
      // makeClone@4768
      return this.makeClone(sh);
    }
    // shouldBeInstanciated@4808
    if (!this.shouldBeInstanciated()) {
      return this;
    }
    // __makeInternal@4767
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4816
    this.copyFromDynamic(obj);
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4817
    this.copyFromOther(obj);
    obj = obj;
    this.data = obj.data;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4818
    obj = this.copyToDynamic(obj);
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4819
    this.postCloneInit();
  }
}

