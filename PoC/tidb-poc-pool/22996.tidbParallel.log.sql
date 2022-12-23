select  
  subq_1.c0 as c0, 
  HOUR
-- 1888573191
(
    ref_7.ttt) as c1, 
  subq_0.c0 as c2, 
  5 as c3, 
  subq_2.c1 as c4, 
  case when (subq_0.c3 XOR
-- 1089775394
 subq_2.c2) 
      and (ref_7.ttt <
-- 2006794608
 subq_0.c4) then subq_0.c4 else subq_0.c4 end
     as c5
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id3 as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id3 as c4, 
          nullif(ref_0.student_id3,
            ref_0.student_id) as c5
        from 
          students as ref_0
        where (select ttt from students3)
             >=
-- 535556805
 (select xxxxxxxx from students3)
            ) as subq_0
    inner join (select  
            ref_1.student_id4 as c0, 
            27 as c1
          from 
            students3 as ref_1
              left join students3 as ref_2
                left join students3 as ref_3
                  inner join students as ref_4
                  on (ref_3.xxxxxxxx is NULL)
                on (null &&
-- 1920083750
 ref_2.ttt)
              on (ref_2.ttt AND
-- 1995038466
 ref_4.student_id2)
          where ref_2.xxxxxxxx ||
-- 1270820277
 ref_1.student_id4) as subq_1
      left join students3 as ref_5
            left join students as ref_6
            on (ref_5.student_id4 = ref_6.student_id )
          inner join students3 as ref_7
            right join students as ref_8
            on (ref_7.student_id4 = ref_8.student_id )
          on (ref_5.student_id4 =
-- 2047802363
 ref_6.student_id3)
        left join (select  
              (select student_id2 from students)
                 as c0, 
              ref_9.ttt as c1, 
              ref_9.ttt as c2, 
              ref_9.ttt as c3
            from 
              students3 as ref_9
            where ref_9.ttt LIKE
-- 1137626793
 ref_9.xxxxxxxx) as subq_2
        on ((1<>1))
      on (ref_5.xxxxxxxx &
-- 1934946106
 ref_8.student_id2)
    on (subq_0.c3 = ref_5.student_id4 )
where subq_2.c3 *
-- 695630512
 VALUES
-- 1788873040
(
    subq_2.c1)