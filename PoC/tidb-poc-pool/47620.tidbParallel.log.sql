select  
  subq_0.c11 as c0
from 
  (select  
        ref_10.ttt as c0, 
        ref_10.xxxxxxxx as c1, 
        ref_0.ttt as c2, 
        ref_0.ttt as c3, 
        ref_0.xxxxxxxx as c4, 
        ref_1.student_id4 as c5, 
        ref_0.student_id4 as c6, 
        ref_7.student_id4 as c7, 
        ref_10.student_id4 as c8, 
        ref_5.xxxxxxxx as c9, 
        ref_5.student_id4 as c10, 
        coalesce(ref_10.ttt,
          ref_2.ttt) as c11
      from 
        students3 as ref_0
          right join students3 as ref_1
                left join students3 as ref_2
                on (EXISTS (
                    select  
                        ref_1.student_id4 as c0, 
                        ref_2.student_id4 as c1, 
                        ref_3.student_id4 as c2, 
                        ref_3.student_id4 as c3, 
                        (select xxxxxxxx from students3)
                           as c4, 
                        ref_3.ttt as c5, 
                        ref_2.xxxxxxxx as c6, 
                        ref_3.student_id4 as c7, 
                        ref_2.student_id4 as c8, 
                        26 as c9, 
                        98 as c10
                      from 
                        students3 as ref_3
                      where EXISTS (
                        select  
                            ref_2.ttt as c0, 
                            ref_1.ttt as c1, 
                            ref_4.student_id3 as c2, 
                            ref_3.student_id4 as c3, 
                            ref_4.student_id2 as c4, 
                            ref_2.student_id4 as c5, 
                            ref_4.student_id3 as c6, 
                            ref_4.student_id2 as c7, 
                            ref_2.xxxxxxxx as c8, 
                            ref_3.xxxxxxxx as c9, 
                            ref_1.xxxxxxxx as c10, 
                            ref_3.xxxxxxxx as c11, 
                            ref_1.ttt as c12, 
                            ref_2.ttt as c13
                          from 
                            students as ref_4
                          where (1<>1))))
              inner join students3 as ref_5
              on ((ref_1.student_id4 LIKE
-- 1057256109
 ref_1.ttt) 
                  and (((ref_1.ttt !=
-- 1431016449
 ref_2.xxxxxxxx) 
                      and ((ref_2.student_id4 %
-- 1675498940
 ref_1.student_id4) 
                        or (ref_5.ttt ^
-- 1571667694
 ref_5.xxxxxxxx))) 
                    or (ref_2.student_id4 &
-- 648732992
 ref_5.ttt)))
            right join students3 as ref_6
                  left join students3 as ref_7
                  on (EXISTS (
                      select  
                          ref_8.student_id2 as c0
                        from 
                          students as ref_8
                        where (1<>1)))
                right join students as ref_9
                on (ref_9.student_id |
-- 1660641217
 ref_9.student_id3)
              inner join students3 as ref_10
              on (ref_10.student_id4 /
-- 670406819
 ref_6.ttt)
            on ((1=1))
          on ((ref_6.student_id4 &&
-- 1941754140
 ref_2.xxxxxxxx) 
              and (((1=1)) 
                or (ref_10.student_id4 *
-- 674087531
 ref_1.ttt)))
      where (ref_9.student_id <>
-- 1494041167
 ref_9.student_id) 
        or (VALUES
-- 1650184072
(
            ref_5.xxxxxxxx) <
-- 690111448
 ref_1.ttt)) as subq_0
where 27 <=
-- 1045862310
 subq_0.c3