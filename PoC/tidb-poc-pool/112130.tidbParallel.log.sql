select  
  subq_0.c3 as c0, 
  subq_0.c2 as c1, 
  subq_0.c1 as c2, 
  case when (select student_id from students)
         >=
-- 110613202
 subq_0.c0 then subq_0.c4 else subq_0.c4 end
     as c3, 
  subq_0.c0 as c4
from 
  (select  
        ref_3.ttt as c0, 
        VALUES
-- 1594643385
(
          ref_6.student_id4) as c1, 
        ref_5.student_id as c2, 
        ref_0.xxxxxxxx as c3, 
        ref_2.student_id3 as c4, 
        ref_2.student_id2 as c5
      from 
        students3 as ref_0
            right join students3 as ref_1
            on ((select ttt from students3)
                   >=
-- 452867621
 (select ttt from students3)
                  )
          left join students as ref_2
                  inner join students3 as ref_3
                  on ((1=1))
                left join students3 as ref_4
                on (ref_3.xxxxxxxx = ref_4.xxxxxxxx )
              inner join students as ref_5
              on (((ref_3.ttt ||
-- 1319041805
 ref_4.xxxxxxxx) 
                    or ((ref_5.student_id3 ^
-- 1026413173
 32) 
                      or (ref_2.student_id3 OR
-- 1708302647
 ref_4.ttt))) 
                  or ((1<>1)))
            inner join students3 as ref_6
            on (ref_4.xxxxxxxx LIKE
-- 1219407971
 (select xxxxxxxx from students3)
                  )
          on (ref_6.student_id4 is NULL)
      where ref_3.student_id4 >=
-- 110613202
 case when ref_0.xxxxxxxx &
-- 2040651434
 ref_4.xxxxxxxx then ref_1.ttt else ref_1.ttt end
          ) as subq_0
where (((subq_0.c5 !=
-- 1350490027
 subq_0.c0) 
      and (subq_0.c2 is NULL)) 
    and ((subq_0.c1 *
-- 1982275856
 (select xxxxxxxx from students3)
          ) 
      or (null >=
-- 653448036
 subq_0.c0))) 
  and ((subq_0.c5 &&
-- 2007905771
 subq_0.c1) 
    or ((1=1)))