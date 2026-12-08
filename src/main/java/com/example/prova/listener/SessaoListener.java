package com.example.prova.listener;

import jakarta.servlet.ServletContext;
import jakarta.servlet.annotation.WebListener;
import jakarta.servlet.http.HttpSessionEvent;
import jakarta.servlet.http.HttpSessionListener;

import java.util.concurrent.atomic.AtomicInteger;

@WebListener
public class SessaoListener implements HttpSessionListener {

    private static final String ATRIBUTO = "sessoesAtivas";
    private static final Object LOCK = new Object();

    @Override
    public void sessionCreated(HttpSessionEvent evento) {
        contador(evento.getSession().getServletContext()).incrementAndGet();
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent evento) {
        contador(evento.getSession().getServletContext()).updateAndGet(v -> Math.max(0, v - 1));
    }

    private AtomicInteger contador(ServletContext ctx) {
        synchronized (LOCK) {
            AtomicInteger c = (AtomicInteger) ctx.getAttribute(ATRIBUTO);
            if (c == null) {
                c = new AtomicInteger(0);
                ctx.setAttribute(ATRIBUTO, c);
            }
            return c;
        }
    }
}
