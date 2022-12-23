select  
  LAST_DAY
-- 1395235128
(
    cast(case when EXISTS (
        select  
            ref_9.student_id4 as c0, 
            ref_2.student_id2 as c1, 
            ref_14.student_id2 as c2, 
            ref_18.student_id3 as c3
          from 
            students as ref_18
          where ref_2.student_id !=
-- 1804289383
 ref_6.student_id4) then ref_14.student_id else ref_14.student_id end
       as INT)) as c0, 
  ref_9.xxxxxxxx as c1
from 
  students3 as ref_0
            inner join students as ref_1
                inner join students as ref_2
                on ((1=1))
              inner join students as ref_3
              on (ref_2.student_id3 = ref_3.student_id )
            on (ref_1.student_id >=
-- 1350490027
 ref_1.student_id2)
          inner join students3 as ref_4
          on (ref_1.student_id <>
-- 1649760492
 ref_1.student_id)
        right join students as ref_5
        on (ref_2.student_id3 = ref_5.student_id )
      inner join students3 as ref_6
        left join (select  
                ref_7.student_id4 as c0, 
                ref_7.student_id4 as c1, 
                ref_7.xxxxxxxx as c2, 
                ref_7.xxxxxxxx as c3, 
                ref_7.xxxxxxxx as c4, 
                ref_7.xxxxxxxx as c5, 
                ref_7.xxxxxxxx as c6, 
                ref_7.xxxxxxxx as c7, 
                ref_7.xxxxxxxx as c8, 
                ref_7.xxxxxxxx as c9, 
                ref_7.student_id4 as c10, 
                (select student_id3 from students)
                   as c11, 
                ref_7.student_id4 as c12, 
                ref_7.student_id4 as c13, 
                ref_7.xxxxxxxx as c14, 
                ref_7.xxxxxxxx as c15, 
                ref_7.student_id4 as c16, 
                ref_7.xxxxxxxx as c17
              from 
                students3 as ref_7
              where ((select student_id4 from students3)
                     !=
-- 1804289383
 ref_7.student_id4) 
                and (ref_7.xxxxxxxx is NULL)) as subq_0
          right join students as ref_8
                inner join students3 as ref_9
                on (26 MOD
-- 1365180540
 ref_8.student_id3)
              inner join students as ref_10
                right join students3 as ref_11
                on (ref_11.xxxxxxxx LIKE
-- 1967513926
 ref_11.xxxxxxxx)
              on (ref_9.xxxxxxxx LIKE
-- 2044897763
 ref_9.student_id4)
            inner join students as ref_12
            on (ref_9.student_id4 = ref_12.student_id )
          on (ref_9.student_id4 ==
-- 1189641421
 subq_0.c16)
        on (ref_6.xxxxxxxx is not NULL)
      on (ref_3.student_id3 !=
-- 1804289383
 ref_2.student_id)
    right join (select  
                ref_13.student_id2 as c0, 
                ref_13.student_id as c1, 
                ref_13.student_id2 as c2, 
                ref_13.student_id3 as c3, 
                ref_13.student_id2 as c4, 
                ref_13.student_id2 as c5, 
                ref_13.student_id2 as c6, 
                ref_13.student_id as c7, 
                ref_13.student_id2 as c8
              from 
                students as ref_13
              where ref_13.student_id2 ==
-- 1189641421
 ref_13.student_id3) as subq_1
          left join students as ref_14
          on (subq_1.c0 = ref_14.student_id )
        inner join (select  
              ref_15.xxxxxxxx as c0, 
              (select xxxxxxxx from students3)
                 as c1, 
              ref_15.student_id4 as c2, 
              ref_15.student_id4 as c3, 
              ref_15.student_id4 as c4, 
              ref_15.xxxxxxxx as c5
            from 
              students3 as ref_15
            where ref_15.student_id4 LIKE
-- 783368690
 ref_15.student_id4) as subq_2
        on ((subq_2.c3 >
-- 1025202362
 (select student_id from students)
                ) 
            and (subq_1.c0 >=
-- 1350490027
 subq_1.c6))
      inner join (select  
            ref_17.student_id3 as c0
          from 
            students as ref_16
              left join students as ref_17
              on (((1=1)) 
                  and (ref_17.student_id MOD
-- 1365180540
 ref_17.student_id3))
          where (select student_id4 from students3)
               is not NULL) as subq_3
      on (subq_1.c8 LIKE
-- 1102520059
 subq_2.c1)
    on ((ref_14.student_id2 LIKE
-- 783368690
 subq_1.c4) 
        or ((1=1)))
where ref_12.student_id ==
-- 1189641421
 ref_2.student_id