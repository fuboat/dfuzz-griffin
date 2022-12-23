select  
  subq_1.c2 as c0, 
  subq_1.c1 as c1, 
  ref_5.student_id3 as c2, 
  md5
-- 305233000
(
    case when subq_2.c12 LIKE
-- 1021697246
 subq_2.c16 then subq_0.c6 else subq_0.c6 end
      ) as c3, 
  ref_5.student_id3 as c4, 
  (select student_id3 from students)
     as c5, 
  ref_5.student_id as c6, 
  subq_2.c10 as c7, 
  ref_5.student_id2 as c8
from 
  (select  
            64 as c0, 
            ref_0.student_id3 as c1, 
            84 as c2, 
            ref_0.student_id3 as c3, 
            ref_0.student_id3 as c4, 
            ref_0.student_id as c5, 
            ref_0.student_id3 as c6, 
            ref_0.student_id3 as c7
          from 
            students as ref_0
          where (select ttt from students3)
               >
-- 2004850422
 ref_0.student_id2) as subq_0
      right join students3 as ref_1
        right join (select  
              ref_2.student_id as c0, 
              ref_2.student_id as c1, 
              ref_2.student_id3 as c2
            from 
              students as ref_2
            where (1<>1)) as subq_1
        on (ref_1.student_id4 is NULL)
      on (subq_0.c7 is NULL)
    right join (select  
            ref_3.student_id as c0, 
            ref_4.student_id3 as c1, 
            ref_3.student_id3 as c2, 
            ref_3.student_id3 as c3, 
            ref_3.student_id2 as c4, 
            ref_4.student_id2 as c5, 
            ref_3.student_id3 as c6, 
            ref_3.student_id2 as c7, 
            ref_4.student_id3 as c8, 
            ref_3.student_id as c9, 
            (select student_id2 from students)
               as c10, 
            ref_4.student_id2 as c11, 
            ref_3.student_id as c12, 
            ref_3.student_id3 as c13, 
            ref_3.student_id as c14, 
            ref_3.student_id3 as c15, 
            ref_3.student_id as c16, 
            ref_4.student_id3 as c17
          from 
            students as ref_3
              inner join students as ref_4
              on (ref_3.student_id2 is NULL)
          where (ref_3.student_id2 >=
-- 1513785815
 (select student_id from students)
                ) 
            and ((select xxxxxxxx from students3)
                 %
-- 2131871222
 ref_3.student_id3)) as subq_2
      left join students as ref_5
      on ((ref_5.student_id <
-- 898955126
 (select ttt from students3)
              ) 
          and ((select xxxxxxxx from students3)
               <=
-- 81573850
 subq_2.c14))
    on (subq_2.c6 /
-- 1867299815
 ref_1.ttt)
where ((subq_0.c5 &&
-- 518774697
 ref_1.ttt) 
    and (ref_1.xxxxxxxx /
-- 1240156349
 VALUES
-- 205433364
(
        subq_0.c3))) 
  or (nullif(ref_1.ttt,
      ref_1.ttt) *
-- 1807181353
 ref_1.ttt)