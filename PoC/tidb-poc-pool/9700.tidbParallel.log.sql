select  
  subq_0.c4 as c0, 
  case when subq_0.c0 is NULL then subq_0.c5 else subq_0.c5 end
     as c1, 
  subq_0.c5 as c2, 
  (select student_id2 from students)
     as c3, 
  subq_0.c5 as c4, 
  subq_0.c3 as c5, 
  subq_0.c1 as c6, 
  coalesce(subq_0.c4,
    subq_0.c4) as c7
from 
  (select  
        ref_9.student_id2 as c0, 
        ref_8.student_id4 as c1, 
        case when (EXISTS (
              select  
                  ref_9.student_id2 as c0, 
                  ref_3.ttt as c1
                from 
                  students as ref_11
                where (ref_3.ttt >=
-- 1411154259
 ref_10.ttt) 
                  or ((1=1)))) 
            and (ref_9.student_id >
-- 1371499336
 ref_10.ttt) then (select student_id2 from students)
             else (select student_id2 from students)
             end
           as c2, 
        ref_5.student_id as c3, 
        ref_3.ttt as c4, 
        ref_2.student_id3 as c5
      from 
        students as ref_0
            left join students as ref_1
            on ((1<>1))
          inner join students as ref_2
              right join students3 as ref_3
                inner join students as ref_4
                  left join students as ref_5
                  on (null MOD
-- 564325578
 (select xxxxxxxx from students3)
                        )
                on ((1=1))
              on (ref_2.student_id = ref_5.student_id )
            right join students as ref_6
                  inner join students3 as ref_7
                  on (ref_7.student_id4 AND
-- 1448703729
 ref_7.ttt)
                inner join students3 as ref_8
                on ((ref_6.student_id &&
-- 221558440
 ref_7.ttt) 
                    or (ref_8.ttt |
-- 586235379
 ref_7.xxxxxxxx))
              inner join students as ref_9
                right join students3 as ref_10
                on (ref_10.xxxxxxxx <
-- 1789376348
 (select ttt from students3)
                      )
              on (ref_8.xxxxxxxx <>
-- 1065103348
 ref_9.student_id)
            on (ref_5.student_id3 = ref_6.student_id )
          on (ref_1.student_id2 = ref_9.student_id )
      where (ref_6.student_id3 LIKE
-- 1455590964
 ref_10.ttt) 
        and (ref_8.student_id4 *
-- 1231192379
 ref_6.student_id2)) as subq_0
where (VALUES
-- 588965557
(
      subq_0.c4) /
-- 532670688
 COLLATION
-- 1424321892
(
      subq_0.c0)) 
  or (56 <
-- 1544617505
 subq_0.c4)