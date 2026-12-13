# Chapter 5: Basic OOP

Classes, handles and objects, constructors, methods, and what happens when you copy a handle.

---

## bustxn_tb.sv: get/put vs public access

**What it shows:** a `BusTxn` class with a 4-bit `id` and a 16-bit `addr`, set two ways:
directly (`t.id = 3;`) and through methods (`t.put_id(9)`, `t.get_id()`).

**Key idea:** a get method's return type must match the property. With no return type,
a function returns only 1 bit, so `get_id()` would silently return 1 instead of 9.

**Expected output**
```
addr = 1000, id = 3
id = 9
```

---

## memreq_tb.sv: handle copy

**What it shows:** a `MemReq` class built with pass-by-name arguments, changed with public
access and get/put, then shared between two handles.

**Key idea:** `u = m;` copies the *handle* (the arrow), not the object. Both now point to one
object, so changing `len` through `u` is seen through `m`. `u = new();` would build a second,
separate object instead.

**Expected output**
```
addr = a000, len = 4, rw = 1
addr = a000, len = 4, rw = 0
len = 16
len = 20
```

---

## wait_and_show.sv: a task inside a class

**What it shows:** a `wait_and_show` task that waits 10 time units and then calls `display()`.

**Key idea:** as the name says, it waits and then shows. A task can have time inside it,
which a function can't: the time printed before and after the call differs by 10 units.
That's why a driver, which waits for clock edges, needs tasks.

**Expected output**
```
before : 0
addr = 0, len = 0, rw = 0
after : 10
```

---

## exercises/: Chapter 5 end-of-chapter exercises (5.20)

### ex1_4_memtrans.sv: constructor, pass by name, changing a field, deallocation

**What it shows:** a MemTrans class whose constructor takes `data_in` and `address` as
arguments, each defaulting to 0. Two objects are built with arguments passed by name,
one field is changed after construction, and the second object is freed.

**Key idea:** `new(.b(2))` gives only the argument named `b`; the other takes its default.
Once an object exists, a field is changed through its handle (`t.address = 4'hF`), not with
another `new()`. Setting the handle to `null` leaves the object unreachable, so it is freed.

**Expected output**
```
Data_in = 0, address = 2
Data_in = 3, address = 4
Data_in = 0, address = 15
Data_in = 3, address = 4
```

### ex5_6_static.sv: static variable and static method

**What it shows:** a static `last_address` that the constructor updates, and a static
method `print_last_address` called through the class name.

**Key idea:** a static variable has one copy for the whole class, so the last object built
decides its value. `last_address = address;` is a one-time copy inside the constructor, so
changing `t.address` later does not change it. A static method has no object, so it can
use only static members.

**Expected output**
```
last_address = 4
last_address = 4
```

### ex7_print_utilities.sv: using an inner helper object

**What it shows:** MemTrans contains a handle `print` to a PrintUtilities object, builds it
in its constructor, and calls its `print_4` / `print_8` methods from `print_all`.

**Key idea:** methods are called through a handle to the object that owns them
(`print.print_8(...)`). Each field goes to the method whose width matches it.

**Expected output** (the spaces before the time depend on the simulator)
```
                   0: address = a
                   0: data_in = 10
```

### ex8_generator.sv: array of handles filled by a generator task

**What it shows:** an array of 5 Transaction handles passed to a `generator` task, which
builds an object for each handle with `foreach` and passes each to `transmit`.

**Key idea:** the array is passed by `ref`, so the `new()` calls inside the task set the
caller's own handles, not copies. `foreach` visits each slot with `i` = 0 to 4.

**Expected output**
```
addr = 0
addr = 1
addr = 2
addr = 3
addr = 4
```

### ex9_deep_copy.sv: deep copy with an inner object

**What it shows:** a `copy()` function for MemTrans, which contains a Statistics object.

**Key idea:** a deep copy builds a new object, copies the plain fields, and asks the inner
object to copy itself (`copy.stats = stats.copy()`), so the copy gets its own Statistics.
Changing the copy does not affect the original.

**Expected output**
```
data_in of m1 = 3, data_in of m2 = 9
m1 and m2 have separate Statistics objects
```
