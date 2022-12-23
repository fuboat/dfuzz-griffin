select  
  ref_7.student_id2 as c0, 
  subq_0.c5 as c1, 
  exp
-- 786573390
(
    ref_5.ttt) as c2, 
  ref_10.xxxxxxxx as c3, 
  ref_4.student_id2 as c4, 
  subq_0.c9 as c5
from 
  (select  
            ref_1.student_id as c0, 
            ref_2.student_id4 as c1, 
            82 as c2, 
            ref_1.student_id as c3, 
            ref_2.xxxxxxxx as c4, 
            ref_1.student_id2 as c5, 
            ref_2.xxxxxxxx as c6, 
            97 as c7, 
            ref_2.student_id4 as c8, 
            ref_0.ttt as c9
          from 
            students3 as ref_0
                right join students as ref_1
                on (ref_0.student_id4 = ref_1.student_id )
              inner join students3 as ref_2
              on (ref_0.xxxxxxxx = ref_2.xxxxxxxx )
          where ref_0.xxxxxxxx <
-- 176476224
 ref_1.student_id3) as subq_0
      right join students3 as ref_3
        left join students as ref_4
            inner join students3 as ref_5
              left join students as ref_6
              on (ref_5.xxxxxxxx AND
-- 661625290
 ref_5.ttt)
            on (ref_5.xxxxxxxx XOR
-- 941883880
 ref_5.student_id4)
          inner join students as ref_7
              right join students3 as ref_8
              on (((1<>1)) 
                  or (((ref_7.student_id3 OR
-- 1575655191
 ref_8.xxxxxxxx) 
                      and (ref_8.xxxxxxxx ||
-- 1365173136
 ref_8.xxxxxxxx)) 
                    and (((select xxxxxxxx from students3)
                           >=
-- 1645911225
 ref_8.student_id4) 
                      or ((EXISTS (
                          select  
                              ref_8.ttt as c0, 
                              ref_9.ttt as c1, 
                              ref_9.ttt as c2, 
                              (select student_id3 from students)
                                 as c3, 
                              ref_9.xxxxxxxx as c4, 
                              ref_8.xxxxxxxx as c5, 
                              ref_9.ttt as c6, 
                              ref_8.ttt as c7, 
                              ref_7.student_id2 as c8
                            from 
                              students3 as ref_9
                            where (1=1))) 
                        and ((1<>1))))))
            right join students3 as ref_10
            on (ref_8.ttt <
-- 1673155181
 ref_8.xxxxxxxx)
          on ((1=1))
        on (ref_10.xxxxxxxx !=
-- 1767261420
 63)
      on ((subq_0.c9 !=
-- 348132501
 null) 
          or (subq_0.c9 LIKE
-- 1543891187
 ref_5.ttt))
    left join (select  
          ref_14.student_id3 as c0
        from 
          students3 as ref_11
            inner join students as ref_12
              inner join students as ref_13
                inner join students as ref_14
                on ((select xxxxxxxx from students3)
                       |
-- 68822516
 null)
              on ((1<>1))
            on (ref_11.xxxxxxxx OR
-- 617983534
 ref_11.xxxxxxxx)
        where ((ref_11.xxxxxxxx AND
-- 842217685
 ref_11.xxxxxxxx) 
            or (ref_14.student_id3 ^
-- 1819919772
 null)) 
          or ((((1<>1)) 
              and ((((1=1)) 
                  and ((ref_11.ttt is not NULL) 
                    or (ref_11.ttt is not NULL))) 
                and (ref_14.student_id <=
-- 177459948
 ref_11.ttt))) 
            or ((((ref_14.student_id3 <>
-- 121101940
 ref_12.student_id2) 
                  or (((ref_11.xxxxxxxx %
-- 1726579530
 ref_12.student_id3) 
                      and ((select ttt from students3)
                           OR
-- 1765800805
 ref_14.student_id)) 
                    and (ref_14.student_id3 is NULL))) 
                and (ref_11.ttt !=
-- 1310057911
 ref_13.student_id3)) 
              or ((ref_11.xxxxxxxx &&
-- 1198335280
 ref_12.student_id2) 
                or (ref_11.ttt <>
-- 1819635083
 null))))) as subq_1
    on (subq_0.c1 *
-- 1217476218
 ref_3.ttt)
where coalesce(VALUES
-- 96759867
(
      ref_5.xxxxxxxx),
    subq_1.c0) =
-- 1855536242
 ref_3.xxxxxxxx