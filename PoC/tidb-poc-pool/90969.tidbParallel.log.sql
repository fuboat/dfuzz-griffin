select  
  case when (null <>
-- 1967681095
 case when null &
-- 1036140795
 subq_0.c0 then case when EXISTS (
              select  
                  subq_0.c0 as c0
                from 
                  students3 as ref_2
                where (null <=
-- 711845894
 ref_2.xxxxxxxx) 
                  or (ref_2.xxxxxxxx &
-- 855636226
 subq_0.c3)) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when EXISTS (
              select  
                  subq_0.c0 as c0
                from 
                  students3 as ref_2
                where (null <=
-- 711845894
 ref_2.xxxxxxxx) 
                  or (ref_2.xxxxxxxx &
-- 855636226
 subq_0.c3)) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
          ) 
      or (subq_0.c0 is not NULL) then subq_0.c3 else subq_0.c3 end
     as c0, 
  case when EXISTS (
      select  
          subq_0.c3 as c0, 
          ref_3.ttt as c1, 
          ref_3.xxxxxxxx as c2, 
          subq_0.c0 as c3, 
          ref_3.ttt as c4, 
          ref_3.student_id4 as c5, 
          subq_0.c3 as c6
        from 
          students3 as ref_3
        where (ref_3.xxxxxxxx LIKE
-- 733053144
 ref_3.ttt) 
          and (subq_0.c1 ^
-- 738393740
 ref_3.student_id4)) then subq_0.c0 else subq_0.c0 end
     as c1, 
  subq_0.c3 as c2, 
  subq_0.c2 as c3, 
  subq_0.c2 as c4, 
  subq_0.c2 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  subq_0.c2 as c8, 
  case when RIGHT
-- 1322510069
(
        (select xxxxxxxx from students3)
          ,
        case when subq_0.c1 is not NULL then null else null end
          ) =
-- 195740084
 subq_0.c3 then subq_0.c2 else subq_0.c2 end
     as c9, 
  subq_0.c3 as c10
from 
  (select  
        (select student_id from students)
           as c0, 
        ref_0.student_id3 as c1, 
        ref_1.student_id4 as c2, 
        ref_1.ttt as c3
      from 
        students as ref_0
          left join students3 as ref_1
          on ((ref_1.ttt =
-- 476667372
 ref_1.ttt) 
              or (ref_1.xxxxxxxx XOR
-- 553160358
 (select ttt from students3)
                  ))
      where (1=1)) as subq_0
where case when subq_0.c3 |
-- 606199759
 case when (subq_0.c2 OR
-- 826047641
 subq_0.c1) 
          and (subq_0.c3 |
-- 586235379
 subq_0.c3) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         then null else null end
     ||
-- 2030449291
 VALUES
-- 2070199088
(
    subq_0.c0)