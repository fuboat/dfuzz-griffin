select  
  subq_1.c3 as c0, 
  subq_0.c1 as c1, 
  subq_0.c4 as c2, 
  case when ref_0.xxxxxxxx OR
-- 75993010
 ref_0.xxxxxxxx then (select ttt from students3)
       else (select ttt from students3)
       end
     as c3, 
  subq_0.c2 as c4, 
  subq_1.c1 as c5, 
  subq_0.c0 as c6, 
  subq_0.c2 as c7, 
  ref_1.student_id2 as c8, 
  char_length
-- 1361833184
(
    ref_0.xxxxxxxx) as c9, 
  case when (ref_0.xxxxxxxx >
-- 1221005857
 subq_0.c0) 
      and ((subq_1.c1 *
-- 1936526797
 ref_0.ttt) 
        or ((1<>1))) then subq_1.c2 else subq_1.c2 end
     as c10, 
  26 as c11, 
  ref_1.student_id2 as c12, 
  ref_0.student_id4 as c13, 
  subq_1.c3 as c14, 
  subq_1.c2 as c15
from 
  students3 as ref_0
        right join students as ref_1
        on (ref_0.xxxxxxxx XOR
-- 1628048919
 ref_0.student_id4)
      inner join (select  
            ref_3.student_id4 as c0, 
            ref_4.student_id4 as c1, 
            ref_4.ttt as c2, 
            ref_2.student_id2 as c3, 
            ref_3.student_id4 as c4, 
            ref_2.student_id as c5, 
            ref_3.student_id4 as c6
          from 
            students as ref_2
              right join students3 as ref_3
                inner join students3 as ref_4
                on (ref_3.ttt &&
-- 970339393
 ref_4.ttt)
              on (ref_4.xxxxxxxx is NULL)
          where ref_3.ttt is NULL) as subq_0
      on ((ref_1.student_id3 is not NULL) 
          and (subq_0.c6 MOD
-- 643212957
 subq_0.c2))
    inner join (select  
          ref_5.student_id as c0, 
          ref_5.student_id3 as c1, 
          ref_5.student_id3 as c2, 
          ref_5.student_id3 as c3
        from 
          students as ref_5
        where (select xxxxxxxx from students3)
             AND
-- 2052955325
 (select xxxxxxxx from students3)
            ) as subq_1
    on (subq_0.c2 %
-- 926987596
 VALUES
-- 799400810
(
          subq_0.c2))
where subq_0.c2 !=
-- 1770016228
 ref_0.ttt