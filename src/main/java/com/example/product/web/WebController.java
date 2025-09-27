package com.example.product.web;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class WebController {

    // Root and web paths for products
    @GetMapping({ "/", "/products", "/web", "/web/", "/web/products" })
    public String productList(Model model) {
        model.addAttribute("pageTitle", "Quản lý sản phẩm");
        return "products";
    }

    @GetMapping({ "/users", "/web/users" })
    public String userList(Model model) {
        model.addAttribute("pageTitle", "Quản lý người dùng");
        return "users";
    }

    @GetMapping({ "/categories", "/web/categories" })
    public String categoryList(Model model) {
        model.addAttribute("pageTitle", "Quản lý danh mục");
        return "categories";
    }

    @GetMapping({ "/product-add", "/web/product-add" })
    public String productAdd(Model model) {
        model.addAttribute("pageTitle", "Thêm sản phẩm mới");
        return "product-add";
    }

    @GetMapping({ "/user-add", "/web/user-add" })
    public String userAdd(Model model) {
        model.addAttribute("pageTitle", "Thêm người dùng mới");
        return "user-add";
    }

    @GetMapping({ "/category-add", "/web/category-add" })
    public String categoryAdd(Model model) {
        model.addAttribute("pageTitle", "Thêm danh mục mới");
        return "category-add";
    }

    @GetMapping({ "/dashboard", "/web/dashboard" })
    public String dashboard(Model model) {
        model.addAttribute("pageTitle", "Tổng quan hệ thống");
        return "dashboard";
    }
}