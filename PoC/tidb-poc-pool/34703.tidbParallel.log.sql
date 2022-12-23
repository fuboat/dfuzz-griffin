select  
  ROUND
-- 344130872
(
    (select xxxxxxxx from students3)
      ) as c0, 
  ref_9.student_id as c1, 
  ref_6.student_id4 as c2, 
  subq_1.c9 as c3, 
  (select xxxxxxxx from students3)
     as c4, 
  ref_6.student_id4 as c5, 
  case when ((1=1)) 
      and ((1<>1)) then ref_5.xxxxxxxx else ref_5.xxxxxxxx end
     as c6, 
  case when subq_1.c5 >
-- 1927495994
 subq_1.c3 then ref_9.student_id2 else ref_9.student_id2 end
     as c7, 
  subq_1.c5 as c8, 
  (select student_id from students)
     as c9, 
  subq_0.c0 as c10, 
  ref_7.student_id3 as c11, 
  concat
-- 697848505
(
    ref_5.ttt) as c12, 
  ref_7.student_id3 as c13, 
  ref_5.xxxxxxxx as c14, 
  ref_9.student_id2 as c15, 
  ref_9.student_id3 as c16
from 
  (select  
          ref_0.student_id as c0, 
          case when ref_0.student_id >
-- 1782280524
 ref_1.student_id2 then ref_0.student_id else ref_0.student_id end
             as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3
        from 
          students as ref_0
            inner join students as ref_1
            on ((ref_0.student_id3 is not NULL) 
                or ((1<>1)))
        where ((ref_1.student_id2 &&
-- 894429689
 null) 
            or ((((1<>1)) 
                or (((1<>1)) 
                  or ((1=1)))) 
              and (null ^
-- 1388391521
 ref_0.student_id2))) 
          or (EXISTS (
            select  
                ref_2.student_id2 as c0
              from 
                students as ref_2
              where (ref_1.student_id3 XOR
-- 1376035217
 ref_2.student_id3) 
                or (ref_2.student_id3 <>
-- 1967681095
 ref_2.student_id2)))) as subq_0
    inner join (select  
            ref_3.xxxxxxxx as c0, 
            49 as c1, 
            ref_3.student_id4 as c2, 
            ref_3.ttt as c3, 
            ref_3.xxxxxxxx as c4, 
            ref_3.xxxxxxxx as c5, 
            ref_3.student_id4 as c6, 
            ref_3.student_id4 as c7, 
            25 as c8, 
            ref_3.xxxxxxxx as c9, 
            ref_3.xxxxxxxx as c10, 
            ref_3.student_id4 as c11, 
            ref_3.student_id4 as c12
          from 
            students3 as ref_3
          where EXISTS (
            select  
                ref_3.student_id4 as c0, 
                ref_3.xxxxxxxx as c1, 
                ref_4.ttt as c2, 
                ref_3.student_id4 as c3, 
                ref_3.student_id4 as c4, 
                (select student_id2 from students)
                   as c5, 
                ref_4.student_id4 as c6, 
                ref_4.xxxxxxxx as c7
              from 
                students3 as ref_4
              where ref_4.xxxxxxxx /
-- 1597322404
 ref_4.student_id4)) as subq_1
      right join students3 as ref_5
            left join students3 as ref_6
            on ((ref_6.ttt is NULL) 
                or (ref_6.xxxxxxxx XOR
-- 941804289
 (select ttt from students3)
                    ))
          inner join students as ref_7
          on (ref_6.student_id4 = ref_7.student_id )
        left join students3 as ref_8
          inner join students as ref_9
          on (ref_8.ttt /
-- 350322227
 ref_8.ttt)
        on (ref_8.ttt LIKE
-- 1395132002
 ref_7.student_id)
      on (ref_8.ttt >=
-- 1857962504
 SHA2
-- 2006777163
(
            ref_5.xxxxxxxx,
            ref_8.ttt))
    on (ref_7.student_id *
-- 439493451
 ref_7.student_id2)
where (VALUES
-- 925357509
(
      subq_1.c8) &
-- 1374344043
 ref_6.xxxxxxxx) 
  or (case when (1<>1) then ref_5.ttt else ref_5.ttt end
       AND
-- 1775473788
 ref_9.student_id)