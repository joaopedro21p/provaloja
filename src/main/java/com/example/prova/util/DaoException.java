package com.example.prova.util;

public class DaoException extends RuntimeException {
    public DaoException(String mensagem, Throwable causa) {
        super(mensagem, causa);
    }
}
