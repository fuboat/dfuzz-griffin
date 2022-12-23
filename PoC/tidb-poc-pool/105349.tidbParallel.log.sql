select  
  case when (select ttt from students3)
         LIKE
-- 2126925575
 ref_7.student_id2 then ref_7.student_id2 else ref_7.student_id2 end
     as c0, 
  ref_9.ttt as c1, 
  subq_1.c0 as c2, 
  WEEK
-- 425911180
(
    ref_11.student_id2,
    ref_1.ttt) as c3, 
  ref_8.student_id2 as c4, 
  subq_1.c0 as c5, 
  ref_11.student_id2 as c6
from 
  students as ref_0
        inner join students3 as ref_1
        on ((ref_1.xxxxxxxx LIKE
-- 990687681
 ref_1.ttt) 
            or ((ref_1.ttt >
-- 2093655353
 ref_1.xxxxxxxx) 
              and (ref_1.xxxxxxxx <>
-- 1470976763
 ref_1.ttt)))
      inner join (select  
            ref_2.student_id3 as c0
          from 
            students as ref_2
              inner join students3 as ref_3
              on ((1=1))
          where (ref_2.student_id2 ^
-- 1426647847
 ref_2.student_id3) 
            or (ref_3.ttt >
-- 1687332873
 null)) as subq_0
      on (subq_0.c0 is NULL)
    right join (select  
            (select student_id4 from students3)
               as c0
          from 
            students3 as ref_4
              left join students as ref_5
              on ((select xxxxxxxx from students3)
                     MOD
-- 1765800805
 ref_4.xxxxxxxx)
          where (1=1)) as subq_1
      right join students3 as ref_6
            inner join students as ref_7
            on (null >=
-- 778070285
 ref_6.ttt)
          right join students as ref_8
              left join students3 as ref_9
              on (ref_9.student_id4 is NULL)
            inner join students as ref_10
            on (ref_8.student_id3 is NULL)
          on ((select ttt from students3)
                 AND
-- 204393169
 95)
        right join students as ref_11
        on ((1=1))
      on ((ref_8.student_id3 <=
-- 687579920
 ref_6.student_id4) 
          and (8 is not NULL))
    on (ref_8.student_id2 is not NULL)
where VALUES
-- 1220637267
(
    subq_0.c0) LIKE
-- 1031625998
 ref_6.ttt