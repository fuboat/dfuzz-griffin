select  
  subq_0.c2 as c0, 
  subq_0.c2 as c1, 
  subq_0.c0 as c2, 
  case when subq_0.c2 is not NULL then subq_0.c1 else subq_0.c1 end
     as c3, 
  subq_0.c1 as c4, 
  subq_0.c1 as c5, 
  subq_0.c2 as c6, 
  subq_0.c2 as c7, 
  case when ((subq_0.c2 <>
-- 1362332345
 null) 
        or ((1<>1))) 
      or (EXISTS (
        select  
            (select ttt from students3)
               as c0, 
            subq_0.c2 as c1
          from 
            students as ref_4
          where ref_4.student_id3 is not NULL)) then nullif(subq_0.c2,
      subq_0.c2) else nullif(subq_0.c2,
      subq_0.c2) end
     as c8, 
  subq_0.c2 as c9, 
  case when (1<>1) then subq_0.c0 else subq_0.c0 end
     as c10, 
  subq_0.c0 as c11, 
  subq_0.c2 as c12, 
  subq_0.c0 as c13, 
  subq_0.c0 as c14, 
  nullif(subq_0.c2,
    subq_0.c2) as c15
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_1.student_id2 as c1, 
        ref_1.student_id2 as c2
      from 
        students as ref_0
          left join students as ref_1
            left join students3 as ref_2
              left join students3 as ref_3
              on (ref_2.student_id4 = ref_3.student_id4 )
            on (ref_2.xxxxxxxx ^
-- 299296727
 ref_2.xxxxxxxx)
          on (ref_0.student_id = ref_1.student_id )
      where ref_2.ttt OR
-- 1099722045
 ref_2.ttt) as subq_0
where case when (ELT
-- 1054283507
(
          null,
          (select ttt from students3)
            ) =
-- 2014020105
 (select xxxxxxxx from students3)
          ) 
      and ((subq_0.c1 >=
-- 621795933
 subq_0.c2) 
        or (null ||
-- 1307213474
 (select ttt from students3)
            )) then case when ((select xxxxxxxx from students3)
             >
-- 145007311
 subq_0.c2) 
        and (VALUES
-- 980203575
(
            subq_0.c2) is NULL) then null else null end
       else case when ((select xxxxxxxx from students3)
             >
-- 145007311
 subq_0.c2) 
        and (VALUES
-- 980203575
(
            subq_0.c2) is NULL) then null else null end
       end
     |
-- 1715845809
 null