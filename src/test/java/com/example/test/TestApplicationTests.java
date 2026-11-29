package com.example.test;

import com.example.test.controller.HelloController;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class mTestApplicationTests {

	@Test
	void helloEndpointReturnsHelloView() {
		assertEquals("hello", new HelloController().sayHello());
	}
}
