// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.sys.$Async extends hl.Class {
  var thread: sys.thread.Thread;
  var closing: Bool;
  var isInit: Bool;
  var ctx: haxe.Event;
  var queue: other;

  dynamic function asyncEasyHttp(): haxe.io.Bytes {
    var http = new sys.Http@3929(params.url);
    if (params.postData != null) {
      // setPostBytes@19375
      http.setPostBytes(params.postData);
      // itos@24
      // __alloc__@16
      // __add__@21
      // setHeader@19373
      http.setHeader("length", "" + params.postData.length);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var data = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var error = <none>(alloc_array([missing expr], 1));
    // closure : <none>@19394
    http.onBytes = data.<none>;
    // closure : <none>@19395
    http.onError = error.<none>;
    if (params.postData != null) {
    }
    // request@19384
    http.request(false);
    if (error.length <= 0) {
    }
    if (error.array[0] != null) {
      if (error.length <= 0) {
      }
      // thrown@23
      throw thrown(error.array[0])
    }
    if (data.length <= 0) {
    }
    return data.array[0];
  }

  dynamic function isRunning(): Bool {
    return shiro.sys.$Async.isInit;
  }

  dynamic function run(params: Dynamic, cb: Function, cbError: Function) {
    init();
    if (shiro.sys.$Async.isInit) {
      if (!shiro.sys.$Async.closing) {
        // sendMessage@2851
        shiro.sys.$Async.thread.sendMessage(Run(async, params, cb, cbError));
      }
    }
  }

  dynamic function easyHttp(postData: haxe.io.Bytes, onBytes: Function, onError: Function) {
    // closure : asyncEasyHttp@19367
    if ((params: other) -> {
      var http = new sys.Http@3929(params.url);
      if (params.postData != null) {
        // setPostBytes@19375
        http.setPostBytes(params.postData);
        // itos@24
        // __alloc__@16
        // __add__@21
        // setHeader@19373
        http.setHeader("length", "" + params.postData.length);
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var data = <none>(alloc_array([missing expr], 1));
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var error = <none>(alloc_array([missing expr], 1));
      // closure : <none>@19394
      http.onBytes = data.<none>;
      // closure : <none>@19395
      http.onError = error.<none>;
      if (params.postData != null) {
      }
      // request@19384
      http.request(false);
      if (error.length <= 0) {
      }
      if (error.array[0] != null) {
        if (error.length <= 0) {
        }
        // thrown@23
        throw thrown(error.array[0])
      }
      if (data.length <= 0) {
      }
      return data.array[0];
    } == null) {
    } else {
      // closure : <none>@19398
    }
    if (onBytes == null) {
    } else {
      // closure : <none>@19397
    }
    // run@19225
    run((params: other) -> {
      var http = new sys.Http@3929(params.url);
      if (params.postData != null) {
        // setPostBytes@19375
        http.setPostBytes(params.postData);
        // itos@24
        // __alloc__@16
        // __add__@21
        // setHeader@19373
        http.setHeader("length", "" + params.postData.length);
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var data = <none>(alloc_array([missing expr], 1));
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var error = <none>(alloc_array([missing expr], 1));
      // closure : <none>@19394
      http.onBytes = data.<none>;
      // closure : <none>@19395
      http.onError = error.<none>;
      if (params.postData != null) {
      }
      // request@19384
      http.request(false);
      if (error.length <= 0) {
      }
      if (error.array[0] != null) {
        if (error.length <= 0) {
        }
        // thrown@23
        throw thrown(error.array[0])
      }
      if (data.length <= 0) {
      }
      return data.array[0];
    }.<none>, {postData: postData, url: url}, onBytes.<none>, onError);
  }

  dynamic function threadHandler() {
    shiro.sys.$Async.thread = current();
    while (!shiro.sys.$Async.closing) {
      shiro.sys.$Async.thread.isBlocking = false;
      // readMessage@2854
      var msg = readMessage(true);
      shiro.sys.$Async.thread.isBlocking = true;
      var result = true;
      if (msg != null) {
        switch (msg.constructorIndex) {
          case 0:
            var async = msg.0;
            var params = msg.1;
            var cb = msg.2;
            var cbError = msg.3;
            var r = null;
            var failed = false;
            try {
              r = async(params);
            }
            // caught@2493
            var e = caught(r).__exceptionMessage();
            failed = true;
            if (cbError != null) {
              try {
                if (reg17 == null) {
                }
                // string@388
                // __add__@21
                // deque_add@19326
                deque_add(shiro.sys.$Async.queue, {cb: cbError, params: "" + string(reg17)});
              }
              if (false) {
                throw reg17
              }
            }
            if (!failed) {
              if (cb != null) {
                try {
                  // deque_add@19326
                  deque_add(shiro.sys.$Async.queue, {cb: cb, params: reg14});
                }
                if (false) {
                  throw r
                }
              }
            }
          case 1:
            cb = msg.0;
            shiro.sys.$Async.closing = true;
            // closure : <none>@19400
            var opt = {cb: cb.<none>, params: null};
            try {
              // deque_add@19326
              deque_add(shiro.sys.$Async.queue, opt);
            }
            if (false) {
              throw null
            }
        }
      }
      // sys_sleep@486
      sys_sleep(0.01);
    }
    shiro.sys.$Async.isInit = false;
  }

  dynamic function asyncHttp(): haxe.io.Bytes {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var data = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var error = <none>(alloc_array([missing expr], 1));
    // closure : <none>@19392
    params.http.onBytes = data.<none>;
    // closure : <none>@19393
    params.http.onError = error.<none>;
    // request@19384
    params.http.request(params.post);
    if (error.length <= 0) {
    }
    if (error.array[0] != null) {
      if (error.length <= 0) {
      }
      // thrown@23
      throw thrown(error.array[0])
    }
    if (data.length <= 0) {
    }
    return data.array[0];
  }

  dynamic function http(post: other, onBytes: Function, onError: Function) {
    post = if (post == null) {
      false;
    } else {
      post;
    };
    // closure : asyncHttp@19366
    if ((params: other) -> {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var data = <none>(alloc_array([missing expr], 1));
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var error = <none>(alloc_array([missing expr], 1));
      // closure : <none>@19392
      params.http.onBytes = data.<none>;
      // closure : <none>@19393
      params.http.onError = error.<none>;
      // request@19384
      params.http.request(params.post);
      if (error.length <= 0) {
      }
      if (error.array[0] != null) {
        if (error.length <= 0) {
        }
        // thrown@23
        throw thrown(error.array[0])
      }
      if (data.length <= 0) {
      }
      return data.array[0];
    } == null) {
    } else {
      // closure : <none>@19396
    }
    if (onBytes == null) {
    } else {
      // closure : <none>@19397
    }
    // run@19225
    run((params: other) -> {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var data = <none>(alloc_array([missing expr], 1));
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var error = <none>(alloc_array([missing expr], 1));
      // closure : <none>@19392
      params.http.onBytes = data.<none>;
      // closure : <none>@19393
      params.http.onError = error.<none>;
      // request@19384
      params.http.request(params.post);
      if (error.length <= 0) {
      }
      if (error.array[0] != null) {
        if (error.length <= 0) {
        }
        // thrown@23
        throw thrown(error.array[0])
      }
      if (data.length <= 0) {
      }
      return data.array[0];
    }.<none>, {http: http, post: post}, onBytes.<none>, onError);
  }

  dynamic function init() {
    if (!shiro.sys.$Async.isInit) {
      // closure : threadHandler@19370
      // create@2856
      shiro.sys.$Async.thread = create(null, () -> {
        shiro.sys.$Async.thread = current();
        while (!shiro.sys.$Async.closing) {
          shiro.sys.$Async.thread.isBlocking = false;
          // readMessage@2854
          var msg = readMessage(true);
          shiro.sys.$Async.thread.isBlocking = true;
          var result = true;
          if (msg != null) {
            switch (msg.constructorIndex) {
              case 0:
                var async = msg.0;
                var params = msg.1;
                var cb = msg.2;
                var cbError = msg.3;
                var r = null;
                var failed = false;
                try {
                  r = async(params);
                }
                // caught@2493
                var e = caught(r).__exceptionMessage();
                failed = true;
                if (cbError != null) {
                  try {
                    if (reg17 == null) {
                    }
                    // string@388
                    // __add__@21
                    // deque_add@19326
                    deque_add(shiro.sys.$Async.queue, {cb: cbError, params: "" + string(reg17)});
                  }
                  if (false) {
                    throw reg17
                  }
                }
                if (!failed) {
                  if (cb != null) {
                    try {
                      // deque_add@19326
                      deque_add(shiro.sys.$Async.queue, {cb: cb, params: reg14});
                    }
                    if (false) {
                      throw r
                    }
                  }
                }
              case 1:
                cb = msg.0;
                shiro.sys.$Async.closing = true;
                // closure : <none>@19400
                var opt = {cb: cb.<none>, params: null};
                try {
                  // deque_add@19326
                  deque_add(shiro.sys.$Async.queue, opt);
                }
                if (false) {
                  throw null
                }
            }
          }
          // sys_sleep@486
          sys_sleep(0.01);
        }
        shiro.sys.$Async.isInit = false;
      }, null);
      // set_name@2850
      // closure : <none>@19399
      // add@16267
      shiro.sys.$Async.ctx = add(() -> {
        // deque_pop@19324
        var msg = deque_pop(shiro.sys.$Async.queue, false);
        if (msg != null) {
          try {
            msg.cb(msg.params);
          }
          if (false) {
            throw msg.params
          }
        }
      }, null);
      shiro.sys.$Async.ctx.isBlocking = false;
      shiro.sys.$Async.isInit = true;
    }
  }

  dynamic function close(timeoutMs: other) {
    timeoutMs = if (timeoutMs == null) {
      5000;
    } else {
      timeoutMs;
    };
    if (!shiro.sys.$Async.isInit) {
      cb(true);
      return;
    }
    var delay = null;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var called = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = cb;
    // closure capture
    <construct0>().1 = called;
    // closure : <none>@19401
    // delay@2867
    delay = delay((_: other) -> {
      if (reg0.0 != null) {
        if (reg0.1.length <= 0) {
        }
        if (!reg0.1.array[0]) {
          reg0.0(false);
          if (reg0.1.length <= 0) {
            // __expand@84
            reg0.1.__expand(0);
          }
          reg0.1.array[0] = true;
        }
      }
    }, timeoutMs);
    // closure capture
    <construct0>().0 = cb;
    // closure capture
    <construct0>().1 = delay;
    // closure capture
    <construct0>().2 = called;
    // closure : <none>@19402
    // sendMessage@2851
    shiro.sys.$Async.thread.sendMessage(Close((_: other) -> {
      // stop@2829
      reg0.1.stop();
      if (reg0.0 != null) {
        if (reg0.2.length <= 0) {
        }
        if (!reg0.2.array[0]) {
          reg0.0(true);
          if (reg0.2.length <= 0) {
            // __expand@84
            reg0.2.__expand(0);
          }
          reg0.2.array[0] = true;
        }
      }
    }));
  }
}

class shiro.sys.$Message extends hl.Enum {

  dynamic function Close(): other {
    return Close(reg0);
  }

  dynamic function Run(_: Dynamic, _: Function, _: Function): other {
    return Run(reg0, reg1, reg2, reg3);
  }
}

class shiro.sys.Async {
  static var thread: sys.thread.Thread;
  static var closing: Bool;
  static var isInit: Bool;
  static var ctx: haxe.Event;
  static var queue: other;

  static function asyncEasyHttp(params: other): haxe.io.Bytes {
    var http = new sys.Http@3929(params.url);
    if (params.postData != null) {
      // setPostBytes@19375
      http.setPostBytes(params.postData);
      // itos@24
      // __alloc__@16
      // __add__@21
      // setHeader@19373
      http.setHeader("length", "" + params.postData.length);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var data = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var error = <none>(alloc_array([missing expr], 1));
    // closure : <none>@19394
    http.onBytes = data.<none>;
    // closure : <none>@19395
    http.onError = error.<none>;
    if (params.postData != null) {
    }
    // request@19384
    http.request(false);
    if (error.length <= 0) {
    }
    if (error.array[0] != null) {
      if (error.length <= 0) {
      }
      // thrown@23
      throw thrown(error.array[0])
    }
    if (data.length <= 0) {
    }
    return data.array[0];
  }

  static function isRunning(): Bool {
    return shiro.sys.$Async.isInit;
  }

  static function run(async: Function, params: Dynamic, cb: Function, cbError: Function) {
    init();
    if (shiro.sys.$Async.isInit) {
      if (!shiro.sys.$Async.closing) {
        // sendMessage@2851
        shiro.sys.$Async.thread.sendMessage(Run(async, params, cb, cbError));
      }
    }
  }

  static function easyHttp(url: <none>, postData: haxe.io.Bytes, onBytes: Function, onError: Function) {
    // closure : asyncEasyHttp@19367
    if ((params: other) -> {
      var http = new sys.Http@3929(params.url);
      if (params.postData != null) {
        // setPostBytes@19375
        http.setPostBytes(params.postData);
        // itos@24
        // __alloc__@16
        // __add__@21
        // setHeader@19373
        http.setHeader("length", "" + params.postData.length);
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var data = <none>(alloc_array([missing expr], 1));
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var error = <none>(alloc_array([missing expr], 1));
      // closure : <none>@19394
      http.onBytes = data.<none>;
      // closure : <none>@19395
      http.onError = error.<none>;
      if (params.postData != null) {
      }
      // request@19384
      http.request(false);
      if (error.length <= 0) {
      }
      if (error.array[0] != null) {
        if (error.length <= 0) {
        }
        // thrown@23
        throw thrown(error.array[0])
      }
      if (data.length <= 0) {
      }
      return data.array[0];
    } == null) {
    } else {
      // closure : <none>@19398
    }
    if (onBytes == null) {
    } else {
      // closure : <none>@19397
    }
    // run@19225
    run((params: other) -> {
      var http = new sys.Http@3929(params.url);
      if (params.postData != null) {
        // setPostBytes@19375
        http.setPostBytes(params.postData);
        // itos@24
        // __alloc__@16
        // __add__@21
        // setHeader@19373
        http.setHeader("length", "" + params.postData.length);
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var data = <none>(alloc_array([missing expr], 1));
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var error = <none>(alloc_array([missing expr], 1));
      // closure : <none>@19394
      http.onBytes = data.<none>;
      // closure : <none>@19395
      http.onError = error.<none>;
      if (params.postData != null) {
      }
      // request@19384
      http.request(false);
      if (error.length <= 0) {
      }
      if (error.array[0] != null) {
        if (error.length <= 0) {
        }
        // thrown@23
        throw thrown(error.array[0])
      }
      if (data.length <= 0) {
      }
      return data.array[0];
    }.<none>, {postData: postData, url: url}, onBytes.<none>, onError);
  }

  static function threadHandler() {
    shiro.sys.$Async.thread = current();
    while (!shiro.sys.$Async.closing) {
      shiro.sys.$Async.thread.isBlocking = false;
      // readMessage@2854
      var msg = readMessage(true);
      shiro.sys.$Async.thread.isBlocking = true;
      var result = true;
      if (msg != null) {
        switch (msg.constructorIndex) {
          case 0:
            var async = msg.0;
            var params = msg.1;
            var cb = msg.2;
            var cbError = msg.3;
            var r = null;
            var failed = false;
            try {
              r = async(params);
            }
            // caught@2493
            var e = caught(r).__exceptionMessage();
            failed = true;
            if (cbError != null) {
              try {
                if (reg17 == null) {
                }
                // string@388
                // __add__@21
                // deque_add@19326
                deque_add(shiro.sys.$Async.queue, {cb: cbError, params: "" + string(reg17)});
              }
              if (false) {
                throw reg17
              }
            }
            if (!failed) {
              if (cb != null) {
                try {
                  // deque_add@19326
                  deque_add(shiro.sys.$Async.queue, {cb: cb, params: reg14});
                }
                if (false) {
                  throw r
                }
              }
            }
          case 1:
            cb = msg.0;
            shiro.sys.$Async.closing = true;
            // closure : <none>@19400
            var opt = {cb: cb.<none>, params: null};
            try {
              // deque_add@19326
              deque_add(shiro.sys.$Async.queue, opt);
            }
            if (false) {
              throw null
            }
        }
      }
      // sys_sleep@486
      sys_sleep(0.01);
    }
    shiro.sys.$Async.isInit = false;
  }

  static function asyncHttp(params: other): haxe.io.Bytes {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var data = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var error = <none>(alloc_array([missing expr], 1));
    // closure : <none>@19392
    params.http.onBytes = data.<none>;
    // closure : <none>@19393
    params.http.onError = error.<none>;
    // request@19384
    params.http.request(params.post);
    if (error.length <= 0) {
    }
    if (error.array[0] != null) {
      if (error.length <= 0) {
      }
      // thrown@23
      throw thrown(error.array[0])
    }
    if (data.length <= 0) {
    }
    return data.array[0];
  }

  static function http(http: sys.Http, post: other, onBytes: Function, onError: Function) {
    post = if (post == null) {
      false;
    } else {
      post;
    };
    // closure : asyncHttp@19366
    if ((params: other) -> {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var data = <none>(alloc_array([missing expr], 1));
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var error = <none>(alloc_array([missing expr], 1));
      // closure : <none>@19392
      params.http.onBytes = data.<none>;
      // closure : <none>@19393
      params.http.onError = error.<none>;
      // request@19384
      params.http.request(params.post);
      if (error.length <= 0) {
      }
      if (error.array[0] != null) {
        if (error.length <= 0) {
        }
        // thrown@23
        throw thrown(error.array[0])
      }
      if (data.length <= 0) {
      }
      return data.array[0];
    } == null) {
    } else {
      // closure : <none>@19396
    }
    if (onBytes == null) {
    } else {
      // closure : <none>@19397
    }
    // run@19225
    run((params: other) -> {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var data = <none>(alloc_array([missing expr], 1));
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var error = <none>(alloc_array([missing expr], 1));
      // closure : <none>@19392
      params.http.onBytes = data.<none>;
      // closure : <none>@19393
      params.http.onError = error.<none>;
      // request@19384
      params.http.request(params.post);
      if (error.length <= 0) {
      }
      if (error.array[0] != null) {
        if (error.length <= 0) {
        }
        // thrown@23
        throw thrown(error.array[0])
      }
      if (data.length <= 0) {
      }
      return data.array[0];
    }.<none>, {http: http, post: post}, onBytes.<none>, onError);
  }

  static function init() {
    if (!shiro.sys.$Async.isInit) {
      // closure : threadHandler@19370
      // create@2856
      shiro.sys.$Async.thread = create(null, () -> {
        shiro.sys.$Async.thread = current();
        while (!shiro.sys.$Async.closing) {
          shiro.sys.$Async.thread.isBlocking = false;
          // readMessage@2854
          var msg = readMessage(true);
          shiro.sys.$Async.thread.isBlocking = true;
          var result = true;
          if (msg != null) {
            switch (msg.constructorIndex) {
              case 0:
                var async = msg.0;
                var params = msg.1;
                var cb = msg.2;
                var cbError = msg.3;
                var r = null;
                var failed = false;
                try {
                  r = async(params);
                }
                // caught@2493
                var e = caught(r).__exceptionMessage();
                failed = true;
                if (cbError != null) {
                  try {
                    if (reg17 == null) {
                    }
                    // string@388
                    // __add__@21
                    // deque_add@19326
                    deque_add(shiro.sys.$Async.queue, {cb: cbError, params: "" + string(reg17)});
                  }
                  if (false) {
                    throw reg17
                  }
                }
                if (!failed) {
                  if (cb != null) {
                    try {
                      // deque_add@19326
                      deque_add(shiro.sys.$Async.queue, {cb: cb, params: reg14});
                    }
                    if (false) {
                      throw r
                    }
                  }
                }
              case 1:
                cb = msg.0;
                shiro.sys.$Async.closing = true;
                // closure : <none>@19400
                var opt = {cb: cb.<none>, params: null};
                try {
                  // deque_add@19326
                  deque_add(shiro.sys.$Async.queue, opt);
                }
                if (false) {
                  throw null
                }
            }
          }
          // sys_sleep@486
          sys_sleep(0.01);
        }
        shiro.sys.$Async.isInit = false;
      }, null);
      // set_name@2850
      // closure : <none>@19399
      // add@16267
      shiro.sys.$Async.ctx = add(() -> {
        // deque_pop@19324
        var msg = deque_pop(shiro.sys.$Async.queue, false);
        if (msg != null) {
          try {
            msg.cb(msg.params);
          }
          if (false) {
            throw msg.params
          }
        }
      }, null);
      shiro.sys.$Async.ctx.isBlocking = false;
      shiro.sys.$Async.isInit = true;
    }
  }

  static function close(cb: Function, timeoutMs: other) {
    timeoutMs = if (timeoutMs == null) {
      5000;
    } else {
      timeoutMs;
    };
    if (!shiro.sys.$Async.isInit) {
      cb(true);
      return;
    }
    var delay = null;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var called = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = cb;
    // closure capture
    <construct0>().1 = called;
    // closure : <none>@19401
    // delay@2867
    delay = delay((_: other) -> {
      if (reg0.0 != null) {
        if (reg0.1.length <= 0) {
        }
        if (!reg0.1.array[0]) {
          reg0.0(false);
          if (reg0.1.length <= 0) {
            // __expand@84
            reg0.1.__expand(0);
          }
          reg0.1.array[0] = true;
        }
      }
    }, timeoutMs);
    // closure capture
    <construct0>().0 = cb;
    // closure capture
    <construct0>().1 = delay;
    // closure capture
    <construct0>().2 = called;
    // closure : <none>@19402
    // sendMessage@2851
    shiro.sys.$Async.thread.sendMessage(Close((_: other) -> {
      // stop@2829
      reg0.1.stop();
      if (reg0.0 != null) {
        if (reg0.2.length <= 0) {
        }
        if (!reg0.2.array[0]) {
          reg0.0(true);
          if (reg0.2.length <= 0) {
            // __expand@84
            reg0.2.__expand(0);
          }
          reg0.2.array[0] = true;
        }
      }
    }));
  }
}

static function <none>(d: hl.types.ArrayObj, _: haxe.io.Bytes) {
  if (d.length <= 0) {
    // __expand@84
    d.__expand(0);
  }
  d.array[0] = reg1;
}

static function <none>(e: hl.types.ArrayObj, _: Dynamic) {
  if (reg1 == null) {
  } else {
    // string@388
  }
  // __add__@21
  if (e.length <= 0) {
    // __expand@84
    e.__expand(0);
  }
  e.array[0] = "" + string(reg1);
}

static function <none>(d: hl.types.ArrayObj, _: haxe.io.Bytes) {
  if (d.length <= 0) {
    // __expand@84
    d.__expand(0);
  }
  d.array[0] = reg1;
}

static function <none>(e: hl.types.ArrayObj, _: Dynamic) {
  if (reg1 == null) {
  } else {
    // string@388
  }
  // __add__@21
  if (e.length <= 0) {
    // __expand@84
    e.__expand(0);
  }
  e.array[0] = "" + string(reg1);
}

static function <none>(_: Function, _: Dynamic): Dynamic {
  return reg0(reg1);
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(_: Function, _: Dynamic): Dynamic {
  return reg0(reg1);
}

static function <none>() {
  // deque_pop@19324
  var msg = deque_pop(shiro.sys.$Async.queue, false);
  if (msg != null) {
    try {
      msg.cb(msg.params);
    }
    if (false) {
      throw msg.params
    }
  }
}

static function <none>(_: Function, _: Dynamic) {
  // stop@2832
  shiro.sys.$Async.ctx.stop();
  shiro.sys.$Async.isInit = false;
  shiro.sys.$Async.thread = null;
  shiro.sys.$Async.closing = false;
  shiro.sys.$Async.ctx = null;
  if (_ != null) {
    _();
  }
}

static function <none>(_: other) {
  if (reg0.0 != null) {
    if (reg0.1.length <= 0) {
    }
    if (!reg0.1.array[0]) {
      reg0.0(false);
      if (reg0.1.length <= 0) {
        // __expand@84
        reg0.1.__expand(0);
      }
      reg0.1.array[0] = true;
    }
  }
}

static function <none>(_: other) {
  // stop@2829
  reg0.1.stop();
  if (reg0.0 != null) {
    if (reg0.2.length <= 0) {
    }
    if (!reg0.2.array[0]) {
      reg0.0(true);
      if (reg0.2.length <= 0) {
        // __expand@84
        reg0.2.__expand(0);
      }
      reg0.2.array[0] = true;
    }
  }
}

