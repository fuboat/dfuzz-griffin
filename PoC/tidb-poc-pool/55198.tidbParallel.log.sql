select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  case when EXISTS (
      select  
          subq_0.c0 as c0
        from 
          students as ref_4
        where (select ttt from students3)
             |
-- 956188387
 null) then case when (decode
-- 1400116114
(
            56,
            (select xxxxxxxx from students3)
              ) XOR
-- 1129656473
 (select ttt from students3)
            ) 
        or (subq_0.c0 *
-- 2144797622
 subq_0.c0) then subq_0.c0 else subq_0.c0 end
       else case when (decode
-- 1400116114
(
            56,
            (select xxxxxxxx from students3)
              ) XOR
-- 1129656473
 (select ttt from students3)
            ) 
        or (subq_0.c0 *
-- 2144797622
 subq_0.c0) then subq_0.c0 else subq_0.c0 end
       end
     as c7, 
  subq_0.c0 as c8, 
  subq_0.c0 as c9, 
  subq_0.c0 as c10
from 
  (select  
        ref_0.student_id2 as c0
      from 
        students as ref_0
              left join students3 as ref_1
              on (ref_0.student_id2 = ref_1.student_id4 )
            inner join students3 as ref_2
            on (ref_0.student_id3 = ref_2.student_id4 )
          right join students as ref_3
          on (ref_1.ttt AND
-- 450905597
 ref_1.ttt)
      where VALUES
-- 2074278023
(
          ref_2.ttt) >
-- 897347940
 ref_1.ttt) as subq_0
where (radians
-- 1981590635
(
      (select xxxxxxxx from students3)
        ) /
-- 626385313
 subq_0.c0) 
  and (subq_0.c0 is NULL)