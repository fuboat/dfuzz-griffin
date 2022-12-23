select  
  coalesce(case when ref_11.ttt is not NULL then case when ref_10.ttt ^
-- 2077211388
 ref_11.ttt then ref_5.student_id3 else ref_5.student_id3 end
         else case when ref_10.ttt ^
-- 2077211388
 ref_11.ttt then ref_5.student_id3 else ref_5.student_id3 end
         end
      ,
    ref_8.student_id2) as c0, 
  ref_6.student_id as c1, 
  ref_6.student_id2 as c2, 
  case when ((subq_0.c9 ^
-- 1280631491
 subq_0.c0) 
        or (ref_11.xxxxxxxx =
-- 1389867269
 ref_11.xxxxxxxx)) 
      and (ref_8.student_id3 MOD
-- 1780172261
 ref_10.ttt) then ref_0.student_id3 else ref_0.student_id3 end
     as c3
from 
  students as ref_0
    inner join (select  
            ref_3.student_id as c0, 
            ref_1.ttt as c1, 
            ref_2.student_id4 as c2, 
            ref_4.ttt as c3, 
            ref_2.xxxxxxxx as c4, 
            ref_1.student_id4 as c5, 
            ref_3.student_id3 as c6, 
            ref_1.student_id4 as c7, 
            ref_2.ttt as c8, 
            ref_2.xxxxxxxx as c9, 
            ref_2.xxxxxxxx as c10
          from 
            students3 as ref_1
                inner join students3 as ref_2
                  inner join students as ref_3
                  on (ref_2.student_id4 = ref_3.student_id )
                on (ref_2.xxxxxxxx OR
-- 1748806355
 ref_2.xxxxxxxx)
              inner join students3 as ref_4
              on ((select ttt from students3)
                     MOD
-- 1407392292
 ref_4.ttt)
          where ref_2.ttt XOR
-- 309198987
 ref_1.ttt) as subq_0
      right join students as ref_5
          inner join students as ref_6
            right join students3 as ref_7
                inner join students as ref_8
                on (ref_7.xxxxxxxx |
-- 1344593499
 ref_7.xxxxxxxx)
              left join students as ref_9
              on (ref_8.student_id = ref_9.student_id )
            on ((select student_id4 from students3)
                   AND
-- 78012497
 ref_7.ttt)
          on (ref_5.student_id3 is NULL)
        left join students3 as ref_10
          right join students3 as ref_11
          on (ref_10.student_id4 = ref_11.student_id4 )
        on (ref_6.student_id3 = ref_10.student_id4 )
      on (subq_0.c9 = ref_10.xxxxxxxx )
    on (ref_6.student_id is NULL)
where ((subq_0.c10 =
-- 1389867269
 VALUES
-- 761267672
(
        subq_0.c4)) 
    and ((ref_11.ttt %
-- 1656478042
 subq_0.c6) 
      or (EXISTS (
        select  
            ref_7.xxxxxxxx as c0, 
            ref_8.student_id2 as c1, 
            ref_8.student_id3 as c2
          from 
            students3 as ref_12
          where ref_5.student_id3 OR
-- 1857756970
 ref_10.ttt)))) 
  and (ref_10.ttt !=
-- 1714636915
 ref_6.student_id2)