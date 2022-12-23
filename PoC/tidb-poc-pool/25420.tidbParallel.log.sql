select  
  ref_14.ttt as c0
from 
  (select  
            54 as c0, 
            ref_2.student_id3 as c1
          from 
            students as ref_0
              left join students3 as ref_1
                left join students as ref_2
                on (ref_1.student_id4 = ref_2.student_id )
              on (ref_0.student_id3 is NULL)
          where ((select student_id4 from students3)
                 XOR
-- 206587497
 ref_1.xxxxxxxx) 
            or (EXISTS (
              select  
                  ref_2.student_id as c0, 
                  ref_0.student_id2 as c1
                from 
                  students3 as ref_3
                where ref_1.ttt |
-- 48701790
 ref_3.ttt))) as subq_0
      right join students3 as ref_4
          left join students3 as ref_5
            left join students as ref_6
              right join students as ref_7
                inner join students as ref_8
                on ((1<>1))
              on ((1<>1))
            on (((ref_8.student_id2 is not NULL) 
                  and (ref_5.xxxxxxxx OR
-- 1375496790
 ref_5.ttt)) 
                and (ref_5.xxxxxxxx MOD
-- 369949465
 ref_5.ttt))
          on ((select student_id4 from students3)
                 XOR
-- 1215817075
 ref_4.ttt)
        inner join (select  
              ref_9.student_id as c0, 
              ref_9.student_id3 as c1, 
              ref_9.student_id3 as c2, 
              ref_9.student_id3 as c3, 
              ref_9.student_id2 as c4
            from 
              students as ref_9
            where (ref_9.student_id2 OR
-- 313097107
 (select xxxxxxxx from students3)
                  ) 
              and (((1=1)) 
                or ((1<>1)))) as subq_1
        on (ref_4.xxxxxxxx <=
-- 55339813
 ref_5.ttt)
      on ((1<>1))
    inner join (select  
                ref_10.ttt as c0
              from 
                students3 as ref_10
              where ref_10.ttt OR
-- 76638047
 ref_10.xxxxxxxx) as subq_2
          left join students3 as ref_11
              left join students as ref_12
              on (ref_12.student_id2 is not NULL)
            inner join students as ref_13
                  inner join students3 as ref_14
                  on ((1<>1))
                inner join students3 as ref_15
                on (ref_14.xxxxxxxx >
-- 1629382593
 ref_13.student_id3)
              inner join students as ref_16
                inner join students as ref_17
                on (((select ttt from students3)
                         ^
-- 356529569
 null) 
                    or ((select ttt from students3)
                         ^
-- 356529569
 null))
              on (ref_15.student_id4 = ref_17.student_id )
            on (ref_16.student_id3 is not NULL)
          on (ref_11.xxxxxxxx LIKE
-- 1857201477
 ref_17.student_id3)
        inner join students as ref_18
        on ((ref_11.xxxxxxxx %
-- 177149193
 ref_15.xxxxxxxx) 
            or (((ref_13.student_id2 OR
-- 157207535
 ref_14.ttt) 
                or ((ref_11.ttt <
-- 814078111
 ref_14.ttt) 
                  or ((((null &&
-- 583752421
 ref_15.xxxxxxxx) 
                        and (ref_15.student_id4 ^
-- 1536932342
 ref_14.xxxxxxxx)) 
                      and ((ref_11.student_id4 MOD
-- 1787171368
 ref_14.xxxxxxxx) 
                        or ((ref_12.student_id is not NULL) 
                          or (ref_15.ttt %
-- 317497243
 (select student_id from students)
                              )))) 
                    and ((1=1))))) 
              and ((ref_15.xxxxxxxx |
-- 840098998
 ref_15.ttt) 
                or ((1<>1)))))
      inner join students as ref_19
      on ((ref_12.student_id %
-- 1934946106
 ref_11.student_id4) 
          or ((1<>1)))
    on ((1<>1))
where ((1=1)) 
  and ((VALUES
-- 799400810
(
        ref_14.ttt) is NULL) 
    or (ref_4.student_id4 *
-- 98666793
 ref_11.xxxxxxxx))