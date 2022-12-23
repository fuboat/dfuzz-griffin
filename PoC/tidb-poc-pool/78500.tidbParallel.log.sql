select distinct 
  ref_0.student_id2 as c0, 
  ref_8.student_id3 as c1
from 
  students as ref_0
      left join students3 as ref_1
            inner join students as ref_2
            on (ref_1.ttt ||
-- 345367818
 ref_1.ttt)
          left join students3 as ref_3
              left join students3 as ref_4
              on (ref_3.xxxxxxxx &
-- 1984210012
 ref_4.student_id4)
            left join students as ref_5
            on (ref_4.xxxxxxxx >=
-- 1277849958
 ref_3.ttt)
          on (ref_4.xxxxxxxx |
-- 358984857
 ref_4.student_id4)
        left join (select  
                ref_6.student_id4 as c0, 
                ref_6.ttt as c1, 
                ref_6.ttt as c2, 
                ref_6.xxxxxxxx as c3, 
                ref_6.xxxxxxxx as c4, 
                ref_6.ttt as c5
              from 
                students3 as ref_6
              where (ref_6.ttt >=
-- 452867621
 ref_6.student_id4) 
                and (ref_6.xxxxxxxx LIKE
-- 136495343
 ref_6.student_id4)) as subq_0
          right join students as ref_7
            inner join students as ref_8
            on (ref_7.student_id2 is not NULL)
          on ((ref_8.student_id is NULL) 
              and (ref_7.student_id3 is NULL))
        on (ref_3.student_id4 !=
-- 783368690
 ref_4.ttt)
      on (subq_0.c3 *
-- 1760243555
 null)
    inner join (select  
          ref_10.student_id2 as c0, 
          ref_10.student_id2 as c1
        from 
          students3 as ref_9
            left join students as ref_10
            on (ref_9.student_id4 = ref_10.student_id )
        where ref_10.student_id is NULL) as subq_1
    on (case when ref_3.student_id4 &
-- 1889947178
 ref_8.student_id2 then ref_5.student_id2 else ref_5.student_id2 end
           AND
-- 1344247686
 6)
where ((ref_4.xxxxxxxx >=
-- 1329132133
 subq_0.c3) 
    or (FROM_UNIXTIME
-- 405201937
(
        ref_1.xxxxxxxx,
        subq_0.c4) |
-- 1543324176
 VALUES
-- 1001271361
(
        subq_0.c1))) 
  or ((subq_0.c5 *
-- 2040332871
 ref_2.student_id) 
    or (ref_0.student_id2 <>
-- 1472713773
 ref_0.student_id))