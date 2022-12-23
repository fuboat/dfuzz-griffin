select  
  JSON_ARRAY
-- 457955642
(
    subq_1.c0,
    subq_1.c3) as c0, 
  subq_1.c3 as c1, 
  (select student_id3 from students)
     as c2, 
  subq_1.c0 as c3, 
  subq_1.c3 as c4, 
  subq_1.c0 as c5, 
  subq_1.c1 as c6
from 
  (select  
        ref_0.ttt as c0, 
        subq_0.c4 as c1, 
        ref_0.xxxxxxxx as c2, 
        subq_0.c1 as c3
      from 
        students3 as ref_0
          right join (select  
                ref_1.xxxxxxxx as c0, 
                ref_1.ttt as c1, 
                ref_1.ttt as c2, 
                33 as c3, 
                ref_1.xxxxxxxx as c4
              from 
                students3 as ref_1
              where (((ref_1.student_id4 is NULL) 
                    or (ref_1.ttt =
-- 1729220534
 ref_1.ttt)) 
                  and (ref_1.ttt is not NULL)) 
                or (ref_1.ttt is not NULL)) as subq_0
          on ((subq_0.c3 >=
-- 702293998
 ref_0.student_id4) 
              or (subq_0.c3 >
-- 2003138401
 subq_0.c1))
      where subq_0.c0 ||
-- 1876528520
 subq_0.c3) as subq_1
where case when subq_1.c2 is NULL then coalesce(case when subq_1.c0 &
-- 803819616
 (select student_id from students)
             then case when subq_1.c1 !=
-- 358264653
 97 then (select student_id4 from students3)
             else (select student_id4 from students3)
             end
           else case when subq_1.c1 !=
-- 358264653
 97 then (select student_id4 from students3)
             else (select student_id4 from students3)
             end
           end
        ,
      case when (100 &&
-- 687584422
 subq_1.c0) 
          and (subq_1.c1 OR
-- 1750221085
 subq_1.c0) then VALUES
-- 1721962591
(
          subq_1.c2) else VALUES
-- 1721962591
(
          subq_1.c2) end
        ) else coalesce(case when subq_1.c0 &
-- 803819616
 (select student_id from students)
             then case when subq_1.c1 !=
-- 358264653
 97 then (select student_id4 from students3)
             else (select student_id4 from students3)
             end
           else case when subq_1.c1 !=
-- 358264653
 97 then (select student_id4 from students3)
             else (select student_id4 from students3)
             end
           end
        ,
      case when (100 &&
-- 687584422
 subq_1.c0) 
          and (subq_1.c1 OR
-- 1750221085
 subq_1.c0) then VALUES
-- 1721962591
(
          subq_1.c2) else VALUES
-- 1721962591
(
          subq_1.c2) end
        ) end
     =
-- 618707099
 (select student_id4 from students3)
    