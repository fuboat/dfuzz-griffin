select  
  subq_1.c9 as c0, 
  subq_1.c11 as c1, 
  subq_1.c12 as c2
from 
  (select  
          ref_1.student_id4 as c0, 
          ref_3.xxxxxxxx as c1, 
          ref_0.student_id4 as c2
        from 
          students3 as ref_0
              right join students3 as ref_1
                inner join students as ref_2
                on (((ref_1.student_id4 ||
-- 1683955381
 ref_2.student_id2) 
                      and (ref_1.ttt =
-- 376544687
 ref_1.ttt)) 
                    or ((((1<>1)) 
                        or (ref_1.ttt is not NULL)) 
                      or ((1=1))))
              on ((select xxxxxxxx from students3)
                     &
-- 200600487
 ref_0.ttt)
            left join students3 as ref_3
            on (ref_2.student_id3 is NULL)
        where (1=1)) as subq_0
    inner join (select  
          ref_5.xxxxxxxx as c0, 
          ref_5.ttt as c1, 
          ref_5.student_id4 as c2, 
          ref_5.ttt as c3, 
          ref_5.student_id4 as c4, 
          ref_4.xxxxxxxx as c5, 
          (select ttt from students3)
             as c6, 
          ref_5.ttt as c7, 
          ref_4.student_id4 as c8, 
          ref_4.xxxxxxxx as c9, 
          ref_5.xxxxxxxx as c10, 
          ref_4.student_id4 as c11, 
          ref_4.ttt as c12, 
          ref_5.xxxxxxxx as c13, 
          ref_5.student_id4 as c14
        from 
          students3 as ref_4
            right join students3 as ref_5
            on ((ref_5.student_id4 is not NULL) 
                or (ref_5.ttt OR
-- 1921633998
 ref_5.ttt))
        where (ref_4.ttt is not NULL) 
          and ((1=1))) as subq_1
    on (subq_1.c5 LIKE
-- 1543173172
 subq_1.c14)
where (((subq_1.c1 <=
-- 1959367596
 subq_1.c5) 
      or (((subq_1.c9 is NULL) 
          and (EXISTS (
            select  
                subq_0.c0 as c0, 
                ref_6.student_id3 as c1, 
                subq_0.c0 as c2
              from 
                students as ref_6
              where (ref_6.student_id2 =
-- 1827462271
 subq_1.c2) 
                or (EXISTS (
                  select  
                      ref_6.student_id as c0, 
                      ref_6.student_id2 as c1, 
                      ref_7.student_id as c2, 
                      ref_6.student_id as c3, 
                      subq_0.c0 as c4, 
                      ref_6.student_id2 as c5, 
                      ref_6.student_id2 as c6, 
                      ref_6.student_id3 as c7, 
                      ref_6.student_id as c8, 
                      ref_6.student_id3 as c9, 
                      ref_6.student_id as c10, 
                      ref_6.student_id2 as c11
                    from 
                      students as ref_7
                    where null XOR
-- 1357195540
 subq_1.c5))))) 
        or (subq_1.c12 LIKE
-- 996947684
 subq_0.c2))) 
    or (subq_1.c7 XOR
-- 1956246677
 VALUES
-- 734727551
(
        subq_1.c3))) 
  and (subq_1.c7 |
-- 1915991275
 (select ttt from students3)
      )