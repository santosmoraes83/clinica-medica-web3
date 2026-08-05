package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexao {
    
    // Configurações do seu banco de dados MySQL local
    private static final String URL = "jdbc:mysql://localhost:3306/clinica_medica_db?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root"; // Altere se o seu usuário do MySQL for diferente
    private static final String PASSWORD = ""; // Coloque a sua senha do MySQL aqui se definiu uma

    // Método para abrir e retornar a conexão com o banco
    public static Connection getConexao() {
        try {
            // Carrega o driver do MySQL na memória
            Class.forName("com.mysql.cj.jdbc.Driver");
            // Retorna a conexão estabelecida
            return DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException e) {
            System.out.println("Driver do MySQL não encontrado! Erro: " + e.getMessage());
            return null;
        } catch (SQLException e) {
            System.out.println("Erro ao conectar com o banco de dados! Erro: " + e.getMessage());
            return null;
        }
    }
}