# packages: this is a new RStudio session, so load them again
library(readr)
library(palmerpenguins)
library(ggplot2)

# make the folders for our project (see the layout above)
dir.create("data")     # raw data: saved once, never edited by hand
# the R/ folder for scripts was already made by create_project()
dir.create("output")   # plots and tables made by the scripts (ignored by Git in Ex 4)

# save the penguin data as our "raw data"
# (with base R: write.csv(penguins, "data/penguins.csv", row.names = FALSE))
write_csv(penguins, "data/penguins.csv")

# open a new script
usethis::edit_file("R/analysis.R")

# body mass of penguins by species
library(readr)
library(ggplot2)

# read the data
penguins <- read_csv("data/penguins.csv")

# mean body mass for each species
aggregate(body_mass_g ~ species, data = penguins, FUN = mean)

# boxplot of body mass
p <- ggplot(penguins, aes(x = species, y = body_mass_g)) +
  geom_boxplot() +
  labs(x = "Species", y = "Body mass (g)")

# save the plot
ggsave("output/body_mass.png", p)

p
install.packages("gert")
library(gert)

git_status()

git_add(c("data/penguins.csv", "R/analysis.R"), repo = demo)


source("R/analysis.R")
aggregate(body_mass_g ~ species + sex, data = penguins, FUN = mean)


git_status()

cat(git_diff()$patch)



usethis::create_github_token()

gitcreds::gitcreds_set()

usethis::git_sitrep()

usethis::use_github(private = FALSE)

# now add a plot of bill_length_mm vs bill_depth_mm to R/analysis.R,
# then stage and commit in the Git tab
# boxplot of body mass
p2 <- ggplot(penguins, aes(x = bill_length_mm, y = bill_depth_mm)) +
  geom_boxplot() +
  labs(x = "Bill Length", y = "Bill Depth")

# new comment
