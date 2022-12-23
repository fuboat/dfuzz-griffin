select  
  nullif(ref_6.ttt,
    LOG
-- 1147365029
(
      ref_1.xxxxxxxx,
      ref_2.ttt)) as c0, 
  (select student_id4 from students3)
     as c1, 
  ref_3.xxxxxxxx as c2, 
  ref_3.ttt as c3, 
  case when ref_5.ttt &
-- 526055435
 (select student_id4 from students3)
         then ref_4.student_id else ref_4.student_id end
     as c4
from 
  students3 as ref_0
          left join students3 as ref_1
          on (ref_1.student_id4 &&
-- 968728872
 ref_0.xxxxxxxx)
        right join students3 as ref_2
            right join students3 as ref_3
            on (ref_2.xxxxxxxx = ref_3.xxxxxxxx )
          inner join students as ref_4
          on ((ref_2.ttt ^
-- 2005944460
 ref_3.ttt) 
              and (ref_3.ttt &&
-- 1659510631
 (select student_id from students)
                  ))
        on ((ref_0.xxxxxxxx is NULL) 
            or ((1<>1)))
      inner join students3 as ref_5
      on ((ref_2.xxxxxxxx <=
-- 2106356264
 ref_5.ttt) 
          and (ref_5.ttt <>
-- 727393098
 ref_5.ttt))
    inner join students3 as ref_6
    on (case when ref_3.student_id4 !=
-- 369618236
 ref_1.xxxxxxxx then VALUES
-- 1220637267
(
            ref_3.xxxxxxxx) else VALUES
-- 1220637267
(
            ref_3.xxxxxxxx) end
           LIKE
-- 1543173172
 ref_5.xxxxxxxx)
where cot
-- 947145375
(
    ref_6.ttt) <>
-- 417672071
 (select student_id from students)
    