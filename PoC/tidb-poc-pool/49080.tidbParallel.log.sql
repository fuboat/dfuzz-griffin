select  
  subq_1.c3 as c0, 
  subq_1.c0 as c1, 
  nullif(85,
    subq_1.c6) as c2, 
  (select student_id4 from students3)
     as c3, 
  case when subq_1.c1 >=
-- 826804266
 (select student_id from students)
         then subq_1.c2 else subq_1.c2 end
     as c4
from 
  (select  
        ref_0.ttt as c0, 
        ref_0.xxxxxxxx as c1, 
        subq_0.c5 as c2, 
        ref_0.student_id4 as c3, 
        subq_0.c0 as c4, 
        ref_0.student_id4 as c5, 
        ref_0.student_id4 as c6
      from 
        students3 as ref_0
          left join (select  
                ref_1.xxxxxxxx as c0, 
                ref_1.student_id4 as c1, 
                ref_1.student_id4 as c2, 
                ref_2.student_id as c3, 
                ref_1.xxxxxxxx as c4, 
                ref_2.student_id2 as c5, 
                ref_2.student_id3 as c6
              from 
                students3 as ref_1
                  left join students as ref_2
                  on ((ref_1.ttt =
-- 1479214144
 ref_1.ttt) 
                      or (ref_2.student_id2 |
-- 1580138223
 ref_1.xxxxxxxx))
              where ((ref_2.student_id3 |
-- 579159539
 ref_2.student_id2) 
                  and (ref_1.xxxxxxxx !=
-- 331053297
 ref_1.ttt)) 
                or (ref_1.ttt <
-- 983866662
 ref_2.student_id3)) as subq_0
          on (ref_0.ttt is not NULL)
      where VALUES
-- 1863768422
(
          ref_0.xxxxxxxx) =
-- 1980955125
 LOG
-- 1243608828
(
          subq_0.c1,
          subq_0.c0)) as subq_1
where subq_1.c2 >
-- 61816864
 subq_1.c0