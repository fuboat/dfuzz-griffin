select  
  ref_7.student_id4 as c0, 
  (select student_id from students)
     as c1, 
  ref_3.student_id2 as c2, 
  (select student_id2 from students)
     as c3
from 
  students3 as ref_0
        inner join students3 as ref_1
            left join students as ref_2
            on ((select xxxxxxxx from students3)
                   ^
-- 1372261796
 ref_1.xxxxxxxx)
          inner join students as ref_3
            inner join students3 as ref_4
            on ((ref_3.student_id3 XOR
-- 1152645729
 ref_3.student_id3) 
                or (ref_4.xxxxxxxx <
-- 1789376348
 null))
          on (ref_2.student_id2 = ref_4.student_id4 )
        on ((ref_3.student_id3 /
-- 1239036029
 ref_1.ttt) 
            and (ref_3.student_id3 <>
-- 349517445
 ref_0.xxxxxxxx))
      inner join students3 as ref_5
        inner join students as ref_6
        on (ref_5.ttt >=
-- 1242608872
 ref_5.xxxxxxxx)
      on (ref_1.student_id4 = ref_6.student_id )
    right join students3 as ref_7
      inner join students as ref_8
      on (ref_7.ttt is NULL)
    on ((ref_4.xxxxxxxx <=
-- 707900973
 ref_5.student_id4) 
        or (((1<>1)) 
          or (((ref_2.student_id OR
-- 1095966189
 ref_0.student_id4) 
              or (ref_1.ttt !=
-- 1957747793
 ref_6.student_id)) 
            and (((1=1)) 
              and ((select student_id4 from students3)
                   is not NULL)))))
where ((ref_7.xxxxxxxx OR
-- 959372260
 VALUES
-- 1001271361
(
        ref_5.xxxxxxxx)) 
    or (ref_4.xxxxxxxx >
-- 2118421993
 nullif(ref_7.ttt,
        ref_1.ttt))) 
  or ((ref_4.xxxxxxxx |
-- 991810563
 (select ttt from students3)
        ) 
    and (ref_5.xxxxxxxx OR
-- 530498338
 ref_1.ttt))