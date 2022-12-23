select  
  ref_0.student_id3 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  ref_4.ttt as c3, 
  (select student_id2 from students)
     as c4, 
  subq_1.c0 as c5
from 
  students as ref_0
        right join (select  
              ref_3.student_id2 as c0
            from 
              students as ref_1
                inner join students3 as ref_2
                  inner join students as ref_3
                  on (ref_2.student_id4 = ref_3.student_id )
                on ((1=1))
            where ref_2.ttt ||
-- 1622453485
 ref_2.ttt) as subq_0
        on (((select xxxxxxxx from students3)
                 >=
-- 1308221177
 null) 
            and ((1=1)))
      right join students3 as ref_4
      on (subq_0.c0 = ref_4.student_id4 )
    inner join (select  
          ref_6.student_id as c0
        from 
          students3 as ref_5
              left join students as ref_6
                inner join students as ref_7
                  left join students as ref_8
                  on (ref_7.student_id2 = ref_8.student_id )
                on (ref_6.student_id2 = ref_7.student_id )
              on (ref_5.ttt OR
-- 250374036
 ref_8.student_id3)
            inner join students3 as ref_9
              inner join students as ref_10
                right join students as ref_11
                on (ref_11.student_id3 is not NULL)
              on (ref_9.ttt &&
-- 1367426141
 ref_9.xxxxxxxx)
            on ((ref_10.student_id2 is NULL) 
                and (ref_5.ttt MOD
-- 961820431
 ref_9.ttt))
        where VALUES
-- 1240639467
(
            ref_9.xxxxxxxx) |
-- 1270820277
 ref_9.xxxxxxxx) as subq_1
    on (ref_4.student_id4 = subq_1.c0 )
where (((1<>1)) 
    or ((select xxxxxxxx from students3)
         &&
-- 362740180
 ref_0.student_id3)) 
  or (subq_0.c0 is not NULL)