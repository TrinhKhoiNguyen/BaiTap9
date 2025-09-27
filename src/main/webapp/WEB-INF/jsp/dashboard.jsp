<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>${pageTitle}</title>
            <link rel="stylesheet" href="/css/style.css">
            <style>
                .dashboard-grid {
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
                    gap: 2rem;
                    margin-bottom: 2rem;
                }

                .stats-card {
                    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                    color: white;
                    padding: 2rem;
                    border-radius: 12px;
                    text-align: center;
                    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
                }

                .stats-number {
                    font-size: 3rem;
                    font-weight: bold;
                    margin-bottom: 0.5rem;
                }

                .stats-label {
                    font-size: 1.1rem;
                    opacity: 0.9;
                }

                .chart-container {
                    background: white;
                    padding: 2rem;
                    border-radius: 12px;
                    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
                }

                .quick-actions {
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                    gap: 1rem;
                    margin-top: 2rem;
                }

                .action-card {
                    background: white;
                    padding: 1.5rem;
                    border-radius: 8px;
                    text-align: center;
                    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
                    transition: transform 0.2s;
                }

                .action-card:hover {
                    transform: translateY(-2px);
                }

                .action-icon {
                    font-size: 2rem;
                    margin-bottom: 1rem;
                }
            </style>
        </head>

        <body>
            <!-- Header -->
            <div class="header">
                <div class="container">
                    <h1>Hệ thống quản lý sản phẩm</h1>
                </div>
            </div>

            <!-- Navigation -->
            <div class="navigation">
                <div class="container">
                    <ul class="nav-menu">
                        <li><a href="/web/dashboard" class="active">Tổng quan</a></li>
                        <li><a href="/web/products">Sản phẩm</a></li>
                        <li><a href="/web/users">Người dùng</a></li>
                        <li><a href="/web/categories">Danh mục</a></li>
                    </ul>
                </div>
            </div>

            <div class="container">
                <!-- Message Area -->
                <div id="messageArea"></div>

                <!-- Welcome Card -->
                <div class="card">
                    <div class="card-header">
                        <h2>Chào mừng đến với hệ thống quản lý!</h2>
                        <p>Tổng quan về tình hình hoạt động của hệ thống</p>
                    </div>
                </div>

                <!-- Statistics Cards -->
                <div class="dashboard-grid">
                    <div class="stats-card">
                        <div class="stats-number" id="totalProducts">0</div>
                        <div class="stats-label">Tổng sản phẩm</div>
                    </div>

                    <div class="stats-card" style="background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);">
                        <div class="stats-number" id="totalUsers">0</div>
                        <div class="stats-label">Tổng người dùng</div>
                    </div>

                    <div class="stats-card" style="background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);">
                        <div class="stats-number" id="totalCategories">0</div>
                        <div class="stats-label">Tổng danh mục</div>
                    </div>

                    <div class="stats-card" style="background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);">
                        <div class="stats-number" id="totalValue">0₫</div>
                        <div class="stats-label">Tổng giá trị kho</div>
                    </div>
                </div>

                <!-- Charts and Data -->
                <div class="dashboard-grid">
                    <!-- Recent Products -->
                    <div class="chart-container">
                        <h3>Sản phẩm mới nhất</h3>
                        <div id="recentProducts">
                            <div class="loading">Đang tải dữ liệu...</div>
                        </div>
                    </div>

                    <!-- Top Users -->
                    <div class="chart-container">
                        <h3>Người dùng có nhiều sản phẩm nhất</h3>
                        <div id="topUsers">
                            <div class="loading">Đang tải dữ liệu...</div>
                        </div>
                    </div>
                </div>

                <!-- Price Range Analysis -->
                <div class="card">
                    <div class="card-header">
                        <h3>Phân tích giá sản phẩm</h3>
                    </div>
                    <div id="priceAnalysis">
                        <div class="loading">Đang tải dữ liệu...</div>
                    </div>
                </div>

                <!-- Quick Actions -->
                <div class="card">
                    <div class="card-header">
                        <h3>Thao tác nhanh</h3>
                    </div>

                    <div class="quick-actions">
                        <div class="action-card">
                            <div class="action-icon">📦</div>
                            <h4>Thêm sản phẩm</h4>
                            <p>Thêm sản phẩm mới vào hệ thống</p>
                            <a href="/web/products" class="btn btn-primary">Đi đến</a>
                        </div>

                        <div class="action-card">
                            <div class="action-icon">👥</div>
                            <h4>Quản lý người dùng</h4>
                            <p>Xem và quản lý người dùng</p>
                            <a href="/web/users" class="btn btn-primary">Đi đến</a>
                        </div>

                        <div class="action-card">
                            <div class="action-icon">🏷️</div>
                            <h4>Quản lý danh mục</h4>
                            <p>Tạo và quản lý danh mục</p>
                            <a href="/web/categories" class="btn btn-primary">Đi đến</a>
                        </div>

                        <div class="action-card">
                            <div class="action-icon">📊</div>
                            <h4>Xem báo cáo</h4>
                            <p>Xem báo cáo chi tiết</p>
                            <button class="btn btn-primary" onclick="generateReport()">Tạo báo cáo</button>
                        </div>
                    </div>
                </div>
            </div>

            <script src="/js/dashboard.js"></script>
        </body>

        </html>