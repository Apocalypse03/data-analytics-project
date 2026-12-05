suppressPackageStartupMessages({
  library(tidyverse)
})

# Find the folder this script lives in, so the PNG lands beside it
args <- commandArgs(trailingOnly = FALSE)
file_arg <- grep("^--file=", args, value = TRUE)
script_dir <- if (length(file_arg) == 1L) {
  dirname(normalizePath(sub("^--file=", "", file_arg)))
} else {
  getwd()   # fallback when sourced interactively
}

means <- mtcars |>
  mutate(cyl = factor(cyl)) |>
  group_by(cyl) |>
  summarise(mean_mpg = mean(mpg), .groups = "drop")

print(means)

p <- ggplot(means, aes(x = cyl, y = mean_mpg, fill = cyl)) +
  geom_col(show.legend = FALSE) +
  labs(title = "Mean MPG by number of cylinders",
       x = "Cylinders", y = "Mean MPG") +
  theme_minimal()

out <- file.path(script_dir, "mpg_by_cyl.png")
ggsave(out, plot = p, width = 6, height = 4, dpi = 150)
message("Saved: ", out)