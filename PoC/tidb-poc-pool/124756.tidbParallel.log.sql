select  
  (select student_id from students)
     as c0, 
  nullif(subq_0.c0,
    subq_1.c6) as c1, 
  case when (EXISTS (
        select  
            subq_0.c0 as c0, 
            subq_0.c0 as c1
          from 
            students3 as ref_7
          where ref_7.xxxxxxxx <>
-- 576897007
 subq_1.c7)) 
      and (subq_1.c7 XOR
-- 1869050415
 null) then subq_0.c0 else subq_0.c0 end
     as c2, 
  subq_0.c0 as c3, 
  44 as c4
from 
  (select  
          ref_0.student_id2 as c0
        from 
          students as ref_0
        where ref_0.student_id2 LIKE
-- 1714066612
 null) as subq_0
    left join (select  
          ref_2.student_id2 as c0, 
          ref_4.ttt as c1, 
          ref_4.xxxxxxxx as c2, 
          ref_1.student_id as c3, 
          case when (EXISTS (
                select  
                    ref_6.student_id as c0
                  from 
                    students as ref_6
                  where (ref_6.student_id2 is NULL) 
                    and (ref_3.ttt <=
-- 285884625
 ref_1.student_id3))) 
              and (ref_3.xxxxxxxx *
-- 1174429643
 (select xxxxxxxx from students3)
                  ) then ref_3.ttt else ref_3.ttt end
             as c4, 
          ref_2.student_id3 as c5, 
          ref_4.student_id4 as c6, 
          ref_4.ttt as c7, 
          ref_5.student_id as c8, 
          ref_3.student_id4 as c9, 
          ref_4.ttt as c10
        from 
          students as ref_1
              inner join students as ref_2
              on (ref_2.student_id2 |
-- 43383731
 null)
            inner join students3 as ref_3
              right join students3 as ref_4
                right join students as ref_5
                on (ref_4.xxxxxxxx ||
-- 464563928
 ref_4.xxxxxxxx)
              on (ref_4.xxxxxxxx OR
-- 1055096860
 ref_3.ttt)
            on (96 <>
-- 1379951751
 ref_3.ttt)
        where (ref_1.student_id3 >=
-- 202236076
 ref_3.student_id4) 
          or (ref_3.xxxxxxxx ^
-- 364480337
 ref_2.student_id)) as subq_1
    on (subq_0.c0 is NULL)
where VALUES
-- 2117527977
(
    subq_1.c1) /
-- 1062526110
 subq_1.c2