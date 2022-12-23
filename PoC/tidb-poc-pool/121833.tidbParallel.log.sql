select  
  case when ref_5.student_id2 is not NULL then ref_6.student_id3 else ref_6.student_id3 end
     as c0, 
  coalesce(57,
    ref_5.student_id3) as c1
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id as c1, 
          ref_1.student_id2 as c2, 
          ref_1.student_id2 as c3, 
          ref_1.student_id2 as c4, 
          ref_1.student_id as c5, 
          ref_0.student_id3 as c6, 
          ref_0.student_id as c7
        from 
          students as ref_0
            right join students as ref_1
            on (EXISTS (
                select  
                    ref_2.ttt as c0, 
                    ref_0.student_id as c1
                  from 
                    students3 as ref_2
                  where ref_2.xxxxxxxx !=
-- 1101513929
 ref_2.xxxxxxxx))
        where (ref_1.student_id AND
-- 1795519125
 ref_0.student_id2) 
          or ((select ttt from students3)
               &
-- 84353895
 ref_1.student_id)) as subq_0
    inner join students as ref_3
        inner join students as ref_4
        on ((ref_4.student_id3 XOR
-- 1282648518
 null) 
            or ((select xxxxxxxx from students3)
                 <>
-- 1176911340
 (select ttt from students3)
                ))
      right join students as ref_5
            left join students as ref_6
              right join students3 as ref_7
              on ((1=1))
            on (ref_6.student_id3 is not NULL)
          left join students as ref_8
              inner join students as ref_9
              on ((1<>1))
            inner join students as ref_10
                inner join students as ref_11
                on ((1=1))
              inner join students as ref_12
                left join students3 as ref_13
                on ((1<>1))
              on ((1=1))
            on (((ref_13.xxxxxxxx &&
-- 1633108117
 ref_13.ttt) 
                  and (ref_13.xxxxxxxx AND
-- 1545032460
 ref_13.ttt)) 
                and ((ref_13.xxxxxxxx &&
-- 822890675
 ref_12.student_id2) 
                  or (ref_13.xxxxxxxx <=
-- 1238433452
 ref_13.xxxxxxxx)))
          on (ref_7.student_id4 = ref_13.student_id4 )
        inner join (select  
              ref_15.student_id2 as c0, 
              ref_15.student_id2 as c1, 
              ref_15.student_id3 as c2, 
              ref_14.student_id4 as c3, 
              ref_14.ttt as c4, 
              ref_14.ttt as c5, 
              99 as c6
            from 
              students3 as ref_14
                left join students as ref_15
                on (ref_14.ttt LIKE
-- 1974806403
 ref_14.xxxxxxxx)
            where ref_14.xxxxxxxx &
-- 1843993368
 99) as subq_1
        on (subq_1.c4 >
-- 1046741222
 ref_13.xxxxxxxx)
      on (((ref_13.xxxxxxxx /
-- 1350573793
 subq_1.c4) 
            or (ref_7.xxxxxxxx OR
-- 1095966189
 ref_13.xxxxxxxx)) 
          or ((1=1)))
    on ((subq_1.c5 OR
-- 1265204346
 VALUES
-- 1675439379
(
            ref_13.xxxxxxxx)) 
        or (ref_9.student_id2 !=
-- 783368690
 subq_1.c4))
where (((1<>1)) 
    and (subq_1.c4 <=
-- 392035568
 ref_8.student_id)) 
  or (ref_3.student_id3 !=
-- 783368690
 subq_1.c5)