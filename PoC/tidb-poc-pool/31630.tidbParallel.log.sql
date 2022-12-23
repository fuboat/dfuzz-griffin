select  
  subq_0.c8 as c0, 
  subq_0.c8 as c1, 
  subq_0.c8 as c2, 
  CONCAT
-- 1588695568
(
    subq_0.c9,
    subq_0.c7) as c3, 
  subq_0.c10 as c4, 
  subq_0.c0 as c5, 
  subq_0.c9 as c6, 
  subq_0.c6 as c7, 
  subq_0.c10 as c8, 
  subq_0.c10 as c9, 
  subq_0.c10 as c10
from 
  (select  
        ref_1.student_id4 as c0, 
        ref_4.xxxxxxxx as c1, 
        ref_0.student_id as c2, 
        ref_5.student_id2 as c3, 
        ref_2.student_id as c4, 
        ref_0.student_id2 as c5, 
        ref_3.student_id4 as c6, 
        ref_2.student_id as c7, 
        ref_2.student_id as c8, 
        ref_4.xxxxxxxx as c9, 
        ref_2.student_id3 as c10
      from 
        students as ref_0
          inner join students3 as ref_1
              left join students as ref_2
                  inner join students3 as ref_3
                  on ((ref_3.xxxxxxxx MOD
-- 1369602726
 ref_3.ttt) 
                      and ((ref_2.student_id3 >=
-- 1309383303
 ref_2.student_id3) 
                        and ((ref_3.xxxxxxxx &&
-- 498777856
 ref_3.ttt) 
                          and (ref_2.student_id |
-- 2033505236
 ref_2.student_id2))))
                left join students3 as ref_4
                on (ref_4.ttt MOD
-- 1941690360
 ref_3.ttt)
              on (ref_3.ttt ||
-- 76593093
 ref_1.student_id4)
            left join students as ref_5
            on (ref_1.ttt ||
-- 1502781486
 (select xxxxxxxx from students3)
                  )
          on (ref_1.xxxxxxxx %
-- 1827336327
 ref_0.student_id3)
      where (((1<>1)) 
          or (ref_4.xxxxxxxx !=
-- 1726956429
 ref_1.ttt)) 
        or (((1<>1)) 
          or (ref_1.xxxxxxxx ||
-- 524305153
 ref_5.student_id))) as subq_0
where VALUES
-- 1851329519
(
    subq_0.c0) XOR
-- 2039723618
 subq_0.c0