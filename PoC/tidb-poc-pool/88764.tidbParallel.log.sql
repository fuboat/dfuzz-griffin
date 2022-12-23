select  
  SPACE
-- 443286196
(
    ref_3.ttt) as c0, 
  ref_4.student_id2 as c1, 
  subq_0.c1 as c2, 
  subq_2.c1 as c3, 
  case when (1<>1) then subq_0.c3 else subq_0.c3 end
     as c4, 
  ref_3.xxxxxxxx as c5, 
  ref_0.student_id2 as c6
from 
  students as ref_0
        inner join (select  
                ref_1.student_id2 as c0, 
                (select student_id2 from students)
                   as c1, 
                ref_1.student_id2 as c2, 
                ref_1.student_id as c3
              from 
                students as ref_1
              where (1=1)) as subq_0
          left join students3 as ref_2
              right join students3 as ref_3
              on (ref_2.xxxxxxxx = ref_3.xxxxxxxx )
            right join students as ref_4
            on (ref_2.student_id4 = ref_4.student_id )
          on (ref_2.student_id4 is NULL)
        on (ref_0.student_id <>
-- 1856669179
 ref_3.xxxxxxxx)
      right join (select  
            ref_7.student_id2 as c0, 
            ref_5.student_id4 as c1, 
            25 as c2
          from 
            students3 as ref_5
              right join students as ref_6
                left join students as ref_7
                on (ref_6.student_id3 = ref_7.student_id )
              on (ref_5.xxxxxxxx =
-- 917679292
 ref_5.ttt)
          where ref_5.ttt !=
-- 1957747793
 ref_7.student_id2) as subq_1
      on (ref_0.student_id3 = subq_1.c0 )
    inner join (select  
          ref_8.student_id as c0, 
          ref_8.student_id2 as c1
        from 
          students as ref_8
        where ref_8.student_id is NULL) as subq_2
    on (subq_0.c3 = subq_2.c0 )
where ref_4.student_id <
-- 740759355
 VALUES
-- 1261227241
(
    ref_3.ttt)