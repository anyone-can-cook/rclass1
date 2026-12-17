## Problemset Title >
## [ PROJ ] < Problem set 9 SOLUTIONS >
## [ FILE ] < problemset9_solutions.R >

# 31 points

# - Where there's more than one way to get the answer right, other options are shown after "# or:".
# - "Note:" lines explain the answers.
# - and "Common mistake:" explain errors seen while grading.
# - Later questions use objects from earlier ones so run the whole script from top to bottom if encounter an error. 

library(tidyverse)
library(haven)
library(labelled)

rm(list = ls()) # remove all objects

## Question 1: Conceptual questions ----

# Q1.1 ----
# 1 point

# To which dimension of a dataframe does a "unit of analysis" [our term; not necessarily used
# outside this class] belong? Assign a one word answer to an object named `q1_1`.

q1_1 <- "rows"
# Note: The unit of analysis is what one row represents (e.g., one row per institution).
# Common mistake: Answering "columns". Columns hold variables, not observations.
# Common mistake: Leaving out the quotes (q1_1 <- row).

# Q1.2 ----
# 3 points
# The "three rules of tidy data" each pair a data _concept_ (e.g., variables, values) with a
# _structure_ of the 2-dimensional data frame (e.g., a row, a column).
# What are these three tidy data pairings?
# Assign your answers to an object named `q1_2` as a data frame with three columns, where
# each column is one pairing with the concept first and the structure second.

q1_2 <- data.frame(
  pair1 = c("variables", "columns"),
  pair2 = c("observations", "rows"),
  pair3 = c("values", "cells")
)
# or:
q1_2 <- tibble(
  pair1 = c("variables", "columns"),
  pair2 = c("observations", "rows"),
  pair3 = c("values", "cells")
)
# Note: From lecture: each variable has its own column, each observation has its own row,
# and each value has its own cell. The order of the three pairs doesn't matter.
# Common mistake: Using c() to make one long vector instead of a data frame. data.frame()
# fills in column by column, so each c() inside it becomes one column (one pairing).

## Question 2: Questions about reshaping long to wide ----

## Load data and create `agegroup1_obs`

age_f16_allvars_allobs <- read_dta(
  file = "https://github.com/anyone-can-cook/rclass1/raw/master/data/ipeds/ef/age/ef_age_ic_fall_2016.dta",
  encoding = NULL
)

age_f16_allvars_allobs <- age_f16_allvars_allobs %>%
  rename(agegroup = efbage, levstudy = lstudy)

agegroup1_obs <- age_f16_allvars_allobs %>%
  select(fullname, unitid, agegroup, levstudy, efage09, stabbr, locale, sector) %>%
  filter(agegroup == 1) %>%
  select(-agegroup)

# Investigations from Q2.1
agegroup1_obs <- agegroup1_obs %>% arrange(unitid, levstudy)
agegroup1_obs %>% head(n=10) %>% as_factor

agegroup1_obs %>% select(levstudy) %>% val_labels()
agegroup1_obs %>% count(levstudy) %>% as_factor

agegroup1_obs %>% select(sector) %>% val_labels()
agegroup1_obs %>% count(sector) %>% as_factor

agegroup1_obs %>% select(locale) %>% val_labels()
agegroup1_obs %>% count(locale) %>% as_factor %>% arrange(desc(n))

# Q2.1a
# Which two variables in `agegroup1_obs` both identify the institution, one using a number
# and one using text?

q2_1a <- c("unitid", "fullname")
# Note: `unitid` is the institution's ID number and `fullname` is its name. Both point to the
# same college. The order doesn't matter.

# Q2.1b
# What are the levels of study in the `agegroup1_obs` data?
# Answer with the value labels, not the numeric values, in the order they appear.

q2_1b <- c("1. All Students total", "2. Undergraduate", "5. Graduate")
# or (without the numbers in front):
q2_1b <- c("All Students total", "Undergraduate", "Graduate")
# Note: These come from val_labels(). The numeric codes are 1, 2, and 5. Answers with or
# without the numbers in front both got credit.
# Common mistake: Answering with the codes (c(1, 2, 5)) instead of the labels.
# Common mistake: Leaving out "All Students total", or putting the labels in a different
# order than val_labels() shows them.

# Q2.1c
# 1) How many different sectors actually appear in the `agegroup1_obs` data?
# 2) How many value _labels_ does the `sector` variable have?

q2_1c <- c(9, 11)
# Note: count(sector) shows 9 rows, one for each sector that appears in the data.
# val_labels() lists 11 labels, because 2 of the labels don't show up in this data.
# Note: A variable can have more labels than values that actually appear. val_labels() tells
# you what's possible; count() tells you what's there.
# Common mistake: c(7019, 11). 7019 is the number of rows in agegroup1_obs, not the number of
# sectors. Count the rows in the output of count(sector) instead.

# Q2.1d
# Which `locale` type is the most frequently observed locale in the `agegroup1_obs` data?

q2_1d <- "11. City: Large"
# Note: It's the first row of count(locale) %>% arrange(desc(n)), since desc() sorts from
# largest to smallest.
# Common mistake: "43. Rural: Remote". That's the least common locale (the last row of the
# sorted output), not the most common. With arrange(desc(n)), the answer is the first row.

# Q2.2 ----
# 2 points
# Confirm that there is one row per each combination of `unitid`-`levstudy`.

q2_2 <- agegroup1_obs %>%
  group_by(unitid, levstudy) %>%
  summarise(n_per_group = n()) %>%
  ungroup() %>%
  count(n_per_group)

q2_2
# Note: The result has one row: n_per_group = 1 and n = 7019. So every unitid-levstudy
# combination shows up exactly once, and those two variables together identify each row.
# Common mistake: Leaving out ungroup(). After summarise(), the data is still grouped by
# unitid, so count() counts within each unitid and you get thousands of rows back.
# Common mistake: Naming the variable something other than `n_per_group`.
# Common mistake: Ending with an empty count() instead of count(n_per_group). An empty
# count() just counts the rows, so you get one number and no `n_per_group` column.
# Common mistake: Starting from age_f16_allvars_allobs instead of agegroup1_obs. The full
# dataset still has every age group, so unitid-levstudy is not unique there.

# Q2.3 ----
# 1 point
# Confirm that `agegroup1_obs` has more than one observation for each value of `unitid`.

q2_3 <- agegroup1_obs %>%
  group_by(unitid) %>%
  summarise(n_per_group = n()) %>%
  ungroup() %>%
  count(n_per_group)

q2_3
# Note: 1813 institutions have 2 rows and 1131 have 3 rows. Some institutions have no
# graduate students, so they only have the "All students" and "Undergraduate" rows.
# Common mistake: Grouping by a different variable (like efage09). The question asks about
# rows per institution, so group by unitid.

# Q2.4 ----
# 1 point each
# Q2.4a
# Does the dataframe `agegroup1_obs` meet all three criteria for tidy data?

q2_4a <- "no"
# Note: The "All students total" row is the sum of the other two rows, so the rows are not
# all the same kind of observation. Also, `efage09` contains three different things (total, ug,
# and grad enrollment) depending on the row. Those should be three separate variables
# (columns), with one row per institution.

# Q2.4b
# Which variable in the `agegroup1_obs` data _should_ be the unique unit of analysis?

q2_4b <- "unitid"
# or:
q2_4b <- "fullname"
# Note: Both got credit, but `unitid` is the better answer. Two colleges can have the same
# name, but they will never have the same ID number.
# Common mistake: Answering "levstudy". levstudy is what adds extra rows (that's Q2.4c). The
# unit of analysis is what each row should represent one institution.

# Q2.4c
# Which variable adds multiple rows of observations, yet should _not_ be considered
# part of the unit of analysis?

q2_4c <- "levstudy"
# Note: "lstudy" (its name before we renamed it) also got credit.
# Common mistake: Answering "efage09". efage09 holds the enrollment numbers; it doesn't decide
# how many rows each institution has.

# Q2.5 ----
# 2 points
# `names_from` draws new column names from which variable's values?
# `values_from` draws new column values from which variable?

q2_5 <- c("levstudy", "efage09")
# Note: Each value of `levstudy` becomes a new column, and the numbers that fill those
# columns come from `efage09`.
# Common mistake: Putting both answers in one string ("levstudy, efage09"). That's one
# element, not two. Use c("levstudy", "efage09") so each answer is its own element.
# Common mistake: Typos in the variable names (e.g., "lev_study"). Check names(agegroup1_obs).

# Q2.6 ----
# 2 points
# Tidy the dataframe `agegroup1_obs` and assign this to a new object named
# `agegroup1_obs_tidy`

agegroup1_obs_tidy <- agegroup1_obs %>%
  pivot_wider(names_from = levstudy, values_from = efage09)
# or:
agegroup1_obs_tidy <- agegroup1_obs %>%
  pivot_wider(
    names_from = "levstudy",
    values_from = "efage09"
  )

agegroup1_obs_tidy %>% head(n=5)
dim(agegroup1_obs_tidy) # check your work: 2944 rows, 8 columns
# Note: The new columns are named `1`, `2`, and `5` (the levstudy codes). Institutions with
# no graduate students get NA in column `5`.
# Note: Since these column names start with a number, you need backticks to use them, e.g.,
# agegroup1_obs_tidy$`1`.
# Common mistake: Running as_factor() on the data first. That turns the column names into
# the labels ("All Students total", etc.) instead of the codes.

# Q2.7 ----
# 1 point
# Once more, confirm whether the new object `agegroup1_obs_tidy` contains one observation
# for each value of `unitid`.

q2_7 <- agegroup1_obs_tidy %>%
  group_by(unitid) %>%
  summarise(n_per_group = n()) %>%
  ungroup() %>%
  count(n_per_group)

q2_7
# Note: Now there's one row: n_per_group = 1 and n = 2944. Each institution has exactly one
# row, so `unitid` alone identifies each row.

# Q2.8 ----
# 4 points
# Create a new object `agegroup1_obs_tidy_v2` from the object `agegroup1_obs` by performing
# the following steps in one chain of pipes:
# 1) Create a new variable called `level` that is a recoded character version of `levstudy`
#    with values `all`, `ug`, and `grad`.
# 2) Drop the original variable `levstudy`.
# 3) Tidy the dataset (similar to Q2.6).

val_labels(agegroup1_obs$levstudy) # 1 = All Students total, 2 = Undergraduate, 5 = Graduate

agegroup1_obs_tidy_v2 <- agegroup1_obs %>%
  mutate(level = recode_values(x = as.integer(x = levstudy),
                               1 ~ "all",
                               2 ~ "ug",
                               5 ~ "grad")
  ) %>%
  select(-levstudy) %>%
  pivot_wider(names_from = level, values_from = efage09)
# or (older dplyr function, not covered in lecture):
agegroup1_obs_tidy_v2 <- agegroup1_obs %>%
  mutate(level = recode(as.integer(levstudy),
                        `1` = "all",
                        `2` = "ug",
                        `5` = "grad")
  ) %>%
  select(-levstudy) %>%
  pivot_wider(names_from = level, values_from = efage09)

agegroup1_obs_tidy_v2 %>% head(n=5)
names(agegroup1_obs_tidy_v2) # check your work: should include "all", "ug", and "grad"
# Note: as.integer() removes the value labels from `levstudy` so we can recode the plain
# numbers.
# Common mistake: Using 3 for graduate, or copying the codes from the lecture example
# (1, 3, 999). Those are for a different dataset. Here the codes are 1, 2, and 5. With the
# wrong codes, `level` ends up NA for some rows and you get a column named `NA` instead of
# `grad`.
# Common mistake: Matching the label text, like grepl("^All", ...). The labels start with a
# number ("1. All Students total"), so "^All" never matches and every level comes out NA.
# Recoding the numeric codes is simpler and safer.
# Common mistake: Using values_from = sector. The values should be the enrollment numbers
# in `efage09`.
# Common mistake: Forgetting select(-levstudy). If `levstudy` is still there,
# pivot_wider() treats it as an ID column, so each institution still has up to 3 rows and
# most of the new cells are NA.
# Common mistake: "could not find function recode_values". This means your dplyr is out of
# date. Run install.packages("dplyr") and restart R.

# Why is this dataframe preferable to `agegroup1_obs_tidy`?

q2_8 <- "The column names (all, ug, grad) describe what's in each column, so you don't have to look up what the codes 1, 2, and 5 mean or use backticks to call them."
# Note: Any thoughtful answer got credit.

## Question 3: Questions about reshaping wide to long ----

load(url("https://github.com/anyone-can-cook/rclass1/raw/master/data/nces_digest/nces_digest_table_208_30.RData"))

table208_30[2:6] <- data.frame(lapply(table208_30[2:6], as.integer))

names(table208_30)

# Q3.1 ----
# 1 point each
# Q3.1a
# What variable information is actually being stored in the column names of the
# `tot_fall_XXXX` variables?

q3_1a <- "years"
# or:
q3_1a <- "year"
# Common mistake: "integer". That's the type of the values in those columns, not the
# information stored in the column names.

# Q3.1b
# What exact string/text in the column names comes before the year value, like a prefix?

q3_1b <- "tot_fall_"
# Note: Include the last underscore. This is what you give to `names_prefix` in Q3.2. If
# you use "tot_fall" without the underscore, your years will come out as "_2000", etc.

# Q3.1c
# How many rows would there be _per state_ after creating a new `year` variable?

q3_1c <- 5
# Note: There are five tot_fall_ columns (2000, 2005, 2009, 2010, 2011), so each state gets
# five rows, one per year.
# Common mistake: 255 (51 * 5). That's the total number of rows after pivoting. The question
# asks for rows per state.

# Q3.1d
# What people/professionals are represented by the numeric values in the `tot_fall_xxxx`
# columns?

q3_1d <- "teachers"

# Q3.2 ----
# 2 points
# Tidy the dataframe `table208_30` and create a new object `table208_30_tidy`.

table208_30_tidy <- table208_30 %>%
  pivot_longer(
    cols = starts_with("tot_fall_"),
    names_to = "year",
    names_prefix = "tot_fall_",
    values_to = "tot_tchrs"
  )
# or:
table208_30_tidy <- table208_30 %>%
  pivot_longer(
    cols = c(tot_fall_2000, tot_fall_2005, tot_fall_2009, tot_fall_2010, tot_fall_2011),
    names_to = "year",
    names_prefix = "tot_fall_",
    values_to = "tot_tchrs"
  )

table208_30_tidy %>% head(n=10)
dim(table208_30_tidy) # check your work: 255 rows, 3 columns
# Note: starts_with("tot_fall_") picks the same five columns without typing each one.
# Common mistake: Leaving out `names_prefix`. Then `year` holds "tot_fall_2000" instead of
# "2000", and turning it into a number with as.integer() gives NA.

## Question 4: Bonus (extra credit) ----

# There are two bonus questions, worth 1 extra credit point each.
# Common mistake: Removing the # from only the q4_1 (or q4_2) line, or only from the lines
# below it. Either way the code doesn't run. If you skip a bonus question, comment out all of
# its code. If you answer it, make sure the whole graph runs.

# Q4.1 ----
# Make a graph using data that you used in this problem set. Make sure to title and label the
# plot appropriately and customize it how you'd like. Assign your graph to an object named
# `q4_1`.


# Q4.2 ----
# Use an AI tool (e.g., ChatGPT, Claude, Copilot) to make a graph using data that you used in
# this problem set. Assign your graph to an object named `q4_2`.


# Note: AI code often looks right but has small problems, like using a column name that
# doesn't exist in your data. Always run it and check the graph.
