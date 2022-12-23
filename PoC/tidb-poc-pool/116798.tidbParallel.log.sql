select  
  subq_1.c0 as c0, 
  subq_1.c0 as c1, 
  subq_1.c0 as c2, 
  subq_1.c0 as c3, 
  case when (1=1) then subq_1.c0 else subq_1.c0 end
     as c4, 
  subq_1.c0 as c5, 
  RAND
-- 484698506
(
    36) as c6
from 
  (select  
        ref_2.student_id2 as c0
      from 
        (select  
                ref_0.student_id4 as c0, 
                ref_0.student_id4 as c1, 
                ref_0.xxxxxxxx as c2
              from 
                students3 as ref_0
              where (ref_0.student_id4 &
-- 56054364
 (select xxxxxxxx from students3)
                    ) 
                or (ref_0.xxxxxxxx OR
-- 1653754212
 ref_0.student_id4)) as subq_0
          inner join students as ref_1
              left join students as ref_2
              on ((select ttt from students3)
                     MOD
-- 1870359979
 (select ttt from students3)
                    )
            right join students as ref_3
            on (ref_1.student_id = ref_3.student_id )
          on (ref_3.student_id2 LIKE
-- 461669460
 subq_0.c2)
      where subq_0.c0 &&
-- 1885699776
 case when subq_0.c2 ^
-- 133164871
 subq_0.c2 then null else null end
          ) as subq_1
where case when (((1=1)) 
        and ((select ttt from students3)
             =
-- 270683403
 (select ttt from students3)
            )) 
      or ((select xxxxxxxx from students3)
           >=
-- 557867750
 case when subq_1.c0 *
-- 1746719224
 (select xxxxxxxx from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ) then coalesce(null,
      VALUES
-- 1472745083
(
        subq_1.c0)) else coalesce(null,
      VALUES
-- 1472745083
(
        subq_1.c0)) end
     >
-- 717637040
 subq_1.c0