package com.fleetdata.wrapper;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;

import jakarta.servlet.http.HttpServletRequest;
import java.lang.reflect.Proxy;
import java.util.Map;
import org.junit.jupiter.api.Test;

class ParameterRequestWrapperTest {

    /** Minimaler Request-Stub: beantwortet nur getParameter aus der Map. */
    private static HttpServletRequest requestWith(Map<String, String> params) {
        return (HttpServletRequest) Proxy.newProxyInstance(
                HttpServletRequest.class.getClassLoader(),
                new Class<?>[]{HttpServletRequest.class},
                (proxy, method, args) -> "getParameter".equals(method.getName())
                        ? params.get((String) args[0])
                        : null);
    }

    @Test
    void customParameterIsVisible() {
        ParameterRequestWrapper wrapper = new ParameterRequestWrapper(requestWith(Map.of()));
        wrapper.addParameter("customParam", "value");
        assertEquals("value", wrapper.getParameter("customParam"));
    }

    @Test
    void customParameterOverridesOriginal() {
        ParameterRequestWrapper wrapper = new ParameterRequestWrapper(requestWith(Map.of("customParam", "original")));
        wrapper.addParameter("customParam", "value");
        assertEquals("value", wrapper.getParameter("customParam"));
    }

    @Test
    void otherParametersComeFromOriginalRequest() {
        ParameterRequestWrapper wrapper = new ParameterRequestWrapper(requestWith(Map.of("name", "Nova")));
        wrapper.addParameter("customParam", "value");
        assertEquals("Nova", wrapper.getParameter("name"));
        assertNull(wrapper.getParameter("missing"));
    }
}
