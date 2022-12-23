select  
  subq_0.c2 as c0, 
  subq_0.c0 as c1, 
  61 as c2, 
  ref_8.xxxxxxxx as c3, 
  ref_3.student_id as c4, 
  subq_0.c0 as c5, 
  subq_0.c1 as c6, 
  ref_3.student_id as c7
from 
  (select  
          ref_1.student_id4 as c0, 
          85 as c1, 
          ref_2.student_id4 as c2
        from 
          students3 as ref_0
            left join students3 as ref_1
              right join students3 as ref_2
              on (((1<>1)) 
                  and (((1=1)) 
                    or ((1<>1))))
            on ((ref_2.student_id4 ^
-- 1858504292
 ref_1.student_id4) 
                and ((1<>1)))
        where ((1<>1)) 
          and (ref_0.ttt *
-- 378409503
 ref_2.student_id4)) as subq_0
    left join students as ref_3
        right join (select  
              ref_5.student_id4 as c0, 
              ref_6.student_id3 as c1
            from 
              students3 as ref_4
                  right join students3 as ref_5
                  on (ref_5.ttt %
-- 608413784
 ref_5.xxxxxxxx)
                inner join students as ref_6
                on (ref_4.student_id4 = ref_6.student_id )
            where ref_4.xxxxxxxx OR
-- 887077888
 ref_5.xxxxxxxx) as subq_1
        on (null OR
-- 1857756970
 null)
      inner join (select  
              ref_7.student_id4 as c0
            from 
              students3 as ref_7
            where 76 is NULL) as subq_2
        right join students3 as ref_8
        on (subq_2.c0 = ref_8.student_id4 )
      on (subq_1.c0 is not NULL)
    on (ref_8.ttt is NULL)
where (VALUES
-- 588965557
(
      ref_3.student_id2) XOR
-- 1541027284
 ref_8.ttt) 
  or ((((select ttt from students3)
           ^
-- 1943003493
 ref_8.ttt) 
      and (ref_8.xxxxxxxx <
-- 1789376348
 subq_0.c0)) 
    or ((ref_8.ttt =
-- 298625210
 ref_8.ttt) 
      and ((ref_8.ttt &&
-- 1892066601
 (select ttt from students3)
            ) 
        or ((EXISTS (
            select  
                subq_1.c0 as c0, 
                subq_0.c0 as c1, 
                ref_3.student_id3 as c2, 
                subq_2.c0 as c3, 
                subq_0.c0 as c4, 
                subq_2.c0 as c5, 
                subq_1.c0 as c6, 
                ref_8.ttt as c7, 
                subq_2.c0 as c8, 
                ref_3.student_id3 as c9, 
                subq_0.c1 as c10, 
                ref_3.student_id2 as c11, 
                ref_8.xxxxxxxx as c12
              from 
                students3 as ref_9
              where ref_9.xxxxxxxx LIKE
-- 1329202900
 ref_8.ttt)) 
          or (subq_0.c1 is not NULL)))))