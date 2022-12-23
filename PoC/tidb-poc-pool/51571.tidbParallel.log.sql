select  
  case when subq_0.c3 LIKE
-- 40360293
 null then subq_0.c5 else subq_0.c5 end
     as c0, 
  subq_0.c10 as c1, 
  subq_0.c11 as c2, 
  (select xxxxxxxx from students3)
     as c3, 
  subq_0.c8 as c4
from 
  (select  
        ref_1.student_id3 as c0, 
        VALUES
-- 132320548
(
          ref_1.student_id) as c1, 
        ref_1.student_id3 as c2, 
        ref_0.ttt as c3, 
        ref_1.student_id2 as c4, 
        coalesce(ref_0.student_id4,
          ref_1.student_id) as c5, 
        ref_1.student_id2 as c6, 
        ref_1.student_id as c7, 
        ref_0.ttt as c8, 
        ref_1.student_id as c9, 
        ref_1.student_id2 as c10, 
        ref_1.student_id as c11
      from 
        students3 as ref_0
          left join students as ref_1
          on (EXISTS (
              select  
                  ref_2.student_id4 as c0
                from 
                  students3 as ref_2
                where (1=1)))
      where ref_0.ttt is NULL) as subq_0
where LOCATE
-- 243929809
(
    subq_0.c3,
    NULLIF
-- 1137766877
(
      subq_0.c5,
      case when subq_0.c11 is NULL then subq_0.c3 else subq_0.c3 end
        )) =
-- 1706928570
 GREATEST
-- 984621133
(
    case when (select ttt from students3)
           *
-- 1205695480
 subq_0.c8 then case when (subq_0.c8 is NULL) 
          or (subq_0.c2 is NULL) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         else case when (subq_0.c8 is NULL) 
          or (subq_0.c2 is NULL) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         end
      ,
    nullif(BENCHMARK
-- 1374391529
(
        subq_0.c0,
        subq_0.c1),
      (select xxxxxxxx from students3)
        ))