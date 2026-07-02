// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx._FxHandler.FxSource_Impl_ {

  static function fromPrefabRes(res: hrt.prefab.Resource): other {
    return {name: res.entry.<field10>(), prefab: res.reloadedVersion()};
  }

  static function _hx_new(prefab: hrt.prefab.Prefab, name: <none>): other {
    return {name: name, prefab: prefab};
  }

  static function load(this: other): hrt.prefab.Prefab {
    return this.prefab;
  }

  static function fromPrefab(ref: hrt.prefab.Reference): other {
    new dynobj@10325()["prefab"] = ref;
    new dynobj@10325()["name"] = ref.source;
    return new dynobj@10325();
  }

  static function get_source(this: other): <none> {
    return this.name;
  }
}

