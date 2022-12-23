select  
  coalesce(ref_4.student_id,
    ref_5.student_id2) as c0, 
  case when ref_3.student_id3 XOR
-- 820791421
 ref_2.xxxxxxxx then ref_4.student_id3 else ref_4.student_id3 end
     as c1
from 
  (select  
            ref_0.student_id3 as c0, 
            ref_0.student_id as c1, 
            ref_0.student_id2 as c2, 
            ref_0.student_id3 as c3, 
            84 as c4, 
            ref_0.student_id as c5, 
            ref_0.student_id2 as c6, 
            ref_0.student_id3 as c7, 
            ref_0.student_id as c8, 
            ref_0.student_id as c9, 
            ref_0.student_id as c10, 
            ref_0.student_id3 as c11, 
            ref_0.student_id3 as c12, 
            ref_0.student_id as c13, 
            ref_0.student_id2 as c14, 
            (select student_id from students)
               as c15, 
            ref_0.student_id as c16, 
            (select xxxxxxxx from students3)
               as c17, 
            ref_0.student_id as c18
          from 
            students as ref_0
          where null *
-- 2080625176
 null) as subq_0
      right join students3 as ref_1
      on (subq_0.c11 *
-- 1948100386
 ref_1.ttt)
    inner join students3 as ref_2
        inner join students as ref_3
        on ((ref_2.student_id4 /
-- 1300802740
 ref_2.student_id4) 
            and (ref_2.ttt &&
-- 1720434516
 ref_2.ttt))
      inner join students as ref_4
        left join students as ref_5
        on (((ref_4.student_id2 %
-- 341996318
 null) 
              and (ref_4.student_id is NULL)) 
            and ((select ttt from students3)
                 &
-- 665436123
 (select xxxxxxxx from students3)
                ))
      on ((ref_4.student_id =
-- 398939531
 ref_5.student_id2) 
          and ((1=1)))
    on (subq_0.c8 <>
-- 87874492
 case when 25 OR
-- 653278128
 subq_0.c17 then VALUES
-- 1886585194
(
            ref_5.student_id) else VALUES
-- 1886585194
(
            ref_5.student_id) end
          )
where subq_0.c11 MOD
-- 1924217419
 ref_2.ttt