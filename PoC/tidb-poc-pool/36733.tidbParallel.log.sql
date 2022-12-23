select  
  subq_0.c0 as c0, 
  nullif(COALESCE
-- 93155710
(
      subq_0.c0,
      JSON_ARRAY
-- 1983827549
(
        null)),
    case when EXISTS (
        select  
            subq_0.c0 as c0, 
            ref_8.student_id2 as c1
          from 
            students as ref_8
          where null *
-- 327254586
 null) then case when (subq_0.c0 ^
-- 470591100
 null) 
          or ((((1<>1)) 
              and (49 is not NULL)) 
            or (((select ttt from students3)
                   <=
-- 740759355
 subq_0.c0) 
              and (12 is NULL))) then (1<>1) else (1<>1) end
         else case when (subq_0.c0 ^
-- 470591100
 null) 
          or ((((1<>1)) 
              and (49 is not NULL)) 
            or (((select ttt from students3)
                   <=
-- 740759355
 subq_0.c0) 
              and (12 is NULL))) then (1<>1) else (1<>1) end
         end
      ) as c1, 
  subq_0.c0 as c2, 
  IS_IPV4
-- 1277278674
(
    null) as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  subq_0.c0 as c8, 
  subq_0.c0 as c9, 
  subq_0.c0 as c10, 
  6 as c11, 
  subq_0.c0 as c12, 
  (select student_id4 from students3)
     as c13, 
  coalesce(subq_0.c0,
    subq_0.c0) as c14, 
  subq_0.c0 as c15, 
  subq_0.c0 as c16, 
  subq_0.c0 as c17, 
  subq_0.c0 as c18, 
  (select ttt from students3)
     as c19, 
  subq_0.c0 as c20, 
  subq_0.c0 as c21, 
  subq_0.c0 as c22, 
  subq_0.c0 as c23, 
  subq_0.c0 as c24, 
  subq_0.c0 as c25, 
  case when ((1=1)) 
      and (subq_0.c0 /
-- 1960709859
 subq_0.c0) then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     as c26, 
  SPACE
-- 318984471
(
    (select student_id from students)
      ) as c27, 
  subq_0.c0 as c28, 
  (select student_id4 from students3)
     as c29, 
  subq_0.c0 as c30, 
  subq_0.c0 as c31, 
  subq_0.c0 as c32
from 
  (select  
        ref_1.student_id as c0
      from 
        students3 as ref_0
          left join students as ref_1
                inner join students as ref_2
                  inner join students3 as ref_3
                  on (ref_3.xxxxxxxx &&
-- 2007905771
 ref_3.ttt)
                on (ref_1.student_id3 = ref_2.student_id )
              inner join students3 as ref_4
              on (((ref_1.student_id2 !=
-- 1350490027
 ref_3.ttt) 
                    and ((ref_1.student_id is not NULL) 
                      and (ref_4.xxxxxxxx *
-- 111537764
 ref_3.xxxxxxxx))) 
                  or ((ref_3.ttt MOD
-- 136495343
 ref_1.student_id) 
                    or (ref_4.xxxxxxxx &&
-- 631704567
 ref_3.xxxxxxxx)))
            inner join students as ref_5
              inner join students as ref_6
                right join students3 as ref_7
                on (ref_6.student_id = ref_7.student_id4 )
              on ((select student_id from students)
                     /
-- 1960709859
 ref_5.student_id)
            on (ref_3.ttt <
-- 1597322404
 (select student_id4 from students3)
                  )
          on ((ref_0.ttt is NULL) 
              or (ref_2.student_id ||
-- 2033505236
 ref_2.student_id2))
      where (ref_7.xxxxxxxx <=
-- 1569229320
 VALUES
-- 965620727
(
            ref_6.student_id2)) 
        or ((1=1))) as subq_0
where (((select student_id from students)
         !=
-- 1350490027
 ANY_VALUE
-- 343945053
(
        (select ttt from students3)
          )) 
    and ((((1=1)) 
        and (((subq_0.c0 is NULL) 
            or (((select xxxxxxxx from students3)
                   LIKE
-- 1113502215
 (select xxxxxxxx from students3)
                  ) 
              and (EXISTS (
                select  
                    subq_0.c0 as c0, 
                    subq_0.c0 as c1, 
                    ref_9.student_id4 as c2, 
                    81 as c3, 
                    subq_0.c0 as c4, 
                    subq_0.c0 as c5, 
                    subq_0.c0 as c6
                  from 
                    students3 as ref_9
                  where ref_9.ttt &
-- 610515434
 ref_9.xxxxxxxx)))) 
          and ((1=1)))) 
      and ((select ttt from students3)
           <=
-- 740759355
 subq_0.c0))) 
  or (((subq_0.c0 is not NULL) 
      or (case when ((select ttt from students3)
                 LIKE
-- 235649157
 (select ttt from students3)
                ) 
            or (null <
-- 1067854538
 null) then null else null end
           ||
-- 1021784812
 (select ttt from students3)
          )) 
    or (((null <=
-- 1569229320
 (select ttt from students3)
            ) 
        or (subq_0.c0 is NULL)) 
      or (coalesce(subq_0.c0,
          subq_0.c0) =
-- 1295166342
 null)))