package com.example.recipesearchapi.model;

import jakarta.persistence.*;
import lombok.Data;
import org.hibernate.search.mapper.pojo.mapping.definition.annotation.FullTextField;
import org.hibernate.search.mapper.pojo.mapping.definition.annotation.Indexed;
import org.hibernate.search.mapper.pojo.mapping.definition.annotation.KeywordField;

import java.util.List;

@Entity
@Data
@Indexed
public class Recipe {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @FullTextField(analyzer = "standard")
    private String name;

    @ElementCollection
    private List<String> ingredients;

    @ElementCollection
    private List<String> instructions;

    private int prepTimeMinutes;
    private int cookTimeMinutes;
    private int servings;
    private String difficulty;

    @FullTextField(analyzer = "standard")
    private String cuisine;

    private int caloriesPerServing;

    @ElementCollection
    @KeywordField
    private List<String> tags;

    private String image;
    private double rating;
    private int reviewCount;
    @ElementCollection
    private List<String> mealType;
    private Long userId;

}