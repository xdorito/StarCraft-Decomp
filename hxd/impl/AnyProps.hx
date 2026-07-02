// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.impl.AnyProps {
  var props: Dynamic;

  function set_props(_: Dynamic): Dynamic {
    this.props = p;
    this.refreshProps();
    return p;
  }

  function setDefaultProps(_: <none>) {
    // set_props@4298
  }

  function getDefaultProps(_: <none>): Dynamic {
    return new dynobj@10325();
  }

  function refreshProps() {}
}

