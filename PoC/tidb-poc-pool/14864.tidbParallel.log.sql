select  
  subq_1.c2 as c0, 
  ref_2.student_id3 as c1, 
  case when null ||
-- 1622453485
 subq_1.c2 then ref_2.student_id3 else ref_2.student_id3 end
     as c2, 
  subq_1.c2 as c3, 
  subq_1.c2 as c4, 
  subq_1.c0 as c5, 
  subq_1.c1 as c6, 
  ref_2.student_id3 as c7, 
  subq_1.c1 as c8, 
  case when subq_1.c2 is not NULL then ref_2.student_id3 else ref_2.student_id3 end
     as c9, 
  ref_2.student_id as c10, 
  subq_1.c1 as c11, 
  ref_2.student_id2 as c12, 
  ref_2.student_id3 as c13, 
  subq_1.c2 as c14
from 
  (select  
          72 as c0, 
          subq_0.c2 as c1, 
          subq_0.c1 as c2
        from 
          (select  
                ref_0.xxxxxxxx as c0, 
                ref_0.ttt as c1, 
                ref_0.student_id4 as c2, 
                ref_0.xxxxxxxx as c3
              from 
                students3 as ref_0
              where ref_0.student_id4 is not NULL) as subq_0
        where (subq_0.c3 XOR
-- 1983971853
 subq_0.c2) 
          or (EXISTS (
            select  
                ref_1.student_id3 as c0
              from 
                students as ref_1
              where (subq_0.c3 &
-- 1883490248
 subq_0.c0) 
                or ((subq_0.c1 ||
-- 454850215
 subq_0.c3) 
                  and ((select xxxxxxxx from students3)
                       <
-- 2042744428
 subq_0.c3))))) as subq_1
    left join students as ref_2
    on ((1<>1))
where ((case when null >
-- 555201282
 (select ttt from students3)
             then json_object
-- 1662207203
(
          subq_1.c1,
          subq_1.c2) else json_object
-- 1662207203
(
          subq_1.c1,
          subq_1.c2) end
         AND
-- 1274307021
 coalesce(VALUES
-- 892971750
(
          subq_1.c2),
        case when (1<>1) then case when (select xxxxxxxx from students3)
                 AND
-- 1758934158
 subq_1.c2 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when (select xxxxxxxx from students3)
                 AND
-- 1758934158
 subq_1.c2 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
          )) 
    or (case when ((subq_1.c2 is not NULL) 
            and (1 OR
-- 2015300301
 ref_2.student_id3)) 
          or (subq_1.c2 |
-- 1694518525
 subq_1.c2) then null else null end
         |
-- 1997343155
 subq_1.c0)) 
  and (subq_1.c2 &&
-- 446255756
 ATAN2
-- 2031839550
(
      subq_1.c2,
      subq_1.c0))