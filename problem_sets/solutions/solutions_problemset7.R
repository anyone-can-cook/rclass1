## [ PROJ ] < Problem set 7 >
## [ FILE ] < problemset7_solutions.R >

# 31 points
# +4 possible bonus points 

## Overview ----

  # In this problem set, you will practice creating visualizations using the `ggplot2` library,
  # including labeling axes, customizing colors, and making these plots presentation-ready. The data
  # you will be working with is a California housing data set based on the 1990 Census, where each
  # observation is a California district.

## Question 1: Explore data and create simple graphs ----
  # Load the following packages below: `tidyverse`, `ggplot2`, `scales`, and
  # `RColorBrewer.` Note that `ggplot2` is part of `tidyverse`, and you do not need to load it separately,
  # but we will do so for this problem set.

library(tidyverse)
library(ggplot2)
library(scales)
library(RColorBrewer)

  # Use load() and url() to load the housing_df dataframe from
  # https://github.com/anyone-can-cook/rclass1/raw/master/data/housing/housing.RData.

  # This dataset was downloaded from Kaggle and contains data on California housing prices. Each
  # observation in the dataset is a California district. Take some time to read about the data and
  # the variables it contains. Kaggle California Housing Prices (https://www.kaggle.com/camnugent/
  # california-housing-prices).

#rm(list=ls())
load(url('https://github.com/anyone-can-cook/rclass1/raw/master/data/housing/housing.RData'))

  # Q1.1 ----
  # 1 point
  # Let's investigate the housing_df dataframe. First, use head() and glimpse() to preview the
  # data.

  # How many observations (rows) and variables (columns) are there?
  # Assign your answer as numbers to an object named `q1_1`.
  # Enter the number of rows first and columns as the second element.

q1_1 <- c(20640, 10)
  # Note: Rows come first, then columns. Check with nrow() and ncol() if you're unsure.
  # Common mistake: Putting columns first, c(10, 20640).

  # Q1.2 ----
  # 1 point
  # Use ggplot() to create a simple scatterplot with median_income on the x-axis and
  # median_house_value on the y-axis. Assign the plot itself (not the code as text) to
  # an object named `q1_2`. For example: q1_2 <- housing_df %>% ggplot(...)

q1_2 <- housing_df %>%
  ggplot(aes(x = median_income, y = median_house_value)) +
  geom_point()
  # Note: q1_2 should hold a ggplot object, so it can be printed or tested.
  # Common mistake: Swapping x and y

  # Q1.3 ----
  # 1 point
  # In the plot, you should notice there is a line of points spread out along y = 500000. If you
  # inspect housing_df, you'll see there are many points with median_house_value of 500001.
  # This suggests there was a cap set when data was collected that doesn't reflect a real price and
  # observations containing median_house_value above 500000 may not be reliable to include in our analysis.

  # Filter the dataframe to only contain observations with `median_house_value` of 500000 or less,
  # and reassign this back to the `housing_df` dataframe. If you try running your code from
  # question 1.2 again, you should see that the line of points is gone.

housing_df <- housing_df %>%
  filter(median_house_value <= 500000)
  # Note: The 500001 values look like a cap, so we remove them.
  # Common mistake: Using < instead of <=, which also drops rows at exactly 500000.

  # Q1.4 ----
  # 2 points
  # Next, take some time to investigate the `ocean_proximity` variable in the dataframe (e.g.,
  # variable type, class, descriptive stats like count). You may comment out these lines of code
  # after you're done.

  # Then, copy your code from question 1.2 and update it so that points in the scatterplot have
  # different colors for the values of ocean_proximity.
  # Once your code works, assign your plot to an object named `q1_4`.

#typeof(housing_df$ocean_proximity)
#class(housing_df$ocean_proximity)
#housing_df %>%
#  count(ocean_proximity)

q1_4 <- housing_df %>%
  ggplot(aes(x = median_income, y = median_house_value, color = ocean_proximity)) +
  geom_point()
  # Note: color = must be inside aes() so it maps to the variable.
  # Common mistake: Putting color = outside aes(). That makes every point one color.

  # Q1.5 ----
  # 1 point
  # In the legend, you should notice that the categorical values for `ocean_proximity` are ordered
  # alphabetically by default. This might not be the most logical ordering, as it would make more
  # sense to arrange them by location.

  # Convert the `ocean_proximity` column into a factor (Hint: using factor() function)
  # with the levels in this order: 'ISLAND', 'NEAR BAY', 'NEAR OCEAN', '<1H OCEAN', 'INLAND'.
  # Reassign `ocean_proximity` back to the original dataframe. Every value should still appear, and
  # none should turn into NA.

  # If you try running your code from question 1.4 again, you should see the legend values in the
  # updated order.

housing_df$ocean_proximity <- factor(
  housing_df$ocean_proximity,
  levels = c("ISLAND", "NEAR BAY", "NEAR OCEAN", "<1H OCEAN", "INLAND")
)
  # Note: Any value missing from levels = becomes NA. Check with levels() afterward.
  # Common mistake: Misspelling a level, such as "NEAR  BAY" or "1H OCEAN".

## Question 2: Colors in ggplot2 ----
  # Hue, Chroma, and Luminance are important color concepts, and are helpful specifically when
  # working with colors in ggplot2.

  # Q2.1 ----
  # 3 points
  # Below we provide three character vectors of words that describe Hue, Chroma, and
  # Luminance. In each vector, four words correctly describe the concept. Two words do
  # not fit the concept at all. Pick out the four that fit.

hue <- c("blue", "red", "green", "yellow", "bright", "purity")
chroma <- c("intensity", "purity", "vivid", "dull", "dark", "blue")
luminance <- c("bright", "dark", "lightness", "light", "vivid", "red")

  # Create three corresponding objects named `q2_hue`, `q2_chroma`, and `q2_luminance`
  # and assign them the correct values from `hue`, `chroma`, and `luminance` without the incorrect terms.

q2_hue       <- c("blue", "red", "green", "yellow")
q2_chroma    <- c("intensity", "purity", "vivid", "dull")
q2_luminance <- c("bright", "dark", "lightness", "light")
  # Note: Hue is the color family. Chroma is how vivid or dull a color is. Luminance is how
  #       bright or dark it is.
  # Common mistake: Mixing up chroma and luminance. "Bright" and "dark" describe luminance,
  #                 not chroma.

  # The orange palette maintains the hue of orange. As orange is blended with white on the left side,
  # the color becomes a lighter orange and lower in chroma. Similarly, as orange is mixed with black
  # on the right side, the color becomes darker and lower in chroma. The luminance gets lower from
  # left to right as the color goes from bright to dark.

display.brewer.pal(9, "Oranges")

  # Q2.2 ----
  # 1 point
  # Run the code below to graph the relationship between
  # ocean_proximity and population by California district.

housing_df %>%
  ggplot(aes(x = ocean_proximity, y = population)) +
  geom_col(width = 0.8)

  # Considering the bottom x-axis represents relative distance from the ocean;
  # what kind of variable is `ocean_proximity`? Answer in a single word, assign it to
  # an object named `q2_2` (and don't forget to wrap the word in quotation marks).

q2_2 <- "ordered"
  # Note: The categories have a natural order, from closest to the ocean to furthest.
  #       That's why a sequential palette fits in Q2.3. Also accepted ordernal. 
  # Common mistake: "categorical." That's true of any factor, but it doesn't
  # answer whether the categories have an order.

  # Q2.3 ----
  # 1 point
  # There are three color palette scales to choose from in the RColorBrewer library:
  # sequential, qualitative, and diverging, best suited for representing different types of data
  # (e.g., categorical, ordered).
  # Add a color palette from RColorBrewer that is best suited for the data. Assign the plot
  # to an object named `q2_3`.

q2_3 <- housing_df %>%
  ggplot(aes(x = ocean_proximity, y = population, fill = ocean_proximity)) +
  geom_col(width = 0.8) +
  scale_fill_brewer(palette = "Purples")

  # Note: Bars are colored by fill, so use scale_fill_brewer(). Since ocean_proximity is
  #       ordered, a sequential palette fits.
  # Common mistake: Using scale_color_brewer(). That colors the outline, not the bars.
  # Common mistake: Choosing a qualitative palette like "Set1". Those are for unordered categories.

  # Q2.4 ----
  # 1 point
  # Create the same plot as above in grayscale instead of color palettes.
  # Assign your plot to an object named `q2_4`.

  # There are two functions for grayscale: one for continuous and one for categorical/ordered level
  # variables. Use the latter to fill the plot bars in greyscale.
  # Also remember that it is generally a bad idea for dots, lines, or bars to be completely white,
  # so make sure you choose appropriate values for the start = and end = argument values.

housing_df %>%
  ggplot(aes(x = ocean_proximity, y = population, fill = ocean_proximity)) +
  geom_col(width = 0.8) +
  scale_fill_grey(start = 0.25, end = 0.75)
  # Note: scale_fill_grey() is for categorical variables. Keep start and end away from 0 and 1,
  #       since white bars disappear on a page.
  # Common mistake: Using start = 0 or end = 1, which gives black or white bars.

## Question 3: Creating and customizing graphs ----

  # Q3.1 ----
  # 4 points
  # Building from Question 1.4, add the following to customize your plot.
  # Assign your plot to an object named `q3_1`.

  # Use ggtitle() to give the plot a title
  # Use xlab() and ylab() to label the axes
  # Use scale_color_brewer() to set the color palette and legend title
  # Use scale_x_continuous() and scale_y_continuous(), along with the label_number() function
  # to customize the scale display so they display the dollars in hundreds of thousands
  # (e.g., $100K, $200K, etc.).
  # According to the variable descriptions, the median income is reported in tens of thousands --
  # make sure to display this accordingly within the label_number `scale=` argument.
  # Use theme_minimal() or a custom theme for further customization.

q3_1 <- housing_df %>%
  ggplot(aes(x = median_income, y = median_house_value, color = ocean_proximity)) +
  geom_point() +
  ggtitle("Scatterplot between income and house value") +
  xlab("Median income") +
  ylab("Median house value") +
  scale_color_brewer(palette = "Set3", name = "Ocean proximity") +
  scale_x_continuous(labels = label_number(prefix = "$", suffix = "K", scale = 10)) +
  scale_y_continuous(labels = label_number(prefix = "$", suffix = "K", scale = 1e-3)) +
  theme_minimal()
  # Note: Income is in tens of thousands, so scale = 10 turns 3.5 into $35K.
  #       House values are in dollars, so scale = 1e-3 turns 452600 into $453K.
  # Common mistake: scale = 1 for income. The axis shows $3K instead of $35K.
  # Common mistake: scale = 1e-3 for income. The axis shows $0K.

  # Q3.2 ----
  # 2 points
  # Create a second graph, the same scatterplot as the previous question (3.1) showing `median_income`
  # on the x-axis and `median_house_value` on the y-axis, but with separate subplots (i.e., small
  # multiple) for each value of ocean_proximity. Make sure to remove the color aesthetic from the
  # previous scatterplot.
  # Assign the plot to an object named `q3_2`.

q3_2 <- housing_df %>%
  ggplot(aes(x = median_income, y = median_house_value)) +
  geom_point() +
  ggtitle("Scatterplot between income and house value") +
  xlab("Median income") +
  ylab("Median house value") +
  scale_x_continuous(labels = label_number(prefix = "$", suffix = "K", scale = 10)) +
  scale_y_continuous(labels = label_number(prefix = "$", suffix = "K", scale = 1e-3)) +
  facet_wrap(vars(ocean_proximity)) +
  theme_minimal()
  # Note: facet_wrap(vars(...)) matches the lecture. facet_wrap(~ocean_proximity) also works.
  # Common mistake: Leaving color = in aes(). The question asks you to remove it.

  # Q3.3 ----
  # 3 points
  # Create a third graph, a scatterplot showing longitude on the x-axis and latitude on the
  # y-axis, with the points colored by ocean_proximity. Make sure to include the following:

  # Plot title
  # Appropriate axis labels
  # Legend with an appropriate title and your choice of color palette
  # Use coord_fixed() to fix the coordinate scaling
  # Any other theme or style customization.
  # Assign your plot to an object named `q3_3`.

q3_3 <- housing_df %>%
  ggplot(aes(x = longitude, y = latitude, color = ocean_proximity)) +
  geom_point() +
  ggtitle("Scatterplot of latitude/longitude, by ocean proximity") +
  xlab("Longitude") +
  ylab("Latitude") +
  scale_color_brewer(palette = "Spectral", name = "Ocean proximity") +
  coord_fixed() +
  theme_minimal()
  # Note: coord_fixed() keeps the map from stretching sideways.
  # Common mistake: Forgetting coord_fixed(), so the map looks squished.

  # Q3.4 ----
  # 3 points
  # Create a fourth graph, a scatterplot showing longitude on the x-axis and latitude on the
  # y-axis, with the points colored by `median_house_value.` Make sure to include the following:

  # Plot title
  # Appropriate axis labels
  # Legend with an appropriate title, value labels, and your choice of color palette
  # (use scale_color_gradient() along with label_number()).
  #   Reminder: By "appropriate value labels" we mean for you to also include house values
  #   in the legend that read like dollar amounts in the hundreds of thousands.
  #   (e.g. $100K, $200K etc.)
  # Use coord_fixed() to fix the coordinate scaling
  # Any other theme or style customizations
  # Assign the plot to an object named `q3_4`.

q3_4 <- housing_df %>%
  ggplot(aes(x = longitude, y = latitude, color = median_house_value)) +
  geom_point() +
  ggtitle("Scatterplot of latitude/longitude, by house value") +
  xlab("Longitude") +
  ylab("Latitude") +
  scale_color_gradient(
    low = "blue", high = "red",
    name = "Median house value",
    labels = label_number(prefix = "$", suffix = "K", scale = 1e-3)
  ) +
  coord_fixed() +
  theme_minimal()
  # Note: scale_color_gradient() is for continuous variables. The legend uses label_number().
  # Common mistake: Using scale_color_brewer(). Brewer palettes are for categories.

  # Q3.5 ----
  # 3 points
  # Create a barplot (with `geom_bar(stat = identity)`) showing the average house value by `ocean_proximity`,
  # with each category of `ocean_proximity` along the x-axis and the average house value
  # on the y-axis. HINT: By default geom_bar() counts rows, and stat = "identity" tells it to use the averages you calculated instead.

  # First you will need to group `housing_df` by ocean_proximity and calculate the
  # average house value per group (use `summarise()` and name this new variable `avg_house_value`).
  # You can do this all with pipes or assign to a temporary df.
  # Whatever you decide, use the new data to create the plot with the following requirements:

  # Plot title
  # Appropriate axis labels
  # Appropriate scale display on axis (e.g., $100K, $200K, etc.)
  # Any other theme or style customizations (e.g., bar width)
  # Assign the plot to an object named `q3_5`.

q3_5 <- housing_df %>%
  group_by(ocean_proximity) %>%
  summarise(avg_house_value = mean(median_house_value)) %>%
  ggplot(aes(x = ocean_proximity, y = avg_house_value)) +
  geom_bar(stat = "identity") +
  ggtitle("Barplot of average house value, by ocean proximity") +
  xlab("Ocean proximity") +
  ylab("Average median house value") +
  scale_y_continuous(labels = label_number(prefix = "$", suffix = "K", scale = 1e-3)) +
  theme_minimal()
  # Note: summarise() calculates one average per group first. Then stat = "identity" tells
  #       geom_bar() to plot those averages instead of counting rows.
  # Common mistake: Leaving out stat = "identity". The bars show row counts, not averages.
  # Common mistake: Skipping summarise(). That plots every house instead of each group.

## Bonus Question (up to 10% extra credit) ----
  # Create a graph using any variables you'd like from the housing dataset. It cannot be
  # a scatterplot, bar plot, or histogram. Title and label the plot, add a color palette
  # from RColorBrewer (or your own with scale_color_manual()), and customize it how you'd like.

  # Save the plot itself to an object named `q_bonus`.
  # Then write a few sentences (minimum 50 words) describing your chosen graph aesthetic & findings and save them as a single
  # character string named `bonus_text`. For example: bonus_text <- "Your text here"

q_bonus <- housing_df %>%
  ggplot(aes(x = ocean_proximity, y = median_house_value, fill = ocean_proximity)) +
  geom_boxplot() +
  ggtitle("Spread of house values by ocean proximity") +
  xlab("Ocean proximity") +
  ylab("Median house value") +
  scale_fill_brewer(palette = "Pastel1", name = "Ocean proximity") +
  scale_y_continuous(labels = label_number(prefix = "$", suffix = "K", scale = 1e-3)) +
  theme_minimal()
  # Note: A boxplot is not a scatterplot, bar plot, or histogram, so it counts for the bonus.

bonus_text <- "This boxplot compares median house values across ocean proximity groups. Each box shows the middle half of the values, and the line inside each box marks the median. The whiskers and dots show the spread and any unusually high or low values. I used a soft Pastel1 palette and a minimal theme so the boxes stand out. Comparing the position and height of each box shows which groups have higher typical prices and which groups vary the most."
  # Note: Write your own findings. This example is about 75 words.
  # Common mistake: Writing far more than the length limit, or describing a plot you did not make.

## Create a GitHub issue ----
  # 2 points
  # Go to the class repository https://github.com/anyone-can-cook/rclass1_student_issues_f26/issues and create a new issue.
  # Refer to rclass1 student issues readme https://github.com/anyone-can-cook/rclass1_student_issues_f26/blob/main/README.md
  # for instructions on how to post questions or reflections.
  # You are also required to respond to at least one issue posted by another student.

  # Create an object named `issue` below and assign it the URL to your new issue, as a character object.
  # Make sure the URL is in quotes.

issue <- "https://github.com/anyone-can-cook/rclass1_student_issues_f26/issues/1"

reply <- "https://github.com/anyone-can-cook/rclass1_student_issues_f26/issues/2"


## Submit problem set on Canvas ----
  # Use this naming convention "lastname_firstname_ps#" for your R script (e.g. jaquette_ozan_problemset7.R).
