package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Medico;

public class MedicoDAO {

    // 1. Cadastrar Médico (INSERT)
    public boolean cadastrar(Medico m) {
        String sql = "INSERT INTO medico (nome, crm, especialidade, telefone) VALUES (?, ?, ?, ?)";

        try (Connection conn = Conexao.getConexao();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, m.getNome());
            stmt.setString(2, m.getCrm());
            stmt.setString(3, m.getEspecialidade());
            stmt.setString(4, m.getTelefone());

            stmt.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Erro ao cadastrar médico: " + e.getMessage());
            return false;
        }
    }

    // 2. Listar Todos os Médicos (SELECT)
    public List<Medico> listar() {
        List<Medico> lista = new ArrayList<>();
        String sql = "SELECT * FROM medico ORDER BY nome ASC";

        try (Connection conn = Conexao.getConexao();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                Medico m = new Medico();
                m.setIdMedico(rs.getInt("id_medico"));
                m.setNome(rs.getString("nome"));
                m.setCrm(rs.getString("crm"));
                m.setEspecialidade(rs.getString("especialidade"));
                m.setTelefone(rs.getString("telefone"));

                lista.add(m);
            }

        } catch (SQLException e) {
            System.out.println("Erro ao listar médicos: " + e.getMessage());
        }

        return lista;
    }

    // 3. Buscar Médico por ID (Para Edição)
    public Medico buscarPorId(int id) {
        String sql = "SELECT * FROM medico WHERE id_medico = ?";
        Medico m = null;

        try (Connection conn = Conexao.getConexao();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    m = new Medico();
                    m.setIdMedico(rs.getInt("id_medico"));
                    m.setNome(rs.getString("nome"));
                    m.setCrm(rs.getString("crm"));
                    m.setEspecialidade(rs.getString("especialidade"));
                    m.setTelefone(rs.getString("telefone"));
                }
            }

        } catch (SQLException e) {
            System.out.println("Erro ao buscar médico por ID: " + e.getMessage());
        }

        return m;
    }

    // 4. Atualizar Médico (UPDATE)
    public boolean atualizar(Medico m) {
        String sql = "UPDATE medico SET nome = ?, crm = ?, especialidade = ?, telefone = ? WHERE id_medico = ?";

        try (Connection conn = Conexao.getConexao();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, m.getNome());
            stmt.setString(2, m.getCrm());
            stmt.setString(3, m.getEspecialidade());
            stmt.setString(4, m.getTelefone());
            stmt.setInt(5, m.getIdMedico());

            stmt.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Erro ao atualizar médico: " + e.getMessage());
            return false;
        }
    }

    // 5. Excluir Médico pelo ID (DELETE)
    public boolean excluir(int id) {
        String sql = "DELETE FROM medico WHERE id_medico = ?";

        try (Connection conn = Conexao.getConexao();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            stmt.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Erro ao excluir médico: " + e.getMessage());
            return false;
        }
    }
}