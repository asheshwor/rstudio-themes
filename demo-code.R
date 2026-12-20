# Run install.packages("dplyr") once if not installed
library(dplyr)

# Group by cylinder count and calculate average horsepower & mpg
summary_table <- mtcars %>%
  filter(wt < 4.0) %>%
  group_by(cyl) %>%
  summarise(
    avg_mpg = mean(mpg),
    avg_hp = mean(hp),
    count = n()
  )

print(summary_table)
