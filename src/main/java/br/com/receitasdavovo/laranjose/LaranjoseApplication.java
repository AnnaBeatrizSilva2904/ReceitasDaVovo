package br.com.receitasdavovo.laranjose;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class LaranjoseApplication {
    public static void main(String[] args) {
        SpringApplication aplicacao = new SpringApplication(LaranjoseApplication.class);
        // Roda antes do DataSource/JPA somente com perfil postgres-local.
        aplicacao.addInitializers(new PostgresLocalDatabaseInitializer());
        aplicacao.run(args);
    }
}
