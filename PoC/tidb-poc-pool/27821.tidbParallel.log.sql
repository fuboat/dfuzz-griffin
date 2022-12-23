select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  coalesce(subq_0.c1,
    subq_0.c1) as c2, 
  subq_0.c3 as c3, 
  85 as c4, 
  subq_0.c6 as c5, 
  subq_0.c6 as c6, 
  subq_0.c6 as c7, 
  31 as c8, 
  subq_0.c3 as c9, 
  subq_0.c6 as c10
from 
  (select  
        ref_1.student_id4 as c0, 
        ref_1.xxxxxxxx as c1, 
        ref_3.student_id3 as c2, 
        ref_1.ttt as c3, 
        ref_3.student_id2 as c4, 
        ref_0.student_id4 as c5, 
        case when ref_3.student_id3 is not NULL then ref_2.student_id else ref_2.student_id end
           as c6
      from 
        students3 as ref_0
          inner join students3 as ref_1
            right join students as ref_2
              right join students as ref_3
              on (ref_2.student_id2 = ref_3.student_id )
            on (ref_2.student_id is not NULL)
          on (ref_0.student_id4 = ref_3.student_id )
      where ((ref_1.ttt *
-- 102792423
 ref_0.ttt) 
          or (EXISTS (
            select  
                ref_4.student_id2 as c0, 
                ref_0.student_id4 as c1, 
                ref_4.student_id3 as c2, 
                ref_2.student_id3 as c3, 
                ref_4.student_id3 as c4, 
                ref_3.student_id as c5, 
                ref_2.student_id3 as c6, 
                ref_0.xxxxxxxx as c7, 
                ref_3.student_id3 as c8, 
                ref_1.ttt as c9, 
                ref_2.student_id as c10, 
                51 as c11
              from 
                students as ref_4
              where ref_2.student_id is not NULL))) 
        or (nullif(ref_1.xxxxxxxx,
            ref_1.xxxxxxxx) <
-- 1600371097
 null)) as subq_0
where JSON_STORAGE_SIZE
-- 1851301382
(
    VALUES
-- 507139204
(
      subq_0.c5)) XOR
-- 7297277
 subq_0.c3