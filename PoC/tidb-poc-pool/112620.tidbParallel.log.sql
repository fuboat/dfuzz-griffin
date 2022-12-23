select  
  ref_6.ttt as c0, 
  case when (ref_5.xxxxxxxx >
-- 481326312
 ref_6.xxxxxxxx) 
      or ((ref_6.xxxxxxxx LIKE
-- 649826567
 ref_5.xxxxxxxx) 
        or (ref_6.xxxxxxxx |
-- 413511965
 subq_0.c2)) then ref_5.student_id4 else ref_5.student_id4 end
     as c1, 
  ref_5.xxxxxxxx as c2, 
  ref_0.student_id2 as c3, 
  ref_6.xxxxxxxx as c4, 
  nullif(ref_1.student_id2,
    ref_0.student_id) as c5, 
  subq_0.c0 as c6, 
  ref_6.xxxxxxxx as c7
from 
  students as ref_0
        right join students as ref_1
        on (ref_0.student_id2 is not NULL)
      inner join (select  
            ref_3.student_id3 as c0, 
            ref_2.student_id3 as c1, 
            ref_3.student_id2 as c2, 
            ref_4.student_id4 as c3
          from 
            students as ref_2
                inner join students as ref_3
                on (ref_2.student_id2 = ref_3.student_id )
              right join students3 as ref_4
              on (ref_2.student_id3 = ref_4.student_id4 )
          where ref_4.xxxxxxxx |
-- 413511965
 ref_3.student_id3) as subq_0
      on (null >=
-- 1228015056
 null)
    inner join students3 as ref_5
      right join students3 as ref_6
      on (ref_5.ttt = ref_6.ttt )
    on (ref_6.ttt <
-- 1148830593
 ref_6.student_id4)
where (subq_0.c0 ^
-- 1894120867
 ref_6.xxxxxxxx) 
  or (subq_0.c2 &&
-- 1904800816
 JSON_MERGE_PATCH
-- 1308428239
(
      nullif((select xxxxxxxx from students3)
          ,
        null),
      VALUES
-- 2051150811
(
        ref_6.xxxxxxxx)))