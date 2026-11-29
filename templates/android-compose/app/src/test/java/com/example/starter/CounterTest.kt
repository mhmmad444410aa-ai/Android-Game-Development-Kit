package com.example.starter
import org.junit.Test
import org.junit.Assert.assertEquals
class CounterTest {
    @Test fun increment() { assertEquals(1, nextCount(0)) }
    @Test fun noOverflow() { assertEquals(Int.MAX_VALUE, nextCount(Int.MAX_VALUE)) }
}
