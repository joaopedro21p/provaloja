package com.example.prova.controller;

import com.example.prova.model.Usuario;
import com.example.prova.dao.UsuarioDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.Optional;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final String VIEW_LOGIN = "/WEB-INF/views/login.jsp";

    private final UsuarioDAO dao = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher(VIEW_LOGIN).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String senha = request.getParameter("senha");

        Optional<Usuario> usuario = (email == null || senha == null)
                ? Optional.empty()
                : dao.autenticar(email.trim(), senha);

        if (usuario.isEmpty()) {
            request.setAttribute("erro", "E-mail ou senha inválida.");
            request.getRequestDispatcher(VIEW_LOGIN).forward(request, response);
            return;
        }

        HttpSession session = request.getSession();
        request.changeSessionId();
        session.setAttribute("usuarioLogado", usuario.get());

        response.sendRedirect(request.getContextPath() + "/");
    }
}