my_data <- read.csv("dataA.csv")
head(my_data)
xtabs(cases ~ countries_and_territories, data=my_data)
continents <- factor(my_data$continent)
box_colors <- c("steelblue", "tomato", "seagreen", "goldenrod", "orchid", "coral")
plot(continents, my_data$cases, xlab="Continent", ylab="Cases",
     ylim = c(0, 4000), 
     col = box_colors[seq_along(levels(continents))])
