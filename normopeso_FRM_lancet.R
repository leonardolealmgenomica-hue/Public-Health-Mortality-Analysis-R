# recuperar memoria ram
rm(list = ls())
#.rs.restartR()

# Paquetes
# install.packages(c("tidyverse","scales"))
library(tidyverse)
library(scales)

# -----------------------------
# 1) Datos (Normopeso, N = 426)
# -----------------------------
N <- 426

df_normo <- tribble(
  ~variable,                                           ~casos,
  "≥1 factor de riesgo metabólico (FRM)",              161,
  "Hipertrigliceridemia (≥150 mg/dL)",                  69,
  "Hipercolesterolemia (≥200 mg/dL)",                   89,
  "Resistencia a la insulina (HOMA-IR ≥2.5)",           27,
  "Hiperglucemia (≥100 mg/dL)",                         18,
  "ALT (≥40 U/L)",                                      34,
  "AST (≥40 U/L)",                                      22
) |>
  mutate(
    porcentaje = casos / N,
    etiqueta   = sprintf("%d (%.0f%%)", casos, porcentaje*100)
  ) |>
  arrange(casos) |>
  mutate(variable = factor(variable, levels = variable))

# ---------------------------------------------
# 2) Gráfico tipo Lancet (barras horizontales)
# ---------------------------------------------
p <- ggplot(df_normo, aes(x = variable, y = casos)) +
  geom_col(fill = "#E34A33") +
  geom_text(aes(label = etiqueta),
            hjust = -0.1, size = 4.2) +
  coord_flip() +
  expand_limits(y = max(df_normo$casos) * 1.18) +
  labs(
    title    = "Alteraciones metabólicas en normopeso (N = 426)",
    subtitle = "Frecuencia de ≥1 FRM y parámetros bioquímicos",
    x        = "Variable",
    y        = "Número de casos",
    caption  = "Cortes: TG≥150 mg/dL; CT≥200 mg/dL; HOMA-IR≥2.5; Glucosa≥100 mg/dL; ALT≥40 U/L; AST≥40 U/L"
  ) +
  theme_classic(base_size = 12) +
  theme(
    plot.title    = element_text(size = 18, face = "bold"),
    plot.subtitle = element_text(size = 13),
    axis.text.y   = element_text(size = 13.5),
    axis.text.x   = element_text(size = 11),
    axis.title    = element_text(size = 12),
    plot.caption  = element_text(size = 9, hjust = 0)
  )

print(p)

# --------------------------------
# 3) Exportar en alta resolución
# --------------------------------
ggsave("normopeso_FRM_lancet.png", p, width = 10, height = 6, dpi = 300)
