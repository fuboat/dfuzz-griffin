select  
  case when subq_0.c5 |
-- 657994585
 subq_0.c7 then subq_0.c6 else subq_0.c6 end
     as c0, 
  subq_0.c3 as c1, 
  (select student_id from students)
     as c2, 
  case when (1=1) then subq_0.c4 else subq_0.c4 end
     as c3, 
  subq_0.c4 as c4, 
  CEIL
-- 1047924304
(
    subq_0.c7) as c5, 
  subq_0.c6 as c6, 
  subq_0.c1 as c7, 
  95 as c8, 
  subq_0.c6 as c9, 
  (select xxxxxxxx from students3)
     as c10, 
  coalesce(subq_0.c3,
    99) as c11, 
  case when EXISTS (
      select  
          ref_2.student_id2 as c0, 
          (select student_id from students)
             as c1, 
          ref_2.student_id3 as c2, 
          subq_0.c4 as c3, 
          ref_2.student_id2 as c4, 
          ref_2.student_id3 as c5, 
          subq_0.c0 as c6, 
          PERIOD_DIFF
-- 1328193944
(
            subq_0.c2,
            subq_0.c4) as c7, 
          ref_2.student_id as c8, 
          (select ttt from students3)
             as c9, 
          ref_2.student_id as c10, 
          ref_2.student_id as c11, 
          ref_2.student_id as c12, 
          ref_2.student_id3 as c13, 
          subq_0.c3 as c14, 
          ref_2.student_id as c15, 
          subq_0.c7 as c16, 
          subq_0.c7 as c17, 
          ref_2.student_id3 as c18, 
          subq_0.c6 as c19, 
          subq_0.c0 as c20, 
          subq_0.c8 as c21, 
          ref_2.student_id2 as c22
        from 
          students as ref_2
        where (1=1)) then subq_0.c3 else subq_0.c3 end
     as c12
from 
  (select  
        CONCAT_WS
-- 398549887
(
          ref_0.student_id,
          (select xxxxxxxx from students3)
            ) as c0, 
        66 as c1, 
        ref_0.student_id2 as c2, 
        ref_1.student_id as c3, 
        (select ttt from students3)
           as c4, 
        ref_0.student_id as c5, 
        ref_0.student_id as c6, 
        case when null !=
-- 1881346364
 (select xxxxxxxx from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           as c7, 
        ref_1.student_id3 as c8, 
        ref_0.student_id as c9
      from 
        students as ref_0
          left join students as ref_1
          on ((select xxxxxxxx from students3)
                 AND
-- 174542394
 90)
      where case when ref_1.student_id3 OR
-- 1326254146
 (select ttt from students3)
               then 63 else 63 end
           MOD
-- 487609464
 VALUES
-- 1146405071
(
          ref_1.student_id3)) as subq_0
where ((subq_0.c6 ||
-- 726857769
 subq_0.c7) 
    or (subq_0.c0 /
-- 1351426360
 nullif(subq_0.c7,
        subq_0.c0))) 
  or (((subq_0.c7 =
-- 1221216242
 subq_0.c5) 
      and (subq_0.c0 !=
-- 1221098605
 subq_0.c4)) 
    and (subq_0.c3 is not NULL))