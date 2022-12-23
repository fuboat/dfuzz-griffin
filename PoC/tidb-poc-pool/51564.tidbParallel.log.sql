select  
  case when case when (((null /
-- 1476153275
 ref_6.student_id2) 
              and (((select ttt from students3)
                     *
-- 1409959708
 ref_6.student_id2) 
                and (null LIKE
-- 1455590964
 subq_0.c0))) 
            or (EXISTS (
              select  
                  subq_0.c1 as c0, 
                  ref_6.student_id2 as c1, 
                  ref_6.student_id2 as c2, 
                  85 as c3, 
                  ref_5.student_id3 as c4, 
                  ref_6.student_id3 as c5, 
                  ref_7.student_id4 as c6, 
                  subq_0.c0 as c7, 
                  subq_0.c1 as c8, 
                  ref_6.student_id2 as c9, 
                  ref_6.student_id2 as c10, 
                  ref_5.student_id3 as c11, 
                  ref_5.student_id3 as c12, 
                  ref_5.student_id2 as c13, 
                  subq_0.c0 as c14, 
                  subq_0.c2 as c15, 
                  ref_7.xxxxxxxx as c16, 
                  ref_7.xxxxxxxx as c17, 
                  ref_6.student_id as c18, 
                  subq_0.c1 as c19, 
                  ref_6.student_id as c20, 
                  ref_7.student_id4 as c21, 
                  ref_7.xxxxxxxx as c22, 
                  ref_6.student_id as c23, 
                  ref_5.student_id as c24, 
                  subq_0.c1 as c25, 
                  subq_0.c1 as c26, 
                  ref_6.student_id as c27, 
                  ref_5.student_id as c28, 
                  ref_7.student_id4 as c29
                from 
                  students3 as ref_7
                where (1<>1)))) 
          and ((select ttt from students3)
               AND
-- 1679895436
 subq_0.c0) then coalesce(sqrt
-- 1484700224
(
            null),
          (select ttt from students3)
            ) else coalesce(sqrt
-- 1484700224
(
            null),
          (select ttt from students3)
            ) end
         LIKE
-- 860516127
 ref_6.student_id then ref_6.student_id else ref_6.student_id end
     as c0, 
  case when EXISTS (
      select  
          ref_5.student_id as c0, 
          ref_6.student_id2 as c1, 
          ref_5.student_id as c2, 
          subq_0.c0 as c3, 
          subq_0.c0 as c4, 
          ref_6.student_id2 as c5, 
          ref_5.student_id2 as c6, 
          ref_8.student_id4 as c7, 
          subq_0.c1 as c8, 
          ref_5.student_id as c9, 
          ref_6.student_id as c10, 
          ref_8.student_id4 as c11, 
          10 as c12, 
          ref_5.student_id2 as c13, 
          subq_0.c0 as c14, 
          ref_8.student_id4 as c15, 
          ref_6.student_id as c16
        from 
          students3 as ref_8
        where ref_8.ttt >
-- 2114937732
 ref_8.xxxxxxxx) then ref_6.student_id else ref_6.student_id end
     as c1, 
  ref_6.student_id2 as c2
from 
  (select  
          ref_1.xxxxxxxx as c0, 
          ref_1.student_id4 as c1, 
          (select student_id3 from students)
             as c2
        from 
          students as ref_0
                inner join students3 as ref_1
                  left join students as ref_2
                  on (ref_1.ttt %
-- 608413784
 ref_1.xxxxxxxx)
                on (((ref_1.xxxxxxxx &
-- 855636226
 ref_1.ttt) 
                      and ((1=1))) 
                    and (ref_1.ttt is NULL))
              inner join students3 as ref_3
              on (ref_2.student_id = ref_3.student_id4 )
            inner join students as ref_4
            on (ref_1.ttt ^
-- 1302539390
 ref_4.student_id2)
        where ref_1.xxxxxxxx LIKE
-- 733053144
 ref_1.ttt) as subq_0
    right join students as ref_5
      right join students as ref_6
      on ((select xxxxxxxx from students3)
             &&
-- 1255179497
 case when null ||
-- 431530126
 null then (select ttt from students3)
               else (select ttt from students3)
               end
            )
    on (subq_0.c0 <
-- 889023311
 subq_0.c0)
where ref_5.student_id2 !=
-- 783368690
 VALUES
-- 335635625
(
    subq_0.c0)