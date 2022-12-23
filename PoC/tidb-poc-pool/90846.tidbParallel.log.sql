select  
  WEEK
-- 734727551
(
    COALESCE
-- 1943550446
(
      subq_0.c10,
      subq_0.c7),
    98) as c0
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id3 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id3 as c4, 
          ref_0.student_id3 as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id2 as c7, 
          ref_0.student_id2 as c8, 
          ref_0.student_id2 as c9, 
          ref_0.student_id2 as c10, 
          ref_0.student_id2 as c11, 
          ref_0.student_id as c12, 
          ref_0.student_id3 as c13, 
          ref_0.student_id2 as c14, 
          ref_0.student_id as c15, 
          ref_0.student_id2 as c16, 
          ref_0.student_id3 as c17
        from 
          students as ref_0
        where ref_0.student_id is not NULL) as subq_0
    right join (select  
          ref_4.ttt as c0
        from 
          students3 as ref_1
              left join students as ref_2
              on (EXISTS (
                  select  
                      ref_1.ttt as c0, 
                      ref_1.ttt as c1, 
                      ref_3.student_id4 as c2, 
                      (select student_id3 from students)
                         as c3, 
                      ref_1.student_id4 as c4, 
                      ref_3.student_id4 as c5, 
                      ref_2.student_id2 as c6, 
                      ref_1.student_id4 as c7, 
                      ref_2.student_id2 as c8, 
                      ref_2.student_id2 as c9, 
                      ref_1.student_id4 as c10, 
                      ref_1.ttt as c11
                    from 
                      students3 as ref_3
                    where ref_3.student_id4 is NULL))
            inner join students3 as ref_4
            on (null MOD
-- 842898927
 ref_4.xxxxxxxx)
        where 60 is NULL) as subq_1
    on (subq_0.c8 |
-- 1098809452
 (select xxxxxxxx from students3)
          )
where (subq_1.c0 <
-- 785915741
 case when subq_0.c15 is not NULL then case when (select xxxxxxxx from students3)
             /
-- 350091751
 subq_0.c2 then VALUES
-- 952011763
(
          subq_1.c0) else VALUES
-- 952011763
(
          subq_1.c0) end
         else case when (select xxxxxxxx from students3)
             /
-- 350091751
 subq_0.c2 then VALUES
-- 952011763
(
          subq_1.c0) else VALUES
-- 952011763
(
          subq_1.c0) end
         end
      ) 
  or ((subq_1.c0 *
-- 1198335280
 subq_0.c5) 
    and ((select xxxxxxxx from students3)
         |
-- 1518749253
 subq_1.c0))