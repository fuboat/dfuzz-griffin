select  
  ref_10.student_id2 as c0, 
  89 as c1
from 
  students3 as ref_0
      left join students as ref_1
      on (ref_0.ttt &
-- 1552858089
 ref_0.ttt)
    right join students3 as ref_2
          inner join (select  
                ref_3.xxxxxxxx as c0, 
                ref_3.ttt as c1, 
                ref_3.ttt as c2, 
                41 as c3, 
                ref_3.xxxxxxxx as c4, 
                ref_3.xxxxxxxx as c5, 
                ref_3.student_id4 as c6, 
                95 as c7, 
                ref_3.ttt as c8, 
                ref_3.xxxxxxxx as c9, 
                ref_3.student_id4 as c10, 
                75 as c11, 
                ref_3.ttt as c12, 
                ref_3.ttt as c13, 
                ref_3.xxxxxxxx as c14, 
                (select ttt from students3)
                   as c15, 
                ref_3.xxxxxxxx as c16
              from 
                students3 as ref_3
              where ref_3.ttt /
-- 1373487512
 ref_3.student_id4) as subq_0
          on (subq_0.c3 *
-- 116612849
 ref_2.student_id4)
        right join students as ref_4
              left join students as ref_5
              on (null *
-- 1807181353
 null)
            left join students3 as ref_6
                  right join students3 as ref_7
                  on ((1=1))
                inner join students as ref_8
                on (((select xxxxxxxx from students3)
                         &&
-- 1086186434
 ref_7.xxxxxxxx) 
                    and (ref_7.ttt >=
-- 1479214144
 ref_6.ttt))
              inner join students as ref_9
              on ((1=1))
            on ((ref_5.student_id2 is NULL) 
                and (null %
-- 114928237
 ref_8.student_id2))
          left join students as ref_10
            inner join students3 as ref_11
            on (ref_11.ttt <>
-- 151264814
 (select ttt from students3)
                  )
          on (ref_11.student_id4 >
-- 1750946360
 ref_11.ttt)
        on (ref_9.student_id2 /
-- 1137363926
 ref_7.xxxxxxxx)
      inner join (select  
              ref_12.student_id3 as c0, 
              ref_12.student_id as c1, 
              ref_12.student_id2 as c2, 
              ref_12.student_id3 as c3, 
              ref_12.student_id as c4, 
              ref_12.student_id2 as c5, 
              ref_12.student_id3 as c6, 
              ref_12.student_id as c7
            from 
              students as ref_12
            where (1=1)) as subq_1
        inner join students as ref_13
            inner join students as ref_14
              inner join students as ref_15
                right join students as ref_16
                on ((select xxxxxxxx from students3)
                       &&
-- 695630512
 ref_15.student_id3)
              on ((ref_16.student_id2 |
-- 1536932342
 null) 
                  and (null *
-- 763460503
 null))
            on (ref_15.student_id2 is not NULL)
          inner join students3 as ref_17
          on (92 LIKE
-- 875204209
 (select xxxxxxxx from students3)
                )
        on (subq_1.c5 <
-- 1311907651
 ref_17.xxxxxxxx)
      on (subq_0.c1 =
-- 1349933399
 subq_0.c14)
    on ((1=1))
where ((ref_0.ttt &
-- 983262489
 subq_0.c4) 
    and (22 is NULL)) 
  or ((nullif(null,
        ref_7.xxxxxxxx) MOD
-- 419186726
 ref_9.student_id2) 
    or (ref_15.student_id !=
-- 1882029820
 VALUES
-- 231014774
(
        ref_17.xxxxxxxx)))