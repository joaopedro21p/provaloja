package com.example.prova.listener;

import com.example.prova.util.ConnectionFactory;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

import java.sql.Connection;
import java.util.Date;
import java.util.concurrent.atomic.AtomicInteger;

@WebListener
public class AplicacaoListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent evento) {
        ServletContext ctx = evento.getServletContext();

        ctx.setAttribute("inicioAplicacao", new Date());
        if (ctx.getAttribute("sessoesAtivas") == null) {
            ctx.setAttribute("sessoesAtivas", new AtomicInteger(0));
        }

        try (Connection con = ConnectionFactory.getConnection()) {
            ctx.log("Conexão com o PostgreSQL OK: " + con.getMetaData().getURL());
        } catch (Exception e) {
            ctx.log("FALHA ao conectar no PostgreSQL durante a inicialização", e);
        }
    }
}
