# recuperar memoria ram
rm(list = ls())
#.rs.restartR()

# install.packages(c("tidyverse","scales"))
library(tidyverse)
library(scales)

# 1) Leer datos
df <- read_csv("mortalidad_jalisco_2022.csv")

# 2) Tomar el Top 12 por número de muertes
df_top12 <- df %>%
  arrange(desc(muertes)) %>%
  slice_head(n = 12) %>%
  arrange(muertes) %>%
  mutate(causa = recode(causa,
                        "Enfermedades del corazón" = "Enfermedad cardiovascular",
                        "Insuficiencia renal" = "Enfermedad renal")) %>%
  mutate(causa = factor(causa, levels = causa))

# 3) Plot tipo Lancet (limpio) con etiquetas a la derecha
p <- ggplot(df_top12, aes(x = causa, y = muertes)) +
  geom_col(fill = "#E34A33") +
  geom_text(aes(label = comma(muertes)),
            hjust = -0.1, size = 4.2) +
  coord_flip() +
  expand_limits(y = max(df_top12$muertes) * 1.12) +
  labs(
    title = "Causas principales de mortalidad en Jalisco, 2022",
    subtitle = "Top 12 por número de defunciones registradas",
    x = "Causa de muerte",
    y = "Número de defunciones",
    caption = "Fuente: INEGI; Jalisco, México (EDR 2022)"
  ) +
  theme_classic(base_size = 12) +
  theme(
    plot.title = element_text(size = 18, face = "bold"),
    plot.subtitle = element_text(size = 13),
    axis.text.y = element_text(size = 13.5),
    axis.text.x = element_text(size = 11),
    axis.title = element_text(size = 12),
    plot.caption = element_text(size = 9, hjust = 0)
  )

print(p)


# 4) Exportar en alta calidad
ggsave("mortalidad_jalisco_2022_lancetType.png", p,
       width = 12, height = 7, dpi = 300)
