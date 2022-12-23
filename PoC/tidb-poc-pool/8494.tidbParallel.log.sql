select  
  coalesce(subq_0.c0,
    concat
-- 1464355903
(
      coalesce(case when subq_0.c1 =
-- 1070575321
 subq_0.c1 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ,
        (select xxxxxxxx from students3)
          ),
      subq_1.c1)) as c0, 
  subq_0.c2 as c1, 
  subq_1.c9 as c2
from 
  (select  
          ref_0.ttt as c0, 
          ref_0.ttt as c1, 
          12 as c2
        from 
          students3 as ref_0
        where ref_0.student_id4 MOD
-- 1877565100
 null) as subq_0
    right join (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id2 as c1, 
          59 as c2, 
          ref_1.student_id2 as c3, 
          ref_1.student_id as c4, 
          ref_1.student_id2 as c5, 
          case when ref_1.student_id2 is NULL then ref_1.student_id else ref_1.student_id end
             as c6, 
          ref_1.student_id as c7, 
          ref_1.student_id2 as c8, 
          ref_1.student_id2 as c9, 
          ref_1.student_id2 as c10, 
          ref_1.student_id3 as c11, 
          ref_1.student_id2 as c12, 
          ref_1.student_id3 as c13, 
          ref_1.student_id as c14, 
          (select student_id4 from students3)
             as c15, 
          ref_1.student_id2 as c16, 
          ref_1.student_id3 as c17, 
          (select student_id3 from students)
             as c18
        from 
          students as ref_1
        where ref_1.student_id %
-- 149798315
 (select ttt from students3)
            ) as subq_1
    on ((select xxxxxxxx from students3)
           <=
-- 1665947468
 (select ttt from students3)
          )
where VALUES
-- 2070199088
(
    subq_1.c6) <=
-- 1143408282
 subq_0.c1