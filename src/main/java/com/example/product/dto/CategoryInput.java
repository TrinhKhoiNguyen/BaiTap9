package com.example.product.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class CategoryInput {

    @NotBlank(message = "Category name is required")
    private String name;

    private String images;
}