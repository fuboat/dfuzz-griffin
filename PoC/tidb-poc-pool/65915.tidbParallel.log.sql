WITH 
jennifer_0 AS (select  
    67 as c0
  from 
    students as ref_0
        inner join students3 as ref_1
            left join students3 as ref_2
            on (ref_1.student_id4 = ref_2.student_id4 )
          left join students3 as ref_3
            left join students3 as ref_4
            on ((ref_3.ttt <>
-- 156275812
 ref_4.ttt) 
                or (ref_4.xxxxxxxx =
-- 1883016110
 (select student_id4 from students3)
                    ))
          on (ref_1.xxxxxxxx %
-- 1703387973
 ref_4.ttt)
        on (ref_1.student_id4 is not NULL)
      inner join (select  
              ref_5.student_id2 as c0, 
              ref_5.student_id as c1
            from 
              students as ref_5
            where (select ttt from students3)
                 <>
-- 868449659
 null) as subq_0
        left join (select  
              ref_6.ttt as c0, 
              99 as c1
            from 
              students3 as ref_6
            where ref_6.xxxxxxxx >=
-- 2134028943
 ref_6.ttt) as subq_1
        on ((select student_id from students)
               ||
-- 1247655423
 (select xxxxxxxx from students3)
              )
      on (CHAR
-- 1393885808
(
            ref_4.xxxxxxxx) ||
-- 2099898397
 (select xxxxxxxx from students3)
            )
  where ref_4.xxxxxxxx ^
-- 1148917313
 null)
select  
    subq_2.c0 as c0, 
    case when subq_2.c1 AND
-- 752027138
 (select ttt from students3)
           then subq_2.c1 else subq_2.c1 end
       as c1, 
    subq_2.c0 as c2, 
    subq_2.c1 as c3, 
    subq_2.c1 as c4, 
    subq_2.c0 as c5, 
    subq_2.c1 as c6, 
    subq_2.c0 as c7, 
    subq_2.c0 as c8, 
    subq_2.c0 as c9, 
    (select student_id2 from students)
       as c10, 
    subq_2.c0 as c11
  from 
    (select  
          ref_9.student_id as c0, 
          90 as c1
        from 
          jennifer_0 as ref_7
                left join students as ref_8
                on (ref_7.c0 = ref_8.student_id )
              left join students as ref_9
                  right join students3 as ref_10
                  on (ref_9.student_id2 = ref_10.student_id4 )
                right join students as ref_11
                on (ref_10.ttt &&
-- 1582856128
 ref_10.ttt)
              on ((ref_10.xxxxxxxx >=
-- 1119129706
 ref_10.xxxxxxxx) 
                  and ((ref_8.student_id2 *
-- 139671172
 ref_10.student_id4) 
                    or (ref_8.student_id is not NULL)))
            inner join students3 as ref_12
                right join jennifer_0 as ref_13
                on ((1=1))
              inner join jennifer_0 as ref_14
              on ((ref_12.xxxxxxxx |
-- 1683955381
 ref_14.c0) 
                  or (ref_13.c0 is not NULL))
            on (ref_7.c0 = ref_14.c0 )
        where ref_8.student_id ||
-- 1247655423
 ref_10.xxxxxxxx) as subq_2
  where VALUES
-- 322959500
(
      subq_2.c0) &
-- 175453149
 subq_2.c0
