select  
  subq_0.c5 as c0, 
  ref_7.student_id4 as c1
from 
  (select  
            ref_0.student_id2 as c0, 
            ref_0.student_id3 as c1, 
            ref_0.student_id3 as c2, 
            ref_0.student_id2 as c3, 
            ref_0.student_id3 as c4, 
            ref_0.student_id3 as c5
          from 
            students as ref_0
          where ((select xxxxxxxx from students3)
                 >=
-- 354402159
 ref_0.student_id3) 
            and (EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_0.student_id3 as c1, 
                  ref_1.student_id as c2, 
                  ref_1.student_id3 as c3, 
                  ref_0.student_id as c4, 
                  (select student_id4 from students3)
                     as c5, 
                  65 as c6, 
                  ref_1.student_id as c7, 
                  ref_1.student_id3 as c8, 
                  (select ttt from students3)
                     as c9, 
                  ref_1.student_id3 as c10, 
                  ref_1.student_id2 as c11, 
                  71 as c12, 
                  ref_1.student_id2 as c13, 
                  ref_1.student_id2 as c14, 
                  ref_0.student_id3 as c15, 
                  ref_0.student_id2 as c16
                from 
                  students as ref_1
                where ref_1.student_id3 is NULL))) as subq_0
      inner join (select  
            ref_3.student_id2 as c0, 
            ref_3.student_id2 as c1, 
            ref_2.student_id4 as c2, 
            ref_2.ttt as c3, 
            ref_3.student_id2 as c4, 
            ref_2.student_id4 as c5, 
            ref_2.student_id4 as c6, 
            ref_2.xxxxxxxx as c7, 
            ref_3.student_id3 as c8, 
            ref_2.xxxxxxxx as c9, 
            84 as c10, 
            ref_2.ttt as c11, 
            26 as c12, 
            ref_2.student_id4 as c13
          from 
            students3 as ref_2
              right join students as ref_3
              on (ref_2.xxxxxxxx <=
-- 1134567480
 ref_2.ttt)
          where ref_2.xxxxxxxx MOD
-- 613444477
 ref_2.ttt) as subq_1
      on (subq_0.c0 = subq_1.c0 )
    left join (select  
            ref_4.student_id3 as c0
          from 
            students as ref_4
          where EXISTS (
            select  
                ref_4.student_id3 as c0, 
                ref_4.student_id3 as c1
              from 
                students3 as ref_5
              where (ref_4.student_id2 &
-- 1800736888
 ref_5.xxxxxxxx) 
                or (ref_4.student_id3 <>
-- 364182455
 ref_5.xxxxxxxx))) as subq_2
      right join students3 as ref_6
        right join students3 as ref_7
          left join students as ref_8
          on (ref_7.student_id4 = ref_8.student_id )
        on (ref_7.student_id4 !=
-- 1707657603
 ref_6.xxxxxxxx)
      on ((1=1))
    on (subq_0.c3 OR
-- 899944377
 (select student_id4 from students3)
          )
where (ref_6.student_id4 %
-- 1667992915
 subq_1.c2) 
  or (subq_1.c9 |
-- 962074930
 VALUES
-- 807102806
(
      ref_6.ttt))