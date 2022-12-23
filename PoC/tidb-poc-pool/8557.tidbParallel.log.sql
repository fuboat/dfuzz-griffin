select  
  ref_5.student_id3 as c0, 
  nullif((select student_id4 from students3)
      ,
    case when subq_2.c0 &&
-- 1687926652
 (select student_id from students)
           then ref_1.student_id else ref_1.student_id end
      ) as c1, 
  nullif(case when (1<>1) then case when (select student_id4 from students3)
             >=
-- 950390868
 subq_3.c4 then ref_1.student_id else ref_1.student_id end
         else case when (select student_id4 from students3)
             >=
-- 950390868
 subq_3.c4 then ref_1.student_id else ref_1.student_id end
         end
      ,
    ref_1.student_id) as c2, 
  (select student_id2 from students)
     as c3, 
  (select student_id from students)
     as c4, 
  coalesce(case when subq_1.c0 is not NULL then (select student_id from students)
         else (select student_id from students)
         end
      ,
    ref_5.student_id) as c5, 
  ref_5.student_id3 as c6, 
  ref_5.student_id as c7, 
  subq_1.c0 as c8, 
  case when (subq_2.c1 >=
-- 364319529
 ref_2.xxxxxxxx) 
      and (UUID_TO_BIN
-- 1187427397
(
          subq_3.c3,
          subq_2.c0) &&
-- 1063958031
 ref_1.student_id) then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
     as c9, 
  case when ref_2.student_id4 LIKE
-- 1113502215
 (select ttt from students3)
         then ref_4.student_id2 else ref_4.student_id2 end
     as c10, 
  ref_4.student_id3 as c11
from 
  (select  
          subq_0.c1 as c0, 
          subq_0.c2 as c1
        from 
          (select  
                ref_0.student_id3 as c0, 
                ref_0.student_id as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id2 as c3
              from 
                students as ref_0
              where (1=1)) as subq_0
        where (select ttt from students3)
             &
-- 760313750
 (select xxxxxxxx from students3)
            ) as subq_1
    right join students as ref_1
          right join students3 as ref_2
          on (ref_1.student_id2 = ref_2.student_id4 )
        inner join students as ref_3
            inner join students as ref_4
            on (ref_4.student_id OR
-- 1112720090
 (select xxxxxxxx from students3)
                  )
          inner join students as ref_5
          on ((select xxxxxxxx from students3)
                 <=
-- 707900973
 (select xxxxxxxx from students3)
                )
        on (EXISTS (
            select  
                ref_5.student_id3 as c0
              from 
                students3 as ref_6
              where null |
-- 395279207
 ref_6.ttt))
      left join (select  
              ref_7.ttt as c0, 
              ref_7.xxxxxxxx as c1
            from 
              students3 as ref_7
            where (1=1)) as subq_2
        left join (select  
              ref_8.xxxxxxxx as c0, 
              66 as c1, 
              ref_8.student_id4 as c2, 
              ref_8.ttt as c3, 
              ref_8.ttt as c4
            from 
              students3 as ref_8
            where (((1=1)) 
                and ((1=1))) 
              and ((1<>1))) as subq_3
        on (subq_2.c1 is NULL)
      on (subq_2.c0 XOR
-- 1251300606
 case when (ref_3.student_id3 &
-- 1889947178
 subq_3.c3) 
              or (ref_5.student_id3 >
-- 292218004
 subq_3.c0) then ref_3.student_id2 else ref_3.student_id2 end
            )
    on (nullif(ref_2.ttt,
          subq_3.c3) >
-- 446340713
 subq_3.c0)
where (subq_3.c2 is NULL) 
  and (((ref_3.student_id2 |
-- 1021784812
 VALUES
-- 925357509
(
          subq_2.c1)) 
      and (ref_2.ttt =
-- 1799878206
 subq_3.c1)) 
    and (((ref_2.xxxxxxxx &&
-- 631704567
 ref_2.ttt) 
        and ((((ref_4.student_id *
-- 990892921
 ref_4.student_id) 
              and (subq_3.c4 >=
-- 1411154259
 ref_1.student_id2)) 
            or (ref_1.student_id2 <>
-- 437116466
 ref_4.student_id)) 
          and ((subq_3.c0 <=
-- 1431419379
 subq_1.c0) 
            or (subq_1.c1 ||
-- 765326717
 ref_2.xxxxxxxx)))) 
      and (subq_3.c0 &
-- 1956297539
 (select student_id from students)
          )))