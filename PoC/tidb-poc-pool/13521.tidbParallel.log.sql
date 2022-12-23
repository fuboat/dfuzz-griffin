select  
  coalesce(subq_0.c3,
    (select xxxxxxxx from students3)
      ) as c0, 
  subq_0.c1 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4
from 
  (select  
        ref_0.student_id as c0, 
        ref_3.student_id as c1, 
        ref_2.xxxxxxxx as c2, 
        case when ref_2.xxxxxxxx <
-- 933110197
 ref_6.ttt then VALUES
-- 540380270
(
            ref_7.xxxxxxxx) else VALUES
-- 540380270
(
            ref_7.xxxxxxxx) end
           as c3
      from 
        students as ref_0
              left join students as ref_1
              on (ref_0.student_id2 !=
-- 783368690
 null)
            right join students3 as ref_2
              right join students as ref_3
                  right join students as ref_4
                  on (ref_4.student_id2 is NULL)
                right join students as ref_5
                  right join students3 as ref_6
                  on (ref_5.student_id = ref_6.student_id4 )
                on ((select student_id4 from students3)
                       <>
-- 824272813
 ref_6.ttt)
              on (ref_2.student_id4 = ref_6.student_id4 )
            on (ref_0.student_id2 *
-- 439493451
 ref_0.student_id3)
          inner join students3 as ref_7
          on (ref_2.xxxxxxxx = ref_7.xxxxxxxx )
      where ((ref_4.student_id is NULL) 
          and (ref_1.student_id2 !=
-- 1365180540
 51)) 
        or ((select student_id4 from students3)
             LIKE
-- 1472576335
 ref_2.xxxxxxxx)) as subq_0
where (((subq_0.c3 |
-- 257675105
 null) 
      and (((select ttt from students3)
             ||
-- 1959343768
 subq_0.c3) 
        or (EXP
-- 1763360602
(
            subq_0.c2) OR
-- 1426819080
 (select xxxxxxxx from students3)
            ))) 
    or ((coalesce(null,
          YEARWEEK
-- 527386450
(
            subq_0.c3)) OR
-- 1426819080
 subq_0.c2) 
      or ((select ttt from students3)
           /
-- 1476153275
 subq_0.c2))) 
  or (subq_0.c1 >
-- 846942590
 null)