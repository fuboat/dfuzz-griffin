select  
  subq_2.c3 as c0, 
  subq_0.c10 as c1, 
  ref_0.student_id as c2, 
  coalesce(subq_0.c11,
    subq_0.c16) as c3
from 
  students as ref_0
      inner join students3 as ref_1
          inner join (select  
                ref_2.student_id2 as c0, 
                ref_2.student_id3 as c1, 
                ref_2.student_id as c2, 
                ref_2.student_id as c3, 
                (select xxxxxxxx from students3)
                   as c4, 
                ref_2.student_id as c5, 
                ref_2.student_id3 as c6, 
                ref_2.student_id3 as c7, 
                ref_2.student_id as c8, 
                ref_2.student_id as c9, 
                ref_2.student_id2 as c10, 
                ref_2.student_id2 as c11, 
                ref_2.student_id2 as c12, 
                ref_2.student_id3 as c13, 
                ref_2.student_id as c14, 
                ref_2.student_id3 as c15, 
                (select student_id3 from students)
                   as c16, 
                ref_2.student_id as c17, 
                ref_2.student_id2 as c18, 
                ref_2.student_id3 as c19, 
                ref_2.student_id2 as c20, 
                ref_2.student_id2 as c21, 
                ref_2.student_id3 as c22
              from 
                students as ref_2
              where (1=1)) as subq_0
          on (subq_0.c3 >=
-- 255789528
 ref_1.ttt)
        inner join (select  
                (select student_id from students)
                   as c0, 
                ref_3.student_id4 as c1, 
                ref_3.ttt as c2, 
                ref_3.student_id4 as c3, 
                ref_3.ttt as c4, 
                ref_3.xxxxxxxx as c5
              from 
                students3 as ref_3
              where (1<>1)) as subq_1
          right join students3 as ref_4
          on (subq_1.c0 ^
-- 452456682
 subq_1.c4)
        on ((((((ref_4.ttt XOR
-- 478034945
 ref_1.xxxxxxxx) 
                    or ((subq_0.c0 >
-- 524688209
 ref_4.ttt) 
                      or (((subq_0.c16 LIKE
-- 860516127
 ref_4.ttt) 
                          or ((select xxxxxxxx from students3)
                               ||
-- 1909850543
 subq_1.c2)) 
                        and (subq_0.c19 LIKE
-- 1472576335
 subq_1.c5)))) 
                  and ((ref_1.student_id4 is NULL) 
                    and ((80 <>
-- 1943327684
 ref_1.xxxxxxxx) 
                      or (((ref_4.ttt <=
-- 1308044878
 ref_4.xxxxxxxx) 
                          or (subq_0.c18 &
-- 945117276
 ref_1.ttt)) 
                        or (ref_1.xxxxxxxx /
-- 1782436840
 ref_4.xxxxxxxx))))) 
                and ((((ref_1.xxxxxxxx is NULL) 
                      or (ref_1.xxxxxxxx XOR
-- 394633074
 subq_0.c11)) 
                    or (ref_1.xxxxxxxx <>
-- 1057418418
 subq_0.c6)) 
                  and (subq_0.c2 OR
-- 318561886
 subq_1.c2))) 
              or ((ref_1.xxxxxxxx is NULL) 
                and (ref_1.ttt XOR
-- 959372260
 ref_4.ttt))) 
            or (ref_4.ttt OR
-- 1297893529
 subq_1.c4))
      on (null <
-- 933110197
 ref_1.ttt)
    inner join (select  
          ref_5.xxxxxxxx as c0, 
          ref_6.ttt as c1, 
          ref_5.xxxxxxxx as c2, 
          ref_7.student_id4 as c3, 
          ref_5.xxxxxxxx as c4
        from 
          students3 as ref_5
                inner join students3 as ref_6
                on (ref_6.xxxxxxxx /
-- 1782436840
 ref_6.xxxxxxxx)
              right join students3 as ref_7
              on (ref_5.student_id4 = ref_7.student_id4 )
            left join students3 as ref_8
            on (ref_5.xxxxxxxx is NULL)
        where (((ref_8.ttt !=
-- 1804289383
 ref_6.ttt) 
              and (ref_8.ttt is not NULL)) 
            or ((1=1))) 
          or ((1<>1))) as subq_2
    on ((subq_2.c2 >
-- 452867621
 VALUES
-- 103827878
(
            subq_0.c13)) 
        and ((subq_1.c5 <>
-- 1065103348
 subq_1.c5) 
          and (ref_1.ttt |
-- 1372261796
 subq_0.c0)))
where ref_0.student_id3 <
-- 1544617505
 subq_0.c5