select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5
from 
  (select  
        ref_0.student_id2 as c0
      from 
        students as ref_0
            inner join students as ref_1
                inner join students3 as ref_2
                on (ref_2.xxxxxxxx LIKE
-- 1140693564
 ref_2.ttt)
              inner join students3 as ref_3
                right join students as ref_4
                on ((ref_3.ttt >=
-- 1747768890
 ref_3.xxxxxxxx) 
                    and (EXISTS (
                      select  
                          ref_5.xxxxxxxx as c0, 
                          ref_3.xxxxxxxx as c1
                        from 
                          students3 as ref_5
                        where ref_5.ttt !=
-- 460547410
 (select xxxxxxxx from students3)
                            )))
              on (EXISTS (
                  select  
                      ref_4.student_id2 as c0, 
                      ref_2.xxxxxxxx as c1, 
                      ref_6.ttt as c2, 
                      ref_6.xxxxxxxx as c3, 
                      ref_6.xxxxxxxx as c4, 
                      ref_2.student_id4 as c5
                    from 
                      students3 as ref_6
                    where (1=1)))
            on ((1=1))
          left join students as ref_7
              left join students as ref_8
              on (((select student_id4 from students3)
                       is NULL) 
                  and ((select ttt from students3)
                       |
-- 1550660427
 null))
            left join students3 as ref_9
            on (ref_8.student_id >=
-- 305286317
 ref_9.xxxxxxxx)
          on ((1=1))
      where VALUES
-- 539110245
(
          ref_2.ttt) <=
-- 503426866
 ref_3.ttt) as subq_0
where subq_0.c0 is NULL