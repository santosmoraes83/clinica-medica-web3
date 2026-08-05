package model;

public class Medico {
    private int idMedico;
    private String nome;
    private String crm;
    private String especialidade;
    private String telefone;

    public Medico() {}

    public Medico(int idMedico, String nome, String crm, String specialty, String telefone) {
        this.idMedico = idMedico;
        this.nome = nome;
        this.crm = crm;
        this.especialidade = specialty;
        this.telefone = telefone;
    }

    // Getters e Setters
    public int getIdMedico() { return idMedico; }
    public void setIdMedico(int idMedico) { this.idMedico = idMedico; }
    public String getNome() { return nome; }
    public void setNome(String nome) { this.nome = nome; }
    public String getCrm() { return crm; }
    public void setCrm(String crm) { this.crm = crm; }
    public String getEspecialidade() { return especialidade; }
    public void setEspecialidade(String especialidade) { this.especialidade = especialidade; }
    public String getTelefone() { return telefone; }
    public void setTelefone(String telefone) { this.telefone = telefone; }
}