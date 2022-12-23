select  
  (select student_id2 from students)
     as c0, 
  case when ref_2.xxxxxxxx LIKE
-- 799838280
 ref_2.xxxxxxxx then ref_6.student_id2 else ref_6.student_id2 end
     as c1, 
  ref_0.student_id2 as c2, 
  ref_1.student_id as c3
from 
  students as ref_0
      right join students as ref_1
        left join students3 as ref_2
          left join students3 as ref_3
          on (ref_2.student_id4 = ref_3.student_id4 )
        on (ref_2.ttt >=
-- 1872469679
 null)
      on ((ref_3.xxxxxxxx %
-- 1103162496
 ref_2.ttt) 
          and (ref_0.student_id2 AND
-- 1563731245
 ref_2.student_id4))
    inner join (select  
            ref_4.student_id4 as c0, 
            ref_4.student_id4 as c1, 
            ref_4.xxxxxxxx as c2, 
            ref_4.student_id4 as c3
          from 
            students3 as ref_4
          where (((1=1)) 
              or (ref_4.xxxxxxxx ^
-- 261360755
 ref_4.xxxxxxxx)) 
            or (ref_4.ttt ||
-- 631794669
 ref_4.student_id4)) as subq_0
      inner join students as ref_5
          inner join students as ref_6
            inner join students as ref_7
            on ((1<>1))
          on (ref_5.student_id3 = ref_7.student_id )
        inner join students as ref_8
          right join students3 as ref_9
          on (ref_9.ttt %
-- 1481163338
 ref_9.student_id4)
        on (ref_9.xxxxxxxx OR
-- 1287087586
 ref_9.xxxxxxxx)
      on (ref_6.student_id is not NULL)
    on (ref_2.ttt *
-- 65767522
 ref_3.ttt)
where VALUES
-- 529950122
(
    ref_9.xxxxxxxx) OR
-- 1203465657
 nullif(ref_9.xxxxxxxx,
    nullif(MAKEDATE
-- 134606994
(
        ref_8.student_id2,
        subq_0.c0),
      (select xxxxxxxx from students3)
        ))