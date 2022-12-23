select  
  ref_4.student_id3 as c0, 
  ref_0.ttt as c1, 
  ref_10.ttt as c2
from 
  students3 as ref_0
    right join students as ref_1
              right join students as ref_2
              on ((select ttt from students3)
                     XOR
-- 941804289
 ref_2.student_id2)
            left join students as ref_3
            on (ref_1.student_id = ref_3.student_id )
          left join students as ref_4
              inner join students3 as ref_5
                right join students3 as ref_6
                on ((ref_6.student_id4 LIKE
-- 402903177
 null) 
                    or ((select ttt from students3)
                         OR
-- 1243439214
 ref_5.student_id4))
              on (((ref_5.xxxxxxxx >=
-- 1415505363
 ref_6.xxxxxxxx) 
                    or ((1<>1))) 
                  and ((ref_5.xxxxxxxx !=
-- 2145174067
 ref_4.student_id2) 
                    or (((1=1)) 
                      or ((EXISTS (
                          select  
                              (select student_id3 from students)
                                 as c0, 
                              ref_5.xxxxxxxx as c1, 
                              ref_5.xxxxxxxx as c2, 
                              (select student_id4 from students3)
                                 as c3, 
                              ref_6.ttt as c4, 
                              ref_6.ttt as c5, 
                              ref_4.student_id as c6
                            from 
                              students as ref_7
                            where (EXISTS (
                                select  
                                    ref_4.student_id3 as c0, 
                                    ref_8.student_id2 as c1, 
                                    ref_4.student_id2 as c2, 
                                    ref_5.ttt as c3, 
                                    ref_8.student_id2 as c4
                                  from 
                                    students as ref_8
                                  where (1=1))) 
                              and ((EXISTS (
                                  select  
                                      ref_7.student_id2 as c0, 
                                      ref_9.ttt as c1, 
                                      49 as c2, 
                                      ref_9.ttt as c3, 
                                      ref_7.student_id2 as c4, 
                                      ref_7.student_id2 as c5, 
                                      ref_7.student_id as c6, 
                                      17 as c7
                                    from 
                                      students3 as ref_9
                                    where ref_6.ttt OR
-- 1243439214
 ref_9.student_id4)) 
                                and (ref_5.ttt /
-- 653468858
 ref_5.xxxxxxxx)))) 
                        or (ref_5.xxxxxxxx <=
-- 1665947468
 ref_5.ttt)))))
            inner join students3 as ref_10
            on (ref_10.xxxxxxxx %
-- 1100661313
 ref_5.xxxxxxxx)
          on (ref_10.ttt <=
-- 1569229320
 ref_1.student_id)
        inner join (select  
              ref_11.ttt as c0
            from 
              students3 as ref_11
            where ref_11.ttt XOR
-- 1930772757
 ref_11.xxxxxxxx) as subq_0
        on (ref_5.xxxxxxxx ^
-- 1931513970
 ref_10.xxxxxxxx)
      right join (select  
            ref_12.student_id as c0, 
            ref_12.student_id as c1, 
            ref_12.student_id as c2, 
            ref_12.student_id as c3, 
            ref_12.student_id3 as c4
          from 
            students as ref_12
          where ((1<>1)) 
            or ((select xxxxxxxx from students3)
                 |
-- 845563291
 (select ttt from students3)
                )) as subq_1
      on (ref_5.xxxxxxxx OR
-- 1376035217
 VALUES
-- 1851329519
(
            ref_2.student_id))
    on (ref_5.xxxxxxxx =
-- 1896306640
 ref_0.xxxxxxxx)
where null <
-- 601385644
 ref_6.xxxxxxxx