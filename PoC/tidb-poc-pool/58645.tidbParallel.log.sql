select  
  ref_4.student_id4 as c0, 
  subq_0.c0 as c1, 
  (select student_id2 from students)
     as c2, 
  ref_0.student_id as c3, 
  nullif((select student_id3 from students)
      ,
    (select student_id4 from students3)
      ) as c4, 
  ref_4.student_id4 as c5, 
  ref_4.xxxxxxxx as c6, 
  subq_0.c0 as c7
from 
  students as ref_0
    left join (select  
            ref_2.student_id as c0
          from 
            students3 as ref_1
              inner join students as ref_2
                inner join students3 as ref_3
                on (ref_2.student_id3 = ref_3.student_id4 )
              on (ref_2.student_id2 is not NULL)
          where ref_1.xxxxxxxx *
-- 1385303635
 ref_1.xxxxxxxx) as subq_0
      inner join students3 as ref_4
      on (ref_4.ttt ^
-- 370691142
 ref_4.xxxxxxxx)
    on (ref_0.student_id <>
-- 1395951636
 ref_4.ttt)
where encode
-- 250949458
(
    character_length
-- 1534439542
(
      VALUES
-- 20118013
(
        ref_4.ttt)),
    ref_4.ttt) <>
-- 756777123
 ref_0.student_id