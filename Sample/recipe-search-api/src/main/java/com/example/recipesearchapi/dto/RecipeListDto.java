package com.example.recipesearchapi.dto;

import com.example.recipesearchapi.model.Recipe;
import lombok.Data;

import java.util.List;

@Data
public class RecipeListDto {
    private List<Recipe> recipes;
    private int total;
    private int skip;
    private int limit;
}