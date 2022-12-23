select  
  ref_10.xxxxxxxx as c0, 
  ref_16.student_id2 as c1, 
  (select student_id from students)
     as c2, 
  ref_0.student_id4 as c3, 
  ref_1.ttt as c4, 
  nullif(ref_2.student_id4,
    subq_0.c1) as c5, 
  ref_0.student_id4 as c6, 
  99 as c7, 
  coalesce(ref_12.student_id,
    subq_0.c4) as c8, 
  ref_0.ttt as c9
from 
  students3 as ref_0
        left join students3 as ref_1
          inner join students3 as ref_2
          on ((1<>1))
        on (ref_1.student_id4 is NULL)
      inner join students as ref_3
      on (ref_1.student_id4 = ref_3.student_id )
    left join (select  
            ref_4.student_id as c0, 
            ref_4.student_id2 as c1, 
            ref_4.student_id3 as c2, 
            ref_4.student_id as c3, 
            ref_4.student_id as c4, 
            ref_4.student_id2 as c5, 
            ref_4.student_id as c6
          from 
            students as ref_4
          where (select xxxxxxxx from students3)
               /
-- 1867299815
 (select xxxxxxxx from students3)
              ) as subq_0
      left join students as ref_5
                right join students as ref_6
                on (ref_5.student_id2 <=
-- 700859594
 ref_6.student_id3)
              inner join students as ref_7
              on (ref_6.student_id is NULL)
            left join students as ref_8
              inner join students as ref_9
              on (ref_8.student_id2 = ref_9.student_id )
            on (ref_7.student_id is NULL)
          inner join students3 as ref_10
          on (ref_9.student_id = ref_10.student_id4 )
        inner join students as ref_11
                inner join students as ref_12
                on ((select ttt from students3)
                       &
-- 865543722
 ref_12.student_id2)
              inner join students3 as ref_13
                  right join students as ref_14
                  on ((ref_13.xxxxxxxx !=
-- 1632919567
 ref_14.student_id3) 
                      and (ref_13.ttt <=
-- 1311907651
 ref_13.xxxxxxxx))
                right join students as ref_15
                on (ref_13.student_id4 <
-- 98666793
 ref_13.ttt)
              on ((ref_11.student_id |
-- 2001571236
 ref_13.xxxxxxxx) 
                  or (ref_12.student_id2 MOD
-- 662177809
 ref_13.ttt))
            inner join students as ref_16
                inner join students as ref_17
                on ((ref_16.student_id3 is not NULL) 
                    and (ref_17.student_id3 is NULL))
              inner join students3 as ref_18
              on (ref_17.student_id = ref_18.student_id4 )
            on (ref_17.student_id <
-- 2006794608
 ref_13.xxxxxxxx)
          right join (select  
                ref_19.xxxxxxxx as c0, 
                93 as c1, 
                ref_19.student_id4 as c2, 
                ref_19.xxxxxxxx as c3, 
                ref_20.student_id3 as c4, 
                ref_20.student_id3 as c5, 
                ref_19.xxxxxxxx as c6, 
                ref_19.ttt as c7, 
                ref_19.student_id4 as c8, 
                ref_19.ttt as c9, 
                ref_19.xxxxxxxx as c10, 
                ref_20.student_id3 as c11
              from 
                students3 as ref_19
                  inner join students as ref_20
                  on (ref_19.student_id4 = ref_20.student_id )
              where ref_20.student_id3 =
-- 260583252
 ref_19.xxxxxxxx) as subq_1
          on (((1<>1)) 
              or (ref_13.ttt !=
-- 1295932146
 subq_1.c11))
        on (ref_16.student_id <=
-- 1000080523
 subq_1.c3)
      on (ref_6.student_id is not NULL)
    on ((VALUES
-- 881982869
(
            ref_10.xxxxxxxx) <
-- 751429336
 subq_1.c2) 
        and (ref_1.xxxxxxxx |
-- 1872648354
 ref_10.student_id4))
where (ref_2.xxxxxxxx >=
-- 840764704
 case when ref_0.xxxxxxxx *
-- 8308457
 ref_6.student_id then subq_1.c7 else subq_1.c7 end
      ) 
  or (ref_14.student_id OR
-- 1413792150
 ref_3.student_id2)