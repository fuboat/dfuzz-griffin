select  
  subq_0.c0 as c0
from 
  (select  
        ref_8.xxxxxxxx as c0
      from 
        students3 as ref_0
            inner join students3 as ref_1
            on (ref_1.student_id4 LIKE
-- 892240124
 ref_1.student_id4)
          left join students3 as ref_2
              inner join students as ref_3
                left join students3 as ref_4
                  inner join students as ref_5
                  on (ref_4.xxxxxxxx >
-- 1525132395
 ref_4.ttt)
                on (ref_3.student_id3 = ref_4.student_id4 )
              on ((((ref_2.xxxxxxxx |
-- 263504479
 ref_2.xxxxxxxx) 
                      or ((select xxxxxxxx from students3)
                           <=
-- 1486431803
 ref_2.xxxxxxxx)) 
                    or (null ||
-- 1478332816
 ref_3.student_id)) 
                  and ((EXISTS (
                      select  
                          ref_4.ttt as c0, 
                          ref_5.student_id2 as c1, 
                          ref_3.student_id as c2, 
                          ref_6.xxxxxxxx as c3, 
                          ref_4.xxxxxxxx as c4, 
                          ref_5.student_id3 as c5, 
                          ref_4.xxxxxxxx as c6, 
                          (select student_id3 from students)
                             as c7
                        from 
                          students3 as ref_6
                        where (1=1))) 
                    and (ref_2.xxxxxxxx &&
-- 450511661
 ref_3.student_id3)))
            left join students as ref_7
              inner join students3 as ref_8
              on (ref_7.student_id3 AND
-- 2001219613
 ref_8.xxxxxxxx)
            on ((ref_2.xxxxxxxx ||
-- 678565055
 ref_8.ttt) 
                and (((ref_8.xxxxxxxx OR
-- 414588637
 ref_2.xxxxxxxx) 
                    or ((1<>1))) 
                  or ((EXISTS (
                      select  
                          ref_5.student_id3 as c0, 
                          ref_2.xxxxxxxx as c1, 
                          ref_4.student_id4 as c2, 
                          ref_9.ttt as c3, 
                          ref_2.ttt as c4, 
                          ref_3.student_id3 as c5, 
                          ref_4.ttt as c6
                        from 
                          students3 as ref_9
                        where EXISTS (
                          select  
                              ref_9.student_id4 as c0, 
                              ref_2.student_id4 as c1, 
                              ref_2.student_id4 as c2
                            from 
                              students as ref_10
                            where (1=1)))) 
                    or (ref_8.xxxxxxxx XOR
-- 1121298886
 ref_2.ttt))))
          on ((((ref_3.student_id %
-- 1633066900
 ref_7.student_id3) 
                  and (ref_4.xxxxxxxx *
-- 1403877784
 87)) 
                or ((1<>1))) 
              and (ref_2.ttt *
-- 2038862014
 ref_1.student_id4))
      where ref_2.xxxxxxxx |
-- 263504479
 ref_0.xxxxxxxx) as subq_0
where case when subq_0.c0 is not NULL then VALUES
-- 1872581555
(
      subq_0.c0) else VALUES
-- 1872581555
(
      subq_0.c0) end
     <>
-- 697306536
 nullif(subq_0.c0,
    subq_0.c0)