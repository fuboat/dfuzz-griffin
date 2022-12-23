select  
  subq_0.c5 as c0
from 
  (select  
        ref_0.student_id4 as c0, 
        ref_2.student_id4 as c1, 
        ref_2.ttt as c2, 
        ref_1.ttt as c3, 
        (select student_id from students)
           as c4, 
        cot
-- 673620130
(
          (select xxxxxxxx from students3)
            ) as c5, 
        ref_1.ttt as c6
      from 
        students3 as ref_0
            inner join students3 as ref_1
            on (ref_0.xxxxxxxx is NULL)
          right join students3 as ref_2
            right join students as ref_3
            on (ref_2.ttt &&
-- 400889327
 ref_2.student_id4)
          on (EXISTS (
              select  
                  ref_3.student_id2 as c0, 
                  ref_2.ttt as c1, 
                  ref_2.student_id4 as c2, 
                  ref_3.student_id2 as c3, 
                  ref_1.ttt as c4
                from 
                  students as ref_4
                where (1<>1)))
      where ref_2.ttt |
-- 1007378125
 ref_3.student_id2) as subq_0
where ((case when (select xxxxxxxx from students3)
             |
-- 808697565
 subq_0.c1 then VALUES
-- 1677930180
(
          subq_0.c3) else VALUES
-- 1677930180
(
          subq_0.c3) end
         LIKE
-- 1821351989
 case when subq_0.c4 <=
-- 1909757532
 subq_0.c4 then null else null end
        ) 
    and (case when (1=1) then case when subq_0.c2 <=
-- 225040072
 subq_0.c4 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           else case when subq_0.c2 <=
-- 225040072
 subq_0.c4 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           end
         <
-- 157840563
 subq_0.c3)) 
  or (nullif(null,
      (select xxxxxxxx from students3)
        ) !=
-- 1522140470
 case when (((null >
-- 2123100731
 subq_0.c3) 
            and ((select ttt from students3)
                 &
-- 462166488
 subq_0.c0)) 
          or ((select xxxxxxxx from students3)
               ||
-- 784127156
 subq_0.c1)) 
        or ((subq_0.c5 is not NULL) 
          or (subq_0.c4 /
-- 1490865220
 subq_0.c0)) then case when ((EXISTS (
              select distinct 
                  subq_0.c2 as c0, 
                  subq_0.c5 as c1, 
                  (select student_id3 from students)
                     as c2, 
                  ref_5.ttt as c3, 
                  subq_0.c1 as c4, 
                  (select ttt from students3)
                     as c5, 
                  ref_5.ttt as c6, 
                  ref_5.xxxxxxxx as c7, 
                  subq_0.c6 as c8, 
                  subq_0.c2 as c9
                from 
                  students3 as ref_5
                where ref_5.xxxxxxxx >
-- 1556658347
 60)) 
            or ((subq_0.c2 !=
-- 647722663
 null) 
              or (null ||
-- 1365173136
 (select xxxxxxxx from students3)
                  ))) 
          and ((1<>1)) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         else case when ((EXISTS (
              select distinct 
                  subq_0.c2 as c0, 
                  subq_0.c5 as c1, 
                  (select student_id3 from students)
                     as c2, 
                  ref_5.ttt as c3, 
                  subq_0.c1 as c4, 
                  (select ttt from students3)
                     as c5, 
                  ref_5.ttt as c6, 
                  ref_5.xxxxxxxx as c7, 
                  subq_0.c6 as c8, 
                  subq_0.c2 as c9
                from 
                  students3 as ref_5
                where ref_5.xxxxxxxx >
-- 1556658347
 60)) 
            or ((subq_0.c2 !=
-- 647722663
 null) 
              or (null ||
-- 1365173136
 (select xxxxxxxx from students3)
                  ))) 
          and ((1<>1)) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         end
      )