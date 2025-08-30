package com.example.recipesearchapi.config;

import com.example.recipesearchapi.dto.RecipeListDto;
import com.example.recipesearchapi.repository.RecipeRepository;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.CommandLineRunner;
import org.springframework.core.io.ClassPathResource;
import org.springframework.stereotype.Component;

import java.io.InputStream;

@Slf4j
@Component
@RequiredArgsConstructor
public class DataInitializer implements CommandLineRunner {

    private final RecipeRepository recipeRepository;
    private final ObjectMapper objectMapper;

    @Override
    public void run(String... args) throws Exception {
        if (recipeRepository.count() > 0) {
            log.info("Data already initialized. Skipping.");
            return;
        }

        log.info("Initializing data from local recipes.json...");
        try (InputStream inputStream = new ClassPathResource("recipes.json").getInputStream()) {
            RecipeListDto recipeListDto = objectMapper.readValue(inputStream, RecipeListDto.class);
            recipeRepository.saveAll(recipeListDto.getRecipes());
            log.info("Successfully loaded {} recipes into the database.", recipeListDto.getRecipes().size());
        } catch (Exception e) {
            log.error("Failed to initialize data from recipes.json", e);
        }
    }
}