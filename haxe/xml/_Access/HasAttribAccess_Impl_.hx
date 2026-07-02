// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.xml._Access.HasAttribAccess_Impl_ {

  static function resolve(this: Xml, name: <none>): Bool {
    if (this.nodeType == $Xml.Document) {
      // __add__@21
      // thrown@23
      throw thrown("Cannot access document attribute " + name)
    }
    // exists@2454
    return this.exists(name);
  }
}

