// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.xml._Access.HasNodeAccess_Impl_ {

  static function resolve(this: Xml, name: <none>): Bool {
    // elementsNamed@2458
    return this.elementsNamed(name).hasNext();
  }
}

