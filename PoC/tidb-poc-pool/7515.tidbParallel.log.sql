select  
  3 as c0, 
  case when 64 is NULL then subq_0.c0 else subq_0.c0 end
     as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  subq_0.c0 as c8, 
  BIN
-- 915711850
(
    ATAN
-- 1030313563
(
      coalesce((select ttt from students3)
          ,
        (select ttt from students3)
          ),
      reverse
-- 866446832
(
        (select xxxxxxxx from students3)
          ))) as c9, 
  subq_0.c0 as c10, 
  subq_0.c0 as c11
from 
  (select  
        ref_0.student_id3 as c0
      from 
        students as ref_0
            right join students3 as ref_1
            on (ref_0.student_id3 /
-- 213975407
 (select student_id from students)
                  )
          inner join students as ref_2
          on (ref_1.student_id4 is NULL)
      where ref_0.student_id is NULL) as subq_0
where (case when case when (select xxxxxxxx from students3)
               <>
-- 588219756
 null then (select ttt from students3)
             else (select ttt from students3)
             end
           <=
-- 1494613810
 (select xxxxxxxx from students3)
           then case when subq_0.c0 is not NULL then null else null end
         else case when subq_0.c0 is not NULL then null else null end
         end
       *
-- 1760243555
 coalesce((select ttt from students3)
        ,
      VALUES
-- 298662559
(
        subq_0.c0))) 
  and (subq_0.c0 is NULL)