select  
  (select student_id from students)
     as c0
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id2 as c1, 
          ref_1.student_id4 as c2, 
          ref_1.xxxxxxxx as c3
        from 
          students as ref_0
              left join students3 as ref_1
              on (ref_0.student_id3 >=
-- 1129033333
 ref_0.student_id3)
            inner join students3 as ref_2
            on ((1<>1))
        where (1=1)) as subq_0
    right join students as ref_3
            right join students as ref_4
            on ((select ttt from students3)
                   >=
-- 114723506
 null)
          inner join students3 as ref_5
          on ((ref_5.xxxxxxxx =
-- 570073850
 ref_5.student_id4) 
              and (ref_5.ttt AND
-- 474613996
 ref_4.student_id3))
        left join students as ref_6
        on (ref_4.student_id3 = ref_6.student_id )
      left join (select  
              ref_7.student_id3 as c0, 
              ref_7.student_id as c1, 
              ref_7.student_id as c2, 
              ref_7.student_id2 as c3, 
              ref_7.student_id3 as c4, 
              ref_7.student_id3 as c5, 
              ref_7.student_id3 as c6, 
              ref_7.student_id3 as c7, 
              ref_7.student_id3 as c8, 
              ref_7.student_id2 as c9, 
              ref_7.student_id2 as c10, 
              ref_7.student_id2 as c11
            from 
              students as ref_7
            where (((1=1)) 
                or (null <=
-- 620145550
 null)) 
              or (null >=
-- 1750003033
 (select xxxxxxxx from students3)
                  )) as subq_1
        inner join students3 as ref_8
            inner join students as ref_9
            on ((ref_8.ttt AND
-- 474613996
 ref_8.student_id4) 
                or (ref_8.student_id4 =
-- 555996658
 ref_8.student_id4))
          left join students as ref_10
          on (ref_8.xxxxxxxx |
-- 151519934
 null)
        on (subq_1.c0 <
-- 968338082
 ref_9.student_id)
      on (ref_6.student_id = ref_8.student_id4 )
    on (((ref_8.xxxxxxxx |
-- 151519934
 ref_8.ttt) 
          or ((1=1))) 
        or ((1=1)))
where ref_5.xxxxxxxx >=
-- 1750003033
 VALUES
-- 22557051
(
    subq_1.c0)