// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.utils._JobSystem.$Worker extends hl.Class {

  dynamic function __constructor__(workerID: other, jobFinished: Int, _: other) {
    this.running = true;
    this.queue = queue;
    this.workerID = workerID;
    this.jobFinished = jobFinished;
    // closure : loop@12227
    // create@2856
    this.thread = create(null, this.loop, null);
  }
}

class shiro.physics.utils.$JobSystem extends hl.Class {

  dynamic function __constructor__(_: Int) {
    this.queue = _hx_new();
    this.jobLaunched = 0;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = 0;
    this.jobFinished = alloc_array([missing expr], 1);
    // alloc_array@333
    // <none>@334
    while (workerCount > 0) {
      var i = 0;
      i++;
      // push@64
    }
    this.workerPool = <none>(alloc_array([missing expr], 0));
  }
}

class shiro.physics.utils.JobSystem {
  var workerPool: hl.types.ArrayObj;
  var jobLaunched: Int;
  var jobFinished: other;
  var queue: other;

  static function __constructor__(workerCount: shiro.physics.utils.JobSystem, _: Int) {
    this.queue = _hx_new();
    this.jobLaunched = 0;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = 0;
    this.jobFinished = alloc_array([missing expr], 1);
    // alloc_array@333
    // <none>@334
    while (workerCount > 0) {
      var i = 0;
      i++;
      // push@64
    }
    this.workerPool = <none>(alloc_array([missing expr], 0));
  }

  function runJob(_: Function) {
    this.jobLaunched++;
    this.jobLaunched = this.jobLaunched;
    // deque_add@19326
    deque_add(this.queue, fun);
  }

  function waitForJob() {
    while (true) {
      // atomic_load32@31213
      if (this.jobLaunched == atomic_load32(this.jobFinished)) {
        break;
      }
      // sys_sleep@486
      sys_sleep(0);
    }
    this.jobLaunched = 0;
    // atomic_store32@31214
  }

  function shutdown() {
    // waitForJob@12224
    this.waitForJob();
    while (this.workerPool.length > 0) {
      if (this.workerPool.length <= 0) {
        var w = null;
      }
      w = this.workerPool.array[0];
      0++;
      // shutdown@12226
      w.shutdown();
    }
  }
}

class shiro.physics.utils._JobSystem.Worker {
  var thread: sys.thread.Thread;
  var workerID: Int;
  var jobFinished: other;
  var running: Bool;
  var queue: other;

  static function __constructor__(queue: shiro.physics.utils._JobSystem.Worker, workerID: other, jobFinished: Int, _: other) {
    this.running = true;
    this.queue = queue;
    this.workerID = workerID;
    this.jobFinished = jobFinished;
    // closure : loop@12227
    // create@2856
    this.thread = create(null, this.loop, null);
  }

  function shutdown() {
    this.running = false;
  }

  function loop() {
    while (this.running) {
      // deque_pop@19324
      var task = deque_pop(this.queue, true);
      task(this.workerID);
      // atomic_add32@31206
    }
  }
}

