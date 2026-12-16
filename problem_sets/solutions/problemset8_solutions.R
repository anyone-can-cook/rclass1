## Problem set 8 solutions ----
## [ PROJ ] < Problem set 8 >
## [ FILE ] < problemset8_solutions.R >

# 23 points

# There is often more than one way to get a question right. Other options that also
# work are shown after "# or". Notes on common mistakes from grading are under each question.

# Two things that made scripts crash this week:
#   - Leaving a line like `q3_5 <- ` blank. 
#   - Pasting console output into the script... anything that isn't code needs a # in front of it.

rm(list=ls())
library(tidyverse)
library(lubridate)


## Question 1: Working with strings ----

str_c("@", c("ozanj", "joebruin", "josiebruin"), sep = "", collapse = ", ")
# [1] "@ozanj, @joebruin, @josiebruin"

# Q1.1 ----
# 1 point
# Create the string "Roses are red, Violets are blue" using str_c() and the objects below.
# Assign the working code in quotes to `q1_1`.

vec_1 <- c("Roses", "Violets")
vec_2 <- c("red", "blue")
str_1 <- "are"

str_c(vec_1, str_1, vec_2, sep = " ", collapse = ", ")
# [1] "Roses are red, Violets are blue"

q1_1 <- 'str_c(vec_1, str_1, vec_2, sep = " ", collapse = ", ")'

# How the function works:
#   sep = " " goes between the vectors, row by row: "Roses are red" and "Violets are blue"
#   collapse = ", " then joins those two results into one string

# Common mistakes:
#   - sep = "" gives "Rosesarered"
#   - collapse = " , " (extra space before the comma) gives "Roses are red , Violets are blue"
#   - Leaving out collapse gives two strings instead of one


# Q1.2 ----
# 2 points
# Using str_c() and str_sub(), turn pig_latin into the string "igpay atinlay".
# Assign the working code in quotes to `q1_2`.

pig_latin <- c('pig', 'latin')

str_c(str_sub(pig_latin, start = 2), str_sub(pig_latin, start = 1, end = 1), "ay", collapse = " ")
# [1] "igpay atinlay"

q1_2 <- 'str_c(str_sub(pig_latin, start = 2), str_sub(pig_latin, start = 1, end = 1), "ay", collapse = " ")'

# or, without the argument names:
# q1_2 <- 'str_c(str_sub(pig_latin, 2), str_sub(pig_latin, 1, 1), "ay", collapse = " ")'

# How this works:
#   str_sub(pig_latin, start = 2)         gives "ig" "atin"  (everything after the first letter)
#   str_sub(pig_latin, start = 1, end = 1) gives "p"  "l"    (just the first letter)
#   str_c() joins them with "ay" for each word: "igpay" "atinlay"
#   collapse = " " joins the two words into one string with a space

# Common mistakes:
#   - Leaving out collapse = " ". This gives two separate strings, "igpay" "atinlay",
#     instead of one. This was graded as 1 of 2 points.
#   - collapse = "" or collapse = ", " gives "igpayatinlay" or "igpay, atinlay"


# Q1.3 ----
# 1 point
# Using str_c() and str_sub(), decode secret_message back into regular English.
# Your output should be one string (three words separated by spaces).

secret_message <- c('ollowfay', 'ouryay', 'earthay')

str_c(str_sub(secret_message, start = -3, end = -3),
      str_sub(secret_message, start = 1, end = -4),
      collapse = " ")
# [1] "follow your heart"

q1_3 <- 'str_c(str_sub(secret_message, start = -3, end = -3), str_sub(secret_message, start = 1, end = -4), collapse = " ")'

# How this works:
#   Each word ends in the moved letter plus "ay", e.g. "ollow" + "f" + "ay".
#   The words are different lengths, so count from the end:
#   str_sub(secret_message, start = -3, end = -3) gives "f" "y" "h"  (3rd from the end)
#   str_sub(secret_message, start = 1, end = -4)  gives "ollow" "our" "eart"  (everything before that)
#   Put the letter first, then the rest, and collapse with a space.

# Common mistake:
#   - Same as Q1.2: leaving out collapse = " " gives three strings instead of one.


## Question 2: Working with Twitter data ----

# Q2.1 ----
# 1 point
# Load the data from the url. Use dim() to report the dimensions of `news_df`.

load(url("https://github.com/anyone-can-cook/rclass1/raw/master/data/twitter/twitter_news.RData"))

q2_1 <- dim(news_df)
q2_1
# [1] 1000   90

# Common mistake:
#   - Loading the data in the console but not in the script. The script has to be able
#     to run on its own from top to bottom.


# Q2.2 ----
# 1 point
# Create `news_df2` keeping only user_id, status_id, created_at, screen_name, text,
# followers_count, profile_expanded_url.

news_df2 <- news_df %>%
  select(user_id, status_id, created_at, screen_name, text, followers_count, profile_expanded_url)

# or, base R:
# news_df2 <- news_df[, c("user_id", "status_id", "created_at", "screen_name", "text",
#                         "followers_count", "profile_expanded_url")]


# Q2.3 ----
# 1 point
# Create a new column `text_len` with the number of characters in `text`.

news_df2 <- news_df2 %>%
  mutate(text_len = str_length(text))

# Note: str_length() counts characters. length() counts elements, so length(text) would
# give 1000 (the number of rows), not the number of characters in each tweet.


# Q2.4 ----
# 1 point
# What is the class and type of `text_len`? Assign them to `q2_4`.

q2_4 <- c(class(news_df2$text_len), typeof(news_df2$text_len))
q2_4
# [1] "integer" "integer"

# or, typing the answer:
# q2_4 <- c("integer", "integer")


# Q2.5 ----
# 1 point
# Create a column `handle_followers` that looks like: @CNN has 50562050 followers.

news_df2 <- news_df2 %>%
  mutate(handle_followers = str_c("@", screen_name, " has ", followers_count, " followers."))

news_df2$handle_followers[1]
# [1] "@UniNoticias has 2075729 followers."

# or, using sep = " " (the "@" has to be joined to the handle first, so it doesn't get a space):
# news_df2 <- news_df2 %>%
#   mutate(handle_followers = str_c(str_c("@", screen_name), "has", followers_count, "followers.", sep = " "))

# Common mistakes:
#   - Writing "has" without spaces around it gives "@UniNoticiashas2075729..."
#   - Using sep = " " with "@" as its own piece gives "@ UniNoticias has ..."
#   - Using text_len instead of followers_count
# Small spacing differences were not taken off this time, but the @ and the right
# numbers were needed.


# Q2.6 ----
# 1 point
# What is the class and type of `handle_followers`? Assign them to `q2_6`.

q2_6 <- c(class(news_df2$handle_followers), typeof(news_df2$handle_followers))
q2_6
# [1] "character" "character"


# Q2.7 ----
# 1 point
# Create a column `short_web` with the url without "http://www."

news_df2 <- news_df2 %>%
  mutate(short_web = str_sub(profile_expanded_url, start = 12))

# "http://www." is 11 characters, so start at character 12 and leave out end
# to keep everything to the end of the string.

unique(news_df2$short_web)
# "UnivisionNoticias.com" "foxnews.com" "cnn.com"


## Question 3: Working with dates/times ----

# Q3.1 ----
# 1 point
# Create `dt_chr`, a character version of `created_at`.

news_df2 <- news_df2 %>%
  mutate(dt_chr = as.character(created_at))

news_df2$dt_chr[1]
# looks like "2020-11-05 18:14:59"

# Common mistake:
#   - Running mutate() without news_df2 <- in front, so the column is never saved.
#     Then Q3.3 crashes with "object 'dt_chr' not found".


# Q3.2 ----
# 1 point
# What is the class of `created_at` and `dt_chr`? Assign them to `q3_2`.

q3_2 <- c(class(news_df2$created_at), class(news_df2$dt_chr))
q3_2
# [1] "POSIXct"   "POSIXt"    "character"

# created_at has two classes, so q3_2 has three elements.


# Q3.3 ----
# 1 point
# Create `dt_len` with the number of characters in `dt_chr`.

news_df2 <- news_df2 %>%
  mutate(dt_len = str_length(dt_chr))

news_df2 %>% count(dt_len)
# every row is 19


# Q3.4 ----
# 2 points
# Using `dt_chr` and str_sub(), create date_chr, yr_chr, mth_chr, day_chr, time_chr.

# It helps to write out the positions:
#   2020-11-05 18:14:59
#   1234567890123456789
#            1111111111

news_df2 <- news_df2 %>%
  mutate(
    date_chr = str_sub(dt_chr, start = 1, end = 10),   # "2020-11-05"
    yr_chr   = str_sub(dt_chr, start = 1, end = 4),    # "2020"
    mth_chr  = str_sub(dt_chr, start = 6, end = 7),    # "11"
    day_chr  = str_sub(dt_chr, start = 9, end = 10),   # "05"
    time_chr = str_sub(dt_chr, start = 12, end = 19)   # "18:14:59"
  )

# or, for time_chr, count from the end:
#   time_chr = str_sub(dt_chr, start = -8)

# Common mistakes (all off by one, which adds a space):
#   - day_chr with end = 11 gives "05 "
#   - date_chr with end = -9 gives "2020-11-05 "
#   - time_chr with start = 11 or start = -9 gives " 18:14:59"
#   - Using day() inside str_sub() gives "5" instead of "05"


# Q3.5 ----
# 1 point
# Using `time_chr` and str_sub(), create hr_chr, min_chr, sec_chr.

# time_chr is shorter than dt_chr, so the positions start over:
#   18:14:59
#   12345678

news_df2 <- news_df2 %>%
  mutate(
    hr_chr  = str_sub(time_chr, start = 1, end = 2),   # "18"
    min_chr = str_sub(time_chr, start = 4, end = 5),   # "14"
    sec_chr = str_sub(time_chr, start = 7, end = 8)    # "59"
  )

# or, counting from the end:
#   sec_chr = str_sub(time_chr, start = -2)

# Common mistake:
#   - Using the dt_chr positions (12 to 13, etc.) on time_chr. time_chr only has 8 characters.


# Q3.6 ----
# 1 point
# Use lubridate to create yr_num, mth_num, day_num from `date_chr`,
# and hr_num, min_num, sec_num from `created_at`.

news_df2 <- news_df2 %>%
  mutate(
    yr_num  = year(date_chr),
    mth_num = month(date_chr),
    day_num = day(date_chr),
    hr_num  = hour(created_at),
    min_num = minute(created_at),
    sec_num = second(created_at)
  )

# Note: min() and sec() are not lubridate functions. min() is the base R minimum.


# Q3.7 ----
# 2 points
# Use make_date() and make_datetime() with the numeric columns to create my_date and my_datetime.

news_df2 <- news_df2 %>%
  mutate(
    my_date     = make_date(year = yr_num, month = mth_num, day = day_num),
    my_datetime = make_datetime(year = yr_num, month = mth_num, day = day_num,
                                hour = hr_num, min = min_num, sec = sec_num)
  )

# or, without the argument names (order matters then):
#   my_date     = make_date(yr_num, mth_num, day_num)
#   my_datetime = make_datetime(yr_num, mth_num, day_num, hr_num, min_num, sec_num)


# Q3.8 ----
# 1 point
# What is the class of `my_date` and `my_datetime`? Assign them to `q3_8`.

q3_8 <- c(class(news_df2$my_date), class(news_df2$my_datetime))
q3_8
# [1] "Date"    "POSIXct" "POSIXt"

# Date only stores the date. POSIXct stores the date and time.

# Common mistake:
#   - Typing the classes by hand and making a typo, like "POSITct". Assigning the result
#     of class() directly avoids this.


## Create a GitHub issue ----
# 2 points

issue <- "https://github.com/anyone-can-cook/rclass1_student_issues_f26/issues/..."
reply <- "https://github.com/anyone-can-cook/rclass1_student_issues_f26/issues/...#issuecomment-..."
