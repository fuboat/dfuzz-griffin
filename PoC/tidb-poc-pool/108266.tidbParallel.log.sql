select  
  subq_0.c0 as c0, 
  (select student_id4 from students3)
     as c1
from 
  (select  
        ref_0.student_id as c0
      from 
        students as ref_0
          right join students as ref_1
          on (ref_0.student_id = ref_1.student_id )
      where (nullif(null,
            null) XOR
-- 991156615
 (select ttt from students3)
            ) 
        or (JSON_MERGE_PRESERVE
-- 1156139885
(
            (select ttt from students3)
              ,
            ref_1.student_id3) >=
-- 7937732
 (select xxxxxxxx from students3)
            )) as subq_0
where case when EXISTS (
      select  
          ref_3.student_id4 as c0
        from 
          students as ref_2
            left join students3 as ref_3
            on (ref_2.student_id = ref_3.student_id4 )
        where (1=1)) then subq_0.c0 else subq_0.c0 end
     =
-- 1469269022
 ABS
-- 176802398
(
    PERIOD_ADD
-- 488406422
(
      INSTR
-- 377312684
(
        subq_0.c0,
        (select xxxxxxxx from students3)
          ),
      VALUES
-- 1882417411
(
        subq_0.c0)))