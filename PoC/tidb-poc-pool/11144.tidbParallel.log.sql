select  
  (select student_id4 from students3)
     as c0, 
  (select student_id4 from students3)
     as c1, 
  subq_0.c1 as c2, 
  subq_0.c6 as c3, 
  subq_0.c3 as c4, 
  subq_0.c1 as c5, 
  subq_0.c6 as c6, 
  subq_0.c5 as c7, 
  UUID_TO_BIN
-- 1686064363
(
    null,
    subq_0.c5) as c8, 
  subq_0.c0 as c9, 
  subq_0.c1 as c10, 
  subq_0.c2 as c11
from 
  (select  
        ref_1.ttt as c0, 
        ref_1.student_id4 as c1, 
        ref_4.student_id3 as c2, 
        ref_2.student_id as c3, 
        ref_1.student_id4 as c4, 
        ref_3.ttt as c5, 
        LOG
-- 841501660
(
          (select student_id from students)
            ,
          ref_1.xxxxxxxx) as c6, 
        ref_7.student_id as c7, 
        ref_3.xxxxxxxx as c8, 
        ref_0.ttt as c9
      from 
        students3 as ref_0
          inner join students3 as ref_1
                inner join students as ref_2
                on (ref_2.student_id3 /
-- 240622242
 ref_1.ttt)
              right join students3 as ref_3
                inner join students as ref_4
                on (((1<>1)) 
                    and ((ref_3.ttt LIKE
-- 526044933
 ref_3.ttt) 
                      and (EXISTS (
                        select  
                            (select ttt from students3)
                               as c0, 
                            ref_4.student_id3 as c1, 
                            ref_3.xxxxxxxx as c2, 
                            ref_5.student_id as c3, 
                            ref_5.student_id as c4, 
                            34 as c5, 
                            ref_3.ttt as c6, 
                            ref_3.student_id4 as c7
                          from 
                            students as ref_5
                          where (1=1)))))
              on ((1=1))
            left join students3 as ref_6
              left join students as ref_7
              on ((ref_7.student_id <=
-- 319178880
 ref_6.xxxxxxxx) 
                  or ((1=1)))
            on (ref_1.ttt AND
-- 425803720
 ref_6.xxxxxxxx)
          on (ref_0.ttt = ref_6.ttt )
      where null >=
-- 1470373109
 ref_3.student_id4) as subq_0
where (subq_0.c8 =
-- 677868206
 subq_0.c9) 
  or (subq_0.c2 OR
-- 842866961
 case when (select xxxxxxxx from students3)
           XOR
-- 221982740
 subq_0.c8 then SIN
-- 1915998250
(
        VALUES
-- 1746663006
(
          subq_0.c8)) else SIN
-- 1915998250
(
        VALUES
-- 1746663006
(
          subq_0.c8)) end
      )