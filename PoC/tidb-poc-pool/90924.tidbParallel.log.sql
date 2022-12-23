select  
  ref_7.ttt as c0, 
  ref_13.student_id4 as c1, 
  ref_6.student_id as c2, 
  ref_3.ttt as c3, 
  (select student_id from students)
     as c4, 
  ref_14.student_id2 as c5, 
  ref_11.student_id2 as c6, 
  ref_3.ttt as c7, 
  case when EXISTS (
      select  
          ref_10.xxxxxxxx as c0, 
          ref_3.ttt as c1, 
          ref_4.ttt as c2
        from 
          students3 as ref_15
            right join students as ref_16
            on (ref_4.xxxxxxxx ||
-- 524305153
 ref_10.student_id4)
        where ref_5.ttt OR
-- 1314218593
 ref_7.ttt) then 22 else 22 end
     as c8, 
  ref_14.student_id3 as c9, 
  coalesce(ref_12.student_id4,
    ref_11.student_id) as c10, 
  ref_3.ttt as c11, 
  ref_14.student_id2 as c12, 
  4 as c13, 
  ref_12.ttt as c14, 
  ref_9.student_id3 as c15
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_1.xxxxxxxx as c1
        from 
          students3 as ref_0
            inner join students3 as ref_1
              inner join students as ref_2
              on ((ref_2.student_id3 LIKE
-- 1472576335
 ref_1.ttt) 
                  and ((((1=1)) 
                      and (ref_1.student_id4 &&
-- 1610120709
 ref_1.xxxxxxxx)) 
                    or (ref_1.ttt is NULL)))
            on (14 =
-- 324763920
 ref_2.student_id3)
        where ref_1.xxxxxxxx *
-- 8936987
 ref_2.student_id3) as subq_0
    inner join students3 as ref_3
      right join students3 as ref_4
              inner join students3 as ref_5
              on (ref_5.ttt &
-- 939819582
 ref_4.ttt)
            right join students as ref_6
                inner join students3 as ref_7
                on (ref_7.student_id4 is not NULL)
              inner join students3 as ref_8
              on (((1<>1)) 
                  and (ref_8.xxxxxxxx is NULL))
            on ((ref_7.ttt /
-- 1476153275
 ref_8.student_id4) 
                or (ref_8.student_id4 %
-- 412776091
 ref_4.student_id4))
          right join students as ref_9
              inner join students3 as ref_10
              on (ref_10.ttt >
-- 1197352298
 ref_10.ttt)
            inner join students as ref_11
            on (ref_10.xxxxxxxx &
-- 317097467
 ref_10.xxxxxxxx)
          on ((ref_9.student_id is NULL) 
              or ((1<>1)))
        right join students3 as ref_12
            inner join students3 as ref_13
            on (ref_13.student_id4 is not NULL)
          inner join students as ref_14
          on (((select student_id4 from students3)
                   /
-- 1605908235
 ref_13.ttt) 
              and ((1=1)))
        on (ref_6.student_id3 >=
-- 1908518808
 (select ttt from students3)
              )
      on (ref_3.xxxxxxxx = ref_4.xxxxxxxx )
    on (VALUES
-- 305636989
(
          ref_4.xxxxxxxx) >
-- 201690613
 ref_14.student_id)
where (ref_6.student_id2 %
-- 149798315
 ref_10.ttt) 
  and (case when ref_10.xxxxxxxx <>
-- 1799878206
 case when ref_5.ttt AND
-- 1671294892
 ref_10.ttt then null else null end
           then ref_7.student_id4 else ref_7.student_id4 end
       %
-- 412776091
 ref_9.student_id3)