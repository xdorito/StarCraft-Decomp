// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.$KitTestTool1 extends hl.Class {

  dynamic function __constructor__(_: hrt.prefab.EditContext2) {
    // __constructor__@13414
    __constructor__(this, ctx);
  }
}

class hrt.prefab.l3d.$KitTestTool2 extends hl.Class {

  dynamic function __constructor__(_: hrt.prefab.EditContext2) {
    // __constructor__@13414
    __constructor__(this, ctx);
  }
}

class hrt.prefab.l3d.$KitTest extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // alloc_array@333
    // <none>@334
    this.list = <none>(alloc_array([missing expr], 0));
    new dynobj@10325()["innerValue"] = 0;
    this.substruct = new dynobj@10325();
    // alloc_bytes@14396
    // allocI32@53
    this.dynamicArray = allocI32(alloc_bytes(0), 0);
    this.category = false;
    this.vector4 = new h3d.Vector4Impl@323(0, 0, 0, 1);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$KitTest.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 38)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "inputString", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "filePath", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "fileFile", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "fileTexture", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "fileModel", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "filePrefab", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "gradient", type: null};
      alloc_array([missing expr], 38)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "select", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "checkbox", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "texture", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "category", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "advancedDetails", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[13] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "dynamicArray", type: PArray([unknown enum variant])};
      alloc_array([missing expr], 38)[14] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "testEnum", type: PEnum("hrt.prefab.l3d.TestEnum")};
      alloc_array([missing expr], 38)[15] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "testAbstractString", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[16] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "testAbstractInt", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "testBitflag", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[18] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "ifBlockCondition", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[19] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "propsList", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[20] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "list", type: null};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 38)[21] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 38)[22] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 38)[23] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[24] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[25] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[26] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[27] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[28] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[29] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[30] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 38)[31] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 38)[32] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 38)[33] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 38)[34] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 38)[35] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 38)[36] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 38)[37] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$KitTest.serializablePropsFields = <none>(alloc_array([missing expr], 38));
    }
    return hrt.prefab.l3d.$KitTest.serializablePropsFields;
  }
}

class hrt.prefab.l3d.KitTest extends hrt.prefab.Object3D {
  var inputString: <none>;
  var filePath: <none>;
  var fileFile: <none>;
  var fileTexture: <none>;
  var fileModel: <none>;
  var filePrefab: <none>;
  var color: Int;
  var gradient: other;
  var select: <none>;
  var checkbox: Bool;
  var texture: Dynamic;
  var vector4: h3d.Vector4Impl;
  var category: Bool;
  var advancedDetails: Bool;
  var dynamicArray: hl.types.ArrayBytes_Int;
  var testEnum: other;
  var testAbstractString: <none>;
  var testAbstractInt: Int;
  var testBitflag: Int;
  var ifBlockCondition: Int;
  var propsList: Dynamic;
  var substruct: other;
  var list: hl.types.ArrayObj;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.l3d.KitTest, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // alloc_array@333
    // <none>@334
    this.list = <none>(alloc_array([missing expr], 0));
    new dynobj@10325()["innerValue"] = 0;
    this.substruct = new dynobj@10325();
    // alloc_bytes@14396
    // allocI32@53
    this.dynamicArray = allocI32(alloc_bytes(0), 0);
    this.category = false;
    this.vector4 = new h3d.Vector4Impl@323(0, 0, 0, 1);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$KitTest.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 38)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "inputString", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "filePath", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "fileFile", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "fileTexture", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "fileModel", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "filePrefab", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "gradient", type: null};
      alloc_array([missing expr], 38)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "select", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "checkbox", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "texture", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "category", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "advancedDetails", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[13] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "dynamicArray", type: PArray([unknown enum variant])};
      alloc_array([missing expr], 38)[14] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "testEnum", type: PEnum("hrt.prefab.l3d.TestEnum")};
      alloc_array([missing expr], 38)[15] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "testAbstractString", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[16] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "testAbstractInt", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "testBitflag", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[18] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "ifBlockCondition", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[19] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "propsList", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[20] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "list", type: null};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 38)[21] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 38)[22] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 38)[23] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[24] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[25] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[26] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[27] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[28] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[29] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 38)[30] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 38)[31] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 38)[32] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 38)[33] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 38)[34] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 38)[35] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 38)[36] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 38)[37] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$KitTest.serializablePropsFields = <none>(alloc_array([missing expr], 38));
    }
    return hrt.prefab.l3d.$KitTest.serializablePropsFields;
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    var mesh = new h3d.scene.Mesh@794(defaultUnitCube(), null, parent3d);
    return mesh;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    if (this.props != null) {
    }
    this.props = new dynobj@10325();
    var props = this.props;
    // closure : <none>@33076
    var makeListItem = (header: hide.kit.Element, content: hide.kit.Element, item: other, index: Int) -> {
      var element = new hide.kit.Slider@16839(header, "item.x");
      // set_label@24711
      element.fieldName = "x";
      // set_value@24714
      // closure capture
      <construct0>().0 = item;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33077
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.x = temp.1.get_value();
      };
      // closure : <none>@33078
      if (item.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = item.<none>.<none>;
      element = new hide.kit.Slider@16839(header, "item.y");
      // set_label@24711
      element.fieldName = "y";
      // set_value@24714
      // closure capture
      <construct0>().0 = item;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33079
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.y = temp.1.get_value();
      };
      // closure : <none>@33080
      if (item.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = item.<none>.<none>;
      var _ = true;
      element = new hide.kit.Input@16493(content, "item.name");
      // set_label@24711
      element.fieldName = "name";
      // set_value@24714
      // closure capture
      <construct0>().0 = item;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33081
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.name = temp.1.get_value();
      };
      // closure : <none>@33082
      element.getFieldValue = item.<none>;
      _ = true;
    };
    var element = new hide.kit.Category@16470(ctx.root, null, "List");
    if (makeListItem == null) {
    } else {
      // closure : <none>@33083
    }
    // closure : <none>@33084
    new hide.kit.List@24984("List").fieldName = "list";
    // set_value@24714
    // closure capture
    <construct0>().0 = new hide.kit.List@24984("List");
    // closure capture
    <construct0>().1 = reg2;
    // closure : <none>@33085
    new hide.kit.List@24984("List").onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.list = temp.0.get_value();
    };
    // closure : <none>@33086
    new hide.kit.List@24984("List").getFieldValue = reg2.<none>;
    var _ = true;
    var parentLine = null;
    var addToMe = null;
    var delete = null;
    element = new hide.kit.Category@16470(ctx.root, null, "All Elements");
    element = new hide.kit.Text@24889(element, "#Text:0", "Text");
    element = new hide.kit.Slider@16839(element, "Slider");
    // set_label@24711
    // set_value@24714
    element = new hide.kit.Slider@16839(element, "Red Label");
    // set_label@24711
    // set_value@24714
    element = new hide.kit.Slider@16839(element, "Disabled slider");
    // set_label@24711
    // set_value@24714
    // set_disabled@13418
    element = new hide.kit.Slider@16839(element, "Slider Exp");
    // set_label@24711
    // set_value@24714
    element.exp = true;
    element.step = 0.001;
    element = new hide.kit.Slider@16839(element, "Slider Exp Custom");
    // set_label@24711
    // set_value@24714
    element.exp = true;
    element.step = 0.0001;
    element = new hide.kit.Slider@16839(element, "Slider Poly");
    // set_label@24711
    // set_value@24714
    element.poly = true;
    element.step = 0.001;
    element = new hide.kit.Slider@16839(element, "Slider Poly Custom");
    // set_label@24711
    // set_value@24714
    element.poly = 1.5;
    element.step = 0.001;
    element = new hide.kit.Range@16892(element, "Range", 0, 100);
    element = new hide.kit.Range@16892("Range");
    // set_value@24714
    element = new hide.kit.Range@16892(element, "Range Int", 0, 100);
    element = new hide.kit.Range@16892("Range Int");
    // set_value@24714
    element.int = true;
    element = new hide.kit.Range@16892(element, "Range Int Step", 0, 100);
    element = new hide.kit.Range@16892("Range Int Step");
    // set_value@24714
    element.step = 10;
    element.int = true;
    element = new hide.kit.Range@16892(element, "Range Exp", 0.001, 1000);
    element = new hide.kit.Range@16892("Range Exp");
    // set_value@24714
    element.exp = true;
    element.step = 0.01;
    element = new hide.kit.Range@16892(element, "Range Poly", 0.001, 1000);
    element = new hide.kit.Range@16892("Range Poly");
    // set_value@24714
    element.poly = true;
    element.step = 0.01;
    element = new hide.kit.Line@16459(element, "#Line:13");
    element = new hide.kit.Slider@16839(element, "A");
    // set_label@24711
    // set_value@24714
    element = new hide.kit.Slider@16839(element, "B");
    // set_label@24711
    // set_value@24714
    element = new hide.kit.Text@24889(element, "#Text:14", "Separator");
    element = new hide.kit.Separator@25056(element, "#Separator:15");
    element = new hide.kit.File@16481(element, "filePath");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "filePath";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33087
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.filePath = temp.1.get_value();
    };
    // closure : <none>@33088
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.Button@16460(element, "#Button:17", "Button");
    // closure capture
    <construct0>().0 = "Button";
    // closure capture
    <construct0>().1 = ctx;
    // closure : <none>@33089
    element.onClick = (_: other) -> {
      // quickError@13397
      reg0.1.quickError(reg0.0);
    };
    element = new hide.kit.Button@16460(element, "#Button:18", "Button Highlight");
    // closure capture
    <construct0>().0 = "Button highlight";
    // closure capture
    <construct0>().1 = ctx;
    // closure : <none>@33090
    element.onClick = (_: other) -> {
      // quickError@13397
      reg0.1.quickError(reg0.0);
    };
    // set_highlight@24777
    element = new hide.kit.Button@16460(element, "#Button:19", "Button Disabled");
    // set_disabled@13418
    element = new hide.kit.Button@16460(element, "#Button:20", "Button Single Edit");
    element.singleEdit = true;
    element = new hide.kit.Input@16493(element, "inputString");
    // set_label@24711
    // set_placeholder@24897
    element.fieldName = "inputString";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33091
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.inputString = temp.1.get_value();
    };
    // closure : <none>@33092
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.Color@16489(element, "color");
    // set_label@24711
    element.fieldName = "color";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33093
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.color = temp.1.get_value();
    };
    // closure : <none>@33094
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Gradient@24886(element, "gradient");
    // set_label@24711
    element.fieldName = "gradient";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33095
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.gradient = temp.1.get_value();
    };
    // closure : <none>@33096
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.Texture@24885(element, "texture");
    // set_label@24711
    element.fieldName = "texture";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33097
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.texture = temp.1.get_value();
    };
    // closure : <none>@33098
    element.getFieldValue = reg2.<none>;
    [missing expr][0] = "Fire";
    [missing expr][1] = "Earth";
    [missing expr][2] = "Water";
    [missing expr][3] = "Air";
    element = new hide.kit.Select@16446(element, "select", new hide.kit.List@24984("List").set_value(this.list));
    // set_label@24711
    element.fieldName = "select";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33099
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.select = temp.1.get_value();
    };
    // closure : <none>@33100
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.Select@16446(element, "testEnum", null);
    // set_label@24711
    if (element.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = {label: "Foo", value: [unknown enum variant]};
      alloc_array([missing expr], 5)[1] = {label: "Bar", value: [unknown enum variant]};
      alloc_array([missing expr], 5)[2] = {label: "Fizz", value: [unknown enum variant]};
      alloc_array([missing expr], 5)[3] = {label: "Buzz", value: [unknown enum variant]};
      alloc_array([missing expr], 5)[4] = {label: "Foo Bar", value: [unknown enum variant]};
      // <none>@334
      // setEntries@24759
      element.setEntries(<none>(alloc_array([missing expr], 5)));
    }
    element.fieldName = "testEnum";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33101
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.testEnum = temp.1.get_value();
    };
    // closure : <none>@33102
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.Select@16446(element, "testAbstractString", null);
    // set_label@24711
    if (element.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = {label: "Foo", value: "Foo"};
      alloc_array([missing expr], 5)[1] = {label: "Bar", value: "Bar"};
      alloc_array([missing expr], 5)[2] = {label: "Fizz", value: "Fizz"};
      alloc_array([missing expr], 5)[3] = {label: "Buzz", value: "Buzz"};
      alloc_array([missing expr], 5)[4] = {label: "Foo Bar", value: "FooBar"};
      // <none>@334
      // setEntries@24759
      element.setEntries(<none>(alloc_array([missing expr], 5)));
    }
    element.fieldName = "testAbstractString";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33103
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.testAbstractString = temp.1.get_value();
    };
    // closure : <none>@33104
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.Select@16446(element, "testAbstractInt", null);
    // set_label@24711
    if (element.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 5)[0] = {label: "Foo", value: 0};
      alloc_array([missing expr], 5)[1] = {label: "Bar", value: 1};
      alloc_array([missing expr], 5)[2] = {label: "Fizz", value: 2};
      alloc_array([missing expr], 5)[3] = {label: "Buzz", value: 3};
      alloc_array([missing expr], 5)[4] = {label: "Foo Bar", value: 4};
      // <none>@334
      // setEntries@24759
      element.setEntries(<none>(alloc_array([missing expr], 5)));
    }
    element.fieldName = "testAbstractInt";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33105
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.testAbstractInt = temp.1.get_value();
    };
    // closure : <none>@33106
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "checkbox");
    // set_label@24711
    element.fieldName = "checkbox";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33107
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.checkbox = temp.1.get_value();
    };
    // closure : <none>@33108
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Line@16459(element, "#Line:30");
    element = new hide.kit.ImageButton@24959(element, "#ImageButton:0", "ui/search.png");
    element.medium = true;
    element = new hide.kit.ImageButton@24959(element, "#ImageButton:1", "ui/home.png");
    element.medium = true;
    element = new hide.kit.ImageButton@24959(element, "#ImageButton:2", "ui/menu.png");
    element.medium = true;
    element = new hide.kit.ImageButton@24959(element, "#ImageButton:3", "ui/close.png");
    element.medium = true;
    parentLine = new hide.kit.Line@16459(element, "parentLine");
    parentLine.multiline = true;
    element = new hide.kit.Line@16459(element, "Bitflag");
    element.label = "Bitflag";
    element = new hide.kit.Bitflag@16465(element, "testBitflag", 0);
    // set_label@24711
    element.fieldName = "testBitflag";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33109
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.testBitflag = temp.1.get_value();
    };
    // closure : <none>@33110
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Bitflag@16465(element, "testBitflag", 1);
    // set_label@24711
    element.fieldName = "testBitflag";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33111
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.testBitflag = temp.1.get_value();
    };
    // closure : <none>@33112
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Bitflag@16465(element, "testBitflag", 2);
    // set_label@24711
    element.fieldName = "testBitflag";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33113
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.testBitflag = temp.1.get_value();
    };
    // closure : <none>@33114
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Bitflag@16465(element, "testBitflag", 3);
    // set_label@24711
    element.fieldName = "testBitflag";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33115
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.testBitflag = temp.1.get_value();
    };
    // closure : <none>@33116
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Bitflag@16465(element, "testBitflag", 4);
    // set_label@24711
    element.fieldName = "testBitflag";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33117
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.testBitflag = temp.1.get_value();
    };
    // closure : <none>@33118
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Bitflag@16465(element, "testBitflag", 5);
    // set_label@24711
    element.fieldName = "testBitflag";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33119
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.testBitflag = temp.1.get_value();
    };
    // closure : <none>@33120
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Bitflag@16465(element, "testBitflag", 6);
    // set_label@24711
    element.fieldName = "testBitflag";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33121
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.testBitflag = temp.1.get_value();
    };
    // closure : <none>@33122
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Bitflag@16465(element, "testBitflag", 7);
    // set_label@24711
    element.fieldName = "testBitflag";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33123
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.testBitflag = temp.1.get_value();
    };
    // closure : <none>@33124
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    addToMe = new hide.kit.Block@16912(element, "addToMe");
    element = new hide.kit.Slider@16839(element, "props.float");
    // set_label@24711
    element.fieldName = "float";
    // set_value@24714
    // closure capture
    <construct0>().0 = props;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33125
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0["float"] = temp.1.get_value();
    };
    // closure : <none>@33126
    element.getFieldValue = props.<none>;
    delete = new hide.kit.Button@16460(element, "delete", "Delete Value");
    element = new hide.kit.Category@16470(element, null, "Tooltips");
    element.tooltip = "This is a category for tooltips";
    element = new hide.kit.Text@24889(element, "#Text:0", "I have a tooltip");
    element.tooltip = "This is the tooltip";
    element = new hide.kit.Slider@16839(element, "#Slider:1");
    // set_value@24714
    element.tooltip = "This is a slider";
    element = new hide.kit.Line@16459(element, "#Line:2");
    element.tooltip = "This is the line tooltip";
    element = new hide.kit.Slider@16839(element, "#Slider:0");
    // set_value@24714
    element.tooltip = "This is the slider A tooltip";
    element = new hide.kit.Slider@16839(element, "#Slider:1");
    // set_value@24714
    element.tooltip = "This is the slider B tooltip";
    _ = true;
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = props;
    // closure : <none>@33127
    delete.onClick = (_: other) -> {
      // deleteField@16410
      // rebuildInspector@13383
      reg0.0.rebuildInspector();
    };
    element = new hide.kit.ImageButton@24959(parentLine, "#ImageButton:0", "textures/dirt01.jpg");
    element.big = true;
    _ = true;
    element = new hide.kit.ImageButton@24959(parentLine, "#ImageButton:0", "textures/dirt01.jpg");
    element.big = true;
    _ = true;
    element = new hide.kit.ImageButton@24959(parentLine, "#ImageButton:0", "textures/dirt01.jpg");
    element.big = true;
    _ = true;
    element = new hide.kit.ImageButton@24959(parentLine, "#ImageButton:0", "textures/dirt01.jpg");
    element.big = true;
    _ = true;
    element = new hide.kit.ImageButton@24959(parentLine, "#ImageButton:0", "textures/dirt01.jpg");
    element.big = true;
    _ = true;
    var button = null;
    button = new hide.kit.Button@16460(addToMe, "button", "");
    _ = true;
    // closure : <none>@33128
    button.onClick = () -> {
      // itos@24
      // __alloc__@16
      // __add__@21
      new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
      new dynobj@10325()["lineNumber"] = 208;
      new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
      new dynobj@10325()["methodName"] = "edit2";
      trace("onclick " + 0);
    };
    button = null;
    button = new hide.kit.Button@16460(addToMe, "button", "");
    _ = true;
    // closure : <none>@33129
    button.onClick = () -> {
      // itos@24
      // __alloc__@16
      // __add__@21
      new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
      new dynobj@10325()["lineNumber"] = 208;
      new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
      new dynobj@10325()["methodName"] = "edit2";
      trace("onclick " + 1);
    };
    button = null;
    button = new hide.kit.Button@16460(addToMe, "button", "");
    _ = true;
    // closure : <none>@33130
    button.onClick = () -> {
      // itos@24
      // __alloc__@16
      // __add__@21
      new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
      new dynobj@10325()["lineNumber"] = 208;
      new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
      new dynobj@10325()["methodName"] = "edit2";
      trace("onclick " + 2);
    };
    var tool1 = new hrt.prefab.l3d.KitTestTool1@27251(ctx);
    // closure : <none>@33131
    // closure : <none>@33132
    // closure : <none>@33133
    // quickTool@13405
    var tool2 = ctx.quickTool(() -> {
      new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
      new dynobj@10325()["lineNumber"] = 214;
      new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
      new dynobj@10325()["methodName"] = "edit2";
      trace("Enter");
    }, () -> {
      new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
      new dynobj@10325()["lineNumber"] = 214;
      new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
      new dynobj@10325()["methodName"] = "edit2";
      trace("Quit");
    }, (dt: Float) -> {
      new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
      new dynobj@10325()["lineNumber"] = 214;
      new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
      new dynobj@10325()["methodName"] = "edit2";
      trace("Update");
    });
    var toolDemo = null;
    element = new hide.kit.Category@16470(ctx.root, null, "Tools");
    element = new hide.kit.Button@16460(element, "#Button:0", "Tool 1");
    // closure : enter@13407
    element.onClick = tool1.enter;
    element = new hide.kit.Button@16460(element, "#Button:1", "Tool 2");
    // closure : enter@13407
    element.onClick = tool2.enter;
    toolDemo = new hide.kit.Text@24889(element, "toolDemo", "");
    _ = true;
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = 0;
    0++;
    // allocF64@57
    var time = allocF64(alloc_bytes(8), 1);
    // closure capture
    <construct0>().0 = toolDemo;
    // closure capture
    <construct0>().1 = time;
    // closure : <none>@33134
    // quickTool@13405
    var tool3 = ctx.quickTool(null, null, (dt: other, _: Float) -> {
      if (dt.1.length <= 0) {
      }
      // ftos@618
      // __alloc__@16
      // __add__@21
      var fmtTime = "" + __alloc__(ftos(dt.1.bytes[0 << 3], 0), 0);
      // indexOf@5
      // substr@8
      fmtTime = fmtTime.substr(0, fmtTime.indexOf(".", null) + 3);
      // __add__@21
      // __add__@21
      // set_content@31077
      if (dt.1.length <= 0) {
        // __expand@196
        dt.1.__expand(0);
      }
      dt.1.bytes[0 << 3] = dt.1.bytes[0 << 3] + reg1;
    });
    tool3.foreground = false;
    // enter@13407
    tool3.enter();
    var category = null;
    category = new hide.kit.Category@16470(ctx.root, "category", "Element API");
    _ = true;
    button = null;
    button = new hide.kit.Button@16460(category, "button", "Button");
    _ = true;
    // closure : <none>@33135
    button.onClick = () -> {
      new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
      new dynobj@10325()["lineNumber"] = 246;
      new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
      new dynobj@10325()["methodName"] = "edit2";
      trace("Button clicked");
    };
    element = new hide.kit.Button@16460(category, "#Button:0", "Disabled");
    // set_disabled@13418
    _ = true;
    element = new hide.kit.Button@16460(category, "#Button:0", "Single Edit");
    element.singleEdit = true;
    _ = true;
    element = new hide.kit.Line@16459(category, "Width");
    element.label = "Width";
    element = new hide.kit.Slider@16839(element, "2");
    element.width = 2;
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "1");
    element.width = 1;
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "3");
    element.width = 3;
    // set_label@24711
    element = new hide.kit.Line@16459(category, "Spacer 1");
    element.label = "Spacer 1";
    element = new hide.kit.Slider@16839(element, "2");
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "1");
    // set_label@24711
    element = new hide.kit.Spacer@25061(element, "#Spacer:2");
    element.width = 1;
    element = new hide.kit.Slider@16839(element, "3");
    // set_label@24711
    element = new hide.kit.Line@16459(category, "Spacer 2");
    element.label = "Spacer 2";
    element = new hide.kit.Slider@16839(element, "2");
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "1");
    // set_label@24711
    element = new hide.kit.Spacer@25061(element, "#Spacer:2");
    element.width = 2;
    element = new hide.kit.Slider@16839(element, "3");
    // set_label@24711
    element = new hide.kit.Line@16459(category, "Spacer 3");
    element.label = "Spacer 3";
    element = new hide.kit.Slider@16839(element, "2");
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "1");
    // set_label@24711
    element = new hide.kit.Spacer@25061(element, "#Spacer:2");
    element.width = 3;
    element = new hide.kit.Slider@16839(element, "3");
    // set_label@24711
    _ = true;
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = 0;
    0++;
    // allocF64@57
    var autoNamed = allocF64(alloc_bytes(8), 1);
    element = new hide.kit.Category@16470(ctx.root, null, "Labels");
    element = new hide.kit.Slider@16839(element, "Normal");
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "autoNamed");
    // set_label@24711
    element.fieldName = "autoNamed";
    if (autoNamed.length <= 0) {
    }
    // set_value@24714
    // closure capture
    <construct0>().0 = autoNamed;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33136
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      if (temp.0.length <= 0) {
        // __expand@196
        temp.0.__expand(0);
      }
      temp.0.bytes[0 << 3] = temp.1.get_value();
    };
    // closure : <none>@33137
    if (autoNamed.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = autoNamed.<none>.<none>;
    element = new hide.kit.Text@24889(element, "#Text:2", "Label can have different colors");
    element = new hide.kit.Slider@16839(element, "White");
    // set_label@24711
    // set_labelColor@24712
    element = new hide.kit.Slider@16839(element, "Red");
    // set_label@24711
    // set_labelColor@24712
    element = new hide.kit.Slider@16839(element, "Orange");
    // set_label@24711
    // set_labelColor@24712
    element = new hide.kit.Slider@16839(element, "Yellow");
    // set_label@24711
    // set_labelColor@24712
    element = new hide.kit.Slider@16839(element, "Green");
    // set_label@24711
    // set_labelColor@24712
    element = new hide.kit.Slider@16839(element, "Cyan");
    // set_label@24711
    // set_labelColor@24712
    element = new hide.kit.Slider@16839(element, "Blue");
    // set_label@24711
    // set_labelColor@24712
    element = new hide.kit.Slider@16839(element, "Purple");
    // set_label@24711
    // set_labelColor@24712
    _ = true;
    var __parent = ctx.root;
    element = new hide.kit.Category@16470(__parent, null, "Basic Category");
    element = new hide.kit.Text@24889(element, "#Text:0", "This is an element inside a category");
    element = new hide.kit.Category@16470(__parent, null, "Default colapsed category");
    element.closed = true;
    element = new hide.kit.Text@24889(element, "#Text:0", "This category defaults to a closed state by default");
    element = new hide.kit.Category@16470(__parent, "category", "Value category");
    // set_label@24711
    element.fieldName = "category";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33138
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.category = temp.1.get_value();
    };
    // closure : <none>@33139
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.Text@24889(element, "#Text:0", "This category is bound to a field/value and displays a checkbox that allow to set this value. All of its content are disabled if the value is false");
    element = new hide.kit.Slider@16839(element, "#Slider:1");
    element = new hide.kit.Button@16460(element, "#Button:2", "Button");
    element = new hide.kit.Category@16470(element, null, "Nested value category");
    // set_value@24714
    element = new hide.kit.Text@24889(element, "#Text:0", "This category should be disabled when its parent value is set to false");
    element = new hide.kit.Button@16460(element, "#Button:1", "Button");
    element = new hide.kit.Category@16470(__parent, null, "Nested category");
    element = new hide.kit.Category@16470(element, null, "Child 1");
    element = new hide.kit.Category@16470(element, null, "Subchild");
    element = new hide.kit.Category@16470(element, null, "SubSubchild");
    element = new hide.kit.Button@16460(element, "#Button:0", "Button");
    element = new hide.kit.Button@16460(element, "#Button:1", "Button");
    element = new hide.kit.Button@16460(element, "#Button:1", "Button");
    element = new hide.kit.Category@16470(element, null, "Child 2");
    element = new hide.kit.Button@16460(element, "#Button:0", "Button");
    element = new hide.kit.Category@16470(__parent, null, "Nested category + content");
    element = new hide.kit.Text@24889(element, "#Text:0", "Content before the sub categories");
    element = new hide.kit.Category@16470(element, null, "Child 1");
    element = new hide.kit.Button@16460(element, "#Button:0", "Button");
    element = new hide.kit.Category@16470(element, null, "Child 2");
    element = new hide.kit.Button@16460(element, "#Button:0", "Button");
    element = new hide.kit.Text@24889(element, "#Text:3", "Content after the sub categories");
    _ = true;
    element = new hide.kit.Category@16470(ctx.root, null, "Separator");
    element = new hide.kit.Text@24889(element, "#Text:0", "Separators allow to divide a category in multiple uncollapsable subsections");
    element = new hide.kit.Separator@25056(element, "#Separator:1");
    element = new hide.kit.Text@24889(element, "#Text:2", "Separators can also be used inside of a line");
    element = new hide.kit.Line@16459(element, "#Line:3");
    element = new hide.kit.Text@24889(element, "#Text:0", "Left");
    element = new hide.kit.Separator@25056(element, "#Separator:1");
    element = new hide.kit.Text@24889(element, "#Text:2", "Middle");
    element = new hide.kit.Separator@25056(element, "#Separator:3");
    element = new hide.kit.Text@24889(element, "#Text:4", "Right");
    _ = true;
    element = new hide.kit.Category@16470(ctx.root, null, "Spacer");
    element = new hide.kit.Text@24889(element, "#Text:0", "Separators allow to divide a category or a line by adding space");
    element = new hide.kit.Spacer@25061(element, "#Spacer:1");
    element = new hide.kit.Text@24889(element, "#Text:2", "The height or width of a spacer can be scaled with the width attribute");
    element = new hide.kit.Spacer@25061(element, "#Spacer:3");
    element.width = 2;
    element = new hide.kit.Text@24889(element, "#Text:4", "Here is an example of a spacer used inside a line");
    element = new hide.kit.Line@16459(element, "Spacer");
    element.label = "Spacer";
    element = new hide.kit.Slider@16839(element, "1");
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "2");
    // set_label@24711
    element = new hide.kit.Spacer@25061(element, "#Spacer:2");
    element.width = 2;
    element = new hide.kit.Slider@16839(element, "3");
    // set_label@24711
    _ = true;
    var basic = null;
    __parent = ctx.root;
    element = new hide.kit.Category@16470(__parent, null, "Slider");
    basic = new hide.kit.Slider@16839(element, "basic");
    // set_label@24711
    // set_value@24714
    element = new hide.kit.Slider@16839(element, "x");
    // set_label@24711
    element.fieldName = "x";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33140
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.x = temp.1.get_value();
    };
    // closure : <none>@33141
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "Min/max");
    // set_label@24711
    // set_value@24714
    element.min = 0;
    // syncValueUI@25244
    element.syncValueUI();
    element.max = 100;
    // syncValueUI@25244
    element.syncValueUI();
    element = new hide.kit.Slider@16839(element, "Wrap");
    // set_label@24711
    // set_value@24714
    element.min = 0;
    // syncValueUI@25244
    element.syncValueUI();
    element.max = 100;
    // syncValueUI@25244
    element.syncValueUI();
    element.wrap = true;
    element = new hide.kit.Slider@16839(element, "Exp");
    // set_label@24711
    // set_value@24714
    element.exp = true;
    element.wrap = true;
    element = new hide.kit.Slider@16839(element, "Poly");
    // set_label@24711
    // set_value@24714
    element.poly = true;
    element.wrap = true;
    element = new hide.kit.Slider@16839(element, "Int");
    // set_label@24711
    // set_value@24714
    element.int = true;
    element = new hide.kit.Slider@16839(element, "Unit");
    // set_label@24711
    // set_value@24714
    element.unit = "m/s";
    element = new hide.kit.Separator@25056(element, "#Separator:8");
    element = new hide.kit.Text@24889(element, "#Text:9", "A slider group add a little "link" button that allow one slider to change all the other sliders proportionally");
    element = new hide.kit.SliderGroup@16847(element, "Group");
    element.label = "Group";
    element = new hide.kit.Slider@16839(element, "A");
    // set_label@24711
    // set_value@24714
    element = new hide.kit.Slider@16839(element, "B");
    // set_label@24711
    // set_value@24714
    element = new hide.kit.Slider@16839(element, "C");
    // set_label@24711
    // set_value@24714
    element = new hide.kit.SliderGroup@16847(element, "Int group");
    element.label = "Int group";
    element = new hide.kit.Slider@16839(element, "A");
    // set_label@24711
    element.int = true;
    // set_value@24714
    element = new hide.kit.Slider@16839(element, "B");
    // set_label@24711
    element.int = true;
    // set_value@24714
    element = new hide.kit.Slider@16839(element, "C");
    // set_label@24711
    element.int = true;
    // set_value@24714
    element = new hide.kit.Category@16470(__parent, null, "Range");
    element = new hide.kit.Text@24889(element, "#Text:0", "Ranges are basically an alias for a slider with a mandatory min/max");
    element = new hide.kit.Range@16892(element, "Range", 0, 100);
    element = new hide.kit.Range@16892("Range");
    // set_value@24714
    element = new hide.kit.Range@16892(element, "Range Int", 0, 100);
    element = new hide.kit.Range@16892("Range Int");
    // set_value@24714
    element.int = true;
    element = new hide.kit.Range@16892(element, "Range Exp", 0.001, 1000);
    element = new hide.kit.Range@16892("Range Exp");
    // set_value@24714
    element.exp = true;
    element = new hide.kit.Range@16892(element, "Range Poly", 0.001, 1000);
    element = new hide.kit.Range@16892("Range Poly");
    // set_value@24714
    element.poly = true;
    _ = true;
    // closure : <none>@33142
    basic.onValueChange = basic.<none>;
    element = new hide.kit.Category@16470(ctx.root, null, "Text");
    element = new hide.kit.Text@24889(element, "#Text:0", "This is a text element example");
    element = new hide.kit.Text@24889(element, "#Text:1", "Text can be colored");
    // set_color@31076
    element = new hide.kit.Text@24889(element, "#Text:2", "Text can be colored");
    // set_color@31076
    element = new hide.kit.Text@24889(element, "#Text:3", "Text can be colored");
    // set_color@31076
    _ = true;
    element = new hide.kit.Category@16470(ctx.root, null, "Lines");
    element = new hide.kit.Line@16459(element, "Two");
    element.label = "Two";
    element = new hide.kit.Slider@16839(element, "A");
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "B");
    // set_label@24711
    element = new hide.kit.Line@16459(element, "Three");
    element.label = "Three";
    element = new hide.kit.Slider@16839(element, "A");
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "B");
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "C");
    // set_label@24711
    element = new hide.kit.Line@16459(element, "Four");
    element.label = "Four";
    element = new hide.kit.Slider@16839(element, "A");
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "B");
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "C");
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "D");
    // set_label@24711
    element = new hide.kit.Line@16459(element, "#Line:3");
    element.full = true;
    element = new hide.kit.Slider@16839(element, "A");
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "B");
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "C");
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "D");
    // set_label@24711
    element = new hide.kit.Line@16459(element, "Mix");
    element.label = "Mix";
    element = new hide.kit.Slider@16839(element, "A");
    // set_label@24711
    element = new hide.kit.Button@16460(element, "#Button:1", "B");
    alloc_array([missing expr], 5)[0] = "A";
    alloc_array([missing expr], 5)[1] = "B";
    alloc_array([missing expr], 5)[2] = "C";
    element = new hide.kit.Select@16446(element, "C", <none>(alloc_array([missing expr], 5)));
    // set_label@24711
    element = new hide.kit.Line@16459(element, "Multiline");
    element.label = "Multiline";
    element.multiline = true;
    element = new hide.kit.Slider@16839(element, "A");
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "B");
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "C");
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "D");
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "E");
    // set_label@24711
    element = new hide.kit.Button@16460(element, "#Button:5", "Big Button");
    element.big = true;
    element = new hide.kit.Button@16460(element, "#Button:6", "Big Button");
    element.big = true;
    element = new hide.kit.Line@16459(element, "Disabled");
    element.label = "Disabled";
    // set_disabled@13418
    element = new hide.kit.Slider@16839(element, "A");
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "B");
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "C");
    // set_label@24711
    element = new hide.kit.Slider@16839(element, "D");
    // set_label@24711
    element = new hide.kit.Line@16459(element, "Texture");
    element.label = "Texture";
    element = new hide.kit.Texture@24885(element, "#Texture:0");
    alloc_array([missing expr], 5)[0] = "AAAA";
    alloc_array([missing expr], 5)[1] = "BBBB";
    alloc_array([missing expr], 5)[2] = "CCCC";
    element = new hide.kit.Select@16446(element, "#Select:1", <none>(alloc_array([missing expr], 5)));
    _ = true;
    // closure : <none>@33143
    var onButtonClick = () -> {
      new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
      new dynobj@10325()["lineNumber"] = 513;
      new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
      new dynobj@10325()["methodName"] = "edit2";
      trace("Button clicked");
    };
    var simpleButton = null;
    element = new hide.kit.Category@16470(ctx.root, null, "Buttons");
    simpleButton = new hide.kit.Button@16460(element, "simpleButton", "Simple Button");
    element = new hide.kit.Button@16460(element, "#Button:1", "Inline onClick");
    // closure : <none>@33144
    element.onClick = () -> {
      new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
      new dynobj@10325()["lineNumber"] = 519;
      new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
      new dynobj@10325()["methodName"] = "edit2";
      trace("Inline Button clicked");
    };
    element = new hide.kit.Button@16460(element, "#Button:2", "Direct bind onClick");
    element.onClick = onButtonClick;
    element = new hide.kit.Button@16460(element, "#Button:3", "Highlight");
    // set_highlight@24777
    element = new hide.kit.Button@16460(element, "#Button:4", "Disabled");
    // set_disabled@13418
    element = new hide.kit.Button@16460(element, "#Button:5", "Single Edit");
    element.singleEdit = true;
    _ = true;
    simpleButton.onClick = onButtonClick;
    element = new hide.kit.Category@16470(ctx.root, null, "Input");
    element = new hide.kit.Input@16493(element, "Input");
    // set_label@24711
    element = new hide.kit.Input@16493(element, "Placeholder");
    // set_placeholder@24897
    // set_label@24711
    _ = true;
    // closure : <none>@33145
    var generator = () -> {
      // alloc_array@333
      // <none>@334
      new dynobj@10325()["value"] = 0;
      // itos@24
      // __alloc__@16
      // __add__@21
      new dynobj@10325()["label"] = "" + 0;
      // push@64
      new dynobj@10325()["value"] = 1;
      // itos@24
      // __alloc__@16
      // __add__@21
      new dynobj@10325()["label"] = "" + 1;
      // push@64
      new dynobj@10325()["value"] = 2;
      // itos@24
      // __alloc__@16
      // __add__@21
      new dynobj@10325()["label"] = "" + 2;
      // push@64
      new dynobj@10325()["value"] = 3;
      // itos@24
      // __alloc__@16
      // __add__@21
      new dynobj@10325()["label"] = "" + 3;
      // push@64
      new dynobj@10325()["value"] = 4;
      // itos@24
      // __alloc__@16
      // __add__@21
      new dynobj@10325()["label"] = "" + 4;
      // push@64
      new dynobj@10325()["value"] = 5;
      // itos@24
      // __alloc__@16
      // __add__@21
      new dynobj@10325()["label"] = "" + 5;
      // push@64
      new dynobj@10325()["value"] = 6;
      // itos@24
      // __alloc__@16
      // __add__@21
      new dynobj@10325()["label"] = "" + 6;
      // push@64
      new dynobj@10325()["value"] = 7;
      // itos@24
      // __alloc__@16
      // __add__@21
      new dynobj@10325()["label"] = "" + 7;
      // push@64
      new dynobj@10325()["value"] = 8;
      // itos@24
      // __alloc__@16
      // __add__@21
      new dynobj@10325()["label"] = "" + 8;
      // push@64
      new dynobj@10325()["value"] = 9;
      // itos@24
      // __alloc__@16
      // __add__@21
      new dynobj@10325()["label"] = "" + 9;
      // push@64
      return <none>(alloc_array([missing expr], 0));
    };
    element = new hide.kit.Category@16470(ctx.root, null, "Select");
    alloc_array([missing expr], 5)[0] = "Earth";
    alloc_array([missing expr], 5)[1] = "Wind";
    alloc_array([missing expr], 5)[2] = "Fire";
    alloc_array([missing expr], 5)[3] = "Water";
    element = new hide.kit.Select@16446(element, "Strings", <none>(alloc_array([missing expr], 5)));
    // set_label@24711
    // set_value@24714
    new dynobj@10325()["value"] = 0;
    new dynobj@10325()["label"] = "Earth";
    alloc_array([missing expr], 5)[0] = new dynobj@10325();
    alloc_array([missing expr], 5)[1] = {label: "Wind", value: 1};
    alloc_array([missing expr], 5)[2] = {label: "Fire", value: 2};
    alloc_array([missing expr], 5)[3] = {label: "Water", value: 3};
    element = new hide.kit.Select@16446(element, "Objects", <none>(alloc_array([missing expr], 5)));
    // set_label@24711
    // set_value@24714
    element = new hide.kit.Select@16446(element, "From Generator", generator());
    // set_label@24711
    // set_value@24714
    _ = true;
    element = new hide.kit.Category@16470(ctx.root, null, "Files");
    element = new hide.kit.File@16481(element, "fileFile");
    element.type = "file";
    // set_label@24711
    element.fieldName = "fileFile";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33146
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fileFile = temp.1.get_value();
    };
    // closure : <none>@33147
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.File@16481(element, "filePrefab");
    element.type = "prefab";
    // set_label@24711
    element.fieldName = "filePrefab";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33148
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.filePrefab = temp.1.get_value();
    };
    // closure : <none>@33149
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.File@16481(element, "fileTexture");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "fileTexture";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33150
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fileTexture = temp.1.get_value();
    };
    // closure : <none>@33151
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.File@16481(element, "fileModel");
    element.type = "model";
    // set_label@24711
    element.fieldName = "fileModel";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33152
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fileModel = temp.1.get_value();
    };
    // closure : <none>@33153
    element.getFieldValue = reg2.<none>;
    _ = true;
    element = new hide.kit.Category@16470(ctx.root, null, "Color");
    element = new hide.kit.Color@16489(element, "Color");
    // set_value@24714
    // set_label@24711
    element = new hide.kit.Color@16489(element, "With Alpha");
    // set_value@24714
    element.alpha = true;
    // set_label@24711
    element = new hide.kit.Color@16489(element, "vector4");
    // set_label@24711
    element.vec = true;
    element.fieldName = "vector4";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33154
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.vector4 = temp.1.get_value();
    };
    // closure : <none>@33155
    element.getFieldValue = reg2.<none>;
    _ = true;
    var arrayEdit = null;
    var addOne = null;
    var clear = null;
    element = new hide.kit.Category@16470(ctx.root, null, "Dynamic UI");
    element = new hide.kit.Checkbox@16484(element, "advancedDetails");
    // closure : <none>@33156
    element.onValueChange = ctx.<none>;
    // set_label@24711
    element.fieldName = "advancedDetails";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33157
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.advancedDetails = temp.1.get_value();
    };
    // closure : <none>@33158
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = reg2.<none>.<none>;
    if (this.advancedDetails) {
      element = new hide.kit.Slider@16839(element, "Advanced setting");
      // set_label@24711
    }
    element = new hide.kit.Slider@16839(element, "Enabled if advanced");
    // set_label@24711
    // set_disabled@13418
    element = new hide.kit.Separator@25056(element, "#Separator:3");
    element = new hide.kit.Text@24889(element, "#Text:4", "Array editor example");
    arrayEdit = new hide.kit.Block@16912(element, "arrayEdit");
    element = new hide.kit.Line@16459(element, "#Line:6");
    addOne = new hide.kit.Button@16460(element, "addOne", "Add one");
    clear = new hide.kit.Button@16460(element, "clear", "Clear");
    _ = true;
    while (this.dynamicArray.length > 0) {
      if (this.dynamicArray.length <= 0) {
        var value = 0;
      }
      value = this.dynamicArray.bytes[0 << 2];
      var i = 0;
      i++;
      var sub = null;
      var plus = null;
      delete = null;
      element = new hide.kit.Line@16459(arrayEdit, "");
      // itos@24
      // __alloc__@16
      // __add__@21
      element.label = "" + reg132;
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
        // __expand@84
        element.__expand(0);
      }
      element.array[0] = new hide.kit.Slider@16839(element, "dynamicArray");
      if (element.length <= 0) {
      }
      element.array[0].width = 2;
      if (element.length <= 0) {
      }
      // set_label@24711
      if (element.length <= 0) {
      }
      element.array[0].int = true;
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "dynamicArray";
      if (element.length <= 0) {
      }
      if (this.dynamicArray.length <= reg132) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = reg132;
      // closure capture
      <construct0>().2 = element;
      // closure : <none>@33159
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.2.length <= 0) {
        }
        // get_value@24713
        if (temp.0.dynamicArray.length <= temp.1) {
          // __expand@332
          temp.0.dynamicArray.__expand(temp.1);
        }
        temp.0.dynamicArray.bytes[temp.1 << 2] = temp.2.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = reg132;
      // closure : <none>@33160
      if ((_: other) -> {
        if (reg0.0.dynamicArray.length <= reg0.1) {
        }
        return reg0.0.dynamicArray.bytes[0 << 2];
      } == null) {
      }
      // closure : <none>@24796
      element.array[0].getFieldValue = (_: other) -> {
        if (reg0.0.dynamicArray.length <= reg0.1) {
        }
        return reg0.0.dynamicArray.bytes[0 << 2];
      }.<none>;
      sub = new hide.kit.Button@16460(element, "sub", "-");
      sub.width = 1;
      plus = new hide.kit.Button@16460(element, "plus", "+");
      plus.width = 1;
      element = new hide.kit.Spacer@25061(element, "#Spacer:3");
      element.width = 2;
      delete = new hide.kit.Button@16460(element, "delete", "Delete");
      _ = true;
      // closure capture
      <construct0>().0 = ctx;
      // closure capture
      <construct0>().1 = this;
      // closure capture
      <construct0>().2 = reg132;
      // closure : <none>@33161
      sub.onClick = (_: other) -> {
        if (reg0.1.dynamicArray.length <= reg0.2) {
          // __expand@332
          reg0.1.dynamicArray.__expand(reg0.2);
        }
        reg0.1.dynamicArray.bytes[reg0.2 << 2]--;
        reg0.1.dynamicArray.bytes[reg0.2 << 2] = reg0.1.dynamicArray.bytes[reg0.2 << 2];
        // rebuildInspector@13383
        reg0.0.rebuildInspector();
      };
      // closure capture
      <construct0>().0 = ctx;
      // closure capture
      <construct0>().1 = this;
      // closure capture
      <construct0>().2 = reg132;
      // closure : <none>@33162
      plus.onClick = (_: other) -> {
        if (reg0.1.dynamicArray.length <= reg0.2) {
          // __expand@332
          reg0.1.dynamicArray.__expand(reg0.2);
        }
        reg0.1.dynamicArray.bytes[reg0.2 << 2]++;
        reg0.1.dynamicArray.bytes[reg0.2 << 2] = reg0.1.dynamicArray.bytes[reg0.2 << 2];
        // rebuildInspector@13383
        reg0.0.rebuildInspector();
      };
      // closure capture
      <construct0>().0 = ctx;
      // closure capture
      <construct0>().1 = this;
      // closure capture
      <construct0>().2 = reg132;
      // closure : <none>@33163
      delete.onClick = (_: other) -> {
        // splice@308
        // rebuildInspector@13383
        reg0.0.rebuildInspector();
      };
    }
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@33164
    addOne.onClick = (_: other) -> {
      // push@302
      // rebuildInspector@13383
      reg0.0.rebuildInspector();
    };
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@33165
    clear.onClick = (_: other) -> {
      // resize@321
      reg0.1.dynamicArray.resize(0);
      // rebuildInspector@13383
      reg0.0.rebuildInspector();
    };
    var propsListCat = null;
    propsListCat = new hide.kit.Category@16470(ctx.root, "propsListCat", "Props List");
    _ = true;
    if (this.propsList != null) {
    }
    this.propsList = new dynobj@10325();
    // alloc_array@333
    new dynobj@10325()["name"] = "int";
    new dynobj@10325()["t"] = PInt(null, null);
    alloc_array([missing expr], 18)[0] = new dynobj@10325();
    new dynobj@10325()["name"] = "float";
    new dynobj@10325()["t"] = PFloat(null, null);
    alloc_array([missing expr], 18)[1] = new dynobj@10325();
    new dynobj@10325()["name"] = "bool";
    new dynobj@10325()["t"] = [unknown enum variant];
    alloc_array([missing expr], 18)[2] = new dynobj@10325();
    new dynobj@10325()["name"] = "texturePath";
    new dynobj@10325()["t"] = [unknown enum variant];
    alloc_array([missing expr], 18)[3] = new dynobj@10325();
    new dynobj@10325()["name"] = "texture";
    new dynobj@10325()["t"] = [unknown enum variant];
    alloc_array([missing expr], 18)[4] = new dynobj@10325();
    new dynobj@10325()["name"] = "color";
    new dynobj@10325()["t"] = [unknown enum variant];
    alloc_array([missing expr], 18)[5] = new dynobj@10325();
    new dynobj@10325()["name"] = "gradient";
    new dynobj@10325()["t"] = [unknown enum variant];
    alloc_array([missing expr], 18)[6] = new dynobj@10325();
    new dynobj@10325()["name"] = "unsupported";
    new dynobj@10325()["t"] = PUnsupported("unsupported");
    alloc_array([missing expr], 18)[7] = new dynobj@10325();
    new dynobj@10325()["name"] = "vec1";
    new dynobj@10325()["t"] = PVec(1, null, null);
    alloc_array([missing expr], 18)[8] = new dynobj@10325();
    new dynobj@10325()["name"] = "vec2";
    new dynobj@10325()["t"] = PVec(2, null, null);
    alloc_array([missing expr], 18)[9] = new dynobj@10325();
    new dynobj@10325()["name"] = "vec3";
    new dynobj@10325()["t"] = PVec(3, null, null);
    alloc_array([missing expr], 18)[10] = new dynobj@10325();
    new dynobj@10325()["name"] = "vec3color";
    new dynobj@10325()["t"] = PVec(3, null, null);
    alloc_array([missing expr], 18)[11] = new dynobj@10325();
    new dynobj@10325()["name"] = "vec4";
    new dynobj@10325()["t"] = PVec(4, null, null);
    alloc_array([missing expr], 18)[12] = new dynobj@10325();
    new dynobj@10325()["name"] = "vec4color";
    new dynobj@10325()["t"] = PVec(4, null, null);
    alloc_array([missing expr], 18)[13] = new dynobj@10325();
    new dynobj@10325()["name"] = "choice";
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = "Fire";
    alloc_array([missing expr], 4)[1] = "Earth";
    alloc_array([missing expr], 4)[2] = "Water";
    alloc_array([missing expr], 4)[3] = "Air";
    // <none>@334
    new dynobj@10325()["t"] = PChoice(<none>(alloc_array([missing expr], 4)));
    alloc_array([missing expr], 18)[14] = new dynobj@10325();
    new dynobj@10325()["name"] = "enum";
    new dynobj@10325()["t"] = PEnum(hrt.prefab.l3d.$TestEnum);
    alloc_array([missing expr], 18)[15] = new dynobj@10325();
    new dynobj@10325()["name"] = "file";
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "png";
    // <none>@334
    new dynobj@10325()["t"] = PFile(<none>(alloc_array([missing expr], 1)));
    alloc_array([missing expr], 18)[16] = new dynobj@10325();
    new dynobj@10325()["name"] = "string";
    new dynobj@10325()["t"] = PString(32);
    alloc_array([missing expr], 18)[17] = new dynobj@10325();
    // <none>@334
    // buildPropsList@13459
    propsListCat.buildPropsList(<none>(alloc_array([missing expr], 18)), this.propsList);
    var deco = null;
    deco = new hide.kit.Category@16470(ctx.root, "deco", "Decorations");
    element = new hide.kit.Slider@16839(deco, "#Slider:0");
    // set_value@24714
    element = new hide.kit.Line@16459(deco, "#Line:1");
    element = new hide.kit.Slider@16839(element, "#Slider:0");
    // set_value@24714
    _ = true;
    // getChildren@13415
    while (deco.getChildren().length > 0) {
      if (deco.getChildren().length <= 0) {
        var child = null;
      }
      child = deco.getChildren().array[0];
      0++;
      // getOrMakeLine@13444
      var line = child.getOrMakeLine();
      button = new hide.kit.Button@16460(null, null, "x2");
      // closure : <none>@33166
      button.onClick = line.<none>;
      // addDecorationLeft@24775
      line.addDecorationLeft(button);
    }
    // closure : <none>@33167
    var testAbsPos = this.<none>;
    // closure : <none>@33168
    var testRelTransform = this.<none>;
    element = new hide.kit.Category@16470(ctx.root, null, "Abs pos");
    element = new hide.kit.Button@16460(element, "#Button:0", "getAbsPos");
    element.onClick = testAbsPos;
    element = new hide.kit.Button@16460(element, "#Button:1", "getRelativeTransform");
    element.onClick = testRelTransform;
    _ = true;
  }

  function compilationTests() {
    var monLabel = "label";
    var id = "id";
    var local = 42;
    local = true;
    var abstractString = "Foo";
    var enumEnum = [unknown enum variant];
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
    if (this.shared.root3d == null) {
      this.shared.current3d = new h3d.scene.Object@653(null);
      this.shared.root3d = new h3d.scene.Object@653(null);
    }
    // __makeInternal@4861
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4878
    this.copyFromDynamic(obj);
    this.inputString = obj["inputString"];
    this.filePath = obj["filePath"];
    this.fileFile = obj["fileFile"];
    this.fileTexture = obj["fileTexture"];
    this.fileModel = obj["fileModel"];
    this.filePrefab = obj["filePrefab"];
    if (obj["color"] != null) {
    }
    this.color = 0;
    if (obj["gradient"] != null) {
      if (obj["gradient"]["stops"] == null) {
        // alloc_array@333
        // <none>@334
      } else {
        var _a = obj["gradient"]["stops"];
        // alloc_array@333
        // <none>@334
        var target = <none>(alloc_array([missing expr], 0));
        // get_length@552
        // resize@83
        target.resize(_a.get_length());
        while (_a.get_length() > 0) {
          // get_length@552
          var _elem = _a.array(0);
          var idx = 0;
          idx++;
          if (_elem != null) {
          }
          if (target.length <= idx) {
            // __expand@84
            target.__expand(idx);
          }
          target.array[idx] = null;
        }
      }
    }
    this.gradient = null;
    this.select = obj["select"];
    if (obj["checkbox"] != null) {
    }
    if (obj["checkbox"]) {
    }
    this.checkbox = false;
    this.texture = obj["texture"];
    if (obj["category"] != null) {
    }
    if (obj["category"]) {
    }
    this.category = false;
    if (obj["advancedDetails"] != null) {
    }
    if (obj["advancedDetails"]) {
    }
    this.advancedDetails = false;
    if (obj["dynamicArray"] == null) {
      // alloc_bytes@14396
      // allocI32@53
    } else {
      _a = obj["dynamicArray"];
      // alloc_bytes@14396
      // allocI32@53
      target = allocI32(alloc_bytes(0), 0);
      // get_length@552
      // resize@321
      target.resize(_a.get_length());
      while (_a.get_length() > 0) {
        // get_length@552
        _elem = _a.array(0);
        idx = 0;
        idx++;
        if (target.length <= idx) {
          // __expand@332
          target.__expand(idx);
        }
        target.bytes[idx << 2] = _elem;
      }
    }
    this.dynamicArray = target;
    // isOfType@387
    if (!isOfType(obj["testEnum"], $String)) {
    }
    if (obj["testEnum"] == null) {
      // enumOrNullByName@31754
    }
    this.testEnum = obj["testEnum"];
    this.testAbstractString = obj["testAbstractString"];
    if (obj["testAbstractInt"] != null) {
    }
    this.testAbstractInt = 0;
    if (obj["testBitflag"] != null) {
    }
    this.testBitflag = 0;
    if (obj["ifBlockCondition"] != null) {
    }
    this.ifBlockCondition = 0;
    this.propsList = obj["propsList"];
    if (obj["list"] == null) {
      // alloc_array@333
      // <none>@334
    } else {
      _a = obj["list"];
      // alloc_array@333
      // <none>@334
      target = <none>(alloc_array([missing expr], 0));
      // get_length@552
      // resize@83
      target.resize(_a.get_length());
      while (_a.get_length() > 0) {
        // get_length@552
        _elem = _a.array(0);
        idx = 0;
        idx++;
        if (_elem != null) {
        }
        if (target.length <= idx) {
          // __expand@84
          target.__expand(idx);
        }
        target.array[idx] = null;
      }
    }
    this.list = target;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.inputString = obj.inputString;
    this.filePath = obj.filePath;
    this.fileFile = obj.fileFile;
    this.fileTexture = obj.fileTexture;
    this.fileModel = obj.fileModel;
    this.filePrefab = obj.filePrefab;
    this.color = obj.color;
    this.gradient = obj.gradient;
    this.select = obj.select;
    this.checkbox = obj.checkbox;
    this.texture = obj.texture;
    this.category = obj.category;
    this.advancedDetails = obj.advancedDetails;
    this.dynamicArray = obj.dynamicArray;
    this.testEnum = obj.testEnum;
    this.testAbstractString = obj.testAbstractString;
    this.testAbstractInt = obj.testAbstractInt;
    this.testBitflag = obj.testBitflag;
    this.ifBlockCondition = obj.ifBlockCondition;
    this.propsList = obj.propsList;
    this.list = obj.list;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.inputString != null) {
      obj["inputString"] = this.inputString;
    }
    if (this.filePath != null) {
      obj["filePath"] = this.filePath;
    }
    if (this.fileFile != null) {
      obj["fileFile"] = this.fileFile;
    }
    if (this.fileTexture != null) {
      obj["fileTexture"] = this.fileTexture;
    }
    if (this.fileModel != null) {
      obj["fileModel"] = this.fileModel;
    }
    if (this.filePrefab != null) {
      obj["filePrefab"] = this.filePrefab;
    }
    if (this.color != 0) {
      obj["color"] = this.color;
    }
    if (this.gradient != null) {
      if (this.gradient != null) {
        if (this.gradient.stops == null) {
          // alloc_array@333
          // <none>@334
        } else {
          var _a = this.gradient.stops;
          // alloc_array@333
          // <none>@334
          var target = <none>(alloc_array([missing expr], 0));
          // get_length@552
          // resize@83
          target.resize(_a.get_length());
          while (_a.get_length() > 0) {
            // get_length@552
            var _elem = _a.array(0);
            var idx = 0;
            idx++;
            if (_elem != null) {
            }
            if (target.length <= idx) {
              // __expand@84
              target.__expand(idx);
            }
            target.array[idx] = null;
          }
        }
      }
      obj["gradient"] = null;
    }
    if (this.select != null) {
      obj["select"] = this.select;
    }
    if (this.checkbox != false) {
      obj["checkbox"] = this.checkbox;
    }
    if (this.texture != null) {
      obj["texture"] = this.texture;
    }
    if (this.category != false) {
      obj["category"] = this.category;
    }
    if (this.advancedDetails != false) {
      obj["advancedDetails"] = this.advancedDetails;
    }
    if (this.dynamicArray.length > 0) {
      if (this.dynamicArray == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        _a = this.dynamicArray;
        // alloc_array@333
        // <none>@334
        // alloc@626
        target = alloc(<none>(alloc_array([missing expr], 0)), true);
        // get_length@552
        // resize@561
        target.resize(_a.get_length());
        while (_a.get_length() > 0) {
          // get_length@552
          _elem = _a.array(0);
          idx = 0;
          idx++;
          target.allowReinterpret(idx, _elem);
        }
      }
      obj["dynamicArray"] = target;
    }
    if (this.testEnum != null) {
      // enumConstructor@16378
      obj["testEnum"] = enumConstructor(this.testEnum);
    }
    if (this.testAbstractString != null) {
      obj["testAbstractString"] = this.testAbstractString;
    }
    if (this.testAbstractInt != 0) {
      obj["testAbstractInt"] = this.testAbstractInt;
    }
    if (this.testBitflag != 0) {
      obj["testBitflag"] = this.testBitflag;
    }
    if (this.ifBlockCondition != 0) {
      obj["ifBlockCondition"] = this.ifBlockCondition;
    }
    if (this.propsList != null) {
      obj["propsList"] = this.propsList;
    }
    if (this.list.length > 0) {
      if (this.list == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        _a = this.list;
        // alloc_array@333
        // <none>@334
        target = <none>(alloc_array([missing expr], 0));
        // get_length@552
        // resize@83
        target.resize(_a.get_length());
        while (_a.get_length() > 0) {
          // get_length@552
          _elem = _a.array(0);
          idx = 0;
          idx++;
          if (_elem != null) {
          }
          if (target.length <= idx) {
            // __expand@84
            target.__expand(idx);
          }
          target.array[idx] = null;
        }
      }
      obj["list"] = target;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
    this.vector4 = new h3d.Vector4Impl@323(0, 0, 0, 1);
    new dynobj@10325()["innerValue"] = 0;
    this.substruct = new dynobj@10325();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.x = temp.1.get_value();
}

static function <none>(_: other): Float {
  return reg0.x;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.y = temp.1.get_value();
}

static function <none>(_: other): Float {
  return reg0.y;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.name = temp.1.get_value();
}

static function <none>(_: other): <none> {
  return reg0.name;
}

static function <none>(header: hide.kit.Element, content: hide.kit.Element, item: other, index: Int) {
  var element = new hide.kit.Slider@16839(header, "item.x");
  // set_label@24711
  element.fieldName = "x";
  // set_value@24714
  // closure capture
  <construct0>().0 = item;
  // closure capture
  <construct0>().1 = element;
  // closure : <none>@33077
  element.onFieldChange = (temp: other, _: Bool) -> {
    // get_value@24713
    temp.0.x = temp.1.get_value();
  };
  // closure : <none>@33078
  if (item.<none> == null) {
  } else {
    // closure : <none>@25250
  }
  element.getFieldValue = item.<none>.<none>;
  element = new hide.kit.Slider@16839(header, "item.y");
  // set_label@24711
  element.fieldName = "y";
  // set_value@24714
  // closure capture
  <construct0>().0 = item;
  // closure capture
  <construct0>().1 = element;
  // closure : <none>@33079
  element.onFieldChange = (temp: other, _: Bool) -> {
    // get_value@24713
    temp.0.y = temp.1.get_value();
  };
  // closure : <none>@33080
  if (item.<none> == null) {
  } else {
    // closure : <none>@25250
  }
  element.getFieldValue = item.<none>.<none>;
  var _ = true;
  element = new hide.kit.Input@16493(content, "item.name");
  // set_label@24711
  element.fieldName = "name";
  // set_value@24714
  // closure capture
  <construct0>().0 = item;
  // closure capture
  <construct0>().1 = element;
  // closure : <none>@33081
  element.onFieldChange = (temp: other, _: Bool) -> {
    // get_value@24713
    temp.0.name = temp.1.get_value();
  };
  // closure : <none>@33082
  element.getFieldValue = item.<none>;
  _ = true;
}

static function <none>(_: Function, _: hide.kit.Element, _: hide.kit.Element, _: Dynamic, _: Int) {
  reg0(reg1, reg2, reg3, reg4);
}

static function <none>(): other {
  return {name: "", x: 0, y: 0};
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.list = temp.0.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): hl.types.ArrayObj {
  return reg0.list;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.filePath = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): <none> {
  return reg0.filePath;
}

static function <none>(_: other) {
  // quickError@13397
  reg0.1.quickError(reg0.0);
}

static function <none>(_: other) {
  // quickError@13397
  reg0.1.quickError(reg0.0);
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.inputString = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): <none> {
  return reg0.inputString;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.color = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): Int {
  return reg0.color;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.gradient = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): other {
  return reg0.gradient;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.texture = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): Dynamic {
  return reg0.texture;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.select = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): <none> {
  return reg0.select;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.testEnum = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): other {
  return reg0.testEnum;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.testAbstractString = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): <none> {
  return reg0.testAbstractString;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.testAbstractInt = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): Int {
  return reg0.testAbstractInt;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.checkbox = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): Bool {
  return reg0.checkbox;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.testBitflag = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): Int {
  return reg0.testBitflag;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.testBitflag = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): Int {
  return reg0.testBitflag;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.testBitflag = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): Int {
  return reg0.testBitflag;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.testBitflag = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): Int {
  return reg0.testBitflag;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.testBitflag = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): Int {
  return reg0.testBitflag;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.testBitflag = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): Int {
  return reg0.testBitflag;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.testBitflag = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): Int {
  return reg0.testBitflag;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.testBitflag = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): Int {
  return reg0.testBitflag;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0["float"] = temp.1.get_value();
}

static function <none>(_: Dynamic): Dynamic {
  return reg0["float"];
}

static function <none>(_: other) {
  // deleteField@16410
  // rebuildInspector@13383
  reg0.0.rebuildInspector();
}

static function <none>() {
  // itos@24
  // __alloc__@16
  // __add__@21
  new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
  new dynobj@10325()["lineNumber"] = 208;
  new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
  new dynobj@10325()["methodName"] = "edit2";
  trace("onclick " + 0);
}

static function <none>() {
  // itos@24
  // __alloc__@16
  // __add__@21
  new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
  new dynobj@10325()["lineNumber"] = 208;
  new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
  new dynobj@10325()["methodName"] = "edit2";
  trace("onclick " + 1);
}

static function <none>() {
  // itos@24
  // __alloc__@16
  // __add__@21
  new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
  new dynobj@10325()["lineNumber"] = 208;
  new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
  new dynobj@10325()["methodName"] = "edit2";
  trace("onclick " + 2);
}

static function <none>() {
  new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
  new dynobj@10325()["lineNumber"] = 214;
  new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
  new dynobj@10325()["methodName"] = "edit2";
  trace("Enter");
}

static function <none>() {
  new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
  new dynobj@10325()["lineNumber"] = 214;
  new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
  new dynobj@10325()["methodName"] = "edit2";
  trace("Quit");
}

static function <none>(dt: Float) {
  new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
  new dynobj@10325()["lineNumber"] = 214;
  new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
  new dynobj@10325()["methodName"] = "edit2";
  trace("Update");
}

static function <none>(dt: other, _: Float) {
  if (dt.1.length <= 0) {
  }
  // ftos@618
  // __alloc__@16
  // __add__@21
  var fmtTime = "" + __alloc__(ftos(dt.1.bytes[0 << 3], 0), 0);
  // indexOf@5
  // substr@8
  fmtTime = fmtTime.substr(0, fmtTime.indexOf(".", null) + 3);
  // __add__@21
  // __add__@21
  // set_content@31077
  if (dt.1.length <= 0) {
    // __expand@196
    dt.1.__expand(0);
  }
  dt.1.bytes[0 << 3] = dt.1.bytes[0 << 3] + reg1;
}

static function <none>() {
  new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
  new dynobj@10325()["lineNumber"] = 246;
  new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
  new dynobj@10325()["methodName"] = "edit2";
  trace("Button clicked");
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  if (temp.0.length <= 0) {
    // __expand@196
    temp.0.__expand(0);
  }
  temp.0.bytes[0 << 3] = temp.1.get_value();
}

static function <none>(_: hl.types.ArrayBytes_Float): Float {
  if (reg0.length <= 0) {
  }
  return reg0.bytes[0 << 3];
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.category = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): other {
  return reg0.category;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.x = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): Float {
  return reg0.x;
}

static function <none>(temp: hide.kit.Slider, _: Bool) {
  // get_value@24713
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = reg1;
  // <none>@334
  // alloc@626
  trace(temp.get_value());
}

static function <none>() {
  new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
  new dynobj@10325()["lineNumber"] = 513;
  new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
  new dynobj@10325()["methodName"] = "edit2";
  trace("Button clicked");
}

static function <none>() {
  new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
  new dynobj@10325()["lineNumber"] = 519;
  new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
  new dynobj@10325()["methodName"] = "edit2";
  trace("Inline Button clicked");
}

static function <none>(): hl.types.ArrayObj {
  // alloc_array@333
  // <none>@334
  new dynobj@10325()["value"] = 0;
  // itos@24
  // __alloc__@16
  // __add__@21
  new dynobj@10325()["label"] = "" + 0;
  // push@64
  new dynobj@10325()["value"] = 1;
  // itos@24
  // __alloc__@16
  // __add__@21
  new dynobj@10325()["label"] = "" + 1;
  // push@64
  new dynobj@10325()["value"] = 2;
  // itos@24
  // __alloc__@16
  // __add__@21
  new dynobj@10325()["label"] = "" + 2;
  // push@64
  new dynobj@10325()["value"] = 3;
  // itos@24
  // __alloc__@16
  // __add__@21
  new dynobj@10325()["label"] = "" + 3;
  // push@64
  new dynobj@10325()["value"] = 4;
  // itos@24
  // __alloc__@16
  // __add__@21
  new dynobj@10325()["label"] = "" + 4;
  // push@64
  new dynobj@10325()["value"] = 5;
  // itos@24
  // __alloc__@16
  // __add__@21
  new dynobj@10325()["label"] = "" + 5;
  // push@64
  new dynobj@10325()["value"] = 6;
  // itos@24
  // __alloc__@16
  // __add__@21
  new dynobj@10325()["label"] = "" + 6;
  // push@64
  new dynobj@10325()["value"] = 7;
  // itos@24
  // __alloc__@16
  // __add__@21
  new dynobj@10325()["label"] = "" + 7;
  // push@64
  new dynobj@10325()["value"] = 8;
  // itos@24
  // __alloc__@16
  // __add__@21
  new dynobj@10325()["label"] = "" + 8;
  // push@64
  new dynobj@10325()["value"] = 9;
  // itos@24
  // __alloc__@16
  // __add__@21
  new dynobj@10325()["label"] = "" + 9;
  // push@64
  return <none>(alloc_array([missing expr], 0));
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fileFile = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): <none> {
  return reg0.fileFile;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.filePrefab = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): <none> {
  return reg0.filePrefab;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fileTexture = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): <none> {
  return reg0.fileTexture;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fileModel = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): <none> {
  return reg0.fileModel;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.vector4 = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): h3d.Vector4Impl {
  return reg0.vector4;
}

static function <none>(tmp: hrt.prefab.EditContext2, _: Bool) {
  // rebuildInspector@13383
  tmp.rebuildInspector();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.advancedDetails = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.KitTest): Bool {
  return reg0.advancedDetails;
}

static function <none>(temp: other, _: Bool) {
  if (temp.2.length <= 0) {
  }
  // get_value@24713
  if (temp.0.dynamicArray.length <= temp.1) {
    // __expand@332
    temp.0.dynamicArray.__expand(temp.1);
  }
  temp.0.dynamicArray.bytes[temp.1 << 2] = temp.2.array[0].get_value();
}

static function <none>(_: other): Int {
  if (reg0.0.dynamicArray.length <= reg0.1) {
  }
  return reg0.0.dynamicArray.bytes[0 << 2];
}

static function <none>(_: other) {
  if (reg0.1.dynamicArray.length <= reg0.2) {
    // __expand@332
    reg0.1.dynamicArray.__expand(reg0.2);
  }
  reg0.1.dynamicArray.bytes[reg0.2 << 2]--;
  reg0.1.dynamicArray.bytes[reg0.2 << 2] = reg0.1.dynamicArray.bytes[reg0.2 << 2];
  // rebuildInspector@13383
  reg0.0.rebuildInspector();
}

static function <none>(_: other) {
  if (reg0.1.dynamicArray.length <= reg0.2) {
    // __expand@332
    reg0.1.dynamicArray.__expand(reg0.2);
  }
  reg0.1.dynamicArray.bytes[reg0.2 << 2]++;
  reg0.1.dynamicArray.bytes[reg0.2 << 2] = reg0.1.dynamicArray.bytes[reg0.2 << 2];
  // rebuildInspector@13383
  reg0.0.rebuildInspector();
}

static function <none>(_: other) {
  // splice@308
  // rebuildInspector@13383
  reg0.0.rebuildInspector();
}

static function <none>(_: other) {
  // push@302
  // rebuildInspector@13383
  reg0.0.rebuildInspector();
}

static function <none>(_: other) {
  // resize@321
  reg0.1.dynamicArray.resize(0);
  // rebuildInspector@13383
  reg0.0.rebuildInspector();
}

static function <none>(_: hide.kit.Line) {
  // getChildren@13415
  while (reg0.getChildren().length > 0) {
    if (reg0.getChildren().length <= 0) {
      var child = null;
    }
    child = reg0.getChildren().array[0];
    0++;
    // check@14
    if (hide.kit.$Slider.check(child)) {
      var slider = child;
    }
    slider = null;
    if (slider != null) {
      // get_value@24713
      // set_value@24714
      slider.onValueChange(false);
    }
  }
}

static function <none>(_: hrt.prefab.l3d.KitTest) {
  // getAbsPos@4870
  var abs = reg0.getAbsPos(true);
  // getAbsPos@3919
  var abs2 = reg0.local3d.getAbsPos();
  // getFloats@4185
  var flt = abs.getFloats();
  // getFloats@4185
  var flt2 = abs2.getFloats();
  var eq = true;
  while (flt.length > 0) {
    if (flt.length <= 0) {
      var f = 0;
    }
    f = flt.bytes[0 << 3];
    var i = 0;
    i++;
    if (flt2.length <= i) {
    }
    eq = false;
    break;
  }
  if (eq) {
    new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
    new dynobj@10325()["lineNumber"] = 725;
    new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
    new dynobj@10325()["methodName"] = "edit2";
    trace("Ok");
  } else {
    new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
    new dynobj@10325()["lineNumber"] = 727;
    new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
    new dynobj@10325()["methodName"] = "edit2";
    trace("Error");
    new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
    new dynobj@10325()["lineNumber"] = 728;
    new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
    new dynobj@10325()["methodName"] = "edit2";
    trace(abs);
    new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
    new dynobj@10325()["lineNumber"] = 729;
    new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
    new dynobj@10325()["methodName"] = "edit2";
    trace(abs2);
  }
}

static function <none>(_: hrt.prefab.l3d.KitTest) {
  if (reg0._parent != null) {
  }
  // getRelativeTransform@4871
  var abs = reg0.getRelativeTransform(null, null, true);
  // getAbsPos@3919
  var abs2 = reg0.local3d.getAbsPos();
  if (reg0._parent != null) {
  }
  var grandPa = if (null != null) {
    // to@4787
    null.to(hrt.prefab.$Object3D);
  } else {
    null;
  };
  if (grandPa != null) {
    // getAbsPos@3919
  }
  var root = if (null != null) {
    null;
  } else {
    I();
  };
  // initInverse@4176
  root.initInverse(root);
  // multiply@4170
  abs2.multiply(abs2, root);
  // getFloats@4185
  var flt = abs.getFloats();
  // getFloats@4185
  var flt2 = abs2.getFloats();
  var eq = true;
  while (flt.length > 0) {
    if (flt.length <= 0) {
      var f = 0;
    }
    f = flt.bytes[0 << 3];
    var i = 0;
    i++;
    if (flt2.length <= i) {
    }
    eq = false;
    break;
  }
  if (eq) {
    new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
    new dynobj@10325()["lineNumber"] = 752;
    new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
    new dynobj@10325()["methodName"] = "edit2";
    trace("Ok");
  } else {
    new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
    new dynobj@10325()["lineNumber"] = 754;
    new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
    new dynobj@10325()["methodName"] = "edit2";
    trace("Error");
    new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
    new dynobj@10325()["lineNumber"] = 755;
    new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
    new dynobj@10325()["methodName"] = "edit2";
    trace(abs);
    new dynobj@10325()["fileName"] = "hrt/prefab/l3d/KitTest.hx";
    new dynobj@10325()["lineNumber"] = 756;
    new dynobj@10325()["className"] = "hrt.prefab.l3d.KitTest";
    new dynobj@10325()["methodName"] = "edit2";
    trace(abs2);
  }
}

