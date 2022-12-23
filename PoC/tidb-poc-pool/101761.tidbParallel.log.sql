select  
  subq_0.c2 as c0, 
  subq_0.c0 as c1, 
  subq_0.c2 as c2, 
  subq_0.c0 as c3, 
  coalesce(subq_0.c2,
    70) as c4, 
  subq_0.c1 as c5, 
  subq_0.c2 as c6, 
  subq_0.c1 as c7, 
  case when (select xxxxxxxx from students3)
         *
-- 145847749
 (select student_id from students)
         then (select student_id3 from students)
       else (select student_id3 from students)
       end
     as c8, 
  subq_0.c0 as c9, 
  subq_0.c0 as c10, 
  subq_0.c2 as c11, 
  subq_0.c2 as c12, 
  subq_0.c0 as c13
from 
  (select  
        case when ((1<>1)) 
            or ((ref_2.student_id3 is NULL) 
              and (((1=1)) 
                or (ref_1.student_id2 <>
-- 1329044020
 ref_1.student_id2))) then ref_0.student_id4 else ref_0.student_id4 end
           as c0, 
        case when ref_0.xxxxxxxx OR
-- 1531673052
 ref_2.student_id2 then ref_0.student_id4 else ref_0.student_id4 end
           as c1, 
        ref_1.student_id2 as c2
      from 
        students3 as ref_0
            right join students as ref_1
            on (ref_0.student_id4 = ref_1.student_id )
          right join students as ref_2
          on (((ref_0.ttt is not NULL) 
                and (ref_0.xxxxxxxx XOR
-- 197854369
 ref_0.student_id4)) 
              and (EXISTS (
                select  
                    ref_2.student_id as c0, 
                    ref_1.student_id2 as c1
                  from 
                    students3 as ref_3
                  where 37 >
-- 377343408
 ref_3.xxxxxxxx)))
      where (ref_1.student_id is NULL) 
        or (ref_2.student_id3 is NULL)) as subq_0
where VALUES
-- 475607668
(
    subq_0.c2) OR
-- 1345912263
 case when nullif(UNCOMPRESSED_LENGTH
-- 222007025
(
          subq_0.c0),
        log
-- 1952594394
(
          (select ttt from students3)
            ,
          (select ttt from students3)
            )) OR
-- 1712266541
 subq_0.c1 then (select ttt from students3)
       else (select ttt from students3)
       end
    