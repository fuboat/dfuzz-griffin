select  
  subq_1.c0 as c0, 
  subq_2.c0 as c1, 
  subq_1.c1 as c2, 
  coalesce(subq_3.c0,
    subq_2.c5) as c3
from 
  (select  
            ref_0.student_id as c0, 
            ref_0.student_id3 as c1, 
            ref_0.student_id as c2, 
            ref_0.student_id as c3, 
            (select ttt from students3)
               as c4
          from 
            students as ref_0
          where null &
-- 939819582
 ref_0.student_id) as subq_0
      inner join students as ref_1
        right join (select  
              ref_3.student_id as c0, 
              ref_3.student_id2 as c1
            from 
              students3 as ref_2
                right join students as ref_3
                on (ref_2.xxxxxxxx =
-- 1307565984
 ref_2.ttt)
            where (((((1<>1)) 
                    or (ref_3.student_id <
-- 1096689772
 ref_2.ttt)) 
                  or (ref_2.ttt MOD
-- 672655340
 ref_2.xxxxxxxx)) 
                or (((1=1)) 
                  and (ref_2.ttt OR
-- 1265204346
 ref_2.student_id4))) 
              or ((ref_2.ttt MOD
-- 672655340
 ref_2.xxxxxxxx) 
                and (ref_2.xxxxxxxx OR
-- 1106059479
 ref_3.student_id3))) as subq_1
        on ((select ttt from students3)
               <=
-- 396473730
 (select xxxxxxxx from students3)
              )
      on ((((1<>1)) 
            and (subq_0.c4 LIKE
-- 1739000681
 null)) 
          or (subq_0.c2 is NULL))
    inner join (select  
            ref_4.student_id3 as c0, 
            ref_4.student_id2 as c1, 
            ref_4.student_id2 as c2, 
            ref_4.student_id as c3, 
            ref_4.student_id as c4, 
            ref_4.student_id3 as c5
          from 
            students as ref_4
          where (1=1)) as subq_2
      right join (select  
            ref_5.student_id2 as c0
          from 
            students as ref_5
          where null /
-- 1244316437
 (select xxxxxxxx from students3)
              ) as subq_3
      on ((1=1))
    on (coalesce((select xxxxxxxx from students3)
            ,
          coalesce((select xxxxxxxx from students3)
              ,
            (select xxxxxxxx from students3)
              )) &
-- 1984210012
 48)
where subq_0.c1 <=
-- 1470503465
 case when VALUES
-- 2086888837
(
        subq_0.c4) ^
-- 1645933681
 ref_1.student_id then subq_2.c3 else subq_2.c3 end
    