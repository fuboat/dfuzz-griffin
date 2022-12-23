select  
  subq_1.c0 as c0, 
  COALESCE
-- 1549495354
(
    (select student_id from students)
      ,
    null) as c1, 
  subq_1.c0 as c2, 
  subq_1.c0 as c3, 
  subq_1.c0 as c4, 
  subq_1.c0 as c5, 
  tan
-- 1572308338
(
    nullif(case when (1=1) then coalesce(nullif((select xxxxxxxx from students3)
              ,
            null),
          (select xxxxxxxx from students3)
            ) else coalesce(nullif((select xxxxxxxx from students3)
              ,
            null),
          (select xxxxxxxx from students3)
            ) end
        ,
      null)) as c6, 
  subq_1.c0 as c7
from 
  (select  
        50 as c0
      from 
        (select  
              ref_0.xxxxxxxx as c0
            from 
              students3 as ref_0
            where ((1=1)) 
              and (ref_0.ttt MOD
-- 500618996
 ref_0.xxxxxxxx)) as subq_0
      where ANY_VALUE
-- 1534230297
(
          (select student_id from students)
            ) >=
-- 1242608872
 subq_0.c0) as subq_1
where (EXISTS (
    select  
        subq_1.c0 as c0, 
        ref_7.student_id3 as c1
      from 
        students as ref_1
            right join students3 as ref_2
              right join students3 as ref_3
              on ((select student_id3 from students)
                     is not NULL)
            on (ref_1.student_id2 = ref_2.student_id4 )
          inner join students3 as ref_4
            right join students as ref_5
                  inner join students3 as ref_6
                  on (ref_5.student_id2 = ref_6.student_id4 )
                left join students as ref_7
                on ((ref_5.student_id ||
-- 107734713
 ref_7.student_id2) 
                    and ((((1<>1)) 
                        or (ref_6.ttt XOR
-- 1983228458
 26)) 
                      or (ref_6.ttt >=
-- 1242608872
 ref_6.xxxxxxxx)))
              inner join students as ref_8
              on ((1<>1))
            on ((1=1))
          on (ref_1.student_id3 = ref_8.student_id )
      where VALUES
-- 571876647
(
          ref_4.xxxxxxxx) <>
-- 1562402336
 ref_7.student_id3)) 
  or (JSON_OBJECT
-- 1303785506
(
      case when (1=1) then case when (1<>1) then null else null end
           else case when (1<>1) then null else null end
           end
        ,
      case when ((select ttt from students3)
               *
-- 378409503
 null) 
          and ((select ttt from students3)
               ||
-- 1124311574
 (select xxxxxxxx from students3)
              ) then SUBDATE
-- 1668455932
(
          (select xxxxxxxx from students3)
            ,
          subq_1.c0) else SUBDATE
-- 1668455932
(
          (select xxxxxxxx from students3)
            ,
          subq_1.c0) end
        ) <=
-- 404158660
 (select xxxxxxxx from students3)
      )