select  
  ref_2.ttt as c0, 
  JSON_REMOVE
-- 1851301382
(
    subq_2.c6,
    ref_2.xxxxxxxx) as c1, 
  ref_2.xxxxxxxx as c2, 
  subq_2.c0 as c3
from 
  (select  
              ref_0.student_id4 as c0, 
              ref_0.ttt as c1, 
              ref_0.xxxxxxxx as c2, 
              ref_0.xxxxxxxx as c3
            from 
              students3 as ref_0
            where ref_0.xxxxxxxx is not NULL) as subq_0
        inner join (select  
              ref_1.student_id as c0, 
              ref_1.student_id3 as c1, 
              5 as c2, 
              ref_1.student_id2 as c3, 
              ref_1.student_id2 as c4, 
              ref_1.student_id3 as c5, 
              ref_1.student_id2 as c6, 
              ref_1.student_id as c7, 
              ref_1.student_id2 as c8, 
              ref_1.student_id3 as c9, 
              ref_1.student_id as c10, 
              ref_1.student_id as c11, 
              ref_1.student_id as c12
            from 
              students as ref_1
            where (((1=1)) 
                or (ref_1.student_id3 is NULL)) 
              or ((select xxxxxxxx from students3)
                   MOD
-- 1981451587
 (select ttt from students3)
                  )) as subq_1
        on (37 %
-- 331053297
 subq_1.c10)
      inner join students3 as ref_2
      on ((subq_1.c5 is not NULL) 
          and (ref_2.ttt !=
-- 228756837
 ref_2.ttt))
    left join (select  
          ref_3.student_id2 as c0, 
          (select xxxxxxxx from students3)
             as c1, 
          ref_3.student_id2 as c2, 
          ref_3.student_id2 as c3, 
          ref_3.student_id3 as c4, 
          ref_3.student_id3 as c5, 
          SHA1
-- 1922505523
(
            (select ttt from students3)
              ) as c6
        from 
          students as ref_3
        where (select ttt from students3)
             ^
-- 1498921849
 null) as subq_2
    on (ref_2.xxxxxxxx = subq_2.c1 )
where VALUES
-- 1972418881
(
    subq_2.c5) MOD
-- 120027587
 case when subq_2.c6 is NULL then case when subq_1.c6 <
-- 1387508863
 subq_0.c1 then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       else case when subq_1.c6 <
-- 1387508863
 subq_0.c1 then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       end
    