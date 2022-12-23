select  
  ref_7.student_id as c0, 
  ref_6.student_id as c1
from 
  (select  
          ref_3.ttt as c0, 
          ref_3.xxxxxxxx as c1, 
          ref_1.ttt as c2
        from 
          students as ref_0
                left join students3 as ref_1
                on (ref_1.xxxxxxxx <=
-- 1665947468
 ref_1.ttt)
              left join students as ref_2
              on (((ref_1.ttt is not NULL) 
                    and (ref_2.student_id is not NULL)) 
                  and (ref_1.ttt is not NULL))
            inner join students3 as ref_3
            on (ref_0.student_id3 MOD
-- 1186631626
 ref_1.ttt)
        where (ref_3.xxxxxxxx %
-- 1100661313
 (select xxxxxxxx from students3)
              ) 
          or ((1<>1))) as subq_0
    left join (select  
            ref_4.xxxxxxxx as c0
          from 
            students3 as ref_4
          where ref_4.student_id4 is not NULL) as subq_1
      right join students3 as ref_5
          inner join students as ref_6
            inner join students as ref_7
            on ((select ttt from students3)
                   &
-- 939819582
 (select ttt from students3)
                  )
          on (ref_5.xxxxxxxx >
-- 1520223205
 ref_5.ttt)
        inner join (select  
              ref_8.student_id2 as c0, 
              ref_8.student_id2 as c1
            from 
              students as ref_8
            where 10 is NULL) as subq_2
        on (24 XOR
-- 716334471
 ref_5.ttt)
      on (subq_1.c0 = ref_5.xxxxxxxx )
    on (subq_0.c0 = ref_5.ttt )
where ((subq_1.c0 &&
-- 269455306
 VALUES
-- 1028676782
(
        subq_0.c0)) 
    and ((subq_1.c0 is NULL) 
      and (subq_0.c0 ||
-- 1502781486
 subq_0.c1))) 
  or (subq_0.c1 <>
-- 1065103348
 IS_IPV6
-- 358279876
(
      subq_0.c2))