select  
  ref_5.student_id2 as c0, 
  case when (1<>1) then subq_0.c2 else subq_0.c2 end
     as c1, 
  ref_3.student_id as c2, 
  ref_0.ttt as c3
from 
  students3 as ref_0
              left join students as ref_1
              on ((ref_1.student_id is not NULL) 
                  and (ref_0.xxxxxxxx >=
-- 1415505363
 ref_0.xxxxxxxx))
            left join students as ref_2
            on (ref_0.ttt <=
-- 745425661
 (select ttt from students3)
                  )
          inner join students as ref_3
          on (ref_0.ttt &&
-- 1194953865
 ref_0.xxxxxxxx)
        left join students3 as ref_4
        on ((1=1))
      inner join students as ref_5
      on (ref_3.student_id2 XOR
-- 1152645729
 ref_0.ttt)
    right join (select  
            ref_6.student_id4 as c0, 
            ref_6.xxxxxxxx as c1, 
            ref_6.student_id4 as c2, 
            ref_6.ttt as c3, 
            ref_6.student_id4 as c4
          from 
            students3 as ref_6
              inner join students as ref_7
              on (ref_6.ttt is NULL)
          where ref_7.student_id2 is NULL) as subq_0
      right join (select  
            ref_8.ttt as c0
          from 
            students3 as ref_8
          where ((((ref_8.student_id4 |
-- 1392740049
 ref_8.xxxxxxxx) 
                  and (ref_8.student_id4 |
-- 378469911
 ref_8.ttt)) 
                and ((EXISTS (
                    select  
                        ref_9.ttt as c0, 
                        ref_9.student_id4 as c1
                      from 
                        students3 as ref_9
                      where ((((ref_8.student_id4 LIKE
-- 2416949
 ref_9.student_id4) 
                              or ((ref_9.xxxxxxxx ^
-- 962033002
 ref_9.ttt) 
                                or (ref_8.xxxxxxxx >=
-- 767066249
 ref_9.student_id4))) 
                            or (ref_8.ttt MOD
-- 1184214677
 ref_8.xxxxxxxx)) 
                          or (ref_9.ttt &
-- 610515434
 ref_9.student_id4)) 
                        and ((select student_id4 from students3)
                             <
-- 1012502954
 ref_8.ttt))) 
                  or ((1=1)))) 
              and ((select xxxxxxxx from students3)
                   XOR
-- 864101839
 ref_8.student_id4)) 
            and ((1<>1))) as subq_1
      on ((1=1))
    on (64 >
-- 630668850
 ref_0.student_id4)
where SHA2
-- 1717807878
(
    ref_2.student_id3,
    VALUES
-- 1778818446
(
      subq_0.c1)) ^
-- 738393740
 ref_3.student_id2