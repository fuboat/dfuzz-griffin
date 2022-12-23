select  
  case when subq_0.c0 >
-- 2024673937
 case when null |
-- 2082204601
 null then case when ((select xxxxxxxx from students3)
                 =
-- 2107830682
 (select xxxxxxxx from students3)
                ) 
            and ((null &
-- 58741015
 subq_0.c0) 
              and ((select ttt from students3)
                   %
-- 1208507882
 null)) then case when EXISTS (
              select  
                  subq_0.c0 as c0
                from 
                  students as ref_4
                where ref_4.student_id is NULL) then null else null end
             else case when EXISTS (
              select  
                  subq_0.c0 as c0
                from 
                  students as ref_4
                where ref_4.student_id is NULL) then null else null end
             end
           else case when ((select xxxxxxxx from students3)
                 =
-- 2107830682
 (select xxxxxxxx from students3)
                ) 
            and ((null &
-- 58741015
 subq_0.c0) 
              and ((select ttt from students3)
                   %
-- 1208507882
 null)) then case when EXISTS (
              select  
                  subq_0.c0 as c0
                from 
                  students as ref_4
                where ref_4.student_id is NULL) then null else null end
             else case when EXISTS (
              select  
                  subq_0.c0 as c0
                from 
                  students as ref_4
                where ref_4.student_id is NULL) then null else null end
             end
           end
         then subq_0.c0 else subq_0.c0 end
     as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  subq_0.c0 as c8, 
  subq_0.c0 as c9, 
  subq_0.c0 as c10, 
  58 as c11, 
  subq_0.c0 as c12, 
  subq_0.c0 as c13, 
  subq_0.c0 as c14
from 
  (select  
        SHA2
-- 617436554
(
          ref_3.xxxxxxxx,
          ref_1.ttt) as c0
      from 
        students as ref_0
            right join students3 as ref_1
              inner join students as ref_2
              on (ref_1.xxxxxxxx MOD
-- 1546711646
 ref_1.ttt)
            on (ref_1.xxxxxxxx /
-- 1522008328
 ref_1.ttt)
          right join students3 as ref_3
          on ((1=1))
      where VALUES
-- 601034683
(
          ref_0.student_id) OR
-- 1914891902
 ref_0.student_id3) as subq_0
where (select xxxxxxxx from students3)
     *
-- 1640002429
 subq_0.c0