select  
  case when subq_1.c1 is not NULL then subq_1.c1 else subq_1.c1 end
     as c0, 
  subq_1.c0 as c1, 
  subq_1.c0 as c2, 
  subq_1.c0 as c3, 
  case when (EXISTS (
        select  
            ref_5.student_id4 as c0
          from 
            students3 as ref_4
              inner join students3 as ref_5
                inner join students3 as ref_6
                on (EXISTS (
                    select  
                        ref_7.student_id2 as c0, 
                        subq_1.c0 as c1, 
                        subq_1.c1 as c2, 
                        ref_7.student_id2 as c3
                      from 
                        students as ref_7
                      where ref_7.student_id is not NULL))
              on (((ref_5.xxxxxxxx *
-- 2138692985
 ref_5.ttt) 
                    or (ref_5.ttt is NULL)) 
                  or (ref_4.student_id4 MOD
-- 1353162969
 ref_4.xxxxxxxx))
          where ref_4.ttt OR
-- 756281488
 ref_4.student_id4)) 
      or (null &
-- 223519192
 (select xxxxxxxx from students3)
          ) then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     as c4, 
  subq_1.c1 as c5
from 
  (select  
        subq_0.c0 as c0, 
        (select student_id4 from students3)
           as c1
      from 
        (select  
                ref_0.student_id3 as c0, 
                ref_0.student_id3 as c1
              from 
                students as ref_0
              where EXISTS (
                select  
                    ref_1.student_id as c0, 
                    ref_1.student_id2 as c1, 
                    ref_1.student_id as c2, 
                    ref_1.student_id2 as c3, 
                    ref_1.student_id2 as c4, 
                    ref_0.student_id2 as c5
                  from 
                    students as ref_1
                  where (((1<>1)) 
                      and ((select xxxxxxxx from students3)
                           >=
-- 1364008901
 ref_0.student_id3)) 
                    and (ref_0.student_id3 *
-- 282796385
 (select xxxxxxxx from students3)
                        ))) as subq_0
          right join students3 as ref_2
            inner join students as ref_3
            on ((ref_2.ttt =
-- 1665027998
 ref_2.xxxxxxxx) 
                or (((select student_id3 from students)
                       is not NULL) 
                  and (ref_2.xxxxxxxx >=
-- 1774915278
 ref_2.xxxxxxxx)))
          on ((1<>1))
      where (1=1)) as subq_1
where ((VALUES
-- 75570653
(
        subq_1.c0) LIKE
-- 2093469182
 (select ttt from students3)
        ) 
    or (COERCIBILITY
-- 579153405
(
        coalesce(log
-- 147075857
(
            subq_1.c0,
            null),
          subq_1.c0)) %
-- 643434610
 (select ttt from students3)
        )) 
  and (subq_1.c1 is not NULL)