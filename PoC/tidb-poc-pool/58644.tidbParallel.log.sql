select  
  nullif(subq_0.c23,
    subq_0.c21) as c0, 
  ref_1.student_id as c1, 
  subq_0.c24 as c2, 
  subq_0.c29 as c3, 
  23 as c4, 
  subq_0.c31 as c5, 
  ref_1.student_id3 as c6, 
  (select student_id4 from students3)
     as c7, 
  ref_1.student_id2 as c8, 
  subq_0.c20 as c9, 
  ref_1.student_id2 as c10, 
  subq_0.c18 as c11
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id3 as c1, 
          (select student_id4 from students3)
             as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id as c7, 
          56 as c8, 
          ref_0.student_id3 as c9, 
          ref_0.student_id as c10, 
          ref_0.student_id as c11, 
          76 as c12, 
          ref_0.student_id2 as c13, 
          ref_0.student_id3 as c14, 
          ref_0.student_id2 as c15, 
          ref_0.student_id3 as c16, 
          case when ref_0.student_id2 >
-- 1882987503
 null then ref_0.student_id else ref_0.student_id end
             as c17, 
          (select student_id3 from students)
             as c18, 
          ref_0.student_id2 as c19, 
          ref_0.student_id3 as c20, 
          ref_0.student_id2 as c21, 
          ref_0.student_id3 as c22, 
          case when (select ttt from students3)
                 &
-- 547305418
 (select xxxxxxxx from students3)
                 then ref_0.student_id2 else ref_0.student_id2 end
             as c23, 
          ref_0.student_id2 as c24, 
          ref_0.student_id as c25, 
          ref_0.student_id3 as c26, 
          ref_0.student_id2 as c27, 
          (select student_id3 from students)
             as c28, 
          9 as c29, 
          63 as c30, 
          ref_0.student_id3 as c31, 
          ref_0.student_id as c32, 
          ref_0.student_id2 as c33, 
          ref_0.student_id as c34, 
          ref_0.student_id2 as c35, 
          ref_0.student_id as c36
        from 
          students as ref_0
        where (1=1)) as subq_0
    right join students as ref_1
    on (subq_0.c35 = ref_1.student_id )
where nullif(nullif(case when null LIKE
-- 290654882
 subq_0.c25 then case when null /
-- 726973027
 null then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when null /
-- 726973027
 null then (select ttt from students3)
             else (select ttt from students3)
             end
           end
        ,
      LEFT
-- 1102623274
(
        subq_0.c33,
        VALUES
-- 1172657018
(
          subq_0.c15))),
    LEAST
-- 485164283
(
      null,
      subq_0.c3)) >=
-- 615643683
 subq_0.c29