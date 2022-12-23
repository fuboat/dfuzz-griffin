select  
  7 as c0, 
  ref_6.student_id3 as c1, 
  ref_6.student_id2 as c2, 
  STRCMP
-- 695247250
(
    subq_0.c1,
    ref_6.student_id3) as c3, 
  ref_6.student_id3 as c4, 
  coalesce(subq_0.c5,
    pow
-- 2117496175
(
      subq_0.c5,
      subq_0.c1)) as c5, 
  subq_0.c4 as c6, 
  subq_0.c3 as c7
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_3.ttt as c1, 
          ref_5.student_id4 as c2, 
          ref_2.student_id4 as c3, 
          ref_0.student_id as c4, 
          ref_4.xxxxxxxx as c5
        from 
          students as ref_0
              left join students3 as ref_1
              on (ref_0.student_id = ref_1.student_id4 )
            left join students3 as ref_2
              left join students3 as ref_3
                right join students3 as ref_4
                  right join students3 as ref_5
                  on ((ref_5.student_id4 /
-- 1541665273
 ref_4.ttt) 
                      or (ref_5.xxxxxxxx >
-- 2122407502
 ref_5.ttt))
                on ((50 is not NULL) 
                    or ((1=1)))
              on (ref_2.xxxxxxxx = ref_4.xxxxxxxx )
            on (ref_0.student_id is NULL)
        where ref_2.ttt <=
-- 250786360
 ref_5.student_id4) as subq_0
    inner join students as ref_6
    on (ref_6.student_id3 /
-- 1813800446
 subq_0.c3)
where 61 ||
-- 2078364602
 nullif(subq_0.c1,
    JSON_UNQUOTE
-- 1047066737
(
      case when subq_0.c5 >
-- 596465195
 subq_0.c0 then subq_0.c5 else subq_0.c5 end
        ))