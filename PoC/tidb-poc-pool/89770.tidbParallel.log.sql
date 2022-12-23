select  
  ref_5.student_id2 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_1.c0 as c3
from 
  (select  
                ref_0.student_id4 as c0
              from 
                students3 as ref_0
              where ref_0.student_id4 is NULL) as subq_0
          inner join (select  
                ref_1.student_id as c0
              from 
                students as ref_1
              where (select xxxxxxxx from students3)
                   >
-- 1169432989
 ref_1.student_id2) as subq_1
          on (((select xxxxxxxx from students3)
                   LIKE
-- 408151507
 (select xxxxxxxx from students3)
                  ) 
              and ((1<>1)))
        right join students as ref_2
        on (subq_0.c0 is not NULL)
      left join students as ref_3
        left join students3 as ref_4
        on (ref_3.student_id3 = ref_4.student_id4 )
      on ((ref_4.xxxxxxxx >=
-- 407545848
 ref_2.student_id3) 
          or (ref_4.ttt >
-- 608794798
 ref_3.student_id3))
    left join students as ref_5
      inner join students as ref_6
      on (ref_5.student_id = ref_6.student_id )
    on (ref_3.student_id2 >
-- 1959420995
 ref_3.student_id2)
where (VALUES
-- 1822830467
(
      ref_4.ttt) |
-- 413854447
 case when (ref_6.student_id XOR
-- 363505863
 ref_4.ttt) 
        or (ref_4.ttt <=
-- 1929015271
 (select xxxxxxxx from students3)
            ) then ref_4.ttt else ref_4.ttt end
      ) 
  or ((select student_id3 from students)
       is not NULL)