select  
  subq_2.c3 as c0, 
  subq_1.c1 as c1
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          89 as c3, 
          (select student_id3 from students)
             as c4, 
          ref_0.student_id as c5
        from 
          students as ref_0
        where DATE_FORMAT
-- 1375230326
(
            (select xxxxxxxx from students3)
              ,
            ref_0.student_id) MOD
-- 1981451587
 null) as subq_0
    inner join (select  
            ref_4.student_id4 as c0, 
            ref_2.student_id3 as c1, 
            ref_4.student_id4 as c2
          from 
            students3 as ref_1
                inner join students as ref_2
                on (ref_1.ttt is not NULL)
              right join students3 as ref_3
                inner join students3 as ref_4
                  right join students3 as ref_5
                  on ((ref_5.ttt OR
-- 1545073913
 ref_5.ttt) 
                      and ((EXISTS (
                          select  
                              91 as c0, 
                              ref_6.student_id3 as c1, 
                              ref_5.ttt as c2, 
                              ref_4.student_id4 as c3, 
                              81 as c4, 
                              ref_4.xxxxxxxx as c5, 
                              ref_6.student_id3 as c6, 
                              ref_5.ttt as c7, 
                              ref_4.student_id4 as c8, 
                              ref_5.ttt as c9, 
                              ref_4.ttt as c10, 
                              ref_4.student_id4 as c11, 
                              ref_4.student_id4 as c12, 
                              ref_4.ttt as c13, 
                              ref_4.student_id4 as c14, 
                              ref_4.student_id4 as c15
                            from 
                              students as ref_6
                            where (ref_6.student_id2 !=
-- 1930325509
 ref_6.student_id3) 
                              and ((1=1)))) 
                        or ((1<>1))))
                on (ref_3.student_id4 = ref_4.student_id4 )
              on (ref_2.student_id is NULL)
          where ref_3.xxxxxxxx =
-- 490371616
 ref_4.ttt) as subq_1
      right join (select  
            61 as c0, 
            ref_7.student_id as c1, 
            ref_7.student_id2 as c2, 
            ref_7.student_id2 as c3, 
            ref_7.student_id as c4, 
            (select xxxxxxxx from students3)
               as c5, 
            ref_7.student_id as c6, 
            ref_7.student_id3 as c7, 
            ref_7.student_id as c8
          from 
            students as ref_7
          where ref_7.student_id *
-- 852144106
 null) as subq_2
      on (subq_2.c0 is not NULL)
    on ((ATAN
-- 1936196847
(
            subq_2.c5,
            (select ttt from students3)
              ) !=
-- 1887372903
 subq_2.c8) 
        and (subq_2.c5 XOR
-- 1992301602
 (select ttt from students3)
            ))
where ELT
-- 943029673
(
    subq_0.c0,
    VALUES
-- 503644409
(
      subq_2.c5)) MOD
-- 120027587
 subq_2.c4