# Ollivander's

      Inventory
  Harry Potter and his friends are at Ollivander's with Ron, finally replacing Charlie's old broken wand.

  Hermione decides the best way to choose is by determining the minimum number of gold galleons
  needed to buy each non-evil wand of high power and age. Write a query to print the id, age,
  coins_needed, and power of the wands that Ron's interested in, sorted in order of descending power. If
  more than one wand has same power, sort the result in order of descending age.

  Input Format

  The following tables contain data on the wands in Ollivander's inventory:

       Wands: The id is the id of the wand, code is the code of the wand, coins_needed is the total number
       of gold galleons needed to buy the wand, and power denotes the quality of the wand (the higher the
       power, the better the wand is).

![table](table-1.png)
       Wands_Property: The code is the code of the wand, age is the age of the wand, and is_evil denotes
       whether the wand is good for the dark arts. If the value of is_evil is 0, it means that the wand is not
       evil. The mapping between code and age is one-one, meaning that if there are two pairs, (code_1, age_1) and
                  and (code_2, age_2), then code_1 != code_2 and age_1 != age_2.

![table](table-2.png)
  Sample Input

  Wands Table:

![table](table-3.png)
  Wands_Property Table:

![table](table-4.png)
  Sample Output

![table](table-5.png)
      9 45 1647 10
      12 17 9897 10
      1 20 3688 8
      15 40 6018 7
      19 20 7651 6
      11 40 7587 5
      10 20 504 5
      18 40 3312 3
      20 17 5689 3

![table](table-6.png)
      5 45 6020 2
      14 40 5408 1

![table](table-7.png)
  Explanation

  The data for wands of age 45 (code 1):

![table](table-8.png)
        The minimum number of galleons needed for

        The minimum number of galleons needed for

  The data for wands of age 40 (code 2):

        The minimum number of galleons needed for

        The minimum number of galleons needed for

        The minimum number of galleons needed for

        The minimum number of galleons needed for

  The data for wands of age 20 (code 4):

        The minimum number of galleons needed for

        The minimum number of galleons needed for

        The minimum number of galleons needed for

  The data for wands of age 17 (code 5):

      The minimum number of galleons needed for

      The minimum number of galleons needed for
