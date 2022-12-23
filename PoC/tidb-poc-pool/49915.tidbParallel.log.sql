select  
  case when ((MONTHNAME
-- 78900713
(
            subq_1.c0) MOD
-- 643212957
 subq_1.c0) 
        or ((select ttt from students3)
             XOR
-- 1533422750
 subq_1.c0)) 
      or ((1<>1)) then subq_0.c26 else subq_0.c26 end
     as c0, 
  coalesce(subq_0.c25,
    subq_0.c19) as c1, 
  subq_2.c0 as c2, 
  subq_0.c13 as c3, 
  subq_1.c0 as c4, 
  subq_0.c29 as c5, 
  (select student_id3 from students)
     as c6, 
  FIND_IN_SET
-- 579194364
(
    subq_1.c0,
    (select xxxxxxxx from students3)
      ) as c7, 
  subq_1.c0 as c8, 
  subq_1.c0 as c9, 
  subq_0.c21 as c10, 
  case when subq_1.c0 *
-- 948093345
 subq_1.c0 then 35 else 35 end
     as c11, 
  subq_1.c0 as c12, 
  coalesce(subq_0.c5,
    subq_0.c18) as c13
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id as c5, 
          11 as c6, 
          ref_0.student_id3 as c7, 
          ref_0.student_id as c8, 
          ref_0.student_id as c9, 
          ref_0.student_id2 as c10, 
          ref_0.student_id2 as c11, 
          ref_0.student_id as c12, 
          ref_0.student_id2 as c13, 
          ref_0.student_id2 as c14, 
          ref_0.student_id as c15, 
          ref_0.student_id2 as c16, 
          ref_0.student_id as c17, 
          ref_0.student_id3 as c18, 
          ref_0.student_id as c19, 
          ref_0.student_id as c20, 
          ref_0.student_id2 as c21, 
          ref_0.student_id as c22, 
          ref_0.student_id2 as c23, 
          ref_0.student_id as c24, 
          ref_0.student_id3 as c25, 
          ref_0.student_id3 as c26, 
          ref_0.student_id3 as c27, 
          ref_0.student_id2 as c28, 
          ref_0.student_id as c29, 
          ref_0.student_id3 as c30, 
          ref_0.student_id2 as c31
        from 
          students as ref_0
        where (69 %
-- 926987596
 (select xxxxxxxx from students3)
              ) 
          and (ref_0.student_id3 &&
-- 1217568547
 ref_0.student_id3)) as subq_0
    inner join (select  
            ref_1.xxxxxxxx as c0
          from 
            students3 as ref_1
          where ref_1.student_id4 &
-- 2091037287
 ref_1.student_id4) as subq_1
      left join (select  
            ref_2.student_id2 as c0
          from 
            students as ref_2
          where ref_2.student_id3 =
-- 310512686
 ref_2.student_id) as subq_2
      on (subq_2.c0 is not NULL)
    on (((subq_1.c0 is NULL) 
          or ((subq_0.c21 is not NULL) 
            or (null XOR
-- 1533422750
 subq_1.c0))) 
        and (subq_1.c0 <
-- 1570784101
 subq_0.c17))
where subq_0.c2 <
-- 2140634059
 case when case when subq_2.c0 OR
-- 772232728
 VALUES
-- 1446072831
(
            subq_1.c0) then (select ttt from students3)
           else (select ttt from students3)
           end
         >
-- 555201282
 subq_1.c0 then null else null end
    