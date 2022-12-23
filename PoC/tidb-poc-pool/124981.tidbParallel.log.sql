select  
  subq_0.c0 as c0
from 
  (select  
          case when (ref_0.xxxxxxxx LIKE
-- 1034941247
 ref_0.xxxxxxxx) 
              or (ref_0.xxxxxxxx AND
-- 263847379
 (select ttt from students3)
                  ) then ref_0.student_id4 else ref_0.student_id4 end
             as c0, 
          ref_0.student_id4 as c1, 
          ref_0.xxxxxxxx as c2
        from 
          students3 as ref_0
        where EXISTS (
          select  
              ref_0.ttt as c0, 
              ref_1.student_id2 as c1, 
              ref_1.student_id as c2, 
              ref_0.xxxxxxxx as c3, 
              ref_0.ttt as c4, 
              ref_0.ttt as c5, 
              ref_1.student_id2 as c6, 
              ref_0.ttt as c7, 
              ref_0.xxxxxxxx as c8, 
              ref_1.student_id3 as c9, 
              ref_0.ttt as c10, 
              ref_1.student_id as c11, 
              (select xxxxxxxx from students3)
                 as c12, 
              ref_0.ttt as c13, 
              ref_1.student_id as c14, 
              ref_1.student_id2 as c15, 
              ref_0.student_id4 as c16
            from 
              students as ref_1
            where ref_0.ttt ^
-- 1141010563
 ref_0.ttt)) as subq_0
    left join students as ref_2
    on (subq_0.c1 = ref_2.student_id )
where (subq_0.c2 ||
-- 1715845809
 case when (1=1) then nullif(case when (subq_0.c1 %
-- 1999112340
 (select ttt from students3)
                ) 
            and ((select student_id3 from students)
                 is not NULL) then VALUES
-- 979139883
(
            subq_0.c1) else VALUES
-- 979139883
(
            subq_0.c1) end
          ,
        (select ttt from students3)
          ) else nullif(case when (subq_0.c1 %
-- 1999112340
 (select ttt from students3)
                ) 
            and ((select student_id3 from students)
                 is not NULL) then VALUES
-- 979139883
(
            subq_0.c1) else VALUES
-- 979139883
(
            subq_0.c1) end
          ,
        (select ttt from students3)
          ) end
      ) 
  or (ref_2.student_id2 is NULL)