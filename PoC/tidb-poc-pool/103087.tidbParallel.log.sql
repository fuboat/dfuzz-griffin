select  
  case when (ref_6.xxxxxxxx >
-- 1729107776
 ref_7.xxxxxxxx) 
      or ((1<>1)) then (select ttt from students3)
       else (select ttt from students3)
       end
     as c0, 
  ref_12.student_id2 as c1, 
  ref_1.student_id2 as c2, 
  ref_9.student_id2 as c3, 
  ref_16.student_id as c4, 
  ref_16.student_id3 as c5, 
  coalesce(ref_4.student_id4,
    ref_16.student_id3) as c6, 
  (select student_id3 from students)
     as c7, 
  ref_15.student_id2 as c8, 
  ref_10.student_id3 as c9, 
  52 as c10, 
  RADIANS
-- 364918050
(
    ref_8.student_id3) as c11, 
  ref_16.student_id2 as c12
from 
  students as ref_0
    inner join students as ref_1
        inner join students3 as ref_2
        on (ref_2.student_id4 is NULL)
      inner join students as ref_3
              inner join students3 as ref_4
              on ((EXISTS (
                    select  
                        ref_5.student_id as c0, 
                        ref_5.student_id3 as c1, 
                        ref_5.student_id2 as c2
                      from 
                        students as ref_5
                      where (1=1))) 
                  and ((1<>1)))
            left join students3 as ref_6
              inner join students3 as ref_7
                  right join students as ref_8
                  on (ref_7.ttt /
-- 1651232027
 ref_7.student_id4)
                left join students as ref_9
                on (ref_7.xxxxxxxx <=
-- 2119547937
 ref_7.student_id4)
              on (((select xxxxxxxx from students3)
                       <=
-- 1972487325
 ref_6.ttt) 
                  and (ref_6.ttt &&
-- 979977447
 ref_8.student_id))
            on ((ref_4.ttt <>
-- 777966854
 ref_3.student_id2) 
                or (ref_7.ttt >=
-- 1643088474
 ref_6.xxxxxxxx))
          inner join students as ref_10
                right join students3 as ref_11
                  inner join students as ref_12
                  on (ref_11.ttt =
-- 999008624
 ref_11.ttt)
                on (ref_11.xxxxxxxx is not NULL)
              inner join students as ref_13
              on (ref_11.ttt *
-- 1087130583
 ref_11.xxxxxxxx)
            inner join students as ref_14
            on (69 is not NULL)
          on (ref_10.student_id2 &
-- 347188233
 ref_11.xxxxxxxx)
        left join students as ref_15
          inner join students as ref_16
          on (EXISTS (
              select  
                  ref_16.student_id2 as c0
                from 
                  students as ref_17
                where null <>
-- 1580468881
 (select xxxxxxxx from students3)
                    ))
        on (ref_7.xxxxxxxx |
-- 1096334712
 ref_15.student_id3)
      on (ref_7.ttt &
-- 224111769
 ref_4.xxxxxxxx)
    on (ref_11.ttt &
-- 166671026
 case when (ref_12.student_id2 LIKE
-- 1891431366
 ref_2.ttt) 
            or (ref_8.student_id2 is not NULL) then ref_12.student_id2 else ref_12.student_id2 end
          )
where ref_6.ttt *
-- 439515583
 case when VALUES
-- 2052311515
(
        ref_11.xxxxxxxx) !=
-- 2064209420
 case when (1=1) then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
         then ref_11.ttt else ref_11.ttt end
    