select  
  subq_0.c1 as c0, 
  subq_2.c0 as c1
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id as c3
        from 
          students as ref_0
        where null <=
-- 164116154
 null) as subq_0
    left join (select  
            ref_1.ttt as c0
          from 
            students3 as ref_1
          where (ref_1.ttt |
-- 1609432971
 ref_1.xxxxxxxx) 
            or (ref_1.xxxxxxxx is NULL)) as subq_1
      inner join (select  
            ref_3.student_id2 as c0
          from 
            students as ref_2
              right join students as ref_3
                inner join students as ref_4
                  left join students3 as ref_5
                  on (ref_4.student_id2 = ref_5.student_id4 )
                on ((ref_3.student_id3 >=
-- 1868404067
 ref_5.ttt) 
                    and ((1=1)))
              on ((ref_5.xxxxxxxx MOD
-- 1370175171
 (select ttt from students3)
                      ) 
                  or (ref_5.ttt LIKE
-- 604109392
 ref_5.student_id4))
          where ref_4.student_id3 *
-- 1471012792
 ref_5.xxxxxxxx) as subq_2
      on (subq_1.c0 is NULL)
    on ((1<>1))
where (null >
-- 1171538404
 null) 
  or (coalesce(VALUES
-- 1145338353
(
        subq_0.c3),
      nullif(case when (select xxxxxxxx from students3)
               =
-- 1194147127
 subq_0.c3 then null else null end
          ,
        null)) <
-- 1485052825
 subq_1.c0)