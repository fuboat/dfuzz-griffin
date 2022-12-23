select  
  (select student_id2 from students)
     as c0, 
  JSON_QUOTE
-- 1255251761
(
    ref_0.xxxxxxxx) as c1, 
  subq_0.c0 as c2
from 
  students3 as ref_0
    right join (select  
          ref_2.ttt as c0, 
          ref_5.student_id2 as c1, 
          ref_2.ttt as c2, 
          ref_2.ttt as c3, 
          ref_4.ttt as c4, 
          ref_5.student_id3 as c5, 
          ref_4.ttt as c6, 
          ref_4.student_id4 as c7, 
          ref_2.ttt as c8
        from 
          students as ref_1
            inner join students3 as ref_2
                  right join students3 as ref_3
                  on (ref_2.xxxxxxxx =
-- 570073850
 ref_2.xxxxxxxx)
                inner join students3 as ref_4
                on (ref_3.ttt OR
-- 1708302647
 ref_2.student_id4)
              left join students as ref_5
                right join students3 as ref_6
                on (ref_5.student_id = ref_6.student_id4 )
              on (ref_5.student_id2 ||
-- 1388803074
 ref_6.xxxxxxxx)
            on ((1=1))
        where ref_1.student_id LIKE
-- 1455590964
 ref_1.student_id3) as subq_0
    on ((ref_0.student_id4 ^
-- 427355115
 subq_0.c7) 
        or ((ref_0.ttt is NULL) 
          or ((ref_0.xxxxxxxx XOR
-- 1645933681
 ref_0.xxxxxxxx) 
            and ((1=1)))))
where case when (1=1) then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
     >=
-- 1280321648
 nullif(ref_0.ttt,
    nullif(VALUES
-- 1675439379
(
        subq_0.c1),
      ref_0.ttt))