select  
  case when (ref_11.xxxxxxxx AND
-- 235649157
 subq_1.c2) 
      and (EXISTS (
        select  
            subq_0.c2 as c0, 
            ref_11.student_id4 as c1, 
            ref_0.student_id as c2, 
            ref_1.student_id2 as c3, 
            ref_11.xxxxxxxx as c4, 
            ref_11.ttt as c5, 
            ref_5.student_id3 as c6, 
            ref_1.student_id as c7, 
            ref_1.student_id2 as c8, 
            ref_11.xxxxxxxx as c9, 
            ref_15.student_id2 as c10
          from 
            students as ref_15
          where ref_3.student_id3 >
-- 1111783898
 ref_2.student_id3)) then ref_11.student_id4 else ref_11.student_id4 end
     as c0, 
  51 as c1, 
  ref_0.student_id2 as c2, 
  58 as c3, 
  ref_9.student_id2 as c4, 
  case when REVERSE
-- 554472058
(
        ref_11.ttt) is NULL then subq_1.c2 else subq_1.c2 end
     as c5, 
  ref_1.student_id3 as c6
from 
  students as ref_0
      left join students as ref_1
        right join students as ref_2
            inner join students as ref_3
              inner join students3 as ref_4
                inner join students as ref_5
                on ((ref_4.ttt %
-- 628175011
 ref_4.student_id4) 
                    and ((1=1)))
              on (ref_4.student_id4 &
-- 1585990364
 ref_4.ttt)
            on ((ref_2.student_id |
-- 521035021
 ref_4.ttt) 
                or ((ref_5.student_id3 &&
-- 660260756
 ref_4.ttt) 
                  or (ref_3.student_id2 is NULL)))
          inner join students3 as ref_6
              left join students3 as ref_7
              on ((1=1))
            right join students3 as ref_8
              inner join students as ref_9
              on ((1<>1))
            on (ref_6.ttt <>
-- 7684930
 ref_7.xxxxxxxx)
          on (ref_2.student_id *
-- 1373226340
 ref_3.student_id3)
        on ((ref_7.ttt is not NULL) 
            and (ref_4.student_id4 MOD
-- 1402961682
 ref_3.student_id3))
      on (EXISTS (
          select  
              ref_2.student_id3 as c0, 
              ref_9.student_id2 as c1, 
              ref_10.ttt as c2, 
              ref_5.student_id as c3
            from 
              students3 as ref_10
            where ref_10.xxxxxxxx *
-- 2147469841
 ref_10.xxxxxxxx))
    inner join students3 as ref_11
      right join (select  
              ref_13.student_id as c0, 
              ref_12.student_id4 as c1, 
              ref_12.ttt as c2
            from 
              students3 as ref_12
                inner join students as ref_13
                on (ref_12.student_id4 = ref_13.student_id )
            where ref_12.xxxxxxxx LIKE
-- 1328104339
 ref_12.ttt) as subq_0
        right join (select  
              ref_14.student_id3 as c0, 
              ref_14.student_id2 as c1, 
              ref_14.student_id3 as c2, 
              ref_14.student_id as c3, 
              ref_14.student_id2 as c4, 
              ref_14.student_id as c5, 
              20 as c6, 
              ref_14.student_id3 as c7, 
              ref_14.student_id3 as c8, 
              ref_14.student_id as c9, 
              ref_14.student_id3 as c10, 
              ref_14.student_id as c11, 
              ref_14.student_id2 as c12
            from 
              students as ref_14
            where ref_14.student_id AND
-- 1775473788
 (select ttt from students3)
                ) as subq_1
        on (subq_0.c2 <
-- 1395235128
 (select xxxxxxxx from students3)
              )
      on (ref_11.student_id4 = subq_1.c0 )
    on ((1=1))
where (VALUES
-- 1821375974
(
      subq_1.c4) !=
-- 304089172
 ref_7.xxxxxxxx) 
  and (case when ref_1.student_id3 is NULL then ref_8.ttt else ref_8.ttt end
       XOR
-- 826047641
 (select xxxxxxxx from students3)
      )