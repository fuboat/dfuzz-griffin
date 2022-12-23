select  
  10 as c0, 
  ref_0.student_id3 as c1, 
  subq_0.c0 as c2, 
  case when ref_6.ttt <
-- 159259470
 ref_5.student_id4 then subq_1.c3 else subq_1.c3 end
     as c3
from 
  students as ref_0
        right join students3 as ref_1
          inner join (select  
                ref_2.student_id as c0, 
                ref_2.student_id as c1, 
                ref_2.student_id3 as c2, 
                ref_2.student_id2 as c3, 
                ref_2.student_id2 as c4, 
                ref_2.student_id3 as c5, 
                ref_2.student_id as c6, 
                ref_2.student_id3 as c7, 
                ref_2.student_id3 as c8
              from 
                students as ref_2
              where ref_2.student_id2 &
-- 1780695788
 null) as subq_0
          on (ref_1.student_id4 = subq_0.c0 )
        on ((ref_1.student_id4 !=
-- 783368690
 ref_1.ttt) 
            and (ref_1.ttt <=
-- 1590079444
 ref_1.xxxxxxxx))
      inner join students3 as ref_3
            left join students as ref_4
            on (ref_3.ttt is NULL)
          inner join students3 as ref_5
            left join students3 as ref_6
            on (ref_5.xxxxxxxx *
-- 155324914
 ref_6.student_id4)
          on (null /
-- 1139901474
 ref_6.xxxxxxxx)
        left join students as ref_7
        on ((1<>1))
      on (ref_1.xxxxxxxx |
-- 216588711
 ref_3.ttt)
    right join (select  
          ref_8.student_id as c0, 
          (select student_id3 from students)
             as c1, 
          ref_9.ttt as c2, 
          ref_9.student_id4 as c3, 
          ref_9.ttt as c4, 
          ref_8.student_id as c5
        from 
          students as ref_8
            inner join students3 as ref_9
            on (ref_9.ttt ^
-- 773319847
 ref_9.ttt)
        where ref_8.student_id2 is not NULL) as subq_1
    on (ref_6.xxxxxxxx LIKE
-- 400000569
 VALUES
-- 146266066
(
          ref_5.ttt))
where subq_0.c6 ||
-- 672032919
 ref_3.xxxxxxxx