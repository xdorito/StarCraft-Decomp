// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.prefab.propsEditor.$AnyPropsEditor extends hl.Class {
  var editors: haxe.ds.StringMap;

  dynamic function registerEditor(editorClass: hl.Class): Bool {
    // getClassName@15770
    // set@533
    hide.prefab.propsEditor.$AnyPropsEditor.editors.set(getClassName(propsClass), editorClass);
    return true;
  }

  dynamic function makeEditor(): hide.prefab.propsEditor.AnyPropsEditor {
    // getClass@15771
    var propsClass = getClass(props);
    var editorClass = null;
    while (propsClass != null) {
      // getClassName@15770
      // get@532
      editorClass = hide.prefab.propsEditor.$AnyPropsEditor.editors.get(getClassName(propsClass));
      if (editorClass != null) {
        break;
      }
      // getSuperClass@16364
      propsClass = getSuperClass(propsClass);
    }
    if (editorClass == null) {
      // thrown@23
      throw thrown("No registered editor for material of class")
    }
    // createEmptyInstance@16346
    var editor = createEmptyInstance(editorClass);
    editor.props = props;
    return editor;
  }
}

class hide.prefab.propsEditor.AnyPropsEditor {
  var props: hxd.impl.AnyProps;
  static var editors: haxe.ds.StringMap;

  static function registerEditor(propsClass: hl.Class, editorClass: hl.Class): Bool {
    // getClassName@15770
    // set@533
    hide.prefab.propsEditor.$AnyPropsEditor.editors.set(getClassName(propsClass), editorClass);
    return true;
  }

  static function makeEditor(props: hxd.impl.AnyProps): hide.prefab.propsEditor.AnyPropsEditor {
    // getClass@15771
    var propsClass = getClass(props);
    var editorClass = null;
    while (propsClass != null) {
      // getClassName@15770
      // get@532
      editorClass = hide.prefab.propsEditor.$AnyPropsEditor.editors.get(getClassName(propsClass));
      if (editorClass != null) {
        break;
      }
      // getSuperClass@16364
      propsClass = getSuperClass(propsClass);
    }
    if (editorClass == null) {
      // thrown@23
      throw thrown("No registered editor for material of class")
    }
    // createEmptyInstance@16346
    var editor = createEmptyInstance(editorClass);
    editor.props = props;
    return editor;
  }

  function edit2(root: hrt.prefab.EditContext2, customProps: hide.kit.Element, onChange: Dynamic, _: Function) {}
}

