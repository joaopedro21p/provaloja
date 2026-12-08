package com.example.prova.controller;

import com.example.prova.dao.ProdutoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/produtos")
public class ProdutosServlet extends HttpServlet {

    private final ProdutoDAO dao = new ProdutoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("produtos", dao.buscar(request.getParameter("busca")));
        request.getRequestDispatcher("/WEB-INF/views/produtos.jsp").forward(request, response);
    }
}