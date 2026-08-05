package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Paciente;

public class PacienteDAO {

    // 1. Cadastrar Paciente (INSERT)
    public boolean cadastrar(Paciente p) {
        String sql = "INSERT INTO paciente (nome, cpf, data_de_nascimento, telefone, email) VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = Conexao.getConexao();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, p.getNome());
            stmt.setString(2, p.getCpf());
            stmt.setString(3, p.getDataNascimento());
            stmt.setString(4, p.getTelefone());
            stmt.setString(5, p.getEmail());

            stmt.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Erro ao cadastrar paciente: " + e.getMessage());
            return false;
        }
    }

    // 2. Listar Todos os Pacientes (SELECT)
    public List<Paciente> listar() {
        List<Paciente> lista = new ArrayList<>();
        String sql = "SELECT * FROM paciente ORDER BY nome ASC";

        try (Connection conn = Conexao.getConexao();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                Paciente p = new Paciente();
                p.setIdPaciente(rs.getInt("id_paciente"));
                p.setNome(rs.getString("nome"));
                p.setCpf(rs.getString("cpf"));
                p.setDataNascimento(rs.getString("data_de_nascimento"));
                p.setTelefone(rs.getString("telefone"));
                p.setEmail(rs.getString("email"));

                lista.add(p);
            }

        } catch (SQLException e) {
            System.out.println("Erro ao listar pacientes: " + e.getMessage());
        }

        return lista;
    }

    // 3. Excluir Paciente pelo ID (DELETE)
    public boolean excluir(int id) {
        String sql = "DELETE FROM paciente WHERE id_paciente = ?";

        try (Connection conn = Conexao.getConexao();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            stmt.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Erro ao excluir paciente: " + e.getMessage());
            return false;
        }
    }
    
    // 4. Buscar Paciente por ID (Para carregar na tela de edição)
    public Paciente buscarPorId(int id) {
        String sql = "SELECT * FROM paciente WHERE id_paciente = ?";
        Paciente p = null;

        try (Connection conn = Conexao.getConexao();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    p = new Paciente();
                    p.setIdPaciente(rs.getInt("id_paciente"));
                    p.setNome(rs.getString("nome"));
                    p.setCpf(rs.getString("cpf"));
                    p.setDataNascimento(rs.getString("data_de_nascimento"));
                    p.setTelefone(rs.getString("telefone"));
                    p.setEmail(rs.getString("email"));
                }
            }

        } catch (SQLException e) {
            System.out.println("Erro ao buscar paciente por ID: " + e.getMessage());
        }

        return p;
    }

    // 5. Atualizar Paciente (UPDATE)
    public boolean atualizar(Paciente p) {
        String sql = "UPDATE paciente SET nome = ?, cpf = ?, data_de_nascimento = ?, telefone = ?, email = ? WHERE id_paciente = ?";

        try (Connection conn = Conexao.getConexao();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, p.getNome());
            stmt.setString(2, p.getCpf());
            stmt.setString(3, p.getDataNascimento());
            stmt.setString(4, p.getTelefone());
            stmt.setString(5, p.getEmail());
            stmt.setInt(6, p.getIdPaciente());

            stmt.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Erro ao atualizar paciente: " + e.getMessage());
            return false;
        }
    }
}