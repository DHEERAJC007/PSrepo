package com.example.recipesearchapi.controller;

import com.example.recipesearchapi.model.Recipe;
import com.example.recipesearchapi.service.RecipeService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/recipes")
@RequiredArgsConstructor
@Tag(name = "Recipe API", description = "Endpoints for managing and searching recipes")
public class RecipeController {

    private final RecipeService recipeService;

    @PostMapping("/load")
    @Operation(summary = "Load recipes from the external dataset")
    public ResponseEntity<Void> loadRecipes() {
        recipeService.loadRecipes();
        return ResponseEntity.ok().build();
    }

    @GetMapping("/search")
    @Operation(summary = "Search for recipes by name and cuisine")
    public ResponseEntity<List<Recipe>> searchRecipes(@RequestParam String query) {
        return ResponseEntity.ok(recipeService.searchRecipes(query));
    }

    @GetMapping("/{id}")
    @Operation(summary = "Get a specific recipe by its ID")
    public ResponseEntity<Recipe> getRecipeById(@PathVariable Long id) {
        Recipe recipe = recipeService.findRecipeById(id);
        return recipe != null ? ResponseEntity.ok(recipe) : ResponseEntity.notFound().build();
    }
}