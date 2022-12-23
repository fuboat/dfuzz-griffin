select  
  subq_1.c4 as c0, 
  subq_1.c1 as c1, 
  subq_1.c3 as c2, 
  subq_1.c0 as c3, 
  subq_1.c7 as c4, 
  subq_1.c1 as c5, 
  FIND_IN_SET
-- 1670195800
(
    subq_1.c6,
    subq_1.c6) as c6
from 
  (select  
        subq_0.c13 as c0, 
        ref_1.student_id as c1, 
        ref_0.ttt as c2, 
        subq_0.c3 as c3, 
        subq_0.c1 as c4, 
        subq_0.c2 as c5, 
        subq_0.c12 as c6, 
        (select student_id3 from students)
           as c7
      from 
        students3 as ref_0
            left join students as ref_1
            on ((select xxxxxxxx from students3)
                   OR
-- 1671124114
 ref_1.student_id3)
          right join (select  
                ref_2.ttt as c0, 
                ref_2.ttt as c1, 
                ref_2.xxxxxxxx as c2, 
                ref_2.ttt as c3, 
                ref_2.ttt as c4, 
                ref_2.xxxxxxxx as c5, 
                ref_2.xxxxxxxx as c6, 
                19 as c7, 
                ref_2.student_id4 as c8, 
                ref_2.xxxxxxxx as c9, 
                20 as c10, 
                ref_2.student_id4 as c11, 
                ref_2.student_id4 as c12, 
                ref_2.ttt as c13, 
                19 as c14
              from 
                students3 as ref_2
              where (1=1)) as subq_0
          on ((ref_0.xxxxxxxx is NULL) 
              and ((select ttt from students3)
                   |
-- 1150724923
 subq_0.c8))
      where (EXISTS (
          select  
              subq_0.c1 as c0, 
              ref_4.student_id2 as c1, 
              67 as c2, 
              subq_0.c8 as c3, 
              ref_3.xxxxxxxx as c4, 
              subq_0.c3 as c5, 
              subq_0.c11 as c6, 
              ref_6.student_id as c7, 
              ref_6.student_id as c8, 
              ref_0.student_id4 as c9, 
              subq_0.c12 as c10
            from 
              students3 as ref_3
                  inner join students as ref_4
                  on (((subq_0.c6 OR
-- 850375125
 ref_0.xxxxxxxx) 
                        and ((ref_4.student_id2 is NULL) 
                          or (subq_0.c6 !=
-- 240738543
 subq_0.c6))) 
                      or ((ref_1.student_id2 is NULL) 
                        and (EXISTS (
                          select  
                              ref_4.student_id3 as c0, 
                              16 as c1, 
                              ref_0.student_id4 as c2, 
                              subq_0.c11 as c3, 
                              93 as c4
                            from 
                              students3 as ref_5
                            where (1=1)))))
                inner join students as ref_6
                on (subq_0.c10 ^
-- 1498921849
 subq_0.c2)
            where ref_3.xxxxxxxx OR
-- 765030798
 subq_0.c4)) 
        or ((ref_0.ttt >
-- 1945973061
 subq_0.c2) 
          and (EXISTS (
            select  
                ref_7.student_id3 as c0, 
                57 as c1, 
                ref_7.student_id as c2, 
                ref_1.student_id2 as c3, 
                ref_1.student_id as c4, 
                ref_1.student_id as c5, 
                ref_0.student_id4 as c6, 
                ref_1.student_id3 as c7, 
                ref_0.student_id4 as c8, 
                subq_0.c12 as c9, 
                ref_7.student_id2 as c10, 
                ref_7.student_id2 as c11, 
                subq_0.c2 as c12, 
                ref_1.student_id2 as c13, 
                subq_0.c6 as c14, 
                ref_0.ttt as c15
              from 
                students as ref_7
                  left join students as ref_8
                  on ((subq_0.c4 |
-- 1150724923
 ref_7.student_id2) 
                      or ((subq_0.c1 MOD
-- 875147163
 subq_0.c13) 
                        or (ref_8.student_id2 MOD
-- 1345912263
 subq_0.c9)))
              where subq_0.c7 /
-- 1720307456
 subq_0.c6)))) as subq_1
where subq_1.c4 OR
-- 932163249
 VALUES
-- 624402974
(
    subq_1.c5)