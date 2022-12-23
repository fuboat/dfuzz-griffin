select  
  coalesce(subq_0.c1,
    ORD
-- 1029322037
(
      ref_9.ttt)) as c0, 
  ref_3.student_id as c1, 
  nullif((select student_id4 from students3)
      ,
    ref_2.student_id3) as c2, 
  ref_10.student_id4 as c3, 
  subq_2.c8 as c4, 
  ref_11.student_id4 as c5, 
  ref_5.student_id as c6, 
  nullif(JSON_REMOVE
-- 1991241042
(
      ref_6.xxxxxxxx,
      ATAN
-- 226723382
(
        ref_11.ttt,
        ref_6.xxxxxxxx)),
    ref_10.xxxxxxxx) as c7, 
  ref_6.student_id4 as c8, 
  ref_3.student_id as c9
from 
  (select  
              ref_0.student_id2 as c0, 
              (select student_id4 from students3)
                 as c1
            from 
              students as ref_0
            where (ref_0.student_id3 /
-- 213975407
 null) 
              and (ref_0.student_id2 *
-- 289700723
 ref_0.student_id)) as subq_0
        inner join students3 as ref_1
                inner join students as ref_2
                on (ref_1.xxxxxxxx &
-- 1956297539
 ref_1.xxxxxxxx)
              right join students as ref_3
                inner join students as ref_4
                on (ref_4.student_id2 !=
-- 1303455736
 null)
              on (ref_1.ttt /
-- 1186452551
 ref_1.xxxxxxxx)
            right join students as ref_5
            on ((ref_1.xxxxxxxx ^
-- 1302539390
 ref_5.student_id2) 
                and (((1=1)) 
                  or (ref_4.student_id2 ^
-- 1190668363
 ref_1.xxxxxxxx)))
          inner join students3 as ref_6
          on (ref_6.ttt *
-- 112805732
 ref_4.student_id)
        on (ref_5.student_id2 is NULL)
      left join (select  
            ref_7.student_id3 as c0, 
            ref_7.student_id3 as c1
          from 
            students as ref_7
          where null <>
-- 7684930
 ref_7.student_id) as subq_1
      on (ref_4.student_id2 = subq_1.c0 )
    inner join (select  
              ref_8.student_id as c0, 
              ref_8.student_id as c1, 
              ref_8.student_id3 as c2, 
              ref_8.student_id as c3, 
              ref_8.student_id3 as c4, 
              ref_8.student_id2 as c5, 
              ref_8.student_id as c6, 
              ref_8.student_id2 as c7, 
              ref_8.student_id as c8, 
              ref_8.student_id2 as c9, 
              (select student_id from students)
                 as c10, 
              ref_8.student_id3 as c11
            from 
              students as ref_8
            where ref_8.student_id2 <=
-- 1346811305
 null) as subq_2
        right join students3 as ref_9
          left join students3 as ref_10
            inner join students3 as ref_11
            on ((null =
-- 1799878206
 ref_10.xxxxxxxx) 
                and (ref_11.xxxxxxxx is not NULL))
          on (ref_9.student_id4 ^
-- 1190668363
 ref_9.xxxxxxxx)
        on (ref_9.ttt &
-- 1585990364
 ref_11.xxxxxxxx)
      left join students as ref_12
        inner join (select  
              (select student_id3 from students)
                 as c0, 
              ref_13.student_id3 as c1
            from 
              students as ref_13
            where (select ttt from students3)
                 MOD
-- 402903177
 null) as subq_3
        on (ref_12.student_id2 = subq_3.c0 )
      on ((select ttt from students3)
             *
-- 1713258270
 ref_10.xxxxxxxx)
    on (VALUES
-- 168420696
(
          ref_2.student_id3) XOR
-- 2045826607
 ref_11.xxxxxxxx)
where ((subq_0.c0 LIKE
-- 12895151
 ref_11.xxxxxxxx) 
    and (null ||
-- 378469911
 nullif(subq_2.c7,
        ref_5.student_id2))) 
  and ((1=1))