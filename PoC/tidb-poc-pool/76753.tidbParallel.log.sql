select  
  ref_3.student_id as c0
from 
  students3 as ref_0
            inner join students as ref_1
              left join students3 as ref_2
              on (ref_2.student_id4 ||
-- 1617876982
 ref_1.student_id3)
            on ((ref_2.ttt OR
-- 1297893529
 ref_1.student_id3) 
                or (((select student_id4 from students3)
                       OR
-- 1314218593
 ref_2.ttt) 
                  or ((ref_0.student_id4 is not NULL) 
                    or ((1=1)))))
          inner join students as ref_3
          on (ref_0.xxxxxxxx is NULL)
        inner join (select  
              91 as c0
            from 
              students3 as ref_4
                left join students3 as ref_5
                on (ref_5.ttt !=
-- 1804289383
 ref_5.ttt)
            where ref_4.ttt /
-- 387346491
 ref_5.ttt) as subq_0
        on ((1=1))
      left join (select  
            ref_6.xxxxxxxx as c0, 
            23 as c1, 
            ref_6.ttt as c2, 
            ref_6.student_id4 as c3
          from 
            students3 as ref_6
          where ref_6.ttt =
-- 1469262009
 ref_6.ttt) as subq_1
      on (((ref_1.student_id3 is not NULL) 
            and ((((1<>1)) 
                or (ref_1.student_id2 ^
-- 427355115
 ref_2.xxxxxxxx)) 
              or (ref_0.ttt =
-- 1057467587
 subq_1.c3))) 
          and (subq_1.c3 XOR
-- 478034945
 ref_0.ttt))
    inner join (select  
          ref_7.ttt as c0, 
          ref_7.ttt as c1
        from 
          students3 as ref_7
        where (1=1)) as subq_2
    on (BIN_TO_UUID
-- 825726814
(
          VALUES
-- 1851329519
(
            subq_1.c3),
          subq_1.c3) <>
-- 1973387981
 ref_0.xxxxxxxx)
where ref_0.ttt <
-- 532670688
 subq_2.c0