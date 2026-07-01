---
name: ceph-unit-testing
description: Create and run unit tests for Ceph components using gtest framework
---

# Ceph Unit Testing

This skill guides creating, running, and debugging unit tests for Ceph using the Google Test (gtest) framework.

## When to Use

- Adding new functionality to Ceph
- Fixing bugs (write test first)
- Refactoring code
- Improving test coverage
- Debugging test failures

## Ceph Testing Framework

Ceph uses Google Test (gtest) for unit tests. Tests are located in:
- `src/test/` - Main test directory
- Component-specific: `src/osd/test/`, `src/mon/test/`, etc.

## Creating a New Unit Test

### 1. Test File Structure

```cpp
// src/test/test_mycomponent.cc
#include "gtest/gtest.h"
#include "mycomponent/MyClass.h"

// Test fixture for shared setup/teardown
class MyComponentTest : public ::testing::Test {
protected:
  void SetUp() override {
    // Setup code before each test
  }

  void TearDown() override {
    // Cleanup code after each test
  }

  // Shared test data
  MyClass* obj;
};

// Basic test
TEST(MyComponentTest, BasicFunctionality) {
  MyClass obj;
  EXPECT_EQ(obj.getValue(), 0);
  obj.setValue(42);
  EXPECT_EQ(obj.getValue(), 42);
}

// Test with fixture
TEST_F(MyComponentTest, AdvancedFunctionality) {
  obj->doSomething();
  EXPECT_TRUE(obj->isValid());
}

// Parameterized test
class MyParameterizedTest : public ::testing::TestWithParam<int> {
};

TEST_P(MyParameterizedTest, WorksWithDifferentValues) {
  int value = GetParam();
  MyClass obj(value);
  EXPECT_GT(obj.getValue(), 0);
}

INSTANTIATE_TEST_SUITE_P(
  ValueRange,
  MyParameterizedTest,
  ::testing::Values(1, 5, 10, 100)
);
```

### 2. Add Test to CMakeLists.txt

```cmake
# In src/test/CMakeLists.txt or component-specific CMakeLists.txt

add_executable(unittest_mycomponent
  test_mycomponent.cc
  )

target_link_libraries(unittest_mycomponent
  mycomponent_lib
  global
  ${UNITTEST_LIBS}
  )

add_ceph_unittest(unittest_mycomponent)
```

## Running Tests

### Build and Run All Tests

```bash
cd build
ninja
ctest -j$(nproc)
```

### Run Specific Test

```bash
# Run single test executable
./bin/unittest_mycomponent

# Run with gtest filter
./bin/unittest_mycomponent --gtest_filter="MyComponentTest.*"

# Run specific test case
./bin/unittest_mycomponent --gtest_filter="MyComponentTest.BasicFunctionality"

# Run with verbose output
./bin/unittest_mycomponent --gtest_verbose

# Repeat test multiple times
./bin/unittest_mycomponent --gtest_repeat=100
```

### Run Tests with CTest

```bash
# Run all tests
ctest

# Run tests matching pattern
ctest -R unittest_mycomponent

# Run with verbose output
ctest -V -R unittest_mycomponent

# Run failed tests only
ctest --rerun-failed

# Run tests in parallel
ctest -j8
```

## Common Test Patterns

### Testing OSD Components

```cpp
#include "osd/OSD.h"
#include "test/osd/TestOpStat.h"

TEST(OSDTest, PGCreation) {
  // Setup mock cluster
  TestCluster cluster;
  
  // Create PG
  spg_t pgid(pg_t(1, 0), shard_id_t::NO_SHARD);
  PG *pg = cluster.create_pg(pgid);
  
  ASSERT_NE(pg, nullptr);
  EXPECT_EQ(pg->get_pgid(), pgid);
  
  // Cleanup
  cluster.shutdown();
}
```

### Testing BlueStore

```cpp
#include "os/bluestore/BlueStore.h"

TEST(BlueStoreTest, BasicWrite) {
  // Create temporary directory
  string dir = "test_bluestore_temp";
  ::mkdir(dir.c_str(), 0755);
  
  // Initialize BlueStore
  BlueStore store(g_ceph_context, dir);
  ASSERT_EQ(store.mkfs(), 0);
  ASSERT_EQ(store.mount(), 0);
  
  // Perform write
  coll_t cid("test_collection");
  ghobject_t oid(hobject_t("test_object", "", CEPH_NOSNAP, 0, 0, ""));
  
  ObjectStore::Transaction t;
  t.create_collection(cid, 0);
  t.touch(cid, oid);
  
  bufferlist bl;
  bl.append("test data");
  t.write(cid, oid, 0, bl.length(), bl);
  
  ASSERT_EQ(store.queue_transaction(nullptr, std::move(t)), 0);
  
  // Verify write
  bufferlist result;
  ASSERT_EQ(store.read(cid, oid, 0, bl.length(), result), (int)bl.length());
  EXPECT_TRUE(bl.contents_equal(result));
  
  // Cleanup
  store.umount();
  ::rmdir(dir.c_str());
}
```

### Testing RADOS Operations

```cpp
#include "test/librados/test.h"

TEST(LibRadosTest, BasicIO) {
  Rados cluster;
  ASSERT_EQ(cluster.init("admin"), 0);
  ASSERT_EQ(cluster.conf_read_file(nullptr), 0);
  ASSERT_EQ(cluster.connect(), 0);
  
  // Create pool
  string pool_name = "test_pool";
  ASSERT_EQ(cluster.pool_create(pool_name.c_str()), 0);
  
  // Open IO context
  IoCtx ioctx;
  ASSERT_EQ(cluster.ioctx_create(pool_name.c_str(), ioctx), 0);
  
  // Write object
  bufferlist bl;
  bl.append("test data");
  ASSERT_EQ(ioctx.write_full("test_object", bl), 0);
  
  // Read object
  bufferlist result;
  ASSERT_EQ(ioctx.read("test_object", result, bl.length(), 0), (int)bl.length());
  EXPECT_TRUE(bl.contents_equal(result));
  
  // Cleanup
  ioctx.close();
  cluster.pool_delete(pool_name.c_str());
  cluster.shutdown();
}
```

## Assertions and Expectations

### Basic Assertions

```cpp
// Fatal assertions (stop test on failure)
ASSERT_TRUE(condition);
ASSERT_FALSE(condition);
ASSERT_EQ(expected, actual);
ASSERT_NE(val1, val2);
ASSERT_LT(val1, val2);  // Less than
ASSERT_LE(val1, val2);  // Less or equal
ASSERT_GT(val1, val2);  // Greater than
ASSERT_GE(val1, val2);  // Greater or equal

// Non-fatal expectations (continue test on failure)
EXPECT_TRUE(condition);
EXPECT_FALSE(condition);
EXPECT_EQ(expected, actual);
EXPECT_NE(val1, val2);
```

### String Assertions

```cpp
EXPECT_STREQ("expected", actual_cstr);
EXPECT_STRNE("not_this", actual_cstr);
EXPECT_STRCASEEQ("Expected", actual_cstr);  // Case insensitive
```

### Floating Point Assertions

```cpp
EXPECT_FLOAT_EQ(expected, actual);
EXPECT_DOUBLE_EQ(expected, actual);
EXPECT_NEAR(val1, val2, abs_error);
```

### Exception Assertions

```cpp
EXPECT_THROW(statement, exception_type);
EXPECT_NO_THROW(statement);
EXPECT_ANY_THROW(statement);
```

## Mocking and Test Doubles

### Using Mock Objects

```cpp
#include "gmock/gmock.h"

class MockObjectStore : public ObjectStore {
public:
  MOCK_METHOD(int, read, (const coll_t&, const ghobject_t&, 
                          uint64_t, size_t, bufferlist&), (override));
  MOCK_METHOD(int, write, (const coll_t&, const ghobject_t&,
                           uint64_t, size_t, const bufferlist&), (override));
};

TEST(MyTest, UseMockStore) {
  MockObjectStore store;
  
  // Set expectations
  EXPECT_CALL(store, read(_, _, _, _, _))
    .Times(1)
    .WillOnce(::testing::Return(0));
  
  // Use mock
  bufferlist bl;
  int ret = store.read(coll_t(), ghobject_t(), 0, 100, bl);
  EXPECT_EQ(ret, 0);
}
```

## Debugging Test Failures

### Run with GDB

```bash
gdb --args ./bin/unittest_mycomponent --gtest_filter="FailingTest"
(gdb) run
(gdb) bt
(gdb) print variable
```

### Add Debug Output

```cpp
TEST(MyTest, DebugExample) {
  int value = compute_value();
  
  // Print debug info
  std::cout << "Computed value: " << value << std::endl;
  
  // Use gtest's output
  SCOPED_TRACE("At checkpoint 1");
  
  EXPECT_EQ(value, 42);
}
```

### Run with Valgrind

```bash
valgrind --leak-check=full ./bin/unittest_mycomponent
```

### Run with AddressSanitizer

```bash
# Build with ASAN
cmake -DWITH_ASAN=ON ..
ninja

# Run test
./bin/unittest_mycomponent
```

## Test Organization Best Practices

### 1. One Test, One Concept

```cpp
// Good: Tests one specific behavior
TEST(MyClass, IncrementIncreasesValueByOne) {
  MyClass obj(0);
  obj.increment();
  EXPECT_EQ(obj.getValue(), 1);
}

// Bad: Tests multiple unrelated things
TEST(MyClass, EverythingTest) {
  MyClass obj(0);
  obj.increment();
  EXPECT_EQ(obj.getValue(), 1);
  obj.decrement();
  EXPECT_EQ(obj.getValue(), 0);
  obj.reset();
  EXPECT_EQ(obj.getValue(), 0);
}
```

### 2. Use Descriptive Names

```cpp
// Good
TEST(BlueStore, WriteThenReadReturnsCorrectData)
TEST(PG, RecoveryCompletesAfterOSDRestart)

// Bad
TEST(BlueStore, Test1)
TEST(PG, TestRecovery)
```

### 3. Arrange-Act-Assert Pattern

```cpp
TEST(MyClass, ExampleTest) {
  // Arrange: Set up test data
  MyClass obj(initial_value);
  int expected = 42;
  
  // Act: Perform the operation
  obj.setValue(expected);
  
  // Assert: Verify the result
  EXPECT_EQ(obj.getValue(), expected);
}
```

## Common Ceph Test Utilities

### Creating Test Clusters

```cpp
#include "test/osd/TestCluster.h"

TestCluster cluster(3);  // 3 OSDs
cluster.start();
// ... perform tests ...
cluster.shutdown();
```

### Temporary Directories

```cpp
#include "common/ceph_context.h"

string temp_dir = g_ceph_context->_conf->data_dir + "/test_temp";
::mkdir(temp_dir.c_str(), 0755);
// ... use temp_dir ...
::rmdir(temp_dir.c_str());
```

### Buffer List Operations

```cpp
bufferlist bl;
bl.append("test data");
EXPECT_EQ(bl.length(), 9);

bufferlist bl2;
bl2.claim(bl);  // Move data
EXPECT_EQ(bl.length(), 0);
EXPECT_EQ(bl2.length(), 9);
```

## Test Coverage

### Generate Coverage Report

```bash
# Build with coverage
cmake -DWITH_COVERAGE=ON ..
ninja

# Run tests
ctest

# Generate report
lcov --capture --directory . --output-file coverage.info
genhtml coverage.info --output-directory coverage_html
```

### View Coverage

```bash
firefox coverage_html/index.html
```

## Tips

- Write tests before fixing bugs (TDD)
- Keep tests fast and independent
- Use fixtures for common setup
- Mock external dependencies
- Test edge cases and error conditions
- Run tests frequently during development
- Fix failing tests immediately
- Aim for high coverage but focus on critical paths
- Use parameterized tests for similar test cases
- Document complex test scenarios