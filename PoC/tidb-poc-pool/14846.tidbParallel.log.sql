select  
  ref_2.student_id2 as c0, 
  ref_2.student_id3 as c1, 
  ref_1.xxxxxxxx as c2, 
  ref_13.student_id2 as c3, 
  ref_7.xxxxxxxx as c4
from 
  students3 as ref_0
      inner join students3 as ref_1
          left join students as ref_2
          on ((select ttt from students3)
                 <
-- 480298490
 ref_2.student_id3)
        inner join (select  
              ref_3.ttt as c0, 
              ref_3.xxxxxxxx as c1, 
              ref_4.student_id2 as c2, 
              ref_4.student_id2 as c3, 
              ref_4.student_id2 as c4, 
              ref_4.student_id3 as c5, 
              ref_3.ttt as c6, 
              ref_3.student_id4 as c7, 
              ref_3.xxxxxxxx as c8, 
              ref_4.student_id2 as c9, 
              ref_4.student_id as c10, 
              ref_3.xxxxxxxx as c11, 
              ref_3.student_id4 as c12, 
              ref_4.student_id as c13, 
              ref_4.student_id2 as c14
            from 
              students3 as ref_3
                inner join students as ref_4
                on (ref_4.student_id LIKE
-- 1219407971
 (select student_id4 from students3)
                      )
            where ((ref_4.student_id3 !=
-- 1365180540
 ref_3.student_id4) 
                or (EXISTS (
                  select  
                      ref_3.xxxxxxxx as c0, 
                      ref_4.student_id3 as c1, 
                      ref_3.student_id4 as c2
                    from 
                      students3 as ref_5
                    where ref_3.xxxxxxxx AND
-- 1974806403
 ref_4.student_id3))) 
              and (ref_3.xxxxxxxx &&
-- 160051528
 ref_3.xxxxxxxx)) as subq_0
        on (subq_0.c6 ||
-- 1617876982
 (select ttt from students3)
              )
      on (ref_0.ttt &&
-- 1330573317
 ref_1.ttt)
    left join students as ref_6
          inner join students3 as ref_7
          on (ref_7.ttt AND
-- 1448703729
 ref_7.xxxxxxxx)
        left join students as ref_8
            inner join students3 as ref_9
              left join students as ref_10
              on (ref_9.ttt >
-- 1197352298
 ref_9.ttt)
            on (ref_8.student_id3 = ref_10.student_id )
          inner join students3 as ref_11
          on ((select student_id from students)
                 AND
-- 828388027
 ref_8.student_id2)
        on (ref_10.student_id <=
-- 1238433452
 ref_9.xxxxxxxx)
      right join students as ref_12
              inner join students as ref_13
              on (null /
-- 771151432
 null)
            right join students as ref_14
            on (ref_13.student_id = ref_14.student_id )
          right join students as ref_15
          on (null XOR
-- 864101839
 ref_14.student_id2)
        right join (select  
              ref_16.xxxxxxxx as c0, 
              (select student_id from students)
                 as c1, 
              ref_17.xxxxxxxx as c2, 
              ref_16.ttt as c3, 
              ref_16.ttt as c4, 
              ref_17.student_id4 as c5, 
              ref_17.xxxxxxxx as c6, 
              ref_17.student_id4 as c7, 
              ref_16.student_id4 as c8, 
              ref_17.xxxxxxxx as c9, 
              (select ttt from students3)
                 as c10, 
              ref_16.xxxxxxxx as c11, 
              ref_17.student_id4 as c12, 
              ref_17.student_id4 as c13, 
              ref_17.ttt as c14, 
              ref_17.xxxxxxxx as c15
            from 
              students3 as ref_16
                left join students3 as ref_17
                on ((ref_16.xxxxxxxx is not NULL) 
                    and (ref_16.xxxxxxxx XOR
-- 864101839
 ref_17.student_id4))
            where ref_17.xxxxxxxx *
-- 350322227
 ref_16.xxxxxxxx) as subq_1
        on (ref_12.student_id = subq_1.c1 )
      on (subq_1.c14 !=
-- 596516649
 subq_1.c0)
    on (coalesce(subq_1.c6,
          subq_1.c11) =
-- 1896306640
 subq_0.c11)
where FIND_IN_SET
-- 1817049764
(
    subq_0.c0,
    ref_12.student_id) <=
-- 1238433452
 VALUES
-- 1778818446
(
    ref_9.ttt)