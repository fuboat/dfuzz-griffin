select  
  subq_2.c0 as c0, 
  ref_1.student_id2 as c1, 
  77 as c2, 
  ref_1.student_id2 as c3, 
  coalesce(subq_1.c18,
    subq_1.c29) as c4, 
  TIMESTAMP
-- 138154452
(
    subq_2.c2,
    subq_2.c1) as c5, 
  ref_1.student_id2 as c6, 
  LEFT
-- 1122621884
(
    subq_1.c2,
    subq_1.c19) as c7, 
  subq_1.c36 as c8
from 
  (select  
            ref_0.student_id2 as c0
          from 
            students as ref_0
          where (select xxxxxxxx from students3)
               !=
-- 1934946106
 ref_0.student_id2) as subq_0
      inner join students as ref_1
      on (subq_0.c0 = ref_1.student_id )
    inner join (select  
            ref_3.ttt as c0, 
            ref_3.ttt as c1, 
            ref_5.xxxxxxxx as c2, 
            ref_2.ttt as c3, 
            ref_3.ttt as c4, 
            ref_3.ttt as c5, 
            ref_2.student_id4 as c6, 
            (select student_id4 from students3)
               as c7, 
            (select student_id4 from students3)
               as c8, 
            ref_2.xxxxxxxx as c9, 
            ref_3.ttt as c10, 
            ref_5.xxxxxxxx as c11, 
            ref_3.xxxxxxxx as c12, 
            ref_4.student_id as c13, 
            ref_3.student_id4 as c14, 
            ref_2.student_id4 as c15, 
            ref_3.xxxxxxxx as c16, 
            (select ttt from students3)
               as c17, 
            (select xxxxxxxx from students3)
               as c18, 
            ref_3.xxxxxxxx as c19, 
            ref_2.student_id4 as c20, 
            ref_3.xxxxxxxx as c21, 
            ref_2.student_id4 as c22, 
            ref_2.xxxxxxxx as c23, 
            ref_3.ttt as c24, 
            ref_5.xxxxxxxx as c25, 
            ref_5.ttt as c26, 
            ref_3.student_id4 as c27, 
            ref_4.student_id3 as c28, 
            ref_5.xxxxxxxx as c29, 
            ref_3.xxxxxxxx as c30, 
            ref_3.ttt as c31, 
            ref_3.ttt as c32, 
            ref_3.xxxxxxxx as c33, 
            ref_5.ttt as c34, 
            ref_2.student_id4 as c35, 
            ref_4.student_id as c36
          from 
            students3 as ref_2
                  left join students3 as ref_3
                  on (ref_2.student_id4 %
-- 1779165525
 ref_3.ttt)
                inner join students as ref_4
                on ((1<>1))
              inner join students3 as ref_5
              on (null MOD
-- 250374036
 ref_2.ttt)
          where ref_5.ttt %
-- 335743980
 ref_4.student_id3) as subq_1
      left join (select  
            ref_6.student_id4 as c0, 
            ref_6.student_id4 as c1, 
            ref_6.ttt as c2, 
            ref_6.xxxxxxxx as c3, 
            ref_6.student_id4 as c4, 
            ref_6.student_id4 as c5
          from 
            students3 as ref_6
          where (ref_6.student_id4 is NULL) 
            and ((ref_6.student_id4 <
-- 1362332345
 ref_6.xxxxxxxx) 
              or (EXISTS (
                select  
                    ref_7.student_id as c0, 
                    ref_6.ttt as c1, 
                    ref_7.student_id as c2, 
                    ref_7.student_id3 as c3, 
                    ref_7.student_id as c4, 
                    ref_6.student_id4 as c5, 
                    ref_6.xxxxxxxx as c6, 
                    ref_7.student_id as c7, 
                    ref_7.student_id2 as c8, 
                    17 as c9, 
                    ref_7.student_id as c10, 
                    ref_7.student_id3 as c11, 
                    ref_6.student_id4 as c12, 
                    ref_6.xxxxxxxx as c13, 
                    ref_7.student_id as c14, 
                    ref_6.ttt as c15
                  from 
                    students as ref_7
                  where (ref_6.ttt AND
-- 1934857790
 ref_6.xxxxxxxx) 
                    or (ref_7.student_id3 /
-- 1600371097
 ref_6.xxxxxxxx))))) as subq_2
      on (subq_1.c26 >=
-- 718004486
 subq_1.c10)
    on (subq_1.c35 <>
-- 1224406045
 subq_1.c29)
where (subq_2.c3 >
-- 1066926180
 VALUES
-- 883369330
(
      subq_1.c31)) 
  or (subq_1.c12 &
-- 1123914005
 (select student_id4 from students3)
      )