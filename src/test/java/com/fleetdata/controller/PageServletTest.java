package com.fleetdata.controller;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class PageServletTest {

    @Test
    void knownLayoutsAreUsed() {
        for (String layout : new String[]{"main", "sidebar", "fullwidth", "admin"}) {
            assertEquals(layout, PageServlet.resolveLayout(layout));
        }
    }

    @Test
    void missingLayoutFallsBackToMain() {
        assertEquals("main", PageServlet.resolveLayout(null));
    }

    @Test
    void unknownOrPathLayoutFallsBackToMain() {
        assertEquals("main", PageServlet.resolveLayout("../../index"));
        assertEquals("main", PageServlet.resolveLayout("MAIN"));
        assertEquals("main", PageServlet.resolveLayout(""));
    }
}
