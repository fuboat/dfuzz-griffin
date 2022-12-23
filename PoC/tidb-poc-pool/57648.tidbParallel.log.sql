select  
  ref_20.student_id4 as c0
from 
  students as ref_0
          inner join students3 as ref_1
            left join students3 as ref_2
                  inner join students3 as ref_3
                  on (ref_3.student_id4 <=
-- 1473442062
 ref_2.student_id4)
                left join students3 as ref_4
                on (ref_3.ttt = ref_4.ttt )
              right join students3 as ref_5
              on (ref_3.ttt OR
-- 1314218593
 ref_3.ttt)
            on ((ref_5.ttt is not NULL) 
                and (ref_2.xxxxxxxx MOD
-- 1630634994
 (select ttt from students3)
                    ))
          on (ref_3.student_id4 LIKE
-- 1407392292
 ref_4.xxxxxxxx)
        inner join students3 as ref_6
            inner join students as ref_7
                inner join students3 as ref_8
                on (ref_7.student_id3 is not NULL)
              left join students as ref_9
                inner join students3 as ref_10
                on ((1=1))
              on ((ref_7.student_id2 =
-- 324763920
 ref_9.student_id3) 
                  or (ref_10.xxxxxxxx AND
-- 559301039
 ref_10.ttt))
            on ((ref_8.xxxxxxxx is NULL) 
                and (ref_8.ttt <
-- 480298490
 ref_9.student_id3))
          right join students as ref_11
          on (ref_10.ttt !=
-- 1804289383
 ref_8.ttt)
        on (((null LIKE
-- 1900553541
 ref_1.student_id4) 
              or (ref_3.student_id4 <
-- 1012502954
 ref_5.ttt)) 
            or ((select ttt from students3)
                 is NULL))
      right join (select  
            ref_12.student_id as c0, 
            ref_12.student_id3 as c1, 
            ref_12.student_id as c2, 
            ref_12.student_id3 as c3, 
            ref_12.student_id as c4
          from 
            students as ref_12
          where (1=1)) as subq_0
      on (ref_9.student_id2 = subq_0.c0 )
    left join students as ref_13
      inner join (select  
                ref_15.xxxxxxxx as c0, 
                ref_14.student_id3 as c1
              from 
                students as ref_14
                  right join students3 as ref_15
                  on (ref_15.xxxxxxxx MOD
-- 1630634994
 ref_15.ttt)
              where (1=1)) as subq_1
          inner join (select  
                ref_16.student_id4 as c0, 
                ref_16.xxxxxxxx as c1, 
                (select xxxxxxxx from students3)
                   as c2, 
                ref_16.student_id4 as c3, 
                ref_16.student_id4 as c4
              from 
                students3 as ref_16
              where ref_16.student_id4 is NULL) as subq_2
          on ((1=1))
        inner join students3 as ref_17
            right join students3 as ref_18
            on (ref_17.student_id4 = ref_18.student_id4 )
          right join students3 as ref_19
            right join students3 as ref_20
            on ((select student_id3 from students)
                   is not NULL)
          on (ref_20.student_id4 <=
-- 1473442062
 ref_18.student_id4)
        on (ref_18.xxxxxxxx is not NULL)
      on (ref_13.student_id2 = ref_17.student_id4 )
    on (ref_3.xxxxxxxx = ref_18.xxxxxxxx )
where decode
-- 1965381894
(
    case when ref_0.student_id |
-- 29777560
 VALUES
-- 925357509
(
          ref_1.ttt) then ref_10.ttt else ref_10.ttt end
      ,
    ref_2.ttt) is NULL