package com.example.recipesearchapi.service;

import com.example.recipesearchapi.model.Recipe;
import com.example.recipesearchapi.repository.RecipeRepository;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lombok.RequiredArgsConstructor;
import org.hibernate.search.mapper.orm.Search;
import org.hibernate.search.mapper.orm.session.SearchSession;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class RecipeService {

    private final RecipeRepository recipeRepository;

    @PersistenceContext
    private EntityManager entityManager;

    @Transactional
    public void loadRecipes() {
        // Since the external API is blocked, we can't fetch data.
        // This method will be a placeholder.
        // In a real scenario, this would involve fetching data from the recipe.api.url
        // and saving it to the database.
    }

    @Transactional(readOnly = true)
    public List<Recipe> searchRecipes(String query) {
        SearchSession searchSession = Search.session(entityManager);

        return searchSession.search(Recipe.class)
                .where(f -> f.match()
                        .fields("name", "cuisine")
                        .matching(query))
                .fetchAll().hits();
    }

    @Transactional(readOnly = true)
    public Recipe findRecipeById(Long id) {
        return recipeRepository.findById(id).orElse(null);
    }
}