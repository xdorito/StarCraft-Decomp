// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.$StorageExchange extends hl.Class {

  dynamic function __constructor__(input: st.Storage, output: other, _: other) {
    // alloc_array@333
    // <none>@334
    this.cacheContent = <none>(alloc_array([missing expr], 0));
    this.needRebuild = true;
    // alloc_array@333
    // <none>@334
    this.pending = <none>(alloc_array([missing expr], 0));
    // __constructor__@19628
    __constructor__(this, storage, input, output);
  }
}

class logic.StorageExchange extends logic.StoragePlayerAccess {
  var pending: hl.types.ArrayObj;
  var needRebuild: Bool;
  var cacheContent: hl.types.ArrayObj;
  var cacheContentWeight: Float;

  static function __constructor__(storage: logic.StorageExchange, input: st.Storage, output: other, _: other) {
    // alloc_array@333
    // <none>@334
    this.cacheContent = <none>(alloc_array([missing expr], 0));
    this.needRebuild = true;
    // alloc_array@333
    // <none>@334
    this.pending = <none>(alloc_array([missing expr], 0));
    // __constructor__@19628
    __constructor__(this, storage, input, output);
  }

  function getCapacities(): other {
    var capacities = this.storage.<field46>();
    var p = new haxe.iterators.ArrayIterator@8845(this.pending);
    while (p.hasNext()) {
      p = p.next();
      // get_storage@6660
      capacities.current = capacities.current + p.it.get_storage() * p.count;
      capacities.count = capacities.count + p.count;
    }
    return capacities;
  }

  function clear() {
    // clear@7143
    this.storage.clear();
    // alloc_array@333
    // <none>@334
    this.pending = <none>(alloc_array([missing expr], 0));
    this.needRebuild = true;
  }

  function buildCache(): hl.types.ArrayObj {
    if (!this.needRebuild) {
      return this.cacheContent;
    }
    // alloc_array@333
    // <none>@334
    this.cacheContent = <none>(alloc_array([missing expr], 0));
    var c = new haxe.iterators.ArrayIterator@8845(<none>(alloc_array([missing expr], 0)));
    while (c.hasNext()) {
      c = c.next();
      // add@20254
      add(this.cacheContent, c.it, c.count);
    }
    this.cacheContentWeight = this.storage.<field46>().current;
    var p = new haxe.iterators.ArrayIterator@8845(this.pending);
    while (p.hasNext()) {
      p = p.next();
      // offset@21679
      offset(this.cacheContent, p.it, p.count, true);
      // get_storage@6660
      this.cacheContentWeight = this.cacheContentWeight + p.it.get_storage() * p.count;
    }
    this.needRebuild = false;
    return this.cacheContent;
  }

  function getContent(): hl.types.ArrayObj {
    // buildCache@19631
    return this.buildCache();
  }

  function storableCount(_: st.ItemBase): Int {
    // isFiltering@19627
    if (!isFiltering(this.input, i)) {
      return 0;
    }
    if (this.storage.capacity.constructorIndex == 3) {
      return st.$Storage.INFINITE_CAPACITY;
    }
    // getCapacities@19629
    var cap = this.getCapacities();
    // get_storage@6660
    return cap.max - cap.current / i.get_storage();
  }

  function consumableCount(_: st.ItemBase): Int {
    // isFiltering@19627
    if (!isFiltering(this.output, i)) {
      return 0;
    }
    // consumableCount@7141
    // getCount@21682
    return this.storage.consumableCount(i) + getCount(this.pending, i);
  }

  function store(count: st.ItemBase, _: other) {
    count = if (count == null) {
      1;
    } else {
      count;
    };
    // offset@21679
    offset(this.pending, i, count, false);
    this.needRebuild = true;
  }

  function tryConsume(count: st.ItemBase, _: other): Bool {
    count = if (count == null) {
      1;
    } else {
      count;
    };
    // consumableCount@19634
    if (count > this.consumableCount(i)) {
      return false;
    }
    // offset@21679
    offset(this.pending, i, -count, false);
    this.needRebuild = true;
    return true;
  }

  function clearExchange() {
    this.needRebuild = true;
    // alloc_array@333
    // <none>@334
    this.pending = <none>(alloc_array([missing expr], 0));
  }

  function getPendingExchanges(): hl.types.ArrayObj {
    return this.pending;
  }
}

