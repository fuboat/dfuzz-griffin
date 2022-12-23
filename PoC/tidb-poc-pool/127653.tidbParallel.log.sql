select  
  subq_1.c0 as c0
from 
  students as ref_0
      inner join (select  
              ref_1.student_id2 as c0, 
              ref_1.student_id as c1, 
              45 as c2, 
              ref_1.student_id2 as c3
            from 
              students as ref_1
            where (select xxxxxxxx from students3)
                 LIKE
-- 861362165
 (select xxxxxxxx from students3)
                ) as subq_0
        inner join students3 as ref_2
        on (subq_0.c3 is NULL)
      on (ref_0.student_id2 = ref_2.student_id4 )
    left join students3 as ref_3
          right join students3 as ref_4
              left join students3 as ref_5
              on (((((select student_id3 from students)
                           is NULL) 
                      or (ref_5.ttt LIKE
-- 148053097
 (select student_id from students)
                          )) 
                    and (ref_4.xxxxxxxx /
-- 1267824085
 ref_5.ttt)) 
                  and ((1=1)))
            inner join students3 as ref_6
            on (((null XOR
-- 1425853378
 ref_5.student_id4) 
                  or ((1=1))) 
                and (ref_4.xxxxxxxx is NULL))
          on (ref_5.ttt >=
-- 222992590
 ref_4.xxxxxxxx)
        right join (select  
                ref_7.student_id2 as c0, 
                (select xxxxxxxx from students3)
                   as c1
              from 
                students as ref_7
              where ref_7.student_id ||
-- 405618254
 (select xxxxxxxx from students3)
                  ) as subq_1
          left join students as ref_8
            inner join students as ref_9
            on ((select ttt from students3)
                   |
-- 1924092345
 null)
          on (ref_9.student_id is NULL)
        on (ref_3.ttt =
-- 1136088669
 ref_3.xxxxxxxx)
      inner join (select  
            ref_10.student_id as c0, 
            19 as c1, 
            ref_10.student_id as c2
          from 
            students as ref_10
          where ref_10.student_id2 AND
-- 668623547
 (select xxxxxxxx from students3)
              ) as subq_2
      on ((1<>1))
    on (ref_2.ttt = ref_3.ttt )
where case when ((1<>1)) 
      or (subq_0.c3 *
-- 1371866799
 ref_8.student_id) then null else null end
     MOD
-- 584464921
 VALUES
-- 1021667946
(
    ref_5.ttt)