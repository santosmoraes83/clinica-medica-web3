package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Consulta;

public class ConsultaDAO {

    // 1. Cadastrar Consulta (INSERT)
    public boolean cadastrar(Consulta c) {
        String sql = "INSERT INTO consulta (id_paciente, id_medico, data_consulta, hora_consulta) VALUES (?, ?, ?, ?)";

        try (Connection conn = Conexao.getConexao();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, c.getIdPaciente());
            stmt.setInt(2, c.getIdMedico());
            stmt.setString(3, c.getDataConsulta());
            stmt.setString(4, c.getHoraConsulta());

            stmt.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Erro ao agendar consulta: " + e.getMessage());
            return false;
        }
    }

    // 2. Listar Consultas com JOIN para pegar nomes de Paciente e Médico
    public List<Consulta> listar() {
        List<Consulta> lista = new ArrayList<>();
        String sql = "SELECT c.*, p.nome AS nome_paciente, m.nome AS nome_medico " +
                     "FROM consulta c " +
                     "INNER JOIN paciente p ON c.id_paciente = p.id_paciente " +
                     "INNER JOIN medico m ON c.id_medico = m.id_medico " +
                     "ORDER BY c.data_consulta DESC, c.hora_consulta DESC";

        try (Connection conn = Conexao.getConexao();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                Consulta c = new Consulta();
                c.setIdConsulta(rs.getInt("id_consulta"));
                c.setIdPaciente(rs.getInt("id_paciente"));
                c.setIdMedico(rs.getInt("id_medico"));
                c.setDataConsulta(rs.getString("data_consulta"));
                c.setHoraConsulta(rs.getString("hora_consulta"));
                
                // Nomes retornados do JOIN
                c.setNomePaciente(rs.getString("nome_paciente"));
                c.setNomeMedico(rs.getString("nome_medico"));

                lista.add(c);
            }

        } catch (SQLException e) {
            System.out.println("Erro ao listar consultas: " + e.getMessage());
        }

        return lista;
    }

    // 3. Buscar Consulta por ID (Para Edição)
    public Consulta buscarPorId(int id) {
        String sql = "SELECT * FROM consulta WHERE id_consulta = ?";
        Consulta c = null;

        try (Connection conn = Conexao.getConexao();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    c = new Consulta();
                    c.setIdConsulta(rs.getInt("id_consulta"));
                    c.setIdPaciente(rs.getInt("id_paciente"));
                    c.setIdMedico(rs.getInt("id_medico"));
                    c.setDataConsulta(rs.getString("data_consulta"));
                    c.setHoraConsulta(rs.getString("hora_consulta"));
                }
            }

        } catch (SQLException e) {
            System.out.println("Erro ao buscar consulta por ID: " + e.getMessage());
        }

        return c;
    }

    // 4. Atualizar Consulta (UPDATE)
    public boolean atualizar(Consulta c) {
        String sql = "UPDATE consulta SET id_paciente = ?, id_medico = ?, data_consulta = ?, hora_consulta = ? WHERE id_consulta = ?";

        try (Connection conn = Conexao.getConexao();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, c.getIdPaciente());
            stmt.setInt(2, c.getIdMedico());
            stmt.setString(3, c.getDataConsulta());
            stmt.setString(4, c.getHoraConsulta());
            stmt.setInt(5, c.getIdConsulta());

            stmt.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Erro ao atualizar consulta: " + e.getMessage());
            return false;
        }
    }

    // 5. Excluir/Cancelar Consulta (DELETE)
    public boolean excluir(int id) {
        String sql = "DELETE FROM consulta WHERE id_consulta = ?";

        try (Connection conn = Conexao.getConexao();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            stmt.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Erro ao excluir consulta: " + e.getMessage());
            return false;
        }
    }
}