select  
  ref_1.student_id as c0, 
  case when ((select xxxxxxxx from students3)
           AND
-- 965838862
 ref_5.student_id4) 
      and (ref_4.ttt <=
-- 195197077
 ref_2.student_id2) then JSON_MERGE
-- 1880897883
(
      ref_4.ttt,
      ref_4.ttt) else JSON_MERGE
-- 1880897883
(
      ref_4.ttt,
      ref_4.ttt) end
     as c1, 
  ref_5.student_id4 as c2, 
  ref_5.xxxxxxxx as c3, 
  ref_5.ttt as c4, 
  subq_0.c7 as c5, 
  ref_4.student_id4 as c6, 
  ref_4.xxxxxxxx as c7, 
  ELT
-- 943392626
(
    ref_4.ttt,
    ref_5.xxxxxxxx) as c8, 
  UPPER
-- 922731303
(
    ref_4.xxxxxxxx) as c9, 
  ref_4.xxxxxxxx as c10, 
  ref_1.student_id2 as c11
from 
  (select  
            ref_0.student_id3 as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id2 as c2, 
            ref_0.student_id2 as c3, 
            ref_0.student_id as c4, 
            ref_0.student_id3 as c5, 
            ref_0.student_id as c6, 
            ref_0.student_id2 as c7
          from 
            students as ref_0
          where (1<>1)) as subq_0
      left join students as ref_1
        right join students as ref_2
        on (ref_1.student_id3 = ref_2.student_id )
      on (subq_0.c4 = ref_1.student_id )
    right join students as ref_3
        left join students3 as ref_4
        on (ref_3.student_id = ref_4.student_id4 )
      inner join students3 as ref_5
        inner join students as ref_6
        on ((ref_5.ttt !=
-- 1809908775
 (select student_id from students)
                ) 
            or (ref_5.xxxxxxxx <=
-- 2022102749
 ref_6.student_id))
      on (null ^
-- 1150724923
 ref_4.student_id4)
    on (ref_4.ttt %
-- 1831172301
 subq_0.c6)
where ref_4.xxxxxxxx <>
-- 1346194440
 VALUES
-- 1365626302
(
    ref_6.student_id)