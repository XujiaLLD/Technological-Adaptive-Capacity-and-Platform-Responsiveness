# ==========================================================
# Interaction plot (manual mean & SD) — ggplot2
#   Y_hat = b0 + b1*X + b2*Z + b3*(X*Z)
#   Z lines at: mean(Z)-sd(Z), mean(Z), mean(Z)+sd(Z)
#   X range default: mean(X) ± 2*sd(X)
#   Style: blue/orange/green + grey grid + legend bottom
# ==========================================================

suppressPackageStartupMessages({
  library(ggplot2)
  library(dplyr)
})

# ---------------------------
# 1) Fill regression coefficients (YOUR model)
# ---------------------------

b1 <- 0.003   # coef on X (Textual Expression)
b2 <- -0.085   # coef on Z (GovDigital)
b3 <- 0.023  # coef on X*Z interaction

# ---------------------------
# 2) Derive mean & SD from data (no manual constants)
# ---------------------------
# NOTE: This computes mean/SD internally; do NOT print them if you want to keep them undisclosed.
# Replace df with your dataset and the variable names with yours.
df <- your_data_frame

x_var <- "TextualExpression"
z_var <- "GovDigital"

x_mean <- mean(df[[x_var]], na.rm = TRUE)
x_sd   <- sd(df[[x_var]],   na.rm = TRUE)

z_mean <- mean(df[[z_var]], na.rm = TRUE)
z_sd   <- sd(df[[z_var]],   na.rm = TRUE)

# ---------------------------
# 3) Build plotting grid (use robust range for X)
# ---------------------------
# Use 5th–95th percentiles to avoid extreme tails
x_min <- as.numeric(stats::quantile(df[[x_var]], 0.05, na.rm = TRUE))
x_max <- as.numeric(stats::quantile(df[[x_var]], 0.95, na.rm = TRUE))

n_pts <- 200
x_grid <- seq(x_min, x_max, length.out = n_pts)

z_levels <- c(z_mean - z_sd, z_mean, z_mean + z_sd)

df_plot <- expand.grid(
  X = x_grid,
  Z = z_levels
) |>
  mutate(
    Y_hat = b0 + b1*X + b2*Z + b3*(X*Z),
    Z_level = factor(
      Z,
      levels = z_levels,
      labels = c("GovDigital = mean - 1 SD",
                 "GovDigital = mean",
                 "GovDigital = mean + 1 SD")
    )
  )

# ---------------------------
# 4) Plot (match attached style)
# ---------------------------
p <- ggplot(df_plot, aes(x = X, y = Y_hat, color = Z_level)) +
  geom_line(linewidth = 1.1) +
  scale_color_manual(values = c(
    "GovDigital = mean - 1 SD" = "#1f77b4",
    "GovDigital = mean"        = "#ff7f0e",
    "GovDigital = mean + 1 SD" = "#2ca02c"
  )) +
  labs(x = "Textual Expression", y = "Predicted GovHandle", color = NULL) +
  coord_cartesian(xlim = c(x_min, x_max)) +
  theme_bw(base_size = 11) +
  theme(
    panel.grid.major = element_line(color = "grey80", linewidth = 0.4),
    panel.grid.minor = element_line(color = "grey90", linewidth = 0.3),
    
    legend.position  = "bottom",
    legend.direction = "horizontal",
    legend.box       = "horizontal",
    
    # ====== 这里调图例字体大小 ======
    legend.text  = element_text(size = 8),  # 图例条目字体
    legend.title = element_text(size = 8),  # 图例标题字体（你现在基本不显示）
    # ====== 这里调图例视觉占用（可选）======
    legend.key.size = grid::unit(0.9, "lines"), # 色块/线段大小
    legend.spacing.x = grid::unit(0.2, "lines"),# 条目之间水平间距
    
    axis.title = element_text(size = 11),
    axis.text  = element_text(size = 10)
  )

print(p)

# ---------------------------
# 5) Save (optional)
# ---------------------------
ggsave("F:/卢老师/农民信息素养与政务服务获取/humannities/interaction_plot_manual_mean_sdtest.png", p, width = 5.2, height = 3.6, dpi = 300)

# ---------------------------
# 6) Show what values you used (optional)
# ---------------------------
cat("\n--- Values used in plot ---\n")
cat(sprintf("X: mean=%.4f, sd=%.4f, range=[%.4f, %.4f]\n", x_mean, x_sd, x_min, x_max))
cat(sprintf("Z: mean=%.4f, sd=%.4f, levels={%.4f, %.4f, %.4f}\n\n",
            z_mean, z_sd, z_levels[1], z_levels[2], z_levels[3]))