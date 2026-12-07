package br.com.receitasdavovo.laranjose;

import java.net.URI;
import java.net.URISyntaxException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import org.springframework.context.ApplicationContextInitializer;
import org.springframework.context.ConfigurableApplicationContext;
import org.springframework.core.env.ConfigurableEnvironment;
import org.springframework.core.env.Profiles;

/**
 * Inicializacao SOMENTE para o perfil postgres-local.
 * PostgreSQL (servidor) precisa estar rodando. Cria apenas o banco da URL
 * caso nao exista, antes de o Spring tentar inicializar o DataSource/JPA.
 * Nao apaga nem recria bancos existentes.
 */
public final class PostgresLocalDatabaseInitializer
        implements ApplicationContextInitializer<ConfigurableApplicationContext> {

    @Override
    public void initialize(ConfigurableApplicationContext contexto) {
        ConfigurableEnvironment ambiente = contexto.getEnvironment();
        if (!ambiente.acceptsProfiles(Profiles.of("postgres-local"))) {
            return;
        }

        String url = ambiente.getRequiredProperty("spring.datasource.url");
        String usuario = ambiente.getRequiredProperty("spring.datasource.username");
        String senha = ambiente.getProperty("spring.datasource.password", "");
        String bancoAdmin = ambiente.getProperty("app.postgres.admin-database", "postgres");

        URI uri = lerUrlPostgres(url);
        String bancoDestino = uri.getPath().substring(1);
        validarIdentificador(bancoAdmin);
        if (bancoDestino.equals(bancoAdmin)) {
            System.out.println("[Code First] O banco destino ja e o banco administrativo: " + bancoDestino);
            return;
        }

        String urlAdmin;
        try {
            URI admin = new URI(uri.getScheme(), uri.getUserInfo(),
                    uri.getHost(), uri.getPort(), "/" + bancoAdmin,
                    uri.getQuery(), uri.getFragment());
            urlAdmin = "jdbc:" + admin;
        } catch (URISyntaxException e) {
            throw new IllegalArgumentException("URL do PostgreSQL invalida: " + url, e);
        }

        try (Connection conexao = DriverManager.getConnection(urlAdmin, usuario, senha)) {
            boolean existe;
            try (PreparedStatement consulta = conexao.prepareStatement(
                    "SELECT 1 FROM pg_database WHERE datname = ?")) {
                consulta.setString(1, bancoDestino);
                try (ResultSet resultado = consulta.executeQuery()) {
                    existe = resultado.next();
                }
            }

            if (existe) {
                System.out.println("[Code First] Banco encontrado: " + bancoDestino);
                return;
            }

            try (Statement comando = conexao.createStatement()) {
                comando.execute("CREATE DATABASE \"" + bancoDestino + "\"");
                System.out.println("[Code First] Banco criado automaticamente: " + bancoDestino);
            } catch (SQLException e) {
                // Outro processo pode ter criado o banco entre a consulta e o CREATE.
                if (!"42P04".equals(e.getSQLState())) {
                    throw e;
                }
                System.out.println("[Code First] Banco criado por outro processo: " + bancoDestino);
            }

        } catch (SQLException e) {
            throw new IllegalStateException(
                    "Nao foi possivel acessar o PostgreSQL para criar/verificar o banco '"
                    + bancoDestino + "'. Confira se o servico esta ligado, a porta, "
                    + "a senha do usuario e a permissao CREATEDB. Detalhes: " + e.getMessage(), e);
        }
    }

    private static URI lerUrlPostgres(String jdbcUrl) {
        if (!jdbcUrl.startsWith("jdbc:postgresql://")) {
            throw new IllegalArgumentException(
                    "O perfil postgres-local exige URL jdbc:postgresql://host:porta/banco");
        }
        URI uri = URI.create(jdbcUrl.substring("jdbc:".length()));
        if (uri.getHost() == null || uri.getPath() == null
                || !uri.getPath().matches("/[A-Za-z_][A-Za-z0-9_]{0,62}")) {
            throw new IllegalArgumentException(
                    "URL do PostgreSQL sem host ou nome de banco valido: " + jdbcUrl);
        }
        return uri;
    }

    private static void validarIdentificador(String nome) {
        if (!nome.matches("[A-Za-z_][A-Za-z0-9_]{0,62}")) {
            throw new IllegalArgumentException("Nome do banco administrativo invalido.");
        }
    }
}
