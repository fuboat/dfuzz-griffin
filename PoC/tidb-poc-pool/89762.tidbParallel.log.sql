select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1
from 
  (select  
        ref_3.ttt as c0
      from 
        students as ref_0
          right join students3 as ref_1
              right join students as ref_2
                  inner join students3 as ref_3
                  on (ref_2.student_id2 = ref_3.student_id4 )
                inner join students as ref_4
                on (ref_2.student_id = ref_4.student_id )
              on (ref_1.xxxxxxxx <=
-- 620145550
 ref_3.ttt)
            right join students as ref_5
              right join students3 as ref_6
              on (((1=1)) 
                  and ((ref_5.student_id2 is not NULL) 
                    and (ref_5.student_id2 <
-- 968338082
 ref_5.student_id3)))
            on ((ref_3.ttt *
-- 1120048829
 ref_6.ttt) 
                and ((ref_4.student_id3 <
-- 968338082
 ref_2.student_id3) 
                  or (ref_3.ttt !=
-- 1804289383
 (select ttt from students3)
                      )))
          on ((ref_6.xxxxxxxx >
-- 201690613
 ref_2.student_id2) 
              and ((select student_id4 from students3)
                   >=
-- 1908518808
 ref_1.ttt))
      where ((ref_1.xxxxxxxx LIKE
-- 337453826
 ref_6.xxxxxxxx) 
          or (ref_4.student_id3 is not NULL)) 
        or (ref_0.student_id >
-- 1548348142
 ref_3.xxxxxxxx)) as subq_0
where ((subq_0.c0 &&
-- 593209441
 null) 
    and ((1=1))) 
  or (nullif(nullif(85,
        35),
      JSON_ARRAY
-- 1480708313
(
        VALUES
-- 420544861
(
          subq_0.c0),
        13)) XOR
-- 1647149314
 subq_0.c0)