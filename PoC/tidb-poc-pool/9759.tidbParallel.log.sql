select  
  subq_1.c3 as c0, 
  (select ttt from students3)
     as c1, 
  (select ttt from students3)
     as c2, 
  subq_1.c4 as c3, 
  subq_1.c1 as c4, 
  case when nullif(subq_1.c2,
        subq_1.c2) *
-- 527083155
 subq_1.c2 then subq_1.c0 else subq_1.c0 end
     as c5, 
  subq_1.c0 as c6, 
  69 as c7, 
  subq_1.c3 as c8, 
  subq_1.c4 as c9
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c8 as c1, 
        subq_0.c16 as c2, 
        case when EXISTS (
            select  
                ref_3.student_id2 as c0, 
                ref_3.student_id3 as c1
              from 
                students as ref_3
              where (1=1)) then subq_0.c14 else subq_0.c14 end
           as c3, 
        26 as c4
      from 
        (select  
              ref_1.ttt as c0, 
              ref_0.student_id4 as c1, 
              ref_1.ttt as c2, 
              ref_1.ttt as c3, 
              ref_0.student_id4 as c4, 
              ref_0.ttt as c5, 
              ref_1.ttt as c6, 
              ref_0.student_id4 as c7, 
              ref_0.xxxxxxxx as c8, 
              ref_0.student_id4 as c9, 
              ref_1.student_id4 as c10, 
              ref_0.ttt as c11, 
              ref_1.ttt as c12, 
              ref_0.student_id4 as c13, 
              ref_1.ttt as c14, 
              24 as c15, 
              ref_0.ttt as c16
            from 
              students3 as ref_0
                right join students3 as ref_1
                on (ref_0.xxxxxxxx is NULL)
            where EXISTS (
              select  
                  ref_2.student_id3 as c0, 
                  ref_1.student_id4 as c1, 
                  ref_2.student_id as c2, 
                  ref_0.student_id4 as c3, 
                  ref_0.xxxxxxxx as c4, 
                  (select xxxxxxxx from students3)
                     as c5, 
                  ref_1.xxxxxxxx as c6, 
                  ref_0.student_id4 as c7, 
                  ref_0.ttt as c8, 
                  ref_1.ttt as c9, 
                  ref_2.student_id3 as c10, 
                  ref_0.ttt as c11, 
                  ref_0.ttt as c12, 
                  ref_2.student_id3 as c13, 
                  90 as c14
                from 
                  students as ref_2
                where ref_2.student_id3 <
-- 721842339
 ref_1.student_id4)) as subq_0
      where (subq_0.c8 <>
-- 648774058
 VALUES
-- 1493143456
(
            subq_0.c8)) 
        and (subq_0.c8 LIKE
-- 1062057539
 subq_0.c9)) as subq_1
where subq_1.c1 *
-- 1373487512
 subq_1.c1